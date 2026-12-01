Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72584606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 18:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iol.unh.edu header.i=@iol.unh.edu header.a=rsa-sha256 header.s=unh-iol header.b=V6x6poVC
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 376BB402B8;
	Tue,  1 Dec 2026 19:52:04 +0100 (CET)
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com
 [209.85.219.46])
 by mails.dpdk.org (Postfix) with ESMTPS id 512304027A
 for <dev@dpdk.org>; Tue,  1 Dec 2026 19:52:02 +0100 (CET)
Received: by mail-qv1-f46.google.com with SMTP id
 6a1803df08f44-9217800e7f3so66114746d6.0
 for <dev@dpdk.org>; Tue, 01 Dec 2026 10:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=iol.unh.edu; s=unh-iol; t=1796151121; x=1796755921; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YpXqhS+G/UA4SWZajY8DzQhc0+T8aGKPVhLgI1ki63U=;
 b=V6x6poVC4Dr5ugA+1sPCzmRRRw/nFHaBT4Ekc+YiP/SJoEMUTnddHoakmie0krXNj6
 UW6Qkeb3TSAC9Wa4HO4vMvJT510kHHkY1odjNAAm1rrbkkHVjFum5T93umBQ2K028K3m
 IxALYke7wGByVCpFB7hXo5u2T9E2t01S/mzvA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796151121; x=1796755921;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YpXqhS+G/UA4SWZajY8DzQhc0+T8aGKPVhLgI1ki63U=;
 b=ic7wn7b51WB+dft0cEJfM02YUx0n/3cYMBDP07gU/tfWNDyLgHZwTJFTbZT/adac94
 nl2KwEhsvN73GjxGNUZG5s+MBqhfqSeWlBjfGceHnB0ZOwZQ/Cff6FIDLV3VXceh6LUN
 Ep92dZcu+8MD4jfLqGCShyB6BnQc44K3XQxdgDvJ1kj8tRNQBp3GzBdK7L1KJJKdX6rc
 Uby5ejYvfuDXSf9Q6dX4d4WALjTfBKUvl7TSw3siPocYd6WE6mcQzSIm8K6+G2kcCAjD
 lA0cU/Q8QyqNN/E7KXGUKLRNVbpIh5+a36PSJbZt4xC3MXALG/ZMgD9I5gMAY2oulbgL
 GowQ==
X-Gm-Message-State: APuU4Z/gjqgxJ0eNJStO5RzdQ7WJlK693v1PgxiLzWA81GbL7ScRcb0z
 QsPR2LL3D6gEWYGiC8uUq4+/mRdbvWTWYMXvxEP/a2JG0YNZ/p9pwAzz45yV7aL3h5g8W5Sfkjy
 sRmlJ4Adl/apTIeA+P241IWvaBqKllPeqXCmgQhPr5GUJckFPBnOPpTJzHDLgM7tnoClKzxH96v
 KQ3ulRHSYxlU2byVJsqLnAR8JfPck=
X-Gm-Gg: AZFdTZe0p2N+PuFscsXMFwbtd+GE0CObYFD5rSm5SC/Aqt8XnSqRMDKYJYEvDMIAPah
 yg+WtjaMGUrZ4puzQtEWZZ3S8QG+1OU9qEa2km5BSIp65+KGLEZlLV/C0q8QuXiclSmgvau6JBk
 sHHzeVQPmgyTDW3c7XjP3BHKevtfBTVmeeJQsdH26l2NoDflUdE02PJGj6r1Uj5VJcTa5L2jiGg
 r8MvPcGyxe5map9WVscCfE8tyLK6KCW7w694z/9KnJsM9uzce7SvGU0tTXeJ5eI7MzAB1xhBFFw
 XSB0PM9mUs/8rd8KhZGSoV6kjpOK/PlfDCTzcc2USFagPmGW/YDsLE6jyQwOoQnq8NdMWWS93dR
 xXh1s//Y3aJHdHgIUbkM9lnIKoh36tK1FmY0bv52nYODLJgT/pM5GvHThhke5yhpswVqmymDW02
 SJ6RQd8d5kiLZuRn1eYd5Na7r1UMKe59IheWENBf7zxdQy14L8uyAOlx3zXVyriB4CAhhgzlELs
 9f2nBFVc3ruoVjMsArqpUbFbri3QFQHt3iaMHDYpM7UwDtp1qK/JN08A+TeSoAWjUat2+Vibudc
 Af9ooGm7UWrMzR0+/qHuDwgt2KDDPomQknGgcX/J1djtzVa86t8=
X-Received: by 2002:a05:6214:252d:b0:921:14b2:31b4 with SMTP id
 6a1803df08f44-921349cefe3mr736192176d6.2.1796151120873; 
 Tue, 01 Dec 2026 10:52:00 -0800 (PST)
Received: from d121029.iol.unh.edu ([2606:4100:3880:1210::219])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921349d2322sm335214176d6.19.2026.12.01.10.52.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:52:00 -0800 (PST)
From: Andrew Bailey <abailey@iol.unh.edu>
To: dev@dpdk.org,
	luca.vizzarro@arm.com,
	patrickrobb1997@gmail.com
Cc: knimoji@iol.unh.edu, dladd@iol.unh.edu, Andrew Bailey <abailey@iol.unh.edu>
Subject: [PATCH v1] dts: add missing rss offload flag
Date: Tue,  1 Dec 2026 13:51:53 -0500
Message-ID: <20261201185153.27801-1-abailey@iol.unh.edu>
X-Mailer: git-send-email 2.56.0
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
Signed-off-by: Andrew Bailey <abailey@iol.unh.edu>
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

