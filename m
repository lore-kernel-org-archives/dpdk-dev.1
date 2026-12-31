Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A74A606A683
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 09:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SyEsGEu+
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A187940255;
	Thu, 31 Dec 2026 10:47:05 +0100 (CET)
Received: from mail-ed1-x534.google.com (mail-ed1-x534.google.com
 [IPv6:2a00:1450:4864:20::534])
 by mails.dpdk.org (Postfix) with ESMTPS id 31AB34024B
 for <dev@dpdk.org>; Thu, 31 Dec 2026 10:47:03 +0100 (CET)
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6c9883dbd62so8868888a12.0
 for <dev@dpdk.org>; Thu, 31 Dec 2026 01:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798710423; x=1799315223; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X+N4AZdAgF7BRqSljT4Ld3ZufiP75QRSYf9vIbDMp5I=;
 b=SyEsGEu+sa9xID6mjMZYBZGPqlhKr+DCQrkSrixniNKKhN+UoyuUJ0ogkqY4C6Hcmo
 484l/OvlojgDFuA6Bl/cR/xjf74qgPvHHiAcH8CZHqkNeCeU9F7NuexH0FVbAXm//hri
 hQCxLZ9qn6mJ5QktWF5GwINpAJ7STZI33QimGbkzh1JQGFn717MHUfItu7qw7Tvv9hBP
 kQXWFxYOFSCBsj3IyLwOQ11GadyPLTqLotTY0j+orj7oUROZRimuxKOrwJHFWb4Gi08H
 LpDaFNGsmWPnRNLx5xEYgktZHsJCzHmJcVoSpvzmvKP/SLFMMK6ZqY1O5vUBaXxJUsIo
 3ZGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798710423; x=1799315223;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=X+N4AZdAgF7BRqSljT4Ld3ZufiP75QRSYf9vIbDMp5I=;
 b=zejmjWWTGgRXjJvQI9/baxaV2h0h2MVojkPUcc/sMGe41RoFQPTgIuAHeWoscAFQ3A
 eWBzD0x7ANmP7VsQ6z787WOh/dS3M//EN78+z+Nx0MsAfCwFKUn/VsllJBXwZb1YEjhx
 QIJFr/FmF7oE3L0j62D3Y4gF/GvMJBB3jq5TUSOERub0M4siWOp9iz/ZhdLwrpXkqumM
 LhSAs8nO7LTMTkjslTfskn5Fp+O9RpaE2j+0FT+nZRO42yDYqDATM61ebjwIndSdj2a7
 rLKBqLMTdIIydwH5lhtKmA/EPhVvz99LfoenHj4pMgDCeZsZDa9IJ2cvZzDXjuQC1hdg
 yEog==
X-Gm-Message-State: AB4q+uGFKp9u05ypwAwSNs58b+7JnOwP8j8CrU5L+gNDv9+3yksWYIXp
 KBQyjkjshcn055EDSnRshsUgwbPgRaXRuOPMGbslgfIxOyaX45HP0Tel
X-Gm-Gg: AZFdTZfaHLLLpKHQNPtZbi6U0VyIR7wTghzlSIacwOVFNvqqifDHF2LRJuMIR1uQ7wU
 fhYK4/IxfCGhSkSvJfIUQGyCPSfdHSWdQGSbza9ndybNj2NWuIENUQfDyuL0GYL748LCa+vkF23
 9GBUt1kKk0nbi5VeCciF9hoWhPi6SEhudz1Cj3HNn/Jzvr02M/eB6Vekf6jXDpUKgvwFGjswB5i
 qsuVbKrW/dNT/nI3kfqEMZZLYo5drhQDeKt742AgkgDkCVM+bu6UAXzgOK8mbwYs3bJVFwL7UbV
 vxKdHM6AuluoCzCbtS2IXumFAVOcjfOAlYncWeAit3qoZRPd6KBluCwXStCEwFd1/VEkZiMQggK
 wNp7oxx+iRyRDZiQbwBMVQhF60gqe/b4PhxoB97/Ew8OqcD6b/best/x77RxrZTiJGpjeoAb7YO
 AkYU8sbuzCvhCd+poh5p425EZ7ED+fY/UDDjKkJua1xwTK+XMNPv5jqm2v4NwkeuqOnmJPgcHpf
 ZSivIK9V2k37KQNFxWpeTI3BmV6iO5Vz0IafmGqVl6hg1OcLcKiD4fIsCXkFT1O4H2sk7X6Dal6
 fY+KrUZURmzI4CKHLggNzhPifROShOIafMtGC5jTkNn9QXUY8i15Y44mr3EjIMHigDWOCqNKbsy
 H9w+WzdHjkybBcO0IKEwp91qFrDrIbAtKrlpjeJU98QF5+/Qsj97bCF6/R/vYjGUMfxFn67sudh
 /zsJofOw6MV2oyBz/y
X-Received: by 2002:a05:6402:4591:b0:6b7:b872:27b4 with SMTP id
 4fb4d7f45d1cf-6d2ff8cb66bmr15516496a12.21.1798710422709; 
 Thu, 31 Dec 2026 01:47:02 -0800 (PST)
Received: from debian13.8.myguest.virtualbox.org
 (ip-095-091-209-135.vkd80.pools.vodafone-ip.de. [95.91.209.135])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6cf01f800ddsm9925998a12.37.2026.12.31.01.47.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 01:47:02 -0800 (PST)
From: Aleksei Oladko <aleks.oladko@gmail.com>
To: Jack Bond-Preston <jack.bond-preston@foss.arm.com>,
 Kai Ji <kai.ji@intel.com>, Ruifeng Wang <ruifeng.wang@arm.com>,
 Akhil Goyal <gakhil@marvell.com>, Fan Zhang <fanzhang.oss@gmail.com>
Cc: dev@dpdk.org,
	Aleksei Oladko <aleks.oladko@gmail.com>
Subject: [PATCH v2 4/6] crypto/openssl: fix double free in session reset
Date: Thu, 31 Dec 2026 10:46:53 +0100
Message-ID: <20261231094655.12928-5-aleks.oladko@gmail.com>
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

When a session object is reused for a different transform type,
openssl_reset_session() may attempt to free a context that was
already freed during a previous session, resulting in a double free.

Zero the session structure after allocating it from the mempool
in get_session() to prevent stale pointers from being reused.

Fixes: bdce2564dbf7 ("cryptodev: rework session framework")

Signed-off-by: Aleksei Oladko <aleks.oladko@gmail.com>
---
 drivers/crypto/openssl/rte_openssl_pmd.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/openssl/rte_openssl_pmd.c b/drivers/crypto/openssl/rte_openssl_pmd.c
index e4a8e77ab6..8806f57e1c 100644
--- a/drivers/crypto/openssl/rte_openssl_pmd.c
+++ b/drivers/crypto/openssl/rte_openssl_pmd.c
@@ -1007,13 +1007,15 @@ get_session(struct openssl_qp *qp, struct rte_crypto_op *op)
 			return NULL;
 
 		sess = (struct openssl_session *)_sess->driver_priv_data;
+		memset(_sess->driver_priv_data, 0, sizeof(*sess));
 
 		if (unlikely(openssl_set_session_parameters(sess,
 				op->sym->xform, 1) != 0)) {
 			rte_mempool_put(qp->sess_mp, _sess);
 			sess = NULL;
+		} else {
+			op->sym->session = (struct rte_cryptodev_sym_session *)_sess;
 		}
-		op->sym->session = (struct rte_cryptodev_sym_session *)_sess;
 
 	}
 
-- 
2.47.3

