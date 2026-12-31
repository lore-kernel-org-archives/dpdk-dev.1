Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8920C606A683
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 04:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6my+rFe
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 60A7F401E6;
	Thu, 31 Dec 2026 05:26:43 +0100 (CET)
Received: from mail-dy1-x132d.google.com (mail-dy1-x132d.google.com
 [IPv6:2607:f8b0:4864:20::132d])
 by mails.dpdk.org (Postfix) with ESMTPS id 266A940117
 for <dev@dpdk.org>; Thu, 31 Dec 2026 05:26:42 +0100 (CET)
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38ab8092b33so11768926eec.1
 for <dev@dpdk.org>; Wed, 30 Dec 2026 20:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798691200; x=1799296000; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6kNXSr3JkkSIgzHN6DuDMkAteOkYtN8MkN/RixDyvdA=;
 b=N6my+rFezws3BvXQv4i6azINR/VXbosNVjFdz0HkjaPjOExTCsPpVU1pCewEw156+Q
 /8VVR+Wmp58EWLAQVE+eSAgBJFC7RlJIaLaajK7L0EvHk4z2o5Qfg6g3z5n1YDeavYLS
 kdE6ToKyYLWp5YlhiVTVz9+xtvafEVSLrj6+Sydr0uaYmPF/TEa4gm6VHc9j8MK4WF6H
 BdLpHebVIoROn570JXIp3wc1HvCHdCdJYVSnU3NmXf3EyO9EJpQH4Nk9ksWq2XyNYirs
 wyBleO/W53ECt0+PQbFY3DZd8iv7IPoMsjTPdkYMBmQUaA1bRAANnRWP+Njh9/SJH3dD
 5dgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798691200; x=1799296000;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6kNXSr3JkkSIgzHN6DuDMkAteOkYtN8MkN/RixDyvdA=;
 b=wgfDU/bvqWyjwCJtmmB/Y3GB9UZAC8mytiqprXHlHDVDC6dWKJUNr7wXU8OJrlG7zJ
 T3BIlICa2DzpZ/hC3gnFgGbnkG3ZCJUJVd3Vf+jlZIN+dDORrfY7MnCR4KjXw+Mq7cCH
 WoXL6u/t+62tJUu7ZKfF9P6FB2txD71xeIiwv4heNo16JJEMvCumgJA3J3JbWse/ddfh
 U77I34HN/FkTXPGmKJlA4DwekVnDleH4Bozs+3IvIbOatm7C09v6ExSJ0lZF15Y+oE/b
 FQhMsS2LqXCq62lYtCjz+AChLqzf96S66VT8z76EMxIijh7b5VKkgyoNmdQNcJjicSUr
 Q6/A==
X-Gm-Message-State: AB4q+uFlNm0zuB6r/7wrSklXnBap27UIkjcUjOcNA1dDqnXGOBvKxrHO
 LEOnHuSquOmmiLU3woL+LUf49sAPIcva+G+i42m8mesn9+9hOoy1cOuv
X-Gm-Gg: AZFdTZffpOSlUs2+LnvoaH+2nXnkHUiSlc3QzQMuqhb4GQH5KtPwOpI9OKf76XnZm8H
 lxWZNkdp/gNhM0h0L5/RNofjtRZO2fysfQgoBMEGkLhO2gHrSbpbdtK9gh1LdXPRa+uSJZQD0lt
 O0AeZ2So6+FmPrZEeUlGvrz9XK4UbCYtJuXxU9bOdreKM2xQcqyUodaazcnf4z5jN3NKxO7cj6x
 ZQCI54aMp9TsJ0+6Vh6W+eCVDgto0PHMk6JdmyGc+2FuhXMUyZdxUkqGhnxdKT7T/EiOnhUCA0j
 S/5ByfHqM8Yv89rATNQz6VQcxia1KvWCrEvoJ6uRAC63pRVFbAXsqVYhxEKa+5CZmf1hvnx6obJ
 NmHjomW0zj7YVYZPCHs8hrHYO5/hNtzPUasfnwQr2qxSu45RXFRYiYWJM8rKbuCxaVp1MHb4E2f
 4KDxM8sI8xF43WBkzisCz2Z+Y7wl/h+FuMyDI8nW7yl4ns2zB/86Ibxipq3/o4y95QhaPPKgaZ/
 b1MXwkTADO7E7YHMd4Jh67HfBJnIYXKGLKPsvQV0JPyrfoLSRWyQPYE5+swsgjOAeS/QpAczQ4g
 AwCJ96MYr6pJFaR2EKHSrzkVtMB6ixxN3E1lBNzJrh+3fukSTw==
X-Received: by 2002:a05:7300:f692:b0:38a:808c:bc57 with SMTP id
 5a478bee46e88-38b278e403cmr39652819eec.22.1798691200168; 
 Wed, 30 Dec 2026 20:26:40 -0800 (PST)
Received: from zizu.. ([2601:646:8985:9d0e:4bc0:f54d:1e61:4d6c])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d3c3397f5sm52778722eec.6.2026.12.30.20.26.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:26:39 -0800 (PST)
From: Thilak Raj Surendra Babu <s.thilakraj@gmail.com>
To: Konstantin Ananyev <konstantin.ananyev@huawei.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Akhil Goyal <gakhil@marvell.com>
Cc: dev@dpdk.org
Subject: [PATCH 0/2] test/ipsec: make the unit tests run
Date: Thu, 31 Dec 2026 04:25:46 +0000
Message-ID: <cover.1798690858.git.s.thilakraj@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ipsec_autotest runs none of its tests:

- It does not create the crypto device it needs, so it is skipped
  unless one is given on the command line. This is the case in the fast
  tests of the CI, e.g. in the UNH lab:

    81/154 DPDK:fast-tests / ipsec_autotest  SKIP  0.19s  exit status 77
    USER1: No crypto devices found?
     + Tests Total :       15
     + Tests Skipped :     15
     + Tests Executed :     0

- With a device, e.g. --vdev crypto_null, it crashes in its first test
  with an inline session, since rte_security_session_create() requires
  a session_get_size callback, which the dummy security context of the
  tests does not have.

The first patch fixes the crash, the second creates a NULL crypto device
when no compatible device is found, so that the 15 tests run in the
fast tests. They pass with and without ASan and UBSan, and when the NULL
crypto driver is not built, the suite is still skipped.


Thilak Raj Surendra Babu (2):
  test/ipsec: fix crash on security session creation
  test/ipsec: create a null crypto device if none is found

 .mailmap              |  1 +
 app/test/test_ipsec.c | 65 ++++++++++++++++++++++++++++++-------------
 2 files changed, 46 insertions(+), 20 deletions(-)

-- 
2.43.0

