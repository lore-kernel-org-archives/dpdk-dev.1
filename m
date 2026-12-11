Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7915606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DfMvR4KO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0A44A42E1C;
	Fri, 11 Dec 2026 19:30:37 +0100 (CET)
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com
 [209.85.215.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 388E042DB4
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:32 +0100 (CET)
Received: by mail-pg1-f179.google.com with SMTP id
 41be03b00d2f7-ce14e1622d4so661604a12.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013831;
 x=1797618631; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qJHpGtb+PzH2wKht8M/XmTytQUvvEViSxSczcQdz9oI=;
 b=DfMvR4KOIMwUk2H2qd5S7JNlbNnCzecz7VS/J4WNAH3esBDHq5law0I0845G49Sly8
 F84DKS0i7NFJJNWq98HI9aPzPy1uP7RIPzNKyWY+v+ITfap7Yy6DwXzIg8w2fewKhXQ6
 7oIQptbFa+ByNn9j7F0hdnK+85HsbpFBPWiqzR4kANzLKqMsmuh8yQL6+ML2mpqZbYJk
 EyqA6E9pGqMdWLLgS42P0TbxrbuRmXwE/dLiOkWhJPw5QMYTyRNO/bKTbdE22P1NziRi
 ohHufv008s/muHDNVOghnplieJ9acOJZ2qUqQpOFn1n4+Fv/tgLdxbzEDj+6ys2pI1zl
 2LgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013831; x=1797618631;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qJHpGtb+PzH2wKht8M/XmTytQUvvEViSxSczcQdz9oI=;
 b=xAYEXVfQDKwUU82dTZ16u1gfg5ictgBhsO9+K5G8gfo8H/6xJxg4Ondc+XPOyXn9nd
 Q839IDBgQuFXd65z6sqB6ZWwV/yrJWQzSVhNnNeZZp6Zdkn16WY/qB0zKFB0kUWbpYr/
 DXEV0+6y7BhK7uV+UwbDmNGNC8QMV9Ze7UXxM+QF3phAClmvU38JVsBkaSmKibpfwbx2
 Zp1KC1WlvgyQhBDN2xp5DCkvqV8j086aV4tonuZHfvRMafUABEcQyPvV0yE9ogd7EYo1
 cpbsAFt6XSdJbHpCXn7MyEgBbFmGFlv56ZFPzg9gmARAgIchZSyBjnY47kOx+eSEzwPP
 mqqw==
X-Gm-Message-State: AB4q+uFbfXu7BsAsRrrYsPaTq0kjbPilYShcjbMy488z0BLyMZ8OJBOj
 smyXgReobOiehSaolF8Q0ub9KiqBSJJNd6CLWCcqd6NHPFsxuXKaaYIe3OVc7uemnWwU9vGOP0U
 l4z8n
X-Gm-Gg: AZFdTZebK7dEBaehwFCATPy2FQLvArDNBlCYwISgUmxDtWiCgJyPE5tXMp9tlu/7QSu
 3dmpni6N66lXGaDvzGw38SnhrwjhGNu22l9MoQX6+LDYVjbf5u57GLOsg0I4G7coVBOaTFWSNYo
 ifjHsFAKJHm1mXfKmJd1hJI/1vwSSK+hgvRO4psPs5HK5rm4EYK9qFEk0XWoasuDfYXofkKWwaF
 rxuqtUhsXUWAWiyK/OMNmLhpHOogQdxDSEa4ymZOcPU89zqM5wcqKQ7lweNZV9MuRo00DISrUfL
 jAZaOnFq8o0Oz8txQu72sOuxcz77dqvAnir3pGmdY0ttL4TnIfmr2QD0rY3pUgm9qLU616SlSAH
 RKKbQIMrIkwTZlehfWbiI4WzqdbWJ56Dy5ku6QGFoiEubR/HOUtANF2ITtORR13JOBGVLTuj/L7
 /DBc+dDGddFKZwG6P4brU3yRyS0Mhe6B7ct+crYTPFyxcvsc5wUBZadKkpZlrbKkQIT3A9HM9q0
 BID1lVMntwgEf14SRqUr6Mmt1w539yn6mPrtX4Z7HsEtI2S4E+MlkBuCXIhrPyadx6RP/yoKcde
 3kLzJ3+KJliY814O3HQE5eVHDOsUKJlkv32YhlbXi02wnXkBRfZ/lA4cjJgzvL0m27Xj
X-Received: by 2002:a17:90b:2f07:b0:3b8:b7c8:a867 with SMTP id
 98e67ed59e1d1-3b8ba8350dbmr3382931a91.35.1797013830629; 
 Fri, 11 Dec 2026 10:30:30 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:30 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Feifei Wang <wangfeifei40@huawei.com>
Subject: [PATCH 11/19] net/hinic3: remove redundant flow argument checks
Date: Fri, 11 Dec 2026 10:28:39 -0800
Message-ID: <20261211183019.955767-12-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211183019.955767-1-stephen@networkplumber.org>
References: <20261211183019.955767-1-stephen@networkplumber.org>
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
 drivers/net/hinic3/hinic3_flow.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/net/hinic3/hinic3_flow.c b/drivers/net/hinic3/hinic3_flow.c
index 5c255619e3..6acd127d27 100644
--- a/drivers/net/hinic3/hinic3_flow.c
+++ b/drivers/net/hinic3/hinic3_flow.c
@@ -1149,13 +1149,6 @@ hinic3_flow_parse(struct rte_eth_dev *dev, const struct rte_flow_attr *attr,
 	hinic3_parse_filter_t parse_filter;
 	uint32_t pattern_num = 0;
 	int ret = 0;
-	/* Check whether the parameter is valid. */
-	if (!pattern || !actions || !attr) {
-		rte_flow_error_set(error, EINVAL,
-				   RTE_FLOW_ERROR_TYPE_UNSPECIFIED, NULL,
-				   "NULL param.");
-		return -rte_errno;
-	}
 
 	while ((pattern + pattern_num)->type != RTE_FLOW_ITEM_TYPE_END) {
 		pattern_num++;
-- 
2.53.0

