Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D842A606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihZe1+K4
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id ACF4F4021E;
	Tue, 15 Dec 2026 11:20:40 +0100 (CET)
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com
 [74.125.227.139])
 by mails.dpdk.org (Postfix) with ESMTPS id 78000400FD
 for <dev@dpdk.org>; Tue, 15 Dec 2026 02:54:24 +0100 (CET)
Received: by mail-pj2-f11.google.com with SMTP id
 d9443c01a7336-2efb7c0225bso614575ad.1
 for <dev@dpdk.org>; Mon, 14 Dec 2026 17:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797299663; x=1797904463; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iw9j3c7vc1DJPvI6ke/YEpE3ejvlYbS5P2PG0c4wj8U=;
 b=ihZe1+K4/BnJqWtvw0K5LtKMaZqd613b+6sT0lM+eGyVB8QZGSNgNkaAU89J9W1YKw
 mK4EPX63xAeVtM3T5MzlOysT4iYPMsMZ9vImL84d5cZdyHj49D5VhzLuYayb/4eF1ZAE
 HO54+vWfQ5nKu20nqjIhRjlKOcZtUtw/GYwdGwpt/Hl6gYt30eINt+Mcb54L0buVokTB
 uaXlqV+kNiseHI0F7mLVv+HLOExyeBJ0RenGu24y0kYO1cVovDCj3yzvUfOJr1OGCHjJ
 ZPX8ANMc2RISy+nJfvNShZeru31d5wiJ7/J6WZnfwbkjcius3OUG87ncCCet8uNcP2db
 vZSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797299663; x=1797904463;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iw9j3c7vc1DJPvI6ke/YEpE3ejvlYbS5P2PG0c4wj8U=;
 b=bD18cmyVQLTJE1sg0GFN7dVBk2SQCp5Jc+/Jpi87XWxS6o6MWh9hreT0ziYxleE3Ec
 7/4PE/aM8/8PsO0cgYjs2qFlPfRmRyGpqXNi3hg6yrRwKBP9NG0kTZ/DCozEiXtKIgjr
 eWke/nZ2wQ3GuQXhM4in4kUWMP6Ic4oEICp3H1GuXGtm6786EoW7K9UJujHSfu9EeR77
 QPHeMZNMGh1JRX9KFdmkDCsniLwCsDnTmlxB+h1SqBFM9y4wT/y5CUPn66hVL2OjWmjr
 DgQ/Mf3qu063WO3ydK+ze/oncXCYqZpxhrs8Xy7oAC1ZXKN3HdmofM1WfTC9RLtBVwsf
 p1ew==
X-Gm-Message-State: AB4q+uG1A1Xp2tiqBRnHrltjUCVeTgu5Y3M3/ShIG4JyDiDHdS1oUfRR
 iwnksqi8/ZpBZiDAYPUkjgm6kd0w5R57pGgKidf2pXqif+ClUNYiMAGA
X-Gm-Gg: AZFdTZeSACygKZVGzmWEJ4E//qFiawTHn+n8eUWc7EGvxvRiF2F9GPeR28ivPlKC7Tb
 RuHlhA+cWPlESzUFOaW354/NbsjkzRzflWrVsuxuIEUJ5tPRb8QDKg8DuLQ0GoJKc4vSr9/pIsI
 SaFVuw/lKRZlRMX0xA/dHtNqQ2CmcyeTobqUEXNSr6a00h4gFyhxRKiSyzELm7AIYAhmY6rzrsp
 Mbdbrqm5xWNMy9QxCpiyZuOLjbxeqYaI3mCHgaSLzS8Ty+FvyvRoP+yrtcitP16QxODKthByMme
 A0LurqayovECJCXmyFH3RteP+aWV9pwHlQPcZzERzkAcOc97hlisqWch1KAz5y5jnywgbDUwLxY
 fRmsfFsg6STxTJ+l9Keb7SO/30wAU3HdZfg9HrMpxD/OxDETUkiUxjnALnoY2CH4PFCDKjh3QL7
 Blj24eZVVBTuvxCxrw0XGxrntqRlMxtwP7Q0PuWKB1oMY81NdxEZUTz9wbrrzp0XPRxoAk7sbsH
 d7pEYdMo0MYbQ2+tJd2i8XoX2bhZLjcw3Fhy1stHh0ATgafWI6OA4pPBXGM1gpCQ/FfOrPJWcP/
 8U5QQNCTaX4RgOBlLest8Zg/UbzbqcciOnMu7LjC3TzaO51pKKgVfMS8B7rAeOrXpq+m+AMNjPX
 vA+t1dG3V2U1APcE=
X-Received: by 2002:a17:902:e74f:b0:2e9:6333:fba8 with SMTP id
 d9443c01a7336-2f504126425mr5090385ad.16.1797299662754; 
 Mon, 14 Dec 2026 17:54:22 -0800 (PST)
Received: from [10.10.4.101] ([111.196.132.39])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9adbdsm1991955ad.49.2026.12.14.17.54.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:54:22 -0800 (PST)
From: Mingyang Wang <sugarbliss1206@gmail.com>
To: mb@smartsharesystems.com, wathsala.vithanage@arm.com,
 bruce.richardson@intel.com, thomas@monjalon.net
Cc: dev@dpdk.org, david.marchand@redhat.com, yangxingui@huawei.com,
 fengchengwen@huawei.com, olivier.matz@6wind.com
Subject: [PATCH 0/4] mbuf: use L1D cache line size for part2 prefetch
Date: Tue, 15 Dec 2026 09:53:35 +0800
Message-Id: <20261215015339.3359462-1-sugarbliss1206@gmail.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 11:20:34 +0100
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Kunpeng, rte_prefetch0() targets L1D, where cache lines are 64
bytes. The global cache line size is 128 bytes, so the current mbuf
helper skips the prefetch for the second 64 bytes.

Following Morten Brørup's suggestion, let each cache level inherit its
line size from the next outer level, starting with RTE_CACHE_LINE_SIZE.
Use the configured L1D line size in rte_mbuf_prefetch_part2().

Patch 3 configures Kunpeng 920 (0xd01). The test machine reports part
0xd02 (MIDR_EL1 0x480fd020), which DPDK maps to Kunpeng 930. Linux
reports 64/64/128-byte L1D/L2/L3 lines on this machine, so patch 4
configures that part separately.

Tested on 0xd02 with GCC 10.3.1. Calling both helpers now generates
two PRFM PLDL1KEEP instructions for m and m + 64 in the native build.
The Kunpeng 920 build also emits two, while generic Armv8-A retains
one. The native mbuf size and alignment remain 128 bytes.
Both prefetch_autotest and mbuf_autotest passed.

Mingyang Wang (4):
  eal: add per-level cache line size macros
  mbuf: use L1D cache line size for part2 prefetch
  config/arm: set L2 cache line size for Kunpeng 920
  config/arm: set L2 cache line size for Kunpeng 930

 .mailmap               |  1 +
 config/arm/meson.build |  2 ++
 config/rte_config.h    | 11 +++++++++++
 lib/mbuf/rte_mbuf.h    | 11 +++++------
 4 files changed, 19 insertions(+), 6 deletions(-)

-- 
2.33.0

