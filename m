Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 275C3606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 03:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IDGeXIjh
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id B10E1401D1;
	Tue, 22 Dec 2026 04:36:52 +0100 (CET)
Received: from mail-pf1-x433.google.com (mail-pf1-x433.google.com
 [IPv6:2607:f8b0:4864:20::433])
 by mails.dpdk.org (Postfix) with ESMTPS id 8665C401BD
 for <dev@dpdk.org>; Tue, 22 Dec 2026 04:36:51 +0100 (CET)
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so151262b3a.2
 for <dev@dpdk.org>; Mon, 21 Dec 2026 19:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797910610;
 x=1798515410; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wjQ+uuNTerk/9LF7vtlyjPUwSzrfjrYrdPhIVuLHyiU=;
 b=IDGeXIjhfJvKbWZqClIONuyjirgZQiiBkZj7BpEe7QUihVgPaU+TSFviwWm6nzUTM8
 BQ6/9C0TJ28erQODXjZaEZ18JphLXsD1BM35k49bA3VR71hOfCOQkexIKYd/v6FVQOkn
 Vnw8i1zmyagVKH+lGAvrHIbZKmNQek2z9g/pvfnDutOdXD1eo6Dwsk+yRgJenPD1uF29
 WgGT5IDdZbcougjUEBdFFIsjt4SNgAXL7FQJob+5z6DKocrVU4fwJqsucpUsXPMou5vb
 dY63aUwTqkVpDneNPQs+bPRy+ETSa6RqHA5pSA3+Nia2j4uy6pXoY318/XAOy4Q4hp/v
 faMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797910610; x=1798515410;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wjQ+uuNTerk/9LF7vtlyjPUwSzrfjrYrdPhIVuLHyiU=;
 b=exUxAqlC8T8T1FJ924SFvuu8XrFY/XSltPe7lPic0GjYIBELuEpUPKqn5lVPEZY0ZJ
 x6e/dYmCaE1zZAfQ+09t9xyfAEHs0ILBPH2O2ay4je4wnoH3k/gltAkFhlZDPRC9pmfV
 cCisCRfBG4dU+uZy76tgpRaXjFWJZ/2k4Pq4EzSJvl0eh50FkF+0RyGC4hUn7Y60aMCx
 g0ygw4Vxorpy3RAHfmXvx68Pji2QzZvZeksQO9MzPfRevXyJYXKYh9oT282Pp0rqPbFv
 jk7nENHGaDOLj8j0Y9+my6qOG/7FgoOoqXkjQNGjawZH9ltA/tW+pNEvE39abnVqOXij
 pODQ==
X-Gm-Message-State: AB4q+uFptYsZ+mDGeWsZKXRYmixtIL0Escz7x7S8eznb9Ko3hqqfkR+F
 6Mb9uEGY6XJIYZ75pXZflO8D+sXtOo1afbFzbwLP44J2O/2H4rpKO6QcgvmMEtgLJAE=
X-Gm-Gg: AZFdTZdyPDP7YrH7BE7/oF2hsGoSTYsUircGGr4BVSGaQQAnoN367m9NpiCNtcYBDOK
 31R/SYXvKcbR3fbEZElvydhvgAk7+UFyTZYwVrk//b1F9/d/XTc51rBHQ+qJGjRDJUFJXgJoLop
 7XGbT++byFTLLWmg2sjnRED5g0UzirCuwUr+vHHg6hKqK8hf7anZyBDRG1nNom9b/aZPg383Vpk
 6gqPKDmvCmlKbfaS468wUh38b0rgtGTFq8Y7P3ruKg4gui0UeseEWTBwkVAIBfELfsiQYMp93sS
 X/qNucWREnVCLGKkv2wSqhGg8OGJwOGdeKa0/7hiyDi2XpOawKKurthRABQOgCSB0pZ8PD5PNcF
 ILF2lClSlaHTLOT4JDmA9DpjIZOOiW/Z2kfnzjhgrIQcNtLBnk50igST+ltJhbd8cmgYERS+AFy
 MzkcSn0H9EcNoMN3uSjDvNkZKFb8S6EgY7A0yaUkCsv5Jc9wmPpLp673ucUuri1GkNJMyDkPomX
 w/BGyFSvSPzhz+JJ3ZW2ObGOajNcrgCmQ22LlT9f6bgPskyIyGvo7XuQKretRjVKJQLXGt9KByG
 Vnq+MHFrLj8fVfjrsJ6qRyANZ+As8GR4v14x4yJJJi2CKVLctbxRpbyllC1LHR/KNKMv8AxYYsK
 rR/0Hs4O96cJrA9iszA==
X-Received: by 2002:a05:6a00:1d99:b0:8f2:49f8:84ea with SMTP id
 d2e1a72fcca58-8f274e22c74mr533754b3a.56.1797910609766; 
 Mon, 21 Dec 2026 19:36:49 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628adf7sm7030442b3a.42.2026.12.21.19.36.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 19:36:49 -0800 (PST)
Date: Mon, 21 Dec 2026 19:36:47 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Linda Wang <linda.wang@jaguarmicro.com>
Cc: dev@dpdk.org, orika@nvidia.com, aman.deep.singh@intel.com,
 stable@dpdk.org, Joey Xing <joey.xing@jaguarmicro.com>
Subject: Re: [PATCH] app/testpmd: validate sample action port id
Message-ID: <20261221193647.5b7225be@phoenix.local>
In-Reply-To: <20261221090046.713-1-linda.wang@jaguarmicro.com>
References: <20261221090046.713-1-linda.wang@jaguarmicro.com>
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

On Mon, 21 Dec 2026 17:00:46 +0800
Linda Wang <linda.wang@jaguarmicro.com> wrote:

> The sample actions accepted any port id, including ids that do not
> exist. The invalid destination was only rejected later by the PMD when
> the flow rule was created, while the command itself reported success,
> so the mistake looked like a driver problem.
> 
> Walk the parsed actions before they are stored and reject a PORT_ID
> action whose id is not a probed port, so the error is reported by the
> command that caused it:
> 
>   testpmd> set sample_actions 1 port_id id 255 / end  
>   Error: set sample_actions 1: port_id 255 not probed (max 2)
> 
> Both nb_ports and rte_eth_dev_is_valid_port() are checked, because
> RTE_MAX_ETHPORTS alone only bounds the port number range. On failure
> the action list stays empty, so a later flow rule that refers to this
> sample index fails as well instead of using a stale action list.
> 
> No functional change for valid port ids.
> 
> Fixes: 43eda38f51a8 ("app/testpmd: support port and encap for sample action")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Linda Wang <linda.wang@jaguarmicro.com>
> Reviewed-by: Joey Xing <joey.xing@jaguarmicro.com>

Several things showed up in AI review that need to be fixed.

On Mon, 21 Dec 2026 17:00:46 +0800
Linda Wang <linda.wang@jaguarmicro.com> wrote:

> The sample actions accepted any port id, including ids that do not
> exist.

Error: valid ports are rejected when port ids are not contiguous

  +		if (pid >= nb_ports || !rte_eth_dev_is_valid_port(pid)) {

nb_ports is a count of ports, not the highest port id plus one. Start
with ports 0 and 1, then detach port 0: remove_invalid_ports() sets
nb_ports to 1 while port 1 is still valid. "port_id id 1" is then
rejected with "not probed (max 0)". This contradicts "No functional
change for valid port ids".

The commit message reason for the nb_ports test is also wrong.
rte_eth_dev_is_valid_port() does not only check RTE_MAX_ETHPORTS, it
also checks that the port state is not RTE_ETH_DEV_UNUSED. Drop the
nb_ports test and the "max" value in the message.

Error: port id is truncated before it is checked

  +		uint16_t pid;
  +		pid = ((const struct rte_flow_action_port_id *)action->conf)->id;

rte_flow_action_port_id.id is uint32_t. "port_id id 65536" becomes 0
and passes the check, but 65536 is what gets stored in the action.

Warning: the "original" flag is ignored

When conf->original is set the id field is not used; mlx5 takes
dev->data->port_id instead. "port_id original on" leaves id as 0, so
it is rejected if port 0 has been detached.

This handles all three:

	const struct rte_flow_action_port_id *conf = action->conf;

	if (!conf->original &&
	    (conf->id >= RTE_MAX_ETHPORTS ||
	     !rte_eth_dev_is_valid_port(conf->id))) {
		fprintf(stderr,
			"Error: set sample_actions %u: invalid port_id %u\n",
			idx, conf->id);
		return;
	}

Warning: a later flow rule does not necessarily fail

The commit message says a rule using this index fails because the
action list is empty. That is not true for mlx5 transfer rules, the
only ones where it allows port_id. flow_dv_validate_action_sample()
skips its E-Switch checks when the list is empty and returns 0.

Before this patch the PMD rejected the bad port with "failed to obtain
E-Switch port id for port". With it, a script that carries on after
the failed set command passes that validation with no mirror
destination. Either remove the claim or do not turn a bad action into
an empty list.

Warning: the same check is missing for the other port actions

Sample actions also accept represented_port and port_representor,
which take an ethdev port id (rte_flow_action_ethdev.port_id). They
are still stored unchecked. PORT_ID is the deprecated form, so the
check covers only the action new users should not be using.

Info: is this check wanted in testpmd?

testpmd is used to test how a PMD handles bad input. "flow create"
passes a bad port_id through to the driver, and this patch makes that
impossible for sample actions only. The driver already returns an
error. If the check stays, please explain why sample should differ
from flow create.

Info: Fixes and Cc: stable

The PMD already rejects the bad port, so this is added validation and
not a bug fix. I would drop both tags.
