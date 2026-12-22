Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45009606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 03:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=snxXcZq/
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id ACB04401DE;
	Tue, 22 Dec 2026 04:57:42 +0100 (CET)
Received: from mail-pl1-x630.google.com (mail-pl1-x630.google.com
 [IPv6:2607:f8b0:4864:20::630])
 by mails.dpdk.org (Postfix) with ESMTPS id EDC9E401BD
 for <dev@dpdk.org>; Tue, 22 Dec 2026 04:57:40 +0100 (CET)
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f7726a6457so831735ad.2
 for <dev@dpdk.org>; Mon, 21 Dec 2026 19:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797911859;
 x=1798516659; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IODlPygTMfQ6qG1hZDFJeZaZ/Mt3dVRVJzpsEC+71Y8=;
 b=snxXcZq/VPTWr0Uc/FcRNbDJVrepOleOJkrzTV1nuylZ9ce8gtyLtzoJInYDJNBMwT
 exeu2lJwpkKifviIl+lbIoLiW/zrDr3ZDy3kZFN40UYInMrM8hQIVG1yDv7QXIW/yNdo
 t0uJTdbn927Hm/rqvHz5hx9Hys0tDEF+W7X5nQQmjPUsmDOgPERaSQyy2p4MosG75lqv
 3+PuQX3cDJG11+puM1Iak58+tGAUHTe8LGVStaei2sBCzgJmNLaqx4FfhUZnX4FFRFvA
 tTqRckfw90bUCj6UB6sjF2MJ8dl5Q7Q8776aqQfv8LgXchczZUG9xm7p9YQxlTRiI5wO
 KJ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797911859; x=1798516659;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IODlPygTMfQ6qG1hZDFJeZaZ/Mt3dVRVJzpsEC+71Y8=;
 b=csVBc0AhrgOGv8cKjMT1NzYL5xnDTxHb4OgqX9MsUIiCvyNizPs6kE53S4/Vm+PVfY
 s9FWoc6hc1noc2ZAiF397uKQ52dKxX1H0NFvkPs9wQKXqVJVBSbkJnezJkyavV3I2mHj
 lSMw+KNAJ+qTu1ER8RAE1p7AA/lHRgI73+X2szBxnfFIbPGYlO30jnVI9ZhXgQRl7k9R
 /V5O24fxB2IWG7suXXerWh4gdNlShF5e4bxUZ421AhR0+0AUVE+ueGAV9mRW7lqMb0e5
 XMShzYiJkcvm+1bjWkk8K/D57Sb6H3u0zeGOFa9RO2uXLHF0/fkJ8yUiBnmrgsOsZSZ9
 +r5Q==
X-Gm-Message-State: AB4q+uFWqAOyDnb8O8CLqbW4MLe4vniBZ8n1Q4E47BcXauz5shOLI4JD
 ZNzA83tWRM3umgRsn4jdXzvUJEco2l/FdHMxVdifMSrgTuJlPZ29/aKTlvkDumiShks=
X-Gm-Gg: AZFdTZd2heZRnBWXwxvNsz2aI442cLfjIlpOKzQN0kxVVOaAuLQW5Fz6wxEUhfcmWp/
 s6phl+8hgtf+zW0p0XqLU41ceW6juATkCOexzxYdMDhaDZBtbfFZaF6W75Dpna4AponTFQJIM2v
 tgY8z7vG8psJbW2HaCdoWeHubkvLxc6Tvh8B4G5oHhkY3NaZkuwzFrdJi7JCH28Ty7e51N8Svj6
 nQgoSDOlq+wP2bMW3hVOp/soRZpW1c/tLdonJ+kvRCAEMAyr3Gwvttl35/ytRjbFahtMBvXSM5e
 +GH5JgDfsD5yXx3t9+P+xb5RppgWNCVKwyE0cytlyqa03l/vcYDvITas3P5oU5GWkfk0lzMXadC
 tMTXl1ZnE0kyz3Y9lyPbsCY5P4hV9cDPbXfWCj/eVb2qjLtbkSMcTXAwHYl2C4xqnLqF8aRjqDB
 fwcmBBCTqviLeQU5eeaHRvDE1Mus0zjM6duACZr/A74bYOtek1BT/BYAkzMDE/RBupZIp20ZgUf
 AILmra+V3IY/91uEh3mLn/LVyVcs0n+DdZdSWkRSzv8EMoxrhgG8f7jhrMCJON8nRqpW/rFppjC
 aBdc51jQ1sUbdkGUHFVuxgb61sdFR6eBVdxx+Yj/vMnSOXdbGogUO2C1s4LVyWrPmryFomjS2ON
 IKyRsFCHYsd/Z6lLd
X-Received: by 2002:a17:903:8c7:b0:2f7:6f39:8ed0 with SMTP id
 d9443c01a7336-2f77228c2ccmr6918085ad.12.1797911859172; 
 Mon, 21 Dec 2026 19:57:39 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f76b81967dsm7655755ad.3.2026.12.21.19.57.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 19:57:38 -0800 (PST)
Date: Mon, 21 Dec 2026 19:57:37 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Linda Wang <linda.wang@jaguarmicro.com>
Cc: dev@dpdk.org, orika@nvidia.com, aman.deep.singh@intel.com,
 stable@dpdk.org, Joey Xing <joey.xing@jaguarmicro.com>
Subject: Re: [PATCH v2] app/testpmd: fix buffer overflow in sample action
 parsing
Message-ID: <20261221195737.52437310@phoenix.local>
In-Reply-To: <20261221064150.610-1-linda.wang@jaguarmicro.com>
References: <20261111035829.2204-1-linda.wang@jaguarmicro.com>
 <20261221064150.610-1-linda.wang@jaguarmicro.com>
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

On Mon, 21 Dec 2026 14:41:50 +0800
Linda Wang <linda.wang@jaguarmicro.com> wrote:

> In cmd_set_raw_parsed_sample(), the action list parsed by
> "set sample_actions" is copied into raw_sample_confs[idx].data, a fixed
> array of ACTION_SAMPLE_ACTIONS_NUM entries, without checking how many
> actions were parsed. Supplying more actions than the array can hold
> overflows the array. Supplying exactly as many actions as the array can
> hold fills it completely and leaves no room for the terminating END
> action, so the action list is read out of bounds later on.
> 
> Reject the command when the number of actions reaches
> ACTION_SAMPLE_ACTIONS_NUM, so the last array entry stays reserved for
> the terminating END action.
> 
> Fixes: 135e7de93258 ("app/testpmd: add command for sample action")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Linda Wang <linda.wang@jaguarmicro.com>
> Reviewed-by: Joey Xing <joey.xing@jaguarmicro.com>
> 
> ---

I will put this version in next-net, but you might want to follow up
with the things in this AI review:

On Mon, 21 Dec 2026 14:41:50 +0800
Linda Wang <linda.wang@jaguarmicro.com> wrote:

> +		/* Reserve the last slot for the terminating END action. */
> +		if (i >= ACTION_SAMPLE_ACTIONS_NUM - 1) {
> +			fprintf(stderr, "Error - too many sample actions\n");
> +			return;
> +		}

The bounds check is correct. Two notes, neither blocks the patch.

Info: a rejected command still changes the sample list

By the time this check fires, the old list has been cleared by the
memset() and the first 9 new actions are already stored. A later
"flow create ... sample ratio 2 index N" then uses that truncated list.
The commit message says the command is rejected.

actions_n includes END, so the length can be checked once, before the
memset(), and the test in the loop dropped:

	/* actions_n includes the terminating END action. */
	if (n > ACTION_SAMPLE_ACTIONS_NUM) {
		fprintf(stderr, "Error - too many sample actions\n");
		return;
	}
	memset(data, 0x00, max_size);

The existing "Not supported action" path also leaves a partial list.

Info: similar overflow in cmd_set_ipv6_ext_parsed() (pre-existing)

Not introduced by this patch, could be a separate fix.

	size = sizeof(struct rte_ipv6_routing_ext) +
	(ext->hdr.segments_left << 4);
	...
	memcpy(data, ext, size);

segments_left comes from ext_seg_left on the command line. data is 512
bytes, so 32 or more segments overflows it. The only check is an
RTE_ASSERT() after the copy, which is compiled out by default. Size
needs to be checked before the memcpy():

	if (size > ACTION_IPV6_EXT_PUSH_MAX_DATA) {
		fprintf(stderr, "Error - IPv6 extension too long\n");
		goto error;
	}

The memcpy() also reads past ext, since the parser only allocates
sizeof(struct rte_flow_item_ipv6_routing_ext) for it.

This dates from commit 1707963e21a8 ("app/testpmd: add IPv6 extension
push/remove commands").

Reviewed-by: Stephen Hemminger <stephen@networkplumber.org>

Review-Result: CLEAN
