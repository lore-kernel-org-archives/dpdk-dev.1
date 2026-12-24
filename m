Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B8FA606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 15:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAcQw0SD
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4832A4007C;
	Thu, 24 Dec 2026 16:53:58 +0100 (CET)
Received: from mail-pj1-x1030.google.com (mail-pj1-x1030.google.com
 [IPv6:2607:f8b0:4864:20::1030])
 by mails.dpdk.org (Postfix) with ESMTPS id 7B5224007A
 for <dev@dpdk.org>; Thu, 24 Dec 2026 16:53:56 +0100 (CET)
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b567ae3d54so1441140a91.0
 for <dev@dpdk.org>; Thu, 24 Dec 2026 07:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798127635; x=1798732435; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oS5ixbhPSKiqsAqlX7sHrgD8Fy4+Zf9lvTo3bvFWpgc=;
 b=BAcQw0SDFzM369tP0Om+K8XZRUnQMwIOhgzkF4MrlRFDvCZJROCW7rO5t3G1tz2Kjx
 Jf5kTc35VCWVoTV1zyzfXJ9Z+QfWaCzeDW0Mm2H5LSbTZeqLcbl9ZUJedN6pLGcsC0Di
 feF6WWo8gpBbpK5oF+/rl4WSi29cd3H7KBf9yfrJ9sD3gxoXjNULfIo/4aK0phS5cRxd
 Un9xCqGLZ7jcaad2bdyk4JjsAHyqb7xljJ8OhkwUtPgVgobyE8vZsaEsfY3cNKyIl2EE
 5Uj5fwBNCGVr4AvtmlZh/UM7/nlUiG4hzgRdMGjBqJ5kMiDOlZ48Xpe8NIV2zHV0kXnJ
 qWoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798127635; x=1798732435;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oS5ixbhPSKiqsAqlX7sHrgD8Fy4+Zf9lvTo3bvFWpgc=;
 b=S07WqBnDtPOgX8UphfMKcwVVoe2kyTu8X1oqv47St5B40i2+1IZTOUjubXVvG+B0TY
 o9lhC3v1l3D3KuNBUPxxDBKUHR+gxr4EyYYqd/TKEKaElhPCWZRso9mpjx0j5NjbJIR1
 IytOgNmT7A8EJ+hv6liU1HiADC884sEo7CAYS72ESw8JjR2xJAlDUApv9HOwziv2B9zB
 DvMo4ZxnqtEOxZdVH5witCsrqyLmRlbrTS3GJtC1sV/KVUFdFmmg0mLe6dLQP8bU0ALt
 dXHFpVk/krdqSndm9gj6CoWLX5kQaACPgTLEoN41peV0qQSXotI6a7ttiiOHTzdjYr1O
 zDMA==
X-Gm-Message-State: AB4q+uFwylgIjha2r/QIug8vxNwWB90sKuMM+2AXBnn/JgQnvDlzRemm
 VCzRdPIniSbmOheh1wOrZTLUASLpCbkaMwGOjbbb4l6INLulBlKUhtJc
X-Gm-Gg: AZFdTZfIxdTOgr8tT0iY3qm8ziTlnZkqisMzweoeWNHAPHKbIhZL5fSWQbfiPMLbH7t
 ZbU9m+QvYfJPCe8nZCXTjD2Rag9AItCB6Eq11cDWjzy4N9snW7Ka0pY7fAEISHmrawH50cJ9w+5
 rnTEko9ly/CTJroXrZjn+5ifw14Uw+ZffLZ0g09IrHQIcTwegzICuIvdp4NyNBoVmMywFw5zYyJ
 1yJDVFnOd35w75KwwfSB64SZv0N0SB8DAIcj/gGUJYtRIk7Cc12MvcjFQyckxygCgs1GH5lbg8Z
 zun/6URD5la5gT4d2MdYMhjLkIqHMGSVF+3yFlG9WoH5f6Vj4i2CE9g+W1zngXyMiN33WcAZHiw
 J3AT6f/sb3RCS+n7fM5c5pqQzjHiGaaBrBzSJq+UiIhIJKyS03+fucnUa6+RjfmgHOoK/fmB38L
 yunLvfViIe7w5dfQx2v7leShOG2kKpV+hA3hhe5vJnTQz6362+ihZmO4GmIt7aUJxkhzDAIKjMl
 CKYYZw29jMhQV9vnCsj5UmPvkYgScpyei/HiPH14DxVBH6ew0Mvi0EjW+t9k8hn+PSrNisIbe2z
 KIszlCEtSs6EEJmsD5BlIb9aV2NAvTmeKs1zLouCxJ5L913V0pqzbwDXiHE=
X-Received: by 2002:a17:90a:ec8f:b0:3b9:b6cc:7f88 with SMTP id
 98e67ed59e1d1-3bbbb6b7824mr7835843a91.53.1798127634544; 
 Thu, 24 Dec 2026 07:53:54 -0800 (PST)
Received: from Dell3240 (mail.forbuysw.info. [66.175.223.235])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b0932a87sm28441895a91.16.2026.12.24.07.53.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 07:53:54 -0800 (PST)
From: Zhang Tengfei <zhtfdev@gmail.com>
To: Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang <zaiyuwang@trustnetic.com>
Cc: dev@dpdk.org, stephen@networkplumber.org,
 Zhang Tengfei <zhtfdev@gmail.com>, stable@dpdk.org
Subject: [PATCH v2] net/txgbe: keep FDIR software filter on delete failure
Date: Thu, 24 Dec 2026 23:53:40 +0800
Message-ID: <20261224155340.19870-1-zhtfdev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223165430.53335-1-zhtfdev@gmail.com>
References: <20261223165430.53335-1-zhtfdev@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When deleting an FDIR rule, the driver removed the software filter
before erasing the hardware entry. If the hardware command timed out,
the software record was already gone, so the rule could not be retried
and restore no longer tracked it.

Look up the software filter first, erase the hardware entry, and only
then remove the software filter.

Fixes: 08d61139be0a ("net/txgbe: support flow director filter add and delete")
Cc: stable@dpdk.org
Signed-off-by: Zhang Tengfei <zhtfdev@gmail.com>
---
 drivers/net/txgbe/txgbe_fdir.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

v2:
- Drop the L2 tunnel patch. Clearing that hardware entry currently
  does not fail, so the change had no functional effect.

diff --git a/drivers/net/txgbe/txgbe_fdir.c b/drivers/net/txgbe/txgbe_fdir.c
index 8e397c995c..a5bd5d07db 100644
--- a/drivers/net/txgbe/txgbe_fdir.c
+++ b/drivers/net/txgbe/txgbe_fdir.c
@@ -867,19 +867,28 @@ txgbe_fdir_filter_program(struct rte_eth_dev *dev,
 	}
 
 	if (del) {
+		node = txgbe_fdir_filter_lookup(info, &rule->input);
+		if (node == NULL) {
+			PMD_DRV_LOG(ERR, "No such fdir filter to delete!");
+			return -ENOENT;
+		}
+
+		err = fdir_erase_filter_raptor(hw, fdirhash);
+		if (err < 0) {
+			PMD_DRV_LOG(ERR, "Fail to delete FDIR filter!");
+			return err;
+		}
+
 		err = txgbe_remove_fdir_filter(info, &rule->input);
 		if (err < 0) {
 			PMD_DRV_LOG(ERR,
-				"No such fdir filter to delete %d!", err);
+				"Fail to remove fdir filter from hash table %d!",
+				err);
 			return err;
 		}
 
-		err = fdir_erase_filter_raptor(hw, fdirhash);
-		if (err < 0)
-			PMD_DRV_LOG(ERR, "Fail to delete FDIR filter!");
-		else
-			PMD_DRV_LOG(DEBUG, "Success to delete FDIR filter!");
-		return err;
+		PMD_DRV_LOG(DEBUG, "Success to delete FDIR filter!");
+		return 0;
 	}
 
 	/* add or update an fdir filter*/
-- 
2.53.0

