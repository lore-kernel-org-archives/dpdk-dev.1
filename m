Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C765606A322
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c4T+4sol
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id C436F402E7;
	Wed,  2 Dec 2026 18:50:33 +0100 (CET)
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com
 [209.85.216.50])
 by mails.dpdk.org (Postfix) with ESMTPS id 9D11F402D5
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:50:32 +0100 (CET)
Received: by mail-pj1-f50.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso2396058a91.3
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796233831;
 x=1796838631; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6f6oFVYGuEodqWsWEzNLAm8sQaEWZiTsgxOGM0Jh3h8=;
 b=c4T+4solNA7Hlw7gtjfwV6WbGqAJqRqXkvfpOhOkOYJxPTypcExfRLVprzik1rIbwz
 cdbNjc0SNprnqF03Vhli5aFBmQ7d340Vu2ZeJ/peWlsvcBzK6BLDSJWzQ6PjOk3l28lG
 dPZTdAw7Q/vmgqYetJITWpUqSCN3aJpTKbol96J2ePtNFwMa4HU1qK4K5XyhoPj2F7Qc
 3lhqWTXx9rV0mplGdgBcizidghnj36m7dvDxgj7IP5bNTntrfZfI68mqP8JZmIJ0EDYa
 TKVKd2ubI9KNHL5pnR0zBNbc9Sb4edrXMiKYhCHDw9k94QAncTCaZUMgrDQ4YAalti35
 ZbJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796233831; x=1796838631;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6f6oFVYGuEodqWsWEzNLAm8sQaEWZiTsgxOGM0Jh3h8=;
 b=oxAAEouoyaJ9GafgLac5QtQK7zCyuT6eYM4gzkJfODPhNhnmC3jcHti244SfESImC8
 FJMfUUhCtHHC4CVRf7pxm/LvvW+rL8VdphXNLEIpIEF3/BM2TzeEll4N5+DkkJfFe4ei
 cyK+l87RL25nIDZfd2EKDNwY3olkkBtr33/Si76EP8G5oPRivQiL4a9TA0+91W7BMFnT
 ax9rtB4kDjZenwB7QdfnTq2PPdNv7ODL3NsGxAAAHOM/TeEdd9Pv8bcgVojxQ7ItPdpO
 uRDXB01PcSDf0zYsNaBHzfnprcXTefZDRgjDki9euvNGV+0qUvJu4N5Ixpy8fQnYg9R+
 5cAw==
X-Gm-Message-State: APuU4Z8MarJHf/qu3tQ3dt7vi4Haa5r+R14hvsApj90kyOx3IoOwzpcJ
 FdXlRllzhcnVo16kAgk49gXCBen4dT9gQ/ElhhabfgvcomoQDOOVcHd4MbEarl5Hu2CPC7zxtjp
 1hWoP0xU=
X-Gm-Gg: AZFdTZdJqMzZ/bUnIvk0gITqYgko/yPzq5huxzdmxSbMuoh0vJWt3sb6fGsCgyngu3t
 dmbLCm0If+5aUY/rXHTaWuL476YxLFA9/4vbe9qpfwj96G9WjlwxD2hR2jpcSLwi0nqsAiXRaVm
 1cfXIjOdQSbzgM9VuyLC2H7YwJ0U/loiyGz5y0fNBcIggDmMo8OrLwAervW1TKVfXFqS8xP9vm1
 tPwvKKteADh+RgJ+RRmF0K75pL7orfLMyv7cLEiWRmXZuQ/wofx7N/zjzusk1Jh3x+Yx2Wswd9W
 kK4VpUgzsC9gr8qQq14AQ0A6m3grQ2wvUsiwoNMStuaRPWu7OZS8773xRY8zZ+IyVbVKkAollx8
 B7ypWFXCMxYvUgLnBukV/9f3F9ljli9XpcXLK4mpElLOJ6ht4DQHsJQMV5uDmhl5rlytnpmF6B5
 t3sxEJU7QH76q3zO7cOKuq91X7IPeGKrmelIzVo7Sv7bryCkLYndGBayanIdvF9wJmN2HhB/axY
 TGOIMytYclp03mkQ6G+7SsD/vFCROO8WwPfaDZdOFcwwjMkjhPdiEzU4j+CSSZTCICx5T3FzUQs
 AC3492eG+GNNP4INW52nffPCfn7XnA01j2pSdH0QmDCgS4fOWl5f/Ztr6o1REkv/aqE4
X-Received: by 2002:a17:90a:e70f:b0:3b3:c8dc:a109 with SMTP id
 98e67ed59e1d1-3b41c7abf75mr38776457a91.6.1796233830956; 
 Wed, 02 Dec 2026 09:50:30 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c784e74esm211314a91.6.2026.12.02.09.50.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 09:50:30 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
	stable@dpdk.org
Subject: [PATCH v2 1/7] graph: fix double close of pcapng file
Date: Wed,  2 Dec 2026 09:49:39 -0800
Message-ID: <20261202175028.4071813-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202175028.4071813-1-stephen@networkplumber.org>
References: <20261201224258.1962108-1-stephen@networkplumber.org>
 <20261202175028.4071813-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If adding an interface to the capture file failed, the error path
called rte_pcapng_close(), which closes the file descriptor,
and then closed the same descriptor again.

Only close the descriptor directly if rte_pcapng_fdopen() failed.

Fixes: df5908c98abc ("graph: fix pcapng file support")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/graph/graph_pcap.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/graph/graph_pcap.c b/lib/graph/graph_pcap.c
index 78859ec2d4..07678d967d 100644
--- a/lib/graph/graph_pcap.c
+++ b/lib/graph/graph_pcap.c
@@ -128,11 +128,13 @@ graph_pcap_file_open(const char *filename)
 done:
 	return 0;
 error:
+	/* once rte_pcapng_fdopen() succeeds, the fd is closed by rte_pcapng_close() */
 	if (pcapng_fd != NULL) {
 		rte_pcapng_close(pcapng_fd);
 		pcapng_fd = NULL;
+	} else {
+		close(fd);
 	}
-	close(fd);
 	return -1;
 }
 
-- 
2.53.0

