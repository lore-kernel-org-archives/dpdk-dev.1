Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8518C606A31F
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 21:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FXu9Q9tb
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 39C4442709;
	Sat,  5 Dec 2026 21:53:42 +0100 (CET)
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com
 [209.85.214.182])
 by mails.dpdk.org (Postfix) with ESMTPS id F2F79410E3
 for <dev@dpdk.org>; Sat,  5 Dec 2026 21:53:40 +0100 (CET)
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f11330e550so12671675ad.0
 for <dev@dpdk.org>; Sat, 05 Dec 2026 12:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796504019;
 x=1797108819; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fhqaWUIKA3AhEhSPUsrfyQ6IWVJ1+HADuCUlzMs9MsI=;
 b=FXu9Q9tb1iaf6zXf68DM8pa/OsXIxiZPHwsQelrz5g13lRdNfBIqewgKs+g7d6SH0X
 a/qbs9+OPF2ah4QBcfzFUvg2Ifna8b8E/ygjukAsN8aBrqsBhbqTeX9v/FsvI8AzxVLR
 GX8DVIb2RiNY2Ts/LdBuEur0srU1SJXkTMeUBTHhzpyZvf2rtfnjGtIU8/s2gaCdm4a6
 vTeDhAF4/kjtZJZ1iThD17RBW+cWeru7WjexUOaf43L7YyzZJYvOcYjK10AV4ARpC4ng
 pzHu9M5L0sFmAoRAcoYCt7+fwgtPC/dCt6OBpX/AAqFfSM4q4VU7ECfUiX3KjkdNIvVv
 HyFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796504019; x=1797108819;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fhqaWUIKA3AhEhSPUsrfyQ6IWVJ1+HADuCUlzMs9MsI=;
 b=SLvAy2EjrVmk5vEx60cKiYzkFZqO0PBQLumFcn+9norO3uLmOWG8dec3eozxmFuzUF
 neusuvI0E6Cm6UT9MJBe+FdIf6LGtqQ0i4m56d/xVBXG+Y3aKZM865V86cdVEgVtJqUb
 JhHqv/FDnh5iFSitb6wTonM7FuAKR0qxcPXy72z6Jhm0Tt/TjXM1FIMkAM5QRo+WdjpH
 DVffh8ljdo8lvD1iSr1ZxLmmKndu9rwhqOQaiFZlpABzKqYyBWENNQ9exu/GBnmm3lhV
 9WYqIxZ5UPBOQWG6ek4L5R7mv+d9l73Zzj0+pxe/fzjwB4nrbe+HqFSzt5bPYYm+eodI
 cXUw==
X-Gm-Message-State: AB4q+uEAarIchXgxTN9L/AZ6lSKzsjAs8jB0k8aXBPpVBLzW8AriCmjs
 +RPRxmieJhnNo7bpXmLXaRZ8aFg19yK4YJqNJdzY5HJbBvNaXpV81SNkqnkBa+mGqR3f+zmofz6
 tbIIb
X-Gm-Gg: AZFdTZe4czTVpoPfVHJVrLkYdND083Bw0kTrBn2DPfuT3UECOPXP7k8OpPYzq5eAvZW
 DRzMdF6PGbuqP4KBwbC+o7i2Bv+6adrmH3eTWuPdch9DU2yPNg4o9loxW52YH+G9na44h3LqYMQ
 N2tejjeWt884yAZL28HFo2D3DxCw5VcQzIirwsJzzRlLkd9vkkG08SO0dMS+577aUqqMdvsK4Qz
 Ay5Em9hxLP0G6Sj6Zwxl2+PjryxFUGy5TSz6pOeixUZwBUWsdnc+X+OO8fcexwdOWYHRgWVkjOt
 BsVwlOcQfTE0setiNPd0fccbNKA0TXbCeekuzzSjfWFVqjcHFODKJtnrA2f1vPZyNilkuShdrsY
 2rCK6EGvRhKQe4+qtlm+51uKoWAojtFl4vOiTavCLGgE2fzq8YpXQALkwUjNq7IGE2lahMn5O0p
 IQ9EEe4lUvHCPea4Fm9nvstpvAK+pvBJ4HDlA5hrawXjY6qTG/AgBbaRv44aKPDdbR6ZmhX1lW9
 HFI3PY1UukWTgVhEVro9boIEpWSrpTcfVRfik6rgVhnoOsz8mHZj7jIzXHKcEJ2PcWFXikku4Is
 mQd3/qe+qfSKd//FI0re8HTyf9gAdPtIZTNdVOhJre+EKAKZ77fllqhtVZn+GrLP+YGjkUt2Vyu
 x1N4xA1W8Cd/dHQ==
X-Received: by 2002:a17:90b:4c81:b0:3aa:f2c4:12e9 with SMTP id
 98e67ed59e1d1-3b5e0567a58mr5467812a91.3.1796504019365; 
 Sat, 05 Dec 2026 12:53:39 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6166c7c72sm2965998a91.3.2026.12.05.12.53.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 12:53:38 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Potnuri Bharat Teja <bharat@chelsio.com>
Subject: [PATCH v5 65/68] net/cxgbe: use kvargs numeric helpers
Date: Sat,  5 Dec 2026 12:50:36 -0800
Message-ID: <20261205205221.1131118-66-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205205221.1131118-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205205221.1131118-1-stephen@networkplumber.org>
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

check_devargs_handler() is a single handler shared by all five device
arguments, which dispatches on the key to decide how to parse the value.

The dispatch is done with strncmp(key, NAME, strlen(key)), which compares
only as many bytes as the key given by the user is long, so a short key
matches a longer name by prefix. That is harmless today because
rte_kvargs_process() has already selected the pairs by exact key, but it
means the handler cannot tell which argument it was called for except by
accident.

The filtermode and filtermask branch checks errno without clearing it
first, so a stale ERANGE from unrelated earlier code rejects a valid
mask. The boolean branch tests only for "1" and silently ignores
anything else, so "keep_ovlan=yes" leaves the default in place without
complaint.

Pass the handler to cxgbe_get_devargs() instead of having one handler
work out what it was called for: rte_kvargs_handle_hex32() for the two
masks, which are documented as hexadecimal, and rte_kvargs_handle_bool()
for the three flags.

The masks are still read as hexadecimal with or without a 0x prefix, so
"filtermode=44" is unchanged. The flags now also accept "y", "yes",
"on" and "true" as well as "1", and a value which is not a boolean at
all is rejected rather than ignored. A bare "keep_ovlan" with no
value now enables the flag, as elsewhere in the series, so the
boolean keys go through rte_kvargs_process_opt().

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/cxgbe/cxgbe_main.c | 44 ++++++++++------------------------
 1 file changed, 12 insertions(+), 32 deletions(-)

diff --git a/drivers/net/cxgbe/cxgbe_main.c b/drivers/net/cxgbe/cxgbe_main.c
index 2ed21f2d66..b99704ef5e 100644
--- a/drivers/net/cxgbe/cxgbe_main.c
+++ b/drivers/net/cxgbe/cxgbe_main.c
@@ -744,36 +744,11 @@ void cxgbe_print_port_info(struct adapter *adap)
 	}
 }
 
-static int check_devargs_handler(const char *key, const char *value, void *p)
-{
-	if (!strncmp(key, CXGBE_DEVARG_CMN_KEEP_OVLAN, strlen(key)) ||
-	    !strncmp(key, CXGBE_DEVARG_CMN_TX_MODE_LATENCY, strlen(key)) ||
-	    !strncmp(key, CXGBE_DEVARG_VF_FORCE_LINK_UP, strlen(key))) {
-		if (!strncmp(value, "1", 1)) {
-			bool *dst_val = (bool *)p;
-
-			*dst_val = true;
-		}
-	}
-
-	if (!strncmp(key, CXGBE_DEVARG_PF_FILTER_MODE, strlen(key)) ||
-	    !strncmp(key, CXGBE_DEVARG_PF_FILTER_MASK, strlen(key))) {
-		u32 *dst_val = (u32 *)p;
-		char *endptr = NULL;
-		u32 arg_val;
-
-		arg_val = strtoul(value, &endptr, 16);
-		if (errno || endptr == value)
-			return -EINVAL;
-
-		*dst_val = arg_val;
-	}
-
-	return 0;
-}
-
+/* A boolean key may be given with no value, which rte_kvargs_process()
+ * rejects before the handler sees it, so those use the _opt variant.
+ */
 static int cxgbe_get_devargs(struct rte_devargs *devargs, const char *key,
-			     void *p)
+			     arg_handler_t handler, void *p, bool optional)
 {
 	struct rte_kvargs *kvlist;
 	int ret = 0;
@@ -788,7 +763,10 @@ static int cxgbe_get_devargs(struct rte_devargs *devargs, const char *key,
 	if (!rte_kvargs_count(kvlist, key))
 		goto out;
 
-	ret = rte_kvargs_process(kvlist, key, check_devargs_handler, p);
+	if (optional)
+		ret = rte_kvargs_process_opt(kvlist, key, handler, p);
+	else
+		ret = rte_kvargs_process(kvlist, key, handler, p);
 
 out:
 	rte_kvargs_free(kvlist);
@@ -807,7 +785,8 @@ static void cxgbe_get_devargs_int(struct adapter *adap, bool *dst,
 	if (!pdev)
 		return;
 
-	ret = cxgbe_get_devargs(pdev->device.devargs, key, &devarg_value);
+	ret = cxgbe_get_devargs(pdev->device.devargs, key,
+				rte_kvargs_handle_bool, &devarg_value, true);
 	if (ret)
 		return;
 
@@ -825,7 +804,8 @@ static void cxgbe_get_devargs_u32(struct adapter *adap, u32 *dst,
 	if (!pdev)
 		return;
 
-	ret = cxgbe_get_devargs(pdev->device.devargs, key, &devarg_value);
+	ret = cxgbe_get_devargs(pdev->device.devargs, key,
+				rte_kvargs_handle_hex32, &devarg_value, false);
 	if (ret)
 		return;
 
-- 
2.53.0

