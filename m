Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B93B606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 00:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iF1XdaXt
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 978F84024D;
	Thu, 24 Dec 2026 01:10:41 +0100 (CET)
Received: from mail-pj1-x1029.google.com (mail-pj1-x1029.google.com
 [IPv6:2607:f8b0:4864:20::1029])
 by mails.dpdk.org (Postfix) with ESMTPS id 476C540234
 for <dev@dpdk.org>; Thu, 24 Dec 2026 01:10:40 +0100 (CET)
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3bbf7ca2ef8so394719a91.1
 for <dev@dpdk.org>; Wed, 23 Dec 2026 16:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798071038;
 x=1798675838; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5a4ts76lBNBNROY449MAmXpqk6dSfAjz1r983mWCMzo=;
 b=iF1XdaXtEPb39yQpqZrEIrTk3aSkISs0sibNw9DQNxBsxZPmce00M0dopFaEqE7EF1
 +ao6ctVvY9iq4oz2yx8uvonh0sIf/IN3IpANHSQW2/sorObAEIhr1Tg0uZo4ifnCSNMM
 U04cJMr0YgQhljnE8EBi6n1XRHFkGWi9y+rV2JZkha4luDmTY45cqgNrX/Dw4Y1MAsWs
 1n0EV8ACgqQG0RJlHnmMHOQvza98eWuOI8hVxgpCYfFBTt9O/YVysOJUSMCc4rREdayN
 zqwV3cLFw0P69ZBYCDJCz8JNFAwjqE/dnDCd1t/2YIpcO06perPmpgeVTAmIMTaJ1CA5
 RKTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798071038; x=1798675838;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5a4ts76lBNBNROY449MAmXpqk6dSfAjz1r983mWCMzo=;
 b=uzp86VhUW1oZNOXA0u43zTpmK2LMBBTuyoQBZWff7IB2QJhWcxs1RwDAiWEO0+RJct
 aZHTzXFWhZzjp5zVpm2Xe3n5idl/kfRQ5AgUXRUIYmm/3cge7KraVSN5/L7aEswQCHJb
 HRr2Vm27uw2eZzQKC8kukC5ZF26QdTCWwwu8SZlwgBiYb6erwqIbY25ZZT3eu1BM066v
 reAsHDI030hO3QGH/jCSRRxsjeqDEkowDsUvGIWKA7gOmZL/ElqGXgLwCm9mc/o62jxn
 ik3rUoKRN/BZrExHFBga49CvSwZEwFttkjq2lTHC2VbYRkdiD0Tgp9SuBVWYKpwrEb5+
 477A==
X-Gm-Message-State: AB4q+uH8OJJcxPYl2WRQGWQkHVEiwvd/0KwqLuNFnnZvQiLFBYCCMwL0
 Qr4waqhQPkjY20CelHcsDVims6Z81q1vZkYmFc1mxhvypbFveTARRfxwayQGHHLEzp9QX11c9e7
 GKM/lKqg=
X-Gm-Gg: AZFdTZdNUhx7jpwNkx+JX70qE6tQ2I87anBxSaQ0CwhOa56Ddu8jd79ODClnN7xG2qc
 gucbMBHVGuv8eawrJQ/kL4Y2+8fX3fdZ3C9iGb99CKfNAbpKwFvU2jitS3hm29ZlwF8ckocyBvo
 N+AxooIQKnroCOl8aanpkhjQ23DHAcz/1WHEIj+QU8UvlShBZh9EfvtFmmNh/ZuBOkLH2LcKs0J
 A+cdDXDRfpZ2g3V8skNWprKkvf9UHvIu3R63/kvbKq0gnv5vwF6JUmB93I6iPKZtLvtwwH9/n8A
 hAEeoCg24A++ucwyUWoiTieOFO1VA5vdtf2NEWUC9sGsOOvNQmLeRkwxlJxYL6ccQOsw+K92PRy
 qpaxwmph4VbNDoKJOjPaPMc0HNoSeBNRYkCdkirswKMpg187qFBZCW3T7T8Yp/txmZOtyCR4t3l
 PnLjv5CZ9mFl1VUGtQERNp3GxIu/bAkYGW0Fg86zxsvDk4aUW/tlO0untVhCmTDKZJUqchXDdh7
 +z5JWXSji3GQRhEJ9JtvDEhrlctcJ7O5fiDx5/JpXsGAYHIxwVp3u7ejV7xL+chiU+Gb/iFcpX6
 caqwcIUpzCa7NA4kovXbCEvFixg+x0R3h0wIcBDD710QmfvOkViPuOqV9U2A0p5qnI4d+VWRcQT
 kfg8oARfyA61bXg==
X-Received: by 2002:a17:90a:d60c:b0:3bb:a34c:ee8c with SMTP id
 98e67ed59e1d1-3bbbb4a15b7mr6175535a91.12.1798071038313; 
 Wed, 23 Dec 2026 16:10:38 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb8c08bab0sm10077675a91.3.2026.12.23.16.10.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 16:10:37 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [RFC] doc: add commit message tag for static analysis scanners
Date: Wed, 23 Dec 2026 16:09:19 -0800
Message-ID: <20261224001035.226516-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

Defects found by the cloud scanning service carry a dedicated tag, but
other static analysis tools are also run against DPDK and their
findings have no standard tag. There is no way to tell from the commit
log that a patch came from a scanner, or which one reported it.

Add a "Scanner issue:" tag naming the tool, optionally followed by the
issue identifier the tool assigned. The tag goes after the bug tracker
ID and ahead of the commit reference tag. Existing tags are unchanged.

check-git-log.sh validates the tool name against a list of known
scanners so that a misspelled name is caught. Identifiers are tool
specific and are not checked. Since the reports are often not public,
the commit message must still describe the defect on its own.

The know scanner list comes what has been in recent reports.
As new scanners arise the list can grow.
Coverity will continue to use its own format, since there are
pre-existing tools that look for it.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 devtools/check-git-log.sh           | 30 ++++++++++++++++++----------
 doc/guides/contributing/patches.rst | 31 +++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+), 10 deletions(-)

diff --git a/devtools/check-git-log.sh b/devtools/check-git-log.sh
index 45a58fab4f..26f981bd3e 100755
--- a/devtools/check-git-log.sh
+++ b/devtools/check-git-log.sh
@@ -54,7 +54,9 @@ fixes=$(git log --format='%h %s' --reverse $range | grep -i ': *fix' | cut -d' '
 stablefixes=$($selfdir/git-log-fixes.sh $range | sed '/(N\/A)$/d'  | cut -d' ' -f2)
 tags=$(git log --format='%b' --reverse $range | grep -i -e 'by *:' -e 'fix.*:')
 bytag='\(Reported\|Suggested\|Signed-off\|Acked\|Reviewed\|Tested\)-by:'
-reltag='Coverity issue:\|Bugzilla ID:\|Fixes:\|Cc:'
+reltag='Coverity issue:\|Bugzilla ID:\|Scanner issue:\|Fixes:\|Cc:'
+# static analysis tools recognized in the 'Scanner issue:' tag
+scanners='Anthropic\|CodeQL\|Klocwork\|PVS-Studio\|Svace'
 
 failure=false
 
@@ -166,6 +168,13 @@ bad=$(echo "$tags" |
 	sed 's,^.,\t&,')
 [ -z "$bad" ] || { printf "Wrong tag:\n$bad\n" && failure=true;}
 
+# check scanner name in 'Scanner issue:' tag, the issue ID is tool specific
+bad=$(echo "$bodylines" | grep '^Scanner issue:' |
+	grep -v "^Scanner issue: \($scanners\)\( .*\)\?$" |
+	sed 's,^,\t,')
+[ -z "$bad" ] || { printf "Unknown scanner name (known: $(echo "$scanners" | tr -d '\\\\' | tr '|' ' ')):\n$bad\n"\
+	&& failure=true;}
+
 # check missing Coverity issue: tag
 bad=$(for commit in $commits; do
 	body=$(git log --format='%b' -1 $commit)
@@ -228,15 +237,16 @@ bad=$(for commit in $commits; do
 	awk -v subject="$(git log --format='\t%s' -1 $commit)" 'BEGIN{
 		SEQ[0] = "Coverity issue";
 		SEQ[1] = "Bugzilla ID";
-		SEQ[2] = "Fixes";
-		SEQ[3] = "Cc";
-		SEQ[4] = "^$";
-		SEQ[5] = "Reported-by";
-		SEQ[6] = "Suggested-by";
-		SEQ[7] = "Signed-off-by";
-		SEQ[8] = "Acked-by";
-		SEQ[9] = "Reviewed-by";
-		SEQ[10] = "Tested-by";
+		SEQ[2] = "Scanner issue";
+		SEQ[3] = "Fixes";
+		SEQ[4] = "Cc";
+		SEQ[5] = "^$";
+		SEQ[6] = "Reported-by";
+		SEQ[7] = "Suggested-by";
+		SEQ[8] = "Signed-off-by";
+		SEQ[9] = "Acked-by";
+		SEQ[10] = "Reviewed-by";
+		SEQ[11] = "Tested-by";
 		latest = 0;
 		chronological = 0;
 	}
diff --git a/doc/guides/contributing/patches.rst b/doc/guides/contributing/patches.rst
index f4996fd195..ad86f2c414 100644
--- a/doc/guides/contributing/patches.rst
+++ b/doc/guides/contributing/patches.rst
@@ -337,6 +337,36 @@ For example::
     ---
     Cc: author@example.com
 
+
+Other static analysis tools are also run against DPDK,
+by their vendors or by users of those tools.
+When fixing an issue reported by one of these,
+name the tool in a ``Scanner issue:`` tag,
+followed by the issue identifier if the tool assigns one::
+
+    doc: fix some parameter description
+
+    Update the docs, fixing description of some parameter.
+
+    Scanner issue: Svace
+    Fixes: abcdefgh1234 ("doc: add some parameter")
+
+    Signed-off-by: Alex Smith <alex.smith@example.com>
+
+Example with an identifier::
+
+    Scanner issue: Anthropic ANT-2026-JPXXS2QY
+
+The tool name is checked against a list of known scanners
+in ``devtools/check-git-log.sh``, so that typos are caught.
+Add the name to that list when reporting from a new tool.
+The identifier is specific to each tool and is not checked.
+
+Reports from these tools are often not public,
+so the commit message must still describe the defect on its own.
+A reader without access to the report should understand
+what was wrong and why the change fixes it.
+
 Patch for Stable Releases
 ~~~~~~~~~~~~~~~~~~~~~~~~~
 
@@ -385,6 +415,7 @@ Example of proper tag sequence::
 
      Coverity issue:
      Bugzilla ID:
+     Scanner issue:
      Fixes:
      Cc:
 
-- 
2.53.0

