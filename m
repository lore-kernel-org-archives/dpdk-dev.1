Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31855606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 18:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PNi9ZEE8
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D36FA4028D;
	Tue,  8 Dec 2026 19:32:49 +0100 (CET)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 6C22B4028B
 for <dev@dpdk.org>; Tue,  8 Dec 2026 19:32:48 +0100 (CET)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8c700d6cc0bso708266b3a.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 10:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796754767;
 x=1797359567; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VRshlxxFoU+6JHFI3cUrma3cFdoU1UBLzmpK2yYKv0I=;
 b=PNi9ZEE876LboVzgFpW1qkTw3S5uB5tzdmjjyE4L2Z/BDhFyiQ/PC5ramQoEcJGCmR
 4sbjDTPgYTdxEvZ8Ima2zz4oDeXwZGKOdFxqpmTUfB42cizGnYxVS6Xl+U0wTRWnBW1C
 EQqTx0ULd3T1Epglr3yneyV2W2xMtXpmPAYwmaIDs/go2zvZLs54oYLdCNNFczObN2Vj
 CgsQWJOXpi6PJATn9a3JGbRSw10wqIXQekNyrIHTzdYPqDAkZ4TofBtGSViFbIjOr1+/
 wt4JA09JW73AIoJmAsa6uVj4DGbEc1lXkBXz7TZiAq6A/y41QvkJ7bs/W9bFh50h2Aeh
 Q1VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796754767; x=1797359567;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VRshlxxFoU+6JHFI3cUrma3cFdoU1UBLzmpK2yYKv0I=;
 b=GY2ZLCPlYMo/DaSycQ4giXAzhaubNkV6sppKOq+ZXlnZ3YrYqit8mZarZibMVMEjlu
 b57eo8ypi0Qqo+Fid4Lb/jFq/zVH9X+pq/7lJrVX8ZEVIPEyKcNfFqmKwCp4XMAcli74
 i1SmalNBUDGfomWYP/XPPExh6xrGp4ANeiKyhrRjVdybk4XbUjeHYZM1kjr/8LQ7mGcy
 7kS2BFmRSJkE59KePHj5DKB0huxyUvGvQw31IH0c4fcDnr2jLHKAfY7W9qhieVVT3knP
 0Gj7L3D5twBYDd98zfki1pXB75Q4wwf0bB4bueGQd41r1/o7KfxgDRn8QP/4z2bwU4+T
 p4Wg==
X-Gm-Message-State: AB4q+uEFlI6/J92uuLd0dGzcFpLMRGx1yJXWEcVAX0VbVGrl8xcwAgx5
 19QTcCbEhLQ5IqjYhlbvI23C3LMS6QDssZKZ99UfgHmPxS8OjIJRlVwm5HFnHrxuSQg=
X-Gm-Gg: AZFdTZdmFNOahjkqqxMHtVepyE483sVGTvvzaRrwZufOyY6OaQUUejk6x8cC/DnAHVx
 Xokz5RzKsqlfhWcdds5FquVXpkhaFr/FUvBEJNm2uuKAZekUSp+IJXGLj7hnP+6InsRovwjW4/e
 N3+Gv2LCl7NL3LCvM4x6tT/zIF/G0MCia99pRefxicg+abi+M9NWpa5SIRG+yxmfaPtZQZPKU9w
 YVEFoKF4JkzR1DWhIIb9//l3XyRwYbN090TrvvCatiqR8r+KkXM1OLA0wBFqEnDKMxrQoW+aBIH
 MxLtO/mhb9ErlUJAJzi+o0QMwlXvWdbbEzPiBVMW0mVdLP6VbYTj8SSStHv4xmKEyU4caM5X4FN
 rUZsU2rQ3PLV5cg2Lno/yp4dbrevuci7t+LjcUZPPCe4vwmEnxIbQ2lzADRC5NghBkTrUSZqVpR
 nXoJoEDWlzx5cBOVDvFqTxYRilWoj9gWgm4mKNXTjnZPzj5OpDex4aFXoiNiFE4j9ssjQypscyf
 Yg8G/X/fYGp9BCwhpCALmjXhe8527kjSq8Y82LK0K42nBntJg+U9yIlpjZ1Vz9vKAf9braBfHf7
 AJ556s1fFV9ooPzbjPH2OIiszb4fNFvs6A09OKlgxUdaaJyG7L22ue+UTcqCJQFeVIODhjKtC3q
 YENz+jm4aTjJBFEY=
X-Received: by 2002:a17:90a:dfcf:b0:3a8:337d:228a with SMTP id
 98e67ed59e1d1-3b86f1172d9mr350011a91.6.1796754766801; 
 Tue, 08 Dec 2026 10:32:46 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b870addfe2sm286700a91.12.2026.12.08.10.32.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 10:32:46 -0800 (PST)
Date: Tue, 8 Dec 2026 10:32:44 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Scott Mitchell <scott.k.mitch1@gmail.com>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com
Subject: Re: [PATCH v11 0/8] net/af_packet fixes and Tx features
Message-ID: <20261208103244.4190478c@phoenix.local>
In-Reply-To: <20261208082459.27417-1-scott.k.mitch1@gmail.com>
References: <20261204160128.17277-1-scott.k.mitch1@gmail.com>
 <20261208082459.27417-1-scott.k.mitch1@gmail.com>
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

On Tue,  8 Dec 2026 00:24:51 -0800
Scott Mitchell <scott.k.mitch1@gmail.com> wrote:

> Fixes for af_packet ring handling and for a Tx burst that could block,
> then a Tx cleanup and software checksum offload.
> 
> Patches 1-3 and 6 are fixes for stable, and 4 tests them. 5, 7 and 8
> are not for stable.

1-7 are fine, I would rather that af_packet use PACKET_VNET_HDR
to get real checksum offloading.

AI review had info items only.

Review: [PATCH v11 0/8] net/af_packet Tx fixes and checksum offload
Submitter: Scott Mitchell <scott.k.mitch1@gmail.com>

Applied to main at ddb3b0c4 (27.03-rc0) with git am, no conflicts.
Every commit builds with -Dwerror=true: gcc, gcc with
enable_stdatomic=true, and clang with enable_stdatomic=true (driver
and app/test object). Fixes: hashes resolve to the named commits.
The unit tests were not run (they need root and a TAP device).

No errors or warnings. The items below are Info only.


Info
====

[PATCH v11 3/8] net/af_packet: fix maximum Rx packet length

  +	rx_dropped_total += internal->rx_queue[i].rx_dropped_pkts +
  +			    internal->rx_queue[i].rx_dropped_dp;

  Datapath drops (truncated frame, oversized without scatter) are
  still reported as imissed together with the kernel ring drops.
  With ignore_outgoing off, the host's own GSO sends now raise
  imissed, which reads as "application is not polling fast enough".
  With the counters now split, the datapath one fits ierrors better:

	stats->imissed = rx_missed_total;	/* rx_dropped_pkts */
	stats->ierrors = rx_dropped_total;	/* rx_dropped_dp */

  check_rx_dropped() in 4/8 would then test stats.ierrors. Fine as a
  follow-up; no need to respin the stable fix for it.


[PATCH v11 5/8] net/af_packet: reject invalid ring parameters at probe

  +	"%s: invalid AF_PACKET MMAP parameters: blocksz=%u framesz=%u framecnt=%u",

  Six different rules share this one message, so the user still has
  to work out which one was broken, which is the complaint the commit
  message makes about the kernel's EINVAL. One message per parameter
  is enough:

	if (blocksize % getpagesize() != 0 || blocksize > INT_MAX) {
		PMD_LOG(ERR, "%s: blocksz %u must be a multiple of the page size, below 2GB",
			name, blocksize);
		return -1;
	}
	if (framesize < ETH_AF_PACKET_RX_FRAME_OVERHEAD + RTE_ETHER_MIN_LEN ||
	    framesize % TPACKET_ALIGNMENT != 0) {
		PMD_LOG(ERR, "%s: framesz %u must be a multiple of %u, at least %zu",
			name, framesize, TPACKET_ALIGNMENT,
			ETH_AF_PACKET_RX_FRAME_OVERHEAD + RTE_ETHER_MIN_LEN);
		return -1;
	}
	if (framecount % frames_per_block != 0 || ring > UINT_MAX / 2) {
		PMD_LOG(ERR, "%s: framecnt %u must be a multiple of %u, ring below 2GB",
			name, framecount, frames_per_block);
		return -1;
	}

  +As an example, ``blocksz`` must be a multiple of the page size, so with 4KB
  +pages a ``blocksz`` of 4096B holds two "frames" of 2048B in each "block".

  The paragraph that follows in af_packet.rst is unchanged and starts
  "This restriction happens because PACKET_MMAP expects each single
  frame to fit inside of a block". It used to refer to framesz <=
  blocksz; it now reads as the reason for the page size rule, which it
  is not. Reword it to stand alone, e.g.:

	A "frame" must fit inside a "block". Several "frames" can share
	a "block", but a "frame" may not span two "blocks".


[PATCH v11 8/8] net/af_packet: add Tx checksum offload

  +	if (unlikely(ol_flags & RTE_MBUF_F_TX_TUNNEL_MASK))
  +		return false;

  The limits of the offload are only in the commit message: packets
  with tunnel flags are dropped (counted in oerrors), and an IPv6
  packet with a Routing header goes out with a wrong L4 checksum.
  Both are visible to users, so put them in af_packet.rst next to the
  "P" entries, e.g.:

	Tx checksum offload is done in software for IPv4, UDP and TCP.
	Tunnel offload flags are not supported and such packets are
	dropped. IPv6 packets with a Routing header are not supported.

  Alternative for a later series, not a request for this one:
  PACKET_VNET_HDR on the socket lets tpacket_snd() take
  csum_start/csum_offset from a virtio_net_hdr in the Tx frame, so
  the kernel or the NIC does the checksum, and the same header gives
  TSO. It also puts the header in front of Rx frames, so the Rx
  offset in 3/8 would change with it.
