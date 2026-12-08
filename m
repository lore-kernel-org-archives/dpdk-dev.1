Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D2D606A680
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Wh1Nq4xf
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A18194113C;
	Tue,  8 Dec 2026 22:22:57 +0100 (CET)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by mails.dpdk.org (Postfix) with ESMTPS id D65B840691
 for <dev@dpdk.org>; Tue,  8 Dec 2026 22:22:52 +0100 (CET)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f03f3631b2so1901645ad.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 13:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796764971;
 x=1797369771; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pjAphBa0rHLkfunMLbyiPNqR0QwmpU+0AZw6GKB4hiA=;
 b=Wh1Nq4xfT9Kcr/lgMLVpV5qnVBBt0hu0QltNlnElu2JD5k8oHSbeTy6aYIYEb2AOSQ
 dg7LCKoyteOviF+62Ov+o5KqVYxwJN78OXETyEEsTHG0U/L7zdIg6th/QnWzRaNPYqVq
 g+CTe5Gr3vgBM+Jlz+LCFxokrGAv4FqUz4xF/GjfX4SV65Rm4SR5vee3eR5Qlke2ukWY
 pthJ5hWliyToQM0zmG610Zc/k8/POLcVWMEJalgJ+MjV3CC8mOFW1DNTGHVtwtUC036N
 dCAP88wdxryb83ZWzPP3fTtDPyXiPYtJBlxz/DraGGp4PifH1w+AUtYh2uoF0HOikuEf
 DB+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764971; x=1797369771;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pjAphBa0rHLkfunMLbyiPNqR0QwmpU+0AZw6GKB4hiA=;
 b=gE61409kvQWq+jq7HWDZrQk9IJ5fQ1u/XIpSj0p+196NBQgz/Z9KySlFtxx1h5xKMI
 vIuMD2dgxYVq9vf8sz64wCvpMmCz+lCXIFfp9UX4WyKY7Kj9BDY9G1niQ6XYIPhsfjHa
 iFIOQZY113MZl8PIDkZcBc/mBxAW+DTe1h7Z019wq1VsIz1IqL2Lt+ql9LHlowmf953+
 3GHabD8GIydGAzsvphe7q75Swzihuc9AIlkBhFf0Dny0ndRhGaMlaYHbnH3cHEymm49M
 84vwZfBN8sc42jwvjYE1dflQ5cJbfEeOTzIJEgwPSopmTyg00ts1djcPaTQq1uZ4MJvu
 LEuQ==
X-Gm-Message-State: AB4q+uGZjgGil72vv7p88ZmO7gwcNbnERObe6RGFrhLzCbSNnulauW+T
 NB8juymCAnlr445q6kmKosYp4LvW+H+nxcwmwTv7GCb8vjc9E66D0nepgrCDl90/DIlG2Nq/I9D
 QBU7RuWY=
X-Gm-Gg: AZFdTZeFfXb+L0aZEs97w5ylRcUH/XPACYN+l0l6G9JWNQqpiJQxTAGFSOL+dXbByU3
 jdn9D6/2lK99HrKb7H/jJz4QgE/weTR9toP9zqgcGN2UD8FwEXHoI06oBHPa7V3zTeDGq5gNKb9
 slJxXf+vHhDQEm4QPFrAgM0c17mEOI3e3erYYurhrCwmUckvQWPd+7XyY5mKdQnvHfLqahTcjwk
 M+E8Hgm/Z/S6LExHqpRbylvifQuz9h4m2awFvBwdGVf7Y+3i48jX7ad5ltHcC7C7ZwZ0NpwDSn+
 aTm5OhM9tAfQO1zob4W2VzWUgZG0jZKSwn8oYOAyukeaYUe1oaqLE3++rr5fUOARF8NVF4SKQJZ
 vwe1vWBi7R4f3vbpvHL/8jSU/P2N8rL902+2W3+E3rS+c/qMuNh4pglEMYd2rI3GM22Xhfta+Be
 GpAY6I1IU3QMWAsQYZ5SDH33AySRxAQT3cjkQJ40pORPcUS0C14O97iPxyJCd8sP6Yl9W509D7R
 vKWjBNpwBqAmNhNr4Fnu8a4VwOuOrBLpdNqflPmXAVXOzbsmpPDRrbpuL8SMUryprOWoux+F0eL
 wtZV5k7QHzFeot/YagGItuGjMQP1M5wzY0nhxmnH/mRg+AXIs2TMD8wIK4OieCDaEO3R
X-Received: by 2002:a17:90b:562f:b0:3ac:17c:6e89 with SMTP id
 98e67ed59e1d1-3b86f596ff6mr832733a91.19.1796764971349; 
 Tue, 08 Dec 2026 13:22:51 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bdc7fd9sm5953864a91.12.2026.12.08.13.22.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:22:50 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Bruce Richardson <bruce.richardson@intel.com>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH 3/6] argparse: reject empty numeric argument
Date: Tue,  8 Dec 2026 13:22:09 -0800
Message-ID: <20261208212246.946406-4-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208212246.946406-1-stephen@networkplumber.org>
References: <20261208212246.946406-1-stephen@networkplumber.org>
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

strtol() and strtoul() return zero and leave errno clear when handed a
string with no digits, and set the end pointer back to the start of the
input. The parsers only test whether the end pointer is at a nul, which
it is, so "--count=" was accepted and taken as zero.

Check that the conversion consumed something, as the end pointer being
unmoved is the only way the C library reports that it found no digits.
This also rejects an all whitespace value, which strtoul() skips over
before finding nothing.

Fixes: 31ed9f9f43bb ("argparse: parse parameters")
Fixes: 5357c248c960 ("argparse: parse unsigned integers")
Cc: stable@dpdk.org

Reported-by: Bruce Richardson <bruce.richardson@intel.com>
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/argparse/rte_argparse.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/argparse/rte_argparse.c b/lib/argparse/rte_argparse.c
index c6c0eecc9b..a13a2460fb 100644
--- a/lib/argparse/rte_argparse.c
+++ b/lib/argparse/rte_argparse.c
@@ -417,7 +417,7 @@ parse_arg_int(const struct rte_argparse_arg *arg, const char *value)
 		return -EINVAL;
 	}
 
-	if (s[0] != '\0') {
+	if (s == value || s[0] != '\0') {
 		ARGPARSE_LOG(ERR, "argument %s expect an integer value!", arg->name_long);
 		return -EINVAL;
 	}
@@ -445,7 +445,7 @@ parse_arg_u8(const struct rte_argparse_arg *arg, const char *value)
 		return -EINVAL;
 	}
 
-	if (s[0] != '\0') {
+	if (s == value || s[0] != '\0') {
 		ARGPARSE_LOG(ERR, "argument %s expect an uint8 value!", arg->name_long);
 		return -EINVAL;
 	}
@@ -473,7 +473,7 @@ parse_arg_u16(const struct rte_argparse_arg *arg, const char *value)
 		return -EINVAL;
 	}
 
-	if (s[0] != '\0') {
+	if (s == value || s[0] != '\0') {
 		ARGPARSE_LOG(ERR, "argument %s expect an uint16 value!", arg->name_long);
 		return -EINVAL;
 	}
@@ -501,7 +501,7 @@ parse_arg_u32(const struct rte_argparse_arg *arg, const char *value)
 		return -EINVAL;
 	}
 
-	if (s[0] != '\0') {
+	if (s == value || s[0] != '\0') {
 		ARGPARSE_LOG(ERR, "argument %s expect an uint32 value!", arg->name_long);
 		return -EINVAL;
 	}
@@ -529,7 +529,7 @@ parse_arg_u64(const struct rte_argparse_arg *arg, const char *value)
 		return -EINVAL;
 	}
 
-	if (s[0] != '\0') {
+	if (s == value || s[0] != '\0') {
 		ARGPARSE_LOG(ERR, "argument %s expect an uint64 value!", arg->name_long);
 		return -EINVAL;
 	}
-- 
2.53.0

