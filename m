Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC9F606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 18:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KOvKOtYO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 32972402DF;
	Wed,  9 Dec 2026 19:04:42 +0100 (CET)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by mails.dpdk.org (Postfix) with ESMTPS id EB51C4028E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 19:04:39 +0100 (CET)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8b6b22be970so634631b3a.1
 for <dev@dpdk.org>; Wed, 09 Dec 2026 10:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796839478;
 x=1797444278; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=04Xiolv1Wc5bcMVzdzk1PlanjIPq9wDRMz4D0XQSkMc=;
 b=KOvKOtYOw9FQqWJjyi/x3cMHTAI5sEO54aaJpFuAqPqY8tpqGm7dMFQYT28Co/0TBD
 +iUYKkm5d2rvFwtqyxBlzhWvQX1eLPjb5bNSN/QOHOMoITLbePP6lS3jTHtfk6HVXUA+
 RhIFyPaUSHnonO7EESBvWHlpf6B0tjQ7fT3ZSqILxlVHglRuBqLM8VZ5yVvXO4WPvDNu
 tUJ9FGZxXLaUHSbpZ8NFljJhRPMexLTd18RtJLcv8RLYzRk0KpvAU44ltmnOz5iCYrLc
 vdzfcZJyWA/UfDi5P2bXnC0AuD5Ja35G//bJMNfvxj6TFiY7tQAPjUSqIFs+MMxQqIBa
 AI4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796839478; x=1797444278;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=04Xiolv1Wc5bcMVzdzk1PlanjIPq9wDRMz4D0XQSkMc=;
 b=0JBbQQP7XacSxEy2mb1ffmsadVIFwpl5c1mMTCjXTN+Yi0+m57AyF/UD645i3JWXa9
 OtUhbSijue//fHQ7MCNJnEVY/OaW1rvW3DVp/9yRnbl8pA2O6WNQtVZzrJDSSDFyp/I8
 xckhKOz/JX+0H9uMSX6JL33XAnACS9FQDpGlQPZNdsKn3814asWzJJmyywcF2UdNl6lV
 OilMI7QyZk1VtY+QJsZh2/g+B5uXKOUCyZRC0w/f8ku+JaL8hm+KShuyIk7+3J5qf0vr
 eaTKNCnCLBrRUh/qhkYxgYyrKFIrMbSjnqYRQMiYyjvn8mavXMKrDeJ7dL8tFJ3wgn3+
 a9Og==
X-Gm-Message-State: AB4q+uFr+E7B8KUMaB6x8gl/UmqpjyCwdE383HDC2N6xir3aLtuXsur6
 QQ9YOKpi2WpGyirGpiBRBxDzQzyDj+aTnnrRdbujexO6qVtM2u9s4kO+FV8iGPgDKXo=
X-Gm-Gg: AZFdTZe/wEKMAxqO3jDwwqr3r40U1hcfzaVkqrLKen1ZznmXzuOrBZRpSbhs2TZvy1Q
 JoVjPJFaGx2FUS+L9Qlmu0xDeFMR+8k1XUefEtE9vZSS2sYZ/reBK5OyTnwYV3tY+x7LqTNtwkR
 iTktYcWYzhqNSeiggFKlRIIyUM0FnpgrorpGcxEtJIZP8TivXSwt++6ChUVku4KcKQXNjqyHBAr
 nZsw/7yD9F1SOICUttQPa2kuHwFfsQYA1GC5fgfhy5oSXn0BCwa3+RVjn17SeaaXbzyAp/K6/Ld
 seqWrBms5A6bW04DqoyT73U4hW2JKJlM+TUP+/I9BWXZvWCcq0Sux3wOEM26ZC/ON9WR+CB3w4T
 +HnUGOv8wQybo1b1sfCjcJlIS3zb++UJSRtl8Z097tpbThS5skVGDntMZKjCYHyDN6dN66LfQ8R
 0BCxZnWtGrZmwnDitnYvBx5QJ1La0kq8GmBXf2PVKAqRP0eNg8foxpFjKn2Sb9cslWTeciQ9eRF
 RK88e/kSXpNLDei2ebfJNDUMloz0gUcUtMpIqSXG5FWBHkGgUiGfWjTxIh857PrFYNpbSYDILdk
 yv4rUbZo0zMqGunEavzx3/kNh9XV3MAb9Jhml+mSywJ/DhHwrO/b2MFuUP9CwoOaYcqF6g==
X-Received: by 2002:a05:6a00:8d2:b0:8e2:c9c5:329e with SMTP id
 d2e1a72fcca58-8e4fffab123mr4051327b3a.37.1796839477981; 
 Wed, 09 Dec 2026 10:04:37 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fc17c45bsm2267401b3a.35.2026.12.09.10.04.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:04:37 -0800 (PST)
Date: Wed, 9 Dec 2026 10:04:35 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Scott Mitchell <scott.k.mitch1@gmail.com>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com
Subject: Re: [PATCH] net/af_packet: add Tx checksum offload
Message-ID: <20261209100435.6ea1d1f6@phoenix.local>
In-Reply-To: <20261209072957.4430-1-scott.k.mitch1@gmail.com>
References: <20261209072957.4430-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  8 Dec 2026 23:29:57 -0800
Scott Mitchell <scott.k.mitch1@gmail.com> wrote:

> Set PACKET_VNET_HDR so each frame carries a virtio_net_hdr, and use it
> for IPv4, UDP and TCP Tx checksum offload. The PMD writes the IPv4 header
> checksum and the L4 pseudo-header in the ring frame after the copy and
> sets VIRTIO_NET_HDR_F_NEEDS_CSUM; the kernel completes the L4 checksum,
> in the NIC when the device supports it. The mbuf is not written.
> 
> The header takes 10 bytes from each Rx and Tx frame. It is enabled by
> default; vnet_hdr=0 disables it and the checksum offloads.
> 
> Tunnel offloads are not advertised: af_packet cannot mark an skb as
> encapsulated, so NICs that parse headers would checksum the outer L4
> header, not the inner one. A packet that requests checksums with tunnel
> offload flags is dropped and counted in oerrors. An IPv6 Routing header
> is not supported, as in lib/net.
> 
> Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
> ---

I would just do it, skip the devargs there is no need for two code paths.
All supported kernels will take the option.

AI review says that as well:

Review: [PATCH] net/af_packet: add Tx checksum offload
Scott Mitchell <scott.k.mitch1@gmail.com>, patchwork 173942

Applied to next-net with series-40289 in place.  Built with
-Dwerror=true, driver and app/test: no warnings.

af_packet_tx_vnet_hdr() was extracted and driven offline, completing
the partial checksum the way skb_checksum_help() does, over IPv4 and
IPv6, UDP and TCP, payloads of 0 to 64 bytes, 8 and 16 byte extension
headers, and 8 byte trailers: 55 of 55 verify.  18 malformed
combinations (total_length past pkt_len or short of l3+l4, ihl vs
l3_len mismatch, payload_len of 0 or past pkt_len, short l2_len and
l3_len, tunnel flags, SCTP, IPv6 with IP_CKSUM, no IP type flag) are
all dropped, with no out-of-bounds access under ASan.  The four places
that size a frame (dev_info, rx_queue_setup, mtu_set, the framesz
minimum) all account for the header.  The new unit test was not run
here; it needs root and a TAP.

Info
----

1. Is the vnet_hdr devarg worth keeping?

   All vnet_hdr=0 buys is 10 bytes of frame space, which a larger
   framesz also buys, and it costs a devarg to document, a second
   code path, and the second pass through the frame-size test.
   Consider always setting PACKET_VNET_HDR and dropping the argument.

2. Release note does not mention the smaller default frame.

   af_packet.rst says the largest packet is 10B smaller, but the
   release note has only the new offload.  An application that sizes
   framesz from its MTU, or sets an MTU near max_rx_pktlen, starts
   failing on upgrade with nothing in the release notes to point at.
   Suggest:

     * Added Tx checksum offload for IPv4, UDP and TCP, completed by
       the kernel through ``PACKET_VNET_HDR``.  The header takes 10
       bytes from every Rx and Tx frame, so the largest packet is 10
       bytes smaller; ``vnet_hdr=0`` restores it and disables the
       offloads.

3. An IPv6 Routing header goes out with a bad checksum.

   Every other case the helper cannot handle is dropped and counted
   in oerrors.  With a Routing header the pseudo-header takes the
   destination from the base header instead of the final destination,
   so the frame is sent with a wrong checksum instead.  The chain only
   needs walking when l3_len differs from sizeof(*ip6), which the code
   already tests:

	if (ip == NULL && unlikely(m->l3_len != sizeof(ph))) {
		uint8_t nh = ip6->proto;
		uint32_t off = m->l2_len + sizeof(*ip6);

		while (off < l4_off) {
			if (unlikely(nh == IPPROTO_ROUTING))
				return false;
			nh = data[off];
			off += 8 * (data[off + 1] + 1);
		}
		...
	}

   That also validates l3_len against the chain, which nothing does
   today.

Reviewed-by: Stephen Hemminger <stephen@networkplumber.org>

Review-Result: CLEAN
