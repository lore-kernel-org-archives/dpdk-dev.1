Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7948D606A31D
	for <dpdk-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:37:29 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3652E402D5;
	Sat, 12 Dec 2026 19:37:28 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org [95.142.172.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 5012740264
 for <dev@dpdk.org>; Sat, 12 Dec 2026 19:37:27 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id 2E5AE412C3; Sat, 12 Dec 2026 19:37:27 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/ethdev Bug 2281] net/bnxt: Rx queue reconfigure at runtime
 leaves queues out of   RSS steering
Date: Sat, 12 Dec 2026 18:37:26 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: DPDK
X-Bugzilla-Component: ethdev
X-Bugzilla-Version: 26.11
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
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
Message-ID: <bug-2281-3@https.bugs.dpdk.org/>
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

https://bugs.dpdk.org/show_bug.cgi?id=3D2281

            Bug ID: 2281
           Summary: net/bnxt: Rx queue reconfigure at runtime leaves
                    queues out of   RSS steering
           Product: DPDK
           Version: 26.11
          Hardware: All
                OS: All
            Status: UNCONFIRMED
          Severity: normal
          Priority: Normal
         Component: ethdev
          Assignee: dev@dpdk.org
          Reporter: stephen@networkplumber.org
  Target Milestone: ---

Saw sporadic failure of bnxt steering test on unrelated patch.
AI analysis shows:


Description
-----------

After reconfiguring Rx queue ring size at runtime and restarting the
queues, RSS stops distributing traffic across all configured queues.
Affected queues report state "started" with the new descriptor count but
receive nothing. Queues that were never stopped or reconfigured are also
affected.

Seen in DTS dynamic_queue_conf/rx_queue_configuration on bnxt. The other
three cases in the same suite pass on the same hardware in the same run.


Reproducer
----------

This is the sequence DTS issues, including the duplicated "setup" (see
Observations). Added PMD debug logging, which the original run lacked.

  dpdk-testpmd -l <cores> -a <bdf0> -a <bdf1> \
      --log-level=3Dpmd.net.bnxt.*:debug -- -i \
      --port-topology=3Dchained --rxq=3D8 --txq=3D8 --mask-event=3Dintr_lsc

  testpmd> show port 0 rss reta 8 (0xff)
  testpmd> port 0 rxq 2 stop
  testpmd> port 0 rxq 6 stop
  testpmd> port 0 rxq 7 stop
  testpmd> set fwd mac
  testpmd> show port 0 rss reta 8 (0xff)
  testpmd> port config 0 rxq 2 ring_size 256
  testpmd> port 0 rxq 2 setup
  testpmd> port config 0 rxq 6 ring_size 256
  testpmd> port 0 rxq 6 setup
  testpmd> port config 0 rxq 7 ring_size 256
  testpmd> port 0 rxq 7 setup
  testpmd> show port 0 rss reta 8 (0xff)
  testpmd> port 0 rxq 2 setup
  testpmd> port 0 rxq 2 start
  testpmd> port 0 rxq 6 setup
  testpmd> port 0 rxq 6 start
  testpmd> port 0 rxq 7 setup
  testpmd> port 0 rxq 7 start
  testpmd> show port 0 rss reta 8 (0xff)
  testpmd> show rxq info 0 7
  testpmd> start

Then send traffic with enough flow variety to cover 8 queues. DTS sends
1024 packets, dst 192.168.1.1 through 192.168.1.254, src 192.168.0.1,
plain IPv4 with a Raw payload. Then:

  testpmd> stop


Actual result
-------------

"show rxq info 0 7" reports the queue up with the new ring size:

  Rx queue state: started
  Number of RXDs: 256

but queue 7 receives no traffic. Per-queue Rx counts on port 0 after the
1024 packets, with 2, 6 and 7 having been reconfigured and restarted:

  queue 0:     0     <- never stopped, never reconfigured
  queue 1:   258
  queue 2:     1     <- reconfigured
  queue 3:   260
  queue 4:   249
  queue 5:     0     <- never stopped, never reconfigured
  queue 6:   259     <- reconfigured
  queue 7:     0     <- reconfigured

1024 packets landed in 4 buckets of roughly 255 rather than 8 of roughly
128. DTS asserts that every reconfigured queue received something, so it
failed on queue 7.


Expected result
---------------

All 8 queues receive roughly 128 packets each.


Observations
------------

1. The hash itself is working on this NIC. Three other cases in the same
   suite, same run, same packet set, spread evenly over all 8 queues:

     rx_queue_stop           stop + restart, no reconfigure   8 queues, ~128
each
     tx_queue_configuration  port 1 txq only                  8 queues, ~128
each
     tx_queue_stop           port 1 txq only                  8 queues, ~129
each

   Only the case calling rx_queue_setup() on a running port failed.

2. This is not RSS distribution luck. With 254 distinct destination
   addresses the chance of a given bucket of 8 staying empty is
   (7/8)^254, about 1e-15. Three empty buckets is not chance.

3. Queues 0 and 5 were never stopped and never reconfigured, and still
   received nothing. So the effect is not confined to the queues the
   test touched.

4. Queue 2 received exactly 1 packet, which suggests a steering table
   update landing partway through the burst.

5. The obvious explanation does not hold. In bnxt_rxq.c the RSS group
   table is keyed off vnic->fw_grp_ids[], and bnxt_rx_queue_start() has
   an early return if the entry is still set:

       if (vnic->fw_grp_ids[rx_queue_id] !=3D INVALID_HW_RING_ID) {
               PMD_DRV_LOG_LINE(ERR, "invalid ring id %d", rx_queue_id);
               return 0;      /* skips bnxt_vnic_rss_queue_status_update() =
*/
       }

   A stale entry would skip the RSS table update and explain the
   symptom. But bnxt_rx_queue_stop() runs first here and sets the entry
   to INVALID_HW_RING_ID, and nothing in the setup path sets it again,
   so the guard should not fire. Mentioned because it is the first place
   to look and it appears to be a dead end.

6. The one unusual thing about the sequence: testpmd "setup" is issued
   twice per queue. DTS calls it once in _modify_ring_size() and again
   in the test wrapper before start. Each call reaches
   bnxt_rx_queue_setup_op(), which calls bnxt_rx_queue_release_op() and
   reallocates, and bnxt_rx_queue_start() then does
   bnxt_free_hwrm_rx_ring() plus bnxt_alloc_hwrm_rx_ring() again. So the
   HW ring is freed and reallocated three times across the sequence.
   Flagging it as the distinctive element of the failing sequence, not
   as a demonstrated cause.

I have not identified the mechanism. The reproducer above, with the RETA
dumps and PMD debug output, should settle it.


Frequency
---------

Unknown. I have one observed failure. The test suite landed in v24.11,
so roughly a year of exposure, and only one of its four cases exercises
this path. The queues to modify are chosen by an unseeded
random.randint(), so the queue asserted on varies between runs, but I
cannot say from one data point how often the underlying fault occurs or
whether it depends on which queues are picked. UNH CI history for
dynamic_queue_conf/rx_queue_configuration on bnxt would give the real
rate.


Notes
-----

Found while testing an unrelated ethdev rte_flow validation series. That
series is not implicated: this test makes no rte_flow calls, and the
only bnxt change in it removes redundant argument checks from
bnxt_flow.c. The failure reproduces the same way on the queue path,
which the series does not touch.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
