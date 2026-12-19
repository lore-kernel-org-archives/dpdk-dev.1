Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42E6606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 18:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=claWmZdq
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 045524006C;
	Sat, 19 Dec 2026 19:34:04 +0100 (CET)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [IPv6:2607:f8b0:4864:20::1029])
 by mails.dpdk.org (Postfix) with ESMTPS id 5F1484006B
 for <dev@dpdk.org>; Sat, 19 Dec 2026 19:34:02 +0100 (CET)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b9515fb1b8so1816054a91.3
 for <dev@dpdk.org>; Sat, 19 Dec 2026 10:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797705241;
 x=1798310041; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Y1FfGNI9ApejspSYPGO5lyYM8I0PcegndmAqdHsjTAg=;
 b=claWmZdqvnHTEjGRCi/sju7Y/cEp1pYPtKFN/SD7vpMzYoesR8qdRWivhEZFgaK3Un
 ZtIuvxh8Z7yYS4/r+I4a+cvCfkSQqYr9/eCgcvGsYiLWWAingHSOdpKGyj/Q2KqaEaCZ
 T8E3thcKIVz12XwBnf+auGRzS9F0f1W8CCsSzndQ7zzO5qVE2s/+NLzL745smB8Ph12D
 83Sz7lrvWQsrEm5JttgPxHJF4YjBUPc3QYNuPMLbwrvH/g4YOZh8AU+lPn1kb6NUsYWd
 D00vpfi6nikH9sbL0pG4FmPg1oSADiGCVoE1uRs7eb+XZjHz2Li2P87oExYewrIUSyoQ
 p3nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797705241; x=1798310041;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Y1FfGNI9ApejspSYPGO5lyYM8I0PcegndmAqdHsjTAg=;
 b=Ph6Lz662SgaVSc1px4Nv0UIa2sxtFOU65x67/nao/JTKiD2eOIytlDxYkwlFORpM2B
 kJH+XeRszFMNjMnjTN2/VPJ0zjxKfc5WZkX1yYPvL7gIwQ7bC52odDbViYMOqk2NtGoO
 y2c4DBwfa01HrOLU876YjOTwiUJiN06dqSA7V6hEGlclp6A1zSdQtFXkRQZ3RN+1GTOu
 q1bmiIrfyiBaB3jY16V9uaUT5JEvp2VDOHxdaNATCEDwJ6a0H94+t3yQLUwGgSs0wx2a
 J5IRpQ6L6Ma0OL1S30+RkN4KGngpseZxbxjD4xiZ5C4KN2H/abGq8cBTIZMU1DAPJeIv
 ztXA==
X-Gm-Message-State: AB4q+uFiu1/uM/ZsFAlNTQBqGAhQHsSHlCgAaWbvS7cmbwgW5EOqmOEL
 s6HyPrisx2jADLqAzmf/xkFcySe0La2kwkqZfoQqnbOm32AR+EwoeqZ/cbZ8qntlZ2ZMfFJS1DQ
 SJvajxyU=
X-Gm-Gg: AZFdTZcJC/fdrAQWvrXt7zxrpv9AF7e0QtdBsKHKzct7d9rROmRQgMzfKfODiQ5QJMy
 +9V3lTkJD96QVt99JSUj73OqhUvtvY+RHzcujpv2LjLS6G3R4wd+hBVbdAvDgGCvL3yFju9JxLR
 8bWvsHbrwjzwZtkftJEmneT7ztZdcGHRSJm15SvpbzvyxvRvDMmRIifsXQCxF9CfLIBgunY/vxP
 /gWcyUEt4mX4LqjSS0YOPNM1JTlLiDuZAT2If0Iu6Z7TidcN5LAwHfSdbGdStwMNU3P34SxIUUA
 SKuN0uT/kxKBhy9rNl1S5F5FNGLocMziJ4oavjayTqMKRrSxkrPRAt06jlFryZnTYDokbGdtZKY
 DClpGERSQbpm5p842+GNjUK3fCyiPZ1SUbj9OV74XQ45RXxhdDbNo79nCKbhdXt5JJ1tndyJKP0
 MwUbpNzhTr7s6rp/UZEROuHy5j8E2BE5FLYFPDgVRfZjHOcnB4th4rD7D2GHOGgcn4Iw7Dqw/cV
 SrhATzUI7szlK1DbIRTd4VdfsxRUPzfXpjNHUjeXsvw2FDwzSisW7ZIIAxs//GC6do92V5rO+W5
 tSHiZPTBxOjsk59qcYx65GNHhKPhrtdU4XLbeGygIV3pUPSjBY9xSvWsuiOqSZ/MGlpbGgFng4r
 qnbCF1qvpV0n3Ypic
X-Received: by 2002:a17:90b:510c:b0:3b9:b784:6817 with SMTP id
 98e67ed59e1d1-3b9b7846c52mr1870261a91.59.1797705240465; 
 Sat, 19 Dec 2026 10:34:00 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d34fc6csm1955811a12.23.2026.12.19.10.33.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 10:34:00 -0800 (PST)
Date: Sat, 19 Dec 2026 10:33:58 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Wenbo Cao <caowenbo@mucse.com>
Cc: dev@dpdk.org, Thomas Monjalon <thomas@monjalon.net>, Anatoly Burakov
 <anatoly.burakov@intel.com>, yaojun@mucse.com, dong100@mucse.com
Subject: Re: [RFC 00/26] net/rnpgbe: add Mucse N210 and N500 PMD
Message-ID: <20261219103358.2d2d93f4@phoenix.local>
In-Reply-To: <9DD8EFB94C1ED29D+20261219102129.927297-1-caowenbo@mucse.com>
References: <9DD8EFB94C1ED29D+20261219102129.927297-1-caowenbo@mucse.com>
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

On Sat, 19 Dec 2026 18:21:03 +0800
Wenbo Cao <caowenbo@mucse.com> wrote:

> This RFC proposes a Linux ethdev PMD for the physical functions of
> Mucse N210 and N500 Ethernet controllers. It supports the primary
> DPDK process.
> 
> N500 and N10 are different chip designs. The existing net/rnp PMD
> maps multiple N10 ports to a single PCI function. The proposed
> net/rnpgbe PMD creates one ethdev per function and uses the N210/N500
> BAR2 register layout, firmware mailbox and DMA rings. A separate PMD
> keeps these device-specific operations out of the N10 datapath.
> 
> The N210 and N500 share the same queue and MAC operations. The base
> layer selects the firmware mailbox offsets from the PCI device ID.
> 
> The series includes RSS and RETA configuration, MAC and VLAN filters,
> scattered Rx, MTU, flow control and statistics. Both Rx verification
> and Tx checksum generation cover IPv4 headers and TCP, UDP and SCTP
> over IPv4 and IPv6. SGMII copper ports support auto-negotiation at
> 10 Mbps, 100 Mbps and 1 Gbps.
> 
> On an earlier revision, I tested two N500 ports (8848:8308) bound
> to vfio-pci at 1 Gbps. Testing covered bidirectional packet integrity,
> port restarts, multi-segment Tx, scattered Rx, RSS and RETA updates,
> VLAN insertion and stripping, and Rx allocation failure accounting.
> 
> I would appreciate feedback on the proposed driver split and the
> queue stop and retry behavior, particularly when multiple queues
> share DMA status registers.
> 
> This series targets dpdk-next-net/for-main.

Had AI do a more detailed review before I looked at it.
Surprisingly, it agrees with me and Thomas that this it should be shared code.

Subject: Re: [RFC 00/26] net/rnpgbe: new driver for Mucse N210/N500

Applied to main (27.03-rc0). Every commit builds with gcc -Werror,
HEAD builds with clang -Werror.

Series-level
============

Warning: shared code with net/rnp

The firmware command set and mailbox protocol are the same as
net/rnp (GET_PHY_ABILITY 0x0601, GET_MAC_ADDRESS 0x0602,
LINK_STATUS_EVENT 0x0608, GET_LANE_STATUS 0x0610, SET_EVENT_MASK
0x0613, PHY_LINK_SET 0x0630, IFUP_DOWN 0x0800, DRIVER_INSMOD 0x0803),
and the ETH block offsets match too (RSS MRQC 0x92a0, key 0x92d0,
RETA 0xe000, VLAN filter ctrl 0x9118). Both drivers have the same
maintainer. Either share the base code (a common directory like
drivers/net/intel/common) or say in the cover letter why the two
cannot share it.

Error: link handling is far too complex (details in 15/26)

Link state needs a firmware query in link_update and a handler for
the mailbox event. This series adds a driver thread, a timerfd
registered as a fake alarm interrupt, three kinds of EAL alarm, a
pthread mutex, a generation counter and about 20 state bools in
struct rnpgbe_eth_port. Most of that code is there to recover from
problems the rest of that code causes, or from rte_eal_alarm_set()
failing on malloc. Drivers must not start their own threads.

Warning: defensive checks everywhere (details in 03/26)

Every register access checks bar2 against bar2_len, including the
Rx/Tx doorbells in the datapath. Callbacks check again what ethdev
has already checked. Rx refill and Tx check the DMA range of every
mbuf, although probe already calls rte_mem_check_dma_mask(56). All
of this costs cycles and makes the code harder to read, and none of
it catches a real error.

Warning: stop that can fail (details in 08/26 and 10/26)

On a drain timeout, queue stop and port stop keep the rings and
return an error, and the application is told to retry. No other PMD
does this. ethdev has no way out of that state either:
rte_eth_dev_close() releases the port even when dev_close fails. On
timeout, stop should force the hardware off (disable DMA or reset
through firmware) and then free everything.

Info: leftovers
- write-only fields: hw->vendor_id, hw->function, port->port_id,
  txq->port_id
- rnpgbe_fw_capability: pf_num is the only field used. fw_version
  could back a fw_version_get op.
- unused: RNPGBE_DMA_RX_Q_HEAD, RNPGBE_FW_CMD_GET_VERSION
- duplicates: RNPGBE_ETH_BASE defined in four .c files,
  RNPGBE_MAX_RX/TX_QUEUES in rnpgbe_dma.h and rnpgbe_pmd_ops.c,
  RNPGBE_MAX_FRAME_LEN (pmd_ops) and RNPGBE_MAX_FRAME_SIZE (hw.c),
  and struct rnpgbe_fw_request (fw.c) has the same layout as
  struct rnpgbe_fw_message (fw.h)

Info: documentation

rnpgbe.rst reads like implementation notes: MRQC bit 14/15
semantics, the drain timeout and stop retry rules, how
fw_link_query_fault works, the xstats sampling interval. Keep what
a user needs (devices, kernel modules, supported offloads, limits).
Most of the rest goes away once the issues above are fixed.


[RFC 03/26] net/rnpgbe: add hardware definitions and register access
=====================================================================

Warning: bounds check on every register access

  if (hw->bar2 == NULL || hw->bar2_len < sizeof(uint32_t) ||
          offset > hw->bar2_len - sizeof(uint32_t))
          return 0;

The BAR length is fixed per device. Check it once at probe against
the highest offset the driver uses, then make the accessors plain:

  static inline uint32_t
  rnpgbe_dma_read(const struct rnpgbe_hw *hw, uint32_t offset)
  {
          return rte_read32(hw->bar2 + RNPGBE_DMA_BASE + offset);
  }

The same applies to rnpgbe_*_check_bar() in mac.c, rss.c and
vlan.c, the offset table in rnpgbe_hw_start(), and
rnpgbe_dma_offset_valid() in queue setup and stop. Later patches
re-check values ethdev has already validated:
queue_id >= RNPGBE_MAX_*_QUEUES, vlan_id > 4095,
rte_is_valid_assigned_ether_addr() in mac_addr_set, and offloads
against capa in dev_configure. Remove those checks too.


[RFC 04/26] net/rnpgbe: add PF mailbox transport
=================================================

Error: busy wait of up to 4 seconds while holding a spinlock

  rte_spinlock_lock(&hw->mbx.lock);
  ...
  ret = rnpgbe_mbx_write_posted_pf_locked(hw, request, words,
          timeout_us, start, cookie);
  ...
          ret = rnpgbe_mbx_read_reply(hw, start, timeout_us, ...

timeout_us is RNPGBE_FW_CMD_TIMEOUT_US (4000000) and both loops call
rte_delay_us_block(). Any other caller, including an application
calling rte_eth_link_get_nowait(), spins on the lock for that long.
Commands only come from the control path, so a mutex is enough. The
interrupt handler can keep using trylock:

  pthread_mutexattr_t attr;

  pthread_mutexattr_init(&attr);
  pthread_mutexattr_setpshared(&attr, PTHREAD_PROCESS_SHARED);
  pthread_mutex_init(&hw->mbx.lock, &attr);
  pthread_mutexattr_destroy(&attr);


[RFC 06/26] net/rnpgbe: add firmware command interface
=======================================================

Warning: probe can stall for 44 seconds

  #define RNPGBE_FW_CAPABILITY_RETRIES	11

Each try can wait the full 4 s command timeout. If firmware has not
answered after one or two tries, fail the probe.

Info: rnpgbe_fw_cmd_exec() builds the request again inside a bare
{ } block, copying rnpgbe_fw_cmd_post(). Make it one helper that
fills a struct rnpgbe_fw_message.

Info: "return -(int)reply->error_code;" passes a firmware status off
as an errno. Map it to -EIO and log the firmware code.

Info: register 0x000c and the magic values written to it
(0xa0a40000, 0xa5a40000, 0x0f000f11) need named defines.


[RFC 08/26] net/rnpgbe: add Rx and Tx queue management
=======================================================

Warning: queue stop keeps the queue on drain timeout

  ret = rnpgbe_wait_drain(hw, mask, false, all, tx, nt);
  if (ret != 0)
          return ret;

The return leaves rxq/txq->stopping set and the rings allocated. The
application then has to retry the stop, and the doc spends a
paragraph explaining how. On timeout, write START=0, reset the DMA
engine if that is what it takes, and release the buffers. See the
cover note.


[RFC 09/26] net/rnpgbe: add basic Rx and Tx datapaths
======================================================

Error: tx_burst stops at a bad packet instead of dropping it

  invalid_packet:
          rnpgbe_count(&txq->errors, 1);
          break;

The bad mbuf is not freed and is not counted as sent. The
application gets it back and resends it on every call, so the queue
is stuck behind one packet. The segment-count check added in 25/26
also breaks out without counting. A short return is only for a full
ring. Free the packet and continue:

  invalid_packet:
          rnpgbe_count(&txq->errors, 1);
          rte_pktmbuf_free(mbuf);
          count++;
          continue;

The partly written descriptors are harmless because next_to_use has
not moved. Send the !rnpgbe_tx_segs_valid() case to invalid_packet
as well.

Warning: the queue state checks in the burst functions do nothing

  if (!rxq->started || rxq->stopping)
          return 0;
  if (!txq->started || txq->stopping)
          return 0;

These are plain bools written by the control thread, with no
ordering. They cannot stop a burst that is already running, and
dev_stop already installs the dummy burst functions. ethdev requires
the application to stop the datapath before a queue stop. Remove the
checks.


[RFC 10/26] net/rnpgbe: add queue lifecycle operations
=======================================================

Warning: PMD writes ethdev-owned state

  dev->data->dev_started = 1;     /* on start failure */
  dev->data->dev_configured = ret == 0;

ethdev sets dev_started from the dev_start return value. Setting it
when start fails tells the application the port runs when start
just failed. Clearing dev_configured to block a restart is a hack on
top of the stop that can fail. Once stop always succeeds, neither is
needed. Also drop the early dev_started = 1 in the success path. The
LSC callback can be held off with port->state, which already exists.


[RFC 11/26] net/rnpgbe: add basic queue statistics
===================================================

Info: memset(qstats, 0, sizeof(*qstats)) clears only entry 0, and
ethdev has already zeroed the array. stats_lock only serializes
stats_get against stats_reset, both control ops, so it is not
needed either.


[RFC 15/26] net/rnpgbe: support link status change events
==========================================================

Error: the driver starts its own thread

  ret = rte_thread_create_internal_control(&port->refresh_thread,
          "rnpgbe-lnk", rnpgbe_refresh_once, dev);

rnpgbe_refresh_alarm() also calls rte_thread_join() while holding
event_poll_lock. A driver must work in the threads it is given and
not add its own. Embedded users run with tightly limited threads.

Replace the refresh/recovery machinery: refresh thread, timerfd
retry_intr, rnpgbe_retry_event, the refresh_* fields, link_generation,
link_query_lock, incomplete_up/track_up. A sketch:

  link_update:   rnpgbe_fw_get_lane_status() and
                 rte_eth_linkstatus_set(); return the result
  mbx interrupt: read the event, set link status, raise LSC
  UIO INTx:      100 ms rte_eal_alarm poll that calls the same
                 handler
  dev_start:     enable events, then one lane status query

If the mailbox is busy, the trylock in the handler can simply
return. The next event, or the application's next link_update, will
pick up the change. A missed event is not worth a thread.

Error: interrupt is never acked

rnpgbe_dev_interrupt_handler() does not call rte_intr_ack(). With
vfio-pci in INTx mode (RTE_INTR_HANDLE_VFIO_LEGACY), or igb_uio with
intr_mode=legacy, the kernel masks the line after the first
interrupt. The driver only falls back to polling for UIO_INTX, so
link events stop after the first one in those cases. Ack at the end
of the handler:

  rte_intr_ack(pci_dev->intr_handle);


[RFC 17/26] net/rnpgbe: add multicast hash filtering
=====================================================

Info: RNPGBE_MAC_MAX_MC_ADDRS (32) limits a 4096-bit hash table for
no reason. A hash filter accepts any number of addresses.


[RFC 22/26] net/rnpgbe: add Rx VLAN stripping
==============================================

Warning: STRIPPED flag comes from reading the packet

  stripped = ether_type != RTE_ETHER_TYPE_VLAN &&
          ether_type != RTE_ETHER_TYPE_QINQ && ...

This reads packet data for every tagged frame, costing a cache miss
on Rx. It also gets QinQ wrong: when strip removes the outer tag,
the inner 0x8100 is still in the packet and STRIPPED is not set. The
queue already knows whether stripping is on:

  if (cmd & RNPGBE_RX_DESC_VLAN) {
          mbuf->vlan_tci = status & UINT16_MAX;
          mbuf->ol_flags |= RTE_MBUF_F_RX_VLAN;
          if (rxq->vlan_strip)
                  mbuf->ol_flags |= RTE_MBUF_F_RX_VLAN_STRIPPED;
  }


[RFC 25/26] net/rnpgbe: add Rx and Tx checksum offloads
========================================================

Warning: tx_burst writes into packet data

  if (segment != NULL || rnpgbe_tx_sctp_cksum_prepare(mbuf, true) != 0)

With burst == true this zeroes the SCTP checksum in the packet and
rejects shared and indirect mbufs. Fixing up headers is the job of
tx_prepare, which already calls the burst == false variant. Remove
the call from tx_burst.

Info: rnpgbe_rx_is_ipv4() walks up to 8 VLAN headers with
rte_pktmbuf_read() for every Rx packet when IPV4_CKSUM is enabled.
If the descriptor has an IPv4 indication (it has one for IPv6), use
it.


[RFC 26/26] net/rnpgbe: add extended statistics
================================================

Info: fw_link_query_fault reports driver health state, not a
counter. Drop it along with the link recovery code. Also drop the
mac_xstats.retry logic for a failed rte_eal_alarm_set(): log the
failure and move on.

Review-Result: ERROR
