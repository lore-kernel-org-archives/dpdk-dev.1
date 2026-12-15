Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E64D606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 14:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=guqtH35H
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 22FF2401E5;
	Tue, 15 Dec 2026 15:23:19 +0100 (CET)
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com
 [209.85.210.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 34D5E401BC
 for <dev@dpdk.org>; Tue, 15 Dec 2026 15:23:17 +0100 (CET)
Received: by mail-pf1-f181.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so400532b3a.2
 for <dev@dpdk.org>; Tue, 15 Dec 2026 06:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797344595;
 x=1797949395; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vYOyGN9E46KCgnqvcQN1ooxFhdczU6PyPi+IJA6TIAE=;
 b=guqtH35Hhf77Xaukq0vLhYspR3UYJhnTvX34XWLyfwUdSExhBh74981kBoaVxjyA0e
 Yt+pRC+fKYbfzmwr0qK5NE0uwSWLL64aaPlHTIw77+SbvT/b5mymeRDVp+GXPI9WRsVW
 EWP3hj+2Ywg5XnjN6MCjcT1dDPUDObM52RryLGdaq7cbGWxrHZts3OdvUf6qkMusF7bt
 7iiv987AaJX5dMOv+e5HiMNuhnzOwjS9WVDiDFa9qGH4pLHu+gykqmNXmyrBfbV1QYP1
 cfvfHKeBwzKmyJPkt68BQKAGysgzdi6pN9fF/vGYmi1Zqo4813x0Km6IgXlwiRQj0OhQ
 t0bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344595; x=1797949395;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vYOyGN9E46KCgnqvcQN1ooxFhdczU6PyPi+IJA6TIAE=;
 b=zgXwohjnGdqwGBqyOgM9Nis8Tocvwj/1cDQAYFXJ8ffzdzXMuhHc5VoxzQqcMm35VO
 GIcPzEyUZnPaBXsMsjdlDLB5mo2DoVeu99h+3h8Jn9M3e4clECt02XjumT8uYSPNdUCu
 AJM898oFkb5+4SHVQ8ZrkUrlJYMyFwagu20pi3L3UH+kdzn3efAs2ZnekopYc/GpccBt
 yLYiNHUyxocU2zTS30K97JBxXKu9j1z0ee9Hleo0gYUwlArjHuIgw4zot0pTda5bzN6k
 rDY7eWIt2GB5xdkO1WsKsrMxvDpO58PsWGq/AqMB7F1Qf1grdU/KHymq5+zimQf/ESXf
 1t/g==
X-Forwarded-Encrypted: i=1;
 AL+hErH1nvl3E5VKUuM25Gml1+wx6D8VczexezXwziHLAoRba2fRfr50txqMBsGYKDFQkYTvgDA=@dpdk.org
X-Gm-Message-State: AB4q+uGdQTQ9N7yh7ztqRwHqtQkJ0mLDY5wi+HtwwVN7a8UA66BuMETS
 BIhQ9UFLSCf+dZbeUF+3N3PSpLCRq5JQihypu1euoSrzHZwPuUSMuFB3+o8L84/rMvg=
X-Gm-Gg: AZFdTZdG558NvhrbfpvksMLET7WdnAWcbnfHxkW7fejw3Qu0MuF+K0yH+E6QEBhFx5P
 Oypt40CSxxv62Tg7SeyEdxgo2H+DE8DfrxXr4JISkg0Q7cOby/OkIDWzt01oxAAKSdKQsQsgidC
 uMyRfxqZuX/xQ6yl5pd6OauXvwlgck1erP7yvzcPX7TgmhlZgjpBqYP7pX/aiY4yg+9SRnGKwIo
 1zXy0R6G/KySZ3C3eHkaL5siqeYvISEC9VtgkeloYnIOvo8pqr8Zl4Vs3Vc2ejSnnKb6wUfrDvO
 yMItqVa9gt5MgHtoDjsJFVaDg7L/7g1hHfQKZOy1OufZGqU1aht1zZvqeXb7pcHdiwT3x4kJ94y
 1ezcuB65oN70fHY4G2fHCbOfIgPv+F+JIxPqckpLZbmpi9EDEfI5B2KyqXnTrS82FJMlvMqh1/K
 +zASRNdE4edyWxQMp8y+3o1XEpItwiM9Wm2eypmKrG4UuCloRISavHLtFkYI5xNb2N/z4diQZVK
 JVtjNtzE3IC60E+bpzSa00zBGCYIvW/qbVz5tqJQoVy2yJEgCq7DkPE7r+OhylXN5FORQ+TahdC
 sVHqKJSWZQOmcmvrKptm4svCayMdiCOA61HKIBdT9bX1hyhezwDzkfChxskO0wE4kuSVjPs=
X-Received: by 2002:a05:6a00:139c:b0:8e2:1ff5:130f with SMTP id
 d2e1a72fcca58-8ef4f6ecc30mr2076934b3a.32.1797344595464; 
 Tue, 15 Dec 2026 06:23:15 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a5a0b12sm2331761b3a.50.2026.12.15.06.23.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:23:15 -0800 (PST)
Date: Tue, 15 Dec 2026 06:23:13 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Morten =?UTF-8?B?QnLDuHJ1cA==?= <mb@smartsharesystems.com>
Cc: "Robin Jarry" <rjarry@redhat.com>, <dev@dpdk.org>, "Bruce Richardson"
 <bruce.richardson@intel.com>, "Konstantin Ananyev"
 <konstantin.ananyev@huawei.com>, "Jerin Jacob" <jerinj@marvell.com>, "David
 Marchand" <david.marchand@redhat.com>, <stable@dpdk.org>
Subject: Re: [RFC PATCH dpdk] eal/x86: force plain mov for I/O memory access
Message-ID: <20261215062313.5934a525@phoenix.local>
In-Reply-To: <98CBD80474FA8B44BF855DF32C47DC35F65BA4@smartserver.smartshare.dk>
References: <20261215131720.1103026-1-rjarry@redhat.com>
 <98CBD80474FA8B44BF855DF32C47DC35F65BA4@smartserver.smartshare.dk>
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

On Tue, 15 Dec 2026 15:01:35 +0100
Morten Br=C3=B8rup <mb@smartsharesystems.com> wrote:

> So, the application/library is compiled to use some advanced CPU instruct=
ions (-march=3Dx86-64-v3), but some of those instructions are not fully sup=
ported by the execution environment running the application, which then fai=
ls with SIGILL.
>=20
> Doesn't this patch only partially solve the problem?
> I mean:
> 1. How can we be sure that the compiler doesn't emit unsupported CPU inst=
ructions elsewhere than in the rte_io functions?
> 2a. How can we be sure that the developer only uses the rte_io functions =
for I/O memory access?
> 2b. And that the compiler doesn't somehow optimize the rte_io function ca=
ll away, and emits an unsupported instruction instead?
>=20
> PS: Agree that fixing KVM doesn't solve the problem. I have seen servers =
deployed at sea running ancient hypervisors, because upgrading the hypervis=
or software was practically too expensive and/or risky.
>=20
> -Morten
>=20

Sounds to me that you need to downgrade build to a more generic cpu. If emu=
lator can't handle
what real cpu does, fixing the code is not the answer.
