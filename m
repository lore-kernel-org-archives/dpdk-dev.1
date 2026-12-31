Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CD6606A687
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 09:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COAR4eyS
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C143A40270;
	Thu, 31 Dec 2026 10:47:08 +0100 (CET)
Received: from mail-ed1-x52e.google.com (mail-ed1-x52e.google.com
 [IPv6:2a00:1450:4864:20::52e])
 by mails.dpdk.org (Postfix) with ESMTPS id 1E73E40254
 for <dev@dpdk.org>; Thu, 31 Dec 2026 10:47:05 +0100 (CET)
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6d0207e15b8so10383902a12.0
 for <dev@dpdk.org>; Thu, 31 Dec 2026 01:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798710424; x=1799315224; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9Kcb8bZD/MqEcg5M7pzE9gOeE1kPMT74oFX+ax7af1Y=;
 b=COAR4eySxFSk1BdvMP2uyoGBVde2p+eFN7q/qCK8+vJtiQ1SZ20tqrYElZfc92blUh
 fkgdNVUvhHOzsqVmZWq1Bh3kdMNfRlrDUrUz7l79PrCXzdTum4ZLAKF2f2aJ85iZ2jVQ
 GdUv5dnHnP8mMy0l0yLnm/1IgaCwsTCmR7m/pkjh24zOGp4ZjYFMJRJqMdlc9J1MZHzg
 ogBGkgc8+ommE6secK35ldvwfh/7RtMdIi6E6cLovVtrOZaSBIrnJx/b6k1PegilicIO
 Bh4Sade51LurSgQQ8FCXa5/ST5ILrMOX7iGmm3m5riUKbWTkPAsOzAz8YWjg/PLFtGFL
 2MTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798710424; x=1799315224;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9Kcb8bZD/MqEcg5M7pzE9gOeE1kPMT74oFX+ax7af1Y=;
 b=Ulya+FWG+4AsAzqKumCbBCnONgstXKLgjncUglod5IM3w5G+LSb0TdT4uwtUQOE5b6
 jXNL8vCQy79rq0CVfRhF/p+HQlOIv9SKt33Oc+EjDNZWbwAHx3rf9tUU4AYiwp5Ug2FG
 G/LCTtuunTl3eboM8BZbNEhLRAZ59pg8fdun44d4nVVpKaOIllOvZB/6E9RC6CRdyjs4
 XuVpGxZ8xh0C6v48+xbPml9zODBLaf6ejdiawnOJPzy2xp40bTCMaXw/amhOknXGG5mG
 LXKy+OmGW6uzLvUrhGGo2SSMehYCSXH0skuXBOFOc/GklyknAr1BwPILiP7DmZwePQcP
 y4tw==
X-Gm-Message-State: AB4q+uGdQOxKvEpSlVSogsUTe9N2pcRMBMWbTf5aKyHN0nriK9xQdD+k
 nGuUt22G0fsz7D2q+yCTq2MDrYZ8oA0wDG6kygjb+6HAweWdQTNogNkQ
X-Gm-Gg: AZFdTZfGMoWO7WQApKNVb7nR3/88xtdFPtO6W/juYCADWtWKJwTd9kactW8rIUzgCYB
 N7uoI412aGwlMu85Ba1CYUuk1T5KLPyT+61vxS+Bbnr2OattRIJCo6VAcXK748GdMCa/BKKsqs2
 IWD/x4FCS8go398E9KOkJwP6SQX2/J5U4xE5YQMBFRJXhWSnbVystoJEyomD51qMisw9DqRctXz
 XGrxGM+3Ho9TOzm3+IWZc2X7Bj8eTZNtN0Or+CFDvuzYTKA6N9TSH4COkTcUoLHjjpJxO2ul+Qu
 QddlHwK74xtjIotsuwdK4pgapbVx5Er9BN9k5uxHVc8yvPUCkJuTeZOQfg0LcDWREld0o6Mk5bW
 2UkolflJCqy0GoZPxfuRFbnoio0JWQuhpBMwZZi5QGsJIC8zZcqLSRzxQwbrPuXYWE5CuU3hJIj
 tpmzbb6Bn2jOc2t2HtkVrGR0g9y5gmjO1PrkSicuScSbo8qnu+IqQLD4fBuXYZFppj678eGLPVO
 z51Qz1G7Vqy7v2heSfb06SwvB9pAID7xnShPpiG7WqzmY54x8WDRg1fAhxsFhUP0q6LnjR1T4G7
 ScsNhEazsmZZRSxoWerDIJtRNO7nB2V/KjcJORwq6JfWbG64yQqVcrnly3hZXakzN3PvAyJHxhh
 t7ef5c3RHLcio9Z0eHOSCyJCIjUX62lQXkbN2jFehG8knJlTh2/Tlo5fxd8xLeAcphQl+RVs=
X-Received: by 2002:a05:6402:c4d7:20b0:6cf:e189:681f with SMTP id
 4fb4d7f45d1cf-6d30083c185mr9596261a12.37.1798710424632; 
 Thu, 31 Dec 2026 01:47:04 -0800 (PST)
Received: from debian13.8.myguest.virtualbox.org
 (ip-095-091-209-135.vkd80.pools.vodafone-ip.de. [95.91.209.135])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6cf01f800ddsm9925998a12.37.2026.12.31.01.47.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 01:47:04 -0800 (PST)
From: Aleksei Oladko <aleks.oladko@gmail.com>
To: Jack Bond-Preston <jack.bond-preston@foss.arm.com>,
 Kai Ji <kai.ji@intel.com>
Cc: dev@dpdk.org,
	Aleksei Oladko <aleks.oladko@gmail.com>
Subject: [PATCH v2 6/6] crypto/openssl: check cipher key length to prevent
 buffer overflow
Date: Thu, 31 Dec 2026 10:46:55 +0100
Message-ID: <20261231094655.12928-7-aleks.oladko@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231094655.12928-1-aleks.oladko@gmail.com>
References: <20261219103234.8309-1-aleks.oladko@gmail.com>
 <20261231094655.12928-1-aleks.oladko@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check the cipher key length in openssl_set_session_parameters() to ensure
it does not exceed the size of sess->cipher.key.data. Without this check,
copying an oversized key may cause a buffer overflow.

Return -EINVAL if the key length exceeds the available buffer size to
prevent the buffer overflow.

Signed-off-by: Aleksei Oladko <aleks.oladko@gmail.com>
---
 drivers/crypto/openssl/rte_openssl_pmd.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/crypto/openssl/rte_openssl_pmd.c b/drivers/crypto/openssl/rte_openssl_pmd.c
index f515f9c62c..fb786aa2ba 100644
--- a/drivers/crypto/openssl/rte_openssl_pmd.c
+++ b/drivers/crypto/openssl/rte_openssl_pmd.c
@@ -864,6 +864,10 @@ openssl_set_session_parameters(struct openssl_session *sess,
 	const struct rte_crypto_sym_xform *aead_xform = NULL;
 	int ret;
 
+	if (xform->cipher.key.length > sizeof(sess->cipher.key.data) ||
+	   (xform->next && xform->next->cipher.key.length > sizeof(sess->cipher.key.data)))
+		return -EINVAL;
+
 	sess->chain_order = openssl_get_chain_order(xform);
 	switch (sess->chain_order) {
 	case OPENSSL_CHAIN_ONLY_CIPHER:
-- 
2.47.3

