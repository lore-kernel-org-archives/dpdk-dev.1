Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE1C606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TIBTWDVD
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EF3AB427BD;
	Sat,  5 Dec 2026 21:53:19 +0100 (CET)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by mails.dpdk.org (Postfix) with ESMTPS id B5D3240E5E
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:17 +0100 (CET)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3b53db3d0a5so995761a91.0
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503996;
 x=1797108796; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7o3KRBy55/NghK2JInpLdRht94jspptlDDmEjn93CiE=;
 b=TIBTWDVDZjwc7NDqaZoQGxGPbgR3HmnBwvvLs0TnOfotqQo7glhbg7Fx64f9yesp6q
 +3o0gXidlmnctqkOx7w+kjvVRhy8TZIqaU3aSLoP7zkRxDOeo7zG+Q/CZ04GGfCYQZU9
 HeBouBJpeGhME7UUn1MjfMq0gUW/U7ZZE3E2whZIRzPfJta0UeEpOdYTWEiRkM6TZM96
 HS7F9GgRQS+mulZh6esa0Tze/5bWwGpOZVuyccxlodcr1N+UskSR/7KD51LH8fvIbvSJ
 2xYt69OTS2izaagoUuuIINwnaLiF5Hp5S1kaE+o/GkFFg89LtXMeK9LJAIPvLY6nJHBJ
 kQ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503996; x=1797108796;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7o3KRBy55/NghK2JInpLdRht94jspptlDDmEjn93CiE=;
 b=u6pyWkghdUwPdsFjtF/W6EDROuOEk/7k+v5x+EXwqRYRfRVSLvFFYr1NBn0cdO59jM
 Z1RyifNcgWVHZ2OLuxnH6nSTwSg4+lhb4LrQo9SLVvPOkHtJRXsFhn014N3hCYKWTAC2
 Q0HjQ1lR2jrC0iYWFdtVxYFJlACl1k5mK/z8ZNkKbIDyunYmoS7elGmcL9+zb6gIOmfm
 FHRRbdmVE6ZPFOW99Z/5CPdYVDkVj084kdFPoWa6uSdoq226ISOIz9DiFMMB28YcF7fe
 DSqoa3f2IAXF7djmsvULmZl1wxWYGgnsFX1PYIw2Md7Q4jnsIOSAby/x6kflsSHxq9Is
 yf+Q==
X-Gm-Message-State: AB4q+uEHUqbvkpZi023Jx0yi4Fc6fN5HdO2K8AqqBPcL1sabkViZ13aA
 S6CH4+ZZsqZ842qhl4lQ5obXmY5F3SSueichdq3gge5wuyM/UGrZMY1b9fNxdvmzTYH0vYZi1JX
 WYPA+oyc=
X-Gm-Gg: AZFdTZfblN8nWR1j6WPzI4BgJ1UStY3gGdo6YLZDbAen1sdi4Pfcic4N+E1yGi2lYGR
 E6ag4W/0uFnOV5YFZvfvCDLq8GvIMeuetawtPnrW9noBQPyahbeIou43FaNKnTZnaz6nez55qDV
 gKGwKAdimpy5X2KDoNB0pkxR3Kfpel6eDoZTdlboe1t0XzvEwTSB8kUg8LTZxCYrymTrnJwRgx/
 ZcwQJB0zu22mZmmCwYGFWS1LOj072uCKAdH5m7xjZCOz/j9gBQ03RBqfp3vX3AdIUqlSVl17ozc
 lxsOEOY3uYbc3AAdQf6CPhiCMjPPptzIgRxdPow/kUYS1mdIeycJEYpzNBlsLguzcmBI4T04OEh
 BK1F0WfJ1WpqwkQF5wuKeKg2iSq7joKlQkEdoJxbOcctK5WkibS6uox3n4rs2wvO607rGAABRKh
 FUgo+iJScw/VeuaMx51NZbUpGaOLo1n4mJrCMjMICffpEozFF5tpFLNMK/t7tTueyPFrSlLTMeq
 WBv6hsqNwg1JLwn7eFLNX2fZ17xmHTEJnFZ91DP6B4W3O7I92NxdGv2h3OT7pDzIxS1fFQnWB8a
 auccENhEFNYzAaPZm27D6fZLqtGJ8ADDKaJuzn/PJraqlcJrcsTjEGsHiCU1A6WYgLS0
X-Received: by 2002:a17:90b:2790:b0:3b0:a7b5:c046 with SMTP id
 98e67ed59e1d1-3b5e063eb42mr5594753a91.54.1796503996268; 
 Sat, 05 Dec 2026 12:53:16 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:15 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Xingui Yang <yangxingui@huawei.com>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH v5 45/68] net/hns3: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:16 -0800
Message-ID: <20261205205221.1131118-46-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205205221.1131118-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hns3_parse_mbx_time_limit() checks neither errno nor the end pointer, so
a malformed value such as "abc" is taken as zero and then silently
ignored by the range test that follows.

The range test is now part of the conversion, which keeps the existing
behaviour of leaving the default in place when the value is out of
range.

The device capability mask parser is converted separately, later in this
series, since it needs the hexadecimal handler rather than a decimal one.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/hns3/hns3_common.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/net/hns3/hns3_common.c b/drivers/net/hns3/hns3_common.c
index 4ce7a2c722..dd761fcef6 100644
--- a/drivers/net/hns3/hns3_common.c
+++ b/drivers/net/hns3/hns3_common.c
@@ -231,14 +231,13 @@ hns3_parse_mbx_time_limit(const char *key, const char *value, void *extra_args)
 	if (value == NULL || extra_args == NULL)
 		return 0;
 
-	val = strtoul(value, NULL, HNS3_CONVERT_TO_DECIMAL);
-
 	/*
 	 * 500ms is empirical value in process of mailbox communication. If
 	 * the delay value is set to one lower than the empirical value, mailbox
 	 * communication may fail.
 	 */
-	if (val > HNS3_MBX_DEF_TIME_LIMIT_MS && val <= UINT16_MAX)
+	if (rte_kvargs_to_uint(value, HNS3_MBX_DEF_TIME_LIMIT_MS + 1,
+			       UINT16_MAX, &val) == 0)
 		*(uint16_t *)extra_args = val;
 
 	return 0;
-- 
2.53.0

