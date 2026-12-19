Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB05606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x016mIh/
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id EB1AE401B9;
	Mon, 21 Dec 2026 13:07:02 +0100 (CET)
Received: from mail-ed1-x52f.google.com (mail-ed1-x52f.google.com
 [IPv6:2a00:1450:4864:20::52f])
 by mails.dpdk.org (Postfix) with ESMTPS id E8F2640024
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:32:40 +0100 (CET)
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-6c930481f2cso3989238a12.0
 for <dev@dpdk.org>; Sat, 19 Dec 2026 02:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797676360; x=1798281160; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MrX26GSgt6RXrIJFji1GZtdwZNP7ObG1/uVVmAhxxwQ=;
 b=x016mIh/46H+cYofP5Xx3nj223QQr5O/D9Af5nXHe0P/5RF7LPfNP/h5IbsE1ewvjr
 Jpk6lHD2vUuV5NsK52byYnycH1rq8joeucWgb8molqmO+0y3Ys/iHpivslAb8F+c3LQF
 URABIgoQKe1//zz+8EiQ2q8C5xO8s7KmCh0EGhPLHisUDZGVKAUzQ5ZXCNe3mekNVxFh
 UQeYIBj3h/GQ59ul3KI0t/XlW624sqIaKBnne4k6cqXTroNdxUN5B5GFIl6mI2LK0lS2
 aiEJjf0ffa2hfKbYgITJLr9/rtdLjw/ROKil5Xr5cOnRzzkXgbwBiIzyTpJVzkRHfeoL
 WS9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797676360; x=1798281160;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MrX26GSgt6RXrIJFji1GZtdwZNP7ObG1/uVVmAhxxwQ=;
 b=fm1m/Z+Ya4Qm2sibcnXR8mBIIwc+oSNtw1j2vH0GQhYCRWbG1Tao/eLhm0le65HmKn
 +JRdLmxipHrTUtEZL2/YiRCi4TjoU6zjaJKFPeEGhWsiV4celd/tXprqZPsK/j1X8D+O
 qq4PJXgF/3VOnxu+6Ndo5QsdSONUwDMMa5vYYHdX/E+i0IPbkvZKF7WUb4WLJy4neSPH
 vcaG1e0pgpR7F0JV+xJd/lsiDeLyjqDe3NB07jLP89pMBldYuz2a8HEDYi0nKzyvwUjE
 PeTxKyc1x39/WEVnroq8GwTL7I2aQEHlFTideUrFO4tCbE94ZB30YIWmXL9CqhZY0C4j
 tOZQ==
X-Gm-Message-State: AB4q+uE083rxBRkMJPcbCYN3d3D+QWVTwGrm+gadyOcZttrETL7YeOEF
 rctKz7aE2sVvOeFz281WKzLtCjTqKhELyUxqZm76gIcWMl9YBXvYbWXg
X-Gm-Gg: AZFdTZdmDnytQRa/mAlfW1x3aDqdzOn5MTDxGnKae6WHXbVkvTFgOh1xcduXF+bzZxs
 1UT9lnT/uoOjbCQXsvcc67PgzmvtoGLQRjjkEkj4hReyZKEywyjqhZ7xjKRGh2YIydBAaeRtilS
 ETJ51PpBVRb6YtWvsYk8zgeWb+KJOh2ZPTRE7I78qX/8/AxuQbSe4E4tDWaPdkHwNGUGYgzxuaY
 hjrmrRQTk2RW2mFzB7NDb3qMIBuDU84Wwb5oOdrwrePf0kCm4/O1+wDccxJPci3yiHCH6X13AV0
 KdOdQC1xwRb09VwdepEgN/DxyzuZmtrcV5lnXC+rkgfWwn6webRZupV7jyUiWvyMDuljVymznrL
 o6XGOus+EmpMTwXX4TMbXBjmZKWyPm2J51m3t3EvL5sNBkFZBb7bltuWaTl/X1Tuh13e6YjWZwJ
 fia6vLK0msNNJscpeELsiCM31JvaDzRyv/GKpBHKm6EKo0n4i5U9ErBVChg9jz9OuyGye3INBIQ
 IrHqWN1EoM5iyDGGL0vLyqf2/+Wjp2i3fQlmgoGTxft3kTyZ5ColXRthEGIxqkxUwv9SekAuSMu
 7hgnFto6RO4jjLZ3RGiXls/txM/CNWUh6ua9N3jYhIH1Dk6R6+VQ5l+B5hMzsJidXMmJKW0Mttz
 Ruvau2O62+D37lIaxCYOim7kXQg239FdZbNO9OXWdImnCDj57Qml0MF1kXKzofYQBlqevbro=
X-Received: by 2002:a05:6402:241a:b0:6ba:7bee:e0b0 with SMTP id
 4fb4d7f45d1cf-6ce648906c5mr545084a12.8.1797676360462; 
 Sat, 19 Dec 2026 02:32:40 -0800 (PST)
Received: from debian13.8.myguest.virtualbox.org
 (ip-095-091-209-135.vkd80.pools.vodafone-ip.de. [95.91.209.135])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce44443c77sm329306a12.18.2026.12.19.02.32.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 02:32:40 -0800 (PST)
From: Aleksei Oladko <aleks.oladko@gmail.com>
To: Kai Ji <kai.ji@intel.com>, Ruifeng Wang <ruifeng.wang@arm.com>,
 Fan Zhang <fanzhang.oss@gmail.com>, Akhil Goyal <gakhil@marvell.com>
Cc: dev@dpdk.org,
	Aleksei Oladko <aleks.oladko@gmail.com>
Subject: [PATCH 3/5] crypto/openssl: fix double free in session reset
Date: Sat, 19 Dec 2026 11:32:32 +0100
Message-ID: <20261219103234.8309-4-aleks.oladko@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219103234.8309-1-aleks.oladko@gmail.com>
References: <20261219103234.8309-1-aleks.oladko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 13:06:53 +0100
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

When a session object is reused for a different transform type,
openssl_reset_session() may attempt to free a context that was
already freed during a previous session, resulting in a double free.

Zero the session structure after allocating it from the mempool in get_session()
to prevent stale pointers from being reused.

Fixes: bdce2564dbf7 ("cryptodev: rework session framework")

Signed-off-by: Aleksei Oladko <aleks.oladko@gmail.com>
---
 drivers/crypto/openssl/rte_openssl_pmd.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/crypto/openssl/rte_openssl_pmd.c b/drivers/crypto/openssl/rte_openssl_pmd.c
index 156b1226be..b2f7760ab4 100644
--- a/drivers/crypto/openssl/rte_openssl_pmd.c
+++ b/drivers/crypto/openssl/rte_openssl_pmd.c
@@ -1029,13 +1029,15 @@ get_session(struct openssl_qp *qp, struct rte_crypto_op *op)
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
2.30.2

