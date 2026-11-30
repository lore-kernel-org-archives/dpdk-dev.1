Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D969606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Xyu4aDQX
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C10544067B;
	Mon, 30 Nov 2026 22:52:22 +0100 (CET)
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com
 [209.85.210.182])
 by mails.dpdk.org (Postfix) with ESMTPS id A612D40647
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:13 +0100 (CET)
Received: by mail-pf1-f182.google.com with SMTP id
 d2e1a72fcca58-8a052aff9e9so7828842b3a.0
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075532;
 x=1796680332; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QI7qw6o5yj19eMrTfmb3z1Zp1+n9zcjAN+NriCn8Tts=;
 b=Xyu4aDQX26tpoDA0BTDZneJpsuvzmXVrkeOwssbHLkgPJSlLF4YWD+7sXUa4LtpuUB
 PT5qUnzpJYV4Abu7gKXH9A9zce8Ph+q2shCYoOFG/scKpythvH2sM8ry6LWEkZAo/JWk
 hg6McTagJyIJqHZXfr5rw3f9YaBpalCykxKCmgRvRLivfIbqrW+sEEC7vxyhyN770xG3
 uAOVsvwbiIyMkvFjJIGSCrpG9/YrcPfsDFA8mZETnDmGO81JLagCpTg9zxovSIrwm2EE
 kALswGS3KwOw+8VjpD0eJUC0XQQf3DZKSsQ9tnujJ9B6fg1qHWop38Y0Jti/xCvCqmlu
 16jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075532; x=1796680332;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QI7qw6o5yj19eMrTfmb3z1Zp1+n9zcjAN+NriCn8Tts=;
 b=nNi8ld75L1JZSLAOE4cpOzPj23fo7fIQ6FNOKRcbiBNbIj4M/oEfd6opki4zXeim4N
 RYbLUPapQrCqdGLXAYFN1H2jt02TxkfBdmpfJKeERG2CzVVg5G+NVRU+FPBqPOG+Tdj+
 o/Jn9j+4ABCi9QyCR8wUSaeTXoXIrcJ1Xnbz4MkIvPP4Ns8G599UXXXkKH/mgeqq5CQo
 alNmq2nJk8i8k20wjzlkvHYORQTfQmGW0v1Lknbx29tssbrfcrTmSQumIi3MYMsAC9AN
 gRqxkhuHGBg+R9pUu1zhhmqQ9znEZQj4bBQZil2nsxM1WxzguTjXCGKvjkuBA2JQ+mNZ
 ggxg==
X-Gm-Message-State: APuU4Z9csb6JExb6MyOP/yibDI/hS97H2p3OjtSclZmu1ObTtt+9T9KG
 7fHawlWwuMra5Xm9PuVU0/PlelyaQboCEH4e51MsNmsNLVeWPYDksjSSweZrfNkQpvwZRgaM1F2
 +nW/D9/4=
X-Gm-Gg: AZFdTZfy+P2wtAhYeGPPeNU20zh4X6c5aTIMP4DvS3Ur0bv6oEzj86U3ffY75wpUmfQ
 M9IG/f42NaNtARs/3h8niYuyXX7oKL4oIHqSoO1c8yaxpSi8XQgIS5PEnFIdtjgqSE27Qt5M8Go
 V2puGyMZlDrJMvE1jGfUXZgN8ttP3CdL/PEi9c0+8c+YycBusB1loOkNb9NANjImp0JWMaoFp1z
 RJ7qL3BZAxEQ104hwdLhqV3ykRK2WRhTTvRDI403+86IFcWudKRJA+DGjNZagP8NzKxx/W6e33p
 hzroGkrZhxK+FM0dqsqdq005omR5jVQkoC04kFoNyj6Q2/V/Q+idFWxee2wtM2zZ6hplu1jtmhu
 B9Q1nojT4a4hWYRxxjAvKD/i7ZdjJHE9YiewWPfTrjQXMNrFaAtX9etjJYo/6LUHc8Tzpqh3eqN
 EVNy/VRRIfSSbOtd3N7MhKHQc17h7sD55vCQrKrmAbEsncZBenvlmUWSeN08jYuf0kKLgBLMGgN
 5KDBXZiRKE+cWcaaluoBI1KgnYp7zuHLiU6l0T3YDSx/ksZkT0KDhmsJh8ZZyScPI67ouQA0Sp6
 4796DqHSi3JX8lFUu1CQk1drD8EVxuhYUBRWGs83xn30R9o8GPmxRYJVMenfe2B/DhW0
X-Received: by 2002:a05:6a21:780a:b0:3e2:8b64:2ca0 with SMTP id
 adf61e73a8af0-4014d35f1bamr33678437637.49.1796075532006; 
 Mon, 30 Nov 2026 13:52:12 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:11 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 09/38] examples/eventdev_pipeline: remove dead continue
Date: Mon, 30 Nov 2026 13:49:15 -0800
Message-ID: <20261130215203.886245-10-stephen@networkplumber.org>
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

Clang reports the continue after rte_panic() as unreachable.
rte_panic() does not return, so the statement can never execute.

Remove it and the now redundant braces.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 examples/eventdev_pipeline/main.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/examples/eventdev_pipeline/main.c b/examples/eventdev_pipeline/main.c
index 00f409a07b..2c9b64655d 100644
--- a/examples/eventdev_pipeline/main.c
+++ b/examples/eventdev_pipeline/main.c
@@ -437,11 +437,9 @@ main(int argc, char **argv)
 
 		err = rte_eal_remote_launch(fdata->cap.worker,
 				&worker_data[worker_idx], lcore_id);
-		if (err) {
+		if (err)
 			rte_panic("Failed to launch worker on core %d\n",
 					lcore_id);
-			continue;
-		}
 		if (fdata->worker_core[lcore_id])
 			worker_idx++;
 	}
-- 
2.53.0

