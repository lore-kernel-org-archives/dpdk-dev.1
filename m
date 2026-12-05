Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E182606A322
	for <dpdk-dev@archiver.kernel.org>; Sat,  5 Dec 2026 06:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QRxD3+1u
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8289F40EE5;
	Sat,  5 Dec 2026 07:26:11 +0100 (CET)
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com
 [209.85.214.175])
 by mails.dpdk.org (Postfix) with ESMTPS id 5CA1B40E4C
 for <dev@dpdk.org>; Sat,  5 Dec 2026 07:26:07 +0100 (CET)
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f0464dd6b6so11606775ad.1
 for <dev@dpdk.org>; Fri, 04 Dec 2026 22:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796451966;
 x=1797056766; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/CZPOMeZ04ENQbp+1Tk1ly+GnL98RbKuJ5itrALlEwk=;
 b=QRxD3+1uqRQy1Ljg6xZsPTGJIxUE143xwef7R2n3IZuVSNgrwYhXNaSt6dvv2mLhL5
 EUf4kmTsbfZ1E+7NokcMPNVLRgy7UDZO/vaSOXy0qgfuIljREzw07jTtzZ7EAYY6yU4F
 TX1Vse71GUTe0YyfOU2kI8YFnvi7bJwiEWd9CaPVlQBgvo7UryZYv6pSOwzQTYEKl8Up
 iGGAW7D1G9SHlmDpRDBqFloQ2PEy+4T8uDlJnbkPCWp7Fkme2D4SGByUXptBYS8eTnFB
 xGxbvPcsrSN48n5mrwfnJhoJP5uhbC1B6QL3P4cEA0aNqNCPMSx0Ews5pKWN5tKcv7+j
 v+Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451966; x=1797056766;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/CZPOMeZ04ENQbp+1Tk1ly+GnL98RbKuJ5itrALlEwk=;
 b=JPXM4utAUZeAVX37GejEiflTA09uON2JMBe9I0i13095uW7JTRPY1vdxsP/5AN3RRM
 hw0/DCVW0ILh3WElb7r8lAIjARJ5F0lSLmyfVJxRdPJrwev1MXrcllG0esWo1vbs/r6/
 7gTUEOAku9a8aMgsxpJNtEcYolKA5xXEns5++p8v+xyGxCIxsUHxBJs7aF6RA12tOgSF
 qjV5HUrFQtjTSfnw5nSx6jhF593i3D0xr6avlr8e1y/Rp5fgwU8rmkl1hf+IEiABzVBW
 9oBPN5SULUmovToBbLeX4OpJT0GQ/Aae0yD8frkAD2Asqk4x5zaQLpMTJ7yscH447y6c
 cx0Q==
X-Gm-Message-State: AB4q+uFnPPzB6COm7kYu5NMg4k+lzdHeJlOxwCs8xtNvY0588v7C1WPD
 //HY9PhTXR/Kk083C5sstRPUKQl4aR2lACReLyNxf8L7Mbp/Kb/htXE7yQvZAFlRdGvJtjyxBu/
 b/1JZgOQ=
X-Gm-Gg: AZFdTZem82Hwsd2f9P2gg63M/yFb8JLDQU+gN4hPbTIIBQ1x23smkTWpTZJc5cl6Xns
 rLy4tpjS7Hb1xR4sWHEI+cH4l0NRZymgNlzGu5qncZKkYC6HaRRdtfelsOEHmbi+ccvTayHfeOK
 8uYXAAW2Zwz6aQ71PTpbOO5W2CLqUOIenwHvg5JMPZfK4M6f4c9WsrnrldpxDbPMMqys+vdWZ/c
 56LXACUBqS6UHLWdLFuMYrmlj6To/wWJu6zbgYioQUYibGQ70aYvg0wCReR5PxfmAEM0dPdm4yN
 kk2ewi0G4JtFxGUPDs6mI9rjPLnZSMcwnxxTRjs6RLSJWj5rAf/8C0koX7ZgMYQw5og5dld7Ofh
 g+wHbjjfAv0EhYqBbqYgeIlXMRZHe2PnOw/eJawj3tj6Zb6yZ8AHb3acS7TTUYyB7VQvzC1SBmK
 T6k2iW+r1k+68BacIsEfSpPKQ2RUKDm62iQsDjKy18vmi6NDx5PFkouKjnwreIlZGclhMPEEr+H
 KGWtjs2s5PqvOPtznSNQk9KQxj/LwS26v6zWmjkro2rzNxN091zDjcn5NFGehfhlEV5Vf//hZCW
 NVQf+wBeepcqBUgXFLKN1NKq+XYd6MGQ8uJW0KLHthPmS8ol7AY9vvYPT8TKqxOnqdegvVwYvMY
 MqRkyGnGoLE7vkw==
X-Received: by 2002:a17:90b:3d4d:b0:3b5:48a4:de0c with SMTP id
 98e67ed59e1d1-3b5e06a4f22mr3737190a91.51.1796451965814; 
 Fri, 04 Dec 2026 22:26:05 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b6168d3e2fsm1162797a91.2.2026.12.04.22.26.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 22:26:05 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v4 15/68] vdpa/ifc: use kvargs numeric helpers
Date: Fri,  4 Dec 2026 22:19:52 -0800
Message-ID: <20261205062551.19553-16-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205062551.19553-1-stephen@networkplumber.org>
References: <20260914054912.755403-1-stephen@networkplumber.org>
 <20261205062551.19553-1-stephen@networkplumber.org>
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

parse_bool() checks errno without resetting it first, and rejects a
value above one with -1 rather than a negative errno. Both arguments
are booleans already stored in a bool, so the local handler adds
nothing over rte_kvargs_handle_bool().

Use rte_kvargs_process_opt(), so that a bare key with no value enables
the option.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/vdpa/ifc/ifcvf_vdpa.c | 24 ++++--------------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/drivers/vdpa/ifc/ifcvf_vdpa.c b/drivers/vdpa/ifc/ifcvf_vdpa.c
index 508174ad39..8ba011dfed 100644
--- a/drivers/vdpa/ifc/ifcvf_vdpa.c
+++ b/drivers/vdpa/ifc/ifcvf_vdpa.c
@@ -1454,22 +1454,6 @@ static struct rte_vdpa_dev_ops ifcvf_net_ops = {
 	.get_dev_type = ifcvf_get_device_type,
 };
 
-static int
-parse_bool(const char *key __rte_unused, const char *value, void *extra_args)
-{
-	char *endp = NULL;
-
-	if (value == NULL || extra_args == NULL || value[0] == '\0')
-		return -EINVAL;
-
-	unsigned long n = strtoul(value, &endp, 0);
-	if (*endp != '\0' || n > 1)
-		return -1;
-
-	*(bool *)extra_args = (n == 1);
-	return 0;
-}
-
 static int16_t
 ifcvf_pci_get_device_type(struct rte_pci_device *pci_dev)
 {
@@ -1636,8 +1620,8 @@ ifcvf_pci_probe(struct rte_pci_driver *pci_drv __rte_unused,
 		return 1;
 	}
 
-	ret = rte_kvargs_process(kvlist, IFCVF_VDPA_MODE, &parse_bool,
-			&vdpa_mode);
+	ret = rte_kvargs_process_opt(kvlist, IFCVF_VDPA_MODE,
+			rte_kvargs_handle_bool, &vdpa_mode);
 	if (ret < 0 || !vdpa_mode) {
 		rte_kvargs_free(kvlist);
 		return 1;
@@ -1730,8 +1714,8 @@ ifcvf_pci_probe(struct rte_pci_driver *pci_drv __rte_unused,
 	list->internal = internal;
 
 	if (rte_kvargs_count(kvlist, IFCVF_SW_FALLBACK_LM)) {
-		ret = rte_kvargs_process(kvlist, IFCVF_SW_FALLBACK_LM,
-				&parse_bool, &sw_fallback_lm);
+		ret = rte_kvargs_process_opt(kvlist, IFCVF_SW_FALLBACK_LM,
+				rte_kvargs_handle_bool, &sw_fallback_lm);
 		if (ret < 0)
 			goto error;
 	}
-- 
2.53.0

