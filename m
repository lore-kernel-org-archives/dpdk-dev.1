Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816A5606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M4uRO4e6
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3160740695;
	Mon, 30 Nov 2026 22:52:18 +0100 (CET)
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com
 [209.85.210.177])
 by mails.dpdk.org (Postfix) with ESMTPS id AEF8B40614
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:11 +0100 (CET)
Received: by mail-pf1-f177.google.com with SMTP id
 d2e1a72fcca58-8a0880a46e7so6526842b3a.1
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075530;
 x=1796680330; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mv5noGofyCgW2j3vnfcPf3v015+8J2a3hW/+tVknBWU=;
 b=M4uRO4e6oB7ircqRCiffU9rta95fYN29zLHJIlZdxmpITcbdVimYIJSR78QOgOquSA
 MfMgAIxl3OYqyozXABBE6DPcxZeYsmKgbI+7tQ5cqTiqYYiHTfeWgx0aQpYtzWaLXdD7
 4REycTip8WRxYDE1EcsOzfm7Mo9Q93gNwHvcrL1ECp/wEEdei5OSx2zBPpwpB6igp/ZA
 bdFgqJSkBcEJX74TUYC5ivJ6QTFMOepMzhincq/wb830BbNgOFDpFTx6SNpNhcGdPRjJ
 S+0gN3Dl+8uF3sG7UaWmX/8COXKUe4u4M35yJFxKYlB2MPmAqJHgPNzXq3AGvY/JT/lL
 7JRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075530; x=1796680330;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mv5noGofyCgW2j3vnfcPf3v015+8J2a3hW/+tVknBWU=;
 b=bGBzeie4o9cMwpdAGPc3E23DpFUkWrXpQ6RtN0aOn8bRUUZn7E+3A66O/V3QA9mfES
 PL+mjVN+U9OKd0rXbKVr2FNb/T3ThUYaVfRDm/Vvb4/pB3qYLUnXNzFn6KaDI0tN46ui
 3v9LtPlAi90l40iKpG50dBydMycteUM1GMT1buW9LWaRx4qymFg18kGBLwZGv/THeQm9
 0J3CImOonSLjnybSnUwr3VV33X5J1AHNPFJCJYMCtODEINNQB0MPz7G5b2hGRDgxkazL
 fb59v69T+W6bS3cuo1XOTN7ZN9RRNBf2TpGxL+g/RTKybAr5aZR8dCTZvCmmjbw83cTr
 ZnOw==
X-Gm-Message-State: APuU4Z//FelfRGSUodvCdEFdFNyJAKN2eHqasnRHaI/DldtnAH2f7KHH
 XwwrmRelISjOu4+HVc0Ysit8RPKKc90/zb9in8rBvctdDAP0LxQPeHmIIOvRCJgLWhvdDc8VUa4
 uY0jbTaY=
X-Gm-Gg: AZFdTZdmp9kCb+X86vq99ZCds+qYax1rXhUDBsO0dfqQCOQEn2hb1JaUSfq9wP85Rmc
 sMJDe6wv+xexwhbqiLNwSIkpqUfutaaycxeajboyQz37eFaXMD9OI7FPt5Fj2uJGf+G56M3FDPT
 zPy3SKxs68DsznjVZmG5GgKEtoX6hoMAten65uza6qMS9/l8X6uLxnDHdGyMRt4CTqKKGTSXiub
 qGM0bQC+x+VmnZEfsn9EEbZYeJQILFWZQnNB3+ppHbGaffFS/iOofZCvfiyjK5JGAf04US1zhmy
 ym9z5Hn1DRIgKiucn9UPCaJ1AFhPmCIBl7gLa177w3sgQCV2OjkAbG6RQCgQsMnarqB/xWilivl
 AYsBUCioY3P4Z3gCi7ur9z7ctD0FjJLgq66dKx273cyOzgHp/X5VDtIbU1bG4+mTc3myZ0rZM80
 JI1FzUJX1SC9YcTzFy5vR8CYy/TrCgNmfTbMFpUM9PrLye96+kNe0Z5Zvu9HZ348Ji36lA5vOdP
 0jA0LFPn29INjGy/n46Xg55ZU8lq5AlNFcskSwALw+Kk0al3DC2HBpsgcRxfFkFtcXHydCtZzAv
 Hg5z7UnKspWBW9y2moLMFvi6CgyE/d1UJMUN9pPg4nBnOBqa5RVbaTGvjhhQ4jNVrR7XJq5Fqm1
 5/nVb+uG+U6LfiA==
X-Received: by 2002:a05:6a00:b90:b0:884:831e:d0e3 with SMTP id
 d2e1a72fcca58-8c87cc43678mr24605304b3a.17.1796075530163; 
 Mon, 30 Nov 2026 13:52:10 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:09 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v2 06/38] eal: silence unreachable code in version string
Date: Mon, 30 Nov 2026 13:49:12 -0800
Message-ID: <20261130215203.886245-7-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130215203.886245-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rte_version() used "strlen(RTE_VER_SUFFIX) == 0" to detect an empty
suffix. Clang evaluates strlen of a constant string at compile time
and then reports the other branch as unreachable code.

Use sizeof instead, which clang treats as a configuration value and
does not warn about. Note that sizeof of a string literal includes
the NUL terminator, so the empty string is sizeof 1 rather than 0.

Also fix the indentation of the else.

Bugzilla ID: 2135

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
---
 lib/eal/common/rte_version.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/eal/common/rte_version.c b/lib/eal/common/rte_version.c
index 627b89d4a8..864d0cfdc5 100644
--- a/lib/eal/common/rte_version.c
+++ b/lib/eal/common/rte_version.c
@@ -36,14 +36,15 @@ rte_version(void)
 	static char version[32];
 	if (version[0] != 0)
 		return version;
-	if (strlen(RTE_VER_SUFFIX) == 0)
+
+	if (sizeof(RTE_VER_SUFFIX) == 1)	/* empty string */
 		snprintf(version, sizeof(version), "%s %d.%02d.%d",
 				RTE_VER_PREFIX,
 				RTE_VER_YEAR,
 				RTE_VER_MONTH,
 				RTE_VER_MINOR);
-		else
-			snprintf(version, sizeof(version), "%s %d.%02d.%d%s%d",
+	else
+		snprintf(version, sizeof(version), "%s %d.%02d.%d%s%d",
 				RTE_VER_PREFIX,
 				RTE_VER_YEAR,
 				RTE_VER_MONTH,
-- 
2.53.0

