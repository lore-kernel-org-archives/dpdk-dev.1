Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61ED5606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 16:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P5XspxpI
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id BA542402DD;
	Wed,  2 Dec 2026 17:11:33 +0100 (CET)
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com
 [209.85.222.43])
 by mails.dpdk.org (Postfix) with ESMTPS id 354DC402D5
 for <dev@dpdk.org>; Wed,  2 Dec 2026 17:11:32 +0100 (CET)
Received: by mail-ua1-f43.google.com with SMTP id
 a1e0cc1a2514c-99071945aa7so6918816241.3
 for <dev@dpdk.org>; Wed, 02 Dec 2026 08:11:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796227891; cv=none;
 d=google.com; s=arc-20260327;
 b=SbFnnphKcSHWEJ1Bwsp1AqTrwPgQG891wKwd+N+TOiiYHvWpkj4iS2TsZbyZjklLh8
 KWLZVFO4Lo2mAfHH/Gkuw+nfhrTiOrDwen770kjdVScl8aaA5eN3vxa18XO95T7V15Jo
 Ns8lU4MA6cSoBlAZr+uxiqo/PAdJISBZvzw/jFU6safWSjw05HM6hqmBG+xKdV6N5XWE
 nUjCh/3V5D6BClCBn7bD0xmTB6XIkttN7Jt9I0TDV649iX8xChQKKrXZnmbqdLDw4+aP
 w2izjzQH0iRQrbjQTEkrY7Ncb0yqg+McTxBByV0pcl1G8UrCqG/FL/0uJJ5VY99IbR9q
 5ZrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=BupKWwaa69eziA1mz57KV8R/74SB/eg38vB4IG1cMMc=;
 fh=JL89NXJFGGBEEBgmwPpN89mnok904jWZxeTlJWcxIJ8=;
 b=Fn6pAfYVxvlq4vvsdRYtyNYKpSWS4VUj3nCSMO6cpzvZNsZVMoSFqZKTtlQaGRrGJK
 Y2QTibo4Z88UI1T27EdsfGv1M43hZDiC8WXv+ErSTxUFHgruDPenxRN0B92R+tY3Z4tp
 z7Z7a+Ri88Vsxk76UntUTde5iaKZyz5E+WkCdvzAC9kFLOVf1Qdg9Av0PFndMa3HRS0+
 mV+UeI3vt7Ph6jjayLvL4TETH4MgQ4pyhqzR8ClN5wxMDUCXeG9X5yerVwSri8wMY5Cs
 IGzb711OMT3koAu5wm/tQzdzWkcSGpk6eP5a+Oo+Ew/Fen2xke0zfZUhPEfVesqLVVmd
 rLKw==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796227891; x=1796832691; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BupKWwaa69eziA1mz57KV8R/74SB/eg38vB4IG1cMMc=;
 b=P5XspxpIOwBnrJp+EjIWDzKk3J0wLPPtwNOk69J8uThdO6mNds58/POeRR/4PNGdH5
 lz/3ftPFVDT9DeQP6zsR3amOPscMS3l+6hILU7nHxeXsji+DGtmzbYLM+XwdFXxIU7M+
 WGKxykf5WWLfbvV2IXSwK566Ez5wx76DX9kwAnYrCXZftjHSOfHT566opQMgy+a6u7xi
 DDoCiHLUoVMhM5UT7kHvWDViZWOV6QrkNh+ne2lceFeJsLf0nnyw/RVm94UH0vZdPlyh
 IpC6VnblH1oMaFGqfeQNHsgRpbB9fUYveNyy83nK/1K8b8G91jGTqsVyA3pExc4ihx0m
 ckmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796227891; x=1796832691;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=BupKWwaa69eziA1mz57KV8R/74SB/eg38vB4IG1cMMc=;
 b=aHPMiMIAVcvW8f56KfC5ibYNy8DPCHfI4f4LxRGgBCZCblIelqE7EBLrmQdBkq0hTC
 MlrXjGkdB0dVzByr3/ZUaEci1R4QnUnEU/Ro+30GNQz4e5IzT4vwxDopLqBFeaa4psci
 GIvknd1iUiRdnYoAU6xxfMLrk+JjSplNT4h3rs/kf7cmRNbnDXSZydtTlfnkM4hEOYUH
 Q98bwDjnpeQtI/LUFXfZjfMK4j0I9Dfj08w8UIIakGX7sk6b/KDR0FUJwr2FXL1Aq03o
 XxIvu4ImHXLsGygH6gYwQfIK9IeTpqqdvMB2DI40aeWpyYcGP3ZZgG+eMdSGgxPkKoSU
 4CpA==
X-Gm-Message-State: APuU4Z92/blCWjcN5v/4DT5w9jZQwCFvTpo9e9+eVE/nK/xUwVAQkNr6
 eEPxnl5pQTer/NyJ4xFRWVLTvHsAIJzj+DAreFQ550LxBjw9cJ/9G9x5XKkQxpHphcP+wwQZSEy
 clMHbn2P6cuVNoV+b8o+aLKF8r6TwXRo=
X-Gm-Gg: AZFdTZdudIOmMzVKy9avIulvqk+2e+4pp1MOQOXNL8uIU2x+i6Khn7XJNEiaUqda8oC
 Y1z+0z4i0nbQS5CJZ4dOLu1BMnb6gwitNdR77nYYrI/SDAV8hLJKltM3Xv0n9Ep2Rk96NXL6/e3
 UIMAC+f+XMF3DLXhF8E324J/p1SY4iCw1ReVo6FPPW8+VULVQuqJcSdNPaPJ6FRuhmQsybsZkl/
 x7b+Xws2KHl+uByab2VPZFQE14XhPMs/mZNgg9TJlBgoQ0PTmnPH7pq8qFOk9cNy2vGWctoj5pU
 tw5a+GnugcDeyQCiY6ORx5xM2YKEgyL+xDY1j2jDPas67jeElnH8ux3RQc5A7uUB9Ty7INCAWfK
 OEHlVf94cRvoUG71LoU9Ir9FvUn121fkWsY8LoMpNu5Mhh9WVhGNNQY0VJKTMNS90zcn+9qQ=
X-Received: by 2002:a05:6122:4307:b0:5c9:a60b:e5a2 with SMTP id
 71dfb90a1353d-5ee8af4fbdfmr25757047e0c.13.1796227890913; Wed, 02 Dec 2026
 08:11:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260206011141.2377-1-scott.k.mitch1@gmail.com>
 <20261201222405.88922-1-scott.k.mitch1@gmail.com>
 <98CBD80474FA8B44BF855DF32C47DC35F65B4D@smartserver.smartshare.dk>
In-Reply-To: <98CBD80474FA8B44BF855DF32C47DC35F65B4D@smartserver.smartshare.dk>
From: Scott Mitchell <scott.k.mitch1@gmail.com>
Date: Wed, 2 Dec 2026 08:11:19 -0800
X-Gm-Features: Aa3M54oGqSwvX7_G9P7-G2iw2IXKPt_R7afGWKdYrmufeBPz1kTcstr1SnZjVyI
Message-ID: <CAFn2buCXaNA5t+QXbS4by5-pRvjZ6Gci2i6v5sbizbqaL5htNg@mail.gmail.com>
Subject: Re: [PATCH v7 0/4] net/af_packet: correctness, performance, cksum
To: =?UTF-8?Q?Morten_Br=C3=B8rup?= <mb@smartsharesystems.com>
Cc: dev@dpdk.org, Stephen Hemminger <stephen@networkplumber.org>, 
 Thomas Monjalon <thomas@monjalon.net>,
 David Marchand <david.marchand@redhat.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the feedback Stephen & Morten! I will address and submit a
v8. The dependency on "test/cksum: fix EtherType of IPv6 TCP packet"
will also go away.
