Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDE3606A31F
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 19:56:31 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C1C5F40296;
	Sun,  6 Dec 2026 20:56:29 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org [95.142.172.178])
 by mails.dpdk.org (Postfix) with ESMTPS id E84754027A
 for <dev@dpdk.org>; Sun,  6 Dec 2026 20:56:28 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id AC2844D559; Sun,  6 Dec 2026 20:56:28 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/ethdev Bug 2171] net/tap: secondary process crashes with SEGV
 at startup
Date: Sun, 06 Dec 2026 19:56:28 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: DPDK
X-Bugzilla-Component: ethdev
X-Bugzilla-Version: 26.03
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: major
X-Bugzilla-Who: stephen@networkplumber.org
X-Bugzilla-Status: UNCONFIRMED
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: Normal
X-Bugzilla-Assigned-To: dev@dpdk.org
X-Bugzilla-Target-Milestone: ---
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 target_milestone
Message-ID: <bug-2171-3@https.bugs.dpdk.org/>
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

https://bugs.dpdk.org/show_bug.cgi?id=3D2171

            Bug ID: 2171
           Summary: net/tap: secondary process crashes with SEGV at
                    startup
           Product: DPDK
           Version: 26.03
          Hardware: All
                OS: All
            Status: UNCONFIRMED
          Severity: major
          Priority: Normal
         Component: ethdev
          Assignee: dev@dpdk.org
          Reporter: stephen@networkplumber.org
  Target Milestone: ---

When tap device is present, secondary process crashes during init.
Backtrace in gdb shows problem is from addition of mac filter in 26.03

tap_mac_filter_match (rxq=3D0x10023b6c0, mbuf=3D0x100ecec40)
    at ../drivers/net/tap/rte_eth_tap.c:447
447             data =3D pmd->dev->data;
(gdb) bt
#0  tap_mac_filter_match (rxq=3D0x10023b6c0, mbuf=3D0x100ecec40)
    at ../drivers/net/tap/rte_eth_tap.c:447
#1  0x0000555558876923 in pmd_rx_burst (queue=3D0x10023b6c0, bufs=3D0x7ffff=
fffd110,=20
    nb_pkts=3D512) at ../drivers/net/tap/rte_eth_tap.c:554
#2  0x00005555557ec569 in rte_eth_rx_burst (port_id=3D0, queue_id=3D0,=20
    rx_pkts=3D0x7fffffffd110, nb_pkts=3D512) at ../lib/ethdev/rte_ethdev.h:=
6214
#3  0x00005555557f0540 in flush_fwd_rx_queues () at
../app/test-pmd/testpmd.c:2310
#4  0x00005555557f102e in start_packet_forwarding (with_tx_first=3D0)
    at ../app/test-pmd/testpmd.c:2626
#5  0x00005555557f5fbf in main (argc=3D1, argv=3D0x7fffffffe3d8)
    at ../app/test-pmd/testpmd.c:4730

--=20
You are receiving this mail because:
You are the assignee for the bug.=
