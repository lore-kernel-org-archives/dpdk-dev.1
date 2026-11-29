Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21097606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 11:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PEiCaq9K
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C4D8D4068E;
	Mon, 30 Nov 2026 12:12:02 +0100 (CET)
Received: from mail-qk2-f2.google.com (mail-qk2-f2.google.com [74.125.230.194])
 by mails.dpdk.org (Postfix) with ESMTPS id 4320B40272
 for <dev@dpdk.org>; Sun, 29 Nov 2026 04:37:23 +0100 (CET)
Received: by mail-qk2-f2.google.com with SMTP id
 d75a77b69052e-55b9d2bdd88so50106161cf.0
 for <dev@dpdk.org>; Sat, 28 Nov 2026 19:37:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795923442; cv=none;
 d=google.com; s=arc-20260327;
 b=DNZFnq3EQuIFAVlLx5rlYGtXjMXqpHxzUF74CgyUFuqUSTjeqy0pP7ZYoPu5ze0Kuk
 5lWN7VhUQXhwJRYhW9h6VHY+F+ko+9IJ0z/XSsAcvYIcOe/lFRLlyaLFtb+IAV1fzVuB
 e7EpHQWfhwaKHfCf0IMkZ5sh5RAhYMtUrq7Se/zR6K4rhWsd+tc5nnfh3n41e9nm1Gai
 XkXM+lREdFkgVgR5mkAFByXQq9KdZasZuWFtpSEpBO1YhKnUQAa4PPx6D+OIjvx3hT5G
 Fw85yxwjI+a+v5Eh6kZLSAFEljv8QVaiC/9tqYWuWca2s6iD2a/yiaois0KZGGYAHuCm
 szlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=/VI6jBS3Kn2J0u33Vf745OfHdDU4IH2B3ckVzHFbNnE=;
 fh=d6QoMfSqjq8aOqK38zap6AIcqq/avoSo9mCVR/10F+4=;
 b=pHfMSu1QLTTUZdvF/Bu47FJg0jrjr35RgI/27OvbBmJNNzSXW5Ph363caQf4kbvM/h
 PzM3Tfh96EbtQ2azSBQ1V5V552jgl/nEZXva46tvOiiJ4xLATvROwzqPmt20BazfAxw1
 oBzHe1yHFsFmQ0+l0FenW0TYuLkXDL64mQxE7dXDpUh3ULC5+UAD65s5DOf6K9J98zh3
 3M5gFfGB47XKucPyJ130At9T0TTAxq3/IIeD1fO3TOEoaDVuUW29gYcqvxVTlRCNc3Ny
 Q06fr++7fnwnCGRKbfjXACa4zLbTuQ+WJkaeO4zAkmP7JXXOXIrIHS18dsARQ+fJjzVP
 h0NQ==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795923442; x=1796528242; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/VI6jBS3Kn2J0u33Vf745OfHdDU4IH2B3ckVzHFbNnE=;
 b=PEiCaq9KsKTQ/vulnRG9R/yUqd224KIMmHrxDCEqw83tFbNyy59Nl9zFZhe42SwE8N
 Vd7bOldkTbiZ33OgPJTb5G+4UONqyU/mlHaQS8cIio9LD7fwiCR8ATHYScCra8gIRuyk
 ohJr9CwA6STWhYC1uDvNBFbVl6hlNrBhWmorh2Dw6TxFLGxCAFPMVjBTDIcrXTVdhg0m
 zIWVyEf6oFz9iOJXfnTLjPhjXScZ5bIY+o6swfcLlXmspHVFDmr12qBPPg+2KQY9hXAU
 z5uzQneulHOYQdcseG29V25gRmSMuoX1wHB3wdOdsPSGA8D02gaMCyb4cJ8MaONlK++D
 NkmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795923442; x=1796528242;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/VI6jBS3Kn2J0u33Vf745OfHdDU4IH2B3ckVzHFbNnE=;
 b=0QQQ1oXbI8Is0avHot85OBbU8wQR0gyQXzbrwznH4+GokLvxVpZlS/TcgD579GkRJJ
 osbUw4uu5Mg78Posi1IWR1C3E+u7aKqQMNyLKnbtnymt+jfI7KN70+53nQZRYyyq3Q1j
 Qyh6TVbAgoTNpn4SlrqMWZKUTVvQvlexKFId3FxRUUJankzWC0Z86IqjA976JeL1/RSj
 JcI+L6NgYGI62T+R0gAYZnvG+fTEzBtOx0A3oS3+FeHmPcKcxAVvhX1s1lZBwqetLkrq
 BHW3PKghOafsOWZIoa0RWp6+d02L3GH2FCnK+4Gjn3w/Y0QgopbV6xY+DTlXES/cT+x1
 poXA==
X-Gm-Message-State: APuU4Z9G6N/LFUeB4xepSPGsXwq6hY3DP3F51nxirv2S8xXi71CkyIjp
 lVzurpyTDZX7bHwTioPQlJ6fxYcpkFNnXPx4RkX41GnX9kGGMNzO0A+JwRQ1TuoYK/7DvqP3i+I
 HCb9fFxrnZjWKmC+iMl36ChNvUVIxxFXvkrdYDeLBssQAY4E=
X-Gm-Gg: AZFdTZdUqaxD9WvPal0c2IHr/cY/qtiI9R8eao5mvIZP8TWUC+Rpv/BrmywUND0OWoR
 mJYt2lhzSViA2cNn+AU19zQs09zhFM7vy/yr27GCQ7gEU+HF5lkMB0FrMEtT4M2p3aDNxHbgAA4
 Z7w6PaauI6z3VlO3VAqs0Dg1OapRYQbRiXwNQ/yvFTYeILUi5qHcaMq1g3vzy/I2l10M8YS+w1s
 PhcupnwUZeAdQ9CdTGmVYWfu81G4dEjheniZpN9KI5ZWhNZejuGGs6Vc+x2MpgmMe7exQ1vFx7x
 RJ/+qj1c8V5LOwrTz1Tc5n1pzULNx1iLtzL2O62YvRHWkN/3zXVm/SJLtsrpgIs2xt/0/UiUHzP
 z0zhobX+RnwzhO8MvDl8kOn3oXIoJWLEvBaF8El1w03ryrHq2g8MegeVA0fO8u6f9+PFWJvnOPI
 65zb7tnYfU4fOlpg+Y
X-Received: by 2002:a05:622a:258a:b0:55c:7f3d:260f with SMTP id
 d75a77b69052e-55d76a882demr529302771cf.63.1795923441941; Sat, 28 Nov 2026
 19:37:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: xiaoliang yang <xiaoliangyang69@gmail.com>
Date: Sun, 29 Nov 2026 11:37:11 +0800
X-Gm-Features: Aa3M54pg37AvCDgpDSn5LpML6uIzch8JS5xgoK3LpJmXdjAs08E3DpMl-W8gmh8
Message-ID: <CADzw_-kHt_jnnt_Me5A_oTF+ekwsrXZnxnEwkx2JKeChUFQuVA@mail.gmail.com>
Subject: [PATCH] meter: fix typo in trTCM params comment
To: dev@dpdk.org
Cc: cristian.dumitrescu@intel.com
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Mon, 30 Nov 2026 12:11:55 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The comment referenced EBS, but struct rte_meter_trtcm_params has no
EBS field; the peak burst size field is PBS. Change "Both CBS or EBS"
to "Both CBS and PBS" to match the struct fields and the validation in
rte_meter.c, which rejects zero CBS and PBS.

Signed-off-by: Yang Xiaoliang <xiaoliangyang69@gmail.com>
---
 lib/meter/rte_meter.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/meter/rte_meter.h b/lib/meter/rte_meter.h
index ab2380c154..7bd728c609 100644
--- a/lib/meter/rte_meter.h
+++ b/lib/meter/rte_meter.h
@@ -46,7 +46,7 @@ struct rte_meter_srtcm_params {

 /** trTCM parameters per metered traffic flow. The CIR, PIR, CBS and
PBS parameters
 only count bytes of IP packets and do not include link specific
headers. PIR has to
-be greater than or equal to CIR. Both CBS or EBS have to be greater
than zero. */
+be greater than or equal to CIR. Both CBS and PBS have to be greater
than zero. */
 struct rte_meter_trtcm_params {
        uint64_t cir; /**< Committed Information Rate (CIR). Measured
in bytes per second. */
        uint64_t pir; /**< Peak Information Rate (PIR). Measured in
bytes per second. */
--
2.43.0
