Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8E4606A68E
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 16:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=T7iM6TQN
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A9404401CC;
	Tue, 22 Dec 2026 17:26:38 +0100 (CET)
Received: from forward502d.mail.yandex.net (forward502d.mail.yandex.net
 [31.44.14.18]) by mails.dpdk.org (Postfix) with ESMTPS id 8E5B9401C2
 for <dev@dpdk.org>; Tue, 22 Dec 2026 17:26:36 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-36 (unknown)
 by forward502d.mail.yandex.net (postfix) with ESMTPS id 8CC62C02B1;
 Tue, 22 Dec 2026 19:26:35 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-36 with ESMTPSA id
 WQiOJG7hwCg0-sCuPeBO4; Tue, 22 Dec 2026 19:26:34 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1797956794; bh=xcLuwsxyMkTScTdm3KBbRNIY2d8JMQDEKp/SN1DaXH0=;
 h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
 b=T7iM6TQNJX+JdfMq1PxaGNTeg3zQD4NukGH0vffKenML8p/BnUzHt37FcfF+T8CEb
 JwV2Bugh+MofO+6/+9xNCwdoRmgnRXRsNZqSufyKML4jak7cXEYq/c6E8npGEqGuUP
 jlI67Z+YqDaupIk9bRwaL5NziEn3tbAwJEVGePpE=
Authentication-Results: mail-nwsmtp-smtp-production-main-36;
 dkim=pass header.i=@yandex.ru
From: Roman Khromenok <roma55592@yandex.ru>
To: dev@dpdk.org
Cc: thomas@monjalon.net, andrew.rybchenko@oktetlabs.ru,
 stephen@networkplumber.org
Subject: Re: [PATCH v2] transceiver: decode CMIS module EEPROM
Date: Tue, 22 Dec 2026 18:26:31 +0200
Message-ID: <20261222162631.1015941-1-roma55592@yandex.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208090925.3850504-1-roma55592@yandex.ru>
References: <20261201114906.3153711-1-roma55592@yandex.ru>
 <20261208090925.3850504-1-roma55592@yandex.ru>
 <20261214075646.175257-1-roma55592@yandex.ru>
 <20261222162226.1015457-1-roma55592@yandex.ru>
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

CI applied this patch on main, which has no lib/transceiver.
Please re-apply it on next-net.

Recheck-request: rebase=next-net
