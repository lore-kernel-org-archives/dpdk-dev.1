Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBBA606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 00:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cy+55IQM
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E8DA04026D;
	Wed,  9 Dec 2026 01:06:12 +0100 (CET)
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com
 [209.85.214.175])
 by mails.dpdk.org (Postfix) with ESMTPS id C23224021E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 01:06:11 +0100 (CET)
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f3f8e00920so1998855ad.1
 for <dev@dpdk.org>; Tue, 08 Dec 2026 16:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796774770;
 x=1797379570; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oph9C2R0paarxoP41gll9Y415U5NB4ytYGh3S0UOkJs=;
 b=cy+55IQM1+29b5DlkxGfKTTtPeQrE+RKrKSbBpVKF+pyMks6a2fiVAJuADr4UKqLCD
 p8vBek0CjrRRCRdusdBMjxOrD/ge6+TMjRFO1BFZPVGLAMcTM0F/KSrI4C1+9CSzunMu
 5SOqMDuHt7uOxcUBzErPeabcJo/Y/YWPRRe41M2rmFMgEgy8FPKvDWV+srtStRsiRvK+
 GLL5D83ZEMmkzwNP/K9LNS7Jq8tAYJTyD9b01HMPA6qgGsVy3O2/dibolbKZJ05T87p6
 124hItg7dsP21HNrq2w/5lYERNEzZsE8XWc+22dqbLy0x7YSqMf+FSFOSjMUX79fqtE1
 oj7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796774770; x=1797379570;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oph9C2R0paarxoP41gll9Y415U5NB4ytYGh3S0UOkJs=;
 b=dTl0+yqGQ/IFLz6uoQauqVuMwYSSWzF2IBIfCX51pmtyMRkF+SWsts6bjHakNiVWN+
 L8JguI3q8IYrHbSk+dzgULxPjgeaAMe9mxHuOQftumtwj+U3CWSnWbQ2CO9QjZUjzVCt
 4wpcHZwE6phETJ0FEgEb+V0zy8Lo8+fg9J+Bj9IXp9Sx+XDBEz4Svm/QrnQfgkPH7WfG
 jMIyGUnyLBg5ZmvgxhuL5V5YC6DsPKJqR+zMTRLTrExDuEK4jmMAl373mFY7mMmHx8xp
 okprnCd1eUjjxl87xyGtVomdP2Xbvw16bUWSLs9gy2H/5cv7C6LbFFR9wA4DtGAazrOY
 Ai0A==
X-Gm-Message-State: AB4q+uFRM3f3tJDLhujhyquS3BzPTa/uP9DS5xuUNf8+J2WYMy3CedHW
 jvxtxP89eUEkRTrDE4wmYb8u9SVzEAycZ/E/tPrya12oGiQgb3FxSnhOKjxjLmcx+hIhQf2MTj9
 ZBOHKLVE=
X-Gm-Gg: AZFdTZeA5BdlqRp04KLHCxAXh1lI8hBoagyjSIlL2tVtEhLc/Ev/kUKBDMXNjrwPMg5
 AabRO1y6+DFcJIrKOlKN4sS2XYLNY+NM2E0ganHe08xNWpSdiedWG8hUNneJPmLodpuCUXlmCvD
 2s7VpqVclxnVSB/CWf32PX7QfwI9hIbkpSdIfAoYKnu1ppRBxiez1gGjfwPFeBYBl2qsHCnamK7
 Sq4I3/SX0cOihMwcZ2UVTGpMlwZCosVf+z0kiN3giOBKWfgCE3BoNGbl+Ihfve32sEaHpjglx8B
 WK+f7JjmmYjrtkHFZGFqZYCzUVRdKxiBbHcb3LI1W6qZOfnSUmumt6JiHzZMaTtnY7EUP/fUw2c
 Ofhrpd4Bt5p5WMrvDMnban09FEGLg1sE08WwToW7bwsH33u3ZYlVmvYnVqXS/xma1kAzNX9EkWf
 /rNVgDszWVlro3wfNq79MkHgIeq1fyk6hku4nR9Qla4KNw/ahgbz2/coC6VYG5GYA5dCOZek4o9
 ifAao+d+y3M2nm1XdVJLNGT06YoOqrQdKCvUMc/05rl/aai28gX3rGQ7CzK0n0etK0kfg47p/UB
 7ry6HUR4DDCn7L4uV5bjUEDahQZHnm0HG06c3qto7MIGPlOyXp0EVVI83pPqf/RHrEBw
X-Received: by 2002:a17:903:1b44:b0:2e9:6333:fba8 with SMTP id
 d9443c01a7336-2f42c55a4d1mr6792895ad.16.1796774770053; 
 Tue, 08 Dec 2026 16:06:10 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c3de7f2sm3884385ad.47.2026.12.08.16.06.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 16:06:09 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Nithin Dabilpuram <ndabilpuram@marvell.com>,
 Kiran Kumar K <kirankumark@marvell.com>,
 Sunil Kumar Kori <skori@marvell.com>, Satha Rao <skoteshwar@marvell.com>,
 Harman Kalra <hkalra@marvell.com>, Satheesh Paul <psatheesh@marvell.com>,
 Jerin Jacob <jerinj@marvell.com>
Subject: [PATCH] net/cnxk: fix out of bounds read parsing devargs
Date: Tue,  8 Dec 2026 16:05:00 -0800
Message-ID: <20261209000608.1545318-1-stephen@networkplumber.org>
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

Found while looking a places in DPDK with buggy string parsing.

In this driver, three devargs parsers split a '/' separated list of hex
fields with strtol(), then stepped the end pointer over the separator
without looking at it. Given fewer fields than expected, that pointer
is on the terminating NUL and incrementing it reads past the string.
ASan trips on sdp_channel_mask=0x700, with the '/0xf00' left off.

Check the separator is there before skipping it, and require a digit
in each field. Parse with strtoul() so the range checks see the value
as typed rather than truncated to uint16_t.

While here, the two channel parsers differed only in the width
allowed, so share one helper, and enforce the 1-4095 range both
already document. inl_cpt_channel took 13 bits, but the channel is a
12 bit field: npc_mcam_set_channel() masks the value with
GENMASK(11, 0) when writing the MCAM entry, so anything above 4095
was silently truncated. Zero was accepted by both, where a zero mask
leaves the MCAM entry matching every channel.

Fixes: 5bffab53f16d ("net/cnxk: support pre L2 switch header type")
Fixes: 18652b0f78d7 ("net/cnxk: add devargs for configuring SDP channel mask")
Fixes: c91d30f46d4c ("net/cnxk: support configuring channel mask via devargs")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/cnxk/cnxk_ethdev.h         |  2 +
 drivers/net/cnxk/cnxk_ethdev_devargs.c | 64 ++++++++++++++++++--------
 drivers/net/cnxk/cnxk_ethdev_sec.c     | 19 ++++----
 3 files changed, 56 insertions(+), 29 deletions(-)

diff --git a/drivers/net/cnxk/cnxk_ethdev.h b/drivers/net/cnxk/cnxk_ethdev.h
index f99bfdb89c..ba979274a6 100644
--- a/drivers/net/cnxk/cnxk_ethdev.h
+++ b/drivers/net/cnxk/cnxk_ethdev.h
@@ -775,6 +775,8 @@ void *cnxk_nix_fastpath_lookup_mem_get(void);
 /* Devargs */
 int cnxk_ethdev_parse_devargs(struct rte_devargs *devargs,
 			      struct cnxk_eth_dev *dev);
+int cnxk_devargs_chan_mask(const char *value, unsigned long max,
+			   uint16_t *chan, uint16_t *mask);
 
 /* Debug */
 int cnxk_nix_dev_get_reg(struct rte_eth_dev *eth_dev,
diff --git a/drivers/net/cnxk/cnxk_ethdev_devargs.c b/drivers/net/cnxk/cnxk_ethdev_devargs.c
index ea18090919..9d57e4e5ea 100644
--- a/drivers/net/cnxk/cnxk_ethdev_devargs.c
+++ b/drivers/net/cnxk/cnxk_ethdev_devargs.c
@@ -159,15 +159,22 @@ parse_pre_l2_hdr_info(const char *key, const char *value, void *extra_args)
 {
 	struct flow_pre_l2_size_info *info =
 		(struct flow_pre_l2_size_info *)extra_args;
-	char *tok1 = NULL, *tok2 = NULL;
-	uint16_t off, off_mask, dir;
+	char *tok1 = NULL, *tok2 = NULL, *end = NULL;
+	unsigned long off, off_mask, dir;
 
 	RTE_SET_USED(key);
-	off = strtol(value, &tok1, 16);
-	tok1++;
-	off_mask = strtol(tok1, &tok2, 16);
-	tok2++;
-	dir = strtol(tok2, 0, 16);
+
+	/* Expected format is "off/off_mask/dir", all in hex. */
+	off = strtoul(value, &tok1, 16);
+	if (tok1 == value || *tok1 != '/')
+		return -EINVAL;
+	off_mask = strtoul(tok1 + 1, &tok2, 16);
+	if (tok2 == tok1 + 1 || *tok2 != '/')
+		return -EINVAL;
+	dir = strtoul(tok2 + 1, &end, 16);
+	if (end == tok2 + 1 || *end != '\0')
+		return -EINVAL;
+
 	if (off >= 256 || off_mask < 1 || off_mask >= 256 || dir > 1)
 		return -EINVAL;
 	info->pre_l2_size_off = off;
@@ -261,23 +268,44 @@ parse_skip_size_info(const char *key, const char *value, void *extra_args)
 	return 0;
 }
 
+/* Parse a "chan/mask" pair, both in hex, both in 1..max. */
+int
+cnxk_devargs_chan_mask(const char *value, unsigned long max, uint16_t *chan,
+		       uint16_t *mask)
+{
+	unsigned long c, m;
+	char *next = NULL, *end = NULL;
+
+	c = strtoul(value, &next, 16);
+	if (next == value || *next != '/')
+		return -EINVAL;
+	m = strtoul(next + 1, &end, 16);
+	if (end == next + 1 || *end != '\0')
+		return -EINVAL;
+
+	if (c < 1 || c > max || m < 1 || m > max)
+		return -EINVAL;
+
+	*chan = c;
+	*mask = m;
+
+	return 0;
+}
+
 static int
 parse_sdp_channel_mask(const char *key, const char *value, void *extra_args)
 {
-	RTE_SET_USED(key);
-	uint16_t chan = 0, mask = 0;
-	char *next = 0;
+	struct sdp_channel *sdp_chan = extra_args;
+	int rc;
 
-	/* next will point to the separator '/' */
-	chan = strtol(value, &next, 16);
-	mask = strtol(++next, 0, 16);
+	RTE_SET_USED(key);
 
-	if (chan > GENMASK(11, 0) || mask > GENMASK(11, 0))
-		return -EINVAL;
+	rc = cnxk_devargs_chan_mask(value, GENMASK(11, 0), &sdp_chan->channel,
+				    &sdp_chan->mask);
+	if (rc)
+		return rc;
 
-	((struct sdp_channel *)extra_args)->channel = chan;
-	((struct sdp_channel *)extra_args)->mask = mask;
-	((struct sdp_channel *)extra_args)->is_sdp_mask_set = true;
+	sdp_chan->is_sdp_mask_set = true;
 
 	return 0;
 }
diff --git a/drivers/net/cnxk/cnxk_ethdev_sec.c b/drivers/net/cnxk/cnxk_ethdev_sec.c
index d208569168..386170e951 100644
--- a/drivers/net/cnxk/cnxk_ethdev_sec.c
+++ b/drivers/net/cnxk/cnxk_ethdev_sec.c
@@ -715,20 +715,17 @@ parse_selftest(const char *key, const char *value, void *extra_args)
 static int
 parse_inl_cpt_channel(const char *key, const char *value, void *extra_args)
 {
-	RTE_SET_USED(key);
-	uint16_t chan = 0, mask = 0;
-	char *next = 0;
+	struct inl_cpt_channel *cpt_chan = extra_args;
+	int rc;
 
-	/* next will point to the separator '/' */
-	chan = strtol(value, &next, 16);
-	mask = strtol(++next, 0, 16);
+	RTE_SET_USED(key);
 
-	if (chan > GENMASK(12, 0) || mask > GENMASK(12, 0))
-		return -EINVAL;
+	rc = cnxk_devargs_chan_mask(value, GENMASK(11, 0), &cpt_chan->channel,
+				    &cpt_chan->mask);
+	if (rc)
+		return rc;
 
-	((struct inl_cpt_channel *)extra_args)->channel = chan;
-	((struct inl_cpt_channel *)extra_args)->mask = mask;
-	((struct inl_cpt_channel *)extra_args)->is_multi_channel = true;
+	cpt_chan->is_multi_channel = true;
 
 	return 0;
 }
-- 
2.53.0

