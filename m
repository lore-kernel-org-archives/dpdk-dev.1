Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28577606A32F
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ev7u9b6i
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9504740671;
	Wed,  2 Dec 2026 18:50:35 +0100 (CET)
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com
 [209.85.215.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 4B4384026F
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:50:33 +0100 (CET)
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-cde84cb8803so4149285a12.1
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796233832;
 x=1796838632; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jTUdKrRMOLrbTTRrlK4AkIVkb/bEclRJgtV+oMN1pBQ=;
 b=ev7u9b6iXW0gbUsCNwcPgaRHbwoa10mXSAgwr92syoYRt/cnKWRcCeiGmLZsgTdQgm
 7sFH7x5Bn6On2CZG/6aBjSZsihTVZ0g6Bgq79AyLT8QPgFaC9w2JDKCyIo3vHONnPkCN
 ds6H0Rr7BONLecEhdHsRfLovAuueT5+4TjhPRNXONKXyd3n6Q40NGn2SXeQSW3wB9g97
 RjpJSTREGpyAecvmKqQlBjjAFhYYKw1tIUjeOdMhRljj9C5TYi+vp1XxTOOAsEQ1wUWQ
 +ix/txEdNuKsCjMHEPvgP3h0UWqKzL8AIgtnRg5jFKL7bazOtr2SYDKuqyimrej7GyUe
 YNkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796233832; x=1796838632;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jTUdKrRMOLrbTTRrlK4AkIVkb/bEclRJgtV+oMN1pBQ=;
 b=Na937k9TkaezatyRkVXR5i1IgzW7pdTmahI17iST1i0QZr6EC9axs02QoZcKhdQ/Zg
 c1Xg/rLSZlXJpP13VjWp1uIeAE+HjNdGzCBH4IY0TRUAYYkm7c8exRB9Ti+MnROb7ItV
 XUO5hFaiZ4WHSb3xykklDY0UmuZ74T+IjOBsD97fAKh7lgPWbAQg5BuVwyKdOtmCURNt
 9QCJEu+MQFJepCaWiUai6iqGhtyQ4Q3NBVL+D1B+BEaSruHisZGiqYIt6AMDydk58ZmF
 9+ZJSuhU25dvHsTPwyZCT9w8dQXCfimDV5GEKfPDRqW49UmXZ4prxWgsrwc85mrdD8j4
 21wg==
X-Gm-Message-State: APuU4Z+NdfvJoYbYO+8JJc5bNCTG9FMCVo5B1F3MPP2SyZ36rNyso60w
 /KUox0bQN12kd62AwJY9fW0fnhgT3kHocpDITvHc3A+K/Vrh7pr88a6Oeo9objSMiiKSeMlRw4R
 lm8mJeII=
X-Gm-Gg: AZFdTZfv9cXYd2WQNzjRQSFb+iJ18A7BS2zniKGToDd6pywYh7C0a0+mACZbXu9+Pxl
 /yes79EYt3XpN8ptTHcWgGX0t6VVUeyi2Ea3Zu9G2ckU+l3EK1/pkgH3DHEVpOXm6R8vMMk4nT2
 teNhtxepE6L/y5zZtS5abYskDTP/uNXIH6/r3M/SZjpOy4O5CE1r0U+FO6C6uSLfE3rVT1ufu5v
 bR22utJvhLZr+dOfj9pzJf38FLrJHSI6UV9kVUqeh8STI7eTSFtmZPK71gVFpv0PkqWsMvhMnPk
 cOCR979vwAbLBqOb14OrkPQNmuWt/jw08ZlhJadoEEHesk+uqqhYt6ve8gCp75PzfTmYojdqZo/
 GTgHalAm1sE3zd4+qLgrbDSb2k7/I9qtfyAyMzXDzqOM4uhM7NS/1As1H/8ZpL4sFk2nBALgjpV
 aSEFkNfRwkRx03a6qRL9Pikb277ItGIYGfdd/zYcaKMqWLB56tGrkJNNGQIlCHq6NvO+ElJCED/
 X2ReijsI6I3JpxFPltb8iA04TzhMJSgpXS9ChnQ6A7oWOw0lLV1cP0GOTNqbx9QfoOd/eVaZeds
 G7aMdH48d3Rho8BHolRv/0vRlFNHJ5bN6QGgzu/4VurY0egsLPhFf5YsVFXiphTVb/wGD/G0KlL
 JZnzocnvPQEbSOw==
X-Received: by 2002:a17:90b:4d0a:b0:39e:4c80:f67b with SMTP id
 98e67ed59e1d1-3b41c8fe860mr41635684a91.26.1796233831669; 
 Wed, 02 Dec 2026 09:50:31 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e74esm211314a91.6.2026.12.02.09.50.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 09:50:31 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	stable@dpdk.org
Subject: [PATCH v2 2/7] pcapng: call writev as needed on highly segmented mbuf
Date: Wed,  2 Dec 2026 09:49:40 -0800
Message-ID: <20261202175028.4071813-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202175028.4071813-1-stephen@networkplumber.org>
References: <20261201224258.1962108-1-stephen@networkplumber.org>
 <20261202175028.4071813-1-stephen@networkplumber.org>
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

