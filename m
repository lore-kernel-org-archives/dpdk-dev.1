Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE7C606A331
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=j8IuCQ+3
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4E1F742E5B;
	Fri, 11 Dec 2026 19:30:42 +0100 (CET)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 2F94142E36
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:37 +0100 (CET)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b602512f9aso682928a91.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013836;
 x=1797618636; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zxgld21EEmmpn71kw55EKwPVdqTWt+VJYvsSm5Yeu08=;
 b=j8IuCQ+3HspM1Y3exKrEsEr/SPmO36kOJY/DZbYJfZpr2Fu0kSxz6+18jbMeYaZTNI
 WH6dhyqgkTE2ThxWUOUidWrrPEL6psavAcXdshN/udDnfY2FXuGzeQb/sSuD0cyrOX2O
 DVdFujii2YVs2ZfHy6IuE7rPZ2IXpAf0SJn6p2uVyn3ECeeWH+pGY8K9+aiEBIEinUrM
 A3uSp85cx8L1yLqq/KKBU+lnm48mHLK2jT4KYBc4u0X1vr7Syol6mE7Kr8EwC/sJYSEL
 SuxFTp8GTXfBYPpbxZl9VMHo20AlxmiFH3Yohfg5vM7vxiHsDOyuWlEKZ9Zp8x0gmpk6
 471w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013836; x=1797618636;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Zxgld21EEmmpn71kw55EKwPVdqTWt+VJYvsSm5Yeu08=;
 b=jKaYN/ya9WB/+/T58//69sojmseYymfRkN4IGFNDniemhZTjDCip7olIveQYdrRCY4
 Fki0gC05DMZ2/HCQGSOnlLEF9l2yczoX+gvaPQ0i4aJm++cwV8qZwYa7A5ld9WC3Caqn
 ndxVwGGIGJ88LaSW1cvl26RtQf+vs4bysAqx5nEoaKFONH6e7ojiZCGaJjH3jY75a+80
 2PoEOEaxhcuMjpY5XPC//GDP1hdFDw2kmSORkmjwUHbWuC6MCGvtgqMNPnKqmmOEA5fN
 NTlSl9blEXjfRgqV3w2A94z2F6LNyteIIbFQ4PW3WtilJvRLxxv+igAfIgDsQG+jgd1Q
 cKrg==
X-Gm-Message-State: AB4q+uEVlJ3diFxpe698BmRgfNJCl67ytuEGrtkuKWeiK9MoFMTxPyKr
 Oog+SkI4eat6A+TWF/iiwaHNxInPpq+QvNpyiGp4xOCi4EIZhXuLLI+ISqxHrZn4XqFK2xuu4FD
 iYwGB6hA=
X-Gm-Gg: AZFdTZevYFtFhf0dSyck27Wqj4ppC+F+c9ah3cUyew6dE/cXEEdQkJti1lgWS3sh6P7
 9YYT025uMTBzrwrnG8wJDYdyrA6ryEeD8KsxD+2vxfAmNB6tMmUTLVsMy86fuO+ptFTak+JNPxA
 +yHD/6naW4xV/5anT1KmnZ1rfJAWLVxhkPaloJDPRYcHS9gsz00vYOBeSjYNdpBge+1E6/j9WaU
 ACnvLkN9M4iTZWh0yLe+MOTlgTJ99KZxs4wz3rCqf01XuIEnYPUMCv+ytsuH8VH6EUvWHE2PhSW
 AqmOghX4nbhKcgAAHWtRi6zKxaHn3PT7R/l7MeTbkp3gfMjm6d3wv10w+OoVRN69REDgDmnfyHg
 fBMH+c3eD5KIOhRY00rh/gttXGq1wDV0NAJA+8g0+hK5GY01fED5lG5OiNk9I1+qLoCZjtoEDqn
 7AMX5PNenv8EFBhm5DeYWad24OVe9dlUMamBWQVbi+TX7UHuJxZNmS5B7eQyL4+t4/uO3/UH13q
 21axwQDAxvXO+78jVcP98ZbyPMku9sEotItNPS10lGINsI38/+Ef/DsQwjL0Q+RZ8DxBlpZBlui
 SjLFC5dDhLma0cS7yVtp1PCv4r45stRl0QuX8in8G37HjAGYUV5D0A6P8UuXRB45wTXS
X-Received: by 2002:a17:90b:3f08:b0:3b0:c11a:9026 with SMTP id
 98e67ed59e1d1-3b8ba85dbe4mr3190316a91.55.1797013835623; 
 Fri, 11 Dec 2026 10:30:35 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:35 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Rosen Xu <rosen.xu@altera.com>
Subject: [PATCH 17/19] net/ipn3ke: remove redundant flow argument checks
Date: Fri, 11 Dec 2026 10:28:45 -0800
Message-ID: <20261211183019.955767-18-stephen@networkplumber.org>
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
 drivers/net/intel/ipn3ke/ipn3ke_flow.c | 27 --------------------------
 1 file changed, 27 deletions(-)

diff --git a/drivers/net/intel/ipn3ke/ipn3ke_flow.c b/drivers/net/intel/ipn3ke/ipn3ke_flow.c
index 941d2921fb..5247528a4c 100644
--- a/drivers/net/intel/ipn3ke/ipn3ke_flow.c
+++ b/drivers/net/intel/ipn3ke/ipn3ke_flow.c
@@ -669,15 +669,6 @@ static int
 ipn3ke_flow_convert_attributes(const struct rte_flow_attr *attr,
 				struct rte_flow_error *error)
 {
-	if (!attr) {
-		rte_flow_error_set(error,
-				EINVAL,
-				RTE_FLOW_ERROR_TYPE_ATTR,
-				NULL,
-				"NULL attribute.");
-		return -rte_errno;
-	}
-
 	if (attr->group) {
 		rte_flow_error_set(error,
 				ENOTSUP,
@@ -723,15 +714,6 @@ ipn3ke_flow_convert_actions(const struct rte_flow_action actions[],
 {
 	const struct rte_flow_action_mark *mark = NULL;
 
-	if (!actions) {
-		rte_flow_error_set(error,
-				EINVAL,
-				RTE_FLOW_ERROR_TYPE_ACTION_NUM,
-				NULL,
-				"NULL action.");
-		return -rte_errno;
-	}
-
 	for (; actions->type != RTE_FLOW_ACTION_TYPE_END; ++actions) {
 		switch (actions->type) {
 		case RTE_FLOW_ACTION_TYPE_VOID:
@@ -836,15 +818,6 @@ ipn3ke_flow_convert_items(const struct rte_flow_item items[],
 	pattern_filter_t filter = NULL;
 	uint32_t idx;
 
-	if (!items) {
-		rte_flow_error_set(error,
-				EINVAL,
-				RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				NULL,
-				"NULL pattern.");
-		return -rte_errno;
-	}
-
 	filter = ipn3ke_find_filter_func(items, &idx);
 
 	if (!filter) {
-- 
2.53.0

