Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705C8606A31D
	for <dpdk-dev@archiver.kernel.org>; Sun, 13 Dec 2026 16:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tGVbbDlh
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 655A3402E8;
	Sun, 13 Dec 2026 17:43:19 +0100 (CET)
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com
 [209.85.216.53])
 by mails.dpdk.org (Postfix) with ESMTPS id BEC6D402A3
 for <dev@dpdk.org>; Sun, 13 Dec 2026 17:43:17 +0100 (CET)
Received: by mail-pj1-f53.google.com with SMTP id
 98e67ed59e1d1-3b5e1644e2fso1168078a91.2
 for <dev@dpdk.org>; Sun, 13 Dec 2026 08:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797180196;
 x=1797784996; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fTBMM+kYAhJ5tQ069QR2Sk7f2FDdCy+UqC9erHZysH4=;
 b=tGVbbDlhvgUOu8pLO0amUCy9sY0MXhO6W9HOMS26em9oFK4bpOKRf2zr3HRU3PnPT8
 ZcfIaGhD+MeCllFFhBc+vUemPxvEJHt/cKhMMhue4X4PS99JD3lkhMMYBbV2xK0CrYB/
 cDbypIxGKTKJYXaz1CiA/ZMq0kuABFWtSY23XA7zDY+uAFFv0w6HvxzvsfusjTz2jKIT
 gEDw2x+IGL8rJj+EEexlb4w5KoRKRlgPNGqQ8PIVRu54mziPhS4AYuX46ooN4tv27iyP
 uuESqz91Hx48ciNJ9FFAk/Ue2E8oD6+fbhQmer4gbGbFYGOsOzHy81at3HflUkktrJc2
 Ks9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797180196; x=1797784996;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fTBMM+kYAhJ5tQ069QR2Sk7f2FDdCy+UqC9erHZysH4=;
 b=q1AvtobBQmKi7J+J/qkFDc7ew3cWDe9EtdAVseBwxMn3qBALp4jyOQBfUcFe97oRf3
 ufBEUzlc04DRLBGB0vSDei/O830WtPxK8sRvELbpLYzE/RgaG4EUo0yLcb4EczQiCUN6
 embgX0KyiNFgkcW8iuff+Rjd/HE0I+RksLlpJBGUIbeatThDdYQQ44IZmAHTKv/t7gIf
 tfK7PfKJgUaUiJpfJ3EmTpZzvLO/tJs7cyDzK3kBxoCuhs16rW2EdmzL74Zl0RSPKqJ6
 SIpPoLMiaxe5Pf58TSEc6fS8Mk5pEx/go8zSnowe06CfqoX8HZri8ofmAcj3napzEaO5
 R4sg==
X-Forwarded-Encrypted: i=1;
 AL+hErGAKlqIe2G9LlL5ZIJeuoMfOpcs122/MouTmugJFMFpxT4k2O1NNRAKXsaGxMDmRJIaQOo=@dpdk.org
X-Gm-Message-State: AB4q+uEZLlZJ+FrIb0Lk2Ilt1XYb0CwxQGgjj4wxyuQhflrkdExDIA4u
 Bp+WkA9HAYGGq0O2mzaQVDXlFjmbnokjCIOE1YyvkHcXR9PL/juQF7s8nYQx20ufq4U=
X-Gm-Gg: AZFdTZewpXk6WYD/a7KT9IcIb6eOuq0ppkIfgyoBUvt6kAlB36XC9JkC6XCPEacCnYG
 K52Rc8oWK76mB9+bKepO6ftSRefSptQyp5spe5ONvhDSpgdTl1s5ur6NJf0dKh0WcRf7ekxyiSC
 3oSP6AskmdDLtizXEwtGszDl1+AL8Vp/leoVTTjTUVjFvlNCFNQIRrEd3VpVEIdCw5LcQfKSlHR
 7sG3uYDOEbFg1uHV3PkD9KoYQmfc//7ct9976O+llTZz6nybXwf6MBuivEXiFlZmF8EO7aEqPUO
 z46L1FKsGGteeXLNHhN9YLR/7+L+5/AJr9HqZt5l6QpIiNgteM/v51/qyJw6JdZtACeO+WzMiUL
 UK/z/D1E1yUW6i/RPLidjnouv7hK45EbS0eqZU35saXcOnro3V42NoH9Z5HYcyp2eA+vcnDuvbx
 RohYak/Q0PacknhCiVo3SvMpVB1lv4ir2MbDehtVKnS2hMzNQhXc9muNNsAnhS9FGLIukgSqGcS
 n9KhH+iwnd2vV6+E81Qb5F0Gx870MGT6xjVP2a1KODpKlqMzBkvBD1DzvQIwTfKSCJbIp5eZjFh
 prWG2ax5ljYGftIxY8Cb9Pr6My8uSNbuS53a7P31sQDubykrG4IwNBm4M3G/pMQ+xo7OptQ=
X-Received: by 2002:a17:90b:4a46:b0:3ac:7556:8eed with SMTP id
 98e67ed59e1d1-3b8ea02d612mr2389222a91.44.1797180195977; 
 Sun, 13 Dec 2026 08:43:15 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea44c9e41esm1580265b3a.24.2026.12.13.08.43.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 08:43:15 -0800 (PST)
Date: Sun, 13 Dec 2026 08:43:14 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Soren Chen <terriblewin@163.com>
Cc: Naga Harish K S V <s.v.naga.harish.k@intel.com>, Jerin Jacob
 <jerinj@marvell.com>, Jay Jayatheerthan <jay.jayatheerthan@intel.com>,
 Pavan Nikhilesh <pbhagavatula@marvell.com>, dev@dpdk.org, stable@dpdk.org
Subject: Re: [PATCH] eventdev/eth_rx: fix uninitialized vector limit flag
Message-ID: <20261213084314.08b12409@phoenix.local>
In-Reply-To: <20261213053914.36630-1-terriblewin@163.com>
References: <20261213053914.36630-1-terriblewin@163.com>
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

On Sat, 12 Dec 2026 21:39:14 -0800
Soren Chen <terriblewin@163.com> wrote:

> rxa_sw_vector_limits() does not initialize log2_sz. When the software
> Rx adapter is used, rte_event_eth_rx_adapter_vector_limits_get() leaves
> this field undefined. The field is also passed to the trace point, and
> applications may use it to validate vector size, potentially rejecting
> sizes that are not powers of 2.
> 
> The software Rx adapter does not require vector size to be powers of 2,
> so initialize log2_sz to zero.
> 
> Bugzilla ID: 2109
> Fixes: d7c428e557ba ("eventdev: support Rx adapter event vector")
> Cc: pbhagavatula@marvell.com
> Cc: stable@dpdk.org
> 
> Signed-off-by: Soren Chen <terriblewin@163.com>
> ---

Fix looks fine, but I don't think we need to bloat the standalone
test for every one line fix.
