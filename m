Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8215B606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:22:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z3Uj9nr/
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D4F5E40240;
	Tue, 15 Dec 2026 11:20:43 +0100 (CET)
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
 by mails.dpdk.org (Postfix) with ESMTPS id 8B479400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 02:54:35 +0100 (CET)
Received: by mail-pj2-f4.google.com with SMTP id
 d9443c01a7336-2f066a193bbso2334725ad.0
 for <dev@dpdk.org>; Mon, 14 Dec 2026 17:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797299674; x=1797904474; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/oTlwQ8VZOOPP2TU1LtJlFxZVWoDJCsrXbd06klBd1E=;
 b=z3Uj9nr/PiOOvISDqe+DoR4GJC0nGZRPxpaOtv1huikiRCVw4lvg64inqvq235PxA8
 NcuW4OOsuo7ZeyEyM/vF9MeRfIlUO3N5ZhqSSVnDSXqfsMabBA7kZRvGefPj1lcw1jHZ
 t6HfZB9oc1/9P0EESgCyqtfDT/CCrsYmMjGksQq2Q08Bo6rBeS0LvOeXJih1M/hZ0hm9
 IJlHWWfDutIgZBeLliBxnym8fD2Kp8sOMst+GfuKzH96YoaQa4BLIdTw126z4bGqWxTH
 TGx4JJy3PlUBM5wwWUVnYukb6dwadI7NdMAbst4tNttxIVA0aEMwTe1R4LMyMNk+UfWJ
 4fFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797299674; x=1797904474;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/oTlwQ8VZOOPP2TU1LtJlFxZVWoDJCsrXbd06klBd1E=;
 b=bgOsCGVWnJWOAP5LHvRoW/YIJM+FWU2sOi7oEdxXp5k2B2QNW7Z8XUjJkRbp1qPF8A
 OTsjPFmBw9zd0CEcTj2ukUehKNZz3CTvti2MM5T2OtuWtG3lXgw1WCUt869dZ2x94DVo
 T0PAskK0d5cD/8npVUpcIRjDSs6JiVncXjloq4OkyModu0LCXxZppg8Toj43AitVmuEu
 vULPIcsabAVsb/iLcZhrIYGkMKhLpjQ1/y4PsE3zN74Q9jGeL4hv7FRnBNJWcwC00iwx
 5fXo7l0cj62+rZ3CW0FYzHrwc+pBT4pH46rceI4rNGprAcULEYWlYVNjrqQuuG/6zgPT
 qX8Q==
X-Gm-Message-State: APuU4Z+XoN0aLSsslZechJGI4HEbIJXAAI+psbhT6WUKGjIAxUNyyv5J
 beQeVeZcd6uUf3XooQbJJ7jXDXkVyyrRh0BD79P7qsMSSK+A0A01i3rx
X-Gm-Gg: AZFdTZfT3oZxrDOce+sIN3mvf12/q4LXdMPDc2ZIGHKdqRpZ20wkaTdvVhdbebLZcyh
 Sfo3gAB2NqdDnhUSiky+pE8yinAh0GkDoF5n/3/Rr5wDG4G7dN0kcRXUBtUmfezlyefcCt4Ck+3
 7/kjlPEGWtZGPzIOvo24PR5gvpROAv5TnXq8CGVXPvNFTTyCWJ98i8iqsSkg8Q0zn7ic3t9qzv6
 IgnW0KRdUPKu8dpAdNq1TUyamYJHDJ3Q0R/QsMupmfNZVd0DUnxb2rW5YTpHDXXBqBoNKS4sAG/
 i+7/Tni++p8Yy5YmdUIrqlDrtWcLK0IvLJgQVoYP6cey8hKjrw60cdMhHZHOs+qYVDaYj4kZkKn
 pimPmIij3TRoZCOX8t2k6Ea4r+abAWf2O0pqFytIKZDey94zIZYjoBUE1xpku9rP7xTGJ3yhB7S
 wUqlK4r1bduaBlhiLdf5FTcLrE3+OSGzIa0koBtloTcvr20kHRxeZt/d+txsnsBWoP+9oPFzk0m
 04caaFUWQkFxAT+COTkZuqQ9/LRouQ/fGj3bVOZLBPH1LETFNLnn4SLiYm3N2PQvwS91LT07gWN
 WkEDsnlD6ELfEDhkM/EoLW+6MtwHfDTxeES3UcQ8h3R5HmyjuaGUg22ETBpTtUzlRBUgys/Iotf
 TGwrWersF1KJxsHU=
X-Received: by 2002:a17:903:28c:b0:2f0:5e4a:deeb with SMTP id
 d9443c01a7336-2f5049ff613mr5617505ad.47.1797299673965; 
 Mon, 14 Dec 2026 17:54:33 -0800 (PST)
Received: from [10.10.4.101] ([111.196.132.39])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9adbdsm1991955ad.49.2026.12.14.17.54.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:54:33 -0800 (PST)
From: Mingyang Wang <sugarbliss1206@gmail.com>
To: mb@smartsharesystems.com, wathsala.vithanage@arm.com,
 bruce.richardson@intel.com, thomas@monjalon.net
Cc: dev@dpdk.org, david.marchand@redhat.com, yangxingui@huawei.com,
 fengchengwen@huawei.com, olivier.matz@6wind.com
Subject: [PATCH 4/4] config/arm: set L2 cache line size for Kunpeng 930
Date: Tue, 15 Dec 2026 09:53:39 +0800
Message-Id: <20261215015339.3359462-5-sugarbliss1206@gmail.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261215015339.3359462-1-sugarbliss1206@gmail.com>
References: <98CBD80474FA8B44BF855DF32C47DC35F65B97@smartserver.smartshare.dk>
 <20261215015339.3359462-1-sugarbliss1206@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 11:20:34 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a HiSilicon system with part number 0xd02, Linux reports 64-byte
L1D and L2 lines and 128-byte L3 lines. DPDK identifies this part as
Kunpeng 930. Set the L2 line size to 64 bytes so L1D inherits it.

Signed-off-by: Mingyang Wang <sugarbliss1206@gmail.com>
---
 config/arm/meson.build | 1 +
 1 file changed, 1 insertion(+)

diff --git a/config/arm/meson.build b/config/arm/meson.build
index 26d107e..07a3d5e 100644
--- a/config/arm/meson.build
+++ b/config/arm/meson.build
@@ -242,6 +242,7 @@ implementer_hisilicon = {
             'mcpu': 'mcpu_kunpeng930',
             'flags': [
                 ['RTE_MACHINE', '"Kunpeng 930"'],
+                ['RTE_CACHE1_LINE_SIZE', 64],
                 ['RTE_ARM_FEATURE_ATOMICS', true],
                 ['RTE_MAX_LCORE', 1280],
                 ['RTE_MAX_NUMA_NODES', 16]
-- 
2.33.0

