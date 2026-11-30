Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38BE5606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NTvl6+Au
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 208FF40658;
	Mon, 30 Nov 2026 22:52:15 +0100 (CET)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by mails.dpdk.org (Postfix) with ESMTPS id CF9914027B
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:09 +0100 (CET)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so8049098b3a.2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075528;
 x=1796680328; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wNakTWXwYwcvYqWX1He6nsFMtZd0Lh44AjoTBpl7mMU=;
 b=NTvl6+Au/FfskXYpenUcHtxXU2lsE6DvZFGV3hZwfhCHtz/rr6+DBv1J9I6WZ7IBN5
 TS6xCdkO8Oo76y8oqjK8w2VAVnvq6A57iiujRTsc87TlA5OajalJhN35ETCbDyoxPOw8
 A/72IjZKlZClY73IumxPjksN3yAw2j23heU1Alq7Oj5GSeclgoYUWoMoh6zUCzgMlGfT
 dn4M1ragG6qZCSCqm4P9zgmVAVT+jEFVdB+TIGy0+WDRrpVNkySdVaWdwvrZlK86cv6r
 pASq3tD80Gl6p0826PNXZJHFdpxw8pNks0Sl+wKqVUwq+UCOQFMo2BHQiFzmfY5Jd3BS
 ojzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075528; x=1796680328;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wNakTWXwYwcvYqWX1He6nsFMtZd0Lh44AjoTBpl7mMU=;
 b=c+y0zVJbo0pNjPi/cQLZiQ+yecnp4g3DKVOljkiR6p5ZeBVb14QugR1pZHPwj1HZmW
 Y+3IbH/a2FxmoQoTL0EJmjqpDtZbA59t6SlgBjpJ+fvbCafAvglL/n4jegGOM2oXfjZm
 D+OZW4XBVzT5NR1Ca4ijdtID6/ouF5rU81t2HFnf03mFNh9oHv9FDQ+RaS70B7Z3su2A
 koLZbM/SK0UorTIcHAi4yUw4gT7mykl9dfxC++f8HbqFmcy0X3jS6+JyJwEst22jDlQf
 Y54RdlFdmFVYOym6ckEebFanJiNQ9KceSBAQpJK/gyNNT+phk7ola+JAzmyGNIlxBNZa
 vwPw==
X-Gm-Message-State: APuU4Z9l06AO6SHXhcI+M4kZqP4Pxuy8OAE0cE4tUqifRZRfNwyJXE4f
 zRCEsGcASaiPdUsq/WjqroqktHR8uZxA4ttFuteGCOMp71bi1xsYEiGWS0W+2RoN5Y1M6T0PiWA
 zIQ5+aQI=
X-Gm-Gg: AZFdTZfMsi9fhFDh8mwlfGEiAGsTcaQAq5RSymAD9pmOD2RM8pyimMLpTZXId5Hti6k
 QZN8iUNrEqL9VcYPcyuMakWdvW13s/+i7n+xzObgr3rKNd/Bz/WeWzV7ILpeyfJkOqk3lOF4ZN3
 gnV+h1LiOtcgCnMBOq9+0kCM2lOHbAtQX8rC3DxEaXxqHiMmOMc3Xm7tx71xVJYMUuxSaoHZYic
 w1qxNqnrY4PUYXNt2ZwzT9KrpgckTjl+5W4Vy/xzaIAmHmmksY/YZlfk7S0VQ2CY4dULOl1fCxl
 4Bf2vIg5a9ZEZvSWpOdDtEypp02eBu02vpMO3e7AQFysoIzh+VlbB2nAglow8FNw7F1fxsPdPkC
 lFjeclf5f9KRiGMPlcwr5pmvau4auBo8x2wpwcDrT61bh2/rwBLCYXjS+rWAKY45NQsUXo7DusM
 21CBARczV7OliDg1M43RcP1GsarjvLCrV2JC/GVqxZI0DYc7n9nLBx8jb++uOsPuk1MvXpBZIUN
 3hvKkncYqJY8HaA85Qpws0KS4heuG36hrdxKBZ1+znSxJeeHHk8fxHvNZmCVecwOekA8p/r14bJ
 45jaiN+gTw1eQk0BUZytVEGu8yglaEUl9FcU9U48aWe/fRS4emBVAGxjYPku4tQneNUe
X-Received: by 2002:a05:6a21:880a:b0:400:aa18:3206 with SMTP id
 adf61e73a8af0-4014bc55764mr29507420637.30.1796075528279; 
 Mon, 30 Nov 2026 13:52:08 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:08 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Radu Nicolau <radu.nicolau@intel.com>, stable@dpdk.org,
 stephen@networkplumber.org
Subject: [PATCH v2 03/38] examples/ipsec-secgw: remove dead code
Date: Mon, 30 Nov 2026 13:49:09 -0800
Message-ID: <20261130215203.886245-4-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130215203.886245-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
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

From: Radu Nicolau <radu.nicolau@intel.com>

rte_panic() does not return, so the goto statements following it
in parse_cfg_file() and the error_exit cleanup block are unreachable.
Remove them.

Bugzilla ID: 2144
Fixes: 0d547ed03717 ("examples/ipsec-secgw: support configuration file")
Cc: stable@dpdk.org
Cc: stephen@networkplumber.org
Signed-off-by: Radu Nicolau <radu.nicolau@intel.com>
---
 examples/ipsec-secgw/parser.c | 40 +++++++----------------------------
 1 file changed, 8 insertions(+), 32 deletions(-)

diff --git a/examples/ipsec-secgw/parser.c b/examples/ipsec-secgw/parser.c
index 29c4d3cb3d..fda6384e5a 100644
--- a/examples/ipsec-secgw/parser.c
+++ b/examples/ipsec-secgw/parser.c
@@ -434,15 +434,11 @@ parse_cfg_file(const char *cfg_filename)
 	uint32_t line_num = 0;
 	struct parse_status status = {0};
 
-	if (f == NULL) {
+	if (f == NULL)
 		rte_panic("Error: invalid file descriptor %s\n", cfg_filename);
-		goto error_exit;
-	}
 
-	if (cl == NULL) {
+	if (cl == NULL)
 		rte_panic("Error: cannot create cmdline instance\n");
-		goto error_exit;
-	}
 
 	cfg_sp_add_rule.data = &status;
 	cfg_sa_add_rule.data = &status;
@@ -460,12 +456,10 @@ parse_cfg_file(const char *cfg_filename)
 
 		line_num++;
 
-		if (strlen(oneline) > 1022) {
+		if (strlen(oneline) > 1022)
 			rte_panic("%s:%u: error: "
 				"the line contains more characters the parser can handle\n",
 				cfg_filename, line_num);
-			goto error_exit;
-		}
 
 		/* process comment char '#' */
 		if (oneline[0] == '#')
@@ -478,47 +472,37 @@ parse_cfg_file(const char *cfg_filename)
 		/* process line concatenator '\' */
 		pos = strchr(oneline, 92);
 		if (pos != NULL) {
-			if (pos != oneline+strlen(oneline) - 2) {
+			if (pos != oneline+strlen(oneline) - 2)
 				rte_panic("%s:%u: error: "
 					"no character should exist after '\\'\n",
 					cfg_filename, line_num);
-				goto error_exit;
-			}
 
 			*pos = '\0';
 
-			if (strlen(oneline) + strlen(str) > 1022) {
+			if (strlen(oneline) + strlen(str) > 1022)
 				rte_panic("%s:%u: error: "
 					"the concatenated line contains more characters the parser can handle\n",
 					cfg_filename, line_num);
-				goto error_exit;
-			}
 
 			strcpy(str + strlen(str), oneline);
 			continue;
 		}
 
 		/* copy the line to str and process */
-		if (strlen(oneline) + strlen(str) > 1022) {
+		if (strlen(oneline) + strlen(str) > 1022)
 			rte_panic("%s:%u: error: "
 				"the line contains more characters the parser can handle\n",
 				cfg_filename, line_num);
-			goto error_exit;
-		}
 		strcpy(str + strlen(str), oneline);
 
 		str[strlen(str)] = '\n';
-		if (cmdline_parse(cl, str) < 0) {
+		if (cmdline_parse(cl, str) < 0)
 			rte_panic("%s:%u: error: parsing \"%s\" failed\n",
 				cfg_filename, line_num, str);
-			goto error_exit;
-		}
 
-		if (status.status < 0) {
+		if (status.status < 0)
 			rte_panic("%s:%u: error: %s", cfg_filename,
 				line_num, status.parse_msg);
-			goto error_exit;
-		}
 
 		memset(str, 0, 1024);
 	} while (1);
@@ -531,12 +515,4 @@ parse_cfg_file(const char *cfg_filename)
 	sp6_sort_arr();
 
 	return 0;
-
-error_exit:
-	if (cl)
-		cmdline_stdin_exit(cl);
-	if (f)
-		fclose(f);
-
-	return -1;
 }
-- 
2.53.0

