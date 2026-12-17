Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3D9606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IUYHUlQT
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 0829440DDC;
	Thu, 17 Dec 2026 21:29:16 +0100 (CET)
Received: from mail-pf1-x432.google.com (mail-pf1-x432.google.com
 [IPv6:2607:f8b0:4864:20::432])
 by mails.dpdk.org (Postfix) with ESMTPS id 7409940A82
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:29:07 +0100 (CET)
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8e18ee32ab6so536044b3a.2
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539346;
 x=1798144146; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NxtpdsX+rpgso9rOI2G5IH+qs3JHKvqP2bMX2HKPqNY=;
 b=IUYHUlQTfEgjKzWE0/bJPYQAWa2Xy9J5lqvqBl0sNP1/7wwVhiSroICjoWgvxa4P9F
 QG1aYYe9vqBwSMCQmfBeuYvVmUvrrLduwIlQfZLK2VMtyxm82WvotQ2gZt4OMBaQ4AB5
 Zxknb3MXgqhpfS6i/tPq3ZmketW07QgkPDhVnn0kISUqwQCe3PgUpZXvhM04uP3ZaV2c
 l7hRatmKRVF97LmPX53lHQguY2W2Zgu/okJDKI+GfeNIlvpU37Klph75RxRRabSckP6n
 78adNxsAP97zovzq2OVZwFqOYQCe+faMoPrEvwUwMAcyNQxQZ8IQy80WMSw++G1CkMjn
 FhqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539346; x=1798144146;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NxtpdsX+rpgso9rOI2G5IH+qs3JHKvqP2bMX2HKPqNY=;
 b=FbcLkrQ5WIMxtnDPpennrCACAHRU92ZQrbdbKFA1lvO/zxac21OGhbNLCOHl4dKuT4
 3JhkcWho7770LCYVPzr9tDTu5EM2XWbFmfeSCtnA/7EYlKAorWUI+EMop9CSuOUYVgen
 tu//Y1gG63EQK0LQX5v6Rnh5wnhD5+qvY0vrXCSVbNj/DLYpG0ClfLCzP1/8naJia5eV
 tS+9KrFkg436nLq/KKMdGEc7jbrBViUm/i5LP7qWJzoxZ1HNbq8wraP1OEHNC8j8s8lH
 zOhGTUt/yM+u0lQNnpHpRV+x4WXeXJPO/2WsAefZV18G3PitflTEPdsUkTNiheEt401P
 EaZQ==
X-Gm-Message-State: AB4q+uEYsYXDMq3jmhZW1l58xLR5io7anF/lLDG0lwixwuOAwbixDkI+
 rMuJgmO2ukwCY9SdH1WBV7h8R2NWL+Z4nlgytzCu/y5/RUD8U1a8iqEoIE8QECT2eXuikgWKg1h
 FDFFGpPo=
X-Gm-Gg: AZFdTZfShrwzggxxKMfPcFcvpdMAu5m7M6aLQp7vN8jrksMnbyt4rKJDLiWmVmRRmZR
 Umf5ygGrsAe9ZhgAw58Ojcg/mkGwjWrDxkdWmXeO/0lmxztsGMT2IjitE8hmYQx35syBqZQjDj7
 VI++4BdB+jWfnpAaE5c5MzG5HWkaF/GKqfYjbVwkW//45TIFwEh9ofg/cu99niCn79kTX5xv8XU
 XyDsplBxWJNZYqP0Ndl6hlWof1BNhRT5ayV6ElDcAL2/SocN5X0ubKbTg8xnxj7Kb9t1XGMUr4Z
 x6X8VndLFnIKUVJhjC0r0UPvU+BAN+beWTCWibwf1ce/Dq2sqOvMFMgZoOfRtnW6cXak9Nrocp7
 MwsAOAM7xxXewjevB85T7075CiOlOxJ9BCdEUhB21yiGKz/NGtm6hcFUo/m7WvLyrs5vA2WFk66
 d0mUo+xYyPzlpu9mWQ41MoTZYRb591vtqlI20yuuCoUN1frD9sUd25+MU49uW255GK6cKTCE+i/
 Vt6D5qGNWDiIsafm7bvl+8RzjkCR/ZffbpX6nnq1/lpcuugAjI0HiWe6kW4kItAt+fLLbhU8MDz
 8FEayRMsAMQf/VTp4dqbtJ9zjE8QROBVWf4Mi1O/LSA7SyBhhFRZA6Kn7a5ZogHhCcAMImUaYnu
 Ac8HTLT6CX/ALRQ==
X-Received: by 2002:a05:6a00:88f:b0:8e2:a5ee:b3b5 with SMTP id
 d2e1a72fcca58-8f20ff3da81mr2493365b3a.15.1797539345909; 
 Thu, 17 Dec 2026 12:29:05 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.29.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:29:05 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Liron Himi <lironh@marvell.com>
Subject: [PATCH v2 22/22] net/mvpp2: remove redundant flow argument check
Date: Thu, 17 Dec 2026 12:27:34 -0800
Message-ID: <20261217202845.1535754-23-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217202845.1535754-1-stephen@networkplumber.org>
References: <20261211183019.955767-1-stephen@networkplumber.org>
 <20261217202845.1535754-1-stephen@networkplumber.org>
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

The checking of flow API args is now done in ethdev.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/mvpp2/mrvl_flow.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/net/mvpp2/mrvl_flow.c b/drivers/net/mvpp2/mrvl_flow.c
index 9932e28edc..77377590c0 100644
--- a/drivers/net/mvpp2/mrvl_flow.c
+++ b/drivers/net/mvpp2/mrvl_flow.c
@@ -1364,12 +1364,6 @@ mrvl_flow_parse_attr(struct mrvl_priv *priv __rte_unused,
 		     struct rte_flow *flow __rte_unused,
 		     struct rte_flow_error *error)
 {
-	if (!attr) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ATTR,
-				   NULL, "NULL attribute");
-		return -rte_errno;
-	}
-
 	if (attr->group) {
 		rte_flow_error_set(error, ENOTSUP,
 				   RTE_FLOW_ERROR_TYPE_ATTR_GROUP, NULL,
-- 
2.53.0

