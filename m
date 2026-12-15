Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CE0606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 01:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sOgGPUbF
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 856CB4018C;
	Tue, 15 Dec 2026 02:39:32 +0100 (CET)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by mails.dpdk.org (Postfix) with ESMTPS id E6B6E400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 02:39:31 +0100 (CET)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f47a869962so1246135ad.3
 for <dev@dpdk.org>; Mon, 14 Dec 2026 17:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797298770;
 x=1797903570; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rMfCmc2nL+gvPe5KeoXl2c41K/K4kO852ROMngdEZug=;
 b=sOgGPUbFiVZjqo07QsoOIp0WCspmHItDVg9GkKvWBRjecPjOhJVHdf2EIojnRq9tUh
 XI/tO1mMLJTcPb823IHL9JqptmbK14BZ/WwCN5aeD21aqSniyFlJRnS+Xk/O9Lpaotqo
 ZgnSDnZSd7O5fYfBXapAB569cY5HJSPVvGQ0iKJvnw+l3Xvf8IuUs24jZ3SFkrfAZwTZ
 G7CVAUG+JKkgnk5ZZPZEj/eltRVKaMgMkFmANhfPVHS9syGHT69IE80RA8MKKU01D0b0
 vU/Gp26vk1Y58pDIIBWMbZUfYtXNGIFFFSQRLQdElqBIbUq/S7cmKUJaV0DZTHM8N6Ks
 wzng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797298770; x=1797903570;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rMfCmc2nL+gvPe5KeoXl2c41K/K4kO852ROMngdEZug=;
 b=OpeNuTG6PyBXdLC+G5A++LWMPnyd9gvp7Q+topn6KD+Xnlc+6LYCCM5PveQBfgMqnj
 bEB9i3Z6efi0hxuD46j09eG0imVCFWfVOnB7N+TOhaXC8RT2ltf66Mp3zzdafj4/Z6mi
 yBI8mKp0XGIoHfD+AtH6U5B9w60WlwqwTbRuQSgFPJmhXfJcQ+yLEiQotvU1K9Ow3QJC
 qg0IwDkCTGYAYJ/8oiUjXU5cVuLNDClXX9bmiSmlq3dOjwf5dSGc01XkeljrQSac6zrW
 DwGARFgTocedkPBQeUElTUDH2i4tehYXMeVv6f3eTDwLdpHzV6wI8oK3jFnNGsHvd3Nm
 98yw==
X-Gm-Message-State: AB4q+uH+DEmFBRcfhmEwCsbQjzxW9qMVTAqzkW/XDDHJtNfAFmPsxgwa
 eZ9q/H88XzOTxDJI+G5aZ8sGirpA2tszxN8nu+S8AvpWWvm/wav6wZd7vDsGMQR61o0=
X-Gm-Gg: AZFdTZdU4GPrzmB8bCkqy2wrJQ8WY0aj8/+IKtyQKLKq4eMsxeHbAwvCKIwQ6RREA/W
 xRmpgvhdzyL+x+NwgYTdbuoJsRIyXt7nn6IhVlWf6/JhVFMVnufhsczalOn9u3Cv4UEWODbDCZv
 /xL9u2EzUrbHFTra1mAtlzr/jSUySiSFUYDrgnq2p9su9cv/0Lh5yY2K8RWuJKVerFSteZQcRHO
 /7dNK4yJy9SoahbbP0gtt4S6wUED44pk8mfDgMAZAd1x37Zuv+DDu+tmagjvywl+c/xpWM4Y/Pr
 YxuhJSCZwQDVQjUXstZqY1PlsXPN2x7tePyOYm58NJLI6IUklYE30jjhOjvuS3FzawIZXM1kpEM
 PwskjaWduApbVG0AkWEOeUsnnJ+aln4/IRBuT9XaviABz9t1ZyUZPPNtYLBfuNiR5eN1KV90UKy
 iw5xR4RC6HSJjqJVbslO7aY849L7sM150jWX137Cs5tOB+Wb0E/LLgx7PnrwMHzOR6zC86d44e0
 6DkYbQ61g8tHbgPUkmrRbhz2UUApm+5ZgMJxx7OH9L2xbRp6pZb/9QheZPK5SPwKH3AW4hM3++L
 dOBF+4efLUmzEGNkk1anz5a/hjgCAMqSsjd/aqO05CDyBUXDFn+s20gaewL0m6LWoKnLTss=
X-Received: by 2002:a17:903:1103:b0:2f0:4ebf:84e5 with SMTP id
 d9443c01a7336-2f4a92dadb5mr69791455ad.45.1797298770006; 
 Mon, 14 Dec 2026 17:39:30 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509207c24sm2054105ad.0.2026.12.14.17.39.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:39:29 -0800 (PST)
Date: Mon, 14 Dec 2026 17:34:53 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Anurag Mandal <anurag.mandal@intel.com>
Cc: dev@dpdk.org, bruce.richardson@intel.com, vladimir.medvedkin@intel.com,
 anatoly.burakov@intel.com, stable@dpdk.org
Subject: Re: [PATCH v3 2/3] net/ixgbe: fix VF use after free in interrupt
 handler
Message-ID: <20261214173453.4f144a22@phoenix.local>
In-Reply-To: <7e2bb887819d5df9d1a31b6b9b46798a66669b49.1797245083.git.anurag.mandal@intel.com>
References: <cover.1797245083.git.anurag.mandal@intel.com>
 <7e2bb887819d5df9d1a31b6b9b46798a66669b49.1797245083.git.anurag.mandal@intel.com>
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

On Mon, 14 Dec 2026 10:51:35 +0000
Anurag Mandal <anurag.mandal@intel.com> wrote:

> The VF interrupt handler reports a PF reset by calling
> the RTE_ETH_EVENT_INTR_RESET callbacks, and then keeps
> using the device: it clears the mailbox flag in the
> private data and re-enables the interrupts.
> An application may close or detach the port from its
> callback, which releases the port and frees its
> private data, so the handler then accesses freed memory.
> 
> Report the event from an alarm instead, as the PF does
> for link status changes.
> The callbacks then no longer run inside the interrupt
> handler, so a reset or close done by the application
> can unregister and register the interrupt callback
> right away.
> Cancel the alarm on close.
> 
> Fixes: 77234603fba0 ("net/ixgbe: support VF mailbox interrupt for link up/down")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Anurag Mandal <anurag.mandal@intel.com>
> ---

These two seems unrelated to previous patch and looks fine.
It belongs in next-net-intel
