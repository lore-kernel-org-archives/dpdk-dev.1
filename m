Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80787606A327
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p4/64An4
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 483D940E22;
	Mon, 30 Nov 2026 22:52:42 +0100 (CET)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 8BDF540A73
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:25 +0100 (CET)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8b904d10882so4549245b3a.0
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075544;
 x=1796680344; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DOer12glCHU91aEJSE2DekLofJnQ7q6h5nqCH5eW0VQ=;
 b=p4/64An4reLjZGK6JGQVOHS310C8UoX4Uui33cIDTI6Pj7S03FFuSvOLz9NsJxm9WZ
 lQ1ZgJzIZlkbngqDH/vF9rYXKvEMGt4bP7OMSNKpPw5mtLMGz4XM4w/LpTq1OQd9sLfT
 8oY0y9arB1B6NiPWRo+16KcY+/CqGnrmH5ss4xRYk3oUPu/E3PVl/n1Er+N58Iwr6063
 YbK5tJUdcA2G7X6mk1ezjyi4BM/GGR1bogj5UbWb/T56bbNzITQXh/Lz7w61WHPmWv80
 fyA99q9w4PJoP2BaiblvL+iSIvUaMnrNgBCFM3e6ucmjgElhnLXMud0CMJMTwTAqEZGa
 Zs9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075544; x=1796680344;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DOer12glCHU91aEJSE2DekLofJnQ7q6h5nqCH5eW0VQ=;
 b=1zLkz3qNJnJkKHRu5lT1ePa4BiKmc1RCvbgRDSLAg5rVHOV6kAZAx/RFGye0nKnc5u
 Vr/od2zk2L+SpSNKUSQhfxo27PJ1iSBfwnoJU8FjAeGFTRc3fwxsZTVpDMsEUhBfWxYV
 DJqCNU1oEqXK06Ktv0PB8OEjWGJrLAwEg1QIwPqC7f9xplR8f+mAsNS9Gli8N5QpXjp6
 QIeokuAFAsxic0hcGN0igL6M/tqAchzBzqW0pjVHfKC6iRC6jOxG2lbWQ2+zG3fG6lbK
 jbXQlKV5ywauUnQZMG4hMn9dVGNAfqYoi7IPqOkZiQhuCQvmO9fG9xPmYzdbGrtzKFU1
 iDCQ==
X-Gm-Message-State: APuU4Z8l9oTq9HHQJqpyTYJECQo3MV/Ck+XdF/gh5cZc65+plmlnriTc
 UnO5+AA4j2RbdJcgJImdNiJhborDo15K1vIQf7xgDacG0+uS201uE+5Yt5V4sEX1JTq8udUNEg0
 vqxlajH0=
X-Gm-Gg: AZFdTZeJmlM15gK29kHMpuuPDQV9okmWCMfbJNzhtsFsZ4GoRtq1NpytQkGy2hhbE9P
 f8zG/k1UOLcxkc6dzEkh79yHchtccjzVDOH9/khzYnldFa8KvHbwB1VHYrlRmz8pbu25AvlG0sX
 NyFEC19GlgqVSQGE9D34MKNPfDbQNToYfX+wjdoVhEHGW6u5LsL8/gl9pkx9L2VpSlgQPqxLiM+
 SsvEnk9GORPemVzAONuWvP6t6vtt24OVZ+a/TzPkof5LvPMEb0F3+VpBlrbAl1qAyv6YfPaf6un
 GvJLjklxj+vpvsBPy5AZCmJ1m+qwPP/hVe9VAIMecdIfD1Iw0sQ8NMgE4y/4gL2YuOL786xf7oJ
 3IOKlApA2VbLInVY2eADTgSM0welsLh0+Kzp3js/agD/1mIiG7aOdy+Vt7CkkKSZVRkLIj0/YAx
 ZOlStqXon8Pi3gAk7wLQiSFeFCaWvjOEcwS6K+7Lx3Eh21xBM69Put8AV2wghXXwLJk0Oy/QAgf
 m01ttM8TYC3G91eCx3t6yMVdE/W4xYhg53jb0ard47EgXct/iJfHwjn7ZUlAGeyaENknY6S3B5k
 fsOPnLtchrUTb6+I6MJeMmafvaOwGDM7qBHNdl4UgPqY+PnUkkG96ZPCwMa12j9IO85hhw==
X-Received: by 2002:a05:6300:6bd2:20b0:40d:f5c0:8533 with SMTP id
 adf61e73a8af0-40df5c08656mr5217784637.68.1796075544067; 
 Mon, 30 Nov 2026 13:52:24 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:23 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v2 28/38] net/ice: disable unreachable code check for base code
Date: Mon, 30 Nov 2026 13:49:34 -0800
Message-ID: <20261130215203.886245-29-stephen@networkplumber.org>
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
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
---
 drivers/net/intel/ice/meson.build | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/intel/ice/meson.build b/drivers/net/intel/ice/meson.build
index 00077be30a..f8eb1e0015 100644
--- a/drivers/net/intel/ice/meson.build
+++ b/drivers/net/intel/ice/meson.build
@@ -76,6 +76,9 @@ base_sources = files(
         'base/ice_vf_mbx.c',
 )
 
+# base code has unreachable code
+base_cflags += no_unreachable_cflag
+
 if is_ms_compiler
     base_error_cflags = [
             '/wd4101', # unreferenced local variable
-- 
2.53.0

