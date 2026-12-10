Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2F2606A330
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OeSevfDf
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2B93A400EB;
	Mon, 14 Dec 2026 14:52:38 +0100 (CET)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by mails.dpdk.org (Postfix) with ESMTPS id 7562440041
 for <dev@dpdk.org>; Thu, 10 Dec 2026 17:41:11 +0100 (CET)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so215215e9.0
 for <dev@dpdk.org>; Thu, 10 Dec 2026 08:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796920871; x=1797525671; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=egbjCZj4Kv0m+bmzk4RbLKNNZCfgHvbDoSmnPjc9WIY=;
 b=OeSevfDfRDA8eVxisj5/fOOZ7TzSTB+AdwreyRdKKxdGGkyirEDOO2sw5zkR49HXkI
 sozBtZMTom5LZUEcxQ1pf5djVVzBA4mmDCgjx0ErSC+E6RIY5dYqCFWJ9wSQdjrk4kJ6
 j6v2WxK0xO4ANhpM90eiO2MN3xNoyvDYYST1AUWm5yg1YOsWZYlU8MogOHcnkh4odkf0
 EBWDKOM4CMGm5qHi38j0jn/9Xs5sIe/3SgIPAgT05dTHiWX9AlBkt6wwheFujRiwM6gm
 WH+Kr9Iu7DWDsE9h8MTP9xg/ZbUtJHAykPdJ3htkNiZURdbpd8SJggxoCBWz1T5Lg+Ja
 eUaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796920871; x=1797525671;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=egbjCZj4Kv0m+bmzk4RbLKNNZCfgHvbDoSmnPjc9WIY=;
 b=2BHHCvQz5H2Huy1pZ4GPSkoSGTs+K8fhFkut9X7aIxBARekBU7iDIaoBiM/RNxkv2O
 Uby4oZSGc7LdYA5yECikYRAtMLSic0mIxCnaMMkpSNcF3CrmuvbjH+7tVQAlK/iTi2qI
 ytaHKn4fmakrIJa/ZDZCIyrwylt545CZaTHVh3pNn8Ob1EqnzVudqDHu3BgROaTp/E5e
 SswbDSaT1X/Ax5SzTi/Km1hbLPcFH/IXk6CIsb7GcxqgC/v8GwgLo7U9FNYOlVmAtBR2
 QBV756E3RsGx9OOVsKgYRadtkKAALPUyeyNsrkeZB2dg++lHHU87zbuNaQXPh9EfSLlZ
 UnuQ==
X-Gm-Message-State: APuU4Z9BbG2L8kMyh3mVYd9h3gcURVck4L2No2193rMs8KrVHw0PPFgC
 hhYspO1tUwdvG1DnkbGiVfJ8uio3qefxYwabB4iI63c7+AAby/P29k/3
X-Gm-Gg: AZFdTZcVEtJyFrD9PXfKPfGnAhAG5Lyu5Z6MsYaapJlugxbz16pqy+R+z5xsnc/I2AA
 P0Y2sSi0jTMSwrGl4AvMEX6jwLtOPWTJ1b9TGFEC66J3GPXq7/yx7O9aenwfAS1t3PDX4duIUOR
 2K1Q2B0QwGaNBAag4FARpsw9D85wxgzhhzmM4S+tKMyrUDM2ZnIdAANHkXF9EfGMw0fb1aahGaK
 rxmAyzeC+JirBPXJ8/M30AQxcZcBRXmbR+4oXCHBFb0wOF2yy4EwtATlAqJZoyST68SBLMq/BOr
 Hw2wG7BQCeSyO9Pm2P0q2gfL8ZA8NZMX5+r82uRHFPHQja9MI6Yn4X2ORHdipxErNHBo+dGIg48
 yx/iE1CZNAqtDQ6UPbLjb+bCeb0bDH1XncSae5polYhWaVMllbhapm7FUCrlkd5wUpLyQBU2dEr
 0kxrCTXEheo1QWHUUt4rQ7ZoBwZBr4buemQ1d1dPBqfGW5rhnXTOV7lxSNYUExv7NBKNaK77kL5
 /8cP1mjZvzjE7SkOciZK4ZXCJkMwO8RbnIhN8qPc+sg8e+/Z0LtasunX+0TUOTAYxlJI9Su/+0z
 u/sfDbdMkhdPujD+bPTPFTb9QdDH1E/v87X3ig3/7J5uqhxd
X-Received: by 2002:a05:600c:870b:b0:4bb:deec:8369 with SMTP id
 5b1f17b1804b1-4bc0ece5bfbmr113745615e9.1.1796920870663; 
 Thu, 10 Dec 2026 08:41:10 -0800 (PST)
Received: from localhost.localdomain ([188.254.126.3])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc26f4a9f9sm1387935e9.2.2026.12.10.08.41.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:41:10 -0800 (PST)
From: Mark Bulatov <ms.bulatov7@gmail.com>
To: Devendra Singh Rawat <dsinghrawat@marvell.com>,
 Alok Prasad <palok@marvell.com>, Harish Patil <harish.patil@cavium.com>,
 Rasesh Mody <rmody@marvell.com>, Sony Chacko <sony.chacko@qlogic.com>
Cc: dev@dpdk.org, stable@dpdk.org, Mark Bulatov <ms.bulatov7@gmail.com>,
 Alexey Simakov <bigalex934@gmail.com>
Subject: [PATCH v2] net/qede/base: fix division by zero
Date: Thu, 10 Dec 2026 19:41:00 +0300
Message-Id: <20261210164100.6774-1-ms.bulatov7@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261113140702.4485-1-ms.bulatov7@gmail.com>
References: <20261113140702.4485-1-ms.bulatov7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 14:52:31 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a check to avoid division by zero when non_requested_count == 0 in
ecore_init_wfq_param().

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: ec94dbc57362 ("qede: add base driver")
Cc: stable@dpdk.org

Signed-off-by: Alexey Simakov <bigalex934@gmail.com>
Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
---
v2 changes: Correction of the Fixes tag, description and check 

v1 link:
https://patches.dpdk.org/project/dpdk/patch/20261113140702.4485-1-ms.bulatov7@gmail.com/

 drivers/net/qede/base/ecore_dev.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/net/qede/base/ecore_dev.c b/drivers/net/qede/base/ecore_dev.c
index e895dee405..4ccd328731 100644
--- a/drivers/net/qede/base/ecore_dev.c
+++ b/drivers/net/qede/base/ecore_dev.c
@@ -6483,14 +6483,17 @@ static enum _ecore_status_t ecore_init_wfq_param(struct ecore_hwfn *p_hwfn,
 
 	/* Data left for non requested vports */
 	total_left_rate = min_pf_rate - total_req_min_rate;
-	left_rate_per_vp = total_left_rate / non_requested_count;
 
-	/* validate if non requested get < 1% of min bw */
-	if (left_rate_per_vp < min_pf_rate / ECORE_WFQ_UNIT) {
-		DP_VERBOSE(p_hwfn, ECORE_MSG_LINK,
-			   "Non WFQ configured vports rate [%d Mbps] is less than one percent of configured PF min rate[%d Mbps]\n",
-			   left_rate_per_vp, min_pf_rate);
-		return ECORE_INVAL;
+	if (non_requested_count != 0) {
+		left_rate_per_vp = total_left_rate / non_requested_count;
+
+		/* validate if non requested get < 1% of min bw */
+		if (left_rate_per_vp < min_pf_rate / ECORE_WFQ_UNIT) {
+			DP_VERBOSE(p_hwfn, ECORE_MSG_LINK,
+				   "Non WFQ configured vports rate [%d Mbps] is less than one percent of configured PF min rate[%d Mbps]\n",
+				   left_rate_per_vp, min_pf_rate);
+			return ECORE_INVAL;
+		}
 	}
 
 	/* now req_rate for given vport passes all scenarios.
-- 
2.39.5

