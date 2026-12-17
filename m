Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2912F606A32C
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 11:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dwMeES0Z
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 413DE402C0;
	Thu, 17 Dec 2026 12:45:34 +0100 (CET)
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by mails.dpdk.org (Postfix) with ESMTPS id A51D6402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:45:32 +0100 (CET)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so5604215e9.2
 for <dev@dpdk.org>; Thu, 17 Dec 2026 03:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797507932; x=1798112732; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S7j3I9UM1oyJVEO5PQZfJigwXbfAgZMnvLDBfCaugxU=;
 b=dwMeES0ZCECpNSavqbTYjjHn50elBComN8JVcXLlooo78iwFkIxqm4XJ1E1LhwJ/2h
 PwjkuQ/KMtkFV2FeVpMYNuZayjYPWsYPzL0VEEoREhyk4z4eHFscWNqRz/CrLruEeN/O
 tHAImEXM/wtbkgWHvSYTd4Eqx2RHeIxrc3t+vzc7E7hSWejYHd6UTWbojJpLOCMkjftx
 Ahg3eB606Ue85LQb05tPPtQD961fTK1ZURCRxOKW6z8epnxrkGC6Cd2ClA0jAFm0I4PC
 n38VO9ENm5hI1GYIooKF0AKngiFwWWFiuSUuZS59bVJpe0lMY4s1xkctXxPRd0d02WEG
 /9QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797507932; x=1798112732;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=S7j3I9UM1oyJVEO5PQZfJigwXbfAgZMnvLDBfCaugxU=;
 b=oiGsgu51TpvLpBV3pod59H80Qpuc7KeibnghxkkCUlECDm4chjFdxafQqzwdgYOdu2
 Cb4tf1zZHCyWoPvarhw4rbCUyWc9v7RfRmuVgJc8T+D7VNDP26nyh4OYxeLNfAQU+V33
 BRaDnTh1Ok57wzdsFKt0QY4e8jL5w3AdYNmlzg7FVQv1EzIGm7JeNZgS/iww3z9vJEG5
 B4F0A0YkIR2GZQz9PjX5sKuia3jmrGW9lz42HA7F8IuRl6EYaKD0NEfHnwbS15entP9V
 7sVpcrqJCmyewXq2PDgS6shH86N3Ib0Yjkgs90SHOs6j+JJargl2z9kS3m6VJvOXkEq+
 pUcw==
X-Gm-Message-State: AB4q+uF+PsmIwLelnt5ebbuUah3ieEvwDiK2kkqWk+cKjZn1Ho3LRH75
 d8m4fFN7b1APpZqopU3S5xNROoM58hKgCy4rnTM/UP7UzA20IkUKCJL/
X-Gm-Gg: AZFdTZcv2xluepK9TxKmwRA9/m85HXhKquc/Pz+OfmAglY0pQt8pw27be4dWVI19/nV
 rXITdKu+IOmsViYUbOtH8eaQabCqtszqqZjt/UzO1C9YZxiBptaAQF37jL/3/7kfF3js3K7livc
 EcD6njNLZCASQanDNjdEHkJvdzm0+0yKNQPlzuCjYmcXZnnkyXSou/kIxElIdKtsafTnuyBtM2u
 xWZITH4ktnZteHElonpxiIjmDYxG08cS4v4P7QcQP6vmD9Qt/of0qPyRW1mRI/pVQ3RKIyIt95v
 xYmBw49s8m8Bkx6EvCqyU4FoO9IqnAm/558Wa4qbHRZ/EpYrvUqidbUoFYTQ3/M1nOIzwu1q0Zh
 25yL3axq+ckWd9tVkgNc6vXbu+H312wvCWCHxa0VlaHciD9B2+rx5p0jdxoscffgNtCoyAJqUlz
 ttYdKZr2l6bUoZkqMGzna6iA0Tf6ljsRIroIQVm+D4v4KQo7oi403rZ1OyaqwQ22LJrMcVDvGtt
 lq/YIB2H5dFYXnSvyJwF7kXc+FtDT0isEz/+yQsM/jjWiA5W6F07oA2+uHaKS2ycUO1tJl+CxM4
 awvhGRU835CcaCN5zA6rtPZqAsFcyNTXrgi3q0BRLh8XSiJ9WtrUu7tcNztQ+I+3MthItVzN3U2
 uqMJ1e1cKsrClJgBXbWGRCUxsSmqtFFkcU/1ei6cjtVtHVD7vkXayNU1Rn9WoTdAmcK5PxE1fW2
 Cgv3tqQA==
X-Received: by 2002:a05:600c:524f:b0:49f:ce78:356d with SMTP id
 5b1f17b1804b1-4bd9e0ea970mr29910125e9.30.1797507932020; 
 Thu, 17 Dec 2026 03:45:32 -0800 (PST)
Received: from freepad.sicorp.iliad.local (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb639015a1sm7133728f8f.25.2026.12.17.03.45.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 03:45:31 -0800 (PST)
Sender: Maxime Leroy <maxime.leroys@gmail.com>
From: Maxime Leroy <maxime@leroys.fr>
To: Prashant Gupta <prashant.gupta_3@nxp.com>,
	Jun Yang <jun.yang@nxp.com>
Cc: dev@dpdk.org, Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@oss.nxp.com>,
 Stephen Hemminger <stephen@networkplumber.org>
Subject: Re: [PATCH 05/60] net/dpaa2: support mempools per Rx traffic class
Date: Thu, 17 Dec 2026 12:45:30 +0100
Message-ID: <20261217114530.1018747-1-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-6-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-6-prashant.gupta_3@nxp.com>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, Prashant Gupta wrote:
> --- a/drivers/net/dpaa2/dpaa2_ethdev.c
> +++ b/drivers/net/dpaa2/dpaa2_ethdev.c
> +	for (queue_id = 0; queue_id < dev->data->nb_rx_queues; queue_id++) {
> +		other_q = dev->data->rx_queues[queue_id];
> +		if (queue_id == rx_queue_id || !other_q ||
> +			other_q->tc_index != dpaa2_q->tc_index)
> +			continue;
> +		if (other_q->mb_pool != mb_pool) {
> +			DPAA2_PMD_ERR("Rx queues %u and %u in TC %u must use the same mempool",
> +				rx_queue_id, queue_id, dpaa2_q->tc_index);
> +			return -EINVAL;

This breaks the reconfiguration of a stopped port with a new mempool.

rte_eth_rx_queue_setup() releases only the queue it sets up. So when
queue 0 is set up with the new pool, queues 1..n are still in
dev->data->rx_queues[] with the old pool, and the setup of queue 0
returns -EINVAL. A port with two or more Rx queues in a TC can no
longer change its pool. It worked before this patch.

grout does this: when a port gets more Rx queues or bigger rings and
its pool has no room left, it takes another pool and sets up all the
queues again.

dpaa2_dev_set_rx_pools() does the same check in dev_start, once all
queues have been set up again, so a real mismatch is still rejected.
Please drop the check here: at this point the other queues still have
their old pool.

Maxime Leroy
