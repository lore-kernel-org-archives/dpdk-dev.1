Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67A5606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 10:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=monjalon.net header.i=@monjalon.net header.a=rsa-sha256 header.s=fm1 header.b=ztP3Qt08;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Q3Jc0KOp
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id CF10F401BD;
	Wed, 23 Dec 2026 11:13:25 +0100 (CET)
Received: from fhigh-a2-smtp.messagingengine.com
 (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
 by mails.dpdk.org (Postfix) with ESMTPS id 9527D4018A
 for <dev@dpdk.org>; Wed, 23 Dec 2026 11:13:23 +0100 (CET)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 63BC114001BD
 for <dev@dpdk.org>; Wed, 23 Dec 2026 05:13:22 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-04.internal (MEProxy); Wed, 23 Dec 2026 05:13:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=monjalon.net; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1798020802;
 x=1798107202; bh=8sxcqZwEkHwjMR/Jl66/tzSnenIMdIW8ILbOvZin3M8=; b=
 ztP3Qt08Y1mZVI/aQDmTNI39WWR84k3aIxv2JrSS88d33Y/GDCeBgOMPhrMnuwhf
 M3vo1OvaUA4dAOybdxXv1XUjHRZVaHkdUzLz3XBfYlCCd95bae2azgGJVZE2PZc5
 Wyy3CBglLF0ToZ3EqrqZorKFOjGwthINNHc7fyogCw4C7tGTllolmaIfKG2/JC/p
 xZxu6R1EL8s/q9/RqJaDVBuBw7ZSiV0DAgEhNF7t+7PmY4xTYaANJ+PLzVsw62XB
 os7fGBPZhMUdyKKuG3BjpJ93dsN5Mc5iurUgx8PQ2nd9E/D9BvHdZGOJm+OIIWWw
 GCQvFt4d6noUkDXEI3N9Zg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798020802; x=
 1798107202; bh=8sxcqZwEkHwjMR/Jl66/tzSnenIMdIW8ILbOvZin3M8=; b=Q
 3Jc0KOpQ+2hCRNh1PhXH/HY9P4tY4n3T3eCm+l6QQjQK9CnTyKVTgAX5pviA/Jky
 IKXpKD2GlcaBlY1WYe08iB/8pEcGqs3Wm6whlAuAOzLmZUiRT+skWfriDMdrZ/k2
 DA42ONDBNzY1KmHF4PGLDBPuEEeR5FaASj5gSyTeAO8sM3iyjrcgh+fJm4NrZ15U
 BwawX3assxLGgTr3J9uqx2ipU3j1hn9Y3wNptyIns+sGI3syC5oNSgA1STDshhVh
 FGUOk9qUN5RmFwhYIxEuQ9KyaOFghV0LuGAQ6W0u7+xLUjgpzwP9YGATVhjj6jf1
 oKEXdNlcdlC6GOU6pzC7A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=monjalon.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798020802; d=monjalon.net;
 mf=PHRob21hc0Btb25qYWxvbi5uZXQ+; rt=PGRldkBkcGRrLm9yZz4=;
 s=fm1:rsa-sha256:WTfYRndU7C1ElPQZdeBdM/4wDAGvt64pT5/X7K1wDTnVgHG
 Fk8fsyLidFTpWlEdUfWbd7AaKT8q/DekSz3+JsFLV0g/rpWPPPiy1TE3tTVr+fS6
 mNOSi9StClNt4GEQIi1zcH8iARZzsPaKhbGdUvVO5jQS0VeHwtZDMYhw8UFCITQv
 YQoYb0AlI+W+UqjcZtKylxTWZu03YASr2hjPdO63XsJ4/Eh13sENhw/m/IQUF7kW
 znVUjsqG8eFunhmRp0uSAB0DbIFM0J6bObzuGHxnakF5aSMHR31/7JWC8TISFhoO
 Ru/IpF74aXkekbB+og4TD20R9eDKJ6qfUH4MqOg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:6YuHv+qq8egAllwP5rZSnpB60RFMmkyfU+zmBGKjaDg=:l1e3Gp2Vhfzi5IflG31vflOqAi1nMTZDN1t9hbgquFw=;
X-ME-Sender: <xms:wZ4ra_aXYMf9y11qekg0bTcKJSHhgw4mLB5gvo2L8U-mdNN8jijx2Q>
 <xme:wZ4ra3URbBvkEcRt_YilE00MlzpPTr9WG12UTjdjCY8NFETnoGny5Ipx0FFgN1iKF
 LkgoDWbc3H3TTOH74krf_xZ1EKXaANEurFhAl8aQKvSbH4KHTPSYxs>
X-ME-Received: <xmr:wZ4ra9jUx6i3l6tnzuHmarW5oHtEyDr_IGjCFg6OsdNXYeCuMLsasSeieFwhjreowoWGDdX1jtcieNOqaqoS-4WisU2uNIY>
X-ME-Proxy-Cause: dmFkZTGSGw87mqCh3UXhnTqHRkyXsQI6ALJNf2AsD0UPZ4fjzCTcl53u+LhY2nzXCBElYZ
 F9N8rnH3tb+/ohS9FVtgRHfOqcwnRYFpqpCfxOHRHaYqV/0io5WGk5dqpqNcgx2cA0Cftu
 IuGljCqApdBXyAKdiJV7gmaaKKuNLx2MdhhLrtRd2AI2eaTWD8VHsWFg7YSUgkv1cT9c/b
 x8o7ah3L+pEJyFw8aMcBWA9u2bZSvYLOtr+SmSBOd/qMcRLXXxlqL50Mv2ibB8RxI6mINj
 4h6TROytR7FJafvKhVLlUS8sIlvireY1Kl2xq1yo6/aQC2Hq2kpvei1J/aJY6sctKtqiS8
 uObpnXOGXXXcav42/vYQG9grK53Z++A2atLN5LTC8UKfiPJtNXjzmf0xBNCrDovC5/S77O
 UMuasO5a1GybFvno6xRQSLnC8rJSHjG5N8x+nefohDtzEO9NKz6S/i86hK3hfqzu00NUAb
 LHfhlafousMYd+xrKxCEiZSRmvMwdr03R+U5ED/QKsgFRgiSjopModXsSajiZVDiWqRIQm
 8gf2LIOr/CDp7yPSWFYyz4U1qcqYhC2LPtvHxtUBFZ7kj3FNhE6BI23TUcl9O7JwEwrZ/B
 9W2C8tj0+g01qKvyUFrI3DUK7XLA3iNrQ5i7LFOMz+RDSbVpFg/xTe6aLhmQ
X-ME-Proxy: <xmx:wZ4ra1vx4OQb6bKNYzMYXSzbQoFRjaxVUmB_B87HfG1h6iTa4Xv8oQ>
 <xmx:wZ4ra27gRT_I9AzJPWsMx8oXlv4-LGISaupNv1n26lYL3OZS6Bgdhw>
 <xmx:wZ4ra5PSuOX8fq9fFZGuxFk8teqP3Df-rRmSoHGfxkkzJ1vH9SnATw>
 <xmx:wZ4ra8uJ29wLZlKn7cYWp_IK0Y2M6BCOrvJjvSh61CXLttmkMSv4iw>
 <xmx:wp4ra2z-bYJ-B1tQ0VUPghhAgkdtiL91BVGmC_6UQpNkFitaA1kwGeL->
Feedback-ID: i47234305:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 05:13:21 -0500 (EST)
From: Thomas Monjalon <thomas@monjalon.net>
To: dev@dpdk.org
Cc: stable@dpdk.org, Anatoly Burakov <anatoly.burakov@intel.com>,
 Sivaprasad Tummala <sivaprasad.tummala@amd.com>,
 David Hunt <david.hunt@intel.com>, Radu Nicolau <radu.nicolau@intel.com>
Subject: Re: [PATCH] examples/vm_power_manager: fix build with Clang 23
Date: Wed, 23 Dec 2026 11:13:18 +0100
Message-ID: <JQAEWebjTqGy7Ei3x1Sphg@monjalon.net>
In-Reply-To: <20261126215014.3621593-1-thomas@monjalon.net>
References: <20261126215014.3621593-1-thomas@monjalon.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

26/11/2026 22:50, Thomas Monjalon:
> A global variable was not used, raising a warning with Clang 23:
> 
> examples/vm_power_manager/oob_monitor_x86.c:14:29: error:
> 	variable 'g_branch_misses' set but not used
> 
> Fixes: 4b1a631b8a8a ("examples/vm_power: add oob monitoring functions")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Thomas Monjalon <thomas@monjalon.net>

Applied



