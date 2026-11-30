Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43326606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 17:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bOYarl7u
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 53B1140279;
	Mon, 30 Nov 2026 18:39:51 +0100 (CET)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 761FA4026E
 for <dev@dpdk.org>; Mon, 30 Nov 2026 18:39:50 +0100 (CET)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8b58d6f67a5so5286324b3a.2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 09:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796060389;
 x=1796665189; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JK+Qzw9nfkmnam+vvbe2grBPGwXotB/rvA9wmb8fDGM=;
 b=bOYarl7uN6ObSosYJraJYhNgZDvhu0QvmqwQ2sYc7AdXx5ysEVkONLsV7BJ3k8Bi1K
 8YkuyuWts4JtF5EwIQ6MPjHAtysB1ECXwNCs9D4uf1l7xiD4QGKn0kPJlLlmBvRbVVCI
 V08E79y4D90Dmg/fS/LDH6WU2qMP6IRLsa0pFe2PV+lGQgezhc4p1r8RV+A8sh1rAkFD
 8nuiPrc5l8CLLJXOPyCalrHyXk8vDVS222NE9/p2bT3uauWYUt3+sKi9O2dE+FNwC0a6
 PUmtZMkFMS4+3paSHSqYVoc0KFDFaWhW3OAtRwHz+WEKQCPMkuZdMN+UxxHRsBHLAPzN
 5s1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060389; x=1796665189;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JK+Qzw9nfkmnam+vvbe2grBPGwXotB/rvA9wmb8fDGM=;
 b=jWCtwRuodfZ7CfOZoj7Mysx+7KAS3oaR4xBo2yj5ZSOLb+budYB/Ov3r3WqWrJMIak
 cbkh18A1FE69gvVYdAwIHo909r2y4X77tMyjY0nvmZeCKtMtYf/sBhYtlfA7zqeg5+Vo
 4NrClJeeSzhWKBUK7dZH+4chtadEWgGyTuqxtrJNPB5JA5ZHxGldRSubg2f4KjOCNsud
 AR1XVirVPsMEnHu5gSpUj0PPGb1LhHn5emAYzJN9DEShg10LOSpPKWHvNWuH82DfYvGj
 2RYneTkMWr0tvDQb9FyDUMEJ0pVW5Ke0fK0RUXvMxbY/cqyptMYhnjfRkHwJqSyylCjb
 tgLA==
X-Forwarded-Encrypted: i=1;
 AL+hErGgosNuSPBSgOB3VMmhe/0VmK5Xsox3KZGGOTgiHTU/30mqYA3QwActPWw9AVu2BE8j8x8=@dpdk.org
X-Gm-Message-State: APuU4Z+5lfboNoSwbCslcinNPZNNQ/qa+FxV4lMJhFjMm/uu04gkdq4T
 3cgvygKXIpDCWvfFpLZbhw5/AMUg7zcim0QSMwbLbTBTJA1EBFj7EcDfNM7Fn1nYp7M=
X-Gm-Gg: AZFdTZe3/JNG5PN6PlCRLiEcE1UFB/zTh1DWxcrurNpeHgyPdDcmDWE2CPJsEkq/jdk
 2W2jNXe+ALsJSFZfNAX/O7N9K2aBNbWBqQ1CoORhFzyVhVceA5Hssi/1SAO7v5Rth6evQizHEn/
 /9Jg9F8IRO7i8iwwKKyYZELtdikLJIEuG1MQJpIQ+EH8w+XW9tdG868lKCWtZcGEuA5O5H1DsEZ
 tiEVjNEefjsDCQ6pcujRi1WRo2sc/4h8eAqcuBQToaUBQ4pYcYcVxGLWWiRmRVEX9cW9MTHu+G7
 MjUjYsJxPX62Ao6yL8m62J801OFI2XJ5kru+hsP4tu7z9O6Y9WEIiidEJU3ZzTp+4bqjbjPezRI
 UfuPCwXsnOZ6T9+VNlrQISvPITg2XRcdx5CYDSjiZ3p+tg9UxMifBSIBW8csAhjl850lyVmIOaL
 g0eF/XAZFyCi1qBlgyxz67Jt/O1mb7K10d0GIPk/cOIZRT6ERGlQwmzslviGQsxvfhmCToBcpG/
 b/eERPxSDimC0BxeZ05TBQS1dwxeuJhS3HXoH3s0qlp1Dpr2w4kKiteQNDPfBssPQWwKkJ5t5g9
 ViGdvLoG1xAOFmF4kytIplyOroBK7ozvxVBUFY18Z9t4govObxd+ztd2976ynSyEZ5EmVGg=
X-Received: by 2002:a05:6a21:3a41:b0:3e1:bfb9:55f1 with SMTP id
 adf61e73a8af0-4014e655b0cmr39191632637.53.1796060388736; 
 Mon, 30 Nov 2026 09:39:48 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm16604985a12.29.2026.11.30.09.39.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:39:48 -0800 (PST)
Date: Mon, 30 Nov 2026 09:39:46 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Cheryl Bansal <cheryl.bansal@altera.com>
Cc: bruce.richardson@intel.com, david.marchand@redhat.com, arnon@qwilt.com,
 dev@dpdk.org, stable@dpdk.org
Subject: Re: [PATCH] eal: set errno when shared config init fails
Message-ID: <20261130093946.7b902e3c@phoenix.local>
In-Reply-To: <20261130150902.2562849-1-cheryl.bansal@altera.com>
References: <20261130150902.2562849-1-cheryl.bansal@altera.com>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 20:39:02 +0530
Cheryl Bansal <cheryl.bansal@altera.com> wrote:

> rte_eal_init() is documented to return -1 with rte_errno set.
> rte_config_init() returns -1 without setting it, so a second primary
> process fails the config lock and the caller observes rte_errno 0.
> 
> Set EAGAIN at that failure. It is the code returned when the lock is
> held, and rte_eal_init() already documents it as a resource that can
> be retried. The same assignment covers the other config init failures,
> which matches the one code used for each later init stage.
> 
> Bugzilla ID: 2156
> Fixes: 4e8854ae89fa ("eal: do not panic on shared memory init")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
> ---

I would use EBUSY since caller probably can't retry with any more succes
