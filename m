Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF3D606A686
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 16:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Th4n+2+/
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 22B3D4028D;
	Tue,  8 Dec 2026 17:31:48 +0100 (CET)
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com
 [209.85.216.45])
 by mails.dpdk.org (Postfix) with ESMTPS id 387CE4028B
 for <dev@dpdk.org>; Tue,  8 Dec 2026 17:31:47 +0100 (CET)
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3b520f1604fso524616a91.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 08:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796747506;
 x=1797352306; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZmYJnkmC1xYKiJb3ZKn/hZItTGi+rPGs6IMUMUlQxcg=;
 b=Th4n+2+/fHdpY+soTvkt7f+wOPPK5szwT7JCzX/+qscVSK53RY++hY2lxobrj5cN8K
 TLShEIGc/900iRfR2xVuh1Nx+y4/qWh4Dm3K6Alr4naXJSYwd7dOoRIsR5UTcp7BrVdW
 dFCuCceOrRHpqj8yG1dQQZ9wB0xOiuizA5m0/oF1viMwILooemcsbyRjSuqHLu2MwhkK
 XEl7zcWCZc1D3MsN8gC/4zzdc2yIC2oClBDm3VMpJ6+fSQHziz9jpICcU27iWj3EFWyh
 guNyuzUYTyMOrJI2M8GtrBsWthW28qT4UCplTvZ3jhqbpBJvzmvPZ0URj29ZGdmnwMoA
 3rWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796747506; x=1797352306;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZmYJnkmC1xYKiJb3ZKn/hZItTGi+rPGs6IMUMUlQxcg=;
 b=17lH/DpP8sf2dZOtpuV1W2eAR5D7ek7JDLHiti7fFDnJYqD6DcheQ9tEfrcw2d4xQh
 LI79Z9hYPpEvoKSPY0XTmq3SxipSnfX/yod3W38dih5f3e7zwixQADiD72S3eZ0QXiLf
 TfooS6Rj48c9B0GaqckbrDIs9/fABwW1qR6WadRB9mmhF79PDYPTGvvUFc/yo6J+dm2S
 7Uf2GWjoy0yvH4iSOWw08ZHn9O0wjrnBOvrhBiTzazpTj0gz5lmCLuiGw+htdPD16lwi
 fTUehGq5LMahX09zPuPSqib8+szNx386oKQTPh7xh3NhkilGr233kNG+yC738P3JZ+2h
 6OBg==
X-Gm-Message-State: AB4q+uHAj7It9qUL8oNieGYoT0GInLJxKnN4OO1DD8rgwuu8T0nlZgSS
 /8tx628pUhdMpX7ltyou0YpulhPI3G3ggYLxNnyZvHEnGqU+Q/RVGBzg9gpABBOgT6g=
X-Gm-Gg: AZFdTZfYDg0gIDYbZd6bJdWU2edkg8elXuNNzpDY8SP42Ce1Wtpa9vkP3meLJavRd/G
 2uRpGnWyBUx9A1r6fEG3dQS5B0Nt72vjhlPj//PkVBxTLJe5grXQTHmg8dsxE61+iocjBNn6KTi
 K736zLOdcM4bWd4aXzQZakEXH4rAN3gn1d+UdnzOZT2M31bWUdFWCsOzf0gJXsIflK/0ZxWuAxd
 1DlehOiuqBfJrQDkRBKCHuxiPdJiiRAVQ5NCjBhaQwYPLn/yRykPZ6Exf1YhcmBZtA+ugTA1BSF
 OL01FyfS8jztN4eIL8HaWUi9NzlpGJkNQqV0py9ZrrrmxR5iAuaqtDPaPD+URnhouRADXDELpL7
 P9agYBiETfBLO0ZJ5reFYwldc4g+YmmR5lFdQGtHeBOhGZwGftQhpoAwsughCfvGdD6NfjL7yvK
 fImtYMNdNZF4m/Z3c3Mpfp2wXHPv+eO1pYgzw0ozBHYIbRyVFr7pY4w3sZMTDGrKOEgimoB8iP4
 z2inOBnUBMSA4Zh4fAymcph4FfjKLvulv1caHV519LULPZddEw/zYH7IZMzqnaxiaH2Bypvu8Lf
 g+xsgAwYknmMWvEBtZHqV/P19ahFE9o8bG/7J3rusqn/1DUxACdS677tpvv/5+vxjBsbKQ==
X-Received: by 2002:a17:90b:37cf:b0:3a4:acde:1e3b with SMTP id
 98e67ed59e1d1-3b86f2ec17cmr121146a91.13.1796747505603; 
 Tue, 08 Dec 2026 08:31:45 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bd1d740sm5064617a91.6.2026.12.08.08.31.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 08:31:45 -0800 (PST)
Date: Tue, 8 Dec 2026 08:31:43 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Radu Nicolau <radu.nicolau@intel.com>
Cc: dev@dpdk.org, Kai Ji <kai.ji@intel.com>
Subject: Re: [PATCH] crypto/ipsec_mb: small performance improvement
Message-ID: <20261208083143.33c66427@phoenix.local>
In-Reply-To: <20261208122927.140035-1-radu.nicolau@intel.com>
References: <20261208122927.140035-1-radu.nicolau@intel.com>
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

On Tue,  8 Dec 2026 12:29:23 +0000
Radu Nicolau <radu.nicolau@intel.com> wrote:

> Merge if statement into the switch statement below,
> gaining ~10 cycles per packet.
> 
> Using __rte_always_inline gained ~5 cycles on each case.
> 
> Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>

The DPDK has bad habit of using always inline.
This can make performance worse, not better.

Maybe marking actual data path with __rte_hot would get
same impact
