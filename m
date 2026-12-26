Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A76A3606A31A
	for <dpdk-dev@archiver.kernel.org>; Sat, 26 Dec 2026 23:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sqV4FH4H
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id E5857401B9;
	Sun, 27 Dec 2026 00:48:51 +0100 (CET)
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com
 [IPv6:2607:f8b0:4864:20::632])
 by mails.dpdk.org (Postfix) with ESMTPS id BF9AB401B8
 for <dev@dpdk.org>; Sun, 27 Dec 2026 00:48:50 +0100 (CET)
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f712c0186cso25485535ad.3
 for <dev@dpdk.org>; Sat, 26 Dec 2026 15:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798328929;
 x=1798933729; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ir/sAXp1R6r3dqmHSisBMFipSt5f7jaLtRmN1kHmWQk=;
 b=sqV4FH4HuBkzlinpC8MlftGq5LgLUCSiFw2NlE2lNdg2+oBoqxlGzZ8bjC0RTaw/RG
 2ffkO6uIhD/BJS+vUxQu9L2lQPDoZanFSQnQqgQQGUJ2s1Gc1MlMfi1rPz13PLkxhR0Q
 rTfUpq3EwU0aSGQ9A5H0rRvmSM0A2s343LE+1VVvLuuyET/kzjuYHRmmEUPdYWqcpiQt
 tBCErNigFL5bLeI1wB9wqKgXpNutYn0LOYBmMn/ZnLM/rO08MZc8RxAnvgL6afEPjWHx
 bEzyeT4HDeLU7f3VWo9HsKk2zRYSCNmcmXUknAN9x47OLNqLST2/kyJq2/yxW26uRXC5
 O0ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798328929; x=1798933729;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ir/sAXp1R6r3dqmHSisBMFipSt5f7jaLtRmN1kHmWQk=;
 b=v0Kze8Zqw63iX/81FN1ExglS3NHTJCtlnmTnM2lJfSUB7veVY6A3voBXLrHjDmAzXp
 yWkSYk/U+2ceoFcSb5UbHo/1qHC0nXOjUu6FP3damY972Xll4wfyn2VQVnt1UAO+6yZa
 UF6DixqgoeNfAEsxqrGLyiuB2Eq4OsrQa2JbRIGrPZa415gV1YX1WFaRfUB5BcscS49L
 5DG8MiA0Q9OYrU9Vub57mJusS5x3BTVb4zjJlGTZYIj7TEHCpinyboWcXgYjwaIwPVBF
 kv/QACkXWHyo0G5x0G3B7EWWFbUq00c6JSRAbTZ/YPI8iRswDXfvPvviqCMksag7YLY/
 MFJw==
X-Forwarded-Encrypted: i=1;
 AL+hErEDSomkxwdio5pbJJkntBINpDSc8KIFa2WQ+kFoSZ4RYVhPGOrVHEH7otMLFD/0E10b8r4=@dpdk.org
X-Gm-Message-State: AB4q+uFmJvhcY1Qi+FKiWfwK6haFCMhFiZzo4Y7K/dLRiiLKdty7+rKi
 A5UglMHDlePwFrLpWUheTVQLLLRXOYkNbqCUl/IRQMjbiq5BYbPlN0UND3SOudCGeCE=
X-Gm-Gg: AZFdTZeDSBK03BoZFxuDGo7XBvAsxLGvz1/1oXxj33hLAHxUinhoF24mo4X7tzoitoI
 nAPtLFN7A0EQbe7zfmdMzott9r7WikFH1h21xeEGNfVfRBZGjvAvIAqkqh/dTPwe52os/aahX7w
 +saohG37ORBJq+VEyITDbDaHmR6ttWWYAbkZzJxQaOB+Z0PeFHYAlmi9zEWLIK2pyAXVtW2A8tj
 NLAJ3P+85SJYt/9ZNbBQOSpYvDma8gdngso1KXcAueSsGU7agmH47WyTkNQ4w13AvEtJu19n8+8
 Sh0Po92SK/Bf4QzmFYLlop3EMNCREAG1RdcjXejsnoID0Y+mynbuHo+ePjQ0V0Tn7jDL5f97RUv
 5938aHVed/ehVVKtTTiUToOmwBJUlakcWHCcJuehMoqGPkKwPzwmHpRMBqlIX3rKyz5sIp2/Lm9
 ySvEqYCiwzXCMlqHPIjcLqyMCzIKD9IBPItXFMfwYrXmqudMQwpg1YgS0mVX8BlExJOAjHQ2hPG
 Q4xtoPcno3EOrVI6dfNYySKkdwR+OF70fwCAnFHhwiMdQbkJGwQiELkBdv5ZVZQ0PkttK5xoxck
 CTf0vbGj0mJ8jlTqCJji5EGylb5Wy3Ce/Spz37sYi2PDufspYfXpD2Eem3gCXixSg3pruHt2Vek
 cbvTT/rB4hAuyKfq03w47HdCbB8XO1v5nwMHwiw==
X-Received: by 2002:a17:902:ce07:b0:2f7:4663:be52 with SMTP id
 d9443c01a7336-2f7722c987cmr128647125ad.26.1798328928974; 
 Sat, 26 Dec 2026 15:48:48 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f789e4669dsm83102245ad.32.2026.12.26.15.48.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 15:48:48 -0800 (PST)
Date: Sat, 26 Dec 2026 15:48:45 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Zhang Tengfei <zhtfdev@gmail.com>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang
 <zaiyuwang@trustnetic.com>, dev@dpdk.org, stable@dpdk.org, Bruce Richardson
 <bruce.richards@intel.com>
Subject: Re: [PATCH] net/txgbe: mask E-tag tunnel ID to 14 bits
Message-ID: <20261226154845.3ee792da@phoenix.local>
In-Reply-To: <20261226111535.12223-1-zhtfdev@gmail.com>
References: <20261226111535.12223-1-zhtfdev@gmail.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 26 Dec 2026 19:15:35 +0800
Zhang Tengfei <zhtfdev@gmail.com> wrote:

> The L2 tunnel parser stores the full 16-bit E-tag field as tunnel_id.
> Hardware delete looks up the rule with ETHADDRL bits [13:0], so a spec
> with the reserved bits set cannot be matched. Destroy then reports
> success after the software rule is removed, and the filter stays in
> hardware.
> 
> Apply TXGBE_ETHADDRL_ETAG() when parsing, so tunnel_id keeps only the
> 14 bits accepted by the 0x3FFF mask.
> 
> Fixes: 2ec4b0e2765d ("net/txgbe: parse L2 tunnel filter")
> Cc: stable@dpdk.org
> Signed-off-by: Zhang Tengfei <zhtfdev@gmail.com>
> ---

Ok, merged to next-net but ixgbe has the same bug.
Having Intel and clones drivers be split that we risk having
bugs fixed only one place.



Info:

net/ixgbe has the same bug. txgbe was derived from it, and the
problem is still there after the recent parser rewrite.

ixgbe_process_l2_tunnel_e_tag() stores all 16 bits of
rsvd_grp_ecid_b, and ixgbe_e_tag_filter_del() compares that with
(rar_low & IXGBE_RAL_ETAG_FILTER_MASK), which is 0x3FFF. If the
reserved bits are set in the spec there is no match, the function
returns 0, and the RAR entry is leaked.

Please send a matching patch for ixgbe_flow_l2tun.c:

	/* top 2 bits are reserved and not covered by the mask */
	l2tun_ctx->l2_tunnel.tunnel_id =
		rte_be_to_cpu_16(e_tag_spec->rsvd_grp_ecid_b) & 0x3FFF;

The bug dates back to the original parser:

Fixes: 99e7003831c3 ("net/ixgbe: parse L2 tunnel filter")
Cc: stable@dpdk.org

The parser was rewritten in 54e22cacc416 ("net/ixgbe: reimplement
L2 tunnel parser"), so stable branches without that commit will need
a separate backport.
