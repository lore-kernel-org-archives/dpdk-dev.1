Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D220606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cr8NcWk5
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 18B9B42E60;
	Fri, 11 Dec 2026 19:30:43 +0100 (CET)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 0C7C942DF1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:38 +0100 (CET)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b501791bb5so518778a91.1
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013836;
 x=1797618636; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j5h9QsTM/qVBi25gb/yo5HC6ZUQBgjHLTD2KEg1Pkug=;
 b=cr8NcWk5v5LYOmurAugH2Gq8xD73fQysRaVDYiHXFhTZhO/SijeKXldoLWDJfmfyBA
 poSIInyKWRRkMqeuFLdGSiaETotzuiJv89WaRgH3eEZX3HAY9OljlZPmg98Csak9CeOn
 V/Y7GTp/7x9lQPYmroD3mxm5jNemQSXFqrF3IPn7GuBc2PSmUvaHxrPcOqyE05pKIXxp
 2BovlFstJm/XRAF/7Yq9aRWT6lI/iakd3zikZa7nnLrg79KxRoPNKVdKgh4IdnLJDgxM
 3RVUgZFZ3ZaSyOcaTOmqyf5AL46AmdWJ+jTlxRt5mWS3XKnatgGwpKglEM0/mqtrcYyf
 jF1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013836; x=1797618636;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j5h9QsTM/qVBi25gb/yo5HC6ZUQBgjHLTD2KEg1Pkug=;
 b=ZwlPanD2QVWn5m4BWXBnUVYEseWy4Xvdgxr+oOLh/z3dNFHF/2A2ZUQBSIvBi8MzAq
 RPwHGEXNzZGVwY2YwOSzF51vZh3H9HbpogmUmGB0DR7ivPr26pfzlTZYMHvs7a/QflCG
 QkmIIvsvYS6EJjcHZv97gTuwRnz3dAq+U9iLdPh7b0k3ojuZle9InyyVwSPU3ivST3J9
 zntxuM3uUl2S2VMlxk/DlKRZl4Lvt4Fb0JxWqCMHmWatI3QHvG6Qd8zn5V8k/IipPC94
 ZOA5QpoDTYdG53JEwVXc46z2z6n1G1Yojkg0UHWzwO95Ln2k/3jNd6sR/5fRxU2igW8G
 vAqw==
X-Gm-Message-State: AB4q+uGwoEUev34C0pt4kI0y3EmtQNvAi1BNF+GoCGxLl5aa2fdab2eF
 ahtDHYubfiqoY0FDa/lFh1NPFV9wv1bIqRkVI/6WOdAUOHjHvYblrRUGpLyRJiJDJMOBTAZEKin
 p9tjC+RQ=
X-Gm-Gg: AZFdTZeiiCuM3A6i1FOWgE77t79SoDFG9TM5fEhXAyAoDaTBp4g47/g9pYyK1TFsI0l
 CC51wLidbNjA2qqDPgnU+m+8Ztiaj2iW3lb2HZ6hI8DmdfUg7stLex5YwXQ6Ss7wFCyYP4svPz2
 B8KXXUQtHLma2iR0Tx1E8bmK63ShbypO0ffQQCW0OUQ9FmZbi1sxqgcMzbEtV+yuNqVGM1FzQ6L
 qCH2NNkHh65TtOJm5zRm+2OH+WR6g+/GesWJoVkq0JSVbUR7vgxnycQqfLqxfV9hoRd6zej1uTM
 WDmaCZ2MicJDHS9qA8UyYS4VhvgEhYLZcIy87RJLi60BxvoM6ezcPEWHS74yhB/nH/JKqsItO+D
 h6wM7qg0JLVI0ffcQPrVUzwAUnK5nhZ/UqtpKMo6E/welD6XubAvhPuLTebQ7sUamOUdC+Aq3df
 pfzhenyUj4/P0DmR1SWjh6Lg4dkSf74nuC8e4aFvAFomompDao8lcRigptTHo3S5gYpcrHm51Qq
 rcD9XCmhc8tJF128BnRTUP0fr6bPyN/+Iet8qLeY8eVoU9OrGBPqyOQtZqWvxGErTOfG1TWQZUs
 esQZ5OfYfENR5nGbqOyVveI6y4nsfuRkplgxyWgPhq+5sOwQNAiXo2al5TisG/DGVjEv
X-Received: by 2002:a17:90b:2e42:b0:3ac:ea3b:f28b with SMTP id
 98e67ed59e1d1-3b8ba8041b2mr2535955a91.24.1797013836423; 
 Fri, 11 Dec 2026 10:30:36 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:36 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH 18/19] net/iavf: remove redundant flow argument check
Date: Fri, 11 Dec 2026 10:28:46 -0800
Message-ID: <20261211183019.955767-19-stephen@networkplumber.org>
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
 drivers/net/intel/iavf/iavf_generic_flow.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/net/intel/iavf/iavf_generic_flow.c b/drivers/net/intel/iavf/iavf_generic_flow.c
index 9608ec59b1..ec62a1e70b 100644
--- a/drivers/net/intel/iavf/iavf_generic_flow.c
+++ b/drivers/net/intel/iavf/iavf_generic_flow.c
@@ -2178,12 +2178,6 @@ iavf_flow_process_filter(struct rte_eth_dev *dev,
 		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
 	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				   NULL, "NULL pattern.");
-		return -rte_errno;
-	}
-
 	*engine = iavf_parse_engine(ad, flow, &vf->rss_parser_list,
 				    attr, pattern, actions, error);
 	if (*engine)
-- 
2.53.0

