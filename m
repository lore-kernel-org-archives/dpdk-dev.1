Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8544606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PgXLClXK
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E5A9140A6F;
	Mon, 30 Nov 2026 01:28:09 +0100 (CET)
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com
 [209.85.215.180])
 by mails.dpdk.org (Postfix) with ESMTPS id 512A44067A
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:06 +0100 (CET)
Received: by mail-pg1-f180.google.com with SMTP id
 41be03b00d2f7-cdb1199bfd8so4495562a12.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998485;
 x=1796603285; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3z7f+FGL7JozHMkqFKEoMN3HkfgbzS4EQx7azU3KJLY=;
 b=PgXLClXKeCvPP7KitV+md1lggd3r+XZ0x65kEFbAkWv/f9BmfM0LcSjV30zN2nDP8H
 KRWQMr8ZleooQJZS6e+uW5z8qqP75npA2dvyTyWlAhUsweqbvn2NiJ1PKw/A9FGElelp
 pvpuTg8gDdGsbB53nNbZ6NT8jOKr6vNIduZaSujoFYfictyWKmUCo54BlJLTHH1z/21j
 IDsWemszgEzikThIBMvbA23HX8YWUM5Nyd3zikiUNagp/lK2orTt3KHm0T188ziSu6TY
 NAp4ShVyYbAmGeFWyEvlE3amefjXKiKdHQypRO0g0nsXkQRloHFvRe8WI/w9NJyTrmpG
 NTlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998485; x=1796603285;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3z7f+FGL7JozHMkqFKEoMN3HkfgbzS4EQx7azU3KJLY=;
 b=RLClGYTEF5FPyds8ovnYc+BLuyuwJwBd9z09xCj9aw/Ln9ecYiTT5+lYFFrQf8OJOa
 YzRc7LewUR9XIx8qTQ4EcowvdELes957QVyCCDpP2WEYxnKBR5YdVvHVIhpwApRmI5gV
 E588TD/RPXpijaaenWOm8aFj5tXw7bOFP/AOWWoNgGOFwRUnnL2p6X2EoG6iK+atq0l7
 DLeFcwvmD1jXhpuTHYZE1hPutc4UEh8Nx5Ezof7FOSLKwJQ8XQAVa9bD7yQs41Nrde/D
 wsRCeD6FugOV5SabBHLXyH6Id2RZZh9q/T4nhgbsG6dKjBrSuWMsBriRRgPclYk5aFb7
 3e6A==
X-Gm-Message-State: APuU4Z/CTbPrCOGjXzfgf1WbjQLjY73qKof43PuonHVG5KY9ZTYNZfu4
 7qWvGUoyTXZtptasMiAaHnl7LPJ49FXSJt1bXdVizPUCOFVD13wGFJiNIl9T/37PlFlExagVXVL
 M8jNNCUU=
X-Gm-Gg: AZFdTZfHfEKFSQ98dybmv4OMKkvbZIaXyRg8DSoKRtWms1Y0b4p3ern6/fC+0p4NGJt
 M+LDnLmC0B/GYH3YJQ/IGmU4r7NTQKfpxRre66mjfaQf72ntSrXP505+4cBqPsR8zdpkwadp35d
 LnTIkyQWUY3vOVaEmKu0RvNN202TjCtntNMmJ4jKLX8mVDBTvWxQvwdwumT5Cgq6m6TedVo0AlU
 QLWwQhRGhL+dZx5pYezUsh4ucKjsbDdstkd5uVUrXPKQXVdPTxxnBl/c4uD22bvtFV0Q4OnRy6T
 fcfEb9lQ7trFCX2lYhwzzXkNANhPblCMUH1YkvsbfOAA47mCCrZypgI81/5iW9scl1RQCJQj6vx
 Jdgu2MhOpk/Hvl6DFCTRQraWgDdlcGg0Ks7nNKkGcyfuPkaGrHEUusD0cYVRnT8v8gntElCHPL1
 n0qvlRJdKAnr6JiyMiI/vwyD3Cs7eRfbGTM6+s1tMC6saVh6/mXheWjh47q47ZCj22zoXrM/jEp
 6o/a6GpeXE7P5i2+Q2RMK+j9aAdIhMmy9I6ZxCVFnHgGmLxIIE+galKd9/Q8Nrm6MW/mDpMaYie
 zTeFZXqSc1+E2VT5MrS4J0pTM0F9TpE1wES9t7iq0lzh72/MpVIUUD1jLvbAcPPOygFpObjq1Kh
 4jEkUHH18IeTmbg==
X-Received: by 2002:a17:90a:ec88:b0:3a4:6e84:e7f6 with SMTP id
 98e67ed59e1d1-3b41c7b572bmr29936885a91.5.1795998484735; 
 Sun, 29 Nov 2026 16:28:04 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:04 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Radu Nicolau <radu.nicolau@intel.com>, Akhil Goyal <gakhil@marvell.com>
Subject: [PATCH 08/37] examples/ipsec-secgw: remove unreachable config error
 path
Date: Sun, 29 Nov 2026 16:26:53 -0800
Message-ID: <20261130002752.2342213-9-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130002752.2342213-1-stephen@networkplumber.org>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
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

Clang reports eight unreachable statements in parse_cfg_file().
Each error check calls rte_panic() and then does "goto error_exit",
but rte_panic() does not return, so none of the gotos can be taken
and the error_exit cleanup block is never entered.

Remove the dead gotos and the orphaned label. Error handling is
unchanged: rte_panic() still aborts on a bad config file.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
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

