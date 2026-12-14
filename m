Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C53A606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 07:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=dUuUMe/E
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9E8464021E;
	Mon, 14 Dec 2026 08:56:52 +0100 (CET)
Received: from forward503e.mail.yandex.net (forward503e.mail.yandex.net
 [93.77.172.88]) by mails.dpdk.org (Postfix) with ESMTPS id 11239400D5
 for <dev@dpdk.org>; Mon, 14 Dec 2026 08:56:52 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-78
 (mail-nwsmtp-smtp-production-main-78.yp-c.yandex.net)
 by forward503e.mail.yandex.net (postfix) with ESMTPS id BE738C037F;
 Mon, 14 Dec 2026 10:56:50 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-78 with ESMTPSA id
 muRxuo0c3uQ0-iLI14AfY; Mon, 14 Dec 2026 10:56:50 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1797235010; bh=wW6Wk+dLDnmld4LBF/CS/1kYZXg0wRc9zaMsCVzo90I=;
 h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
 b=dUuUMe/E9N9cmJ5XeaN/PjZerri7HbjeOyPpTkyQZ9L3JRj29aOanfbDImWGKqXQo
 zncNk9DF5EoU2ByEjAug9CbrIJeU3GsYEq8aASwTC8o7iIlifxSP/eNDNzan06qXfz
 JQIquZhRmfJZyhNWv+g15L4GEWvbcllSJbr4VrpQ=
Authentication-Results: mail-nwsmtp-smtp-production-main-78;
 dkim=pass header.i=@yandex.ru
From: Roman Khromenok <roma55592@yandex.ru>
To: dev@dpdk.org
Cc: stephen@networkplumber.org
Subject: Re: [PATCH v2] transceiver: decode CMIS module EEPROM
Date: Mon, 14 Dec 2026 09:56:46 +0200
Message-ID: <20261214075646.175257-1-roma55592@yandex.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208090925.3850504-1-roma55592@yandex.ru>
References: <20261201114906.3153711-1-roma55592@yandex.ru>
 <20261208090925.3850504-1-roma55592@yandex.ru>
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

Stephen,

Still waiting on whether this scope is acceptable for 27.03.
The patch decodes CMIS lower memory and page 00h only.
Page 01h and the lane monitors stay out: they are not in the
256-byte image, and ethdev does not report the CMIS type yet.

The UNH apply error is against main, which has no lib/transceiver.
The same patch applies on current next-net-for-main.
