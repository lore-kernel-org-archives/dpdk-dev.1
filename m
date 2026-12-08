Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B893606A32F
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XLbgIHB7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C242E4028D;
	Tue,  8 Dec 2026 22:22:51 +0100 (CET)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com
 [209.85.215.170])
 by mails.dpdk.org (Postfix) with ESMTPS id B51C14028B
 for <dev@dpdk.org>; Tue,  8 Dec 2026 22:22:50 +0100 (CET)
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-cdece95eca4so75748a12.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 13:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796764969;
 x=1797369769; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=wM3Q2npfOXg6+cKvQShLjv/6ybQMv8gsUE5geEFRCxc=;
 b=XLbgIHB7ELtm7MXt/JEKFhyPu+dspmQE2WtrJSDo4BgcamINZEHzyfvVcgr8GJwp8B
 v+qp3agH0pYSwFDIvO2+gvt8XoTF8H8KzMYXKbw+r+NrDd4R6MX3OgvbP0NlYfCI5vxw
 6gLKsHLSlNbcVHnkaQZRRo5P4rDxi68x5omZhAg+CZo6RHZrZlaF4LHW9K03diyP8n8Q
 prXlsAGiAT+1NKBkpO5TOhsxKQGuq16oCJsPEQWDa5H4dbTcVNEkigvuWZEtZ7miYeKf
 1dCZ48oUS/DbouKBaXbfJ+463LYp/OGXaYE1nU1wgQvNtLB6JR+d5A+Rbf67WMg9mX32
 nhyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764969; x=1797369769;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wM3Q2npfOXg6+cKvQShLjv/6ybQMv8gsUE5geEFRCxc=;
 b=GVWDSUVSOv5XICFPjvixt6lvEixyg1R+bqwU3/SIFvmafBATaKRhXmI3/B021LSJR9
 wNN/duWl6YUufdP+xcfYLpvCpn4zcKothKI0OyLC2CLgI36ybSqr1TFgshHtTGBrqz4O
 b5IzTiHEJp+mQtCbc99Wj1IQnREfZFHhnHXrkXVnrFpdquSbROO+Hy4bwApILQ9LFOxG
 PpNMj/uAWCfJ7MBKAqt21ZFThV8aPhBoFAbe10uuoDrayznleeQqohBzBC8CeoMjtwC0
 rHyEWipGW9YwNu3ciJTZw4EA5irzhNOvsIzTmZiLxzy91emuQuz/C63uvCgnMQ40WaIZ
 qnag==
X-Gm-Message-State: AB4q+uERL/H//C5tmZ7G+e5yuCadNvk0aE14GZRrtgXKh5MxbXhgadpK
 EZ93PcmGdcs5r9Zqs6Mn7HeLR1EjfelJBKmT5guB+PwajPZuRUgrZS6kabfYqJDUOTH9NjNqDtv
 rt9SGsMs=
X-Gm-Gg: AZFdTZeRgg7l0BhrgGAG99l7y3hwQVlAbgJZ2FIg/d3PSYG3+6aMkYf45FvWwsSwmgT
 BPyspZsh2eRgZuzHuKByZaORILBRYecEYSqX6AVpM/wbTOziXLDe23/Q5bo7vNlEB05kCKKbtLR
 EhiF78y/BoX1RPW2UnsoBjUiKq4QdAzI/ljgXmOkbaNsD9kcJgU74OpTwmjmf1qON7HPU04DTeW
 3crn3EVIrub12UgN7rr/qAXYK+QBxF9F2pSiuTSqrJ91vjaMO0KYgBxL/5MoeO2+/5X1cmr2FOa
 UK4w4u9JW8RdJIFGfYRk4erkg8zAVOlq0EmuX42TNoBDYkUNJ1vPEoe8GEvMXaDtJH1YwnRLBX4
 Tal9rMCNAz5uTl/uEf7Kj9AV43+zK+b+3h3SrbOh1S7Kvm5wWDb1TNHXiAnPjyFD8jD0GHRJdg+
 2HZuzT5a8tQXF2XD2i7czvlgqWyBqQjOBPCHv9mSzD/q72jWSS4hR1kSp9+6EeGu2mqQaeQVn42
 VqFpTMUnWv8x67onWnqLuFwmvu+q2afivpvEci4Wsdr22fPyQbhhjGnXxztj0rE4r8f4F8vq7H8
 I+PbnxWQWXpUWkazhGwROaYKqtBQUr7TDvlAeW6KdNc7Ryv10w3lz001zrRoI6LEDDmH
X-Received: by 2002:a17:90b:51c3:b0:3b7:e613:3408 with SMTP id
 98e67ed59e1d1-3b86f386a52mr805634a91.4.1796764968931; 
 Tue, 08 Dec 2026 13:22:48 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b84bdc7fd9sm5953864a91.12.2026.12.08.13.22.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:22:48 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 0/6] argparse: fix numeric argument parsing
Date: Tue,  8 Dec 2026 13:22:06 -0800
Message-ID: <20261208212246.946406-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bruce Richardson noticed that the argparse numeric parsers accept input
they should reject. Looking closer, there were several problems, all from
the strto*() return and errno not being checked the way the C library
requires:

  - "--count=" and "--count=   " were accepted as zero, because
    strtol() leaves errno clear and returns zero when it finds no
    digits at all.

  - "--mask=-1" on an unsigned argument wrapped to the type maximum.
    The uint8/16/32 range tests catch the wrapped value by accident,
    but a u64 has no such test, so -1 became 18446744073709551615.

  - A rejected int value was stored through val_saver anyway, so a
    caller which seeds the variable with a default loses it. The
    unsigned parsers already got this right.

  - parse_arg_u64() held the result in an unsigned long, which
    truncates above UINT32_MAX on LLP64 targets where the ERANGE
    check cannot see it.

The octal patch is a behaviour change rather than a fix: base 0 means
a leading zero selects octal, so "010" parsed as eight and "08" was
rejected as an invalid digit. No argument in the tree is documented
as taking octal, so the base is now chosen from the prefix, matching
what the kvargs helpers do for devargs. That one is deliberately not
marked for stable; the rest are.

The final patch adds test cases for each of the inputs above, plus
checks that a negative on a signed type, a 0x prefix and a leading
plus still work.

Stephen Hemminger (6):
  argparse: fix 64-bit argument truncation on LLP64
  argparse: do not overwrite int argument on parse failure
  argparse: reject empty numeric argument
  argparse: reject negative value for unsigned argument
  argparse: do not read leading zero as octal
  test/argparse: add numeric parsing cases

 app/test/test_argparse.c    | 71 +++++++++++++++++++++++++++++++
 lib/argparse/rte_argparse.c | 83 +++++++++++++++++++++++++++++++------
 2 files changed, 142 insertions(+), 12 deletions(-)

-- 
2.53.0

