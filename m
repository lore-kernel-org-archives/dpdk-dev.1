Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A1D606A68D
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 17:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=heraMqil
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4F67C401DB;
	Tue, 22 Dec 2026 18:21:07 +0100 (CET)
Received: from forward105a.mail.yandex.net (forward105a.mail.yandex.net
 [51.250.124.101])
 by mails.dpdk.org (Postfix) with ESMTPS id 9F058401CC
 for <dev@dpdk.org>; Tue, 22 Dec 2026 18:21:05 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-83
 (mail-nwsmtp-smtp-production-main-83.yp-c.yandex.net)
 by forward105a.mail.yandex.net (postfix) with ESMTPS id BCF88147EDE;
 Tue, 22 Dec 2026 20:21:04 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-83 with ESMTPSA id
 2LjdSV0eRKo0-R2eXXpYE; Tue, 22 Dec 2026 20:21:04 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1797960064; bh=N97s9IQgcZtIjVq1VrzzTVUip5oXKMccItIUrfyvlE8=;
 h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
 b=heraMqil5WxgbYBC28Lq1b68Wz+juoY1CuSb/f8mwruq6Ey/jzjAd2SfnlN1Emvp2
 CNWbu5ccqb46doSUZwau8T/p6yxpANyifGnYkZc+oV6tUuAAaS3f/U4rOuyaGU1r8X
 4KTdSobsoXC39EdvGHaAExyK1nD8larXoi2lenKM=
Authentication-Results: mail-nwsmtp-smtp-production-main-83;
 dkim=pass header.i=@yandex.ru
From: Roman Khromenok <roma55592@yandex.ru>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, bruce.richardson@intel.com,
 konstantin.v.ananyev@yandex.ru
Subject: Re: [PATCH] build: add meson options for compile-time limits
Date: Tue, 22 Dec 2026 19:21:01 +0200
Message-ID: <20261222172101.1019262-1-roma55592@yandex.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222090042.213c682b@phoenix.local>
References: <20261222161031.1013320-1-roma55592@yandex.ru>
 <20261222090042.213c682b@phoenix.local>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 18:00:42 +0100, Stephen Hemminger wrote:
> Not sure about all of these.
> The point of rte_config.h was to make some values hard to change
> since changing them has big impact and other values are not tested.

Understood. The default values stay the same, and these limits remain
part of the ABI of a given build. Primary and secondary processes still
have to use the same values.

I work on a project that has to change these values on every DPDK
update by editing the headers by hand. I would like to automate that
and set them from the meson build configuration, the same way as
max_ethports.

Which of these options would be acceptable?

Roman
