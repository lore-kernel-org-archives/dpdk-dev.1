Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0A7606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:53:34 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 395C940276;
	Wed,  9 Dec 2026 12:53:33 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org [95.142.172.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 6C44F4026D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 12:53:32 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id 498CE4D554; Wed,  9 Dec 2026 12:53:32 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/ethdev Bug 2176] Race between rte_eth_dev_get_name_by_port()
 and rte_eth_dev_close() causes a crash or silent empty-name result
Date: Wed, 09 Dec 2026 11:53:31 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: DPDK
X-Bugzilla-Component: ethdev
X-Bugzilla-Version: 27.03
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: marcel@telka.sk
X-Bugzilla-Status: UNCONFIRMED
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: Normal
X-Bugzilla-Assigned-To: dev@dpdk.org
X-Bugzilla-Target-Milestone: ---
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 target_milestone
Message-ID: <bug-2176-3@https.bugs.dpdk.org/>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
X-Bugzilla-URL: https://bugs.dpdk.org/
Auto-Submitted: auto-generated
X-Auto-Response-Suppress: All
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://bugs.dpdk.org/show_bug.cgi?id=3D2176

            Bug ID: 2176
           Summary: Race between rte_eth_dev_get_name_by_port() and
                    rte_eth_dev_close() causes a crash or silent
                    empty-name result
           Product: DPDK
           Version: 27.03
          Hardware: All
                OS: All
            Status: UNCONFIRMED
          Severity: normal
          Priority: Normal
         Component: ethdev
          Assignee: dev@dpdk.org
          Reporter: marcel@telka.sk
  Target Milestone: ---

rte_eth_dev_get_name_by_port() (lib/ethdev/rte_ethdev.c) validates port_id
*before* acquiring rte_mcfg_ethdev_get_lock():

    int rte_eth_dev_get_name_by_port(uint16_t port_id, char *name, size_t s=
ize)
    {
        RTE_ETH_VALID_PORTID_OR_ERR_RET(port_id, -ENODEV);   /* unsynchroni=
zed
*/
        ...
        rte_spinlock_lock(rte_mcfg_ethdev_get_lock());
        size_t n =3D strlcpy(name, eth_dev_shared_data->data[port_id].name,
size);
        rte_spinlock_unlock(rte_mcfg_ethdev_get_lock());
        ...
    }

RTE_ETH_VALID_PORTID_OR_ERR_RET reads rte_eth_devices[port_id].state without
holding rte_mcfg_ethdev_get_lock() -- that lock isn't acquired until later,
just before the strlcpy. Meanwhile, rte_eth_dev_close() ->
rte_eth_dev_release_port() performs the following, all while holding that
same rte_mcfg_ethdev_get_lock(), in order: sets .state =3D
RTE_ETH_DEV_UNUSED, memset()s the port's rte_eth_dev_data to zero, and, if
this was the last allocated port, calls eth_dev_shared_data_release(),
which rte_memzone_free()s the whole shared memzone and sets the *global*
eth_dev_shared_data pointer to NULL.

If a reader's unsynchronized check passes (port still valid) an instant
before a concurrent close completes, by the time the reader acquires the
lock the data it's about to read has already changed underneath it -- with
two different outcomes depending on whether the closing port was the
*last* one allocated:

1. Other ports remain allocated: only that port's own rte_eth_dev_data is
   zeroed. The function returns 0 (success) with an EMPTY name, instead of
   the -ENODEV it would have returned had the leading check caught the
   close in time.
2. It was the last allocated port: eth_dev_shared_data itself becomes
   NULL. eth_dev_shared_data->data[port_id].name becomes
   NULL->data[port_id].name -- a near-NULL pointer dereference, crashing
   the process inside strlcpy.

Steps to reproduce:

Two threads:
- Thread A: repeatedly rte_eal_hotplug_add("vdev", "net_null0", "") ->
  rte_eth_dev_close() -> rte_eal_hotplug_remove("vdev", "net_null0"), in a
  tight loop.
- Thread B: repeatedly calls rte_eth_dev_get_name_by_port() on that
  port_id, checking for ret =3D=3D 0 && name[0] =3D=3D '\0' (symptom 1) or a
  SIGSEGV inside strlcpy (symptom 2, if thread A's port is the only one
  open).

Reproduced at these scales (net_null vdev, no real hardware needed,
--no-huge EAL args):
- null scenario (10s; symptom 1, a second port kept permanently open so
  eth_dev_shared_data never goes NULL): 26 occurrences of ret=3D=3D0 with an
  empty name across 376,072 open/close cycles / 161,072,291 reader calls.
- crash scenario (10s configured, crashed well before the limit; symptom
  2, single port only): a SIGSEGV (confirmed via gdb: __strlcpy <-
  rte_eth_dev_get_name_by_port <- reader thread, dereferencing src=3D0x40)
  within 1,309 open/close cycles / 360,117 reader calls.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
