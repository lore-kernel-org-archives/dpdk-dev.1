Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00BB606A322
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 23:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iol.unh.edu header.i=@iol.unh.edu header.a=rsa-sha256 header.s=unh-iol header.b=T1yaWM19
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0FA6A402A7;
	Thu,  3 Dec 2026 00:01:42 +0100 (CET)
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com
 [209.85.222.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 7590B4028B
 for <dev@dpdk.org>; Thu,  3 Dec 2026 00:01:40 +0100 (CET)
Received: by mail-qk1-f179.google.com with SMTP id
 af79cd13be357-93f269e335eso1546380385a.3
 for <dev@dpdk.org>; Wed, 02 Dec 2026 15:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=iol.unh.edu; s=unh-iol; t=1796252499; x=1796857299; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hRZ2aw39oe4nuL34YAraZD7Fmv9z90u65mt7rQoQ6ms=;
 b=T1yaWM19zaIIGZigAZzMocqI4Fkb5hNqrVtZQKChBqIFYFgbQyohlsRRH8SFJrdfez
 lyjr34MBdvSq9biovW8/6jlfXrif2Pra7XkjGjXds4bpfk8pnXsv3pTKGrKKJHiHkQcm
 Y9V77wsUw0bBUZRnK10eY3YSDGQH0MAr59pTY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796252499; x=1796857299;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hRZ2aw39oe4nuL34YAraZD7Fmv9z90u65mt7rQoQ6ms=;
 b=HYGKvlTphyWZL4S2edTgl5VbrfHGhipdAnC58D0z7KNUMv3yUHeC978CpIMtyoO5FL
 g3rLrfG25qEiUlIE1VJ+G6W/vGIwcA7XHsSOLu1PRAoB0IvW3/2pNwi9hxQ+61C9s2Ng
 M1NXI8KOXG1SwSwDR2z5pyFKSS0+J1h4RQixI6pDFEUtvqyM4olbH50/APgFOoUfAlMp
 JpURSWqvF/dODwWdtVWIVS13sw6T0Kl9mfSk1e6XUJJrqUxc8hs8GqE0Pb3bBHk6pQkB
 oEWhSF0KQn67bjDJh//95zNLEqniJeA495wY/kIbChk6AcF4eCMX7gpPoMRKbqXsi1d4
 blVw==
X-Gm-Message-State: APuU4Z+vPlgTWzxODN84kr8J+U5CWiY3xzCiGLSSpwkcaXeJsQYIMwQ8
 8fs+sJyGDp8uvREUx4RyI5apwpquZEUazopRNFMSoE/jf6KPuLjuaE+MraTRHMH3MzK1HehvXTV
 sQNYUhSEOikx/nTG7c9GddpXanDSp0vgNQmdpgXeekbcy6BEvqtDh//0d57sV3ebfBnhJyoznpG
 MNaPex99cXE6tp+q/PBEDBtzH309Y=
X-Gm-Gg: AZFdTZe848SPWh3RhAhO7IedqjeMxtWFQSz9DHcFHKh3XT1K/UAru3SfnF99e5qFDaz
 J487eHsWNa5ZAhueaEp3xQity0nvaPNcVkT6130osPpWbh4J3X7wN1bl1TGRXGJEKTx8gb0s+t4
 Tbq6HYmBgAolIgkdXmJBBs3mpHG9Z//h246EmORsURpUK1vCyg7DCHl6uj3dPUSuJ84uPiFZ5dN
 IUMwboevEWzlF4OtwBoTqILLegYiTH836m0Pa0lG/G3biwhgPN89YlJgv38o8YSD1luWCOSHRHq
 1b1Cs88/6F1w3073NgXJbUBQ95M0OSTFoEK82VCD+epWBdQeh81LUqBwezf+QtuSAd2A5+H23kG
 +ZNIuQPKlKvy/efVxHi+wG8qMBXuP/4iWzB0yVMAZOZF9mTZzkN+e+r0GZ0wylc64tZ6cT+E6bc
 i3D2v89UCLgoemP9KZofUZhA3Rr3wei651dtb2h87YLpUzuAYO3u0WgAxIt2WhVY+XRVjxUuhZc
 DhRPlNmAmC9VfZbCO089+Ej635EPw82krntmBDUWnoQs8fc/8Si7HWj5NqxqeE2TJ9GGmQ6Dq2J
 ZpAdSEpoRLXHemkejYdlaym4pG0/5eTDTXXgaG6R4pUi5GC4MamDKSzDjy21EyAiGiIZKYFNz/A
 Qxi4t
X-Received: by 2002:a05:620a:f0e:b0:949:a03c:a6fe with SMTP id
 af79cd13be357-949bab1a6f2mr7900102985a.61.1796252499121; 
 Wed, 02 Dec 2026 15:01:39 -0800 (PST)
Received: from syn-2603-7083-bf01-19bf-0000-0000-0000-1a64.res6.spectrum.com
 ([2606:4100:3880:1257::1039]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-949bb3f5c31sm3216990485a.30.2026.12.02.15.01.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:01:38 -0800 (PST)
From: Andrew Bailey <abailey@iol.unh.edu>
To: dev@dpdk.org,
	luca.vizzarro@arm.com,
	patrickrobb1997@gmail.com
Cc: knimoji@iol.unh.edu, dladd@iol.unh.edu, Andrew Bailey <abailey@iol.unh.edu>
Subject: [PATCH v2] dts: add missing rss offload flag
Date: Wed,  2 Dec 2026 18:01:27 -0500
Message-ID: <20261202230127.78137-1-abailey@iol.unh.edu>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201185153.27801-1-abailey@iol.unh.edu>
References: <20261201185153.27801-1-abailey@iol.unh.edu>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, running DTS can crash when testpmd reports ib-bth offload
flag. This commit adds this flag to prevent this crash.

Bugzilla-ID: 2165
Fixes: 3c6f2b5f8dff ("dts: add RSS functions to testpmd shell")
Signed-off-by: Andrew Bailey <abailey@iol.unh.edu>
---

v2:
 * added fixes tag for the commit this change addresses.
---
 dts/api/testpmd/types.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/dts/api/testpmd/types.py b/dts/api/testpmd/types.py
index 7f8f449941..7e9d540b66 100644
--- a/dts/api/testpmd/types.py
+++ b/dts/api/testpmd/types.py
@@ -166,6 +166,8 @@ class RSSOffloadTypesFlag(Flag):
     #:
     esp = auto()
     #:
+    ib_bth = auto()
+    #:
     ah = auto()
     #:
     l2tpv3 = auto()
--
2.56.0

