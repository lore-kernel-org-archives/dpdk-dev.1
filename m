Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4040606A325
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 13:24:33 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 5B0B14029E;
	Thu, 10 Dec 2026 14:24:32 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org [95.142.172.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 3A34140041
 for <dev@dpdk.org>; Thu, 10 Dec 2026 14:24:31 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id 06A0E4D0F5; Thu, 10 Dec 2026 14:24:30 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/ethdev Bug 2276] Race between rte_eth_find_next_owned_by()
 (RTE_ETH_FOREACH_DEV) and rte_eth_dev_close() causes a crash
Date: Thu, 10 Dec 2026 13:24:30 +0000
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
Message-ID: <bug-2276-3@https.bugs.dpdk.org/>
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

https://bugs.dpdk.org/show_bug.cgi?id=3D2276

            Bug ID: 2276
           Summary: Race between rte_eth_find_next_owned_by()
                    (RTE_ETH_FOREACH_DEV) and rte_eth_dev_close() causes a
                    crash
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

Created attachment 788
  --> https://bugs.dpdk.org/attachment.cgi?id=3D788&action=3Dedit
Reproducer

rte_eth_find_next_owned_by() (lib/ethdev/rte_ethdev.c), the function behind
RTE_ETH_FOREACH_DEV, checks a port's validity and then reads its owner with
no lock held at all:

    uint64_t rte_eth_find_next_owned_by(uint16_t port_id, const uint64_t
owner_id)
    {
        port_id =3D rte_eth_find_next(port_id);
        while (port_id < RTE_MAX_ETHPORTS &&
                rte_eth_devices[port_id].data->owner.id !=3D owner_id)
            port_id =3D rte_eth_find_next(port_id + 1);
        ...
    }

rte_eth_find_next() reads rte_eth_devices[port_id].state without holding
rte_mcfg_ethdev_get_lock(). The following line then dereferences
rte_eth_devices[port_id].data->owner.id, also without holding that lock.
Meanwhile, rte_eth_dev_close() -> rte_eth_dev_release_port() performs the
following, all while holding rte_mcfg_ethdev_get_lock(), in order: sets
.state =3D RTE_ETH_DEV_UNUSED, then (for the primary process) memset()s the
port's rte_eth_dev_data to zero and sets eth_dev->data to NULL.

If the unsynchronized state check passes (port still valid) an instant
before a concurrent close completes, the very next line dereferences
rte_eth_devices[port_id].data, which can already be NULL -- a NULL pointer
dereference, crashing the process.

Steps to reproduce:

Two threads:
- Thread A: repeatedly rte_eal_hotplug_add("vdev", "net_null0", "") ->
  rte_eth_dev_close() -> rte_eal_hotplug_remove("vdev", "net_null0"), in a
  tight loop.
- Thread B: repeatedly runs RTE_ETH_FOREACH_DEV(p) { } in a tight loop.

Reproduced at these scales (net_null vdev, no real hardware needed,
--no-huge EAL args): crashed in 10 out of 10 runs, each well within a 15
second budget (wall time 1.16s-5.70s per run, average ~2.37s). One run
confirmed via gdb at 21,781 open/close cycles / 24,971,390 scan
iterations: SIGSEGV inside rte_eth_find_next_owned_by(), disassembly
showing

    mov    0x48(%rbp,%rax,1),%rax   ; rax =3D rte_eth_devices[port_id].data
    cmp    %rbx,0x1788(%rax)        ; dereference .data->owner.id, rax =3D=
=3D 0

Attached: the reproducer (race_test_foreach.c) and a patch fixing this.

Verification:

The attached patch holds rte_mcfg_ethdev_get_lock() across the whole scan
in rte_eth_find_next_owned_by(), instead of checking validity with no lock
held. A 5-minute run of the same reproducer against the patched library:
6,545,586 open/close cycles, 4,210,930,820 scan iterations, 0 crashes.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
