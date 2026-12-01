Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2625B606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 22:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GQADl1OY
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id DE1DF4064A;
	Tue,  1 Dec 2026 23:43:05 +0100 (CET)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 3A76F402B8
 for <dev@dpdk.org>; Tue,  1 Dec 2026 23:43:04 +0100 (CET)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8b32bc605d9so5973228b3a.2
 for <dev@dpdk.org>; Tue, 01 Dec 2026 14:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796164982;
 x=1796769782; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jTUdKrRMOLrbTTRrlK4AkIVkb/bEclRJgtV+oMN1pBQ=;
 b=GQADl1OY+fFyyYexPmRHtohVMvdBJpynaT3ONsFe4uGhlA1kOKM5VihGwvSpYjnIlM
 W3gdYcjpD5sUf/LXhOdfyvUCzVf5GVQCrl7TGq6QnOyLiqVcQdsG4FibiR0QZ0IscZXT
 z+6FfXhAO6aRmChvmGIE+baiRKCGCWldNt1oA/bWKbQR3Y+dXeKXhGMJZW2lVTTJ6MjM
 nI65fTD06oHYoMV6WPiaIe1xO46h4SMuWKfLs4XIRYm1Wi9NZdWNSwHl3wz5AM08uzwm
 YMLzX3nHwY3AW/xq0CMmtQ/NHUMbRMq7c4sd7XtpGaBwXkCBBTsV6oXg+9qXQdIyt0Ra
 Z3VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164982; x=1796769782;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jTUdKrRMOLrbTTRrlK4AkIVkb/bEclRJgtV+oMN1pBQ=;
 b=z2WaBsAlMYEPGTgCohscu9P7ROZSXznAhcKN5jOs0wOps8Qx/c5q3NfBxwb/UlDcnv
 fJ7Y9v+Zo5dJi45gQlPTsP1Xuj8mXwCwlblcNCPezH3snWZxCOIS3ZJ9tI4PjJLscqqc
 zUGbZ/fvdijTxUAVo80xZBRULHcTmkAfhThRXcNkesv8t4yqZ5X0MB4XIwNR86NUnk1x
 TOi1tV48sSCjK9SXWtnFluq7gXan/AriwKvGnA/OH+riC3Uf+wNQNgdZpYLJVqjaeoWd
 2jJHvCHoqZ6fu03NAxyTHmqxBG2HLp/S3FwvSZeiWkb+7utxaF4S7KzWoID2bl1/uj6Q
 r0EQ==
X-Gm-Message-State: APuU4Z9iThd+9etlHVcNdvQW/ekZxPL99Y7Jka+rqVJmIojyRnjLiHke
 /f36lC75kRayUSk/ojPqWzv2ZV04qfQb7J1kY1mwIT8Sb6ow/8lV6f4d+n3FLndzkykPii5sxYt
 kigR0Mbg=
X-Gm-Gg: AZFdTZdh/4bgICveY3jF7X6o44O4iiorrSdwyIgaL3jQgiGdok4hkfreYsl5iLQk+2c
 FAVLe4baf5JLEkP0nEUgWHwx1LjEi6RH2XaNaM6MiSjCW5seymuxGYvFjOzywRdrG09hAy3HJfH
 X/1iVJeLAuCfYs7gH91Tgi9dlBrB37QxrXwkprODA7bGo4yV2WKTF3kjvZ8JBY/GRnvVZL9PVBu
 eq4Y2VXhTW1cV9ZpwybSYEi647Ru41YXJlSbIZf8XJ4gEBzVvJwHGdLLmRrFHefFTwqU97tuL9I
 RvmV/dP/Z8YUrs8Js0BpMXu9zAzFkrIJjKE+D4BOcH5b3x0pdlX1dTegWLtNUiYasg5+bj/pZT4
 6NBwOZ7h4pgwdHCnm47TedjVSoIgl3VSe23NsYQ4p+sKwC9eN4cBFuMfQtveEIFhfw6dhEaF9eO
 gtCRX2WVV/Ubt11L2tf0UVNbNQqpOTtpeG4+lljqiGAGs6Zd3P5xnDPDHL7zvUeknU0/9w7w8BI
 sRiAsFke+U6YA734FY7vYsjqpgBMrA7pvXjEUMPGlVUwecukPbnTXv5htzatDtTaoyvOASZaLz2
 60u9MQ2VJ8q/+NeFNPvQW9ElM8NZLj99Cxw//u6n8dBPvo/6KBUtEFcdBqlAnRpc0FEAB8ccBHj
 swtewHLrEY00wQ/E=
X-Received: by 2002:a05:6a21:a0c9:b0:3e2:c75:2349 with SMTP id
 adf61e73a8af0-40148fc2cb8mr34136149637.8.1796164982572; 
 Tue, 01 Dec 2026 14:43:02 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cfebdbasm20739684a12.13.2026.12.01.14.43.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 14:43:02 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Reshma Pattan <reshma.pattan@intel.com>,
 =?UTF-8?q?M=C3=A1rio=20Kuka?= <kuka@cesnet.cz>
Subject: [PATCH 2/7] pcapng: call writev as needed on highly segmented mbuf
Date: Tue,  1 Dec 2026 14:41:35 -0800
Message-ID: <20261201224258.1962108-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201224258.1962108-1-stephen@networkplumber.org>
References: <20261201224258.1962108-1-stephen@networkplumber.org>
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

