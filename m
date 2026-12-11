Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFEC606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Gn7dvtYK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CDD8F43278;
	Fri, 11 Dec 2026 19:49:39 +0100 (CET)
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com
 [209.85.210.182])
 by mails.dpdk.org (Postfix) with ESMTPS id F326042FCD
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:49:27 +0100 (CET)
Received: by mail-pf1-f182.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so710350b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014966;
 x=1797619766; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fhqaWUIKA3AhEhSPUsrfyQ6IWVJ1+HADuCUlzMs9MsI=;
 b=Gn7dvtYK3BwIsYm6Kth1CjcmC5ll147S2AJtNN4YxFryyEFkh+AMYhqo1ZfxUU0oEP
 ok29Xxukx5CZhE7asEbhj5z8iamyOo4UJpJzTpju/bN1EbYF5RfnLiWTFFsvpZMmCAVK
 zziQZr9tmmu9r6f5ce1vq0T2OvF4mJ++jrryGz+1zY+En7zFwJTPDjjLJ0FnTHn7TM0J
 4dYflheuOo1snsU2mrPsTLnroQleut529/WXGLIyAIpKBbpItsdv8zk+1NWWMyEU/744
 POatGsz4nGcV6ZeYbf8zK2wDwl3ObgUWUdxUIcR8x8ac4pzcDUbrEYs5rhbYS6+SoXpg
 /jww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014966; x=1797619766;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fhqaWUIKA3AhEhSPUsrfyQ6IWVJ1+HADuCUlzMs9MsI=;
 b=vCx8r+zrHbgk4R4hXrKEkqi9bAS8I0XgsCsX2IE3IK6jhvcmirXN7BvbVU5PNG5mXo
 Jpkq6KPQjZdPr+bRL42RQuJQ+cKjwsdfUxL7UjPHzlXHzt1BlEZZEKNfyl4bjSgGSkZb
 UIBo/XWszdymrIdMquxWn+hoQ8OjD7r8YIQgNr9TKv3fO8KFzvMqlG3wCOV4a3NIRPyT
 DNijn3XGtzNWR+/Tc6Hy22JeFxLjF0oU57Sjj+uHvCcI7V51Y/TMeUtN3/vDjjl5jQZq
 doSVVUEprYwGT2nL8fMPq1se+o6gPiPQYpwa5NfN46V3cGu8H1r5WJiXb+xY5wDOwo38
 NASA==
X-Gm-Message-State: AB4q+uHSbIadvpAARq28+CYhPb3bAwIZVMgr1VCb5aTfmSOGVGHv/fG6
 afsZILTz+z1Oh2QZS5zRkkYgjlXNd/iJiJtEa1MYzesM2BouKyVVjl8za7IY9BlRf4XA9hvKyyw
 uFBC4G2w=
X-Gm-Gg: AZFdTZeqkn69OFdgOhIV0Y1YInUmW2jqTXm7lNujB6ZUNl4sBr8TMPO9MYQtanAPIHV
 QuRTaRdFcyR0ZcdRskdl9SZnnfa5/eJEMxC14me2gILwlAmiVIT75BAinl6RUiAxFvIss48sJuF
 Mdv751u3WiTY4fI3eYNy8N5tQ7ZbLv2ZJbQIf1cC6upu7M3wM1J1opi88geznYRU79+cqiBBkTo
 C91bh+d6CAY2rpDDHMFO8pfTZVa6LZX6r0u6sM6SacIGFxkeOI5jZFX9omt9wcVBaFhZHOvH7lg
 Q2oum+Oy4mmM4gMNmelrDUlKXIUkFHQMs+79+4E+G7a0/rVW8V+47T/ZjZRvOngsV1AjYxO9kGN
 2itpqy0sVPNb+JhkfbDpM6Hsz32hefp4SrNpKZmFLQgkPtFQnveJLPmr9pZCmuH56uJsXDG3K/O
 QsfmGOWOieH+yXa9o2jfDLeerQDGGUpnxde6tS35mdH/eY/5UGUpAMfTi71/Vn9WW1C2mcr25U6
 YEytewY2ZM95BDcn/x9YQaoLhpKFfHFlpX2vdqzLkL9r58XWMujh0CeECt/JATTJkJHD/lzqFXK
 44gHDa6quOre+SihNOgHazLt1PVH9vkZheaFsl332jJgAACYuVRAaEJaRSUdCAKmPwEb
X-Received: by 2002:a05:6a00:3392:b0:8e1:e102:56d2 with SMTP id
 d2e1a72fcca58-8e7c8383dbcmr3681348b3a.39.1797014966492; 
 Fri, 11 Dec 2026 10:49:26 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.49.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:49:26 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Potnuri Bharat Teja <bharat@chelsio.com>
Subject: [PATCH v7 66/69] net/cxgbe: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:46:21 -0800
Message-ID: <20261211184829.1063545-67-stephen@networkplumber.org>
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

check_devargs_handler() is a single handler shared by all five device
arguments, which dispatches on the key to decide how to parse the value.

The dispatch is done with strncmp(key, NAME, strlen(key)), which compares
only as many bytes as the key given by the user is long, so a short key
matches a longer name by prefix. That is harmless today because
rte_kvargs_process() has already selected the pairs by exact key, but it
means the handler cannot tell which argument it was called for except by
accident.

The filtermode and filtermask branch checks errno without clearing it
first, so a stale ERANGE from unrelated earlier code rejects a valid
mask. The boolean branch tests only for "1" and silently ignores
anything else, so "keep_ovlan=yes" leaves the default in place without
complaint.

Pass the handler to cxgbe_get_devargs() instead of having one handler
work out what it was called for: rte_kvargs_handle_hex32() for the two
masks, which are documented as hexadecimal, and rte_kvargs_handle_bool()
for the three flags.

The masks are still read as hexadecimal with or without a 0x prefix, so
"filtermode=44" is unchanged. The flags now also accept "y", "yes",
"on" and "true" as well as "1", and a value which is not a boolean at
all is rejected rather than ignored. A bare "keep_ovlan" with no
value now enables the flag, as elsewhere in the series, so the
boolean keys go through rte_kvargs_process_opt().

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/cxgbe/cxgbe_main.c | 44 ++++++++++------------------------
 1 file changed, 12 insertions(+), 32 deletions(-)

diff --git a/drivers/net/cxgbe/cxgbe_main.c b/drivers/net/cxgbe/cxgbe_main.c
index 2ed21f2d66..b99704ef5e 100644
--- a/drivers/net/cxgbe/cxgbe_main.c
+++ b/drivers/net/cxgbe/cxgbe_main.c
@@ -744,36 +744,11 @@ void cxgbe_print_port_info(struct adapter *adap)
 	}
 }
 
-static int check_devargs_handler(const char *key, const char *value, void *p)
-{
-	if (!strncmp(key, CXGBE_DEVARG_CMN_KEEP_OVLAN, strlen(key)) ||
-	    !strncmp(key, CXGBE_DEVARG_CMN_TX_MODE_LATENCY, strlen(key)) ||
-	    !strncmp(key, CXGBE_DEVARG_VF_FORCE_LINK_UP, strlen(key))) {
-		if (!strncmp(value, "1", 1)) {
-			bool *dst_val = (bool *)p;
-
-			*dst_val = true;
-		}
-	}
-
-	if (!strncmp(key, CXGBE_DEVARG_PF_FILTER_MODE, strlen(key)) ||
-	    !strncmp(key, CXGBE_DEVARG_PF_FILTER_MASK, strlen(key))) {
-		u32 *dst_val = (u32 *)p;
-		char *endptr = NULL;
-		u32 arg_val;
-
-		arg_val = strtoul(value, &endptr, 16);
-		if (errno || endptr == value)
-			return -EINVAL;
-
-		*dst_val = arg_val;
-	}
-
-	return 0;
-}
-
+/* A boolean key may be given with no value, which rte_kvargs_process()
+ * rejects before the handler sees it, so those use the _opt variant.
+ */
 static int cxgbe_get_devargs(struct rte_devargs *devargs, const char *key,
-			     void *p)
+			     arg_handler_t handler, void *p, bool optional)
 {
 	struct rte_kvargs *kvlist;
 	int ret = 0;
@@ -788,7 +763,10 @@ static int cxgbe_get_devargs(struct rte_devargs *devargs, const char *key,
 	if (!rte_kvargs_count(kvlist, key))
 		goto out;
 
-	ret = rte_kvargs_process(kvlist, key, check_devargs_handler, p);
+	if (optional)
+		ret = rte_kvargs_process_opt(kvlist, key, handler, p);
+	else
+		ret = rte_kvargs_process(kvlist, key, handler, p);
 
 out:
 	rte_kvargs_free(kvlist);
@@ -807,7 +785,8 @@ static void cxgbe_get_devargs_int(struct adapter *adap, bool *dst,
 	if (!pdev)
 		return;
 
-	ret = cxgbe_get_devargs(pdev->device.devargs, key, &devarg_value);
+	ret = cxgbe_get_devargs(pdev->device.devargs, key,
+				rte_kvargs_handle_bool, &devarg_value, true);
 	if (ret)
 		return;
 
@@ -825,7 +804,8 @@ static void cxgbe_get_devargs_u32(struct adapter *adap, u32 *dst,
 	if (!pdev)
 		return;
 
-	ret = cxgbe_get_devargs(pdev->device.devargs, key, &devarg_value);
+	ret = cxgbe_get_devargs(pdev->device.devargs, key,
+				rte_kvargs_handle_hex32, &devarg_value, false);
 	if (ret)
 		return;
 
-- 
2.53.0

