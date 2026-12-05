Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AA9606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 20:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nz4J2qJl
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EE29740E50;
	Sat,  5 Dec 2026 21:52:35 +0100 (CET)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by mails.dpdk.org (Postfix) with ESMTPS id 455BE40E3F
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:52:34 +0100 (CET)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b439e37813so1423249a91.3
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796503953;
 x=1797108753; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yg9PxI3oEujyLib2wzNYyo5PEnri3YUjoD+n3W3eHnw=;
 b=nz4J2qJlNyvTccBSvThS0/lEMi/9RqoTyoSW6r4UmM4cDUzpTkMhIficoomB/LH/Xt
 uUpOuayLeopYR7gixcFUlg9jaHT79Zxpqewy5VU2wclRieo5QN2YEyqW8JV80De37z1G
 VcyEQLOWcILSUuqWRwVsPUH9yr0MqyQ6G0jn70VkSCCx5UcuOqbyz5phBGUt3VXwBVkO
 d0AdImP3tTWgUmLMLqsJi0OFdt0XCGDrE7CAkjG1KmCS9UdwKWBFEyLmgejvJkW9y+C7
 cC3/0s6N3MyMfKKS+MZn/l/kgMSWdfEilz8kCpBBaYYBuQaDWRQH5FOkGmF9NDQFaKQm
 4hSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796503953; x=1797108753;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yg9PxI3oEujyLib2wzNYyo5PEnri3YUjoD+n3W3eHnw=;
 b=w2035A2k+aQMXE26L9ZN3SkfKooYOyTGFg6FRu0ZSTq0UUt7oyLh6ph4dVyim0h6X+
 38aWVr+x4gSzEA2fws3FOaB4XapUWSInDfH3fLtqH9pTcAcz8oFsRihBHIYJmn8JCWd5
 UaPi1cx50i5sYBQMntV0JBb+9Fruk9CzoC374bmaGVRDQPDE1nNHLkmytYxO9XPCctcy
 PXsPRLOoeXRx3psjCGOoH0k0B3MrRr4ZkWV6Up5nicuBqzlmBvRBvvQp+wh7KxJU5asg
 X1yjSCy5gyQLgMQ/5MlSWUw1BM7zZds4F5FrTuRoNe4/RIso3tEC2uDWYlHo6SsY1QLk
 Fi7A==
X-Gm-Message-State: AB4q+uEpjETQF16roGqBZ4ZBBriUnxnih0zRWdPFcMRUQ4+MviYj6uBN
 78br1aJc2SohE90RUgozRevYqZUonzMGZMaGsgkre90r7KnrovvwFQtaLnGSKPajN8YoryIthJ0
 Ul8CRzCg=
X-Gm-Gg: AZFdTZf0L5w6nhsMjzx0UkRePb2H6ozGAHczrZmax8e7gbhY1Cn9Ii1ipkcI83ZqDKr
 mp3LeRuc7I7GWg3uC1xFbrXx7xXC3FthV0TrTcqQTFolFhnlbVf4M2rixuGLBs64BR1i5ZkGwGo
 JqjCmIxHngKlnOZJeuYcptSZVYpcVfIiaCZQcoIZyyHW2dG83VCuyB5GfS4zf1bYhCPUIC5BfCk
 2GhQhQJ+oBLU/MXwjvhlFnQ1Q0RqezLf8V2Umg9sD+VWrQBTwbuU409wgyGRzEC8VJCvxrOS/YN
 BPgGUiolKfmUhQJWQoUQqrFmzJUbXzY6PaMnG5jNF4bTu/rOb8wq1S0kP7QSUeu7QQ1efaIKN3Z
 JWruIvYModDwIED2TPxEWLGCdb0aFz7mBnAuXHGS06dMcdcIYDYb4Bt1CKvqSrCwRjj68qNerWp
 AslOL7Nyf1UBNX5Pf3WWA+SPNFVzBCpfXPxFPLU7WhxYN5BIQb2M9PF9LlNw+XfpUaZfy9RVTUJ
 8cw7ZT8ZvIFgKloKTap1Z82zPIcCj8YiBTjj1HdgRfvKvoGP/RWlKTliV+axEV5iGl3Mhcf/N7I
 0IJjtgZtO37N4bpaH1XrCmFsUKWdLUEO+ZHhZUIBpp9u7bcNGglOq3dnpqdLV5t3mFQU
X-Received: by 2002:a17:90b:390e:b0:3ac:4e18:238c with SMTP id
 98e67ed59e1d1-3b5e064d6a5mr5255259a91.49.1796503952837; 
 Sat, 05 Dec 2026 12:52:32 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.52.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:52:32 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Srikanth Yalavarthi <syalavarthi@marvell.com>
Subject: [PATCH v5 06/68] ml/cnxk: fix max queue pairs parsing into wrong width
Date: Sat,  5 Dec 2026 12:49:37 -0800
Message-ID: <20261205205221.1131118-7-stephen@networkplumber.org>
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

parse_uint_arg() stores through a uint32_t pointer, but its only caller
passes &mvtvm_mldev->max_nb_qpairs, which is a uint16_t followed by
cache_model_data in the same structure. Parsing that argument writes
past the field.

Store a uint16_t and reject a value which does not fit one.

Fixes: 48c6081ab4b3 ("ml/cnxk: enable creation of MVTVM virtual device")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/ml/cnxk/mvtvm_ml_dev.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ml/cnxk/mvtvm_ml_dev.c b/drivers/ml/cnxk/mvtvm_ml_dev.c
index 74959a12fc..52394e0999 100644
--- a/drivers/ml/cnxk/mvtvm_ml_dev.c
+++ b/drivers/ml/cnxk/mvtvm_ml_dev.c
@@ -42,10 +42,10 @@ parse_uint_arg(const char *key __rte_unused, const char *value, void *extra_args
 	errno = 0;
 
 	i = strtol(value, &end, 10);
-	if (*end != 0 || errno != 0 || i < 0)
+	if (*end != 0 || errno != 0 || i < 0 || i > UINT16_MAX)
 		return -EINVAL;
 
-	*((uint32_t *)extra_args) = i;
+	*((uint16_t *)extra_args) = i;
 
 	return 0;
 }
-- 
2.53.0

