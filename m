Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E42606A689
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M3CYXOvu
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7C70E4067B;
	Tue,  8 Dec 2026 22:22:52 +0100 (CET)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by mails.dpdk.org (Postfix) with ESMTPS id 38E5E4028B
 for <dev@dpdk.org>; Tue,  8 Dec 2026 22:22:51 +0100 (CET)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b41e5a1719so116561a91.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 13:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796764970;
 x=1797369770; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7PmBi01b0N2J29FFFWFv+eSduYLSZDMMar5SyC3Z0lI=;
 b=M3CYXOvuYnaZNB3N1YNVfzCT8yIzOXwP5OEM8fZbzW5QHgaTBvlF0e4zAZknvTwgj1
 2MeAGTKhyKiLD8nWYxXC0yEmDLYIgl9zh9IENsVlvAFHpXX6QE2PE5Wf8icfgrtIQAGE
 nUzW5f8MsZFO5TX4awQpcVZOA/9eCg3nGwOlqPIo2sx66xDiFeRyIBPUkNgLlw8ZBmM0
 wWOfP69w522PPc4qYkwxTIxa/lQo7qC+4vehPicFr0zIAjfTi4g2Rgi91nQzTvb44Cdi
 3W383uwIYFQ8S12VEIRjeqluLMrBeHLOYUzO8l2fGd5pwc0F0eHtMe2HP6mwBgJovZCr
 QdrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764970; x=1797369770;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7PmBi01b0N2J29FFFWFv+eSduYLSZDMMar5SyC3Z0lI=;
 b=FZMC1Kg3Bz0gElhUTKVizn3HPJ51atFuQeZnKA5jhZhJjVJOQmS2TcOCLsXzMIvr6T
 8UrgeSxFBn7fqmfOzkCp+tAlsi25C9v7F10oyNPanN7ULouyHrs35/eSbsEZPCoAuG0o
 OnS/jJT6/X+ZMyyeFcxzmK6TtBwF4/YD275zJmusDcU9xnghcriQX5mv5uf6NP95qjqY
 riXCNzn3m1hCqG35AkiVSIM1+IzKSmf9TljbWfR1rKH9bnChMXbaO++f2JGqS0PfJ9y8
 gCpwV00uw+jnsF94SXLfSKkQ/sHUE1K3Bds+tzYS6Ju9ayODQk/zPiDoktxFUjwgagTn
 x22Q==
X-Gm-Message-State: AB4q+uEFnyDTJ/kINgLBmC2pzrnEhfRsxXMBa7pexrW2Lri4nfasd9Ig
 LWk29RuYQpsmiXD5pb3LciL44voi9YIQAtnWkgaxaDAnixkqKXTyx7KNCbakcQYdJXFguRK52AX
 UGokLIYI=
X-Gm-Gg: AZFdTZci+EXFwxFmfjauf6QX0MFc433kyhthJeSvMWb9mpeH/BbSlzhyDIKK3GjaI5/
 iOjvhOIyByvofJt81ssNjhpDx6xTAsueFhOyNcnJfSvq4x079M0zsDLs+pjeajHKvpMvLH0nBtx
 ihQxv6tE+J1NFqweexnlHwNs+tP9pBZLlAn8KWXOc+QyU+XEk+c2qw4+TDw8a8WO8QI4gzfesUk
 4zTZuwZ0w9fm77rGPl0ixWyvKKwpZQAciN5xANM6lVh1HiJjRIExqt+A+adwxVh85jBBYKi8PVO
 /keawGZWFKseM4miBh4XXH4YFpHN9jMkqdrwQoT4mrjLb5iVGensqIF6u31DaZU0b/4GyHqhHQ0
 DHUFBnHQWkEHOzgdZ5wBJTuV6ih85S2v7gIIHW1KG0quLG/NaohIQvFod2DGk1K3HDghwZRexxh
 cOD5RZF06EHyJybGQ5U0LSjihYPPF/ErOoeF0eRJ08pOpUZuX4Jd8lL2iqeY0xSsROF4tfQfElm
 OlEMGATBLeSpHi6G/Sn7iYRdMRH9k+WlGpu5JWfZsNg4qscuZ8oASfhXeGoQuzYLcrF4Q2oytLJ
 wdMniwU6kyeu1n4zhD8YLCL3RDoIbKkynlp0qqMGsrlZOzT6MrOGCcB2XaXxhTptCVffvg==
X-Received: by 2002:a17:90b:5886:b0:3b3:fe22:2739 with SMTP id
 98e67ed59e1d1-3b86f52fd95mr778543a91.54.1796764969718; 
 Tue, 08 Dec 2026 13:22:49 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bdc7fd9sm5953864a91.12.2026.12.08.13.22.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:22:49 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Bruce Richardson <bruce.richardson@intel.com>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH 1/6] argparse: fix 64-bit argument truncation on LLP64
Date: Tue,  8 Dec 2026 13:22:07 -0800
Message-ID: <20261208212246.946406-2-stephen@networkplumber.org>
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

parse_arg_u64() declares the holding variable as unsigned long but
assigns it from strtoull(). On LP64 both are 64 bits, so the value
survives. On LLP64, where unsigned long is 32 bits, any value above
UINT32_MAX is truncated before it reaches val_saver, and the ERANGE
check cannot see it because strtoull() did not overflow.

Declare the variable as unsigned long long to match the conversion.

Fixes: 5357c248c960 ("argparse: parse unsigned integers")
Cc: stable@dpdk.org

Reported-by: Bruce Richardson <bruce.richardson@intel.com>
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/argparse/rte_argparse.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/argparse/rte_argparse.c b/lib/argparse/rte_argparse.c
index 88c3e7740c..7a038a0b1d 100644
--- a/lib/argparse/rte_argparse.c
+++ b/lib/argparse/rte_argparse.c
@@ -510,7 +510,7 @@ parse_arg_u32(const struct rte_argparse_arg *arg, const char *value)
 static int
 parse_arg_u64(const struct rte_argparse_arg *arg, const char *value)
 {
-	unsigned long val;
+	unsigned long long val;
 	char *s = NULL;
 
 	if (value == NULL) {
-- 
2.53.0

