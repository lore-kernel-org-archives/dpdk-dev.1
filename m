Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C297A606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 16:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=monjalon.net header.i=@monjalon.net header.a=rsa-sha256 header.s=fm1 header.b=D/0duRqX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=e5rFjVtY
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1A61240245;
	Wed, 16 Dec 2026 17:53:35 +0100 (CET)
Received: from fout-b1-smtp.messagingengine.com
 (fout-b1-smtp.messagingengine.com [202.12.124.144])
 by mails.dpdk.org (Postfix) with ESMTPS id 3684B40240
 for <dev@dpdk.org>; Wed, 16 Dec 2026 17:53:33 +0100 (CET)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfout.stl.internal (Postfix) with ESMTP id E0A741D000B1
 for <dev@dpdk.org>; Wed, 16 Dec 2026 11:53:31 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 11:53:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=monjalon.net; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1797440011;
 x=1797526411; bh=mju4OxVKZ9KkVgtEK4oJMASO5z3H5yrhzeNE7QEPa3U=; b=
 D/0duRqXi0ZCNCm6I6Uz1IFpunR78L4/7BpcWonzH/vIh8bappgKkTOOLQ1RZPHW
 /G9H9kezqXNzrYF+gYNoUN7PY+zCvvdStLHvdHxkm7HCefG10gbsIEQNwiDaiik+
 6vlACsG2w5Gdg8yVv+nsi1nKQgBUPkGrVBjl+IJurMj7EI+xVgBhi4JfpcTgB7Em
 Xt/Q/9phO8EJvmtwnDs02bzHuO6dj7kxBtksJUu5nsirbBghByS3BPr9k5gSo+Qs
 yixupJwjKRAdZwf5XG3fU/GfuhuKdOGRXPeKqQf+UwQdpDAa65KVAp+HopdEdEav
 fe0SogrX8mfdvmJbYcTnSg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797440011; x=
 1797526411; bh=mju4OxVKZ9KkVgtEK4oJMASO5z3H5yrhzeNE7QEPa3U=; b=e
 5rFjVtYfh22+oItSxJF+YezALFcBysfH8BevrDIlWV17OELiQdYDhne5LL4Ir1uz
 4RRa4PndE/m0EkWm7qSZ6nmJh4qUrXXRIoGq4JuYytShJCmaimewt+0z68jl2pyY
 LkuPqSR+7nhZnSPcXDemZhZcoxgm3JH/IbwDSM5u3hd2XQ3Z1roF8VKPUFFl41vy
 u7dfAh1BgF2/E0h7c5brn7a4xnEzNmztyACGI+eyaiqTVYmmANDOTK/HDuczvAK4
 4I8HrQvSijjjcW9HkBt3NnwRyg+PynjIDiKeWEIwAB0IhyY9uiUAey+bdpcvMKhy
 Bp2FWhxyDVT0fsCaluf+w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=monjalon.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797440011; d=monjalon.net;
 mf=PHRob21hc0Btb25qYWxvbi5uZXQ+; rt=PGRldkBkcGRrLm9yZz4=;
 s=fm1:rsa-sha256:feelb86L7YlsMdLRKtFqxvVdtIMMvoiLv0HRFL4NAKhp3zn
 QS/hcyLFAnDODxX17h/l3v2pW1A4BrX+yHuc0Yi5RGDAzJ42rCX54yzRT1X9g1gI
 XzGEqTOAON5sr6wm+XlCS+CU+sDhzDyGNrfNv4r9WcISGqsmr0SNz51/CY1nz2y8
 kzdsMUBSkClFgfIjWsIvyNrQb2Y6j4NmOKXpmic8JRGK9wDpg8VWURzKWV3WApce
 vNUiS/uOMme1dvLnCklm5CQ8jzQ/giJvd3YIGR8EbyvtiW6trcnRyNsntUkllQdG
 ZluNJtk3I65r8spO2ts9U9zOYWDA+8VQzMM6vrA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:fT5qnroUvaHqHZ/r+9VdW6TpoN9Nf1709VjJ1+2+/to=:f1H8bbvMvZDPaFBOlFWPFwJTJcBBK1qdfa8NkASXXMc=;
X-ME-Sender: <xms:CsIia9kboS2bv8lS0z_ihioV-jb3bW3jQ52AIiSp5VEvitGA1dhtgA>
 <xme:CsIiaxwrpgrcb9J534XxtP-NK-8G8uMtb-M9_bM-pl2s9BAxwmS_FRnkJW8HWfXnY
 DV5veWSR4_KWu1jpZkqNLCmJkjAjddECQfOlG73NpaVxoBVhRhexrE>
X-ME-Received: <xmr:CsIia_PKhC_vzAVwT9mVEEO5iEvtTW8cicJTGluwO3O9YjZqV-Ew8_z-GC9lK0zUnpFqDHPdqJMHxuIhOnYjeCE>
X-ME-Proxy-Cause: dmFkZTGM5b977J//Do/5j4+Ua9oSWhDhrTZSpFR/gV1UtAkzfuhutXlaBAAtVJYNPQbq7j
 a51dPFqynHfnb2IXZWho3gv0IU0UO2k/Q6WnkCbEUNLBoK7Y+hTIEXbHnBU4cGUqf06GkM
 pXAVgPyVPq+FWJAjyLR4PLhWPMCo92V/Uhj1PD5k3fuyD3iLfUCOCVstUeMzsvvIiizNiA
 JkhnO0Z2wXmXGtBMHlygq/pKFclOtfUFAmR2wmPSEkfL9BRLBfPGPAle8WBqfA+r+5p2iL
 gNYEUYS6qqv8dHzXF2Z3LMQD+3m4inMVL30arFccfb/sSSz2Rk6agi6JJetrO2IYsImEMj
 mqedtJ2XU+CFan6izeylOxDQBRD7nZvwbqSfOKE5SzxV79C9EfNBijGkhQ0BTbKfWElY91
 jhADWc7+jN5QZXH/NxR7alHF7RV97yn5QHsE1WWGgKUrX+0cYWesvHUzRw8DpjH5mknOV4
 a8HIAsHP0CcZeBYQG04JgjBmPxXx7Bb6J8G/o3PnWW0gS8ZqCN7LAajIxWNs3TrLhLfn1R
 dtMev0JPRQOmmT84f4Qc0fYwEI/Wot2BKSt58F3G0n3qXbd+Fwc+5tNEgOAAl/g2KcYiQ/
 eTjke1Y2lvNayPRS9MtpQAZkJ29+iOibV66h0nphffVX+cCtV4XqTAuDECbA
X-ME-Proxy: <xmx:CsIia9r8VVOGMvdzbbDTkiId9NaAeUzkakQItmYtYNx-WrV_ROHeww>
 <xmx:CsIia4HfgyptdK3DSgW-hlfcNga3_zcQ78NLjR97dBkgZIbEQbkbqg>
 <xmx:CsIia6p_zWE4nuDlQz0PmGjeeDgOqlJdCOqC6nchEnf6eW1u2ljqBQ>
 <xmx:CsIia5bmX8icywGk20LYt_J-eGQYv-Flgl-GuIn82GSwfkM-kV_oMw>
 <xmx:C8Iia8mgETPB_eY_1CMQyGKZbyYG2mHF-28AW-tuZ_eQB3hDUzW6YrsO>
Feedback-ID: i47234305:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 11:53:29 -0500 (EST)
From: Thomas Monjalon <thomas@monjalon.net>
To: Andrey Mokrushin <a.mokrushin@ideco.ru>,
 Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org, Bruce Richardson <bruce.richardson@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>, stable@dpdk.org
Subject: Re: [PATCH] lpm: fix tbl8 reuse after delete all with RCU defer queue
Date: Wed, 16 Dec 2026 17:53:27 +0100
Message-ID: <BssHy_6JQwi2S-L9lx7dvg@monjalon.net>
In-Reply-To: <20261215062948.197adcac@phoenix.local>
References: <20261109070535.50977-1-a.mokrushin@ideco.ru>
 <20261215061608.23613-1-a.mokrushin@ideco.ru>
 <20261215062948.197adcac@phoenix.local>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

15/12/2026 15:29, Stephen Hemminger:
> On Tue, 15 Dec 2026 11:16:08 +0500
> Andrey Mokrushin <a.mokrushin@ideco.ru> wrote:
> 
> > Hi Thomas, Bruce, Vladimir,
> > 
> > Gentle ping on this patch, now that 26.11 is out. It fixes a bug
> > found by fuzzing (Linux Verification Center); there have been no
> > review comments so far. Please let me know if anything needs to be
> > changed.
> > 
> > Thanks,
> > Andrey
> > 
> 
> I think Thomas has been holding out on merges for 27.03 until January

I am waiting for a review from Vladimir.


