Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C932606A334
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 19:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AekO0KYO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D56D240A6E;
	Tue,  1 Dec 2026 20:32:56 +0100 (CET)
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com
 [209.85.216.51])
 by mails.dpdk.org (Postfix) with ESMTPS id C4FF64069F
 for <dev@dpdk.org>; Tue,  1 Dec 2026 20:32:54 +0100 (CET)
Received: by mail-pj1-f51.google.com with SMTP id
 98e67ed59e1d1-3b532dfb874so3311846a91.3
 for <dev@dpdk.org>; Tue, 01 Dec 2026 11:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796153573;
 x=1796758373; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OA64+zFdNHAoZW+ej9MmcuF+yhR8Ga/+BKEtrcfWmiU=;
 b=AekO0KYO5AR8tjWU8pWEpIO5enm8Q+1PTXazXBxhChZ+Luyw7SaitA/s5li0pb/toT
 eJD3WIlF+FsRfdm7+e+X9nC5YnNGI5x3flOXxhqEh3bW6u1A72yUYznt555VGObwzPvW
 U7FkHUUJ+saXuZVWABxr5H5OANlRczGvKm+Tf4yfd788KuMyLeFPfzdt2x2x8qjMD7lr
 njbxb4mNI1xgvHFPJhgVEbG2mGfHYCwwdJmbwVDfVRgGUNTDja0Ug8MIvm1HDgOuYF/b
 mtYzVBMmS+tebSLcQX6/No663OVdiVS0jn3kNKPSosdc7ggZ2W8Tu/LEwQMXXqqgL2mv
 y7HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796153573; x=1796758373;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OA64+zFdNHAoZW+ej9MmcuF+yhR8Ga/+BKEtrcfWmiU=;
 b=o0ltSMxDjEZbCgQjtqT9mt8ywovbaXzUVL8rHDAsZgsi0tBfanrSCYcT2z/v65tdzl
 DlOKui4h3fKB7tb9snNf+2gsweOfXWDETHw+e9tZC2nA5Vk6SghreKJrsS/S1BRNgx8E
 0MbR+dbGhYKfiZQ2997VSyhYmgpbZ540prxtqn26pg8r0Q/ZLhSXR+irNwJA3VwLYSnP
 YeZ3whXMahllTNondueGty6Da0MYXvTH5GswlfvknTam5mG8hy6aMDUu68hd2Qg/yjQ+
 B+jK19aoU8dTNGTVA1fMpkqs4N6tepR/DpgvNw0CqAqnP+7pWmzp3PhS6S7D+LZicDnn
 Vfpg==
X-Gm-Message-State: APuU4Z/0In8T0GDqL8JhG/7bfDlfACjki//UV5xj9FNXKCTjYiEer79B
 U8dV+4SlU0McWPevp+M3NMCYKMBBGflr7oKo/6jcbyIKbClo6QTmuIp+r6Sr2+0H1/EDcPhtZgO
 JXaHV58k=
X-Gm-Gg: AZFdTZcpAcFxOmU/LbYNrqT43ZuenE5qaSrItoCerf7t+dj9ev7PVVEAoRMV3Z6nofX
 QF2Y2/ojVvIVkYCHyBrnSQPpMyG91mbQJO02bVl3p5AuGjDLIVeoVYF1UsPQq1JMA1vPjK49nPc
 59ffCMnCru9cHKM6rDo2sGGCSR0jtlNuI/PrQqsdcVB8+CfLwQSlj3ezubjlvthJa/ubOShPvS+
 jSHffRMhv5TaZteF60kRqE9EeGjHLZfHifsxsR5djQtG9u2PgzCXuUXkX2zeUHOua7/XNIJs2DV
 SCOjRySyCEyEf+iwcbkh4Pf/NpcPvrnWFOuRqpnnkorwO7PzgVJbjdkZq0DDOkJJlyTRjDP6U6o
 6WTvY1ajCXA4t0q8hlFTzdVp+yt1fp9EFgMrL/btw95Imj5p7QZIZdqEQTB4qWIhlOH51d7YZ0S
 OMDTw1gxuL/hR4X7aWD+S4xLTXdtIyoC3ulN5xlIE4PxMgSCE/VXSMHOkJfli+kuWFArN4mURME
 Lt+YowI/lMt7bLs72eHaIUg5msHI1ayOSgLtI4/XNxWRVEsGzkOmAOQvjHshO9HyDEuoVZK0MKx
 j2C7Akg/AtBkk1ZdUMS0x0yxCo0GNZAyKUbITuH3fwyfHT2f8TFiaKYlgd2577SpGnLJ
X-Received: by 2002:a17:90b:3810:b0:3b0:9a13:c5d5 with SMTP id
 98e67ed59e1d1-3b41c8fed56mr41190699a91.16.1796153573201; 
 Tue, 01 Dec 2026 11:32:53 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm23264700a91.0.2026.12.01.11.32.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:32:52 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Reshma Pattan <reshma.pattan@intel.com>,
 Naga Suresh Somarowthu <naga.sureshx.somarowthu@intel.com>
Subject: [PATCH v3 8/8] test/pdump: check secondary process result
Date: Tue,  1 Dec 2026 11:31:17 -0800
Message-ID: <20261201193243.1008280-9-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201193243.1008280-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261201193243.1008280-1-stephen@networkplumber.org>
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

The test passed even when the secondary failed every pdump call.
process_dup() returns the raw status from wait(), which is positive
on failure, but the caller folded it in with ret |= and test_pdump()
only treats a negative value as an error.

The client secondary also never called rte_pdump_init(), so it had no
IPC handler for the requests the primary sends it.

Check the launched process for any non-zero status, and initialize
pdump in the client so the enable and disable paths are actually
exercised in the secondary.

Fixes: 086eb64db39e ("test/pdump: add unit test for pdump library")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 app/test/test_pdump.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/app/test/test_pdump.c b/app/test/test_pdump.c
index f1c9bd9d7e..9d7e5d94fc 100644
--- a/app/test/test_pdump.c
+++ b/app/test/test_pdump.c
@@ -56,6 +56,12 @@ run_pdump_client_tests(void)
 	struct rte_eth_dev *eth_dev = NULL;
 	char poolname[] = "mbuf_pool_client";
 
+	ret = rte_pdump_init();
+	if (ret < 0) {
+		printf("rte_pdump_init failed\n");
+		return -1;
+	}
+
 	ret = test_get_mempool(&mp, poolname);
 	if (ret < 0)
 		return -1;
@@ -119,6 +125,11 @@ run_pdump_client_tests(void)
 	if (mp != NULL)
 		test_mp_free(mp);
 
+	if (rte_pdump_uninit() < 0) {
+		printf("rte_pdump_uninit failed\n");
+		return -1;
+	}
+
 	return ret;
 }
 
@@ -192,7 +203,9 @@ run_pdump_server_tests(void)
 	snprintf(core_str, sizeof(core_str), "%u", rte_get_main_lcore());
 
 	ret = test_pdump_init();
-	ret |= launch_p(argv1);
+	/* process_dup() returns the raw wait() status, not a negative errno */
+	if (launch_p(argv1) != 0)
+		ret = -1;
 	ret |= test_pdump_uninit();
 	return ret;
 }
-- 
2.53.0

