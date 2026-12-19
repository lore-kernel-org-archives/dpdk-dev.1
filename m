Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5521A606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 21:02:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVXv3bIg
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 726014006C;
	Sat, 19 Dec 2026 22:01:59 +0100 (CET)
Received: from mail-dl1-x122e.google.com (mail-dl1-x122e.google.com
 [IPv6:2607:f8b0:4864:20::122e])
 by mails.dpdk.org (Postfix) with ESMTPS id D12934006B
 for <dev@dpdk.org>; Sat, 19 Dec 2026 22:01:57 +0100 (CET)
Received: by mail-dl1-x122e.google.com with SMTP id
 a92af1059eb24-1a3c08d6928so4748941c88.0
 for <dev@dpdk.org>; Sat, 19 Dec 2026 13:01:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797714116; x=1798318916; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HpDP2Zn2+LcrkZAuXPBmUKRof/3s5BGWkNgauaeU9/w=;
 b=oVXv3bIgehWEb0kvv+RmeA4TCRvyjwtzTOvmZuMxxNpCANOjizCJ7sPilLOH51rqZO
 i5OjtrXU0kkk9tEPxo0wnQ222HzMP1nqAbFHwlUVHFweSUNoWwt6KrsTgYwE+h5RKkkK
 HsJkLj5u/8sT1YQoF48I6wxc3VNxezdu1iyYiNcutMvhwm5eLceiZPJXMTiCLBe4wpQs
 0B8m9Mw6V4EL76E7V5LT8jHOzcqLrLIupRsrxueoSw0HZQHwErmXgm1SGVRHlrzeT1zM
 8AmHIYJfwMjS9LgQo4M2SC1zpmq6Y2ARdK0wGLritDhEVh14FAcQNGm/J4k5OofzpdYl
 XHJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797714116; x=1798318916;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HpDP2Zn2+LcrkZAuXPBmUKRof/3s5BGWkNgauaeU9/w=;
 b=hR5l+EF3mAf90zFfQQ+2S9IXuMCCsVWTjbYlPh8V6IlxUE2zMWq+t2sRppBC9L+F94
 YSTcqOSHaJrBoNjRM5J8r88reAux+v0G8pBytowQu+LKhXIR8+mSPDjsPQMpOFwELhIN
 4j/eVYsRiJyR7oLYbFRFQw4d8pPXG/5YRrZCpaUrLGAVGW22MGbtb7t/Y0m2LsKD8wCV
 0BhLDD4mdsmwhpgNWpfkmn8TpAeGouTjSyeEXw2a0jn4cCWcpM77aHqN0W2h5nKtZzyy
 +4XEc4hE+2GCAo7u6E52JpMW8wVJ5Ln6Bh0t0C/LSY1bg3JanIIQnKKZoexe8Y1D1BJk
 qYXg==
X-Gm-Message-State: AB4q+uF/QE+FAuDXYeC+8eoklPNMPoXMWSSlTaTnBNXpazXz9OQGyhdB
 9adFbV+uZ59G/vZsQscFdxRDDIf2NE00c4ji6ihCu0X1L+0bFrvrzeSt
X-Gm-Gg: AZFdTZf8nCOh2olM15ns+7zzfh/kgaQtE8qSiu135AwMbzRko8kIZDbyXU3pqhyhxd1
 ovrcvsPqJKKyD8g/aZlF7ncLpGegGOBx7/X+ZsTFEpHXjQmR9Z//ytW/I5BqS5KiqCZ5jrA8OU9
 /I5y59DunnrgzcaTUo6m64u20U0p0XJ+4vUrqdWxSFG7FRlSWSIFM6SMZ/x3lX8uh0elmI9Hpa1
 l3e8lKuuWUvoNDhMERV+3B6I4LFmdgrg4PHI/dtXUaPy8TmLxDqUTBW0LnxUBEtTcBIcDfDQJHp
 daDsr2lp01D1lG6NYwpXwVBfvMrqAZjcnKB7IaygNo9S6jeIlVpCMVeQsPrPBdb6qeyZoRKTiIl
 UT7ys4CiWdgfS5TLjr6MYog3rzfeoQoNFAG6mQz/kHIWp6edi0Zub4yzcmjdme9sCZ2UbnfGskj
 TMo7YAgZcAfljbhYkosft+kdYx+rlLLyrmTD5zYYxC5BAK076tVLA1pAYhnMQwwXmOXt4dk6gsp
 4fEHeE/GSuwrwItWVG2Lq8l497ruJ72KZ0W1X1sjz90B5prHa3sJKj9EfVSx9fnlJUKU9R1J5c4
 PEIFpUyGe3wEfMsLCJLq5d3aR/eQpej7t9ixHEmpREaI/etRebSDjkQAmRD/6E7igs27YqCwbAn
 5
X-Received: by 2002:a05:7300:e7a1:b0:389:d450:8e4d with SMTP id
 5a478bee46e88-38a9a34601emr4179709eec.7.1797714115754; 
 Sat, 19 Dec 2026 13:01:55 -0800 (PST)
Received: from PC-HOME.meuintelbras.local ([45.190.74.27])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a337c55sm8869547eec.10.2026.12.19.13.01.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 13:01:55 -0800 (PST)
From: "Mayco S. Berghetti" <mayco.s.berghetti@gmail.com>
To: Thomas Monjalon <thomas@monjalon.net>,
 Yipeng Wang <yipeng1.wang@intel.com>,
 Sameh Gobriel <sameh.gobriel@intel.com>,
 Bruce Richardson <bruce.richardson@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Pablo de Lara <pablo.de.lara.guarch@intel.com>,
 Dharmik Thakkar <dharmikjayesh.thakkar@arm.com>
Cc: dev@dpdk.org, stephen@networkplumber.org,
 "Mayco S. Berghetti" <mayco.s.berghetti@gmail.com>, stable@dpdk.org
Subject: [PATCH] hash: fix collision of internal ring names
Date: Sat, 19 Dec 2026 17:01:50 -0400
Message-ID: <20261219210150.18268-1-mayco.s.berghetti@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Since commit bac12fa076a5 ("hash: reject too long name"),
rte_hash_create() rejects names of RTE_HASH_NAMESIZE characters or
more. However, a shorter name can still fail: the free slot ring is
named "HT_<name>" in a RTE_RING_NAMESIZE buffer, so only the first
25 characters of the name are kept (21 for the "HT_EXT_<name>" ring
used with RTE_HASH_EXTRA_FLAGS_EXT_TABLE). Two hash tables whose
valid names differ only after that point cannot coexist: the second
rte_hash_create() fails with EEXIST.

When the name of an internal ring does not fit, build it from the
beginning of the hash name followed by a CRC32-C of the full name.
Names that fit keep their current ring name, long names keep a
readable prefix, and the ring name stays deterministic.

Names of equal length that differ within any 4 consecutive bytes are
guaranteed to get distinct ring names, as CRC32-C detects all error
bursts up to 32 bits. Other collisions are unlikely (about 2^-32 per
pair) and fail with EEXIST as before.

Fixes: 48a399119619 ("hash: replace with cuckoo hash implementation")
Fixes: 75706568a7eb ("hash: add extendable bucket feature")
Cc: stable@dpdk.org

Signed-off-by: Mayco S. Berghetti <mayco.s.berghetti@gmail.com>
---
 .mailmap                   |  1 +
 app/test/test_hash.c       | 31 ++++++++++++++++++++++++++++++-
 lib/hash/rte_cuckoo_hash.c | 32 +++++++++++++++++++++++++-------
 3 files changed, 56 insertions(+), 8 deletions(-)

diff --git a/.mailmap b/.mailmap
index a0096fb97a..1182fb0cc3 100644
--- a/.mailmap
+++ b/.mailmap
@@ -1104,6 +1104,7 @@ Maxime Coquelin <maxime.coquelin@redhat.com>
 Maxime Gouin <maxime.gouin@6wind.com>
 Maxime Leroy <maxime@leroys.fr> <maxime.leroy@6wind.com>
 Maxime Peim <maxime.peim@gmail.com>
+Mayco S. Berghetti <mayco.s.berghetti@gmail.com>
 Md Fahad Iqbal Polash <md.fahad.iqbal.polash@intel.com>
 Md Shofiqul Islam <shofiqtest@gmail.com>
 Megha Ajmera <megha.ajmera@intel.com>
diff --git a/app/test/test_hash.c b/app/test/test_hash.c
index 640a33e16c..58fd5c0b06 100644
--- a/app/test/test_hash.c
+++ b/app/test/test_hash.c
@@ -1497,8 +1497,12 @@ static int test_hash_creation_with_bad_parameters(void)
 static int
 test_hash_creation_with_good_parameters(void)
 {
-	struct rte_hash *handle;
+	static const uint8_t extra_flags[] = {
+		0, RTE_HASH_EXTRA_FLAGS_EXT_TABLE,
+	};
+	struct rte_hash *handle, *handle2;
 	struct rte_hash_parameters params;
+	unsigned int i;
 
 	/* create with null hash function - should choose DEFAULT_HASH_FUNC */
 	memcpy(&params, &ut_params, sizeof(params));
@@ -1512,6 +1516,31 @@ test_hash_creation_with_good_parameters(void)
 
 	rte_hash_free(handle);
 
+	/*
+	 * Names of maximum length that differ only in the last character
+	 * do not fit whole in the names of the internal rings,
+	 * but must still give distinct hash tables.
+	 */
+	for (i = 0; i < RTE_DIM(extra_flags); i++) {
+		memcpy(&params, &ut_params, sizeof(params));
+		params.extra_flag = extra_flags[i];
+		params.name = "long_name_differing_at_the_endA";
+		handle = rte_hash_create(&params);
+		if (handle == NULL) {
+			printf("Creating hash with long name failed\n");
+			return -1;
+		}
+
+		params.name = "long_name_differing_at_the_endB";
+		handle2 = rte_hash_create(&params);
+		rte_hash_free(handle);
+		if (handle2 == NULL) {
+			printf("Creating hash with long name sharing a prefix failed\n");
+			return -1;
+		}
+		rte_hash_free(handle2);
+	}
+
 	return 0;
 }
 
diff --git a/lib/hash/rte_cuckoo_hash.c b/lib/hash/rte_cuckoo_hash.c
index 5d495ae973..d429e39ec7 100644
--- a/lib/hash/rte_cuckoo_hash.c
+++ b/lib/hash/rte_cuckoo_hash.c
@@ -408,6 +408,28 @@ get_alt_bucket_index(const struct rte_hash *h,
 	return (cur_bkt_idx ^ sig) & h->bucket_bitmask;
 }
 
+/*
+ * Build the name of an internal ring as prefix + hash table name.
+ * A ring name has less room than RTE_HASH_NAMESIZE, so when the hash table
+ * name does not fit, keep the beginning of it followed by a CRC of the full
+ * name: hash tables whose names differ only in the part that does not fit
+ * still get distinct ring names.
+ */
+static void
+hash_ring_name(char *buf, size_t size, const char *prefix, const char *name)
+{
+	int keep;
+
+	if (snprintf(buf, size, "%s%s", prefix, name) < (int)size)
+		return;
+
+	/* room left for the name after the prefix and the CRC suffix */
+	keep = (int)(size - strlen(prefix) - sizeof("_xxxxxxxx"));
+	snprintf(buf, size, "%s%.*s_%08x", prefix, keep, name,
+		 rte_hash_crc(name, strlen(name), 0));
+	HASH_LOG(DEBUG, "ring name of hash '%s' shortened to '%s'", name, buf);
+}
+
 RTE_EXPORT_SYMBOL(rte_hash_create)
 struct rte_hash *
 rte_hash_create(const struct rte_hash_parameters *params)
@@ -530,10 +552,7 @@ rte_hash_create(const struct rte_hash_parameters *params)
 	else
 		num_key_slots = params->entries + 1;
 
-	/* Ring name may get truncated, conflict detected on ring creation */
-	if (snprintf(ring_name, sizeof(ring_name), "HT_%s", params->name)
-			>= (int)sizeof(ring_name))
-		HASH_LOG(NOTICE, "ring name truncated to '%s'", ring_name);
+	hash_ring_name(ring_name, sizeof(ring_name), "HT_", params->name);
 
 	/* Create ring (Dummy slot index is not enqueued) */
 	r = rte_ring_create_elem(ring_name, sizeof(uint32_t),
@@ -550,9 +569,8 @@ rte_hash_create(const struct rte_hash_parameters *params)
 	if (ext_table_support) {
 		char ext_ring_name[RTE_RING_NAMESIZE];
 
-		if (snprintf(ext_ring_name, sizeof(ext_ring_name), "HT_EXT_%s", params->name)
-				>= (int)sizeof(ext_ring_name))
-			HASH_LOG(NOTICE, "external ring name truncated to '%s'", ext_ring_name);
+		hash_ring_name(ext_ring_name, sizeof(ext_ring_name), "HT_EXT_",
+			       params->name);
 
 		r_ext = rte_ring_create_elem(ext_ring_name, sizeof(uint32_t),
 				rte_align32pow2(num_buckets + 1),
-- 
2.43.0

