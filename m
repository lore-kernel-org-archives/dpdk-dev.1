Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484FF606A325
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=B2SHQmIJ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EC54040E01;
	Fri, 11 Dec 2026 18:48:46 +0100 (CET)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by mails.dpdk.org (Postfix) with ESMTPS id DBD7C40DDC
 for <dev@dpdk.org>; Fri, 11 Dec 2026 18:48:45 +0100 (CET)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so786717b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 09:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797011324;
 x=1797616124; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+HbCcV+SH5OubSaNDa+mObQQNyltrW0bFjamC3iyxok=;
 b=B2SHQmIJ/qNCfV3j1sToae0fk+NZH4Eff4JBN+Pxv2OFMRpG9N599Q+BklPRB32z2x
 h0Rswzbglc1SSvCEJvAn1gZytOC93C0zltozCs5hQQHFtXo5VKhJUxqs/GiipLvNc+sj
 qsYpqsNo7iVy4qzUwlH7rPWa5UDbJXFbJewQ4qLcPEAwcFe4psYgVyyMBpwHHQoU8Vdx
 0ZrkjuhzWbwLvlayFd2cAKQGcgc+gjBI5WGvLvafqA56vktr30eNA1U7n/vDs8V+beCP
 yvQH21qHsZ9BVjD1+i9w0hjzkHRi8nTB/MUmhIpXZDUDEMpaARM2uJUb4kFaA8mHbmZd
 bIKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797011324; x=1797616124;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+HbCcV+SH5OubSaNDa+mObQQNyltrW0bFjamC3iyxok=;
 b=QM7jSXB11jxFWoVBTikes02o9n9Iq8A8xEgrcBJwSMA6GLI6Azgv8beJNEkfoqRXE8
 DDOm6Xy9cah9J0HD8/iRuBk1c146khAZScUnrkMSKGGTz05vdbztiqzzYx7KKQkn7tv3
 AdbMXJzNYleRpXPu8P7s5lSRE6an/Pbu3wRvOmDEDCwVkiNRTS8wB8xPjIyiDOio6R/n
 dIzIDRfUd2f6fXNZAAVjrUuoB2vP/9isT9ruElP/y0SujCLtz/hLhHr43wsLQ8PjpSEJ
 C18QKudbl7Ato8nb6QB6sS9mqb8CU42b2mLqW9gAY94X/paUGdupkwyPmimeIg/dKzsE
 v0IA==
X-Gm-Message-State: AB4q+uGG6nNjOL4p/cFjiOzmDGdYCGAhUduTJo4z65MC5FJZJZWeEtcH
 bH3WCgmgywYQp1ZXyNHxscvYznNHdCW5Yfzpe21UFVVOvhM7/22KuHtmbSO+QsCkCrM=
X-Gm-Gg: AZFdTZdyCMoVI4kwKTl7+/tpVjoXaSca1UlBK1W9QK9yWZEyZP5XPalWScYSbVwsj1I
 4sK6BOOK2giB4RFURzzBXOwO71WGEuXsG59C0ELeeYaoFoXwkex9lfohc5YLGfU3qGGoKVdNy32
 7R73mtGq3ZE3sXl8ro52H+Xku9NCgQ/1UFpDYhKQUzLTpiYUJvuTQ0V21OWgmehh25dsAAZONC8
 M4Uo30wLef4bv3pl75tYDwUnYuwLcTAOmF1EWpl2aHmu/2dEiwcahY4AwYvn5bYa/AD+Bl4uYAV
 KVm9av+2QIhwCEVrvAsEPFzTjTXeBtLK+oYw189k62Ftn852JxJsyc9ggmO1EtPWw+0o59pafWG
 lsTO0Q+CwuChrx1Kz+lhP6oINhuijjpbRfqzPAwjyGKSkNTgXMtR6EenjSrYmv/QMqaTEfSzywu
 dhSmJydLu4NqIK9xZ3mUeq3DhYkvGbnF9M0xwRa4B7Z021kXrx/nC6qMNmngPXlFhuTpCgTzzO2
 RfMd+kqLd2wGqjTH7YTC8fdDpzl6DsOvRQZY0fYo2/IOKIB55MUtJHQ2PQYMe2h3e13QAzH8161
 E2uwS3FjreQ2kp7ifyY6xIDk+fgYbR6NI4pJzQtWNtG9kd+xxIzHIHtigbyTFSHdhT9WvDnuJBK
 G+t++GKwuj0RUy8QG
X-Received: by 2002:a05:6a00:1ac8:b0:8e2:6033:bae1 with SMTP id
 d2e1a72fcca58-8e7c8386e50mr3704114b3a.28.1797011324116; 
 Fri, 11 Dec 2026 09:48:44 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f1f781d5sm2225522b3a.28.2026.12.11.09.48.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:48:43 -0800 (PST)
Date: Fri, 11 Dec 2026 09:48:41 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Scott Mitchell <scott.k.mitch1@gmail.com>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com
Subject: Re: [PATCH v3] net/af_packet: add Tx checksum offload
Message-ID: <20261211094841.04324ff4@phoenix.local>
In-Reply-To: <20261211022429.10859-1-scott.k.mitch1@gmail.com>
References: <20261210080202.62620-1-scott.k.mitch1@gmail.com>
 <20261211022429.10859-1-scott.k.mitch1@gmail.com>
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

On Thu, 10 Dec 2026 18:24:29 -0800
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

Applied to next-net
