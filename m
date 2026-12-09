Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FA2606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 22:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=OEmsNWwM
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id F0630402DF;
	Wed,  9 Dec 2026 23:19:14 +0100 (CET)
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by mails.dpdk.org (Postfix) with ESMTPS id 172234028E;
 Wed,  9 Dec 2026 23:19:14 +0100 (CET)
Received: from l30177.home (unknown
 [IPv6:2a01:e0a:ac2:22b0:edae:655b:58eb:6b7f])
 (Authenticated sender: vjardin@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPSA id AB177780316;
 Wed,  9 Dec 2026 23:19:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1796854753;
 bh=iKurtEn2WvAaxCao6yONAjirm/bYpeRSBTRIRVczl1E=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=OEmsNWwMZuul3zwM9L+ojgfqJ4g2BeXY1zblS0ivTQf/UB9im7tuUwznLpatAe3rd
 n0v02s3Z4gGkc3tInQHz53Cki44MmLhUqixr3x6ZNaDoykdB/6iRzpHkKFUOXFqv9L
 XeVJwGZafndxyGkHeFPyAtYKDE0qdi/oZDNBORkeHIQq2Up2MTuxiINgfacIrr9+PO
 QtYO2mu6lyG6B9/ub1/DhKHuuOYU8aXhqQo4NFLNFEk1FEiTwBI4n4ZISdisOrMooP
 94BFHmlpZ6itgLE/IEvtKtJpaxqihKOROtKETVNaKzQrdxk9w9/U+nLNYIe1K1bcaV
 8CwBee7laEvEQ==
Date: Wed, 9 Dec 2026 23:19:03 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: Yipeng Wang <yipeng1.wang@intel.com>,
 Sameh Gobriel <sameh.gobriel@intel.com>,
 Bruce Richardson <bruce.richardson@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Pablo de Lara <pablo.de.lara.guarch@intel.com>, dev@dpdk.org,
 stable@dpdk.org
Subject: Re: [PATCH] hash: fix C23 build with Clang 16 and 17
Message-ID: <axnT10nicsY5zLPy@l30177.home>
References: <20261209-vj_jhash_clang_c23-v1-1-7ebe439bee9a@free.fr>
 <20261209113432.459e1e44@phoenix.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209113432.459e1e44@phoenix.local>
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

> This only happens with older versions of clang, not reproducible with
> current versions. What version are you using.
> 
> My concern is that it is not worth adding noise just to work around
> a compiler bug on an old compiler.

clang 16.0.6, the clang-16 package of Ubuntu 24.04.
It is used by grout's CI.

Agreed that it is a compiler bug but this cast does not change the object
code so I'd prefer to "hide" this compiler bug instead of fighting
with the distro's packages.

best regards,
  Vincent
