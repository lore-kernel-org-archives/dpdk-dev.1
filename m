Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCB9606A681
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 10:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=GNvrnUGV
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 957AF4027D;
	Thu, 10 Dec 2026 11:11:43 +0100 (CET)
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by mails.dpdk.org (Postfix) with ESMTPS id 1135B40150;
 Thu, 10 Dec 2026 11:11:42 +0100 (CET)
Received: from L30177.local (unknown [78.240.57.195])
 (Authenticated sender: vjardin@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPSA id E7A8D19F5A7;
 Thu, 10 Dec 2026 11:11:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1796897502;
 bh=1swoFjLmtsh4ige3P9J7BoBhkGC+2mQztNOy6V050t4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=GNvrnUGVM2AIH5dD1bUPTizYK/mTkMxIjgKLdxN6zhoxjThIcg6IDB270alFddKsA
 YLM7TF4wj6drivKS2rJ1hHbU2zryRJWlndNO23EnWKc2TmWdz2fnrEoxxbt6oIiXZU
 ME/f+8jnU8RxC1sLNYIejFEpLjfHP8LPa+HOjtmKnUpk8t+7tcBklJ5MM7R4zlwwPj
 Vs2kXdtApD5naCkuoXAJZO6vPAntQMdBZs2bRW/AoKh9ERAK16LmEFYVf0zZfoQYfY
 xE/Y+/pEUnIyy1EmxuD4e16VTDMJNmfJpAU8OXfib3b684ejvNy2hFI7KOGKdXWI3h
 Efeqlbvast+Ng==
Date: Thu, 10 Dec 2026 11:11:30 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Morten =?utf-8?Q?Br=C3=B8rup?= <mb@smartsharesystems.com>
Cc: Bruce Richardson <bruce.richardson@intel.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 Yipeng Wang <yipeng1.wang@intel.com>,
 Sameh Gobriel <sameh.gobriel@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Pablo de Lara <pablo.de.lara.guarch@intel.com>, dev@dpdk.org,
 stable@dpdk.org
Subject: Re: [PATCH] hash: fix C23 build with Clang 16 and 17
Message-ID: <axp60kw5Bw7ltS45@L30177.local>
References: <20261209-vj_jhash_clang_c23-v1-1-7ebe439bee9a@free.fr>
 <20261209113432.459e1e44@phoenix.local>
 <axnT10nicsY5zLPy@l30177.home>
 <98CBD80474FA8B44BF855DF32C47DC35F65B79@smartserver.smartshare.dk>
 <axpn_LPacpVzfy4Q@bricha3-mobl1.ger.corp.intel.com>
 <98CBD80474FA8B44BF855DF32C47DC35F65B7B@smartserver.smartshare.dk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <98CBD80474FA8B44BF855DF32C47DC35F65B7B@smartserver.smartshare.dk>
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

> > I'd disagree and tend to support going with Vincent's original
> > suggested patch.
> > It's only adding an explicit "(bool)" cast - not exactly an ongoing
> > maintenance burden, so let's just add the cast and not clutter the code
> > with ifdef's etc.

I agree, ifdef leads to spaghetti plates, here it is 0 risk on performance.

> 
> We need to prevent the risk of someone cleaning it up and removing the superfluous cast.
> At minimum, add a comment in the code, mentioning that the superfluous cast is there as a workaround for a bug in Clang versions less than XYZ.
> 

done, see the v2:
  https://mails.dpdk.org/archives/dev/2026-December/352851.html

best regards,
  Vincent
