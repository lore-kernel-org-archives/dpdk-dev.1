Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319BF606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 17:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IrsRNJ6d
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CF64E402DF;
	Wed,  9 Dec 2026 18:37:04 +0100 (CET)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by mails.dpdk.org (Postfix) with ESMTPS id 7D2114028E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 18:37:03 +0100 (CET)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f04b676219so8621905ad.0
 for <dev@dpdk.org>; Wed, 09 Dec 2026 09:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796837822;
 x=1797442622; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6ignJvBlZ/If7zW7UcA1jhO6sF4w0y8UxHguX0g/F/o=;
 b=IrsRNJ6dK7SvTCATY1IpPiKnwuldQT+YRZn4ig2BAZ9yOSyweGWc5EqqH7GiXkciqF
 DHOEL8j6GUDsnbt85RZPOWJ2WAgI2u8lTOhY8+/5UHyp+1KpLvXntOUv/4/3pP+9478p
 MsfPtDq10OMyEE+rburHFpAhhO2mwcGtNqXAEbPYX4Z3CBLBhkkgBH3j303qh3ukR9i9
 8Fsh8WX+ib1ZO5KXLbeqJ/icZONontKqUWHsZYqFsyLj9khDm3NugOLPZn4nGrW712R2
 Y72nWejB4ndjeKGkirVA52R42lNyOvcCa672CfGPykLjcMjBCTW/iGMSSLfzYp6yEZN6
 NJJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796837822; x=1797442622;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6ignJvBlZ/If7zW7UcA1jhO6sF4w0y8UxHguX0g/F/o=;
 b=jGuuri5qRWf9Ci9VaUOf+DxZma1z12G5+4qy/SdoRxnVIn+bxrIvbk9ISNMhA5Vyxk
 q9ksKA+ExEcwaKWwOfo3YAkuHxg6mD8rv8xIyanAxcyreUc5kpvxVsKxAMQeHX+rMEgT
 4rR45SvWkYCaiz6Ak/lwNV6RKEiutrCauV/lqniFHRjmgWAMnhKa9IAYecVanUBL22/4
 x6mxntkQ0tfNP0N9sK/r/ZlUCb2n8bj1BDhnyf9w2Aacu27FsWm3FTLANhxU2qSXXAjj
 ukPZM2QDvcGmnYm/HSVJ/doik2sdzs2FyfK5JDm+Su0IivihXbLQ0k5fqnyQepeX8MK9
 JIGQ==
X-Gm-Message-State: AB4q+uE/YdzN3vGG+Lgv9uQjq9N/c3LGCEEvtjiKQ1DJm7sTbiq20N1z
 qOX/mSnQLDz44x+Gi2LsNrlPxR7T4q/f1L1UcwVERkBJEwj4HT+ANm/ocRfNbxZoyv8=
X-Gm-Gg: AZFdTZeI9xMna4lIPfQomTtpqQsnV7pz7PFJuNTKxXiYGTHnz0UNsgBtxYtS4kQC1xI
 1JfnXqt4tDC63F6mb59tDZksdPCx2GZlO6+DLN0qPbeyEVw0Y04sdXFnKENiIjHa9d6oqGCFeRO
 OG+5fFocR4BEnWoTZalwotA5ift4bPk8zjVibhi4StLMwYuIoaeXWH8Ry+2zntI6At7LXHpBgth
 SndCoGorBg3sqK5IKJ5niUKNflaQ7RUI4hcEbajh7BeZv73kxbycKSGpS7tHsrS4wPoLlM+DJbA
 bBZw0qx8/xARVWJoI3426B20hwelHDa0aac/8aOzPmgQ5nsqm1eeGh9HLse2PeG+aesWje/aAaa
 nzFhPgg/ICYnXs8hr1nKR6CXg9zxgUGTHLPfeK/qcgg+uJYgOt8H5FY3pFJi4TJaoRiEf0Ea3uP
 AAtM1J7v6/dRNNVb0Dwcgm2xHsmtPmpEiZkhe0SKdEOJoOtIenChjRF3riavhEa8vuGiqsI/Qrp
 AstdoeKa1TIx6h0WogU9RjnKWCL3/URXafRR6u9kL61o5wAR+vpGEGIKGFHpPGVODwpo26RBH8F
 mCGB4K+wBJTao7OUJ0m2X6mtSJahUwqNEilCaFu0b02hg/t75wmdVUmTkxnXriV1Tk898no=
X-Received: by 2002:a17:902:ec81:b0:2f4:2506:fc60 with SMTP id
 d9443c01a7336-2f42c5725d1mr39530765ad.32.1796837821595; 
 Wed, 09 Dec 2026 09:37:01 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3f6b08sm21334485ad.64.2026.12.09.09.37.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 09:37:01 -0800 (PST)
Date: Wed, 9 Dec 2026 09:36:59 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
Cc: dev@dpdk.org, Hariprasad kelam <kelam@qti.qualcomm.com>
Subject: Re: [PATCH v2 0/5] net/qcom_ethqos: add new PMD
Message-ID: <20261209093659.77f654eb@phoenix.local>
In-Reply-To: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
References: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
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

On Tue,  8 Dec 2026 14:02:33 +0530
Kiran Patchala <kiran.patchala@oss.qualcomm.com> wrote:

> From: Hariprasad kelam <kelam@qti.qualcomm.com>
> 
> This series adds a poll mode driver for the Synopsys DesignWare Cores
> Enhanced Quality-of-Service (EQoS / GMAC4) Ethernet MAC as integrated in
> Qualcomm SoCs, e.g. on the Shikra EVK.
> 
> The device is enumerated by the platform bus and bound to vfio-platform.
> The kernel driver is only used for clock and PHY reset before the PMD
> takes over. The device DMA is not cache-coherent, so the driver is
> built for 64-bit Arm Linux only.
> 
> Supported features:
>  - single Rx and Tx queue (DMA channel 0), 64..1024 descriptors
>  - IPv4, TCP and UDP checksum offload on Rx and Tx
>  - link status through the DP83867 PHY over MDIO (1 Gb/s only)
>  - promiscuous mode, MAC address set, firmware MAC address at probe
>  - basic statistics
>  - DMA address width check at probe
> 
> Series layout:
>  1. skeleton: build files, register definitions, probe and remove
>  2. link status, promiscuous mode and MAC address ops
>  3. Rx and Tx queues, device start and stop, and data path
>  4. basic statistics
>  5. driver guide, feature matrix, MAINTAINERS and release notes
> 
> v2:
> - Addressed AI review comments
>   restrict only for arm64 compilation
>   Descriptor cache maintenance races with DMA write-back
>   TX ring can be filled completely, then the queue deadlocks.


More AI review comments, I haven't done a detailed human review yet.

Review: [PATCH v2 0/5] net/qcom_ethqos: new PMD for Synopsys DWC EQoS

Applied to main (ddb3b0c) and cross-built for arm64 at every commit;
bisect is clean.  Findings below are against the post-apply source.


ERRORS
======

Patch 1 (skeleton): double free of dev_private
----------------------------------------------
Two paths free dev_private and then call release_port, which frees it
again:

    rte_free(priv);
    rte_eth_dev_release_port(dev);

and in ethqos_platform_remove():

    ethqos_eth_close(dev);
    rte_free(dev->data->dev_private);
    rte_eth_dev_release_port(dev);

rte_eth_dev_release_port() does rte_free(eth_dev->data->dev_private)
(lib/ethdev/ethdev_driver.c).  Patch 3 removes both rte_free() calls;
fold that into patch 1 so the series never carries a double free.


Patch 3 (data path): Rx ring stalls for good when a burst drains it
-------------------------------------------------------------------
    pending = (tail + rxq->nb_desc - rxq->rx_refill) % rxq->nb_desc;

A count of nb_desc aliases to 0, so the one case that most needs a
refill does not get one.  After dev_start the Rx tail register is set
one past the end of the ring, so the DMA can fill all nb_desc
descriptors; a burst with nb_pkts >= nb_desc then consumes all of
them, tail wraps back to rx_refill, pending is 0 and nothing is
refilled.  Every later burst sees sw_ring[tail] == NULL, returns 0 and
again computes pending == 0.  Rx is dead until the port is restarted.
nb_desc may be 64 (the advertised minimum) and testpmd allows a burst
of up to 512, so this is reachable, not theoretical.  Sustained mbuf
allocation failure reaches the same state by letting the gap grow to
nb_desc.

Track the count instead of deriving it from the two indices:

    /* in struct ethqos_rx_queue */
    uint16_t nb_hold;

    /* on each descriptor consumed, including the error/context path */
    rxq->nb_hold++;

    /* at the end of the burst */
    if (rxq->nb_hold > 0)
        rxq->nb_hold -= ethqos_refill_rx_ring(rxq, rxq->nb_hold);


Patch 3 (data path): Tx reclaim keys on CURTXD, not on the OWN bit
------------------------------------------------------------------
    uint16_t hwci = ethqos_tx_dma_slot(txq);
    uint16_t i = txq->tx_free;
    ...
    while (i != hwci && txq->sw_ring[i] != NULL) {

CURTXD is the descriptor the DMA is working on, not a completion
indication.  With PBL 32 and PBLx8 the engine fetches descriptors well
ahead of the data it has read, so a descriptor below CURTXD can still
have OWN set.  The mbuf is freed back to the pool and reused while the
DMA may still read its buffer.

The completion indication is TDES3.OWN cleared on write-back, and the
loop already reads des[3] for the error summary, so gate on it:

    while (i != txq->tx_tail && txq->sw_ring[i] != NULL) {
        uint32_t des3;

        ethqos_dcache_inval_line(&txq->tx_ring[i]);
        des3 = rte_read32_relaxed(&txq->tx_ring[i].des[3]);
        if (des3 & TDES3_OWN)
            break;
        if (des3 & TDES3_ERROR_SUMMARY)
            txq->tx_errors++;
        ...

That also removes the MMIO read from the Tx fast path, which the Rx
refill comment already identifies as something to avoid.


Patches 1 and 3: Rx pkt_len includes the 4-byte FCS
---------------------------------------------------
Patch 1 enables pad/FCS stripping with ACS only:

    value |= GMAC_CONFIG_IPC | GMAC_CONFIG_ACS;

ACS strips pad and FCS only when the frame's length/type field is less
than 1536, so it does nothing for Ethernet II frames.  CRC stripping
for type frames is a separate bit (CST, bit 21), which the driver
neither defines nor sets.  Patch 3 then uses the descriptor length as
is:

    pkt_len = des3 & RDES3_PACKET_SIZE_MASK;

RTE_ETH_RX_OFFLOAD_KEEP_CRC is not advertised, so every Ethernet II
frame is handed to the application 4 bytes too long and ibytes is
inflated by the same amount.  This is why stmmac subtracts ETH_FCS_LEN
unconditionally on dwmac4.

Add the bit and set it:

    #define GMAC_CONFIG_CST            RTE_BIT32(21)
    value |= GMAC_CONFIG_IPC | GMAC_CONFIG_CST | GMAC_CONFIG_ACS;


Patches 1 and 3: Rx accepts a mempool too small for the maximum frame
---------------------------------------------------------------------
    dev_info->min_rx_bufsize = RTE_ETHER_MIN_LEN;

ethdev only checks the pool against min_rx_bufsize, so a pool with a
256-byte data room is accepted.  Patch 3 then programs RBSZ from that
size:

    bufsz = (rte_pktmbuf_data_room_size(rxq->mb_pool) -
             RTE_PKTMBUF_HEADROOM) & ~3u;

A 1518-byte frame is split across descriptors, and the Rx burst never
looks at RDES3_FIRST_DESCRIPTOR or RDES3_LAST_DESCRIPTOR (both defined
and unused), so each fragment is delivered as a complete packet with
a length taken from a descriptor where it is not valid.  Scatter Rx is
not supported, so the configuration has to be rejected:

    dev_info->min_rx_bufsize = RTE_ETHER_MAX_LEN;

RBSZ is also a 14-bit field: a data room above 16383 is silently
truncated into it.  Clamp it and advertise the limit with
dev_info->max_rx_bufsize.


WARNINGS
========

Patch 3: ETHQOS_CACHE_LINE is hardcoded and nothing checks it
-------------------------------------------------------------
    #define ETHQOS_CACHE_LINE		64

The whole non-coherent scheme rests on one descriptor per cache line,
but the only check is

    static_assert(sizeof(struct ethqos_desc) == ETHQOS_CACHE_LINE,
                  "one descriptor per cache line");

which compares the struct against the driver's own constant and passes
unconditionally, since the struct is explicitly __rte_aligned(64).  On
a part whose architectural line is 128 bytes, dc civac on one
descriptor also discards or writes back its neighbour, which is
exactly the hazard the comment says the layout avoids.  Nothing fails;
descriptors are corrupted at run time.  The build the guide
recommends, --cross-file config/arm/arm64_armv8_linux_gcc, sets
RTE_CACHE_LINE_SIZE to 128, so the mismatch is not hypothetical for
anyone following the doc.

Read the line size at probe and refuse the device rather than trusting
the constant:

    uint64_t ctr;

    asm volatile("mrs %0, ctr_el0" : "=r"(ctr));
    if ((4u << ((ctr >> 16) & 0xf)) > ETHQOS_CACHE_LINE) {
        ETHQOS_PMD_ERR("D-cache line is larger than %u bytes",
                       ETHQOS_CACHE_LINE);
        return -ENOTSUP;
    }


Patch 3: dev_stop frees buffers without waiting for the DMA
-----------------------------------------------------------
    ethqos_dma_stop(priv);
    /* the DMA no longer touches the rings, so the buffers
     * can be released */
    if (priv->txq[0] != NULL)
        ethqos_tx_ring_free_mbufs(priv->txq[0]);

Clearing ST and SR stops new descriptor processing; it does not mean
the engine is idle.  The Rx descriptors are left with OWN set and
their IOVAs in place, so an in-flight write lands in a buffer that is
back in the mempool.  Poll DMA_CHx_Status for the stopped TPS/RPS
states (with a bounded timeout) before freeing.


Patches 1 and 3: dev_info MTU limits are inconsistent
-----------------------------------------------------
dev_infos_get sets max_rx_pktlen to RTE_ETHER_MAX_LEN but leaves
max_mtu at the ethdev default of UINT16_MAX, so the port advertises a
65535-byte MTU it cannot carry, and eth_dev_get_overhead_len() falls
back to a guessed overhead.  Set both:

    dev_info->min_mtu = RTE_ETHER_MIN_MTU;
    dev_info->max_mtu = RTE_ETHER_MTU;


Patch 5: features matrix is missing Unicast MAC filter
------------------------------------------------------
mac_addr_set is implemented and dev->data->mac_addrs is populated,
which is the mapping for that feature in features.rst, but
qcom_ethqos.ini does not claim it.  Add:

    Unicast MAC filter   = Y


Patch 5: guide does not match the code
--------------------------------------
- "On probe, the PMD maps MMIO resources, sets RGMII IO macro timing,
  programs DP83867 RGMII internal delays via MMD indirect access".
  ethqos_rgmii_id_1g_init() and ethqos_phy_rgmii_id_init() are called
  from dev_start, not probe; probe only enables the functional clock,
  checks the DMA mask and reads the MAC address.

- "Per-queue packet and byte counters (stats_get / stats_reset)".
  ethqos_stats_get() does RTE_SET_USED(qstats) and reports port totals
  only.  Either drop the claim or fill qstats for queue 0, which is a
  few lines given there is one queue.

- The testpmd example passes --vdev="" and shows
  "Port 0: 02:02:02:02:02:02".  Platform devices are probed by the bus
  and need no --vdev, and the hardcoded 02:... address was replaced in
  patch 2 by the firmware address with a random fallback.


INFO
====

Series: patch 3 repairs patch 1
-------------------------------
Besides the double free, patch 3 turns dev_rx_offloads_sup and
dev_tx_offloads_sup const, adds the Rx TCP/UDP checksum capabilities,
changes rx_desc_lim.nb_align from 4 to 1, switches the default ring
size from ETHQOS_MAX_RING_SIZE to ETHQOS_DEFAULT_RING_SIZE, drops
DP83867_PHYCTRL and the addrs == NULL arms of the two chan_base
helpers, and moves ethqos_rgmii_func_clk_en() verbatim.  Squashing
those into patch 1 leaves patch 3 as the data path alone and makes the
intermediate state honest.

Patch 3: leftovers
------------------
RDES3_FIRST_DESCRIPTOR, RDES3_LAST_DESCRIPTOR and
TDES3_CHECKSUM_INSERTION_MASK are defined and never used; rxq->mz,
txq->mz and txq->port_id are assigned in queue setup and never read
(release goes through rte_eth_dma_zone_free by name); the return value
of ethqos_clean_tx_ring() is computed and discarded.

Patch 3: divisions in the fast path
-----------------------------------
rx_desc_lim.nb_align is 1, so nb_desc can be any value in 64..1024 and
every "% rxq->nb_desc" and "% txq->nb_desc" in the burst functions is
a real divide.  Requiring a power-of-two ring and masking is the usual
trade.

Patch 1: PHY address is a board constant
----------------------------------------
    #define ETHQOS_MDIO_ADDR	7

The driver already reads PHYSID1/PHYSID2 and warns on a mismatch;
scanning addresses 0..31 for a responding PHY would make the driver
work on another board without a devarg or a rebuild.
