Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1140F606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 19:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C6Hs5PWW
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A50684028F;
	Thu, 10 Dec 2026 20:38:51 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id D3E4440041
 for <dev@dpdk.org>; Thu, 10 Dec 2026 20:38:49 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8e18dfa8957so16965b3a.3
 for <dev@dpdk.org>; Thu, 10 Dec 2026 11:38:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796931528;
 x=1797536328; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=r6v0er+B0mJ/Vc4D6h/ulj7UI+6I/ci8kgtIA9YzbVw=;
 b=C6Hs5PWWkiZJu5Qs2r6GiJHbI2o3yMWQe1qJiQpmwMvII/KP6N3kwIattfnYHgvQNL
 TcFz3+AHVowor4MFlTAFdQuOGyPF0O8YY6zf0pJkcf1ybE2yRSyt7ISr9XAohKYY5owq
 543+JORBQIFkIouC4Fdvu2gxX/ndFN3vwzu/e+RJcJ7o4qDlxIb1TYKodqwDqopkJtkC
 WJiCJvQjTRX7NBVfxu1PVfpc7L7HS+Hz0myxv/BPCZZL85CLfQEMg+5VwZVuMU/gqO0T
 XQu7MlYSNnmh+Mtzm3ocg4EMEVZ39OpBzOt1uYMchwbuBLTwJ11eMFZSUGfM39+Je1kl
 vw4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796931528; x=1797536328;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r6v0er+B0mJ/Vc4D6h/ulj7UI+6I/ci8kgtIA9YzbVw=;
 b=ReDSHXQ/QMo18bzbNWrAooc0t2fGp7DW1cnkyFVHhhaucxCBeJQle5hud0f4zkiUNY
 d1neHx653P+VYjhCt8fUT1bn1UW2ZotaBqWnr+ovIGQG94rNBXHvDa5R/C1VKlz3GIW5
 w8uPu7Umy64fBmQ2xzixlWFNf74IX9leFKyI7xPRrnz4kuz+jUvkddgm75WTunIQltNf
 K/yiYiac1U7FTtDJa2nIgebU4p6zPLzmreUVR3Uos2UBXAJDljsOUK5W0A/XGbCglR6c
 skvX/sKHEefGVgFXwZ8ZkkpH/HC5QIxVTiMz3MZlA4ltQrumY4SU8GaR6BBAD0GXREwy
 GwCQ==
X-Gm-Message-State: AB4q+uGJf362MIgRitT1JVPl466r70x8Szv3Sm1uP9W8UBA0Ax5WXN5/
 g9G0b2y8VaRlpaUTdN3UvgEqmyPwsDzCfrbxsVPTkyjfjF5aqqGkMk7vmfBPAw0n2xI=
X-Gm-Gg: AZFdTZfwgA/WNCLBYpYko8KFZ3Jgc4WRV1T6YdxVtH5zbIen0RgBq9vP9J3r7EWXEyO
 23aecOsYyPsEX7S8yq7AIeKo28wCt55atrAAVgRfM9Z5MztngBc92zfWns1kq9NVU6PEulT3i+K
 ajwk1ScaQBLTnh1q3iod5NXP/+c4JbOqQ44+B5mDCKSDbSNL2EN6c88hetQ557G79C14jK8rLxv
 rkdaxHLYAlE2MX287KsJqoSx0JgevaQ8pg2iSQjffN8pohSrlLPch6fRk9jZ+ko4V6X5Dd3m5Gi
 zDOpauWuJM6HBmpQABlPzwI3Lm8AAku7LEXpJEOpN5iD6VHQj0Uh4QzvG5u/BR18r2euXqB1sWJ
 6RUZNDM2gViqrgWpPeeqfS72lCKOLPUEacFa7dwXzw1IyVRhMrjJGCZ+pAEdoh9ek8G73YsZy19
 9VuDjHidLqrMOy2uNutv2MrRCAkV+GaQI1FtcKeGFiVnUPGK2dV+qkUbgCfumo5maFPnfR3D6HD
 Gxgds9wFRtR8cIsVXIP7Ktbh1Xud/rqHP8ZAITf9I8/nulJYOQ5L3NN0Q/oIHFjNouq9RLQ5CZz
 ISKSC0HkQ5elRHnTIyCxzJs0qAkl/7/G+HZoCKwH9RhQ2b6pB3Y/Iq3orfS+TYaJvaGq1a4=
X-Received: by 2002:a05:6a00:170b:b0:8a0:3ed7:93a3 with SMTP id
 d2e1a72fcca58-8e7c535ae14mr566895b3a.29.1796931527980; 
 Thu, 10 Dec 2026 11:38:47 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f19a2308sm59478b3a.17.2026.12.10.11.38.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 11:38:47 -0800 (PST)
Date: Thu, 10 Dec 2026 11:38:45 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Scott Mitchell <scott.k.mitch1@gmail.com>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com
Subject: Re: [PATCH v2] net/af_packet: add Tx checksum offload
Message-ID: <20261210113845.233d6c27@phoenix.local>
In-Reply-To: <20261210080202.62620-1-scott.k.mitch1@gmail.com>
References: <20261209072957.4430-1-scott.k.mitch1@gmail.com>
 <20261210080202.62620-1-scott.k.mitch1@gmail.com>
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

On Thu, 10 Dec 2026 00:02:02 -0800
Scott Mitchell <scott.k.mitch1@gmail.com> wrote:

> Set PACKET_VNET_HDR so each frame carries a virtio_net_hdr, and use it
> for IPv4, UDP and TCP Tx checksum offload. The PMD writes the IPv4 header
> checksum and the L4 pseudo-header in the ring frame after the copy and
> sets VIRTIO_NET_HDR_F_NEEDS_CSUM; the kernel completes the L4 checksum,
> in the NIC when the device supports it. The mbuf is not written.
> 
> The header takes 10 bytes from each Rx and Tx frame, so the largest
> packet for a given framesz is 10 bytes smaller.
> 
> Tunnel offloads are not advertised: af_packet cannot mark an skb as
> encapsulated, so NICs that parse headers would checksum the outer L4
> header, not the inner one. A packet that requests checksums with tunnel
> offload flags, or with IPv6 extension headers other than Hop-by-Hop and
> Destination Options, is dropped and counted in oerrors.
> 
> Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
> Reviewed-by: Stephen Hemminger <stephen@networkplumber.org>
> ---

AI review spotted missing check here:

 
Tx: IPv6 without extension headers does not check ip6->proto.
 
	if (ip == NULL && unlikely(m->l3_len != sizeof(ph))) {
 
    The walk this guards is what rejects a chain that disagrees with
    l3_len, and it ends by checking nh against l4_proto.  An
    application that sets l3_len to 40 on a packet that does carry
    extension headers skips all of it: csum_start then points at the
    first extension header, the pseudo-header sum is written six bytes
    into it, and the kernel folds its result into the same place.  The
    frame goes out with two bytes of the option mangled and the real
    L4 checksum untouched.  Every other mismatch in the function is
    dropped; this is the one that is transmitted.  The IPv4 path
    already has the equivalent check, rte_ipv4_hdr_len(ip) !=
    m->l3_len, and the same check for IPv6 is one line:
 
	} else if ((ol_flags & (RTE_MBUF_F_TX_IPV6 |
				RTE_MBUF_F_TX_IP_CKSUM)) ==
		   RTE_MBUF_F_TX_IPV6) {
		ip6 = (const struct rte_ipv6_hdr *)(data + m->l2_len);
 
		/* l3_len includes any extension headers */
		if (unlikely(m->l3_len < sizeof(*ip6) ||
			     l4_off + l4_hdr_len > m->pkt_len))
			return false;
		if (unlikely(m->l3_len == sizeof(*ip6) &&
			     ip6->proto != l4_proto))
			return false;
		l4_end = m->l2_len + sizeof(*ip6) +
			 rte_be_to_cpu_16(ip6->payload_len);
	} else {
 
    l4_proto is always UDP or TCP in this branch: IPv6 with IP_CKSUM
    is rejected by the branch condition itself, and L4_NO_CKSUM on its
    own leaves AF_PACKET_TX_CKSUM_FLAGS clear and returns at the top.
