Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832E0606A333
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 11:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnDm4pZ4
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 201F5402C0;
	Thu, 17 Dec 2026 12:47:44 +0100 (CET)
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by mails.dpdk.org (Postfix) with ESMTPS id 5FA7A402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:47:42 +0100 (CET)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so4992585e9.2
 for <dev@dpdk.org>; Thu, 17 Dec 2026 03:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797508062; x=1798112862; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UZ14Gxm1Y2mWu51mkWt3KnsLhXu+6BGNBEz+LF58c4w=;
 b=xnDm4pZ4BXyyF0gcz+WSf2dbauFng/TmhRye8gnuKAsYgVZ49zhz6tv+s/KK+V2vIR
 qNUoU1ngcwP1z/QIzf4c/0n0OuqQ366pRKX6S6LPYI8Vm6DQRFBk1g1SfOKFOeaRrc8W
 mbJ0RfP68Ycr39sBX6ZCJAPu1AYiA39awvDkNo6r+PYhtbUMk9nSiLu0hXat4pEvKyVi
 iiOhp1hMmYPgfs4ADXBZqSbHtjhDd2uCqMYSZaig5tPMroqO5doA0Pf7oiVJf9+6WwhP
 sIHQ3EBsk71W6pnGHumlWhoPTs7pPubzsxauAAwI77BNZJBGtis8uovIZH34Z4LvDCFr
 rhcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797508062; x=1798112862;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UZ14Gxm1Y2mWu51mkWt3KnsLhXu+6BGNBEz+LF58c4w=;
 b=FscsEWRNauptss3GoHkIplA5fy6G4Z1ViJrr/+F9RbE6rbvqfz+Z1tgqwgGHE+qxmi
 l3Ext6bzkf1PPtX6yC95zHbBVlTU02GVWhNj0kxtqjDjwj8jdiqOjiOHDez4Bn5vf04J
 9F1AhK648N1+qGWKwLrYeZWyuvMwuEp2/Z1sIZ8Mk54T6VxYSPKjU3FFsvkzIqHXk3Fk
 7OvQQ2jYS1uqsNQ4OTN1bAzDAJuig+R+9Tqj3FhesH1aow5F/0IQfqNOImmGbCe+uyeR
 VUuOJoIC/qKeGBXTCZhG1/sPno2Ccfp9So4bKQ6VPanKIm5qt9BgvpLZOCKVT4HSFvsf
 1smw==
X-Gm-Message-State: AB4q+uH1FDtJfdVhI1wV2okns/Sf3CN7W0MzMjCRW/gxJV2jNJTMg7Ju
 DqkfsLw1XkJ/T6rRk4uuClO+wOHqC12sAQesVOs9V241UH5Bwbxjx1Np
X-Gm-Gg: AZFdTZfSXwZj/oW3suuWwlXt+GLpHLBW5Z8w3wSx7kOZNygapOqRiIF1xKbeCQYKDn5
 jJNmmtCxyAaIjaczJxLaLGNeG1BZnxpYNyw7+BJ1zQVfX20vh/DjmYPNbkqDFQA6d29PiAM+LHJ
 Fbq/QeWCPO2Q60kEkV+Y6nNi/7VmCZhxl/OCE0guwUDe/oOaFF+K2n8wzrnQtMANDpE1UqQqb7y
 AnV9cV7NxuG3OXeELkNH9dlM0K8zXWmulAbaeB+iVXfwQ7JPMSrHeLs7XKgVIDOfh3bEj+zC4w1
 6DgmM6LglRYukNFo26G+Qq1CL8JxRrtyQ+e/iMMJChC+i6296osyvpRZASe22HkSVaY6aRTXgEK
 Bpk4+40CSow9ngivwhWdVqAj5JTg0gO1skXm+pLIfC2I88buK7C+j14N4AEsk/mUqFKTleNRn60
 vqc1u1umqgC4XHeLf39SH+KafatiGTVazTzsesC5LkmRMCSjBDxc7jg80SYscj5CUGn4eiBmJSb
 fKOmI7COVTuinYci81qxDVcf+R3EPYM0p249iDEz24ZdKyWdHfQHc1qtWxB5bifUetvC5Ac9l/R
 x3MByw7PcALAIfskWCQrsZl8O4w3uD05OvAJs3UTMIJ+Ta2udJcA3+DAPfYnXxSWf+Tsx/Xzaz7
 RIbXUtaLghtkYG1CWtS0xalmJ5tfTr8wWySQV5tJ7x/p8iulTkG6LybCXxr8f6ou94uxCytuglv
 Zj37mmtqM=
X-Received: by 2002:a05:600c:3510:b0:4bc:d9d:530b with SMTP id
 5b1f17b1804b1-4bd9e0ced10mr30004485e9.23.1797508061761; 
 Thu, 17 Dec 2026 03:47:41 -0800 (PST)
Received: from freepad.sicorp.iliad.local (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb6d1e21fbsm7959748f8f.47.2026.12.17.03.47.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 03:47:41 -0800 (PST)
Sender: Maxime Leroy <maxime.leroys@gmail.com>
From: Maxime Leroy <maxime@leroys.fr>
To: Prashant Gupta <prashant.gupta_3@nxp.com>,
	Jun Yang <jun.yang@nxp.com>
Cc: dev@dpdk.org, Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@oss.nxp.com>,
 Stephen Hemminger <stephen@networkplumber.org>
Subject: Re: [PATCH 45/60] net/dpaa2: share Rx congestion groups per traffic
 class
Date: Thu, 17 Dec 2026 12:47:40 +0100
Message-ID: <20261217114740.1022268-1-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-46-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-46-prashant.gupta_3@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, Prashant Gupta wrote:
> --- a/drivers/net/dpaa2/dpaa2_ethdev.c
> +++ b/drivers/net/dpaa2/dpaa2_ethdev.c
> -	if (cfg.cgid == DPAA2_INVALID_CGID) {
> -		/* check if a private cgr available. */
> -		for (i = 0; i < priv->max_cgs; i++) {
> -			if (!priv->cgid_in_use[i]) {
> -				cfg.cgid = i;
> -				break;
> -			}
> -		}
> +	if (dpaa2_q->tc_index < priv->max_cgs && dpaa2_q->tc_index < MAX_TCS) {
> +		cfg.cgid = dpaa2_q->tc_index;

Each queue had its own congestion group with a threshold of nb_rx_desc
frames. Now all the queues of a TC share one group and one threshold,
the sum of nb_rx_desc.

This removes the isolation between queues. With 12 Rx queues of 512
descriptors, one overloaded queue can hold the 6144 frames alone. The
hardware then drops the frames for the 11 other queues too, even when
they are empty. For a router, a heavy flow on one core can make us
lose BGP or ARP received on another one.

The commit log does not say what problem this solves. Please keep one
group per queue when the DPNI has enough of them (ours have
num_cgs = 24 for 12 queues), and share a group only when it has not.

Maxime Leroy
