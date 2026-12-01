Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1142606A329
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 22:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icDf8JdX
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4CC72402BD;
	Tue,  1 Dec 2026 23:32:21 +0100 (CET)
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com
 [209.85.217.51])
 by mails.dpdk.org (Postfix) with ESMTPS id 16F9F402B8
 for <dev@dpdk.org>; Tue,  1 Dec 2026 23:32:20 +0100 (CET)
Received: by mail-vs1-f51.google.com with SMTP id
 ada2fe7eead31-74ab99038afso7955201137.3
 for <dev@dpdk.org>; Tue, 01 Dec 2026 14:32:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796164339; cv=none;
 d=google.com; s=arc-20260327;
 b=PpKANNmcJLZTDlmR8TFd1NBvlHRtqS0SPu66gtagOn58BgVvkqsthOCcr6enbnVOPn
 /15VwIbOyPUaiMq+UaglsxJ5GmYUfCcoBJzMRpZSGAJ673piT0BpVE/lh9CSJR7x/rYy
 gmYiyldxqpOvvUKjoKmqEPUgfCfNWAJm7zI4pR25+Es+hOdMtI3apJXRGZnu69euQNAV
 t81tbYO6uFzO/fkW4gHX6kb482lDaf2vGlc0I+oEmvy/vmjjI0Ci1cKfR944V7ng6wt1
 rA9CrbGreV56KbTZCqzqpyndi7EZN47lQYpC2LADmjDYYKhIQZeNwmkqZIOWcQywnI+4
 GCFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=AvWJRtXIlTPcvSTSekH0Lcgj3kpmyZLETs6JlSGiTzM=;
 fh=dwv18HYgEdrmTt78sc2LNmklzTRDym8NTOHNM0+hDyQ=;
 b=re1qa5k9rbVKCGgjomWAJXFOavrtb0mCS76EJVBLMIk2U99OYG+rpwIPCNtOStjYNs
 H0Cn9ZQNaK1ah/9TJuu99Hm7cSCbuJWOTE7FQmJAFWOVNmpK5npfLKsDtbgsoygbI8m6
 rOxx4/4hW7YvP9RDljwluCrjWpl7gAXPcYGtq3OnjCyYJJKqymFIiUQc4RJotHIi/Ggo
 pX1/OaPoAW35EUEV0Do8lQNw8Fb/QlKVwtrEK/8rBYdavl28JSlzy+jXz5zGc/Y8hmiC
 vNnXfqF3naW+0FfcxAcLMdXDTMi8w6rFgffMCFeaCRG5AtqrwhgqofTtDObngP0qIZeY
 Kpxw==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796164339; x=1796769139; darn=dpdk.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AvWJRtXIlTPcvSTSekH0Lcgj3kpmyZLETs6JlSGiTzM=;
 b=icDf8JdXLE3KhnIRZ0F6F0TLas5mBh675UfYBxsg/Rzy5A9I2DKZGDE4Ro0oUKdWOr
 vLtuQnR2hHSNazmTnB51zfGFNGV5Nf4xd/3zwhcDO6IdDvU+q6nsPl+1LyaiCGPODMdr
 4WiQjhXQyrp+rvNOXE3kjCyguAkwmU0HpPLb1PJVE1LpUxBKRTj2BMwWS01ckulBSc4o
 IK2JJNF047oqIPWQOon3wvxByu9vs2OsrVRW8Y4Ovxz3yBd8baJxWhDJnAz6Ki89bhZs
 lk94sp5wT2JGG+BjpcPDeZsCfZlCFJXsQVVYHuuVv1XC2+edh9Q4mshw0CO8ie8kJ0tM
 34cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164339; x=1796769139;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AvWJRtXIlTPcvSTSekH0Lcgj3kpmyZLETs6JlSGiTzM=;
 b=gvn0hKEUVnAolf0SG46mMudGnoOVZSNZQn9P60l+jdkc3wjliKUSkma+HIzvgCUfEp
 1OgGz/Kna6qZSXjnm8PaibqjmzjLPrenHa5WCayYy11t6L2N2BpCufGTe/GJzQOAvdqZ
 c2MdG35t5ojTz2e6k/v+9xzbbL28s5WjtkpgkWhu2xJCudmC3esND5Bkj1KSd6yA9Ncx
 a7rWUJHg1No7fvLm06wjCaOfL2ucWglUtvEpGKh3J225l+evfaNh5dgcCvM3Ps3R6+2Q
 qLHzmgR2zHoCPUoUniB/Idas2LtaVIGNlGhcVMWfGvRP0Fy2d7AoIRqXuJ5Kbzuhi7ro
 t34g==
X-Gm-Message-State: APuU4Z/nDFT9BVeqGtUcOZOP+g8MRAH7D+8Fe+I5KQECrOeKtu8TTLwn
 UmZlmBEA+eDljatIYQ672H/ZG5ggEx04e1UehzlgDRJFiRKtb/Kw6iak61dufMDkJcPe1Qrs6kW
 uOAOqtGsVphB1y4jWB44fGlGgHZXX83pBiMKI
X-Gm-Gg: AZFdTZcuPNgqEc6u9x1xcvPE0X1FMYB6dK46IqQw8afM1ufB+jK6DnGuCkHzC6oo9SL
 PEc85VTs4tSx9lkaW/XVd3/VlYAoG0E0k4UNGQp3IDdastR1bw1Wkds+at+U81m+cuZDY4xuyTe
 JmUA4Yl9HcfJn0Nr2P5VR7T0TvgfKs+ODyQA7TzrjWSi0IumC+kapTms/nNDeex9LVtiQZDJElb
 tu+M0ij7mhihC/SKHpbIogtPGTFDHRY6mohv6uAxuZztS9PFwARd7rIbAWqJ0MfSosFYB/2Tjfy
 HK0xBDmoZVoRJdi0nPT7Ci8Z5Ion7fgiBOHQtXA2FPxYXucjUW8GLs4NDzNBMpQ3Bl80zwb5hzY
 BtrmUBd49J23ntlFrF3ha7tVWRz6i1eBkcwLgMd9aNZ+x0S1ZlWEACzom7CptMUbv
X-Received: by 2002:a05:6102:4245:b0:7ce:62a0:6a14 with SMTP id
 ada2fe7eead31-7d7393908e2mr25605369137.9.1796164338849; Tue, 01 Dec 2026
 14:32:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260206011141.2377-1-scott.k.mitch1@gmail.com>
 <20261201222405.88922-1-scott.k.mitch1@gmail.com>
In-Reply-To: <20261201222405.88922-1-scott.k.mitch1@gmail.com>
From: Scott Mitchell <scott.k.mitch1@gmail.com>
Date: Tue, 1 Dec 2026 14:32:07 -0800
X-Gm-Features: Aa3M54qlQMJgQA3s-KA7FGqvlwnFohMI-Jl_lnSxapXxgiNaWzf7Dfp37ljEVPk
Message-ID: <CAFn2buDmNGy+ySpRvZXqqtUtMzDaBFqsNyOvA2wqz7Qf0WNT_g@mail.gmail.com>
Subject: Re: [PATCH v7 0/4] net/af_packet: correctness, performance, cksum
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>, 
 David Marchand <david.marchand@redhat.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Depends-on: patch-173506 ("test/cksum: fix EtherType of IPv6 TCP packet")

On Tue, Dec 1, 2026 at 2:25=E2=80=AFPM Scott Mitchell <scott.k.mitch1@gmail=
.com> wrote:
>
> Fixes and improvements for the af_packet PMD. Each patch adds tests to
> app/test/test_pmd_af_packet.c.
>
> 1/4 fixes tp_status memory ordering and frame addressing.
> 2/4 bulk-frees TX mbufs.
> 3/4 adds a txpollnotrdy devarg so TX does not block in poll().
> 4/4 adds software TX checksum offload, shared with the tap driver.
>
> Depends-on: patch-<fix id> ("test/cksum: fix EtherType of IPv6 TCP packet=
")
>
> v7:
> - rebase on 27.03-rc0
> - fix the gcc build of 4/4 (address of packed member)
> - 1/4: acquire/release fences for tp_status (rte_smp_*mb() was removed)
> - 2/4: keep VLAN insertion before the size check
> - 3/4: parse txpollnotrdy with parse_uint()
> - move release notes to 27.03
> - add tests
>
> Scott Mitchell (4):
>   net/af_packet: fix thread safety and frame calculations
>   net/af_packet: RX/TX bulk free, unlikely hint
>   net/af_packet: tx poll control
>   net/af_packet: add software checksum offload support
>
>  app/test/test_cksum.c                     | 231 ++++++
>  app/test/test_pmd_af_packet.c             | 813 ++++++++++++++++++++++
>  doc/guides/nics/af_packet.rst             |   6 +-
>  doc/guides/nics/features/af_packet.ini    |   2 +
>  doc/guides/rel_notes/release_27_03.rst    |   6 +
>  drivers/net/af_packet/rte_eth_af_packet.c | 249 +++++--
>  drivers/net/tap/rte_eth_tap.c             |  70 +-
>  lib/net/rte_net.c                         |  70 ++
>  lib/net/rte_net.h                         |  25 +
>  9 files changed, 1332 insertions(+), 140 deletions(-)
>
> --
> 2.54.0 (Apple Git-157)
>
