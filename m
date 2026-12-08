Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E6DC606A32F
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GjUo5Rnu
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2BE7F4278C;
	Tue,  8 Dec 2026 22:23:00 +0100 (CET)
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com
 [209.85.216.53])
 by mails.dpdk.org (Postfix) with ESMTPS id 3F4D84028B
 for <dev@dpdk.org>; Tue,  8 Dec 2026 22:22:55 +0100 (CET)
Received: by mail-pj1-f53.google.com with SMTP id
 98e67ed59e1d1-3b4021b572dso165658a91.2
 for <dev@dpdk.org>; Tue, 08 Dec 2026 13:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796764974;
 x=1797369774; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cIqCjRsfnyU/0zaSGM7j1JogELdvQ1XfQ3+vv5sXQG4=;
 b=GjUo5Rnu9rpdDovFukpG8js/aMuKlsF2ZVuNtyiN31t4vwIEp5qL9lAvWNTwHqNqL4
 C6fPrnQOaQLL+Hie19u5WpzUmVoz3Tg8rK6FyqAyPxeYCjLL/hg6U7JMe/pirCoHbiV5
 rhAaiF3lwcKdAhGEodx8VjnA9IvwMBdvU3/D1oVT/rAGSv94B1Y3Rt/fjrvRrM16xSZH
 Xc2Hz9NOt4RD+vWrtl9DPs12AIPcFTNGLKfOG4sj1Iax4sj1/5gAxFJXIV7WGfCoH8HM
 f1b5fOWT2CQjodVVq/VD8fz/yoXJ5bHf0aPY5ZfnbtHlkEnqFWotiRevptQtCt0R1Bex
 y7wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764974; x=1797369774;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cIqCjRsfnyU/0zaSGM7j1JogELdvQ1XfQ3+vv5sXQG4=;
 b=ioED9y6pSS9AgV/Ylxfd9SX3UjqIFwqq5e3wghcVvdCuHf8E74DKPkchEwFJv0ihqb
 hZFpMslM2ZbflSbJ6bhEehJWZbWyNHO/fzNTyxxCvA0h5mWL2Bg+zipwMtMEDQJEOLzq
 rMtABeNvhd+kfOBdbOstNPkCqh21PLeWor9PXzETPAtOHuU6hvP4goxxOt9bjbzod8xN
 6Fo44XFaM/6FuNGb4GHQ/2D96mLKCT9ZzTb4AL3MW/aQy+/T9iM1EJAyj8Nt90dobm/w
 sHD8gtdt4R+Wo37er1WFQpv5YERP4jHTyohTBb2xvpFcra2H9Jem6wfQwZQ6yizhkYGM
 +ibw==
X-Gm-Message-State: AB4q+uE9DvK3Tz+R3SM7mrERxURiWN+GUWqP/uAhEfTas9NRGhky5las
 91WVdPUwArwYhTJcNkT2L3+4rvrhun1mvkKDQAzNzGsRHbdJ1Y8iOW5wqcYpZUuZNcaiDKYQotK
 B6v/g
X-Gm-Gg: AZFdTZdwhqW1tlZVFBmk/m2qKZ2GqE6cRoW3lPnKM0y1bRh93c9pAEVeQ7/SIqXW4zU
 3XAl1yz96lJ/XlbTrMbGHpDIOOey4jvx+04/yf5v9seAU68HoH8Jm0NWzizXZgx8f6Kdk8A364i
 cx8mESsvfvb6UCuQdGxHomDGj5BNQPGHziOdv76m4NPwjwNAzD/2618Ia/OhxEeGc+vjiERb4BD
 GzITaIQedWarQYcQoevhtgtpQteq44emOvNF1esLBZB+T4+2rbFDTy+SF3aWB3KS7ABRoQUgW85
 5EGOWf3LnJs3PZrgMk3MS8sgK/Mj3hYQwlMCoaGgdhzYBQ4p8mP6EIl+qrEuXX7H0aYFSke9fye
 VMZJFazGS4UBK4362OxVMe46GgRuA37oKlptW4Rj64c8ZhgEEpxp2/+ai8URcb3TFNEsjn+jQk5
 mZjM3AqvKxMRsomVsGJo23GmKV95g/+O/PslShTNA7niHtCtQeQScC0kW+ghIEyH3VXZuzAUR/1
 OntatN9iRbTKNSePu0qSBbSN6aUQhljMb1Lj9aKNnb5Wb8YjbZZZWEFKo29sU1p3cLKDXfRnHgj
 a3JDTIJJvBXYrp0mzHfhZwyIfq9k92ckZ7XY1riRQBuFPM9KuMB3u4aKJqocuQ7sZ08u
X-Received: by 2002:a17:90b:55c7:b0:3b5:a68:297c with SMTP id
 98e67ed59e1d1-3b86f58421dmr851287a91.66.1796764973686; 
 Tue, 08 Dec 2026 13:22:53 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bdc7fd9sm5953864a91.12.2026.12.08.13.22.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:22:53 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chengwen Feng <fengchengwen@huawei.com>
Subject: [PATCH 6/6] test/argparse: add numeric parsing cases
Date: Tue,  8 Dec 2026 13:22:12 -0800
Message-ID: <20261208212246.946406-7-stephen@networkplumber.org>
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

The existing cases cover out of range and trailing garbage values. Add
the ones which were accepted when they should not have been: an empty
or blank value, a negative value for an unsigned type, and a leading
zero read as octal. Also check that a signed type still takes a
negative, that 0x and a leading plus still work, and that a rejected
int leaves the caller's variable untouched.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 app/test/test_argparse.c | 71 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/app/test/test_argparse.c b/app/test/test_argparse.c
index fdc6dd113c..41998e79f3 100644
--- a/app/test/test_argparse.c
+++ b/app/test/test_argparse.c
@@ -1076,6 +1076,76 @@ test_argparse_parse_type(void)
 	return 0;
 }
 
+static int
+test_argparse_parse_type_numeric(void)
+{
+	char *str_empty = test_strdup("");
+	char *str_blank = test_strdup("  ");
+	char *str_negative = test_strdup("-1");
+	char *str_leading_zero = test_strdup("010");
+	char *str_eight = test_strdup("08");
+	char *str_hex = test_strdup("0x10");
+	char *str_plus = test_strdup("+5");
+	char *str_int_erange = test_strdup("99999999999999999999");
+	uint64_t val_u64;
+	uint32_t val_u32;
+	uint16_t val_u16;
+	uint8_t val_u8;
+	int val_int;
+	int ret;
+
+	/* an empty or blank value has no digits and must not read as zero */
+	ret = rte_argparse_parse_type(str_empty, RTE_ARGPARSE_VALUE_TYPE_INT, &val_int);
+	TEST_ASSERT(ret != 0, "Argparse accepted an empty int value!");
+	ret = rte_argparse_parse_type(str_empty, RTE_ARGPARSE_VALUE_TYPE_U64, &val_u64);
+	TEST_ASSERT(ret != 0, "Argparse accepted an empty uint64 value!");
+	ret = rte_argparse_parse_type(str_blank, RTE_ARGPARSE_VALUE_TYPE_U32, &val_u32);
+	TEST_ASSERT(ret != 0, "Argparse accepted a blank uint32 value!");
+
+	/* a negative value must not wrap around into an unsigned type */
+	ret = rte_argparse_parse_type(str_negative, RTE_ARGPARSE_VALUE_TYPE_U8, &val_u8);
+	TEST_ASSERT(ret != 0, "Argparse accepted a negative uint8 value!");
+	ret = rte_argparse_parse_type(str_negative, RTE_ARGPARSE_VALUE_TYPE_U16, &val_u16);
+	TEST_ASSERT(ret != 0, "Argparse accepted a negative uint16 value!");
+	ret = rte_argparse_parse_type(str_negative, RTE_ARGPARSE_VALUE_TYPE_U32, &val_u32);
+	TEST_ASSERT(ret != 0, "Argparse accepted a negative uint32 value!");
+	ret = rte_argparse_parse_type(str_negative, RTE_ARGPARSE_VALUE_TYPE_U64, &val_u64);
+	TEST_ASSERT(ret != 0, "Argparse accepted a negative uint64 value!");
+
+	/* a signed type still takes a negative value */
+	ret = rte_argparse_parse_type(str_negative, RTE_ARGPARSE_VALUE_TYPE_INT, &val_int);
+	TEST_ASSERT(ret == 0, "Argparse rejected a negative int value!");
+	TEST_ASSERT(val_int == -1, "Argparse parsed -1 as %d!", val_int);
+
+	/* a leading zero is decimal, not octal */
+	val_u32 = 0;
+	ret = rte_argparse_parse_type(str_leading_zero, RTE_ARGPARSE_VALUE_TYPE_U32, &val_u32);
+	TEST_ASSERT(ret == 0, "Argparse rejected 010!");
+	TEST_ASSERT(val_u32 == 10, "Argparse parsed 010 as %u!", val_u32);
+	val_u32 = 0;
+	ret = rte_argparse_parse_type(str_eight, RTE_ARGPARSE_VALUE_TYPE_U32, &val_u32);
+	TEST_ASSERT(ret == 0, "Argparse rejected 08!");
+	TEST_ASSERT(val_u32 == 8, "Argparse parsed 08 as %u!", val_u32);
+
+	/* hexadecimal and a leading plus still work */
+	val_u32 = 0;
+	ret = rte_argparse_parse_type(str_hex, RTE_ARGPARSE_VALUE_TYPE_U32, &val_u32);
+	TEST_ASSERT(ret == 0, "Argparse rejected 0x10!");
+	TEST_ASSERT(val_u32 == 16, "Argparse parsed 0x10 as %u!", val_u32);
+	val_u32 = 0;
+	ret = rte_argparse_parse_type(str_plus, RTE_ARGPARSE_VALUE_TYPE_U32, &val_u32);
+	TEST_ASSERT(ret == 0, "Argparse rejected +5!");
+	TEST_ASSERT(val_u32 == 5, "Argparse parsed +5 as %u!", val_u32);
+
+	/* a rejected int must leave the caller's value alone */
+	val_int = 12345;
+	ret = rte_argparse_parse_type(str_int_erange, RTE_ARGPARSE_VALUE_TYPE_INT, &val_int);
+	TEST_ASSERT(ret != 0, "Argparse accepted an out of range int!");
+	TEST_ASSERT(val_int == 12345, "Argparse clobbered the value with %d!", val_int);
+
+	return 0;
+}
+
 static int
 test_argparse_ignore_non_flag_args_disabled(void)
 {
@@ -1595,6 +1665,7 @@ static struct unit_test_suite argparse_test_suite = {
 		TEST_CASE(test_argparse_pos_autosave_parse_int),
 		TEST_CASE(test_argparse_pos_callback_parse_int),
 		TEST_CASE(test_argparse_parse_type),
+		TEST_CASE(test_argparse_parse_type_numeric),
 		TEST_CASE(test_argparse_ignore_non_flag_args_disabled),
 		TEST_CASE(test_argparse_ignore_non_flag_args_basic),
 		TEST_CASE(test_argparse_ignore_non_flag_args_with_values),
-- 
2.53.0

