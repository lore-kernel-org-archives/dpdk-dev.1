Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94350606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bPiD9jUR
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C940843269;
	Fri, 11 Dec 2026 19:49:37 +0100 (CET)
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com
 [209.85.210.170])
 by mails.dpdk.org (Postfix) with ESMTPS id A7CFC42F29
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:25 +0100 (CET)
Received: by mail-pf1-f170.google.com with SMTP id
 d2e1a72fcca58-8e07f81c279so736166b3a.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014964;
 x=1797619764; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Lm7aADYFVgHQ887edQ0CjpiJw+vF9ZXPORHf8ANgbyE=;
 b=bPiD9jURA/GQtSyodxKknebxDGCUjC60gd1JyHBTBwvY1UDe11mzCYYutxKDeR3zIF
 QKSwu1YZyKyOUYbViCfZY9hXI2KqATIN5J/bOYxymn1m2TjKCyNru9p2AjRUW0ns25MS
 e0CzGUVgQ7rTeQcMIW4XC+vm+DBzXv+FQtpHq93PZPeII5MqlZztiyQCPsV+8iu61baF
 pMzayS1WNd3z2l2EySAAZkjNk9OWDDjCIvpqFL3XKY5necw+yOGJkn7svauq4kVSNYel
 NdNPLl0OzXNUlxinSiENwXjzMK0FvoISE2zgyKSPZGGNH//vkUqU0TwZtbE1BIMbkXEq
 ycJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014964; x=1797619764;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Lm7aADYFVgHQ887edQ0CjpiJw+vF9ZXPORHf8ANgbyE=;
 b=uxkhNKhwE/Zl/RJSwyme9d1ADbpb2SNaHcwU+wYAM7lWg8XFT/TLANxSgdtm0GI22E
 XM2Ky1WPwPwbkbLdpsZMCfOjJWgbswQK2GnTlnxLxlSLaUkQED3n548o8wDi5Z8vBjAH
 5+qyYHoCeoGth0o8AN5tA5VUoYVZVwDMnGTRe6N8JkLEWSYU6AzdSzC6atyB5SwdG6oK
 XUTEikmQ45w8t/CFdVDvBJzOA4jnWmDJJWoe2FTqqqSJDbm46yqODsF5aEPvmwP80l/F
 //NXk/5AASnWVqHGUHw6FDdLRO8QU1uKjxTMgzOevIilLgMsoq5BBJCki8NYGaqCebPa
 Y6Hg==
X-Gm-Message-State: AB4q+uGISml/GIJla0fzE7sST0mjoR7FB7lyyGZvCQhig0zfbCGYkG9O
 gopv5vvmcyqf/RbxslY5bmCIKaAWxiti4g0tiioR+3fXcMPuBszrYIpu7oBo9YFko966Mkzw9Fk
 ga1+ToHM=
X-Gm-Gg: AZFdTZcOQK30pnQeAMyYXxOBvndt5A/fs4dOTYL4l41zvKCYEmEhkGyDMyguh3jsqSD
 eZ4+gl7ALYKlF06p2F24Fug1+6UX16L41bY6Kxh1iw4ofeq4P/gX5Av68vIJ9ZDO3eQjVUVrdgU
 3VjSEt/2XZBJNHxL1cqhOXQBslbcDU+0UD8RT6rQ7ZI5w/ty2dH+dojNVdznS42pCKfMLpsn1wb
 gaWuUEosKWF+GjNXT9nstPZHAvkKMCysX+2PAxkGyihwNxiuxNCSYl0vW0I/fzLyF8+FcAEQ/AV
 1IXs11GZ7Z3YDyU/a39xHD99gTEHtfFRX58gWAUaqQolvzXfxcWC8mUfSFmfGfcR9N3stVBJ+l8
 DzalLunF2nA4DY3FdP4WrZjnZuE47p1HH726i5Y4GAtXrMmzZK5Xe57OHVG/AtjXKrYCQa8ME5f
 w9eaYMrTZ7iGg2GDFT2Z61Vzz3NX+Idlu0e4Na+ukoDBJ+Ps3nKCydV5Es+OcOlMu9hyjJTM9zD
 Zq5gXmm+oQc3eObeYDb/wAmvyPISERqwDYscYSlxAw3BAgzLXG50JYa2mXt57yR+Rb8CMS4yUV1
 CCMkJbjgmSsjVDVdbstxz2iVdi49Pzfw5zB1X2bFV93MZMMNJtUPy58R2cKLp+uOyGFg
X-Received: by 2002:a05:6a00:14d3:b0:897:ffff:c18a with SMTP id
 d2e1a72fcca58-8e7c43ac42dmr3494318b3a.7.1797014964168; 
 Fri, 11 Dec 2026 10:49:24 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:23 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH v7 63/69] dma/hisi_acc: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:18 -0800
Message-ID: <20261211184829.1063545-64-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211184829.1063545-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261211184829.1063545-1-stephen@networkplumber.org>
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

hacc_dma_parse_queues() open codes the errno and end pointer checks the
helper performs. A queue count of zero is rejected by making one the
minimum of the accepted range, as before.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Acked-by: Chengwen Feng <fengchengwen@huawei.com>
---
 drivers/dma/hisi_acc/hisi_acc_dmadev.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/dma/hisi_acc/hisi_acc_dmadev.c b/drivers/dma/hisi_acc/hisi_acc_dmadev.c
index 196aaadc05..7db93852a3 100644
--- a/drivers/dma/hisi_acc/hisi_acc_dmadev.c
+++ b/drivers/dma/hisi_acc/hisi_acc_dmadev.c
@@ -660,13 +660,10 @@ hacc_dma_parse_queues(const char *key, const char *value, void *extra_args)
 {
 	struct hacc_dma_config *config = extra_args;
 	uint64_t val;
-	char *end;
 
 	RTE_SET_USED(key);
 
-	errno = 0;
-	val = strtoull(value, &end, 0);
-	if (errno == ERANGE || value == end || *end != '\0' || val == 0) {
+	if (rte_kvargs_to_uint(value, 1, UINT64_MAX, &val) < 0) {
 		HACC_DMA_LOG(ERR, "%s invalid queues! set to default one queue!",
 			    config->dev->name);
 		config->queues = HACC_DMA_DEFAULT_QUEUES;
-- 
2.53.0

