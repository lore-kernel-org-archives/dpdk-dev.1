Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF2E606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 07:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QT3JCk6m
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id F2216401C4;
	Tue, 15 Dec 2026 08:41:07 +0100 (CET)
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com
 [74.125.224.139])
 by mails.dpdk.org (Postfix) with ESMTPS id 6940C401C2
 for <dev@dpdk.org>; Tue, 15 Dec 2026 08:41:06 +0100 (CET)
Received: by mail-yx2-f11.google.com with SMTP id
 956f58d0204a3-67a3f0c460cso126232d50.1
 for <dev@dpdk.org>; Mon, 14 Dec 2026 23:41:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797320465; cv=none;
 d=google.com; s=arc-20260327;
 b=d+ac3Zyuu05EynhF/dzbojIeFYllFOgUp98xbhT4zAfIj5jpz1/1AIA9InpAVpiivA
 XhNCdo2FdQX7e3XuxEL8KSKb77mULeQoEtKj4q0+VzSqu7EimLWm4dMZMhCxdzSzI5g5
 Wg9l9/123wt0YVXiu7LAvt5QlqH7S486wXOkEh4kzH4XfhTl45Q6Reh1MAiXvinIkz0P
 BVt3E9hcxiSrm7ntJ5cSjLZWbOzxQyMvNX8pXokKcI2Q5OUHZPlwYoaxPJTz2HC0c7P5
 PConRyoegeNh6T6Us+MDZxR7WdrS4oJR7zoYkMjRaEgji2lfjMBya1kfDMGFgirrAyNv
 Wf6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=/oTlwQ8VZOOPP2TU1LtJlFxZVWoDJCsrXbd06klBd1E=;
 fh=QnDFZGmLuz2+xeHimwRwPcVd/klvMmZtPy03h0lqBk4=;
 b=TCYNgtHkRAiK/dMkI5GTpHnqnBvfxuOtWNcXYYum8E8atFVUDh+d8a59RvKwMNJUAt
 3t2JWGbAw3V9gVG231wnOf++UmwSb+r0X3K6QcD5gIDrW5fPCrgv1iDvd/MuShHNWnRp
 fv6rtHrbsnprTE34YRdTgh6v5LE0qnSd//LJwD9qVjJwvioqmhQT30Di5ApHOiFem77R
 0+Sf5ONFnXQEBqPdAA7DMx9e/6Al/cv54YmC11lhfud+72WD3UdU3HfFj0MDcYrpTrx9
 cgumFpDYTgl4/ulF37DN0/xuoxMeW9qskRB85/cHMYLwbLaMyXgy8Qc6Zb4hZRfsrxgk
 9pBg==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797320465; x=1797925265; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/oTlwQ8VZOOPP2TU1LtJlFxZVWoDJCsrXbd06klBd1E=;
 b=QT3JCk6mD/YTJ+PNjWQfjFXpYrykWZA5wSaB4N4I1uRzKmak001GDs35oQakfH0xbd
 ApmN3fNUWDXOw/3G8HkmjcXihgVahAAeoHQepJozMLc+td2f7Jet9xJDzOCoWLCEvQPG
 Rwrb3/mSTTqF2Y/z6awoqV+q1923+aApR8IswxI3reB28H0pGMxWdiEzN33MiczZQpF3
 p7t8UjwBlSKU+ueJXVZXe3GNNjBVoLI6zcUwZ4kUzNQ1gpv25dVf87QHt7JVdOmyQdvB
 q92L3sXFPgrDvSoxpGTlVZW/cQtYAyYamj1a0tV4qLUjW0OR8Weha87x3Sypy287gplq
 toRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797320465; x=1797925265;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/oTlwQ8VZOOPP2TU1LtJlFxZVWoDJCsrXbd06klBd1E=;
 b=ShZhqnlb/xHeCxC0r/4p5rfmyFf23iBrzGiCX5KMO/lzwX/s6rpErCw3mfCca3V/I0
 ygz8eedumseAgfPZZDHU+F6izP5tz1fMw/MaAklB/f38gjCZUMjXr7PbAxfvS7FuCPV+
 y0kNg/FSQjQWC4CvQNU02yPxQ+FXqCLObK7b7c8OmkICkjzeY9UTCD7St4QQ2Ed5+0Ke
 Ey8eOedyNIvXyDShWNAmm85jprjqHygNsDm4hFL6MBSU2a1naQBp5BG3CHDnDCGqDzsM
 gxzNmQWcfgllEP1OWU33iPXBOe8C72phrT4HFBc9XBKCzNfmQSVUd57CFiYJrx91toMp
 aw5g==
X-Gm-Message-State: AB4q+uFLFJ+l0h/oKDGPKjqkXZl7WQ+eAfgOYK9lNk8QOyoUolE+STvo
 iGoxoFrgMT3tW9W8n73nOjSaxzkx/gwxfNWQJxtKy3m3cSIfzgYjB0gdNDHb83USunQOqiYtB4B
 AKtxHyXlGmlsITHTMTM3t+lmUQYlog/o=
X-Gm-Gg: AZFdTZegINgDHOu5DGc0t1/T1bmifQ4jeSZHJz5vHTQtJX9yc50f2435YZ3xRf714En
 DehD8nnAKdCPFzHZlIpF7DEVAPutOcNmxq653UN1pIfVJUnHnwFvikmnWc+F6g/0qV6heysQ2Sh
 i3/FncScE5pBKDG90Igi98+vWI7xbi8CkCnAeStPjPlH4SLdm4pjeGK5+jiqjxsmn3Ufm5+26ZJ
 2maaqGf0QCUmS4tJ7T1zbFY5CxWzxwgYQDL+jCjkmnfKNhDhKdTdKiW51q3ZZyzk+sSRmRRxaVv
 KDO5rgZVC+rw8bFyAsehPHyY5DJC0FsQ2VLkt4FFHqBGPzTyPwgf3u6KihQnHhHqk5RLpLOWeQx
 0eUDT1Po/6rnxUY/sFpd5Q4yxVz44u/0+6pa5RcdK7tXzTDG5HWxDlmbTMQEv6trs1qReTyJzZI
 QzPDqS3pu1CA/l
X-Received: by 2002:a05:690e:1202:b0:67d:a95a:8e1a with SMTP id
 956f58d0204a3-68067de0966mr3133884d50.71.1797320465278; Mon, 14 Dec 2026
 23:41:05 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Mon, 14 Dec 2026 23:41:04 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: sugarbliss <sugarbliss1206@gmail.com>
Date: Mon, 14 Dec 2026 23:41:04 -0800
X-Gm-Features: Aa3M54pkeXRs6SCb_A6z0VggQHJS5k4U4FF4ciFwPiSPXPy11UaoiAn090ruO08
Message-ID: <CABXoRw91gj-4iXnPiv9R6H=eH3dOjsKBgd1a5p95WCab9u93Eg@mail.gmail.com>
Subject: [PATCH 4/4] config/arm: set L2 cache line size for Kunpeng 930
To: fengchengwen@huawei.com, mb@smartsharesystems.com, 
 wathsala.vithanage@arm.com, bruce.richardson@intel.com, thomas@monjalon.net
Cc: dev@dpdk.org, david.marchand@redhat.com, olivier.matz@6wind.com
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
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
