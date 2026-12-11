Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC560606A325
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dYSPz946
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E043940E01;
	Fri, 11 Dec 2026 18:19:16 +0100 (CET)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by mails.dpdk.org (Postfix) with ESMTPS id D153C40DDC
 for <dev@dpdk.org>; Fri, 11 Dec 2026 18:19:15 +0100 (CET)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8d1aec63541so687945b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 09:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797009554;
 x=1797614354; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SJMn6GxlB+sxm8z7r42MH5AMC7EshwwKVYDcs+7y9SM=;
 b=dYSPz946CRssL0DbSyRxhJUH2GsfE0nqmPdVU60T161TVGKaBOq2WZF8Qg40t92mHA
 322c+sfDco7GEmHQJEHV5GKto7DClNWfvaEhYJihIV0i66zs+fjUn1RelyD7efHj61GU
 uC/C0VLfD0CYMqVCa6tkIyKAvSPp7wssyFGzxNZCEwfeDjjBP1QK2uQWoqe3l6uilx+5
 NsOZP56IBROBgXIjfEgiu8t3lKMhhIN4UIhWxPeP0VisbCFw9LNkO+8Cu/ufX+Sgzi2K
 d+uh7ZJ5thNjP9G9bmJS1FuAaR8mswCWJ72ZngjZfeEGdjIT9aChqcg/bfpFU8vNQDZI
 1+rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797009554; x=1797614354;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SJMn6GxlB+sxm8z7r42MH5AMC7EshwwKVYDcs+7y9SM=;
 b=E+XEPLJmqI2n31FGE36+2ALt7lY8RVoxJXJHh4nvB2tOWfFPEg/YOWTkkntNZooz+W
 ixIX5x3JYy8mQkUMxwsUoCctdWmPzVHWrLobdu3IC6lKdW7RCd9uuNEw6Llx9QU+VRbt
 /JTNT7TCZdGTDWcPBU46EWpbw1VusegV1QBd6CTnHB4XAJe/NuXKXbzoGf7oTdmwHJdm
 z5OnfAmnJetIfIg65gBugMgQ+mTAJHAWmVDkbAN7mQHLvDfxADA1BEZXGc+8k4jj9WQt
 szmKv04Nger6DB5Ha9xoGQdLj128Ton8A0t18gZ1Cyf4o/iMKg1l2n1It9g/VcB4Gxpv
 vy0g==
X-Gm-Message-State: AB4q+uF1BBliiprfsdPYdDyhy6g+kYMlUtqTQ5cZ9mGqyHjyAnK7z1W8
 AyvqO86vuhwy/Yu8jVkjatGucScFTG18BrX5NKmLT+A0Y2E6/zK55oVkuIFIMrb8SQI=
X-Gm-Gg: AZFdTZcdYgSSbVbQditwg6ckKRX5xgQ3Fh7b8TPIrfHNM4Qogqn43yLIciLHTmN6xnI
 hOZq0jDk7vuO6dXrbUjGg1eINCfEKy7CpUF1NbYJly2EcrHcJvxCFse/mRXRKbVBzO4q48d+plh
 8hyeLT81va8Hsz+8ptYDz+STKjmaN6cVbjhpxZuhi0KbC7nKOjYeilQVyVyRd/KlT8biSPEvSox
 HZNI8fUc5IPMwrCbd79o/XZLMDTOyKgPAIuBflC2wV4Xh+7bZW1VLIm7Rc4fEPtuoW5MJR7PqrG
 IZXhcuvYG75qtbJ4VxlYTg6By6bx5fUBZk9VUceTnneQEwJ4wtgRMwQQkXT++OebV2qahtvywv0
 uBKLznuKmP1pk5sZYUUYDpdsYMGYFvJBi2bUBH5mORQgL1H8TvcA3BVzKD1gFg8Kmkx9b5RxCMe
 /Tvo8/gS233jJhJM+Yc6j2tRgiLS4MKEuXkJ7oVZoE9rSxEOyk33fT11UozSiFzu8CzOas2NjLB
 JnTl8PbtukdiwXrOoEgBH70UdVWtwF0vKZKtRjE12JH07+6wnyzNTyGSkpMATHWxHuJfLEAULZa
 0qSGUIEusU5JLZcCGmkb8lIkJdoFiFKmrhUtQEn/esxdXqfLyuW30zCiui6B4ELv/Y59TcIv
X-Received: by 2002:a17:90b:2d07:b0:3b0:a9de:9884 with SMTP id
 98e67ed59e1d1-3b8ba834a49mr2906965a91.40.1797009553789; 
 Fri, 11 Dec 2026 09:19:13 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf003da1sm4671210a91.6.2026.12.11.09.19.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:19:13 -0800 (PST)
Date: Fri, 11 Dec 2026 09:19:12 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Prashant Gupta <prashant.gupta_3@nxp.com>
Cc: dev@dpdk.org, jun.yang@nxp.com
Subject: Re: [PATCH v2 0/6] DPAA2 Rx and event Rx fixes (part 1)
Message-ID: <20261211091912.2d064240@phoenix.local>
In-Reply-To: <20261211130356.88574-1-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-1-prashant.gupta_3@nxp.com>
 <20261211130356.88574-1-prashant.gupta_3@nxp.com>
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

On Fri, 11 Dec 2026 18:33:50 +0530
Prashant Gupta <prashant.gupta_3@nxp.com> wrote:

> This series is the first part of the v2 DPAA2 fix set.
> 
> The original series was split into multiple smaller series to simplify
> review. This part contains fixes related to Rx annotation handling,
> event Rx processing, flow item allocation, VLAN metadata propagation,
> scatter-gather conversion, and DPAA2 event priority mapping.
> 
> Changes in v2:
> - Split the original 60-patch series into smaller reviewable sets.
> - No functional changes in this subset.


Still a warning and some other info messages from AI review.
These all look like worth fixing.

Subject: Re: [PATCH v2 0/6] net/dpaa2: Rx and event Rx fixes

Series applies cleanly to main and each commit builds with
-Dwerror=true (bus/fslmc, net/dpaa2, crypto/dpaa2_sec, event/dpaa2).
All Fixes: hashes resolve to the named commits.

Patch 1, 3, 4 and 6 look correct. Comments on 2 and 5 below.


[PATCH v2 5/6] net/dpaa2: fix VLAN metadata for scattered Rx

Warning: segment walk in dpaa2_dev_rx_parse_vlan() hides a converter bug

  The open-coded walk exists because, per the comment, the FD length
  can exceed the assembled SG chain. If that can really happen, the
  bug is in eth_sg_fd_to_mbuf(): it hands the application an mbuf
  whose pkt_len is larger than the sum of data_len, and any later
  rte_pktmbuf_read() or checksum walk by the application will run
  off the end of the chain. Guarding only the VLAN read does not fix
  that.

  Either the hardware guarantees FD length == sum of SGE lengths, in
  which case drop the walk and rely on rte_pktmbuf_read() (it already
  checks off + len against pkt_len), or it does not, in which case
  validate in eth_sg_fd_to_mbuf() while building the chain, e.g.:

	uint32_t total = first_seg->data_len;
	...
		total += next_seg->data_len;
	...
	if (unlikely(total != first_seg->pkt_len)) {
		DPAA2_PMD_DP_DEBUG("SG length %u != FD length %u",
				   total, first_seg->pkt_len);
		first_seg->pkt_len = total;
	}

  (or drop the frame and count an error).

Info: rte_pktmbuf_read() result can be used directly

  The "if (tci != &outer_tci) memcpy(...)" step is not needed. The
  returned pointer is valid either way:

	const rte_be16_t *tci;

	tci = rte_pktmbuf_read(mbuf, outer_offset, sizeof(*tci), &outer_tci);
	if (tci == NULL)
		goto invalid_vlan;
	outer = rte_be_to_cpu_16(*tci);

  Same for the inner TCI.

Info: commit message omits the packet type fix

  The patch also changes pkt_type from |= to = for the L2 types.
  L2 ptypes are an enumeration, not bit flags: RTE_PTYPE_L2_ETHER
  (0x1) | RTE_PTYPE_L2_ETHER_VLAN (0x6) == RTE_PTYPE_L2_ETHER_QINQ
  (0x7), so every single-tagged frame was reported as QinQ. That is
  a user visible bug worth a sentence in the commit message, since
  this is going to stable.


[PATCH v2 2/6] net/dpaa2: fix Rx annotation fast-path checks

Info: word3 layout comment disagrees with the rest of the driver

  The new comment says FAFE is one byte (bits 40-47) followed by a
  reserved byte (bits 32-39). dpaa2_ethdev.h has
  DPAA2_FAFE_PSR_SIZE 2, and this header still has
  FAF_EXTN_RESERVED() masking bits 32-46 and
  FAF_EXTN_IPV6_ROUTE_HDR_PRESENT() at bit 16. One of these is
  wrong. If FAFE really is one byte, remove or fix the stale
  FAF_EXTN_* macros in the same patch so the header is consistent
  with DPAA2_ANNOT_WORD3_FAFE_MASK.

  Also consider defining FAF_SP_VXLAN_PRESENT (added in 5/6) from
  FAF_VXLAN_FRAM rather than a bare BIT_POS(27), so the two numbering
  schemes cannot drift.
