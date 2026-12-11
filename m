Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09524606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oGpowDwo
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 12686427D4;
	Fri, 11 Dec 2026 19:48:57 +0100 (CET)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by mails.dpdk.org (Postfix) with ESMTPS id B478A42E5F
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:48:49 +0100 (CET)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so1033953b3a.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797014928;
 x=1797619728; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xObD9mVxA0J4D2qr87jM0MXMyLavhO5xlNGZQ/CsbYM=;
 b=oGpowDwomozeCnnSGBGfRYHbQfb6hVifGiznsbRAfhUY2CJz0LenVSwPeCJmDKdpWS
 +JaU/hNQiryTsihn2egKDq1q9QEb0VF0Xm+CIzJzUfEPI09wgQtcWLQRNjDwkkAY+jsZ
 Jj9YmolYz5kXx2GxW7VLVYoaUekqXZ3B3lRP1WZL5Hfg6wc9mrVK73+riPhpbvx+GDfe
 J6XgXD762pmzJmyXAhJFdTedKposVXkA2BSFI6xrmX62qpo27Wb+uaD+LnKXZUQg0UmF
 S+Ulisxy2S1O0wld8JsJW1J5yPh2CySzCQGDMmYJf0dMV0O1QTDXeOvwZuzrN9Lepsd6
 b13A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014928; x=1797619728;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xObD9mVxA0J4D2qr87jM0MXMyLavhO5xlNGZQ/CsbYM=;
 b=BQOAA9UDNYBrnei2MRseGobp+wpfwi7dTWKLz2M6eM/cy7gwYqwayyI41ytgDT47ZR
 O0giqBkjt9U19qLKJ3qCq1ejLF2ptO5au8e1Ol10YsebwgiR7V1Uiyi+wm4VArndLwhb
 lhkY4k/I6igpzwP0MDVH3fHXsTa9zHD3AfIZ9FLzSABTscKo1N/6rkDCLiAO16nIOSyC
 J4Vq1nXlu1MfDTJJUxMRyN7ZPX1P453GsAlPASOZH5JUbM10/Cdi7+ZG09BiXBXZLR/E
 G1IjdenvCMD+p7V4l3ct7IfWk6Oj80fwml9OWKZhD3ww3aQW+REUQaSQKm98XUN67t7Q
 I5qg==
X-Gm-Message-State: AB4q+uF2wk3WToZlpGpLilxDEck5zWytTLTEBhJTgVWtzml9U/NoA84R
 /IFROuh0Wzh5HhV7C7muxwbamfTFHEo+z86WM4DvKmi2xYdURnXlMdCSz90JgOudNXP+zp8NUxf
 1OCXbNwY=
X-Gm-Gg: AZFdTZc0FdlozwJFQ3H1KU/Zf208UDLJ5+OK7BPicjWm/yVxMwzyl/yz/GDYRb1rG2h
 wt4wzJlMQXXrjWw9chSNrtJsWfYOcm72KYhnQGNVy1JQFK0zIUbi8ikMZ2r38uTaTh7tfQiVJgm
 3Eh8R+SELh/mRcAtFdisRLyKcp8dDSAAYHx8CjaudThk6Pka33taPHFGhTphHfXKVVaamnbXRC8
 moOnDJ9FvrAgnAlEILdamRhc/cnRPGakCySYnSqJxPEM+IcPSantNI98olODjFEtKhImwIi/YhS
 4GGgm3P2A48Ddsw2k7EZpFBBsWNag/4T+cW6Gndmd6cohrbSg4GD1PPQcNzFfvg3rv2JmxRNM8H
 xA9Rm2YUOUVOeenbkRp29kafrpRuO+2w5LHmEEc1bdsktftPkApfDQuiK2oH9vHd7EPeQAdrvuf
 6LaHjjZBdxB7rHbnBtGJL1J1+uKzpe1ioiytfc4+AAoAUofxewPpQHxLyk6uN90l+OSNU5pntuc
 som2Cscd+GZezx1lSlNP0vs3pCEpEmkTUHs92yRPIRKI69QoAyGZ72mCv+hYCVgBekDyM9vV89W
 YIYVwQKcmssJzddYO+DMpdqT/Q7dNl99CRQOI8Dh7EM2G033Hwj7kIcMHyQC+0f33Mc2
X-Received: by 2002:a05:6a00:3002:b0:8e0:d2ac:6ecd with SMTP id
 d2e1a72fcca58-8e7c7abb9e7mr4138038b3a.15.1797014928201; 
 Fri, 11 Dec 2026 10:48:48 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f283f578sm2289356b3a.47.2026.12.11.10.48.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:48:47 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Sachin Saxena <sachin.saxena@nxp.com>,
 Hemant Agrawal <hemant.agrawal@nxp.com>
Subject: [PATCH v7 19/69] raw/skeleton: use kvargs numeric helpers
Date: Fri, 11 Dec 2026 10:45:34 -0800
Message-ID: <20261211184829.1063545-20-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211184829.1063545-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261211184829.1063545-1-stephen@networkplumber.org>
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

The selftest argument is converted with atoi(), so a malformed value is
silently taken as zero. Make it a bool and use rte_kvargs_handle_bool,
which rejects anything which is not a recognized boolean and removes
the need for the separate range check on the result.

The boolean uses rte_kvargs_process_opt(), so that a bare key with no
value enables the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/raw/skeleton/skeleton_rawdev.c | 20 ++++----------------
 1 file changed, 4 insertions(+), 16 deletions(-)

diff --git a/drivers/raw/skeleton/skeleton_rawdev.c b/drivers/raw/skeleton/skeleton_rawdev.c
index 6e99d35536..4e20952e47 100644
--- a/drivers/raw/skeleton/skeleton_rawdev.c
+++ b/drivers/raw/skeleton/skeleton_rawdev.c
@@ -658,22 +658,10 @@ skeleton_rawdev_destroy(const char *name)
 	return 0;
 }
 
-static int
-skeldev_get_selftest(const char *key __rte_unused,
-		     const char *value,
-		     void *opaque)
-{
-	int *flag = opaque;
-	if (value == NULL || opaque == NULL)
-		return -EINVAL;
-	*flag = atoi(value);
-	return 0;
-}
-
 static int
 skeldev_parse_vdev_args(struct rte_vdev_device *vdev)
 {
-	int selftest = 0;
+	bool selftest = false;
 	const char *name;
 	const char *params;
 
@@ -693,10 +681,10 @@ skeldev_parse_vdev_args(struct rte_vdev_device *vdev)
 				"Ignoring unsupported params supplied '%s'",
 				name);
 		} else {
-			int ret = rte_kvargs_process(kvlist,
+			int ret = rte_kvargs_process_opt(kvlist,
 					SKELETON_SELFTEST_ARG,
-					skeldev_get_selftest, &selftest);
-			if (ret != 0 || (selftest < 0 || selftest > 1)) {
+					rte_kvargs_handle_bool, &selftest);
+			if (ret != 0) {
 				SKELETON_PMD_ERR("%s: Error in parsing args",
 						 name);
 				rte_kvargs_free(kvlist);
-- 
2.53.0

