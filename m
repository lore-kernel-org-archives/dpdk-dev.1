Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DECD606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 18:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VNe9ve84
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 532124061C;
	Thu, 17 Dec 2026 19:34:22 +0100 (CET)
Received: from mail-pf1-x435.google.com (mail-pf1-x435.google.com
 [IPv6:2607:f8b0:4864:20::435])
 by mails.dpdk.org (Postfix) with ESMTPS id B6F54402C4
 for <dev@dpdk.org>; Thu, 17 Dec 2026 19:34:20 +0100 (CET)
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8e62bd929acso716783b3a.1
 for <dev@dpdk.org>; Thu, 17 Dec 2026 10:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797532459;
 x=1798137259; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YNzB9OQ3T4IeFe+E5WaaArRGrYlZQEHY40aqE1HWTeE=;
 b=VNe9ve845znUPP+JhAzbJaK+r+WEgsBABGE0An+nu46R2j3+xfmD4kGwqqY0FjgGGC
 GfH7hr7KNf/KYe73EVZ/ozJ4aNhCNcRosNTZCQFf05CN8L6DP/01kgrKSTxcGUxSfERU
 qTgKZyw7FX0PcMCxbksn63yD10D1xRtM0GAdjGPikAi4SGTFMlXUbFatmmqpcJ6tXQRg
 zUWXJIIixJ/dom1yVm8v5YaIoB+Nt7sZN8jz0rCkn6H6eP1kzEouTZYqHLBydl3CBrP2
 DvrFTr6pSTtpdc1zKZsPYriKY1IvOMHEIOGvEdvTecsz4zXZtl6X/N/togkDJOMrHI3Z
 Xuhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797532459; x=1798137259;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YNzB9OQ3T4IeFe+E5WaaArRGrYlZQEHY40aqE1HWTeE=;
 b=Sjrlp3RMkiIXt6wy9GXiUn1JK7/Elm24nFj8mesePd6Ug7yZhp7pZtNjtjYLDAX09x
 ydRzAVNfe1CS5CxU1qg5NAgvs/4DztnDarb8FZSZCmnHRkeAwdERJUCavUzXBQZnLABm
 XY2KghO2BW7jmZMjHGOg7O4e0V04D0zZR8Eo+Sm/FPoUuITz4cZpa4O4jT09bWmvE+ey
 V3D+a6faegObqTyNF6QGiEN03r+U9+iVA1VgTfB2pW3bInAWrB2dXRpH21GibqRVPUiz
 owlHKwe3zLtcHqzr6ryxb8KS0HsSSkRHnLBKl7eKFFE15Maeshr8In8kQWoYiW1YDLSa
 8UzQ==
X-Gm-Message-State: AB4q+uEqBQOM9pvmQHRKajk1bAicS41G1aramBFHNpymbtDIxjeTkcLp
 C2yERT8dpJ+7g9DnvVkDBA+zKBh8B8xnwM8KbPs3KQ8b5nIrQZEMzKbRbB970dIICog=
X-Gm-Gg: AZFdTZe9yU6LJjn1YjsYNy/0D/8JtKZNGAGhzw0D1qv7DfeLJ1lRVlvrK0AuccvQqxi
 31pFgGVWTj98lXIcrsxCQAJtvmZoVkT5IgK085xgLvKnWEbza9RcgKctH8JqcTsGcExwZOd8kKd
 GmxFbNr5VQKFgZscQ72sgCxkRNA5869V6g+6H2ZSM8o5L/LOegtg3KRaI6oOKweFederSBVP/bq
 QqKlSiGtYxhi/7Xz4dvCLfHYaPHg6JFpu0Gq3KNh9RRik8ZRAc3Wpx9jBAHmoN4cBR+plFlrKqw
 dAM4sQ/WLgXdCwHXEvwmbG7UoKbKMOOa7TU6RyPUiJjPh6xEEqZqYe/r52SPKeQiG6CUMuOuMdp
 u3KeX7FDo8ciwPIz7R7Eqf4Lw2wPyY9hq/QUOmEZKCCiX8IGonfYR7l7MW7BEKHHcQo0hEfZ+Eu
 C/NEZ8k0UAMt/sSDdbB3eC8i+iPUYF1J8R841uk7u6hFY4ZZfQ3NikEFUfdn5ov+vkmvuqY3EZ8
 F1qHLH7ZYHDCKQXDAMCett54QVqnRKyCj8VbivxyO0Vt3adpRhllNePiCFhOf9hcYX60M3n2/Jb
 2xUI8wCVD40rqfMYSC5/Ntz6Z64BmTHJNbNW9/4pMbWvf4V3o2Z2HKyIcL7HrJF/lwlAZidQ17w
 B7TiBG6NdOU/FQrPOBsdoRnC7oAFtBfN48yqCtA==
X-Received: by 2002:a17:90b:2782:b0:3b4:ca86:8bc4 with SMTP id
 98e67ed59e1d1-3b9701a97b5mr2168583a91.46.1797532458944; 
 Thu, 17 Dec 2026 10:34:18 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d7715sm17351882a91.3.2026.12.17.10.34.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:34:18 -0800 (PST)
Date: Thu, 17 Dec 2026 10:34:16 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
Cc: dev@dpdk.org, longli@microsoft.com, weh@microsoft.com, stable@dpdk.org
Subject: Re: [PATCH v3] net/mana: fix port teardown in PCI remove
Message-ID: <20261217103416.0d89e780@phoenix.local>
In-Reply-To: <CAL+mCpN2EHi5cvR1trsPmcGjnENB8yJk6NibX=7SsnKrkY0x4w@mail.gmail.com>
References: <20261216114109.82220-1-amiyaranjan.mohakud@gmail.com>
 <20261216182208.96761-1-amiyaranjan.mohakud@gmail.com>
 <CAL+mCpP56B7qS_Hs23j9VwCC3W7hGW10GWMsag-m9NAe4RPPOA@mail.gmail.com>
 <CAL+mCpN2EHi5cvR1trsPmcGjnENB8yJk6NibX=7SsnKrkY0x4w@mail.gmail.com>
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

On Thu, 17 Dec 2026 21:04:24 +0530
Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com> wrote:

> AI suggestions:
> -----------------------
>=20
> Netvsc owns the port lifecycle. hn_remove_delayed() is scheduled once per
> port (one alarm per INTR_RMV event). Each alarm handles its own port:
>=20
> Alarm =E2=91=A0 (for port 0): stop port 0 =E2=86=92 close port 0 =E2=86=
=92 rte_dev_remove =E2=86=92
> mana_pci_remove
> Alarm =E2=91=A1 (for port 1): stop port 1 =E2=86=92 close port 1 =E2=86=
=92 rte_dev_remove (device
> already gone)
>=20
> If mana_pci_remove releases all ports in alarm =E2=91=A0, it races with t=
he data
> path (the hn_recv_pkts crash you're seeing). If it releases only one port,
> it's doing netvsc's job.
>=20
> The cleanest fix is to remove the port teardown loop entirely from
> mana_pci_remove and let each hn_remove_delayed alarm handle its own port.
> The NULL guard in mp.c protects against mana_shared_data being freed by
> alarm =E2=91=A0's mana_pci_remove before alarm =E2=91=A1 stops port 1.
>=20
> Does it make sense @Stephen Hemminger?
>=20
> Thanks
> Amiya

Hard to say, what does matter more is that every PMD that does hotplugish
kind of operations needs to do it the same. If we have removes happening
in interrupt handler, alarm, and release it gets messy and hard
to be safe.

Claudes feedback is:
The netvsc path does not hit this. hn_remove_delayed() only calls
rte_dev_remove() after every port of the device is closed (see the
all_eth_removed loop), so mana_pci_remove() finds no ports there and
the v3 loop is a no-op. The alarms are serialized on the alarm
thread.

mana itself never removes the device. If mana_pci_remove() ran while
hn_recv_pkts() was still using the VF, something else called
rte_dev_remove() on a port owned by netvsc. Please send the
backtrace of the remove and say how removal was triggered
(testpmd --hot-plug-handling, app event callback, eal cleanup).

The NULL guard does not fix that case; the port would still be live
on a removed device. Keep v3.
