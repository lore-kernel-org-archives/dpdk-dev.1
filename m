Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D975606A322
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 22:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CSB2H+Qu
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 285DC40431;
	Tue,  1 Dec 2026 23:43:05 +0100 (CET)
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com
 [209.85.215.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 6868E402B8
 for <dev@dpdk.org>; Tue,  1 Dec 2026 23:43:03 +0100 (CET)
Received: by mail-pg1-f172.google.com with SMTP id
 41be03b00d2f7-cde4b4e936fso5688222a12.1
 for <dev@dpdk.org>; Tue, 01 Dec 2026 14:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796164982;
 x=1796769782; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6f6oFVYGuEodqWsWEzNLAm8sQaEWZiTsgxOGM0Jh3h8=;
 b=CSB2H+QufqgyuHPDyDCs/U5V5nXgA6dwHyDt+sd9nyXULCdQDFkQPX3lhM8+O0mW04
 i+yxUtW5WaF3AWr0BuvaDkZg8e6OcIfxGAiyclQM+SySd47Zqmy6jg9mChJxYSqE0g+B
 HIpjW5wVBJZW26NzSQwgSZKeEr2iZmkV9mdbbJI3xUVD7q7MaaLI72Pn4vahZAfIxC7u
 VkzVj3UNxNe7cTqpbuhLv8B3qeJYl0AZr8rGaVA74DbWSzHmqOtIQjzlb9DvOXEPqjR+
 2Gx3Jd674JfpCJYCWzUZvAK1Lb/DghG229m88E9Ks114/odkL6LMH2woekHg+4nAePue
 x63A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164982; x=1796769782;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6f6oFVYGuEodqWsWEzNLAm8sQaEWZiTsgxOGM0Jh3h8=;
 b=YfyC85sj80iShBLMiddH0ZyAe+iqCVqzpab43tuEZq06cr30BUHOuUuq3YTJOF1yhB
 mrUSV/5uuw5+WENQqacJ2gqvXwG+VOjxM6mSopb1NeNyZ6Sw30J43LaGOltUKMiJZ+CW
 D/ISh2YmxY/i8rYrIebIQYizZxidJuihvIStgOFjdRsnQWEcWz9Bp2KgtD4eZy+U69Fx
 kcMkLmYWFJBBecgISoFlgQevIfXf/RTNGfNCD+kLvMoTZzqEM9KEWLEm2bfBK37evzwu
 DAoOVSLVo50J7BF1qWtUWfZ4s/QlJKEAabVJpecLUytIFQkrxm2XlqxHg5G7O/YGuVeu
 5q/g==
X-Gm-Message-State: APuU4Z95KGT1m/PVQBvvVCPGdXhERbw8JplOk+guuyXnrLkYRaH3bvTu
 h/LscQ5Er17nvlFPrh2seqbCQ2nJIJaBNkiwD8Ykmuqo8t+e1ckinjFiBy/jv5K6G+scOO5A920
 7eqHW/e4=
X-Gm-Gg: AZFdTZdgAqmawKVhrnbkLKNSSQ2/o0h+yQzTuth7Qwql9+Uw1YFlj1LBM9y41EXAfKb
 KGKXhvHhHwG2K1jBWn5FnZHfn7lqYo7rJ9gBlleFBhQbDfV2S4nD2vHqRNK65o0+tid2B6TpOAO
 qxDGmOOabSjjcORn1jTaX5c+Ib7/pd/wcVbaWkR+P0a1reO+XRPKTcEshooVPsQJCiCZh4Pr26J
 GACLy74fjvzarinAEql9Rta/qE90qZn0qBTU5CZAnAZsqAzkmsR2KmOFDhHgTS1bCQ2wso+2XOo
 Ebu1N7+7oY7OzOa+dgueLejjXDXVxmoD2PhrRF5OpN0YiH+116hVud3YE/KfNyZWJ+6+cCZP3VO
 XmUXsqBCco0iUplnoDIE0zsSMoC/dCt0lAo4Dko/XD6F65IA6KkNtgITbiDJqr3QHRyT6o5fhXu
 CmoeNW/jvOvzl9D+wBPbZ9/5VNhBYciOWX+bplQDv/T69ED/tluXcdeglwmY+hHyuCzikRlc4/y
 R0EpxoGaKdjEc+so6NR/jfQxtrQE7zTIwFMgcwQ1IZn6r/quLS5CGAu8KZ6nE1KD6DelYw+YPkY
 T9IGdxvB5L7zt/v8FX0V/8/MC4rm3VMFyCZMQg5K/L3mX/4ZCWGJ9loG3aVGPT2WiXsZd7D/eVi
 o55rILBwBIyyHQg==
X-Received: by 2002:a17:90b:4b89:b0:3b4:4024:70ae with SMTP id
 98e67ed59e1d1-3b440247281mr29233867a91.53.1796164981730; 
 Tue, 01 Dec 2026 14:43:01 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6cfebdbasm20739684a12.13.2026.12.01.14.43.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 14:43:01 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Jerin Jacob <jerinj@marvell.com>, Kiran Kumar K <kirankumark@marvell.com>,
 Nithin Dabilpuram <ndabilpuram@marvell.com>,
 Zhirun Yan <yanzhirun_163@163.com>,
 Amit Prakash Shukla <amitprakashs@marvell.com>
Subject: [PATCH 1/7] graph: fix double close of pcapng file
Date: Tue,  1 Dec 2026 14:41:34 -0800
Message-ID: <20261201224258.1962108-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201224258.1962108-1-stephen@networkplumber.org>
References: <20261201224258.1962108-1-stephen@networkplumber.org>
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

