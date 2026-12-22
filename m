Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DD7606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 16:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=sps+2BI3
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 9BD7E401CC;
	Tue, 22 Dec 2026 17:22:31 +0100 (CET)
Received: from forward502a.mail.yandex.net (forward502a.mail.yandex.net
 [IPv6:2a02:6b8:c0e:500:1:45:d181:d502])
 by mails.dpdk.org (Postfix) with ESMTPS id 22F2D401C2
 for <dev@dpdk.org>; Tue, 22 Dec 2026 17:22:31 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-67 (unknown)
 by forward502a.mail.yandex.net (postfix) with ESMTPS id F024E809E1;
 Tue, 22 Dec 2026 19:22:29 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-67 with ESMTPSA id
 RMik2E2eRiE0-37ExtiTo; Tue, 22 Dec 2026 19:22:29 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1797956549; bh=Quy16drsCMGugwq8e1QR83EcpkB2ohSARM5fi72dcCE=;
 h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
 b=sps+2BI3tWfrP+v8sL7ScWTE0wMb9IP2a0Wd2HKYmW5MPP1IVoiabW1iqXrkCUgRR
 3D0Uc8CmjyZ9Ez+N5/RvrzLg446DDLQpFY/kS0V2pein0eoJLCMc4y9tnluJ7WXE6E
 4ilpKlPX2bm8anyOKPllcz3CTyNdEuQK40rz/Ebk=
Authentication-Results: mail-nwsmtp-smtp-production-main-67;
 dkim=pass header.i=@yandex.ru
From: Roman Khromenok <roma55592@yandex.ru>
To: dev@dpdk.org
Cc: thomas@monjalon.net, andrew.rybchenko@oktetlabs.ru,
 stephen@networkplumber.org
Subject: Re: [PATCH v2] transceiver: decode CMIS module EEPROM
Date: Tue, 22 Dec 2026 18:22:26 +0200
Message-ID: <20261222162226.1015457-1-roma55592@yandex.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214075646.175257-1-roma55592@yandex.ru>
References: <20261201114906.3153711-1-roma55592@yandex.ru>
 <20261208090925.3850504-1-roma55592@yandex.ru>
 <20261214075646.175257-1-roma55592@yandex.ru>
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

Thomas, Andrew,

Could you review this patch for 27.03?

It decodes CMIS lower memory and page 00h only.
Page 01h and the lane monitors stay out: they are not in the
256-byte image, and ethdev does not report the CMIS type yet.

Is this scope acceptable?

The CI apply error is against main, which has no lib/transceiver.
The patch applies on next-net.
