Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B558D606A322
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 19:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bfXSRg1U
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0987D402D5;
	Wed,  2 Dec 2026 20:08:30 +0100 (CET)
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com
 [209.85.217.47])
 by mails.dpdk.org (Postfix) with ESMTPS id 77E3B402D5
 for <dev@dpdk.org>; Wed,  2 Dec 2026 20:08:28 +0100 (CET)
Received: by mail-vs1-f47.google.com with SMTP id
 ada2fe7eead31-7cc603a168fso5171376137.3
 for <dev@dpdk.org>; Wed, 02 Dec 2026 11:08:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238507; cv=none;
 d=google.com; s=arc-20260327;
 b=DNV0r+n1KrEmFvPqDDu6YcOXoXjafmyDavFGOX+NDL71aE0DEwSg5V1qZ9T7QV9iRo
 iQ/5jSeHLCgJEQdJCdG1wJiAa1Dllbluzcigp5yQdzl5Vm8wrPKDzfSxfy4Vk+5bqAc0
 kf3pofC4yQy2Hy7RF+qqDo1adGERNGRTJ8tEL7vD74rlHd0+pjST9K1xSyADkNRdq8vx
 GgWUxLZz9REP0sqluaR0NAwnsu3MUt0zmTpkIxAPr4x3oJNTgxzie9f3Ai6CYi5+VA2O
 t4pJcNhP6cMTSo1139Dj6Ct3Tw2mdiEDQgrNaKoL098RJAx0l2s3MAafLsgJRDPaIYFJ
 ZE6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=HAJ2fBGPJKozRtUtmKhmme1qYrHtkjx0zFD4LwcV97Y=;
 fh=ZDoA/QJAenPDULJgfbftjeoQ3rCcSnk+8KflBCnqGAQ=;
 b=WeFGO2fJWl8/DCHcsX6XOjS+GD88GkcuR1TZ9gToCxO4BRfRakEwd26cdqUYusew0a
 UwRLafBAxLXlPEeVwkJS2BGe+eX20sW13H7YarIgKSoXBNU5/uv+xSPk8SjlS9vsTWHd
 76C0LKaa3IQjagILbiFos8U4NsAZbX5gZ6Ktdh/O37zp2mdlyZ0sFiboWF0OAzELgHWM
 TWIek/XcNhj9juIiFqZSP3AKhbJ9Ze1igFqhzGWTk4wDdwhfUMJBDoZtinFxT1eGZuBn
 WEvViY54TpO+uJ2ooM7yC3tJQHq1bdyxN7azpjoy+/cyHm/SI6qaRSPhHsH5KPTS7V76
 iHQw==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796238507; x=1796843307; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=HAJ2fBGPJKozRtUtmKhmme1qYrHtkjx0zFD4LwcV97Y=;
 b=bfXSRg1UlFWM4i78OypoVqcCHdeBDFryhN8SvzHT68MrXcy1WaewQAsCs7x6vxyEcb
 DtkkMI7o1acxzisjwPylxC4mRkmcODiaJjPh0Bi+7w3PH3mLbThqnPAT2mB84NsjHmWU
 z60PdMho6JlITXj2OopnbS0/WGJ1c8yVcx2ZVyJrTIY8WQNN3fneOh0DlG4kdF9cQF87
 RN6o2EVJyr8y66mFnxz2Fk54nO6J7RsXkeEuV7yCh7YKpL7OtgIuqPxXbC3vpXbrxiJ/
 jslrSbFjcgs2OSvOKN5u2LaAEerV7LxU9Gnt5welKoCtcyi7U9sOfDjkEmSMKeGD3v8I
 Lu/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796238507; x=1796843307;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HAJ2fBGPJKozRtUtmKhmme1qYrHtkjx0zFD4LwcV97Y=;
 b=Tc4fJLD/+pPmva8orewKVsduVA6azbAoKDWqgVUu9b4GSF5syZXp3XX5LeMNtqMV4Y
 55JR4oSx4Oxcu+/eTu8W49Xy/5R8Xm1jr+PVtGgiKrmdSLCSXNK7oR8yxieQMISqxjfk
 bYb+E1KzdaWii2eCB9PDCYDpcNslEnzH3H3Gm3ZEZ+/v4/qL3BC5vbz8VWfBoxq4U3Ww
 YZy3ryfgaTx4YizB3X4A76KFUYETLtNtCg2IjN7Gpt8NlGDiSXWF3oQFtrUFZRsQCCz4
 87smB2FyynMF5kBA7mlYLFxCJVGDE5iq2wFAlgBigiWQpoNc42OCck9Vt9eHUKdHAjta
 ne9w==
X-Gm-Message-State: APuU4Z+dsA+1ZkCyqtkFv8EDrCxgOXGMvXUAHswmIpGaT/98PQFqqKCJ
 fDSPfHyAcjG9JoLKaugyXuvuZvTJkZh15n61nfU3KDJQEKjBN6BhiBjD6wXpBu1sstfFbUT1RWo
 LCXF2hBnVEqHwF/CwPFS2Do+d7KT21pU=
X-Gm-Gg: AZFdTZc5uJzqWQvppZZtqIEd7l+Gu8TJC6I8T8pJSGcKxAqLllAO9AXYgKHzbPi4YhU
 4nR2Gea3rANTz2X5qR8SwKOTT8FUULnkq/w1hht/oWWMt6JXZm1GWFkS6fvGJhR+1yC5zw7fBsV
 uIGh4qL9VVzccdRl/eukbgiQS/pEXTcBV4ToPY30z6xGdtKI+1QAGVG6jh+PUWwx6L6Q7vlb6rY
 4y0BViL2wWsRs5PNE+Y5EfIMuXsBYweYkeQ27HXi0k1nyz3W1uUd1fNkKk764e1g4DrGmkiCEvo
 owCokMuL0T4va6CVfq5ITxQSP/kIa4nVU0HqJYBfD53fQc2VM8/qMDlaP7O24uQDdwbHWhKrtVa
 T+b8yAct10B1ZGtG82lZfyWGKCBG2L7pH7piBWOHE7HadmAGtQMDkA75M7u16MbqSH1mvEp6Nkp
 ocr1Q9nxKcIZSqH9L3G6nhtt7fhSdcxTdLiFiDkMp5arezXzfeHw==
X-Received: by 2002:a05:6102:14a3:b0:7a2:7ccd:280d with SMTP id
 ada2fe7eead31-7d7393cd039mr28743432137.8.1796238507125; Wed, 02 Dec 2026
 11:08:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201222405.88922-1-scott.k.mitch1@gmail.com>
 <20261202171804.50287-1-scott.k.mitch1@gmail.com>
 <20261202171804.50287-2-scott.k.mitch1@gmail.com>
 <20261202092658.502c0d67@phoenix.local>
In-Reply-To: <20261202092658.502c0d67@phoenix.local>
From: Scott Mitchell <scott.k.mitch1@gmail.com>
Date: Wed, 2 Dec 2026 11:08:16 -0800
X-Gm-Features: Aa3M54oW9h3ablWUypL_fElgYW8FDT3vBVCSuJrwwLol8wWGtUtktkoFvYjDpaM
Message-ID: <CAFn2buBYeFnhPdogXBtx93QnKQK4ZonE9ZRNTVwOc0m7QRFBNQ@mail.gmail.com>
Subject: Re: [PATCH v8 1/8] net/af_packet: fix frame status memory ordering
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com, 
 mb@smartsharesystems.com, linville@tuxdriver.com, stable@dpdk.org
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> For me, it reads easier if you use __rte_atomic which is alias for _Atomic which is
> the type qualifier. This is in a bunch of other places in DPDK already:
>
> /* tp_status hands a frame between the kernel and us; order frame accesses */
> static inline uint32_t
> tpacket_read_status(struct tpacket2_hdr *ppd)
> {
>         return rte_atomic_load_explicit((uint32_t __rte_atomic *)&ppd->tp_status,
>                         rte_memory_order_acquire);
> }
>
> static inline void
> tpacket_write_status(struct tpacket2_hdr *ppd, uint32_t status)
> {
>         rte_atomic_store_explicit((uint32_t __rte_atomic *)&ppd->tp_status, status,
>                         rte_memory_order_release);
> }

sounds good, will fix in v9.
