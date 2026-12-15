Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F281606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 15:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UOm+UbRd
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 638EE40206;
	Tue, 15 Dec 2026 16:01:01 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id B611D401BC
 for <dev@dpdk.org>; Tue, 15 Dec 2026 16:00:59 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f11330e550so5683055ad.0
 for <dev@dpdk.org>; Tue, 15 Dec 2026 07:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797346858;
 x=1797951658; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5Tl+7jb7vwMWjqqU+0GEW7YCw4W+NCwHh0ZW8xt4pGg=;
 b=UOm+UbRdzxduJD4IQ5Dn7b6YscBj9ZhGf9g2RezDDqMp9m0dWnpJosQy8jcP29ba0K
 Ccpu+ZNRREvRCsXg+g2qKF9GqYN8LaUQsqAY1QSMJr/CY1JpPYmb4iRCsiqN4KHzWCKe
 MyRAIZm82GTyrtMnPFBHC1594nSX9JonbSXvrHWXgySGJ+zYW6cEmd+UjwJImpVTMFWh
 70NG0Jd4dcdPntre4Gkn809VM3Pc6O6TS3PBi2fwsl25iUemGhRYViNc0eKQhnslFHzn
 AWIJhuDVePcQCzm6WFdYQ30R6sl0miFBfxwWzuEdTYDjUIkaZFJ5uhT5YyQ12v/i2SRj
 OOpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346858; x=1797951658;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5Tl+7jb7vwMWjqqU+0GEW7YCw4W+NCwHh0ZW8xt4pGg=;
 b=OZJf1Be/m/ATX564e+sMXUS0ywXBbiBOHKo2bho+90uKUIope++SJb409NlTEwZcCs
 Tk/gmvvIv9V0Qh/Uj3aqKma07n8RB3doyJ0R2XA4gA5wdTWFbtNhSe72EBDaXCHD5QA7
 LHeMl8yHeV7Kec5MOtveUu+T/Z4tgiLUgKIBOXzV3F04/n+qwOaujh6xbD2xNbX2PYJQ
 DmqZaW97XZj8AWohzFdybECI9cD5QGSqy8B8aL+JMPNzkxvAB8EKu2O2EKoJcSW4rq2d
 EIHH1AtILDUWbzQo8neSWr3ujvotx8Wo4iE++hMUMpT5clBwMjsIs4xn5QBVRutdcbJa
 y4ng==
X-Forwarded-Encrypted: i=1;
 AL+hErFmP+meytTGC4dESp5mjmHbNhZ2K6joib+HoqHZTRjzQYDQO2l4zq5MlcvGa0mTrqh3H3o=@dpdk.org
X-Gm-Message-State: AB4q+uHc2DGUu0H/pCDh6PX8Ycr58WtZcW6MTE5Nx5qf8Z2wxtibCAME
 g28Faz88YFlJgwZrVMTz7DYu04bdcX96c+cMFKYKON+viq8zd+6cfIQdCoKtW0q+vRg=
X-Gm-Gg: AZFdTZeOq4GXR8akJjAQORtpzHtroKDN+N20qFHSZ08hXYdG5UyuCxRF6vC5OqS39Rs
 OQcKegVhcl/oDC54kUHAZdbHEVQaA7oOg+C8LsM1zrbL7OrRSptn/Qpt7YdOMNeTfOd2/5+vJWL
 W3SOj9I3ExAjBaZBq/jfPRUPg8a74WwbU0JVqgIvZDynMtPlf01h5ZEuRs1JLOQn+EulL1C778u
 q2YmcTnftB+AZa1x/c1kPESKjLl9/vOIK+S5uNx6DVTHGsA9vTntV3jMaoHuebCuJ4NOB7/oxPl
 pHuBAqu1uIlHN/lI6UOVw/f0jKB3FaI35/LagvzOdlDwwuP5rcSKatitdr+2d6KHn7gEDP37dLH
 rC9zDaSaCdYKzyBwlT4Qml1432ueO6iiyEBLjKsHfPzBijty1NYF6uw4ud199Xo0Yx6i+TStcp+
 c9z29InSJgPsaCjGtuA118uVkZs5Lm5JcKCe3hfuFU9jug9WJlPHRJHQ+uNMCcmj9jij5EGNkwj
 3SNq010NKr47wZxvlyll7qPpto4K/Vs7NLPZY49Xiyuq+HiNhyuaAm1ZsGOEZcnsDVkEnCCwbB7
 CKBG0Ec1hoiHS6Rg26J1j5CTHVWjunXB02flR+HbJsgjuxEfnYUlw8bzMAdMqg0R0AS6pzITkTE
 liYChAC95xJaB+190
X-Received: by 2002:a17:903:1ae4:b0:2f4:9ac7:e723 with SMTP id
 d9443c01a7336-2f5047c8573mr23944535ad.42.1797346857962; 
 Tue, 15 Dec 2026 07:00:57 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9b3c8sm25312755ad.42.2026.12.15.07.00.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:00:57 -0800 (PST)
Date: Tue, 15 Dec 2026 07:00:55 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Cc: Chaoyong He <chaoyong.he@corigine.com>, Niklas =?UTF-8?B?U8O2ZGVybHVu?=
 =?UTF-8?B?ZA==?= <niklas.soderlund@corigine.com>, dev@dpdk.org,
 stable@dpdk.org
Subject: Re: [PATCH v2] net/nfp: fix wrong argument order in nfp_encode_basic
Message-ID: <20261215070055.360e0284@phoenix.local>
In-Reply-To: <CAEyM3Y15jV-CWGSDR1-U5ZfLd56DMo96orFD-BjrX7PeGzsm6g@mail.gmail.com>
References: <20261116172037.5347-1-ms.bulatov7@gmail.com>
 <CAEyM3Y15jV-CWGSDR1-U5ZfLd56DMo96orFD-BjrX7PeGzsm6g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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

On Mon, 14 Dec 2026 14:36:26 +0300
=D0=9C=D0=B0=D1=80=D0=BA =D0=91=D1=83=D0=BB=D0=B0=D1=82=D0=BE=D0=B2 <ms.bul=
atov7@gmail.com> wrote:

> Hi,
> Gentle ping on this patch.
> Let me know if you need any changes or additional information.
> Thanks,
> Mark.

Patch is one of the 80 patches in next-net waiting for merge to main.
That won't likely happen for a few weeks
