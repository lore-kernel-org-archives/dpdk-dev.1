Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74DF606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yPZg96A
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C47A9401C8;
	Mon, 21 Dec 2026 13:06:57 +0100 (CET)
Received: from mail-ed1-x536.google.com (mail-ed1-x536.google.com
 [IPv6:2a00:1450:4864:20::536])
 by mails.dpdk.org (Postfix) with ESMTPS id 6A93740024
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:32:37 +0100 (CET)
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-6b547d6c07bso3524997a12.1
 for <dev@dpdk.org>; Sat, 19 Dec 2026 02:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797676357; x=1798281157; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ji1dTdSwsKF0cP4om1PEmylqsXIi5EiNBpfHrXu4GKM=;
 b=0yPZg96An13Fm7LLejgcIO5QifHEQ9Y1B1beAZDQqRv63MvX/aeDXne1AgZg46kNcE
 7zC6SQZAFPhDTEbhIiYQKZqp3G3DR1SdE2Eb62P7vt3ocai1aDxmpHhBEaVQAm7XWEh3
 EZBTEAgx8aKS8ITFk9qY9bh3NMtaCn3Oep9j13IQhmQCud650VLxeO53bXOrEXQTkOKY
 nydJyxiR3e21wPRpdmf+SlDBjD29bgkXVw2ew+x7ZhywzpvrzaT1br+W/WDTPJPF3BhY
 W+gLmMQl6yCWDSR0qKJ7sNOy+u52fBR+vl5WInJiMWvKngOEy/Tjais4/cggeTgzIRv/
 gXxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797676357; x=1798281157;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ji1dTdSwsKF0cP4om1PEmylqsXIi5EiNBpfHrXu4GKM=;
 b=PrweYXIvngJ3S4jOy5ezY6ktNjXewdwq74zCVXTFHY0kgk+dpQj1FlR9UPcAt0NS4F
 wj1j6SslS/gf+6rLso97NRfGbxIEzCgqFXCI8RCc4WmRsrwgZTFQohEBs2HNcjzzpg5A
 88+9fQvO2r0i33Su9qguzqLDRYnpIsdsJhu3cUenyygg7vZ7u0QtE9JngJdfIqQVtVOa
 tr259UtMRGlyUSXfEzJ0zRdEp4Kl1ibg+9z7JdgAToXDFimQwn9Z54xS9mhAgn9vxqvJ
 vz9NZyscbK8DFWUnETGVnP7dA1DvXqVWxG0zyGGZV2EQWzXHE1CIV0/PWLAYCTlcrpB1
 p+gA==
X-Gm-Message-State: AB4q+uGs9g/byvJDV5NjR8oI6qTTyJ9MyJqnP/n+JPyCGVthj1cFbqDi
 XqPj35baB3WutLcwOKFRPuhoC/iDcB/iyGpkkYk3RaR1b4YltkMf0XyaKuVChw==
X-Gm-Gg: AZFdTZeN187ImJACVCZ5sRb0Z5zzvdGrUpP+tCoK0AEZnEmRe1HGywDXElxkpeYMCnh
 u1olo/oSzsLWbg4lf0LEP54wKtYdHbMs9URZ9df6DGfZjNjgZLP3wU4zoHwDR+lX9q8VV8K59/9
 Pi5SxATMUuO5qVg6dTliTduCDo0O9tkibVLSx++i+YDmKsKshRvH1JcFFnw7q4iDB8XHkxO9iiE
 65v3eyR1ojpO6p+j+KB5vPj0++UEg+F3lu9si9YDfgNwbPG2vu1H9zyuKhG2KDaUoZA1du/aPhK
 +b9J7wp30rPUE5QxZ2a3fZYJxgGtVGOJreVwg/snuY5q+DoblOvdyHB2QX9T4GLzawG8xv+k7Oc
 DLw0g1X+WNfHu/gWYhO1oEYRl/LVaoetOwjXh/pMrwP6b/jE9khFUBw7xV616gYN00PqSnGImQo
 hJCTr45/qMkzwIwZ85wyEZolIaPryPk9MDpzaIgQ62KsH+5pflk8N0KjmJqUctdPSCj7TrkcjIL
 Dk9xmEO2gpzRyMNJgj2e/IDEibSHMRf/HzpB8dm/46H6z8bp2CyhvWk85HuoJcj6bMMz/bnMHMG
 MzMOjBxbP2aDElgJoyi9IY3Av3Av95Xnj+egNtarAHPdxo+gAYTYUGvECjgKACG4ahCj4O4SkZL
 BMp+iPEqVbkH7c71pOKgt9DDp5JfVuVj9f21d0hzoJrWeI0onRQwRshe9fRmRxRjmiqIDcz4=
X-Received: by 2002:a05:6402:c70c:10b0:6bd:69a:6366 with SMTP id
 4fb4d7f45d1cf-6ce64a7f679mr324323a12.23.1797676356590; 
 Sat, 19 Dec 2026 02:32:36 -0800 (PST)
Received: from debian13.8.myguest.virtualbox.org
 (ip-095-091-209-135.vkd80.pools.vodafone-ip.de. [95.91.209.135])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce44443c77sm329306a12.18.2026.12.19.02.32.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 02:32:36 -0800 (PST)
From: Aleksei Oladko <aleks.oladko@gmail.com>
To: 
Cc: dev@dpdk.org,
	Aleksei Oladko <aleks.oladko@gmail.com>
Subject: [PATCH 0/5] crypto/openssl: fix memory management and input validation
Date: Sat, 19 Dec 2026 11:32:29 +0100
Message-ID: <20261219103234.8309-1-aleks.oladko@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 13:06:53 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch series fixes several issues in the OpenSSL PMD related to memory
management and input parameter validation.

The changes include:

Check the return values of OpenSSL context allocation functions and free
allocated contexts on initialization failures.
Free cipher resources if auth parameter initialization fails.
Initialize session objects allocated from the mempool to avoid stale pointers
and potential double frees.
Reject unsupported auth and cipher transform combinations that may cause
context pointers to be overwritten.
Validate cipher key length to prevent buffer overflows.
These fixes prevent memory leaks, NULL pointer dereferences, double frees
and buffer overflows in the OpenSSL PMD.

Aleksei Oladko (5):
  crypto/openssl: fix memory leaks and NULL pointer dereferences
  crypto/openssl: fix memory leak on auth parameter init failure
  crypto/openssl: fix double free in session reset
  crypto/openssl: reject unsupported auth and cipher combinations
  crypto/openssl: check cipher key length to prevent buffer overflow

 drivers/crypto/openssl/rte_openssl_pmd.c | 133 +++++++++++++++++++----
 1 file changed, 112 insertions(+), 21 deletions(-)

-- 
2.30.2

