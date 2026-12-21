Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82285606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 20:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYQvpUxz
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id B9721401C2;
	Mon, 21 Dec 2026 21:33:54 +0100 (CET)
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com
 [IPv6:2607:f8b0:4864:20::430])
 by mails.dpdk.org (Postfix) with ESMTPS id 07672401BF
 for <dev@dpdk.org>; Mon, 21 Dec 2026 21:33:52 +0100 (CET)
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8e1a4dbdabfso75670b3a.2
 for <dev@dpdk.org>; Mon, 21 Dec 2026 12:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797885230; x=1798490030; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ysdx2e8ldhiFnunO6vD+OJbFK+ArPwNJxXwH6xoVODQ=;
 b=rYQvpUxz53/feXpMpr6cvT8V96QYKANolpp2mf8ykGfK1dFLoM9tfpzc6RHGGmV4t0
 l5nkJ00mAcPloySljt/LzDXZRcClRS+XbVycWTXbUEfmLBPRKhLEzn5kOC2x90y6B2t/
 vnkyos5OAROPQTwUgKPsQYsJ7p8mGTNLOAFtPw3PjVPm3dRGgTN1czNja8l65Vi9rSDU
 wl1U5D1Y/e/6JLSS6AMsDObdEscNW5f+1ELb+a0G06wwHpHq/mi2dAi3pnUSQ9Em3I6D
 beNsNgTp8rpZ+1E+5PctECYuFRgBu5LDHL3wRdjW+lFlSMbGWwksuN3W+X8movsXDR9L
 91pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797885230; x=1798490030;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ysdx2e8ldhiFnunO6vD+OJbFK+ArPwNJxXwH6xoVODQ=;
 b=yJwAWPsJitTLIYpfSI7GpXLe2q+fpoiXl5CGKvEKF9h1eOTmrXLSgzkcxoeZiUmkZP
 9vnraHzCI0eZbaOCbK1+e0c1MOAoVuraQjf0tuBpjIZAXgcbSHC9AmwSIdVTGjt/PqFi
 AZMnURi/jxmPOVcR6ZQCn2W985HONTjIC5SsIFw1Ou/ZYpI1tIRO+Cw32IC3t7SUuMGg
 2LsU66Q9BT9FODflkD7EAo67NkCEYOtXb18Y2nPAIZgZurBrOZWId90l8/9YXoiVOta1
 KOmPfIfvB7mnfUVU33SvInv2x62St5LhnqzOTc0ilRnR2HaSo8+aAmtERksKhYlPJUFP
 +ncw==
X-Gm-Message-State: AB4q+uF3Mb9eqAvn+igkInHtJpKKDmy4y8b7ROIMbZFR7QocDWRlvbdQ
 rWppqLbgxY+LRsEaPbWa3jfMOPDDRcAa0Z0KlbthrPYz1nV6Wbrb/F03P+kzeJeHo3E=
X-Gm-Gg: AZFdTZeNpZ0Nef3UQb/pIixZ0s/+/5JiyfnnBEOsBsDZHbt8+1NrC8UmkPPj02GOauf
 zBbU9PW//dF+wm93WA+chUlHSbt+7KJFhyY+YRckDNY3N5z04wN+yTv8X0+X6CKFIVigWSi+XPm
 0q8+4l4d7D28Nw1Jlk99/K1tQI5j0FKRrd9jQV54IE/Zgi0skxxWPA9LW2DHGhez7gULHd18k6I
 xJPZvOY+9KXfIirdhE8HpcBDAabW7CrCEi/W42k3W6HCgNp2bXkV4JmXUPSVRgi2y0VQGsnSJgp
 cfj2/Ugpjxa90E7Ur0URfpMJavcr2vhDLID+M2W9rZvy6ct4EuUzCbBkDS+xCeOCANlG4G7xHsd
 KW5X9aWZ4BD91PLS0o3Qv0kU/lGageJqcD8D4aJSYwWiWsvDBO8hwinf8pq8X0fyvnpvj25My+G
 tC2sImp7RacQUcM4+/T2QHxSZOMmvXg2I+QWaAQBCSFiENDTZifa2V+jJJYt1RBTtRj/Ca04CaJ
 +nWXiBEkfYEIhuFhViQtplvi1toFD1hcgI++yphBYOfVcblsgbbiSw/f1wO3ppAzB83XIB29QNE
 VF/AGWfdUJCwPXVL3cUy7yqTPmiv8VnGRQxL6ldvmmdyk0bkCd4k5UQ/zYtUcwsFSa08QtuUlB1
 YngcNCr1PFoSduXAB9N12F6am61bhj+fvW51oQQSvhCCwkA==
X-Received: by 2002:a05:6a00:b55:b0:887:1bcc:3c25 with SMTP id
 d2e1a72fcca58-8f2460f146dmr6458624b3a.51.1797885230273; 
 Mon, 21 Dec 2026 12:33:50 -0800 (PST)
Received: from localhost (c-73-222-131-163.hsd1.ca.comcast.net.
 [73.222.131.163]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628e3edsm6440423b3a.45.2026.12.21.12.33.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 12:33:49 -0800 (PST)
From: Kumar Sanghvi <divinekumar@gmail.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, thomas@monjalon.net, ksanghvi@zscaler.com,
 stable@dpdk.org
Subject: [PATCH v3 1/2] kernel/freebsd: fix contigmem build on FreeBSD 15
Date: Mon, 21 Dec 2026 12:33:21 -0800
Message-Id: <20261221203322.922239-2-divinekumar@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221203322.922239-1-divinekumar@gmail.com>
References: <20261218190724.805088-1-divinekumar@gmail.com>
 <20261221203322.922239-1-divinekumar@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kumar Sanghvi <ksanghvi@zscaler.com>

FreeBSD retired the SYSCTL_NODE_CHILDREN() macro, because it provides
no value over the older SYSCTL_STATIC_CHILDREN() (FreeBSD commit
4672ad1f1609 "SYSCTL(9): Retire SYSCTL_NODE_CHILDREN()", merged to main
on 2026-09-25 and MFC'd to stable/15 as fbf789a52a83). The macro is
therefore missing from FreeBSD 15.2 and later, and contigmem.c no
longer compiles there:

  error: call to undeclared function 'SYSCTL_NODE_CHILDREN'
  error: use of undeclared identifier '_hw_contigmem'

Use SYSCTL_STATIC_CHILDREN() instead. It has the same expansion as
SYSCTL_NODE_CHILDREN() did, apart from taking the full node name
(_hw_contigmem_physaddr), and it is available in all the FreeBSD
versions that DPDK supports, including 13.x and 14.x.

Also update the .mailmap entry for the author.

Fixes: 764bf26873b9 ("add FreeBSD support")
Cc: stable@dpdk.org

Signed-off-by: Kumar Sanghvi <ksanghvi@zscaler.com>
---
 .mailmap                             | 2 +-
 kernel/freebsd/contigmem/contigmem.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/.mailmap b/.mailmap
index a0096fb97a..a8cf405ab5 100644
--- a/.mailmap
+++ b/.mailmap
@@ -924,7 +924,7 @@ Krzysztof Witek <krzysztof.witek@6wind.com>
 Kuan Xu <kuanx.xu@intel.com>
 Kuba Kozak <kubax.kozak@intel.com>
 Kumar Amber <kumar.amber@intel.com>
-Kumar Sanghvi <kumaras@chelsio.com>
+Kumar Sanghvi <ksanghvi@zscaler.com> <kumaras@chelsio.com>
 Kumara Parameshwaran <kumaraparamesh92@gmail.com> <kparameshwar@vmware.com>
 Kyle Larose <klarose@sandvine.com>
 Kyo Liu <kyo.liu@nebula-matrix.com>
diff --git a/kernel/freebsd/contigmem/contigmem.c b/kernel/freebsd/contigmem/contigmem.c
index cb9298c9c6..2e52289876 100644
--- a/kernel/freebsd/contigmem/contigmem.c
+++ b/kernel/freebsd/contigmem/contigmem.c
@@ -170,7 +170,7 @@ contigmem_load(void)
 		snprintf(description, sizeof(description),
 				"phys addr for buffer %d", i);
 		SYSCTL_ADD_PROC(NULL,
-				&SYSCTL_NODE_CHILDREN(_hw_contigmem, physaddr), OID_AUTO,
+				SYSCTL_STATIC_CHILDREN(_hw_contigmem_physaddr), OID_AUTO,
 				index_string, CTLTYPE_U64 | CTLFLAG_RD,
 				(void *)(uintptr_t)i, 0, contigmem_physaddr, "LU",
 				description);
-- 
2.50.1 (Apple Git-155)

