Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AB2606A335
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ywn5BDD4
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D461942D0C;
	Wed,  9 Dec 2026 00:05:03 +0100 (CET)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by mails.dpdk.org (Postfix) with ESMTPS id CC6F942EAB
 for <dev@dpdk.org>; Wed,  9 Dec 2026 00:05:01 +0100 (CET)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f03eeda984so1976095ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 15:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796771100;
 x=1797375900; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C6hBIpb6MiV650/oaz7EXfD3UPIvdDQCLri1zShgVkI=;
 b=Ywn5BDD43UBvRJWF6g6/NJu7jPpB92pvSkU+e7FppzWS49iGNs7JL5qXAZm+iW/DtL
 nVTQ6yuDODXKbBilVipKaxpHaZY2AlIHHp2OI3gGdeMwgIWlcdR0ZpQlROPFrhk7hSYG
 qlN0hPuatCnVmq/A6LUMLsR/TyoYW6gsiQR2c8RXdSzV9mrpMljVL8voEIpwL74gVkF1
 HMB+4m9Zt9kfVoa4O0ES6cNPoxFFqOntKPjuJWmd4+gZE5spd5IHQn6ydVBHLGAsH21+
 34uZdedYW1KznvYWCTWYaUmObnF8DzoYNv4ZDDRHRrT5+vnwtCdADTogCK9a0LGe7iST
 62JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796771100; x=1797375900;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=C6hBIpb6MiV650/oaz7EXfD3UPIvdDQCLri1zShgVkI=;
 b=lozDxz5XqIjyoyV82yfLTkUTUuC99zyDnWy1XpykYVHgIWoU5hCtuXpaW0A/joL6ja
 ofRMem5eJoClZOSqTNQUZS5QZl6+Hoqz/QzRpYwAWUfg5xHmvZhA6mMUBaKJYFpxWgNE
 S8qHdV0SnQO71Lz0LXPNfkFu2bkddUSqWx7L8Dj2Kt1x6mZAtiCPymDj+2OzK8MXpDND
 IoCeroFt2jarX1Nl7hCBJuZAw1dkJ9xMKIcaVlzft7xCS5ofkIBsMPvF30gxwQu0/4T/
 EViNXkl0bQr1eG2KULan7N8xyuWapNg6lW1K2r/jih3i2lqJ++OAXcssczMxYVi8XhBo
 1DnA==
X-Gm-Message-State: AB4q+uHiks7wDRFoigvlVuFVNzNEmBRUbERXjxlQ8MUaekP/D3MXv8JR
 MSfFuQfnAF3o/B874Z+psUWuSUT4PApwGgISozFMQwO/OO//DzViu1ctuKy8TrAkY5wQxMSPVPR
 bMY3xzPE=
X-Gm-Gg: AZFdTZeplsZY6RactaMZrosIGS9D0lEMLjnAulRT4YFjoTVFNVuzJiLoC/Q7aYUlnrY
 tRKCDhZfwEPPLQLU5VxO9W0jlhpt0CHBpAYH59itr7VFHpx87Et19+m0lYqEwpln6sgkOr+NIUM
 VB3dIzxnztsdb5RXpuxaNXGzm0emeiH4ijfR+R+i33SPmdqeP2XlTZIxQcDMhitVsE4TbGnWOMz
 5EZl0ExgqdFl6EDVyAg+hO09W4+TtK9br3tr0ZnS70k1OmhRYDr6cKvF8DcRLAwUUW8iucSv3WW
 FoUbpKpiIXVoKfAn/370H9R39LI4PkhBmSX+de9GeEXx2dtByTrHADnzAafh5u1uZIoTkyVjKMn
 Ejl6yJro06PJWcLU6oVC3mAwCRqCcbewznWzEw799cfTZ4G+704bO4+z+PT82DdPouOmALDQYZl
 kDdUIM3Jo2R3++2UDlTQSvaTn35hilIwtMjSunU45uOdES23sfwQkjJH/oYLwLyPRsUy2ehyKH9
 W1TJkmpW6JPhywYtknH8ZU6CfpFiIWJq4E/j834m+T4yjyTvviiJGhUL+W2ltbZeHJGEMxKyxWN
 i/f2BncwnJ2zcoNwVTZq9a0vPqSVGp0PjNd4YVPPKzjWPawF7irc1+Xs+JMK0+T4jL4AYeyM6QA
 kqMAFKsnTYlmdQg==
X-Received: by 2002:a17:903:3c4c:b0:2ef:de9a:e59 with SMTP id
 d9443c01a7336-2f42c43a5a2mr7237635ad.23.1796771100224; 
 Tue, 08 Dec 2026 15:05:00 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3c58eesm3204685ad.34.2026.12.08.15.04.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 15:04:59 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Gagandeep Singh <g.singh@nxp.com>, Hemant Agrawal <hemant.agrawal@nxp.com>
Subject: [PATCH v6 49/68] drivers/crypto: use kvargs numeric helpers
Date: Tue,  8 Dec 2026 15:02:33 -0800
Message-ID: <20261208230338.1352062-50-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208230338.1352062-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261208230338.1352062-1-stephen@networkplumber.org>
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

The dump mode handlers use atoi(), which cannot report an error, so a
malformed value is silently taken as zero, which disables dumping
entirely rather than being rejected.

Out of range values keep being clamped to the full dump level, as
before.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c | 15 ++++++++++++---
 drivers/crypto/dpaa_sec/dpaa_sec.c          | 17 +++++++++++++----
 2 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
index d83698f1ad..5191d358a3 100644
--- a/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
+++ b/drivers/crypto/dpaa2_sec/dpaa2_sec_dpseci.c
@@ -4391,13 +4391,22 @@ check_devargs_handler(const char *key, const char *value,
 	if (!strcmp(key, "drv_strict_order")) {
 		priv->en_loose_ordered = false;
 	} else if (!strcmp(key, "drv_dump_mode")) {
-		dpaa2_sec_dp_dump = atoi(value);
-		if (dpaa2_sec_dp_dump > DPAA2_SEC_DP_FULL_DUMP) {
+		uint64_t val;
+
+		if (rte_kvargs_to_uint(value, 0, UINT8_MAX, &val) < 0) {
+			DPAA2_SEC_WARN("WARN: invalid value \"%s\" for \"%s\"",
+				       value, key);
+			return -EINVAL;
+		}
+
+		if (val > DPAA2_SEC_DP_FULL_DUMP) {
 			DPAA2_SEC_WARN("WARN: DPAA2_SEC_DP_DUMP_LEVEL is not "
 				      "supported, changing to FULL error"
 				      " prints");
-			dpaa2_sec_dp_dump = DPAA2_SEC_DP_FULL_DUMP;
+			val = DPAA2_SEC_DP_FULL_DUMP;
 		}
+
+		dpaa2_sec_dp_dump = val;
 	} else
 		return -1;
 
diff --git a/drivers/crypto/dpaa_sec/dpaa_sec.c b/drivers/crypto/dpaa_sec/dpaa_sec.c
index f03efb316d..acc150aaef 100644
--- a/drivers/crypto/dpaa_sec/dpaa_sec.c
+++ b/drivers/crypto/dpaa_sec/dpaa_sec.c
@@ -3625,16 +3625,25 @@ dpaa_sec_uninit(struct rte_cryptodev *dev)
 }
 
 static int
-check_devargs_handler(__rte_unused const char *key, const char *value,
+check_devargs_handler(const char *key, const char *value,
 		      __rte_unused void *opaque)
 {
-	dpaa_sec_dp_dump = atoi(value);
-	if (dpaa_sec_dp_dump > DPAA_SEC_DP_FULL_DUMP) {
+	uint64_t val;
+
+	if (rte_kvargs_to_uint(value, 0, UINT8_MAX, &val) < 0) {
+		DPAA_SEC_WARN("WARN: invalid value \"%s\" for \"%s\"",
+			      value, key);
+		return -EINVAL;
+	}
+
+	if (val > DPAA_SEC_DP_FULL_DUMP) {
 		DPAA_SEC_WARN("WARN: DPAA_SEC_DP_DUMP_LEVEL is not "
 			      "supported, changing to FULL error prints");
-		dpaa_sec_dp_dump = DPAA_SEC_DP_FULL_DUMP;
+		val = DPAA_SEC_DP_FULL_DUMP;
 	}
 
+	dpaa_sec_dp_dump = val;
+
 	return 0;
 }
 
-- 
2.53.0

