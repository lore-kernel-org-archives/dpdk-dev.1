Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C89606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 18:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=awb1Z/Rx
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 10B6F40203;
	Thu, 31 Dec 2026 19:34:05 +0100 (CET)
Received: from mail-pj1-x1032.google.com (mail-pj1-x1032.google.com
 [IPv6:2607:f8b0:4864:20::1032])
 by mails.dpdk.org (Postfix) with ESMTPS id 2708D401F4
 for <dev@dpdk.org>; Thu, 31 Dec 2026 19:34:03 +0100 (CET)
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3bb815fec7bso3558636a91.2
 for <dev@dpdk.org>; Thu, 31 Dec 2026 10:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798742041;
 x=1799346841; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hQisTOr8SYMVMCA98NMD4pM8aGoelyJcJnJD3IpbLes=;
 b=awb1Z/RxO557gABt4n+pEtPK2SHD4ubknIYlTjmNOrdgwsCK+0G+GVVowFNPJaMX+o
 8hXbZSaVtWlroT9xtcjDlsB8OnQ+Yz7U3LrR3iUs0WUDCXvoCCGNTnYDgh2wtA5wb6Ps
 MW71CK0h3PbP8MmD30e3TrjGoJ0W7KB61xUjbEshbYzLmGyTyp2VQPVTXcEp10C9nzLR
 FepNwNUwsGfaQVtBB2+Q6h6+ejidlxFbf9avfHwiOryl60D/L7ckh0UL0wwrxJUvqTHJ
 BA9Me7xFY/fsDgC2AC3A+IIGAlwuYvqwruFVT8GdnqX1thHb4E2df4ZIpyWklQIsb/jj
 0M3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798742041; x=1799346841;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hQisTOr8SYMVMCA98NMD4pM8aGoelyJcJnJD3IpbLes=;
 b=dyprRhvmQUKP/IQE2QibljB/lcGueZ+4aNPFU732FPEG9d1vo1dnvmKyOx8lwQ0QOu
 dYQmIIIIU9GQHgNBKdab++mmsqRiaCahzW7/xKtP2wrE0B0h1OlH5x9dGdcToqarmp/8
 iFUz+NXHaV0rk1/0IghXbhkimL16+iIOg4igJFC3O47uW+S1CSlLq69SqE0orZ2BO1mn
 6RChjYTcGH4aDFcibCYi2w2Up6XBtqaWpP2i3qNzLF+9QdCy72msiV0K6u2Esd686b0w
 4FFrUyj/WcNZ3mKk5We/12eZnGAsR77yPOdKI9+DF6r31EwLVtwXjid0V///XHxzlBm2
 vN8A==
X-Gm-Message-State: AB4q+uE9rM0mMePnW2BFgetdcaKp4NmHVDXr5sZ4ZDuASlIIUopS8vmF
 IyQRD93EBd5KXyIT6KinXxCcbMAsM3TcrqoHode3zM6bbH9UggGEQXV43eU75UVOhXk=
X-Gm-Gg: AZFdTZe3upMcoUT6RYJkITXlbed9gvd2Ek6wLgOKepkOITNmTWmZZyWh3CndHQS1jJF
 0dLZ56av57ukcJ7FsmqgFEOrOECm9IYAGoxI5ySMHIBVhZUgLcGYmwc9XXkmfwkq79oXYkqLpIS
 3EqzKu7avVRNi2KZQWZ6Bzy03hA/3qIOxJvB2Ppecpz0/+6AyK/GgLB277lnDdjAC4F7h7u5+iu
 V5lmK5ty0ylM5qEkeNCnm0ju9Co+hE9UwnxOMQMuKArvVV33UavAah6A6Rdq0eMqegXKb1+gm6H
 eAfwsPn3WZjy6w4jaBO4RVq2hftA+0SH6mgxL4gSBwtKjgX0Esrpbi8V1YVTON96X+gwNz4igq6
 snHek8Wi72sW0uCHNNSUmVc8N3FMI0sUsZVqgV0bCIwJsSImFKozmtm0mzMHKlYpFenw7wYfqDq
 Dy7vbNQQ0J7jDz/c5ZzwS/FsI/5jr2HFWu/MqWwC+c2GJP6beEkuFzhSLWjr5HUHsgJ3R8BwGvQ
 THTX3F0rMKRsdSChSijpmCoZPIHAZ+/sMgubC9dkBNH2Yg3cQ3Ei4UJEv7Yj5xx2xYfH4s/eWyO
 5GBRx1cWBMqIu4vFSDQxEGjfy0lmmWnDax6LfPy5dFYvUcSFd0Ic3uT0nb/hM8EIXiQYksA5qYt
 Rc+3p0mQ2kJjHNvhvsFAbC9n/9MlJtFFBKYmiBw==
X-Received: by 2002:a17:90b:1a8b:b0:3b9:bf5e:470 with SMTP id
 98e67ed59e1d1-3bbbb48d10fmr22551492a91.27.1798742041017; 
 Thu, 31 Dec 2026 10:34:01 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba3ab9bf0sm32585611a91.2.2026.12.31.10.33.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 10:34:00 -0800 (PST)
Date: Thu, 31 Dec 2026 10:33:58 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Jayden Tian <jayden.tian@jaguarmicro.com>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: Re: [PATCH v1 00/15] net/jmnd2: add Yunbao JMND2 PMD
Message-ID: <20261231103358.2862a635@phoenix.local>
In-Reply-To: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
References: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 31 Dec 2026 10:39:01 +0800
Jayden Tian <jayden.tian@jaguarmicro.com> wrote:

> This series introduces the Yunbao JMND2 Ethernet poll mode driver
> (net/jmnd2) along with its shared common library (common/jmnd2) for the
> YunbaoFengchi 2.0 NIC series (25/100/200/400 Gb/s adapters, PF and
> SR-IOV VF).
> 
> Architecture
> ------------
> JMND2 is a pure user space PMD with no dependency on a vendor kernel
> module or verbs library. The data path programs queues and doorbells
> directly, while control operations use a BAR-based command channel to
> communicate with device firmware (version 10.1.27 or later):
> 
> - drivers/common/jmnd2: registers the jmnd2_pci PCI driver, negotiates
>   device capabilities, and provides the firmware command channel.
> - drivers/net/jmnd2: registers the jmnd2_eth class driver implementing
>   ethdev operations on top of common/jmnd2.
> 
> Supported hardware
> ------------------
> Vendor ID 0x1f53, Device ID 0x1b20 (PF) and 0x1b21 (VF):
> - YunbaoFengchi 2.0 NIC N1400 Series (1x400GbE)
> - YunbaoFengchi 2.0 NIC N2025 Series (2x25GbE)
> - YunbaoFengchi 2.0 NIC N2100 Series (2x100GbE)
> - YunbaoFengchi 2.0 NIC N2200 Series (2x200GbE)
> 
> Key features
> ------------
> - Multi-queue Rx/Tx, queue start/stop, scattered Rx, multi-segment Tx
> - Jumbo frames (up to 10218-byte MTU) and MTU update
> - Link status, speed configuration, and link status events
> - Promiscuous, allmulticast, and unicast/multicast MAC filtering
> - RSS hash (inner/outer headers), 40-byte key update, and RETA update
> - CRC keeping, packet type parsing, descriptor status, burst/queue info
> - Basic per-queue statistics and firmware version query
> - Multi-process support (data path and queries in secondary processes)
> 
> Patch organization
> ------------------
> - Patches 01-04: common/net skeletons, MAINTAINERS, PCI probe/remove
> - Patches 05-06: BAR command path and device command helpers
> - Patches 07-09: device init, Rx/Tx queue setup, and Rx/Tx burst
> - Patches 10-15: link update, stats, Rx filtering/MTU, RSS, packet
>   types, and descriptor status / info queries
> 
> Known limitations
> -----------------
> - Not a bifurcated driver; PF/VF must be bound to vfio-pci, igb_uio,
>   or uio_pci_generic.


This is not an exception, most DPDK drivers are not bifurcated.
It does not need to be mentioned.

> - Linux on x86-64 and ARMv8 only (32-bit, FreeBSD, and Windows are not
>   supported).

Make sure meson file is correct then. Right now it is going to try and
build on PowerPC, RISCV, etc.

> - Runtime queue setup is not supported; deferred queue start is ignored.

Fine, can add later if needed.

> - Secondary processes support data path and queries only (control ops
>   return -E_RTE_SECONDARY).

Should be flagged with P in the feature matrix.

> 
> Testing
> -------
> - Tested on x86-64 (Intel and AMD) and ARM64 (Arm Neoverse N2)
>   platforms.

Why are you using pthread_mutex for devices list lock?
Looks like just linked list and spin lock would work as well.xg

Minor cosmetic stuff reported by checkpatch:

### [PATCH] common/jmnd2: add command path

WARNING:TYPO_SPELLING: 'unsupport' may be misspelled - perhaps 'unsupported'?
#857: FILE: drivers/common/jmnd2/jnet_channel/jmnd2_cmdpath.c:90:
+		JMND2_COMMON_LOG(WARNING, "unsupport entry number %d", entry_num);
 		                           ^^^^^^^^^

total: 0 errors, 1 warnings, 1442 lines checked


WARNING:TYPO_SPELLING: 'que' may be misspelled - perhaps 'queue'?
#605: FILE: drivers/net/jmnd2/jmnd2_rxtx.c:279:
+				"port%u que%u reset, free_cnt:%u not equal to max_free_cnt:%u",
 				        ^^^

WARNING:TYPO_SPELLING: 'que' may be misspelled - perhaps 'queue'?
#732: FILE: drivers/net/jmnd2/jmnd2_rxtx.c:406:
+			JMND2_DRV_LOG(DEBUG, "port %u que %u hw state:%u.",
 			                              ^^^

total: 0 errors, 2 warnings, 1 checks, 1296 lines checked


Full AI review finds lots of issues:

Review of [PATCH v1 00/15] net/jmnd2: new Yunbao JMND2 PMD

Applies to main, each commit builds with gcc, full series builds with
clang. The main problems are queue teardown, secondary process support,
and RSS setup. Fix the errors before v2; the warnings are mostly places
where the driver accepts configuration it then ignores.


Errors
======

Patch 05/15 common/jmnd2: add command path

1. Firmware polling under a spinlock.
   jmnd2_cmd_send_bcr() takes channel->lock (rte_spinlock_t), and
   jmnd_cmdpath_poll_result() then loops JMND_CMD_POLL_MAX_NUM (1000000)
   times on rte_delay_us(1). A lost completion spins for over a second,
   and the interrupt thread or control thread spins behind it.
   Patches 10 and 12 make it worse by also holding state_lock across
   firmware commands.

   The channel is private to the primary process, so use a
   pthread_mutex_t, and poll with rte_delay_us_sleep() after a short
   busy-wait. Do the same for state_lock, or hold it only to copy the
   result, not while the command runs.


Patch 08/15 net/jmnd2: support Rx and Tx queues

2. In-flight mbufs are leaked on Tx queue stop.
   jmnd2_reset_queues() only calls jmnd2_xmit_cleanup(), which frees
   mbufs that have a completion. Then jmnd2_init_jq_ring() does
   memset(jq->que_descx, 0, ...) and drops the rest. The "not equal to
   max_free_cnt" warning is reporting this leak. After the cleanup call:

	for (i = 0; i < jq->que_nentries; i++) {
		rte_pktmbuf_free(jq->que_descx[i].cookie);
		jq->que_descx[i].cookie = NULL;
	}

3. The queue is marked stopped after its mbufs are freed.
   jmnd2_rx_queue_stop() and jmnd2_tx_queue_stop() have the comment
   "Wait for swq_started to take effect", delay 1 ms, reset the queue,
   and only then set jq->swq_started = 0. The delay does nothing, and
   the burst function still sees the queue as running while the ring is
   being torn down. Clear the flag first, before the disable command.
   The flag is shared with the data path, so make it RTE_ATOMIC() and
   use rte_atomic_store_explicit()/rte_atomic_load_explicit().

4. Queues are created in firmware but never destroyed.
   jmnd2_alloc_one_queue() sends JMND_OPC_CREATE_QUEUE with the ring
   addresses. JMND_OPC_DESTROY_QUEUE is defined but never sent.
   jmnd2_free_one_queue() and the two queue release callbacks free the
   memzones while firmware still holds their DMA addresses.
   jmnd2_dev_close() also frees the rings when dev_stop failed, that is
   when the queue may still be enabled.

   Send DESTROY_QUEUE before freeing the memzones, and have the release
   callbacks call jmnd2_free_one_queue() instead of duplicating it. If
   stop fails in close, reset the function before freeing the rings.


Patch 09/15 net/jmnd2: add Rx and Tx burst

5. mbuf->port is never set on receive.
   rte_pktmbuf_alloc_bulk() resets it to RTE_MBUF_PORT_INVALID, and
   nothing in the driver writes it, so every received packet has port
   65535. In jmnd2_reassemble_packets(), for the first segment:

	head->port = jq->rxq.port_id;

6. A bad packet blocks the Tx queue forever.
   jmnd2_enqueue_xmit() returns -1 for nb_segs == 0, nb_segs > 63 or a
   short chain, and jmnd2_xmit_pkts() then breaks out of the loop. The
   application sees a short return, retries the same packet, and never
   makes progress. A short return must only mean ring full. Free the
   packet, count oerrors, and continue:

	if (ret == -EINVAL) {
		rte_pktmbuf_free(txm);
		continue;
	}

   Validate the chain before writing any descriptor, and count
   opackets separately since nb_tx will include the dropped packets.


Patch 10/15 net/jmnd2: support link update

7. Control operations crash in a secondary process.
   priv->pub_data points into cdev, which is calloc() memory in the
   primary. Callbacks dereference it before the process type check:

	struct jmnd_cmd_channel *cmd_channel = jmnd2_get_cmd_channel(dev);
	...
	if (rte_eal_process_type() != RTE_PROC_PRIMARY)
		return -E_RTE_SECONDARY;

   This affects set_link_up/down here; promiscuous, allmulticast, MTU,
   MAC and multicast in patch 12; and hash and RETA update in patch 13.
   jmnd2_link_update() has no check at all, so rte_eth_link_get() in a
   secondary crashes unless LSC is enabled. The documentation says these
   return -E_RTE_SECONDARY.

   Do the check before getting the channel. In jmnd2_link_update(),
   return 0 in a secondary so the shared dev_link is used.

8. The meaning of JMND_OPC_SET_PORT_TRAFFIC_EN is contradictory.
   jmnd2_dev_probe_set_link_up() sends enable = 0 to bring the link up,
   and its comment says "enable=0 cancels force, link up".

   jmnd2_dev_set_link_up() sends enable = 1, and
   jmnd2_dev_set_link_down() sends enable = 0, with the same opcode. On
   firmware where the comment is true, link up and link down are
   swapped. If the meaning depends on link_force_down_supported, put
   that test in one helper and use it in all three places.


Patch 12/15 net/jmnd2: support Rx filtering and MTU update

9. Reconfigure checks the new MTU against the old mempools.
   jmnd2_dev_configure() calls jmnd2_mtu_set(), which calls
   jmnd2_mru_is_invalid() and walks rx_queues[]. On reconfigure ethdev
   still has the queues from the previous configuration. Stopping a port
   and raising the MTU with a larger mempool fails with -ENOTSUP. If the
   application already freed the old mempool, this is a use after free.

   jmnd2_rx_queue_setup() already checks the MTU against the buffer
   size. Split out the part that programs the device, and call only that
   from configure.


Patch 13/15 net/jmnd2: support RSS

10. A partial RETA update sends all other entries to queue 0.
    priv->rss_info.rss_ind_tbl starts as zero and is only written by
    jmnd2_rss_reta_update(). That function copies the whole cached table
    into the command, so changing one entry overwrites the rest of the
    device table with 0. For the same reason jmnd2_rss_reta_query()
    returns all zeros until the first update.

    Set and program a default table in jmnd2_dev_configure():

	for (i = 0; i < reta_size; i++)
		rss->rss_ind_tbl[i] = i % dev->data->nb_rx_queues;

    This is also needed when the number of queues is reduced.

11. RTE_ETH_RSS_IPV4 hashes on L4 ports.
    jmnd2_get_rss_hash_mask() turns RTE_ETH_RSS_IPV4 or
    NONFRAG_IPV4_OTHER into NONFRAG_IPV4_TCP | UDP | SCTP, which then
    get the L3+L4 mask. With rss_hf = RTE_ETH_RSS_IPV4 the TCP, UDP and
    SCTP fields are all 0xf. The application asked for addresses only.
    With RTE_ETH_RSS_IP, fragments and non-fragments of one flow go to
    different queues. IPv6 has the same problem.

    For RTE_ETH_RSS_IPV4, OR only the L3 mask into those fields, and do
    not modify rss_hash_types:

	l3 = jmnd2_get_rss_hash_l3_mask(rss_hash_types);
	mask |= l3 | l3 << 4 | l3 << 8 | l3 << 12;

    NONFRAG_IPV4_OTHER should set only the "other" field.


Warnings
========

Patch 05/15 common/jmnd2: add command path

12. Command entry status is never read.
    enum jmnd_cmd_entry_status defines the errors the device reports in
    entry->status, but the driver only writes that field. Check it in
    jmnd_cmdpath_poll_result() before using the output data.

13. The command entry is reused after a timeout.
    On timeout the entry is zeroed and returned to the free list while
    firmware may still own it. There is one entry and cid is always 0,
    so a late completion is taken as the answer to the next command.
    Mark the channel dead on timeout and fail later commands until the
    function is reset.


Patch 07/15 net/jmnd2: add device init

14. cmd_in_mem and cmd_out_mem do not need rte_malloc().
    They are never used for DMA; the command path copies them into its
    own memzone. Use local structures as the other commands do, and drop
    the in_mem/out_mem arguments.

15. Descriptor limits ignore the firmware limit.
    dev_info reports nb_max = JMND2_MAX_QSIZE, then
    jmnd2_alloc_one_queue() in patch 08 silently clamps to
    hw->max_queue_size and rounds up after the clamp, which can exceed
    the limit again. Report the real value and remove the clamp:

	.nb_max = RTE_MIN(JMND2_MAX_QSIZE, priv->max_queue_size),

16. Changing the default MAC deletes the old filter first.
    If the add in jmnd2_default_mac_addr_set() then fails, the PF has no
    unicast filter. Add the new address, then delete the old one. Skip
    the delete at probe, where uc_addrs[0] is still zero.

17. Broadcast is turned off on a VF and never turned back on.
    jmnd2_vport_ctx_clean() sends bc_chg_flag = 1 with bc_on = 0. No
    later vport context update sets bc_on. An ethdev port must receive
    broadcast by default. Send bc_chg_flag = 1, bc_on = 1 when the
    default MAC is programmed.

18. 400G is documented but not reported.
    The guide lists the 1x400GbE N1400, but JMND2_SPEED_CAPA stops at
    200G, and check_speed() in patch 10 rejects fixed 400G. The
    capability is also the same for every adapter, so the 2x25GbE card
    reports 200G. Use the speed_cap field that firmware returns and
    the driver never reads.


Patch 08/15 net/jmnd2: support Rx and Tx queues

19. rx_free_thresh and tx_free_thresh from the application are ignored.
    Both are overwritten with computed values. rx_free_thresh is then
    never used: the Rx path refills and rings the doorbell on every
    burst that consumed any buffer. dev_info advertises a default
    tx_free_thresh of 32, which is not what is used. Honor the values,
    and refill only when que_free_cnt >= rx_free_thresh.

20. intr_conf.rxq is accepted but not supported.
    fill_io_q_contex() assigns an MSI-X vector when intr_conf.rxq is
    set, but there is no rx_queue_intr_enable and no vector setup.
    Return -ENOTSUP from dev_configure and always use 0xFFFF here.


Patch 09/15 net/jmnd2: add Rx and Tx burst

21. The data path updates counters nobody can read.
    jmnd2_stats_updated() maintains size_bins, multicast and broadcast
    for each packet, but there is no xstats. On Tx this also reads the
    packet header, which costs a cache miss. Only count bytes until
    xstats is added.

22. Deferred start is ignored.
    jmnd2_dev_start() starts every queue. Documenting this is not
    enough: the ethdev API says such a queue is not started, and the
    "Queue start/stop" feature requires it. In the start loops:

	if (jq->rxq.rx_deferred_start)
		continue;

23. Hardware errors are ignored.
    pkt_err_type in the Rx CQE and errors in the Tx CQE are never read.
    Bad packets are delivered as good and are missing from ierrors and
    oerrors.

24. Buffer size checks do not include the start of packet padding.
    With SOP padding the device writes 2 bytes before the frame, but the
    checks here and in patch 12 use only MTU + 22. MTU 2026 with a 2048
    byte buffer is accepted without SCATTER, and a maximum size frame
    then arrives as two segments. rx_offset_padding is stored for this
    purpose but never used. KEEP_CRC needs another 4 bytes.

25. Tx can stall on a small ring.
    Completions are reclaimed only when inflight >= tx_free_thresh. With
    64 descriptors the threshold is 16. With 15 in flight there are 47
    free, so a packet of 48 or more segments never fits and nothing is
    reclaimed. Also call jmnd2_xmit_cleanup() when nb_segs is greater
    than que_free_cnt. nb_seg_max is 63 but a 64 entry ring has only 62
    usable descriptors.


Patch 10/15 net/jmnd2: support link update

26. link_speeds is not applied at start and not checked at configure.
    It only takes effect if the application calls
    rte_eth_dev_set_link_up() while the link is down. A bad value is not
    reported until then. Call check_speed() from dev_configure when
    link_speeds is not autoneg, and program the speed in dev_start.

27. Link up/down on a VF does nothing but reports success.
    For a VF both functions skip the firmware command and still write
    the new state with rte_eth_linkstatus_set(). Traffic keeps flowing
    on a link reported down. Return -ENOTSUP on a VF. On a PF, call
    jmnd2_update_link_info() instead of reporting an assumed link state.


Patch 11/15 net/jmnd2: support basic stats

28. Per queue statistics are never reported.
    ethdev passes a non-NULL qstats only when the driver sets
    RTE_ETH_DEV_AUTOFILL_QUEUE_XSTATS, so the qstats code is dead and
    "Stats per queue" is not correct. In jmnd2_dev_init():

	eth_dev->data->dev_flags |= RTE_ETH_DEV_AUTOFILL_QUEUE_XSTATS;


Patch 12/15 net/jmnd2: support Rx filtering and MTU update

29. Each restart logs an error for every extra MAC address.
    ethdev replays the MAC addresses after dev_start, and
    jmnd2_mac_addr_add() rejects them as "two same macs". The driver
    does not clear its filters on stop, so add a get_restore_flags
    callback that returns 0.


Info
====

30. Leftovers to remove (patches 07 to 10): struct jmnd2_cmd_chnl,
    priv->bar_addr, priv_port, revision_id, que_ring_mem, que_ring_size,
    cq_doorbell_idx, msix_en and the config space read that sets it,
    fake_mbuf and JMND2_RX_DESCS_PER_LOOP_VEC (no vector path),
    Q_STOPPED_WAIT_LOOP_CNT, the unused *_CAP_TYPE, JMND_*_DIR and
    JMND_DOORBELL_*_CQ defines, and the event and drop counters in
    struct jnet_stats.

31. Patch 05: jmnd_cap_nego() returns enum jmnd_init_code values (-2 to
    -5) and -1, which become the probe return value and are reported as
    unrelated errno values. Return real errno values.

32. Patch 08: memzone names "port%d_q%d" are generic, and socket_id is
    ignored for the rings. rte_eth_dma_zone_reserve() handles naming;
    pass it socket_id.

33. Patches 09 and 10: prefer static_assert() to RTE_BUILD_BUG_ON().


Review-Result: ERROR

