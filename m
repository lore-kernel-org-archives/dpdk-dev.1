Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B090606A322
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 18:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzWIuBc+
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8358A40609;
	Wed,  2 Dec 2026 19:55:42 +0100 (CET)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 07BED402D1
 for <dev@dpdk.org>; Wed,  2 Dec 2026 19:55:41 +0100 (CET)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso9770434eec.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 10:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796237739; x=1796842539; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UNnY4iKO3E57aPgGMb+aEv+h3bPBobSeufyyqcEIk7g=;
 b=kzWIuBc+VT0EZzRp7OqIwMmb9psnv1MV5ugDm2kYLtxjnYqeM1A9AbnfhqMfY3zrop
 Z7r9HQuCkCqAPNP0FS+d3jgSKNidNvCmgE3/2al67yZkR9XO900xI9/qvS3osqVBL1rZ
 /dHgLzfA6vz5VgcwEeIXPQcYSHGv7DAhy9Y8ekIMYIVt6hcEIrRtufZtrNFjOgV0XsFq
 UqS/7cR/5JiDZ5E23cR1tTkUnInNck50YfxvViN+PBINj1paUq0xNnhqMcAs4S3s1Pah
 5fCdMJ7uzDgb8JuVhWEpNk7bvQM4heCALhgi/mKYZIM1PySviHMT6HFFY7pPZC8OOcF7
 3k0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796237739; x=1796842539;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UNnY4iKO3E57aPgGMb+aEv+h3bPBobSeufyyqcEIk7g=;
 b=a1anpWAZQnQb6P7c3rbbspwB0xSrxu9vw7YduVBjl46cyMU1AU4xIQQz3Vn9ZbNrCJ
 BDbbvIu11I7DsWP3es9W2lQJmWhtqFvRpqEosjxAyIRIVbFZ5KMrmNNbhf84bFmcuASV
 gefbUDEMM9CrAWKQVsfYiVpLUY2Iks9OhUTz1Qem2suyL8TuRNUITqR/9GqkxSWVP5Vh
 6c9sR6/53UZtJJ7jh4G1/MD2u9azSR/cXwzV2Ny8rc5wmEC2lQjxx/vZ4acstgm97yxF
 tMHnPKoiJz78anYZoJYgqEoMeaEMTw5eaUkxbWCHGOLtfrsYzrEPNZslJkqml5fXdcn6
 2z+A==
X-Gm-Message-State: APuU4Z8mNtI17tlW1A8ZUh45/tJoNzd+lckechdV6pPWC7qDEfwG6nUv
 terSmPCtS2BpBNVLSvAaclxL95Gt7qbpU39wH+g9y8VV4sslScehGRzHnxp7fQ==
X-Gm-Gg: AZFdTZd4DICr6NSptLMjKxGz/Tywo5+zMpWpOj7f+IumpgJTlk+7AmSR6cORQ2NLsgM
 /5zlJGZvIyaUHU15O8WjtgnD+Y3INqBLAeIue+4I1VGkJkQOiic2SeelCoGW5c+jnjRXRhTO9cP
 bfPdUSEnYP84dmO0G6FSq07u+c319+X+PfFxwMAezuMVVEAwjkc8QIFTMagOXKl8PVef30LcG0h
 KuQ5lgwP+r3rMG0mCAjcdCSeqiSGgXOWwFWvYYTxHZOASRS5atVn/E/m3zzUFwIeNcaxVCurpit
 0cak9YVBjWTKJICEnNHm7666Ysmy5+bXh/P+tsSmOKPH88nbnbcoNWkqrEjVu4pd1FosfQaGMk4
 msh2bmOFGO7nv1LvUPvRTygS5Y92C1emOUt5ZF6JQTg/wuA8zhpDqdOwrFRK2CxCpDb035G9ajx
 ecuieBh4KGQZwtGNYIl0aESgUJFAo87DrxaVGk8neH96nFUeNI6PmYf2x91wN15G2mMnaGoKVRM
 +ruiwlXw8pyTC9IqI2/YdpL/lIiMDD8OU8Th/hVPMIQxGwPz092YuXQ2LxOz387ZNaNbhHbK+9n
 qC1QD3bvFteTfj9GgdU++zpCBZymbDBVjBMsnYHQ95LvsD4yolDv7bZpPXjX5fbAwybjQbIqSNw
 h/uencPIKyyxGMebH6Lk=
X-Received: by 2002:a05:7301:2e32:b0:387:11c7:1ff0 with SMTP id
 5a478bee46e88-38711c72693mr8674199eec.15.1796237739234; 
 Wed, 02 Dec 2026 10:55:39 -0800 (PST)
Received: from mr55p01nt-relayp01.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386992b404bsm103172414eec.1.2026.12.02.10.55.38
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 10:55:38 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v3 1/2] config: detect liburing
Date: Wed,  2 Dec 2026 10:54:19 -0800
Message-ID: <20261202185420.17858-2-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202185420.17858-1-scott.k.mitch1@gmail.com>
References: <20261201223626.97745-1-scott.k.mitch1@gmail.com>
 <20261202185420.17858-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Detect liburing once and set RTE_HAS_LIBURING, as done for libpcap, so
drivers and libraries can share the check. Require version 2.4, which
provides the io_uring setup flags and helpers af_packet needs.

Suggested-by: Stephen Hemminger <stephen@networkplumber.org>
Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
---
 config/meson.build | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/config/meson.build b/config/meson.build
index bfac1cd93d..6b60971bc3 100644
--- a/config/meson.build
+++ b/config/meson.build
@@ -301,6 +301,12 @@ if (pcap_dep.found() and cc.has_header('pcap.h', dependencies: pcap_dep)
     dpdk_extra_ldflags += '-l@0@'.format(pcap_lib)
 endif
 
+# check for liburing
+iouring_dep = dependency('liburing', version: '>= 2.4', required: false, method: 'pkg-config')
+if iouring_dep.found()
+    dpdk_conf.set('RTE_HAS_LIBURING', 1)
+endif
+
 # for clang 32-bit compiles we need libatomic for 64-bit atomic ops
 if cc.get_id() == 'clang' and dpdk_conf.get('RTE_ARCH_64') == false
     atomic_dep = cc.find_library('atomic', required: true)
-- 
2.54.0 (Apple Git-157)

