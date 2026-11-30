Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B013606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WtlKPa6E
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D0E5B40BA6;
	Mon, 30 Nov 2026 22:52:32 +0100 (CET)
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com
 [209.85.210.180])
 by mails.dpdk.org (Postfix) with ESMTPS id 9DBFC40671
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:20 +0100 (CET)
Received: by mail-pf1-f180.google.com with SMTP id
 d2e1a72fcca58-8a05b210703so5157615b3a.0
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075539;
 x=1796680339; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HcOH16zjboU7Pxr6N0+RbsHZPVfAJf2wGrKffypgsO0=;
 b=WtlKPa6E+5Uph/YTUzZUox/U3hLPF3j6PQkCcYy6bnSe9A5DKsykDBPhhcyr/IaHe7
 JOPiIMzziI5QAMoNs0T27E0goLwloVnvKfyym6PEbF3C/v+SjRddhPaE5QhZ6mJO6qII
 O5GYePejMkOLNnJvdzGBgYQn/Na95WLj24YbyKEuJX48p8ngLqFkcEJA4v4FTkF0Hckm
 mEGGLSAx819jGo7DbZ22t7YrbQdvL6oPl7Fovz4+c4YKUbLWsu3Oi9OjlJiobmDF0RB1
 9eRGPeJjYc1FyiLcCTJwFuEcosj8+CjyElYRln+kDP5NCTpLp4lVTW37pfkyziHb05w8
 +1lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075539; x=1796680339;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HcOH16zjboU7Pxr6N0+RbsHZPVfAJf2wGrKffypgsO0=;
 b=ILLWfKVI6DT613vs4loRG4CuhCO95wQBb8C9445IkXBD6cL1+MW5FXRoKSjRmOR7zN
 5xRdwBlQJoiBO7abHYbNZR92KJwB/ER30rb1GdrK8Qb/F6YSQvNXkrRU9BO0UWTybJm0
 KgdaR7iD3Ii4gLwMbdjKiH1vhGkns2hRTNqfeBHEMqO4UIHJyqq5X0LpUtM6GznKapz0
 RKnTQQ2y/N0lf5KDjI7AF8orwLU1B3kf5via4B331LUtx4YcZGAKg2Th/6pK2NWQO0kL
 q/S9VPjZHvjZCqVH/JjrFkPM0WHKaFmqKxBWWoU5sbY0TXQ5PD0jZd/zw/xIqNgQk9e9
 +yjw==
X-Gm-Message-State: APuU4Z/FFFvzU9/EdqCT0ZrC7nTGA6jRpSspdEO4I5i5QzhkbMnQHxJg
 vStkCHiNWyqLxlS3+TOs0tcRDjeeczURjFdkt3BXzhnvcqOBhiBHIW8yaGrurVwfffF8s0bOo/Y
 AqSIhY5g=
X-Gm-Gg: AZFdTZfBisottCWkRWkyBdLFG7KlIz202k6mHm42iJh3UAGJ1VMLD0yHVtPAlpx3Uc1
 yjYpt7bzxKmRorb1lLciCAMTaOhCgYg/KjI6cGWCsUL34EqKJBEQpyXkenT4hjZmwTtmW47+4xR
 +eynQ3ww8RlJ5pjCEqYU7hK26lNqyrZKBeyRbKtvFmM3epYUfJQwtNfF3KCGMHqe5URoCqsy7oi
 tKPHg6KzssaDvuaTYhJawWFeY4mKLtFC1tu9oild3DRyRchfSPbsA4ON/FCUT96aiFm3VsR8+eR
 AEsRffqb5Bc7RxJRntHm3TC6lTV9LplK4SQ7NQ5S7FHENYzC/7lqZ6yp/gz5q71t7M8+PJEVpWG
 GDNMuTjgOnhVp09TZxlVJe85kBnYCJ2OM9LjKOSZlWvljfanskvzMlflmWsO79EDRnwgE/l19dr
 aGBMjd88XLSX2vFhLKDk4LkHZTwD+rNIC1XUOixYIAGRT/FnUobEZNcj9Z2aw7FfKGKlk1h65AC
 M1/8jdb9erS1ku+V7AK8A+45EugcwCba4hT9hr99IAn3dG/qf2mLGo3Mdgpsu+4UXbqekPXg0JW
 Y57LtvaQhvjob94jhE1bmZA8m9MRnBqrPyRxm4VE1rAj9JE4jclme1LwP+rfzSNDeMRa
X-Received: by 2002:aa7:930b:0:b0:8b5:f9b1:a8cf with SMTP id
 d2e1a72fcca58-8c87d32a732mr36016614b3a.51.1796075539048; 
 Mon, 30 Nov 2026 13:52:19 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:18 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 20/38] net/qede: disable unreachable code checks
Date: Mon, 30 Nov 2026 13:49:26 -0800
Message-ID: <20261130215203.886245-21-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130215203.886245-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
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

There is unreachable code in the base/ files imported from the
vendor. Disable the check for the base code only, using
base_cflags, so the driver's own sources are still checked.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/qede/base/meson.build | 3 +++
 drivers/net/qede/meson.build      | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/qede/base/meson.build b/drivers/net/qede/base/meson.build
index a6dad3ec7b..8469bb2c17 100644
--- a/drivers/net/qede/base/meson.build
+++ b/drivers/net/qede/base/meson.build
@@ -55,3 +55,6 @@ foreach flag: error_cflags
         base_cflags += flag
     endif
 endforeach
+
+# base code has unreachable code
+base_cflags += no_unreachable_cflag
diff --git a/drivers/net/qede/meson.build b/drivers/net/qede/meson.build
index 7957aae3fa..836bb78c89 100644
--- a/drivers/net/qede/meson.build
+++ b/drivers/net/qede/meson.build
@@ -19,9 +19,9 @@ sources = files(
         'qede_sriov.c',
 )
 
+# warnings in the base code imported from the vendor
 if cc.has_argument('-Wno-format-nonliteral')
     cflags += '-Wno-format-nonliteral'
 endif
 
-# Suppress shadow warnings for this driver
 cflags += no_shadow_cflag
-- 
2.53.0

