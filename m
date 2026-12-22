Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E50606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 03:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CuhLWhKX
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1FFB6401BD;
	Tue, 22 Dec 2026 04:48:23 +0100 (CET)
Received: from mail-pj1-x1035.google.com (mail-pj1-x1035.google.com
 [IPv6:2607:f8b0:4864:20::1035])
 by mails.dpdk.org (Postfix) with ESMTPS id 89A8E401BC
 for <dev@dpdk.org>; Tue, 22 Dec 2026 04:48:21 +0100 (CET)
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b970c6b56eso147083a91.1
 for <dev@dpdk.org>; Mon, 21 Dec 2026 19:48:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797911300;
 x=1798516100; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=l4gtqLpYW7nHe6C7OqW6r07l1QlIM6Jh0ShBnqbt3d4=;
 b=CuhLWhKXTOXPuH0xM1gsK46nSzcU8gPxI3/bkmvx1ercoq22MI+l46i4PeKi9gReAW
 TNY/ht8TYVmqRz+MYSn3Yt774rbfxyrNgbTuYVpvFuS2XjrhOYoE8oufQjFOXqIsTl1y
 DHfXylqMzWvXa5OAAdthxhqppXZS7/ooyjI1EIN275jKmW0uoAMQduuYmahcfxOZ3tBg
 DtQgDal2fpVsGnB5ACLjEdX+lp1wW8AogFQGEfOGDvK3/11oKcn/MU5Ka9qNOvV3Ws4P
 IBHgm8j6vMYwJRV5ux0XmAgjVea2hWtIwRnYIMtwHoRdJ7RrB6DkiiiMxZo931LDv7wZ
 j5ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797911300; x=1798516100;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=l4gtqLpYW7nHe6C7OqW6r07l1QlIM6Jh0ShBnqbt3d4=;
 b=DCfnw2YNRf0j/Fccf6Grgzk3h3UezUw50JfD92e0Xdqei0tR0rykVRIeg+7vT9tAsI
 3KZjWvVrTiliV++UTi/TjSj/feFYW97m208rP8NieDnuxZzY7aKRfxa1ZLON/Pa7wiuY
 z8V2cFQYNZBtUEpuYGjwZF47E+18PCh1hOBqgfJojCPBQhZ6g3C9YioHCwmS8ofAPBPU
 zMPZPdd7kIsYEIrd9vK5j4XfkoJkbRWa1JJjTJPsTJmb/8DnuVPGuF8DNWP9plk3nrxw
 cZk/LXDvYbgKGwtgcJKyV0MJd/hZP1S6rSFDgCOcViu63UuKJrr5ftmzoqmqsmZnStQU
 IWXw==
X-Forwarded-Encrypted: i=1;
 AL+hErFrN0rgKMjCJVejs/2xlxK48NAOlWlTvDIWfzR5XQRKV4vuWS4Yw+dFLl7fTPbaxbdkUs0=@dpdk.org
X-Gm-Message-State: AB4q+uEnEz+fETzxs63lyF5sehqxf+Bfn5vIQ1uicIHQpiTg1bNHLcO2
 TdXTeKSAK1OK/wEGPv2ctmGkgeOXhj78KP7jZNu+VY4t/wOe8DWi4Iabqayvbnq+kHmb2aCghNo
 51jKxKU0=
X-Gm-Gg: AZFdTZe4cT3i9XPUAdb1TV/OFRVujncakbFW7uFAnBcSeQ/TvD2+p8X+iVZaDthPHUO
 Fiz39NxafGsy6/qmEcMcUGwDdf180jyA5QY1RrT6pnhiQ/S71d0e/IroGKJhosiSwZlGDvy2Ft5
 cygJ+kL1WCNdnAPc2rQV0XuVcsKUkSMY4+JqTvMVFjU12IUR4PTpZPUn21O4HOF2X4ec9vtqPJS
 ooqcll5cI7ZTc3O29NvfQ6ZEpOSrGBkKqVddHjYxzU1zov7dZPxDXpXn+EQKl2GC3UBKDAZzFbo
 4Q6EIehsooNHz8TKwUmkvK509cv9ZX8d2LQ8G0dzfk1gmlfqxwB2eEBrOnTqt8ELer8WQiJ1uh3
 /e1RTvWD9NfZRtSo3NBShIpAibTqxzIGh4Lqy57w5ORH22OY7TDJ8tc6PWh4U2GBFZFNmsO0tK6
 XZUvKHh0B2zYoeliS0nZoXjngYErnjz2lyuBVNDrlv+ZlDQtJ4z2MXqIxRzkVo0p3ncFWK0s8II
 Iq7tUwrQAK7lgOZhHX7IBXXGme8555ZQ2eGCGcfzqiz4VHhSsZIJ7ijcY5y1qNM1Zf30o7+cGgI
 wHhDD3psWt+Yij2X+Uf2TGj3nYL+9he23l18GX9I/SNMkFd7xqN9HUY+k7ulA6p8dwhVbpClcr4
 fTs0NjFJEU5RSJWS1
X-Received: by 2002:a17:90b:39cf:b0:3b3:ba43:54c3 with SMTP id
 98e67ed59e1d1-3bbbb4672camr611214a91.33.1797911299857; 
 Mon, 21 Dec 2026 19:48:19 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910d581sm12027801a91.0.2026.12.21.19.48.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 19:48:19 -0800 (PST)
Date: Mon, 21 Dec 2026 19:48:17 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Liangxing Wang <wangliangxing@hygon.cn>
Cc: <aman.deep.singh@intel.com>, <dev@dpdk.org>
Subject: Re: [PATCH v2] app/testpmd: use Tx port and peer MAC addresses in
 flowgen
Message-ID: <20261221194817.4387c92e@phoenix.local>
In-Reply-To: <20261218082119.3341232-1-wangliangxing@hygon.cn>
References: <20261217092133.3261928-1-wangliangxing@hygon.cn>
 <20261218082119.3341232-1-wangliangxing@hygon.cn>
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

On Fri, 18 Dec 2026 16:21:19 +0800
Liangxing Wang <wangliangxing@hygon.cn> wrote:

> The flowgen forwarding engine uses fixed MAC addresses and ignores
> the peer MAC address configured with --eth-peer.
> 
> Use the Tx port MAC address as the source and the peer MAC address
> as the destination, as in txonly mode.
> 
> The source MAC address is no longer fixed at 00:01:02:03:04:00.
> If no peer is configured, the destination MAC address changes from
> 00:01:02:03:04:01 to 02:00:00:00:00:XX, where XX is the low byte
> of the Tx port ID.
> 
> Signed-off-by: Liangxing Wang <wangliangxing@hygon.cn>
> ---

The change looks good, but I like the suggestion from AI to document this.

To: Liangxing Wang <wangliangxing@hygon.cn>
Cc: aman.deep.singh@intel.com, dev@dpdk.org
Subject: Re: [PATCH v2] app/testpmd: use Tx port and peer MAC addresses in flowgen
In-Reply-To: <20261218082119.3341232-1-wangliangxing@hygon.cn>

On Fri, 18 Dec 2026 16:21:19 +0800
Liangxing Wang <wangliangxing@hygon.cn> wrote:

> The flowgen forwarding engine uses fixed MAC addresses and ignores
> the peer MAC address configured with --eth-peer.
>
> Use the Tx port MAC address as the source and the peer MAC address
> as the destination, as in txonly mode.

The code is good, and now matches txonly for both addresses.

Warning: documentation not updated

The flowgen entry in doc/guides/testpmd_app_ug/testpmd_funcs.rst does
not say which MAC addresses are used. Now that --eth-peer applies to
this mode, please document it in the same patch:

 * ``flowgen``: Multi-flow generation mode.
   Originates a number of flows (with varying destination IP addresses), and terminate receive traffic.
+  The source Ethernet address is that of the transmitting interface.
+  The destination Ethernet address can be set with the ``--eth-peer`` or
+  ``--eth-peers-configfile`` command-line options, or the ``set eth-peer`` command.
