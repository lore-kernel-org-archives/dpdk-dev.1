Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBE8606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WpZJeHU5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4C70B427B8;
	Fri, 11 Dec 2026 18:33:18 +0100 (CET)
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com
 [209.85.215.172])
 by mails.dpdk.org (Postfix) with ESMTPS id A725E40E01
 for <dev@dpdk.org>; Fri, 11 Dec 2026 18:33:17 +0100 (CET)
Received: by mail-pg1-f172.google.com with SMTP id
 41be03b00d2f7-ccca948203aso353954a12.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 09:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797010396;
 x=1797615196; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XmyDfrqLERWd6hDD91d2y8ZprHcA7YbhxU2FtBGKVZk=;
 b=WpZJeHU5x5T1bzn0E5Pqkvv3pCgehk9xqqrNm46+hUf4HwqaOznq9VMHbSC0LPIuTt
 lCWJ5m7vhyKfiiwqcwuUUnEIGQ7v6NukQxGj6O+HCzUEmj462EtiOblmbb4exDjtwzd4
 AJWp0h1eGP2H3UJUDeI42xQdPjn/K7lHDBDSrw52+pJ8GuAFhyKWMONMEEbLtqub6yqk
 ERqOGVRZUo3dcrsRwXxjDtdYRe2HxdIDQV8cIQ8NiwH4AHEqdIe0O5vA6s8bEfgkDER/
 BW1afHs1sH0kIKnONo4s6HiCklJRo+6yoHDolO58FDpYzd01kDZn5fySSSpSBboB4ywf
 7JgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010396; x=1797615196;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XmyDfrqLERWd6hDD91d2y8ZprHcA7YbhxU2FtBGKVZk=;
 b=pU4FTXooZRM+gmqBheRbDv5nrZpNEk9FbolratM7yqLwqnabml4dB3O/yjB6j8zoT9
 b79z01yWuSmF6p7XRGNlPWZYLkN8AZtPIQgWg7pjYSoQYdAxMxBoqzmSPnF5DK0eou8h
 nUrNmnmBw0iavwH4vdxZmQcTiviarC7xTd2nx6vA+I8Vod6qOI01IsUNRbeNQsCmmEe9
 UyVHCtRVVJyxwML55JgBoxx0b8ph5YEEDu/bWjykiTap4oeRuo/Q3ByWDuSjlPAZyRSp
 2emkuTN5k6ybjaGsNFnxPiM5XCMsR2VWih6VDcYkMN7bOpWHfE7zecQarWJaWNqm3PDt
 D41g==
X-Gm-Message-State: AB4q+uFjhaCwmnaVbjGAIqWqOH3Z4twblxn54kOHjLgw3q8ONp7KRaQr
 5XXkPm8VvkLLueVHOBT/k5uMEaprF45V3rBq0NG7qpeakdv8MWEseuPCdDe4xQRyJdg=
X-Gm-Gg: AZFdTZfvW5J4zQp0LzMX0ppWwrVtj5upAus6wzau4FsnPPa9n8Ls70DEIP4pqMYUmu+
 jQszMgQn8ti5tl1eXMdzhps1e8ZS5ZMpQnw2wyXy+d1YqeoW3QtRcA7eBQ4Gyo/M94r6kpLqf9r
 2P03Q+YscsCnucLg8SgSQ8OckxGOA3hZdnXZFD+4Jef7TMRCInNta60+LQd2MMwP3eZg0iMoiAR
 abBAXnIYkRbXaB9zAGVJpyk5vM+bcP7MadRiqeRi4jUlvVAewGx8NjfbPo/t2vQ9S9E+nLn/HUD
 axcIhJ1qDrHRSUuQWoczAUOOnFoadJC6fQnIAd2V9RxUlRq+Rs5s0CE7MoWBiSGvyWsKadMFZze
 3IuSuQasJLzkbvtQv+86Sx/zzEsKHUdXBfBOOHxEEGG1BzmMppiejpBzcfd133AumJIgWByDFtK
 uBERqRDq2wjK+ngOx1jnMzcxH0mIKKSd8NkGqv/ID9GYwmiPhpYvBhdOoDcxANAhRVfyalrDVt4
 rkh7oc1Vpik/7EIYQWW98HZWAcQPgLnVZuS+oMw2m9SVsoh5BGOHb8bKkCADe5/kf9ce1uXlWqY
 DzSDcxpGZi5h3BNOCQlls+mrQ4WlXNCob7s9WchldVn6otUyMRZXi3QEFoJaTau/zjMjaxA=
X-Received: by 2002:a17:90b:5785:b0:3aa:6b5d:9fe4 with SMTP id
 98e67ed59e1d1-3b8ba6d265emr2690402a91.12.1797010395892; 
 Fri, 11 Dec 2026 09:33:15 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4612465a91.17.2026.12.11.09.33.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:33:15 -0800 (PST)
Date: Fri, 11 Dec 2026 09:33:13 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Cheryl Bansal <cheryl.bansal@altera.com>
Cc: dev@dpdk.org, hkalra@marvell.com, bruce.richardson@intel.com,
 anatoly.burakov@intel.com, stable@dpdk.org
Subject: Re: [PATCH] eal/freebsd: set errno when kqueue creation fails
Message-ID: <20261211093313.005c504a@phoenix.local>
In-Reply-To: <20261211113530.1597961-1-cheryl.bansal@altera.com>
References: <20261211113530.1597961-1-cheryl.bansal@altera.com>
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

On Fri, 11 Dec 2026 17:05:30 +0530
Cheryl Bansal <cheryl.bansal@altera.com> wrote:

> rte_eal_init() is documented to return -1 with rte_errno set.
> rte_eal_intr_init() returns -1 when kqueue() fails without setting it,
> so the caller observes rte_errno 0. The Linux version sets it on the
> equivalent pipe() failure.
> 
> Set rte_errno from errno before the error log can change it.
> 
> Fixes: 23150bd8d8a8 ("eal/bsd: add interrupt thread")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
> ---

Yes its better to set errno, but not sure it really needs backport to stable.
My reason is that stable is already getting large and adding more changes just makes
it harder to manage.
