Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C8C606A31F
	for <dpdk-dev@archiver.kernel.org>; Sun,  6 Dec 2026 19:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cu2RxykR
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 2F19B40E42;
	Sun,  6 Dec 2026 20:59:47 +0100 (CET)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by mails.dpdk.org (Postfix) with ESMTPS id B376F40E37
 for <dev@dpdk.org>; Sun,  6 Dec 2026 20:59:44 +0100 (CET)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8dfbecb6b2eso398478b3a.3
 for <dev@dpdk.org>; Sun, 06 Dec 2026 11:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796587183;
 x=1797191983; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ykO+DvzoUci+U4mYz7iUfTXDAYMPO0cTzIvQjxhwdc0=;
 b=Cu2RxykRdc96Vmn/O4Wxm0wtZOhf1wP0tWpBs9a/6d2WEFcWS9VO8vms964s+P3skC
 IpE8FjL3D/YHR+NZP7wzDtm+640/x5Q22TKuCgCYTLRl0kTmtCL3QVitLWFT2Zgmsct0
 CA4e75f+pUmJrt7AX32OSx6vAgOWSOoXTlsGsDRbGHiW9Kd1kmkiMt+9r77pu8He3M/k
 kKdIk/wcTY2NAj7zI58eMT0UkCEKsZSfLpkvJzMpplF8+o+fdAP6PoIHVPANPivraJD4
 /zfeEqPOVSKArpGYvnyG678O6lwwdfBrf4jPCePXzC8CSY6qGyEeGPuY12Q1GkXCSs55
 sLag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796587183; x=1797191983;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ykO+DvzoUci+U4mYz7iUfTXDAYMPO0cTzIvQjxhwdc0=;
 b=VAIKkW5fDXXZKinKIGHMfzEY8yWLZRL7KpBiHKSdKIZxv+BRKi9X0p9IFu8mwMlbBx
 iXj2xeUo3ZYnYwXOBL4hKzKmBjCReCrxQAAmjVFRmilEb2fcjI3H4PSVjwPomcBbvUJx
 U1BXzwcPNZnI7inEY3cttuAxqnWk9v1EcBhruAKVn6+r099KlFeY0DlEevm1iOORXnYA
 WCYc/3625+YV22psHUSgMdBjf0L3tDcoNIWo3mOZrz7hKxdk+vOKjbfhC8Okr12dDMfG
 rC0DWcLM1D1CNYxhxp8qk2R0gW93VPGHB/3e6c5/hq1rMlj5swQ343ALBdd1rqZ9+v1c
 2HSw==
X-Gm-Message-State: APuU4Z+CSbBWJaCxVV8wWTcsPEkUUmE29C/kk9YOULhBK/B6UZ8EnFZe
 3TwOwXG9nWsuxoueAQj3x0uPZh6Kt8ADQwAXQlJOE70Su5tNIxTaiKOHtoWoDPausex8QLaJtmI
 7dY2t26A=
X-Gm-Gg: AZFdTZf31ZB5uFbgqeeMqTy4nwjLraMHJ1eye5N5SxtdsXoQCOhSMQBjCCdgxL82r8Y
 gXtFKmdCJFGrgJVcQJgfBIKIet8TOS260LxAo+ibzfftOdZoAY2FEuF/1jCwF95oUO8Dpo3ej00
 2uBCUEunn/9VLzwJnOX5q7MDnTEtgaiJik4AIN6CRUw8FCxi0hrYUQ8i2hQuDfSISEZATvhPCh7
 0iXqqcOVPVRhjI+QJI4eSHtC7cl6ge7bZ2iWjl0jYb1XIEaW6CE5KHijPpg9bmum5STtvwTv9Va
 X+ibBh5s+UubpZxSH3Xhb4QbJbxMnps50Yw+2lhrIpFAP0Vxx/sEM+VL3MMVvD1znvGoAEUsk4b
 4dS4e6fhLAWE+8Yq+XJwFvjeaS2anWzi1PS6YrTJHcOhJNnO+k5kW6nnhstsFDFsY8tx8nE0GaA
 P4yEpWdKbGJ2xZ5X80cywHNv8fckR0VDb+fSN8/kMzDFhNXYwqJhbws/ArxR3hkhN7+YRpYUEYh
 SynoIE9cRrjb+aTkltZOzbOrmSIFJ+oHVCbHci5wmLO1sYWL+nsTtoDQW0DJe5jgLGzpT4XEecx
 QAX7ybFyiTFwGYdXIqWJxugftOM39lj04bJ40IjFLZrP61vuzUxxA6iwhcLLIqTe57cS
X-Received: by 2002:aa7:9306:0:b0:8dc:6bf6:1745 with SMTP id
 d2e1a72fcca58-8de2cd4114cmr6978017b3a.10.1796587183241; 
 Sun, 06 Dec 2026 11:59:43 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8dfe398387dsm2220502b3a.49.2026.12.06.11.59.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 11:59:42 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Reshma Pattan <reshma.pattan@intel.com>,
 Konstantin Ananyev <konstantin.ananyev@huawei.com>
Subject: [PATCH v5 2/8] pdump: fix error code when adding callback fails
Date: Sun,  6 Dec 2026 11:59:07 -0800
Message-ID: <20261206195937.3185438-3-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206195937.3185438-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261206195937.3185438-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The register functions returned positive rte_errno on failure.
The caller only checks for negative values, so a failed Rx enable
fell through to Tx, and the positive value sent back to the client
was negated into rte_errno, giving messages like "Unknown error -22".

Fixes: 278f945402c5 ("pdump: add new library for packet capture")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/pdump/rte_pdump.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/pdump/rte_pdump.c b/lib/pdump/rte_pdump.c
index 3d494592b3..56a12f96ca 100644
--- a/lib/pdump/rte_pdump.c
+++ b/lib/pdump/rte_pdump.c
@@ -283,7 +283,7 @@ pdump_register_rx_callbacks(enum pdump_version ver,
 				PDUMP_LOG_LINE(ERR,
 					"failed to add rx callback, errno=%d",
 					rte_errno);
-				return rte_errno;
+				return -rte_errno;
 			}
 
 			memset(&pdump_stats->rx[port][qid], 0, sizeof(struct rte_pdump_stats));
@@ -345,7 +345,7 @@ pdump_register_tx_callbacks(enum pdump_version ver,
 				PDUMP_LOG_LINE(ERR,
 					"failed to add tx callback, errno=%d",
 					rte_errno);
-				return rte_errno;
+				return -rte_errno;
 			}
 			memset(&pdump_stats->tx[port][qid], 0, sizeof(struct rte_pdump_stats));
 		} else if (operation == DISABLE) {
-- 
2.53.0

