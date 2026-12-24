Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96035606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 18:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PJbNbeUH
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id BB6534027E;
	Thu, 24 Dec 2026 19:11:14 +0100 (CET)
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com
 [IPv6:2607:f8b0:4864:20::62e])
 by mails.dpdk.org (Postfix) with ESMTPS id F1C654026F
 for <dev@dpdk.org>; Thu, 24 Dec 2026 19:11:12 +0100 (CET)
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f776e574d7so24034235ad.2
 for <dev@dpdk.org>; Thu, 24 Dec 2026 10:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798135871;
 x=1798740671; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=h60ht2AA1uf0RuQG53dfCDtEmlfP/wo2UbEAmj71KDY=;
 b=PJbNbeUH6Xjzm5fJE6CeSZVkPdcpUWMGKiknYUtcw39b2sAQ8nTta1gIP2jfeEYYWX
 PYqr6DheMwHmHd+ejB7IJ33PsCKYWyny8G3J/xKdXEuWgYpDrk6CdIyKgOPsXOgqH12h
 WJySceXVBtQhY00Px79/vjICJVQSWF/v1jCx3/jQ7aHm/mTFx/3XCzlBpRyBN4VMg3aX
 QFIu7ouCvwlgcYECQkBHC61+aKHnei/1WBgJ/3djbAx7kLiUCRnwX6wf1rcX8gKm+be4
 C8isjrDYFoiOwEWEDIEB2qrJW+7DvN8ogzVnTyAS1Xnc9rMUmLkbrCBlnmlb6cGVFJlY
 DxXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798135871; x=1798740671;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h60ht2AA1uf0RuQG53dfCDtEmlfP/wo2UbEAmj71KDY=;
 b=OBdFCTYZiR6Iwhnzso1Z7ZacHvxJ03QJplomt+N5pTheW+cptXd5uI9S5J8HCP6HgB
 jqt38+WTu1xvxL80aCTfwgm1IDzcFgva6QlutHgC0E2Pld6xJSvZ80KcRQ3jWTtBvsgV
 BZ8DN8d8EQ0Qc/kMhQF2bBnMbmzcT5tj5XoXNOfsmAiIpbg5RfkwVa99z6z7ICio1IXc
 6BdXXwJVLTo75liLGDzeNexY335URZ5bZsYaaypmIttVh9IEg3kL9K1ILpkKpcnNFQV+
 7Jgr80C2P186q5uxPhVPx8orCZj4A8m0IlMpueDGOPkl6+VJ3oI6V6gt1/rM36f6ZjzH
 CtVQ==
X-Gm-Message-State: AB4q+uHHAY8gbwmeL3jgw/tBWtVZLA5ptVoyrEVHuvI9SNy19G3++ptF
 IJwfdxCoVQVKYBrwduTXjQB1+7xcj/RDLT9ohXX4P6zd4w9Exwqmpwu+T4l3oLxOcTE=
X-Gm-Gg: AZFdTZfZG3+7+xD2ScqFJVjEmT0rEyzDLgoVJKEP7g4zaYNeYyp3ZCrdkqBfY/NDShI
 m4+ckRFjH7iOKlFElIjISr0cgseXHHuHRymyRdIqXylookjIfOk7O85avIoJWjrDRdeZgvFw8o/
 HDCVgQaGHi98IoJcWau62UnwZhnOVDChV1wmhxRlyw7Q1/63sU++qiPMKncj+gvr+Of7OXbjOfJ
 P8QdMM9iJqbuTS603pebdHuSs31W26Sa2+Sb06O0fiJLI4yVu1l56DeAKEiaF6IQxgdGN5OwZTK
 ALkanWGq5ElXXCHw21f7yLSlWLH0Mbmk6j1ID2zv78YjZ4QEstDzXosnpPycBys1Ryj+tqPTDpT
 rPaG8EPTcsBIKvPg+qLN8Y/T4ywwy40m1lXcgtl9kcxaJyX7nLY25nmwSFAYl8gszO0ZuObpK2W
 6RghqtYScAYTUegr3mEpupvVWI7AdcX+ezfyBciUEjCvJmc+4x8kqNsS8sm0T/va67Eu8QwcsYQ
 ErEBCAn31f4I4z3RJQMhUXTaGSk4QA+21FUkk6+rgQprMxPRQEfn2+wI+kq58FDnjTxn2cfWekl
 RMv3QG7Spdd6cvLWDufG2QwlrMuZBPIsrRvYnkGJQcrXOan8GzGnCVmHuyjsKrqQ43PE75FFvuJ
 FDrcXfE+SYJ9/12rn
X-Received: by 2002:a17:903:986:b0:2f7:130b:3e31 with SMTP id
 d9443c01a7336-2f77210dd2fmr87939875ad.10.1798135870905; 
 Thu, 24 Dec 2026 10:11:10 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f74abc8134sm89985595ad.35.2026.12.24.10.11.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 10:11:10 -0800 (PST)
Date: Thu, 24 Dec 2026 10:11:07 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Jiawen Wu <jiawenwu@trustnetic.com>
Cc: dev@dpdk.org
Subject: Re: [RFC PATCH 00/29] net/nse: introduce Wangxun NSE PMD
Message-ID: <20261224101107.3787d38c@phoenix.local>
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 24 Dec 2026 10:54:03 +0800
Jiawen Wu <jiawenwu@trustnetic.com> wrote:

> This series introduces the NSE poll mode driver for Wangxun NSE Ethernet
> NICs, including the FF60XX device families.
> 
> The control path uses AQM firmware commands for device setup,
> capability discovery, link management and reset handling. Link changes
> and reset events are processed by a service task and an asynchronous
> event handler thread.
> 
> The series is split into logical patches adding the firmware interface
> and hardware configuration, LMAC/PHY management, switch and Tx scheduler
> support, VSI and queue management, scalar Rx/Tx datapaths, interrupts
> and service task, link management, MAC/VLAN/RSS configuration,
> statistics, UDP tunnel offload and reset recovery.
> 
> The datapath supports multiple queues, scattered and buffer-split Rx,
> VLAN/QinQ offload, checksum offload, TSO, RSS, MAC/VLAN filtering,
> promiscuous and all-multicast modes, and link status events. The driver
> also provides extended statistics and firmware version reporting.
> 
> This RFC covers the PF driver. Additional features, including SR-IOV/VF
> support, flow API/FDIR, PTP, DCB and vectorized Rx/Tx paths, are not
> included in this series and are planned for follow-up series.

This looks like a clone of Intel ICE.
It is disappointing that DPDK can't have one driver that supports
both, but probably not possible.

Did not look into the details, but did preliminary AI review.

Review of [RFC PATCH 00/29] net/nse: Wangxun NSE PMD

Applied to main (27.03-rc0) and built patch by patch. Line numbers are
from the tree with the full series applied.

Series level

 - Patch 14 does not build: nse_ethdev.c includes nse_rxtx.h, which is
   not added until patch 15. The other 28 patches build.

 - The 32-bit x86 build fails with -Werror. %ld and %lX are used for
   u64 (nse_ethdev.c:605, nse_lmac_phy.c:740, 3880, 3881); use PRIu64
   and PRIx64. In parse_u64_base16() use uint64_t and strtoull(), the
   "tmp > UINT64_MAX" test can never be true.

 - Large parts of nse_rxtx.c, nse_switch.c, nse_sched.c, nse_ptype.h
   and nse_bitops.h match the Intel ice driver, including comments, but
   the files carry only a Wangxun copyright. Keep the Intel copyright
   notice, as txgbe and ngbe do.

 - No MAINTAINERS entry.


Errors

Patch 8: add PF initialization

 1. TSO header buffer is not 4K aligned (nse_common.c:1140).
    nse_aq_lan_set_tso_hsb() does "dma_addr >>= 12", but
    nse_alloc_dma_mem() only asks for RTE_CACHE_LINE_SIZE alignment.
    When the zone is not on a 4K boundary the device is given an address
    below the buffer and will DMA into memory it does not own.
    Add an alignment argument to nse_alloc_dma_mem() and pass 4096 here.
    Also pass RTE_MEMZONE_IOVA_CONTIG; flags is 0 today.

Patch 15: add Rx and Tx queue management

 2. Wrong array in nse_start_queues() error path (nse_rxtx.c:1571):
	txq = data->rx_queues[nb_txq - 1];
    This reads an Rx queue as a Tx queue, and is NULL or out of range
    if there are more Tx than Rx queues. Use data->tx_queues.

 3. Use after free if nse_txcq_queue_setup() fails (nse_rxtx.c:1451).
    dev->data->tx_queues[queue_idx] is set before the completion queue
    is allocated, and the fail label frees txq without clearing it. The
    next queue setup or close frees it again. The CQ is a 1 MB zone per
    queue, so this failure is likely in practice.
    Assign tx_queues[] only after everything has succeeded.

Patch 16: add scalar packet reception

 4. L4 checksum reported good when none was checked (nse_rxtx.c:1758).
    Every known IP ptype without an error bit gets
    RTE_MBUF_F_RX_L4_CKSUM_GOOD, including fragments (ptype 33, 41),
    ICMP and unknown L4. Applications will then skip verification.
    Only set it when decoded.inner_prot is UDP, TCP or SCTP.

Patch 17: add scalar packet transmission

 5. Large TSO segments after the first are not split
    (nse_rxtx.c:2950):
	while ((m_seg->ol_flags & (RTE_MBUF_F_TX_TCP_SEG | ...
    Offload flags are only valid in the first mbuf. A later segment
    over 16383 bytes is written in one descriptor and the 14 bit size
    is truncated, while nse_calc_pkt_desc() counted two or more.
    Test tx_pkt->ol_flags.

 6. Zero length segments corrupt the ring (nse_rxtx.c:2967).
    "if (slen)" skips the descriptor, but the non-TSO path counted one
    from nb_segs, so nb_tx_free and last_id are wrong. If the last
    segment is empty, EOP and RS are set on a descriptor past the end
    of the packet. Buffer split Rx in this driver can produce such a
    packet whenever the hardware reports a header length of 0.
    Use nse_calc_pkt_desc() for all packets, skip empty segments before
    touching sw_ring, and set EOP on the last descriptor written.

 7. nse_tx_descriptor_status() does not work in CQ mode, which is the
    default (nse_rxtx.c:1683). It tests the DD bit in the descriptor,
    but with WB_MODE_CMPQ completions go to the CQ. A sent descriptor
    stays RTE_ETH_TX_DESC_FULL. Derive the status from the CQ head or do
    not set the callback in CQ mode.

Patch 18: add PF interrupt support

 8. Rx interrupts do not survive stop/start (nse_ethdev.c:2507).
    nse_rxq_intr_setup() is called from dev_configure, but dev_stop
    calls rte_intr_efd_disable() and rte_intr_vec_list_free(). After
    stop and start the vector list is gone. Then
    rte_intr_vec_list_index_get() returns -ERANGE, which
    nse_rx_queue_intr_enable() truncates to u16 and uses as a register
    index, so it writes to a bogus BAR offset.
    Calling configure twice also leaks the eventfds.
    Move the call to dev_start, before the queues are started, and
    check for a negative return in intr_enable and intr_disable.

Patch 19: add service task and AdminQ event handling

 9. Queued events are not flushed on close (nse_common.c:79).
    pos->dev is used by the event thread after the port may have been
    closed. rte_eth_dev_release_port() sets dev->data to NULL, so
    nse_dev_adapter(pos->dev) crashes. The list is only drained when the
    last port goes away.

10. Event thread is never stopped after rte_eth_dev_close()
    (nse_ethdev.c:3257). The port is already released, so
    nse_pci_remove() returns at "if (!ethdev)" without calling
    nse_dev_event_handler_fini(). The thread and pipe leak.
    Drop the reference in dev_close instead.

Patch 21: add link status change events

11. LSC callback is called with a spinlock held (nse_lmac_phy.c:3575).
    nse_lmac_phy_subtask() takes nse_lmac_phy_lock() and then calls
    rte_eth_dev_callback_process(). If the application callback calls
    rte_eth_dev_set_link_up(), rte_eth_dev_stop(), or
    rte_eth_link_get() without intr_conf.lsc, the thread deadlocks on
    the same lock. Record the change, unlock, then notify.
    Only raise the event when intr_conf.lsc is set.

Patch 25: add statistics counters

12. NULL dereference in stats_get and stats_reset (nse_ethdev.c:597,
    616). rx_queues[i] is NULL between rte_eth_dev_configure() and
    rte_eth_rx_queue_setup(). Skip NULL queues.

13. 32-bit hardware counters are accumulated as 64-bit
    (nse_ethdev.c:280). NSE_UPDATE_PF_STATS_ONE_COUNTER always passes
    width 64, but db_rpb_*, db_rdb_*, *_lfc_x*, *_pfc_x* and
    rx_runt/jabber/undersize/oversize are le32 in the AdminQ reply. On
    wrap the total jumps by almost 2^64. At 100G small packets, that is
    about every 30 seconds. Pass the real width.

Patch 29: add reset support

14. auto_reset frees queues under a running datapath
    (nse_common.c:1730). The event thread calls nse_dev_stop(),
    configure and start while other lcores may be in rx_burst or
    tx_burst. nse_dev_stop() frees the mbufs and resets the rings.
    hw->no_poll looks like it was meant to prevent this, but nothing
    reads it. It also races with control calls from the application.
    A driver cannot do this on its own. Drop auto_reset and let the
    application handle RTE_ETH_EVENT_INTR_RESET, or implement
    RTE_ETH_ERROR_HANDLE_MODE_PROACTIVE with the RECOVERING events and
    dummy burst functions, as other drivers do.

15. Close after a failed reset crashes. If nse_dev_init() fails in
    nse_dev_reset(), main_vsi is NULL. rte_eth_dev_close() then calls
    nse_dev_stop(), and nse_vsi_disable_queues_intr() dereferences it.
    hw->switch_info is also left dangling by
    nse_cleanup_sw_fltr_mgmt() and is freed a second time.

16. mac_addrs leaks on every reset. nse_init_mac_address() allocates it
    again (nse_ethdev.c:770) and uninit does not free it.


Warnings

Patch 2: add status type and logging support

 - 12 devargs is too many. Most (timeout_scale, bypass_sched,
   sch_tree_scheme, lan_desc_cache, lan_tx_rs, lan_tx_use_cq) are
   internal tuning that the driver should pick. hw_debug_mask duplicates
   log levels. lan_tx_use_cq_for_vf does nothing, there is no VF
   support.
 - Values are not checked at probe. timeout_scale=0 makes every AdminQ
   setup time out, req_fec=9 silently means auto, sch_tree_scheme=5
   silently means 8.
 - RTE_PMD_REGISTER_PARAM_STRING needs a space between the arguments.

Patch 6: add LMAC/PHY initialization

 - dev_conf.lpbk_mode is tested in nse_dev_init() (nse_ethdev.c:2286),
   before the application can configure the port, so it is always 0.
   Handle it in dev_configure or remove it.

Patch 12: add VSI initialization

 - nse_free_vsi() only frees the VSI context if the AdminQ command
   works. During a high reset it always fails, so close leaks it.

Patch 14: add device lifecycle operations

 - RTE_ETH_RX_OFFLOAD_VLAN_EXTEND is advertised but never handled.
 - dev_conf.link_speeds is ignored. Honor it or return an error from
   configure.
 - If nse_vlan_offload_set() fails, nse_dev_start() returns with the
   queues still running.
 - 800G is reported as RTE_ETH_LINK_SPEED_400G; there is a 800G flag.

Patch 15: add Rx and Tx queue management

 - BUFFER_SPLIT is in rx_queue_offload_capa but not in
   rx_offload_capa, which must include all per-queue offloads.
 - nse_tx_queue_stop() disables the completion queue before the Tx
   queue that writes to it. nse_down() does it the other way round.
 - nse_tx_queue_start() does not remove the scheduler leaf if
   nse_vsi_start_tx_ring() fails. Call nse_vsi_stop_tx_ring().
 - nse_rss_update_lut_with_enabled_rx_rings() saves the modified table
   back to vsi->rss_lut. A deferred start queue is dropped from the RETA
   and never put back when it is started. It also ignores the error from
   nse_rss_set_lut().
 - nse_set_tx_function_flag() overwrites ad->tx_simple_allowed for each
   queue, so the last queue decides for all. It should only clear it.

Patch 18: add PF interrupt support

 - nse_pf_enable_irq0() writes 0xFFFFFFFF to OICR at the end of the
   interrupt handler. A cause raised after the handler read OICR, such
   as CORE_RESET, is lost.

Patch 19: add service task and AdminQ event handling

 - Drivers should not start their own threads. Once auto_reset is gone
   the event thread has no purpose; call
   rte_eth_dev_callback_process() from the service task.
 - AdminQ commands busy wait up to 2 seconds holding a spinlock, often
   from the EAL interrupt thread, and the LMAC/PHY lock is held across
   several of them. Any lcore calling into the driver spins for that
   long, and interrupts for all other devices are blocked.

Patch 20: add link status query and control

 - nse_dev_set_link_down() does nothing and returns 0. Implement it or
   remove it from dev_ops.
 - link_autoneg is set to RTE_ETH_LINK_SPEED_FIXED. That is bit 0 of
   link_speeds, value 1, which here means RTE_ETH_LINK_AUTONEG.
 - Use rte_eth_linkstatus_set() and rte_eth_linkstatus_get() rather
   than __atomic_compare_exchange_n().
 - With wait_to_complete and link down, nse_link_update() always waits
   the full second, even after the service task has answered. Break when
   NEED_UPDATE_LINK_INFO is cleared.

Patch 25: add statistics counters

 - RTE_ETH_DEV_AUTOFILL_QUEUE_XSTATS is set but stats_get ignores
   qstats, so all per-queue xstats are 0. Fill them or drop the flag.

Patch 26: add VLAN filter and offload support

 - nse_vlan_filter_set() always uses TPID 0x8100, and
   nse_validate_vlan() rejects anything but stag_ethertype. If firmware
   reports 0x88A8, every VLAN filter fails with -EINVAL.
 - Setting a PVID turns on Rx VLAN pruning in vsi->info. Clearing the
   PVID does not turn it off, so tagged packets are still dropped.

Patch 29: add reset support

 - nse_reset_detect_subtask() can busy wait 5 seconds (500 x 10 ms) in
   the EAL interrupt thread. Use an alarm and check again later.


Info

 - Unused code: the and/or/xor/hweight/set/test_and_clear bitmap
   helpers, exist_magic (written, never read), no_poll,
   vxlan_gpe_port and is_only_pf_in_dma (never set), the VF and
   SWITCHDEV_CTRL VSI types (never created), and about 200 register
   and field macros. Please drop these until something needs them.
 - The CQ is 262144 entries, 1 MB per Tx queue, for a ring of at most
   8160 descriptors. Can it be sized from nb_desc?
 - %pM in nse_switch_legacy.c is a kernel format. Use
   RTE_ETHER_ADDR_PRT_FMT.
 - No mtu_set, so the MTU can only be changed by configure.
 - Remove commented out code and // comments in nse_lmac_phy.c.
 - RTE_LIBRTE_NSE_16BYTE_RX_DESC is an undocumented compile time
   option. Pick one format.
 - RTE_PCI_DRV_PROBE_AGAIN is set but probing again does nothing.
