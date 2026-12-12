Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E15606A330
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDsqMWe9
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E91B4401A2;
	Mon, 14 Dec 2026 14:52:39 +0100 (CET)
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
 by mails.dpdk.org (Postfix) with ESMTPS id 6F953402A2
 for <dev@dpdk.org>; Sat, 12 Dec 2026 01:38:06 +0100 (CET)
Received: by mail-pj2-f4.google.com with SMTP id
 d9443c01a7336-2f066a193bbso15038935ad.0
 for <dev@dpdk.org>; Fri, 11 Dec 2026 16:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797035885; x=1797640685; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HeudQUIGicpybf/uqX3wKjmZa2za5C5SoHznufMImFI=;
 b=IDsqMWe91zDZtEaiM8HLt/GGEKejsrxTZfPZJlFOa77zkqt1UBKsSVvd0w6qIr1FRW
 CBHR3TjLxCuEXBnw55IMH9JmBSPu7srBFElsGdSVT1USOyoHsxE5u3pjxxxACYiIReYe
 4OP0FXFUsXc89xQ3qOi9GPGo9P3t2PNCr5eM94N6Gsz1cNq/BLn8EOMK55zgJfePhJJJ
 XS6lAB84y22I+TWkxA4Z0VQf0Gk+W6zNt5wRjbNByR8d7euPXwO9gzWIGEly6PN6ncno
 m8afDvFRcNCY+QiazY03MuQDUqpbOOkamMWf9ULdmpD1BiYioBkHSmLp3MiSbYGLt8V8
 s0ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797035885; x=1797640685;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HeudQUIGicpybf/uqX3wKjmZa2za5C5SoHznufMImFI=;
 b=W8O473BsySwrS9QeeDIDi//g20C7C3JE+RyeR2XnnXIh3DBj//RQKsM/lwKmeL6ebl
 +mKpeM49Cp8c8CGQ1qrJezmuDsf1jK57f4Z1+dyOYfyn+/YLfxVOXnIPMbOuRNaR6Bww
 RuHhQzFQVgoOF36ruw82ZRbsuwyI+E8GCyt6o8zZCRjmcApsHDQFZZ2k3qgQMROEcbpX
 EhY3ecIUbGymMP6PzuV+X8H6+zFwtuOujgeiw0qUObMbXQKdRcaw3436ks6PFksrFE2k
 PIxQVqdeeFKZ2jnQFiBFg1mgn244/SbVYWVcErBzdxk0OB92MvDLVjNrOpu0H3Mi7fJ0
 ZyyA==
X-Gm-Message-State: AB4q+uGH4onLf79vO4Og0McmBXQZfXN/vPPd6JUnjbJXUrnnDY3zRtPD
 3Lc1BD3m0zV+iYOtazH25RhUVvFPpk4HrBWvsWZIwtfJp+pthNEdrRyAI5IJqzHri/ftcQ==
X-Gm-Gg: AZFdTZcFGlms6n70fD8ezRbCdNPPaqKJmUsNuQBO+xp29BA/EyXUB9xJT3PYL/BQoWx
 53wRbXTmi9BbMl4WoixLp81mgmKi+6fw8mpCa0P677n6zXbC+AIfzNbma13h3IHAt3mKPBwTtai
 FISn5UlfNkjrx0gbMQ0eWE4Sf1jKsi68ixwiEbD2pG4a3SDy9+yglJkqnzvJfQuWk4DBDZxCQ9T
 HNNo8YW7vO0JFyuv2cc/HItkD4UvM/7rDjZMW8KE1U55buH4LShw+J1qHk7Cs8l9SaV9fFgS9Mm
 CPQDlycs8BHd034tsxLZ16NrHF3BeEfyMMmHmFlyVqwOPkrMKfFPdZVchWGqJJl7id5HuJjdfQb
 C6njX047tCccJL2u1W/Idn4M1s7V6gYxPk4Mn7nGPTAKMiQtEvc+kFGgY0qWzT87qnujyyBCOJu
 2518XlxZpOvdhz2BrBcbYBloFU7gVTlm7vjzd5KCCktz3BcWbY1LIsg4u+4Zytp0rBMuE5rQXkT
 gnMx/h80EuLF1em+NbDD1lKZ/u8rDZmvC2+BFw0VSD89V0eIIxzLL/fyUgJKXNDZUqi4RCSFoU4
 bn8x8hwefnmocH2arx9pKOTy6PrrfH+shUHQshVOH7AHG3owin/dspXuo5hK88mzQorUvrY7cmQ
 =
X-Received: by 2002:a17:903:1b06:b0:2f1:3a0e:e66a with SMTP id
 d9443c01a7336-2f49f597afdmr2131325ad.61.1797035884639; 
 Fri, 11 Dec 2026 16:38:04 -0800 (PST)
Received: from LAPTOP-H6E44CS6 ([2409:8900:1b94:a5e2:31ba:ed9a:842f:1854])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d9ad6a0sm28025195ad.63.2026.12.11.16.38.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 16:38:04 -0800 (PST)
From: Yang Xiaoliang <xiaoliangyang69@gmail.com>
To: dev@dpdk.org
Cc: cristian.dumitrescu@intel.com,
	stable@dpdk.org
Subject: [PATCH v2] meter: fix typo in trTCM params comment
Date: Sat, 12 Dec 2026 08:37:15 +0800
Message-ID: <20261212003715.262-1-xiaoliangyang69@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 14:52:31 +0100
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

The trTCM comment refers to EBS, but struct rte_meter_trtcm_params has
no EBS field: its peak burst size field is PBS. Also use "and" instead
of "or", matching rte_meter_trtcm_profile_config() which rejects zero
CBS and PBS.

Fixes: e6541fdec8 ("meter: initial import")
Cc: stable@dpdk.org

Signed-off-by: Yang Xiaoliang <xiaoliangyang69@gmail.com>
---
v2: resend unchanged. The v1 mail was line-wrapped by the mail client,
so the diff context was corrupted and the patch failed to apply
(pw173417). Added the missing Fixes: and Cc: stable tags.

 lib/meter/rte_meter.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/meter/rte_meter.h b/lib/meter/rte_meter.h
index ab2380c154..7bd728c609 100644
--- a/lib/meter/rte_meter.h
+++ b/lib/meter/rte_meter.h
@@ -46,7 +46,7 @@ struct rte_meter_srtcm_params {
 
 /** trTCM parameters per metered traffic flow. The CIR, PIR, CBS and PBS parameters
 only count bytes of IP packets and do not include link specific headers. PIR has to
-be greater than or equal to CIR. Both CBS or EBS have to be greater than zero. */
+be greater than or equal to CIR. Both CBS and PBS have to be greater than zero. */
 struct rte_meter_trtcm_params {
 	uint64_t cir; /**< Committed Information Rate (CIR). Measured in bytes per second. */
 	uint64_t pir; /**< Peak Information Rate (PIR). Measured in bytes per second. */
-- 
2.55.0.windows.5

