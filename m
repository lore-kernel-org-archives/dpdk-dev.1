Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EA6606A31C
	for <dpdk-dev@archiver.kernel.org>; Sun, 29 Nov 2026 20:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=S89IeZrL
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A852E40E0A;
	Sun, 29 Nov 2026 21:50:44 +0100 (CET)
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com
 [209.85.216.52])
 by mails.dpdk.org (Postfix) with ESMTPS id 8715340DDB
 for <dev@dpdk.org>; Sun, 29 Nov 2026 21:50:41 +0100 (CET)
Received: by mail-pj1-f52.google.com with SMTP id
 98e67ed59e1d1-3b4a93d0814so3571501a91.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 12:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795985440;
 x=1796590240; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1f36hfNyzna1pt/rw94qIyaKd+e4LOh/Q0fTaLZnYGA=;
 b=S89IeZrLhRgd1X/L7c+kOgyCVC3R6AMRyU2qRvqYuiFYriHGWACWhQt+VzVa5blNt3
 y0B7W2BJpEcfC2JCf2k9cjvNpzhWe5opWt5lzsKtT6DPjrAq9NGiqYymowUe7ie/t4eH
 7EPSvzeF/KefHAdkkTxHiEhz5649nIKgfuRLtcrGF6AhnRhQezycbzY/Qogk2UMZEuCo
 aZwmK8q+mxy2B7FjwUWchIh8XDCn2dsAsHstsibJhuht8CWx4wfDp8+k7PPzEh9kGVnV
 wS/8loq4Wu0ilBbqd+uOUdRmSdjMEDGGUUU5ZZaJ5oC1D2CDG433oDJUQlZRo/aC40Fd
 MEHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795985440; x=1796590240;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1f36hfNyzna1pt/rw94qIyaKd+e4LOh/Q0fTaLZnYGA=;
 b=aq8eyMclKsiftrivn8Rzz2N8KPhVJAmrox1lNZ/O7otsnKBDE+n7SmV4xjBRbyyLf+
 p2fZ9hYl0w8Wvr1/mhxE9OXguN3HMMscnSALY175HGf09uNzil3RG90u72fQwK40EArt
 ZTcKHWBiDyre+NFNIfUHIU9/sIX108TY2F0OQdMND0gK9vasgy0TT1LO6amowSnWUlII
 MPLChx/IdKwZNYIMD7WSanCLTXVhrZxGp5sHcU3JmmXDEUwsFxUZPP15w4t8UBe5Lbwh
 alG3F/WjZz8vTuqFfpDY9JFnNk+6pKlFgfpmNHLtAN6gx3mVxck870VhFOxENYnNenCp
 AJHQ==
X-Gm-Message-State: APuU4Z9Yo8AHb7JErc7Rdh7q69ou52FfGypxJMBwn6u4KVkIjz+qS3xf
 p5K40HkHmWzPNzqiROkQLbN0o0fh/PxKJIn2oditWNtQhKAx9wnby/4QWYEflEJ1PmtkB/G6s3d
 85r22
X-Gm-Gg: AZFdTZfsPYLGrkLRrnd7H0fjYq9HShV5m4w9ZsmAUMdN5QgiX+5Wkm/S0Rm5iAg3ItQ
 4QxIGyYEJTUzbQ5p8RVbZrSwj9Fq8NGAzBDzIvhspNiTUZuzucj3p4bx2w5Npvw91oPPQXfwpwt
 TuvgAWv3Av7pEngpxKeItFb2N12LB+QCnRWjtRH0ULxvH8QXbG6PnLpFl2L2lu/QY9jzmPU3BFB
 +xKkDrw3ZKQK7Tk3Q/92XrLVzBSxnXMnZZWPJZ9LBKO3bTgBKAlq3nlq+Nvr0sTN7cjQ3FPLzZ1
 d5DxNq57ONEnBL+Apq1vlvMyrcyOhMoFFHCr4zMYmDmRRTEGU8pVzJaSg5bTD9pACe2rKtgxtyG
 We0eg2V+NQHvkaYhAaVVr4x2fyXXimVDeC7hZFkrFzEx4OM45GzIXoxH3J5G7CgvcqqN1Yhm+8M
 RfyZjjOyeUgBuuJRDszhRCJdBlPAviFfR21Zlh4DTNlBcrXx9WZ3CB6/JiVUL6PVN935nwLUj9x
 nbjH/RoyYZ7TMV0bl8BnKdr7xolyq+fVRGgpx+1ha/TXuIGlGzl+ExiFHCYMnffK+RAJr64Hmks
 6SzSF+8k4moAI1J3uE7hJQEkyiFj1BputoeEjSYIG4XCp/IDCBWPzQqe3HahouJVNL4k
X-Received: by 2002:a17:90b:2ecb:b0:3b0:accf:5c66 with SMTP id
 98e67ed59e1d1-3b41c989fecmr28180603a91.49.1795985439969; 
 Sun, 29 Nov 2026 12:50:39 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm10383968a91.2.2026.11.29.12.50.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 12:50:39 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Harman Kalra <hkalra@marvell.com>
Subject: [PATCH 20/45] eal: do not export unused Windows interrupt handle
 accessors
Date: Sun, 29 Nov 2026 12:49:05 -0800
Message-ID: <20261129205006.1440292-21-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129205006.1440292-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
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

rte_intr_instance_windows_handle_get() and the matching set function
have no caller. Windows drivers use the interrupt instance accessors
for the file descriptor fields instead.

Drop the internal exports. Only the Linux build is compile tested
here, but these functions are built from common code.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/eal/common/eal_common_interrupts.c | 2 --
 lib/eal/include/rte_interrupts.h       | 2 --
 2 files changed, 4 deletions(-)

diff --git a/lib/eal/common/eal_common_interrupts.c b/lib/eal/common/eal_common_interrupts.c
index f3eee636df..aa3ff0da50 100644
--- a/lib/eal/common/eal_common_interrupts.c
+++ b/lib/eal/common/eal_common_interrupts.c
@@ -520,7 +520,6 @@ void rte_intr_vec_list_free(struct rte_intr_handle *intr_handle)
 	intr_handle->vec_list_size = 0;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(rte_intr_instance_windows_handle_get)
 void *rte_intr_instance_windows_handle_get(struct rte_intr_handle *intr_handle)
 {
 	CHECK_VALID_INTR_HANDLE(intr_handle);
@@ -530,7 +529,6 @@ void *rte_intr_instance_windows_handle_get(struct rte_intr_handle *intr_handle)
 	return NULL;
 }
 
-RTE_EXPORT_INTERNAL_SYMBOL(rte_intr_instance_windows_handle_set)
 int rte_intr_instance_windows_handle_set(struct rte_intr_handle *intr_handle,
 	void *windows_handle)
 {
diff --git a/lib/eal/include/rte_interrupts.h b/lib/eal/include/rte_interrupts.h
index cfc3562a33..a0b83c99d1 100644
--- a/lib/eal/include/rte_interrupts.h
+++ b/lib/eal/include/rte_interrupts.h
@@ -778,7 +778,6 @@ rte_intr_event_list_update(struct rte_intr_handle *intr_handle, int size);
  *  - On success, Windows handle.
  *  - On failure, NULL.
  */
-__rte_internal
 void *
 rte_intr_instance_windows_handle_get(struct rte_intr_handle *intr_handle);
 
@@ -795,7 +794,6 @@ rte_intr_instance_windows_handle_get(struct rte_intr_handle *intr_handle);
  *  - On success, zero
  *  - On failure, a negative value and rte_errno is set.
  */
-__rte_internal
 int
 rte_intr_instance_windows_handle_set(struct rte_intr_handle *intr_handle,
 				     void *windows_handle);
-- 
2.53.0

