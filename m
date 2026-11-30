Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F568606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cesnet.cz header.i=@cesnet.cz header.a=rsa-sha256 header.s=office2-2020 header.b=jszlWUBM
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0908940288;
	Mon, 30 Nov 2026 10:56:13 +0100 (CET)
Received: from office2.cesnet.cz (office2.cesnet.cz [78.128.248.237])
 by mails.dpdk.org (Postfix) with ESMTPS id D516840279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 10:56:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cesnet.cz;
 s=office2-2020; t=1796032571;
 bh=cCNF4pLMO4m7dWdOUbr1q4u7mzt6eORBPMVi1Tgc7gg=;
 h=Subject:From:To:Date:In-Reply-To:References;
 b=jszlWUBMFfzSWkAeJHaunAxixhXhy8sUBT9GD51FOfrFFUucx4/qhomu2JzhzqPFS
 SyNSVupjhgi2qVVNQnH4bjag6HGqrL9bEjNRQz6StTlOQI8U3v1gaAilkerBQKYWs2
 ayykf4h6FrO0lJQFuVjhvTVdFiAfEm5e9aFMaF6bvnMP9lvXAlJ0xj+0bGBCu7a5mD
 H86dJhPwNdeKqPnTxQ0h3CThyfAwrruAHNE25UMz+ars26hpLsgeMKSjFQHltDVNrs
 h9pZMTNvh/J+aGj8Du5fJ7EUjqabu8SbUIZD0Vf/hsNjosU4FBbR8DE1UcB1WUeHz/
 djIinqlAyVqjg==
Received: from [IPv6:2001:718:812:27::107] (gtx107.cesnet.cz
 [IPv6:2001:718:812:27::107])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by office2.cesnet.cz (Postfix) with ESMTPSA id 6ACBA118007D;
 Mon, 30 Nov 2026 10:56:11 +0100 (CET)
Message-ID: <195b1d06668fa1da5f2d65a2fbc53ce0afdf6e25.camel@cesnet.cz>
Subject: Re: [PATCH 15/45] net/nfb: do not export MDIO speed capability helper
From: Martin Spinler <spinler@cesnet.cz>
To: Stephen Hemminger <stephen@networkplumber.org>, dev@dpdk.org
Date: Mon, 30 Nov 2026 10:56:11 +0100
In-Reply-To: <20261129205006.1440292-16-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261129205006.1440292-16-stephen@networkplumber.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 2026-11-29 at 12:49 -0800, Stephen Hemminger wrote:
> nfb_mdio_cl45_pma_get_speed_capa() is called from nfb_ethdev.c in the
> same driver, so it does not need to be an exported internal symbol.
>=20
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>

Acked-by: Martin Spinler <spinler@cesnet.cz>
