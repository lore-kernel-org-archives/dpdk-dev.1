Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E078606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=USIapg2X
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9610340696;
	Mon, 30 Nov 2026 01:28:04 +0100 (CET)
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com
 [209.85.215.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 533A64064E
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:02 +0100 (CET)
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-cdb9f760337so5196006a12.0
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998481;
 x=1796603281; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gf2LM2t6OE9UlZak/T2cwBqaliPqfSoY2Aj4R88CWAs=;
 b=USIapg2XYU+Vq/jWBSmSGulU0oycPNJG2Dl5ZQ8RwdFmVnrI5QEbEYK+KDb0aRdVt9
 au0vhx+cURVoXvJYZJsVT6wlxz8GOtIcObYhIFYssQ3MzHO32L6P9PoVNhbj0SaSckxP
 Yu+jhDIktNBpXDMflfwr7dZnnU3th+51Xll6cC2Y3S3k9jNckawFbEgHR3IT5/YlAdj1
 2kHVklF0dJdt5cwBj73cApOs3PcyTthsvdaGyB90EWkQtrjqxJQ0JXt0xKzY28Fe8XTo
 veb48g0Qxn1ML40QfooIQ5fKhxU/fsKCZ3gMmNXmZcn+RSycLQXaQDHAkQ2sCq/zFMO3
 P2/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998481; x=1796603281;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Gf2LM2t6OE9UlZak/T2cwBqaliPqfSoY2Aj4R88CWAs=;
 b=ayznoEByNYB4SHZq7SPODG2CUt+6eT5C0Iz4Sd2y7/qWOjjyqvdJqPxAQAPa2zSDdY
 WNA8iLdIS+SMNavhhT8DJ011hER8GuSXUACR6bxKa3kfJvkTynlYTppNB9mGD4xU2Bbx
 79HGZG1loUY1hSvhCTAwgsWU+04I2kOjotvzUF2DNDHHpz9VUJkxpGI9UV1EGxcts5zD
 AbzS01hRjS3uXHKXZhAjI9MfycZS1ahy4yoB0EetvGHgjdUlfHBmffcwT2pWwCgi7PKJ
 fYhA7Vc6O1/OoLY6+vt9DyLRN7JOIP4ZEaWfAWygubLu5YSfYme2NtLbWWyIwKTL6qA+
 9IKw==
X-Gm-Message-State: APuU4Z/UzvnnbuS9AXrFd8wFwasz+ggmH3NgY/y/4fjrvSYQZLbdNvXY
 IviH/MDAHs9OBPBDTNIMYkwg1x5Su6itMZ7UqcFShztvkhC9txb7zoJWe/0el0OS+AkhzNBCOH8
 xudWEiYw=
X-Gm-Gg: AZFdTZe9yHixe0981pPXx5pCPd+Um1AqCl6GJ1XggYGHf7yyFN7ZJQ7UHuB3rGdfQ/t
 VlJLPACEEoflB0dAf3oc2nZCSwQkLJFaE06yCe7EATQLuTr1IgOqhDwPJGlTBLIMgcGAQQ0WMIy
 LhndbWuN88UhnAs+ihTPAvV+sMES6r4QT/qEeJccSWke9wCZ6XhVX793W8gSbRGvPSc3Y+ojCu9
 JJm3MJZ4J1iQSy1OAM6hztdUA0MYbv5Jz8FeoMkj4u77ZK+YXZJNUQ+/xL54OiCMIB3C1GKFStv
 abP2lkHqCvLE0Bi3LBQGMZpCCs0MXQ+ncTrm9hKYIDRmLn7kx4x5hmFtL6s6D4ZlQdw8cDBlOLg
 7PLR1SEDrwRbG+t38N3ddpZfo7dBL765Ro5XZndrR9sS0Nb/4dMlU2T8OkeOA0lU8ootPc4ZwUd
 OnQG8i1TVteUnOMxdqbwsAlSVkRFKdSfIurAmuam4mLJ17TsoLOeHZ4pZygrSeSRUnNyvwGYhP3
 x8BbcaRSDiJPk8WgIITo3XRAdrer4418ggKZ8XUiKWzH73d36nqat4yMqgLj2CVZijJNvH5RnSE
 lo0AlfbhGGgEywpk2YdhrE4w7Clmek/+3MmBbOus1yqqsvqxQjLDskSOX2/Ar8nneOMq
X-Received: by 2002:a17:90b:4406:b0:3ac:36c7:c144 with SMTP id
 98e67ed59e1d1-3b41c93cbfdmr21143710a91.28.1795998480748; 
 Sun, 29 Nov 2026 16:28:00 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.27.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:00 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 04/37] eal: silence unreachable code in version string
Date: Sun, 29 Nov 2026 16:26:49 -0800
Message-ID: <20261130002752.2342213-5-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130002752.2342213-1-stephen@networkplumber.org>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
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

rte_version() used "strlen(RTE_VER_SUFFIX) == 0" to detect an empty
suffix. Clang evaluates strlen of a constant string at compile time
and then reports the other branch as unreachable code.

Use sizeof instead, which clang treats as a configuration value and
does not warn about. Note that sizeof of a string literal includes
the NUL terminator, so the empty string is sizeof 1 rather than 0.

Also fix the indentation of the else.

Bugzilla ID: 2135

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/eal/common/rte_version.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/lib/eal/common/rte_version.c b/lib/eal/common/rte_version.c
index 627b89d4a8..864d0cfdc5 100644
--- a/lib/eal/common/rte_version.c
+++ b/lib/eal/common/rte_version.c
@@ -36,14 +36,15 @@ rte_version(void)
 	static char version[32];
 	if (version[0] != 0)
 		return version;
-	if (strlen(RTE_VER_SUFFIX) == 0)
+
+	if (sizeof(RTE_VER_SUFFIX) == 1)	/* empty string */
 		snprintf(version, sizeof(version), "%s %d.%02d.%d",
 				RTE_VER_PREFIX,
 				RTE_VER_YEAR,
 				RTE_VER_MONTH,
 				RTE_VER_MINOR);
-		else
-			snprintf(version, sizeof(version), "%s %d.%02d.%d%s%d",
+	else
+		snprintf(version, sizeof(version), "%s %d.%02d.%d%s%d",
 				RTE_VER_PREFIX,
 				RTE_VER_YEAR,
 				RTE_VER_MONTH,
-- 
2.53.0

