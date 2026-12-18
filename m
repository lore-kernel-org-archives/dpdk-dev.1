Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A36606A32E
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 19:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ol9cO431
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2736D4068A;
	Fri, 18 Dec 2026 20:12:20 +0100 (CET)
Received: from mail-pl1-x62c.google.com (mail-pl1-x62c.google.com
 [IPv6:2607:f8b0:4864:20::62c])
 by mails.dpdk.org (Postfix) with ESMTPS id 1B1774062C
 for <dev@dpdk.org>; Fri, 18 Dec 2026 20:12:18 +0100 (CET)
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f55eda5cfbso7877765ad.3
 for <dev@dpdk.org>; Fri, 18 Dec 2026 11:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797621136; x=1798225936; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ysdx2e8ldhiFnunO6vD+OJbFK+ArPwNJxXwH6xoVODQ=;
 b=Ol9cO4310ll7o0Xn26xGsgGaEdif2kVimMJ7PLWaWGbvWr46zM58nreg8YPW5PvpJY
 o1SKLzNEDfmkWg+bxU4DMPbxIiEhIvhng8/A9vf41l6IzyZAfTfZB4t0AJge1bwh3QnW
 l2cp466kHfM/6gQ7T6WNFJ97X8AdkGHxm9g07dAtQ/zkxSNeIoBkodr+lbsLOIjUl/iQ
 ZBo1QmURvqTqWexluF+xEtoTTc4mZGsFaV5zYLE3jhcbN3OTuulPiMtlcP6jqmbBhfUD
 Jk/MbhfRJ9MkU+sq3qjZ0jtYRHyUuF2oKrVOlLIqTHqcqljw2EDrngeCprqOutTTvf9e
 9C+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621136; x=1798225936;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ysdx2e8ldhiFnunO6vD+OJbFK+ArPwNJxXwH6xoVODQ=;
 b=rQfaFAIpEW+Dmw2WWQGp1Ur2EdsYNebZ3yL8y7iqzCbGjXoa4s6jASzCeJSdIySE0O
 pL4NLEji3PpHJH5z8PqaXwnsWSQCn3WSJW0xQ0jJEUvS6YNnukQqPxAgYprmnkC7Oqqw
 axjVYDPHVvrQBtQI4Gnrtet5uv/dxaGWQOpYAONbFIV+jXvfokgCBHQD/awgTaQ47coT
 +w+IPCgoZ3QlvukOOblXDhBSkVT7jkny1FoDpIAahNO9UFtSHcidJ4pxeyAoc1atIDX+
 GgWlBd7Rjcb1q/wvaH30f16YkZg9JFZncxwyNpaaYOF8g19Rpe/HdE6QlYO2DEZFNzhq
 3Upw==
X-Gm-Message-State: AB4q+uEDR7TOsvy9B1Rajrb4Rvj+XUOqKq6kx0sknTpkdVrLJzPL2YFO
 Kq8BTxqjPCid7ZlI1rf98VJS2Z96yM8e2yYUqVMgwhncjB8a3JzOXiPfHuhmeJtLimE=
X-Gm-Gg: AZFdTZf6+R6GIs/TZWjEpAPwnNQ5S/zXWNtYd/N/4ifv78mGC6pVA9MPePxHXGNNejj
 2tFvRCiuwIENXj++0QkCMHQMId/0MWL9NaJuW7oP0j9hLUsSzwD2maxLBPTSkKzb1L9azd4Y80s
 vaFQOkSCXK7sAndWcbqRotcZv01G0krrjAEMtMIHQjJRzMfBmlpJXvsvp1duFkvkEtgBQd6ukUp
 PyJ7j6rVlzvZ5XwVoIDr42xrl5IbBCx7h4VHUl3EXVHRKn54/qaMGCUJaLo/TEusQgCoHG2TTXe
 gFGOewsCtBG+wGw9h0+OZpWocCtQrFFIMb1yRcoDydnt78I3g1ko6rVWeAeHMtHRygdPd1Dahta
 Pcm8VMYD0PAKi3Cyb0OjCwZevoKyaj//AjUl75NpEONay0BOKRBwU9kRXNYfnSHfZiuM3sehw7L
 6ut1yr36fc+7Cwn6CpoiQqL/jGVIu6n0ILE2gYxUANMXc5BKLr64JTQD4sBE5RA/5I1KQNogUSc
 wfRVBuU8X99XZFAx2tU6YoSpY/jrdSWuQ+arPwGlUhhocuuJ0IHPqSZH7DmrxtdjHrGTn+gG1Pr
 kCjxYcsAz3dfy4iZyEs45+ZJ3Qx/IhU+lUalUKaZs7SgpfO9P3Gb4RGQ6675Iu901R+9d1JzhXL
 UtpJZOgzm10NOdwBzuAr3d/mQK9oMhqIWv5oAszwLo/v+cyTs17unvnkpUh2S1uyT9A0=
X-Received: by 2002:a17:903:468d:b0:2e2:e0f8:e57c with SMTP id
 d9443c01a7336-2f56b6e56a3mr27712265ad.70.1797621136321; 
 Fri, 18 Dec 2026 11:12:16 -0800 (PST)
Received: from localhost (c-73-222-131-163.hsd1.ca.comcast.net.
 [73.222.131.163]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f511ee0c82sm99553615ad.45.2026.12.18.11.12.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:12:15 -0800 (PST)
From: Kumar Sanghvi <divinekumar@gmail.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com, thomas@monjalon.net, ksanghvi@zscaler.com,
 stable@dpdk.org
Subject: [PATCH v2 1/2] kernel/freebsd: fix contigmem build on FreeBSD 15
Date: Fri, 18 Dec 2026 11:07:23 -0800
Message-Id: <20261218190724.805088-2-divinekumar@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218190724.805088-1-divinekumar@gmail.com>
References: <20261024174117.804304-1-divinekumar@gmail.com>
 <20261218190724.805088-1-divinekumar@gmail.com>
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

