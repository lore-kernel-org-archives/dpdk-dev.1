Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C424606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 17:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sdDkqb6i
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 5A453401DB;
	Tue, 22 Dec 2026 18:49:27 +0100 (CET)
Received: from mail-pl1-x62f.google.com (mail-pl1-x62f.google.com
 [IPv6:2607:f8b0:4864:20::62f])
 by mails.dpdk.org (Postfix) with ESMTPS id 0D808401CC
 for <dev@dpdk.org>; Tue, 22 Dec 2026 18:49:25 +0100 (CET)
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f47a869962so4973555ad.3
 for <dev@dpdk.org>; Tue, 22 Dec 2026 09:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797961763;
 x=1798566563; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XW8/N5/sIdCLYtuTTqaKGHdYMt9a1M2yOLA/rDnVKzE=;
 b=sdDkqb6iCM+RzsjuPnORaN9tNkAobmb4180t8GY44MItmI/iAAxvl+ssH/7tjnOJq+
 FTk0yqUoy6tGZE0f+sjnLWCXJT9C13ZHFo301pqMT+EOoG4XxJTDpIYjFVLZeWSUE7z7
 EgkeC4KPr3f6tEx5ArTLis25bvq5wyGS7/IpOT23u/5mjix1r422TuGHUmIbfuc0/9H0
 pwYOYHmQzxlpWuC9w26bEMUxcxxs9J2hfbCw1vQlrAXXfZWbUc+5GCQsn1Q3gvNcPGPQ
 bSKLRhQiAmSaBWjQtjkUnjVB5i2pcuCay9PfabmMcuihs7sk5AjqhESCnbVmsZr7KaTQ
 blbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961763; x=1798566563;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XW8/N5/sIdCLYtuTTqaKGHdYMt9a1M2yOLA/rDnVKzE=;
 b=WZUccdPcOEmFyYeD6zJOUV586YEverx3MAsnlzmiH5OryPG86IQVFXU1Y1CKS6/2Xw
 ImjwIjqZROu3JqHKYiMTilX8Tpio2v3tyImeFRK9j2zuPZcCeaAIFNDLdJMAt/4FBzNb
 IGH2jmjOG0tGhgTfODRZ3ws25OYyHuPFkC3h6tHHRkj32nP/45Y+axkAN+mnZ5EwUred
 uJOO217uJhFtaEpt5ZG4X5UUQL4t0UXb8amXL8ykjz8lsDUEO0rc5r0+DbD3renT+C1J
 yYcD+iP0E2T8M4+TQyCZc7n2n/Sc+LBePmKy0R/6zdz1VgJRDj98LUl/eoCMyfa86N6Y
 Hl4A==
X-Gm-Message-State: AB4q+uGrrHcMdkZK+5R1MEcDQSxoszB+SPRNtWVPF8c987WBjmyo2TO9
 F657nVllp+eQxnDiBDdDWD1uiMo5KN3v6iLl6dIsPPkLn8O1aEzXVui1p1j7lCIDLTc=
X-Gm-Gg: AZFdTZdO31e9xxLYrZ2Gtl3M6ovnvb0z8D/44ShPXfsz6jxWQG95L+oLTiE8dSyPt9G
 c0fxSi3IVtYHwqB8V8G5RYO/wV/2tJd2Vo+Lv0XScE4gP/qUWXWZO28GS/oy8WMdcXRiBbmrQv/
 zuXDU31XqwOH90QuupeeFr0W36nRXPFVDQx4gFP1JuZR51w33izCCv0stlLSnKlhmqUiyRf5iGD
 ll6drispWOKxjQKODgrZv1Jqg+mS6u2wL+ekg6+sLTcHtyceKgaw9gROnWnG7ghNv+CeZcnyuC7
 p7S9WgnSIvbUIO/B9SFoVWMNv5grNeIcfw5h1GCONU++T7k3TbSER0u+blE5M1WHA9L0wPLv/KX
 rTLgOcseY79wEjQtDVFYxlbs7kXJd78Li/+ngwg+lmGyXLcSj4pgSsyLJ/gpSCEF1eEgBJZGsJm
 Ixp20dWUaHNWd0h/TgPVliCnqQEm868vIHL3lDlal2cA689v4dOZA1kZbkR458xKm72pQWoFw6Y
 S/L2/rf8k3QYvnBg/BIMjKrEnKWthGCaJbAU42oBmzRZj5tq9bLvY5WolsIHvMvNndA+HJZ8Ody
 FqqicQiRayVcJ2IsfXeuV5p9boMOnF75SIvhYAO6rXFkJzfWMwnmHpbSwCGoQfN9VauXctwFHUV
 yTy898lFy/F5OXoi+
X-Received: by 2002:a17:903:9ce:b0:2f5:331f:fe2e with SMTP id
 d9443c01a7336-2f77210bc24mr28374875ad.3.1797961763293; 
 Tue, 22 Dec 2026 09:49:23 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628adf7sm8957225b3a.42.2026.12.22.09.49.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:49:23 -0800 (PST)
Date: Tue, 22 Dec 2026 09:49:21 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Linda Wang <linda.wang@jaguarmicro.com>
Cc: "dev@dpdk.org" <dev@dpdk.org>, "orika@nvidia.com" <orika@nvidia.com>,
 "aman.deep.singh@intel.com" <aman.deep.singh@intel.com>, "stable@dpdk.org"
 <stable@dpdk.org>, Joey Xing <joey.xing@jaguarmicro.com>
Subject: Re: =?UTF-8?B?5Zue5aSNOg==?= [PATCH] app/testpmd: validate sample
 action port id
Message-ID: <20261222094921.4ab4b84c@phoenix.local>
In-Reply-To: <SEZPR06MB6958499208F4ED5775BFF9DE9A58A@SEZPR06MB6958.apcprd06.prod.outlook.com>
References: <20261221090046.713-1-linda.wang@jaguarmicro.com>
 <20261221193647.5b7225be@phoenix.local>
 <SEZPR06MB6958499208F4ED5775BFF9DE9A58A@SEZPR06MB6958.apcprd06.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 07:05:24 +0000
Linda Wang <linda.wang@jaguarmicro.com> wrote:

> Hi Stephen,
> 
> Thanks for the detailed review. You are right on all three errors - the
> nb_ports check was wrong (is a count, not the highest id + 1), the id
> was truncated through a uint16_t, and the original flag was ignored.
> The represented_port / port_representor actions were also left
> unchecked.
> 
> More importantly, your point about testpmd settles it: testpmd is
> there to exercise how a PMD handles bad input, and "flow create"
> already passes an invalid port_id down to the driver which rejects it.
> A check in sample actions only makes sample behave differently from
> the rest of the command, and the Fixes/Cc: stable tags were not
> justified either.
> 
> I'm withdrawing this patch - please drop it, nothing to do in
> next-net. Thanks also for picking up the sample action overflow patch
> and for the follow-up notes there.

Your right, validation actually belongs in ethdev layer.
Drivers seem to get it wrong in too many places.

I will add it there into the existing (unmerged) series
that does generic flow validation.


If the drivers are not consistent, fix it once in rte_flow_validate()
and rte_flow_create(), including the actions nested inside SAMPLE:

	case RTE_FLOW_ACTION_TYPE_PORT_ID:
		port = action->conf;
		if (port == NULL || port->original)
			break;
		if (port->id >= RTE_MAX_ETHPORTS ||
		    !rte_eth_dev_is_valid_port(port->id))
			return rte_flow_error_set(error, EINVAL,
					RTE_FLOW_ERROR_TYPE_ACTION_CONF,
					port, "invalid port id");
		break;

Your point about 65536 being truncated to port 0 is a good argument for
doing it there. mlx5, cnxk, enic and sxe2 all narrow the id to uint16_t
before checking it. nfp is worse: nfp_flow_action_check_port() checks
the truncated value, then nfp_flow_action_output() indexes
rte_eth_devices[] with the full 32 bit id.

