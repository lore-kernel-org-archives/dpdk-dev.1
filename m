Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F5C606A322
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 18:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=P6+bXbuG
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3D4C440696;
	Thu,  3 Dec 2026 19:00:58 +0100 (CET)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com
 [209.85.214.173])
 by mails.dpdk.org (Postfix) with ESMTPS id 3ECD440659
 for <dev@dpdk.org>; Thu,  3 Dec 2026 19:00:56 +0100 (CET)
Received: by mail-pl1-f173.google.com with SMTP id
 d9443c01a7336-2f0458cc9easo1428185ad.3
 for <dev@dpdk.org>; Thu, 03 Dec 2026 10:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796320855;
 x=1796925655; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jTUdKrRMOLrbTTRrlK4AkIVkb/bEclRJgtV+oMN1pBQ=;
 b=P6+bXbuG1DrXnc/tFXluITBnt4+Y21NMdYh3NJPAfSZ5oDm3syZQKF1/GV0Hd4x2UJ
 z7j7NpA0rrty38dcIxf/YDfiENJIH1dD4+S+ZM9mM+cdKZmmu8vFKXm3CyBsgmFQKomO
 9SisPoAJ1h6flPp3nSX3T3xr+5sodXKHklxVUT9Z2RWNw9vhG5f7+L4UmZxixKh6HjZA
 2Pcf3jaJ4goefk4ty0WMgoW+IpVJGfP43E+JK7vBiTd95oz5ldFbL3RCl1qjWhHkr/lL
 F0MmLlSpI5hlGBse2uYnK/0V1MjJ4wUQRLcftsRzQy8poDELsN1DisF0g2NVB9RGbKxm
 ZrWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796320855; x=1796925655;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jTUdKrRMOLrbTTRrlK4AkIVkb/bEclRJgtV+oMN1pBQ=;
 b=KUDTCWi5vABkkXRnoAnEzWPaRQ2AQfilOvGclBfbiDcVGUlRuQ+Khou5JwbbhG0mQc
 cmCshUYy1DxJf2Q5qt75GE6NGvMMfrDNBe7YJef7PTEjkxvAvAEsjekun0jM8ohgKmkh
 mRnQNk7DBilBuKw4xEC5LnRUCF53Q4/ISEbRVsk7wCOV77ucwYLSvTQZhjXMHO8mhBwi
 9jnweO7rZG154Y7GzYK2liomBPVH4s/EAn76UAyuIYdqBODAPW2dwNZ1W3vLZG/ZMLYp
 hXBT0uDzScWq9bzEYwAABpwo6G+QNaep3j/IjtLqnkzTDZPiFML/ESCSIVQQ0Z4jlD00
 BNSQ==
X-Gm-Message-State: APuU4Z+ZaBUubV/Jx7uyen3Sv70wJtLcfl1fnOQMxaGZaMRV+cBhFK+R
 t/OEb/+HQAe7NCV1XTli16sGLHE3ehP969QiEFIPxzpA9XJbJABD5bGGUKSdxIpVfrS+D2XvWDT
 xdzh3Q0A=
X-Gm-Gg: AZFdTZeRkyH1tD5MwlhNBjtITmwCwvbBVEiaS3jotpshq8aZiVl6JNbwlwgS7veTDFg
 1lpFjsvzAa3SVnuBE5keGZHZDA4Q8aIaZ8CV1713Ni88PtrE2k8vtwrBY5DQTa64nHLtA5FausS
 yJH11pLOJSkQYojukasHQZAyyEmPtuymO9tbod9xRl2lUb5cMLPNDGrzXNE9eGXwbeV0XRyoN7e
 RjTdpsHgJpwrh4hUVXUS/MgCuXPpsdvfAieIANf7LBUBBJHdHTwULPFSGkGnrBtossPcteq3a31
 DcAD+9jExXZQHWr9AdpE8+VnduMkE7ORXZdkWj6er7KtU1mKaCbSIWiFtD6eUQdKnwO05cNzsyW
 mcNR/h7FqE0+RajF020sNWT0a4tLZxcY6PE3J1jP6E3pns3XhZFRArsaAkDa/wzVscqpOBgm3+W
 LCg26f7w3DqwWb/+7XGFmLvL4Ei4+bLjp2kKnvboxM5PeL8/J+GIk0q9d3ZxPnIEA+nxt9/pp/S
 zUc1rkjs9vPSLxZV1Lm/+QYo9uuxtntQKfRMq0R9pJwBMgyxoIaC9wAmyVINEOmeNGOzN1ROV9x
 cPbYNwDdu6FbtrnqlMMgP3LM5yQQI0Lznu1R1PAWaMq5ljgeFNrsercS0LYOm/Ejl/tl
X-Received: by 2002:a17:90b:1d4d:b0:3b4:ca86:8bc4 with SMTP id
 98e67ed59e1d1-3b4ca868c1emr34142038a91.46.1796320854105; 
 Thu, 03 Dec 2026 10:00:54 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7649efbsm5329952a91.3.2026.12.03.10.00.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 10:00:53 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Reshma Pattan <reshma.pattan@intel.com>,
 =?UTF-8?q?M=C3=A1rio=20Kuka?= <kuka@cesnet.cz>
Subject: [PATCH v3 2/6] pcapng: call writev as needed on highly segmented mbuf
Date: Thu,  3 Dec 2026 09:59:44 -0800
Message-ID: <20261203180050.73444-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203180050.73444-1-stephen@networkplumber.org>
References: <20261201224258.1962108-1-stephen@networkplumber.org>
 <20261203180050.73444-1-stephen@networkplumber.org>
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

It is possible to have an mbuf with more segments than the
max number of io vectors (1024 on Linux). This is an odd corner
case but it is allowed by DPDK since maximum number of segments
per mbuf is UINT16_MAX.

The old check assumed a single mbuf chain always fit in the
io vector, so a chain longer than IOV_MAX overran the stack
array. Consolidate the checks so now when io vector gets full
it is written. A packet may now be split across writev calls;
the previous flush at packet boundaries was incidental and not
a documented guarantee.

Bugzilla ID: 2133
Fixes: 0744f1c9f991 ("pcapng: fix write more packets than IOV_MAX limit")
Cc: stable@dpdk.org

Reported-by: Anthropic OSS scanner (ANT-2026-DC6DT4HP)
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/pcapng/rte_pcapng.c | 39 +++++++++++++++++++--------------------
 1 file changed, 19 insertions(+), 20 deletions(-)

diff --git a/lib/pcapng/rte_pcapng.c b/lib/pcapng/rte_pcapng.c
index df38e4819c..ce71b07d93 100644
--- a/lib/pcapng/rte_pcapng.c
+++ b/lib/pcapng/rte_pcapng.c
@@ -706,20 +706,6 @@ rte_pcapng_write_packets(rte_pcapng_t *self,
 		epb->timestamp_hi = timestamp >> 32;
 		epb->timestamp_lo = (uint32_t)timestamp;
 
-		/*
-		 * Handle case of highly fragmented and large burst size
-		 * Note: this assumes that max segments per mbuf < IOV_MAX
-		 */
-		if (unlikely(cnt + m->nb_segs >= IOV_MAX)) {
-			ret = writev(self->outfd, iov, cnt);
-			if (unlikely(ret < 0)) {
-				rte_errno = errno;
-				return -1;
-			}
-			total += ret;
-			cnt = 0;
-		}
-
 		/*
 		 * The DPDK port is recorded during pcapng_copy.
 		 * Map that to PCAPNG interface in file.
@@ -727,16 +713,29 @@ rte_pcapng_write_packets(rte_pcapng_t *self,
 		do {
 			iov[cnt].iov_base = rte_pktmbuf_mtod(m, void *);
 			iov[cnt].iov_len = rte_pktmbuf_data_len(m);
-			++cnt;
+
+			/* If current iov is maxed out then send it */
+			if (++cnt == IOV_MAX) {
+				ret = writev(self->outfd, iov, cnt);
+				if (unlikely(ret < 0)) {
+					rte_errno = errno;
+					return -1;
+				}
+				cnt = 0;
+				total += ret;
+			}
 		} while ((m = m->next));
 	}
 
-	ret = writev(self->outfd, iov, cnt);
-	if (unlikely(ret < 0)) {
-		rte_errno = errno;
-		return -1;
+	if (likely(cnt > 0)) {
+		ret = writev(self->outfd, iov, cnt);
+		if (unlikely(ret < 0)) {
+			rte_errno = errno;
+			return -1;
+		}
+		total += ret;
 	}
-	return total + ret;
+	return total;
 }
 
 /* Create new pcapng writer handle */
-- 
2.53.0

