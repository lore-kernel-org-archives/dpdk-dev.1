Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E39606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ALAmgaCx
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 22B3540A76;
	Thu, 17 Dec 2026 21:29:15 +0100 (CET)
Received: from mail-pf1-x429.google.com (mail-pf1-x429.google.com
 [IPv6:2607:f8b0:4864:20::429])
 by mails.dpdk.org (Postfix) with ESMTPS id 9BF6940A82
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:29:06 +0100 (CET)
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8e9cec84da4so842531b3a.3
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539345;
 x=1798144145; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j5h9QsTM/qVBi25gb/yo5HC6ZUQBgjHLTD2KEg1Pkug=;
 b=ALAmgaCxZmWU8r/ZWqTJfUjAkF4TdO9cCAOgZU/ide53aHXEkiHETuPkCb7SdH0KCc
 ss4P+Z4HfbB/s4pgW0KIJc5VjVgUIrvdeIGbstL/cpG91pzgMklQWkGF7I51QSSmfwAX
 dQvo7FCco9adc0+qVGugWZBEVtN2GtRSIKLoABEuk5sg2olsd4TTJsTk9o0MEUIndO82
 icYSAGeBVF0RsLb+HPQ1ltkX7mAEWO/EYeRqEG1TDZcTa2T2cZCPHwAGoxrWrfbr1BoE
 Q+rwBj0KB0Aqtih+NlrHaIB66sEXeKZqFyIXpQ0Tyk7LkP8Up5KHfE7xy/iPcbsZpQ0K
 y79w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539345; x=1798144145;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j5h9QsTM/qVBi25gb/yo5HC6ZUQBgjHLTD2KEg1Pkug=;
 b=TTQAWpj+LNcp+L6P0dAdNRMi/IyAGJzapoCCEntck8/v00rT8MFK+Mtr42glPuFtub
 9g+wTr9oDE7/6L1Na20nvoR2t7T5rBDjy05pWVBql7v9d15qFOpJc/IMT3HGLlzRgO09
 dscHF3hcehDObzgDe8BBwiZB8XyytIddUJK9sqPRjFsJnB63gKXvqVBvpKGNqYP8s/TY
 KZkrd2XvuxnJwbTiQh1D0UU6+gZaftCAiZTyF+Vi39EcZLCW7fyxFb2A8COsmzUbPB84
 8Mck+qQTgFb+BboOIC3KC1PMTw2Fr1duy98LMz3JZIHMI/rTRKG3VGw+QI+8Ak7TCCmf
 UFGQ==
X-Gm-Message-State: AB4q+uE0oterXr8xBwvfSywtAjkb058INYGucJ6GU4c1WZfNLkKpjpfP
 PSZLHKVhBlx09G4XsJI7WrerltfU/OYOD2RPQMovM7mJ3Oo+YOi+evdCW0vW1JCQVJTU0OtOX9b
 OuqVcgpo=
X-Gm-Gg: AZFdTZfaRSIarTdBIerYXo/cSwhtzqqFUDUW559PuLRtHePxBBYzuo+F1ckMjeGX9hN
 jW4SZPX4ciUcmq9oASIHbGvotu7oqEhaydEHPXtOLNO4FK9Rlq/jAhbXpaBGY692+kiMYE3NbyA
 OGFdiDuocdOk5XiZa3wuuY5/SpM7ViXeZ4QHgqkHMjgi7kDBpaJ55r4jGXYIL/EU3SE3mY6Z8b3
 eyNNDXkuPcZbUTFXah5YEqiCdWSGynNG6SHIKxLMOtueK4+gGYi5yuXsHnvLxQBQI0EkT4NEnC7
 5+3hRZNrpUXHwcO3SLqZGm3GAd2Hib4jjLUfiscXykNaUCLphxcQU2kXb0D1GGhjB3UuALTN9Yx
 lIeTft20CaA/nAnR2RuimXX/Cv5Nm0f2Sz3DuXEWhsvCHmHBD9RZYrX424qAG5vMPvYgXgx/3lF
 KWBtkwqE3qdvC2nCyf+gWCij2cjntoHZ2kdRynCeSCDPa4HMpBjNtPBsi8ITkX83XMkXht+Z4MU
 EOZTXLWgUemhhqQmry3r98UXXXkvEeutS2OIQpXAdbKwPYuN/t3ngWogsVsf8jgzacbSy5wtYbr
 xu/QC3oerAcAWpOcoO9H44Mbtvgd/a2zZGYr7JHxor8kkU7NIeT1E4XVXiBH+8eLYVmreDLbTHN
 gb+36b9DuNTlcwYHn20kew8R39GY7suuFf2j6
X-Received: by 2002:a05:6a00:c3c2:b0:8e1:21a1:75be with SMTP id
 d2e1a72fcca58-8f2126a095amr1980014b3a.46.1797539345096; 
 Thu, 17 Dec 2026 12:29:05 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.29.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:29:04 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>
Subject: [PATCH v2 21/22] net/iavf: remove redundant flow argument check
Date: Thu, 17 Dec 2026 12:27:33 -0800
Message-ID: <20261217202845.1535754-22-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217202845.1535754-1-stephen@networkplumber.org>
References: <20261211183019.955767-1-stephen@networkplumber.org>
 <20261217202845.1535754-1-stephen@networkplumber.org>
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

The checking of flow API args is now done in ethdev.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/intel/iavf/iavf_generic_flow.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/net/intel/iavf/iavf_generic_flow.c b/drivers/net/intel/iavf/iavf_generic_flow.c
index 9608ec59b1..ec62a1e70b 100644
--- a/drivers/net/intel/iavf/iavf_generic_flow.c
+++ b/drivers/net/intel/iavf/iavf_generic_flow.c
@@ -2178,12 +2178,6 @@ iavf_flow_process_filter(struct rte_eth_dev *dev,
 		IAVF_DEV_PRIVATE_TO_ADAPTER(dev->data->dev_private);
 	struct iavf_info *vf = IAVF_DEV_PRIVATE_TO_VF(ad);
 
-	if (!pattern) {
-		rte_flow_error_set(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM_NUM,
-				   NULL, "NULL pattern.");
-		return -rte_errno;
-	}
-
 	*engine = iavf_parse_engine(ad, flow, &vf->rss_parser_list,
 				    attr, pattern, actions, error);
 	if (*engine)
-- 
2.53.0

