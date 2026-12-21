Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB050606A335
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 09:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=oktetlabs.ru header.i=@oktetlabs.ru header.a=rsa-sha256 header.s=default header.b=jxmmO4jb
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id EB7F74018B;
	Mon, 21 Dec 2026 10:25:09 +0100 (CET)
Received: from shelob.oktetlabs.ru (shelob.oktetlabs.ru [91.220.146.113])
 by mails.dpdk.org (Postfix) with ESMTPS id 39BBE40041
 for <dev@dpdk.org>; Mon, 21 Dec 2026 10:25:07 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 shelob.oktetlabs.ru 1D69A41
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=oktetlabs.ru;
 s=default; t=1797845106;
 bh=jgmekROxbPCVnKArxOluVgHM01xccVDdEfLrfuT4zvU=;
 h=Date:Subject:To:References:From:In-Reply-To:From;
 b=jxmmO4jbCcuU5ed3LhqCBzghfs0rPLwzPuIs9tJ6Dm09qgyQZHiwu8CYlBZJeDr8f
 2cX4GSjS4Es7GNw2LlNBMIqFql0IWaH/ysRzSRKAEOwug4Ye0PWGEfroNvcrSp6Zek
 qgdO4JCxr1xuz660yHc1MAnD5lgYIJAtCg4S03+k=
Received: from [192.168.38.17] (aros.oktetlabs.ru [192.168.38.17])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by shelob.oktetlabs.ru (Postfix) with ESMTPSA id 1D69A41;
 Mon, 21 Dec 2026 12:25:06 +0300 (MSK)
Message-ID: <ddf77a29-2406-4fe2-ab7d-9d86702ca4da@oktetlabs.ru>
Date: Mon, 21 Dec 2026 12:25:05 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 18/22] net/sfc: remove redundant flow argument checks
To: Stephen Hemminger <stephen@networkplumber.org>, dev@dpdk.org
References: <20261211183019.955767-1-stephen@networkplumber.org>
 <20261217202845.1535754-1-stephen@networkplumber.org>
 <20261217202845.1535754-19-stephen@networkplumber.org>
From: Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>
Content-Language: en-US
Organization: OKTET Labs
In-Reply-To: <20261217202845.1535754-19-stephen@networkplumber.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_ADSP_DISCARD,
	DKIM_INVALID,DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 11:27 PM, Stephen Hemminger wrote:
> The checking of flow API args is now done in ethdev.
> 
> Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Acked-by: Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>

Stephen, thanks that you care about it.
