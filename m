Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC496606A32A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p60oXwY9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 522EC40DD6;
	Mon, 30 Nov 2026 01:28:22 +0100 (CET)
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com
 [209.85.215.174])
 by mails.dpdk.org (Postfix) with ESMTPS id E5F1740BA3
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:16 +0100 (CET)
Received: by mail-pg1-f174.google.com with SMTP id
 41be03b00d2f7-cdb2893531bso5178817a12.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998495;
 x=1796603295; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HcOH16zjboU7Pxr6N0+RbsHZPVfAJf2wGrKffypgsO0=;
 b=p60oXwY98wW7sUAIPaitU8ey8v/zdiNG0RnN8hrv0u9p/91QWEM0sEtLef3isbKQ/E
 vZ/Hz6bXeRuxNuL14ye6mVQnAYr6cCmqtr/qdm8KlajkGIrzhaKSN0YNtvabDupOxe77
 wDtoLybOsl4AyQw15uaW2BeIfRU5uJRcddL3lcqPrQOX2zUXLFQl5WhAGUq5agHGKP7V
 /C3NVNCJS5XDnCBDNletfx+3p98FucStmNPPRTYICMhlOTUNl+nzVouqjSihLZxPlAjt
 rf1tr71e2g1eOLlqvHilRKdLayxESEsvbDOlZeIUW+s7l0oeIjgQDRn481uSyDF2BfFS
 HXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998495; x=1796603295;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HcOH16zjboU7Pxr6N0+RbsHZPVfAJf2wGrKffypgsO0=;
 b=FfeWnBe2NDX0O9XF2OxjvS/BuI+CbIiSNwkKCP0O3xTGPPkr+idm+/mQcMl8XEjE6d
 wzHKelFCNKcNRnSw9v2V+3+b255hug4JhvpctNIKOrMYRn/8Iey4o19h5qanevkvgGS+
 oRidLxKwfBpyaMrpqsLGdWdecRNejN7sLH8SokTAufwpEE6M/UYED609DaMtY4A2mR+g
 +VxZgDbZdh7BiRCaMxPKqaRt9lhZl1YaeSGB0aOJbeO4tdsnMMclct26cTO3mf3gCSbu
 JPFSh581wOGbGVIao6Y4Ps6+fF7zoEVdgKLSFa8gb0ZfKjehb0TDDJLi7Ps70q4lv0z7
 ++Hg==
X-Gm-Message-State: APuU4Z92cZrizV2JX70osTDMtWji+H5vYLcupb9vaRNd16A6ufkaKBGO
 IkvVktBPWUb5ULKjPrkZHF35EwNqGn5aNnEitC4p1uvoNTmrn6C9rH+s5CnH+nqBXcNIc230f4X
 mYBNj9ZI=
X-Gm-Gg: AZFdTZfQmuCzjcCJ40oEqf4LwbtgrNm9Wm4K/UtuIno9T5uYcw0GYnk5awLxaqB20Db
 zKi5UNTT/Z1AWpgaI/ukjC984/aAjoLDmYG9ei9PPQizAc6MiKEB8Z01LV+6/itOMOsfnKbK07V
 x2BUSy5tnTnu3Sz0t/3oo12MA2QHmoXDfSaRWg9PkSqTzj9m1ciNkKGyRN4iDBuEJAcjoRE1p9r
 B6ewHXGOSLdw1Gcfsu4sJzKhz6cXz0Fk/kk+0RHyaMYEv3JRvH92wOrHda76CdzhcDi90CHytZ4
 Y9YOux5vFcUs0uLrRKkVmKptSi57KeiT3oDNqrARDwZnzrScpdtqf/CAkAJnf6vZbhXX3vEwCrE
 VdEdO3VkVdMnx4uftSqf7ls6RoHasO54mIpzlm53p0oUHc4t2raUx2z8IW4VzR7AkhPiUPKPYRn
 b0+O8hS+knGETPzPYs4oh1iuuIZ1U3Sa7DzYO/76SecUIN9iLX6XRF2zvFOCp8RLrJT5k2HPMiO
 ZzwWGY1YwZCaf4aUt0O07F5g/61mzSUdlVUz2yG4Lr8y3Wwbiah1lKa7cMUJBkh/Alk6EGDGji2
 MB+mIP6z1/uhi2VAruY47NbZLIqDfxFBuoz5+uKsIAs4e94uIPHFcnQJud/b25+638HF2BSynV8
 GtX8jzbPTFTCnRA==
X-Received: by 2002:a17:90b:2c87:b0:3ab:f2a9:cacd with SMTP id
 98e67ed59e1d1-3b41c94df73mr33021263a91.49.1795998495316; 
 Sun, 29 Nov 2026 16:28:15 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:15 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Devendra Singh Rawat <dsinghrawat@marvell.com>,
 Alok Prasad <palok@marvell.com>
Subject: [PATCH 19/37] net/qede: disable unreachable code checks
Date: Sun, 29 Nov 2026 16:27:04 -0800
Message-ID: <20261130002752.2342213-20-stephen@networkplumber.org>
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

