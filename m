Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DC8606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 16:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KeWiXZSv
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4078A401BC;
	Tue, 15 Dec 2026 17:28:58 +0100 (CET)
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com
 [209.85.216.47])
 by mails.dpdk.org (Postfix) with ESMTPS id 055C340169
 for <dev@dpdk.org>; Tue, 15 Dec 2026 17:28:56 +0100 (CET)
Received: by mail-pj1-f47.google.com with SMTP id
 98e67ed59e1d1-3b9070d53a7so488602a91.2
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797352135;
 x=1797956935; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QMrTkBwLKXk3NhXzKrujbP+I1Ocg4QhhNdCw9lJQZB0=;
 b=KeWiXZSvBWfo9stHOr8rnRBSqEGq1hLiH69FhQNAn2DDtyKlQ9XJN2kN8fgz9rfO0M
 YAJvmBnxtUkEZMj5OVhNImxf1TtJcuOIvIm4GG+Fqdv+40CSVdN4/jLu9WaTl62CcXw4
 Th2I00ZmBaaQS9OdUFo1Z5qQ3XlhZ8WSRtj1WPCxBylFIjR99KGHCK7OW+6lbj8d0+LA
 gMYpOpNukcNU+Jsm78Ky4gfHg8uCvrnX1oxQ52hvc+KU0RdPfefFVfEb4wOoWD13UAVq
 bTLVvY7DpONrT7K6/2VFLc3wPo9H/foi1DcJ8s0II9t7QRatijNJslzpwvnTw4IhwDX8
 BQDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352135; x=1797956935;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QMrTkBwLKXk3NhXzKrujbP+I1Ocg4QhhNdCw9lJQZB0=;
 b=IhYhPrtkvPBTy0S3T7co5gZ+csWF+vcZoXMGVTn/O3qLQUoIQFy7oaBfAm1tBHPdZ4
 TpW1ftAlfQufljfPj+7l5D8khDN+EEfQzgRpD23mIOgLe8tklxknnB2v84T8OBK6HM8W
 ISPSwGpgYPE6WQMEXZodepzpTMQ6i3LQeTKMoIodAJHt9ehbwRuvggSLlItSneW439ck
 WaEfHHXGilQlSu8CSvPjGvLJeo5KFPPwV2It5RpmpSIc2ZBY9q5SFpcDhyfVotmYI38v
 04HjNOQ2KdSQeYqUg6zdxhhKyc7UoR1svXtXbSmG2jpok8LxvlSwPzjuUFaof8y+C3KS
 f+ew==
X-Gm-Message-State: AB4q+uEabpmHZXOIT4wjwBUThV3HEuuaH8DNwkoHxochIDsoEcegImfR
 BhGcwlyukKznipqAozTt8H8kyGUGHMWoDBnQ8RxhsAzmUASwAyarFMlJSi5ns/r5QgWHbXZtMq8
 XmIxtTro=
X-Gm-Gg: AZFdTZfnoEbnlPtN7HXSZpZv65DtVgF2MRj20jvSXJ20JKkzycIrxvQZP4PeyMEjzYW
 Ay/o0mzWd+Wa38fwsGPipcelAgtgp5JTcF8a9L3bZun6RQCTg0Jqgcb66MTbqL7G0lrv8m+UoN2
 tL7U6ijhvkVxys0fgW/ChIB8btKpNfWtloY3oYM1VK3GdwnnHZtHDmNlhMd7RXo8AIRM6I55/Lf
 cGKwM4tumI9x8BOFz0FDrhnfr0LttS9bxjvrli724NtgN2GrbiLgRlrb7MXqhGR+Wd68rsaR7a4
 J/1vh+rbdQPilVHlnVSCISyuNx+8L08loo40zzbeP2bWoHF3Sz+HG1OgneeZWFkKKJABkIWN0yr
 Qu2xWlXbAZw0ALy54twtqGZ4Kcl248MYxh07qHlZucqEWS4o5ZGCPIu/X7Drcz18/umfN+7INta
 fNvFwcv6Lvv/Gp2fuaOa7Bo4EHaugzGvcs8MEXVT1TWKFpTUyJjnFvH5h3bsgSzXVd4Bf4ldUIz
 us1ixv7L7XftARl88mnAf3Bmw/G2F91zIoXvopn77sFGhDmR0sxEZovWlvFMsazTPTeePovVKsr
 SBykl6Fm9XeKLGKYVKMDxvYPh7M1xdEZaFnJGPzzWtpj+uq9+Q4GGnzbQ/ItcwftBywgV/8=
X-Received: by 2002:a17:90b:4c50:b0:3b1:8396:ebf8 with SMTP id
 98e67ed59e1d1-3b945f0df52mr41926a91.36.1797352135187; 
 Tue, 15 Dec 2026 08:28:55 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351ee680sm5015842a91.9.2026.12.15.08.28.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:28:54 -0800 (PST)
Date: Tue, 15 Dec 2026 08:28:51 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Liron Himi <lironh@marvell.com>
Subject: Re: [PATCH 19/19] net/mvpp2: remove redundant flow argument check
Message-ID: <20261215082851.1ff0f854@phoenix.local>
In-Reply-To: <20261211183019.955767-20-stephen@networkplumber.org>
References: <20261211183019.955767-1-stephen@networkplumber.org>
 <20261211183019.955767-20-stephen@networkplumber.org>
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

On Fri, 11 Dec 2026 10:28:47 -0800
Stephen Hemminger <stephen@networkplumber.org> wrote:

> The checking of flow API args is now done in ethdev.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> ---

Recheck-request: ci/iol-broadcom-Functional
