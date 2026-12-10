Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE4B606A329
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 15:28:01 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8DB524029E;
	Thu, 10 Dec 2026 16:27:59 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org [95.142.172.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 0037C40041
 for <dev@dpdk.org>; Thu, 10 Dec 2026 16:27:57 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id D93024D143; Thu, 10 Dec 2026 16:27:57 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/ethdev Bug 2279] Race between rte_eth_dev_get_module_eeprom()
 and rte_eth_dev_close() causes a crash
Date: Thu, 10 Dec 2026 15:27:57 +0000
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
 target_milestone attachments.created
Message-ID: <bug-2279-3@https.bugs.dpdk.org/>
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

https://bugs.dpdk.org/show_bug.cgi?id=3D2279

            Bug ID: 2279
           Summary: Race between rte_eth_dev_get_module_eeprom() and
                    rte_eth_dev_close() causes a crash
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

Created attachment 792
  --> https://bugs.dpdk.org/attachment.cgi?id=3D792&action=3Dedit
Reproducer

rte_eth_dev_get_module_eeprom() (lib/ethdev/rte_ethdev.c) never acquires
rte_mcfg_ethdev_get_lock() at all:

    int rte_eth_dev_get_module_eeprom(uint16_t port_id,
                      struct rte_dev_eeprom_info *info)
    {
        struct rte_eth_dev *dev;
        int ret;

        RTE_ETH_VALID_PORTID_OR_ERR_RET(port_id, -ENODEV);   /* unsynchroni=
zed
*/
        dev =3D &rte_eth_devices[port_id];
        ...
        if (dev->dev_ops->get_module_eeprom =3D=3D NULL)
            return -ENOTSUP;
        ret =3D dev->dev_ops->get_module_eeprom(dev, info);
        ...
    }

RTE_ETH_VALID_PORTID_OR_ERR_RET reads rte_eth_devices[port_id].state
unsynchronized. Meanwhile, rte_eth_dev_close() ->
rte_eth_dev_release_port() performs the following, all while holding
rte_mcfg_ethdev_get_lock(), in order: sets .state =3D RTE_ETH_DEV_UNUSED,
then sets eth_dev->dev_ops =3D NULL.

If the unsynchronized check passes (port still valid) an instant before a
concurrent close completes, the dev->dev_ops->get_module_eeprom
dereference that follows can land on a port whose dev_ops has already
been set to NULL -- a NULL pointer dereference, crashing the process.

Steps to reproduce:

Two threads:
- Thread A: repeatedly rte_eal_hotplug_add("vdev", "net_null0", "") ->
  rte_eth_dev_close() -> rte_eal_hotplug_remove("vdev", "net_null0"), in a
  tight loop.
- Thread B: repeatedly calls rte_eth_dev_get_module_eeprom() on that
  port_id (with a valid struct rte_dev_eeprom_info: non-NULL data buffer,
  non-zero length, so the function reaches the racy dev_ops dereference),
  in a tight loop. (It doesn't matter that net_null itself doesn't
  implement get_module_eeprom -- the crash is in dereferencing dev_ops
  itself, not in calling through it.)

Reproduced at these scales (net_null vdev, no real hardware needed,
--no-huge EAL args): crashed in 5 out of 5 runs, each well within a 15
second budget (wall time 1.16s-2.92s per run). One run confirmed via gdb
at 2,645 open/close cycles / 686,956 reader iterations: SIGSEGV inside
rte_eth_dev_get_module_eeprom(), disassembly showing

    mov    0x58(%rdx,%rbx,1),%rax   ; rax =3D rte_eth_devices[port_id].dev_=
ops
    mov    0x248(%rax),%rax         ; dereference dev_ops->get_module_eepro=
m,
rax =3D=3D 0

Attached: the reproducer (race_test_module_eeprom.c) and a patch fixing
this.

Verification:

The attached patch moves the validity check inside the lock, right before
reading dev_ops, and drops the separate unsynchronized leading check. A
5-minute run of the same reproducer against the patched library:
8,569,704 open/close cycles, 2,857,448,352 reader iterations, 0 crashes.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
