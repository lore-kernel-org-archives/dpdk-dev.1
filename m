Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1F5606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 14:46:02 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A0F104029E;
	Thu, 10 Dec 2026 15:46:00 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org [95.142.172.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 3412040041
 for <dev@dpdk.org>; Thu, 10 Dec 2026 15:45:59 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id 1A1A94D283; Thu, 10 Dec 2026 15:45:59 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/ethdev Bug 2277] Race between rte_eth_dev_get_module_info()
 and rte_eth_dev_close() causes a crash
Date: Thu, 10 Dec 2026 14:45:59 +0000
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
Message-ID: <bug-2277-3@https.bugs.dpdk.org/>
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

https://bugs.dpdk.org/show_bug.cgi?id=3D2277

            Bug ID: 2277
           Summary: Race between rte_eth_dev_get_module_info() and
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

Created attachment 790
  --> https://bugs.dpdk.org/attachment.cgi?id=3D790&action=3Dedit
Reproducer

rte_eth_dev_get_module_info() (lib/ethdev/rte_ethdev.c) never acquires
rte_mcfg_ethdev_get_lock() at all:

    int rte_eth_dev_get_module_info(uint16_t port_id,
                    struct rte_eth_dev_module_info *modinfo)
    {
        struct rte_eth_dev *dev;
        int ret;

        RTE_ETH_VALID_PORTID_OR_ERR_RET(port_id, -ENODEV);   /* unsynchroni=
zed
*/
        dev =3D &rte_eth_devices[port_id];
        ...
        if (dev->dev_ops->get_module_info =3D=3D NULL)
            return -ENOTSUP;
        ret =3D dev->dev_ops->get_module_info(dev, modinfo);
        ...
    }

RTE_ETH_VALID_PORTID_OR_ERR_RET reads rte_eth_devices[port_id].state
unsynchronized. Meanwhile, rte_eth_dev_close() ->
rte_eth_dev_release_port() performs the following, all while holding
rte_mcfg_ethdev_get_lock(), in order: sets .state =3D RTE_ETH_DEV_UNUSED,
then sets eth_dev->dev_ops =3D NULL.

If the unsynchronized check passes (port still valid) an instant before a
concurrent close completes, the dev->dev_ops->get_module_info dereference
that follows can land on a port whose dev_ops has already been set to
NULL -- a NULL pointer dereference, crashing the process.

Steps to reproduce:

Two threads:
- Thread A: repeatedly rte_eal_hotplug_add("vdev", "net_null0", "") ->
  rte_eth_dev_close() -> rte_eal_hotplug_remove("vdev", "net_null0"), in a
  tight loop.
- Thread B: repeatedly calls rte_eth_dev_get_module_info() on that
  port_id, in a tight loop. (It doesn't matter that net_null itself
  doesn't implement get_module_info -- the crash is in dereferencing
  dev_ops itself, not in calling through it.)

Reproduced at these scales (net_null vdev, no real hardware needed,
--no-huge EAL args): crashed in 5 out of 5 runs, each well within a 15
second budget (wall time 1.4s-4.9s per run). One run confirmed via gdb at
61,359 open/close cycles / 28,483,089 reader iterations: SIGSEGV inside
rte_eth_dev_get_module_info(), disassembly showing

    mov    0x58(%rdx,%rbx,1),%rax   ; rax =3D rte_eth_devices[port_id].dev_=
ops
    mov    0x240(%rax),%rax         ; dereference dev_ops->get_module_info,=
 rax
=3D=3D 0

Attached: the reproducer (race_test_module_info.c) and a patch fixing
this.

Verification:

The attached patch moves the validity check inside the lock, right before
reading dev_ops, and drops the separate unsynchronized leading check. A
5-minute run of the same reproducer against the patched library:
8,608,600 open/close cycles, 2,855,630,798 reader iterations, 0 crashes.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
