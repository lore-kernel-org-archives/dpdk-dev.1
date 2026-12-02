Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC82606A322
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 20:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IVGKFyF2
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 57AA2402DD;
	Wed,  2 Dec 2026 21:19:19 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by mails.dpdk.org (Postfix) with ESMTPS id C9251402D1
 for <dev@dpdk.org>; Wed,  2 Dec 2026 21:19:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796242756;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=zwsa8Hq0hbXSPaGo+r4WuWgfD0eSdQQjKCHdIJVBeyw=;
 b=IVGKFyF2Rf/4gstBfPzZrcHotK2eZwij/1POdntge5hy6tkGRBQA9+ephjIEu4NiKa2Muc
 Ja7RrZvk+5h5VUTHN42wa8mH9WunO0iTLZgRhtwVU7HGosomYOnaQQDclk4jjNDmjTxnBh
 W0vXZsji8HYzCR30+rzCb6qiCYz3Ka4=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-57-NErQ_g4_NQefV_POo2zNhw-1; Wed, 2 Dec 2026 20:19:15 +0000
X-MC-Unique: NErQ_g4_NQefV_POo2zNhw-1
X-Mimecast-MFC-AGG-ID: NErQ_g4_NQefV_POo2zNhw_1796242754
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4aae099f5baso6877594f8f.1
 for <dev@dpdk.org>; Wed, 02 Dec 2026 12:19:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796242754; x=1796847554;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zwsa8Hq0hbXSPaGo+r4WuWgfD0eSdQQjKCHdIJVBeyw=;
 b=BnzSCThBf7YQDN4QJScGj35lI9zdaPWXbyan3ThZaHcrzw5oQvv2yAvL8QLsQie0f5
 YUodsQ7pKm51YVptcnIFL8vXvSg8hUcrRUJaKlGiJ4cTnG8LKdBdO7d4nko2X+Dcahe7
 6x9w085AowkYCVz47+YKE6Xs+PXuK20Yo3s40m9i1nlJi45N2swJ2ZcPDpHV9SJyNtcJ
 NXfN2JIBw5gAiI0SOsgAHGMRlKocOoxAh6h5RQPVie58WX0ZLUH5YUvM6j7NGED7EAa8
 +ITUBQsGno/6s3zJg+62NtS7nZtbJ41F6tSdCSU68K6AeWuB8Ksqbdg1oDhAz9Fd/ar8
 Gbfw==
X-Forwarded-Encrypted: i=1;
 AL+hErGjLdITTE+j2hwkRX2ayqpgZM8WS63CKPPsIhFClCbPdsuOcEvFe5T3Tw8JUpy5N/s70i4=@dpdk.org
X-Gm-Message-State: APuU4Z8RWYXcD7olGR9dPUSLD8e3aUk+dZbaQhnmMeEYEt682B1oPN68
 zycA98WgTzz6Eq1EudebzpKTNGSBHA2l3QJQM8n9wHlmQpKNK4rTTaGO9fVTiNVb7PfW+GjlMGl
 YbalMr9ulCHUY2FA5e/7S9pZkgudhZuEIRC0sMJnPkH3Oy5l13Rin
X-Gm-Gg: AZFdTZfLhJz2w3/tocQ+pm/SZBaH61HmQJDT0N+Vcmd6M5gxwRpptnhFi8IkaoAOlS0
 AbBWNbrYrlBpe4w2QIJbWUEqSCFSyMttZQS+ymd+ksbyI/l/UguYIkBJzQY/xkimr8E41/h6jOX
 6VchRBVELeGUdoSmZxnKDTrNXzJ/NOVERXjeM2OPPze0CAFDJh/9Q6H6UoB1CdfJzhRnViPo/th
 LVtUpV1YWpfqPa/N2rJaMw9SuWzeyLkO3Z03mDpIz7QcSJVSzNYaVHlmO1AytFiw9UGNGce/tS/
 wYoR4e+gy8h7nzgohXLCzaDt01WVSTsCfyiCLoT1ouqSOW2m9hxiz8qeODUMY78q94y0qvi8MHx
 /9460OM/bGa1/TWmWBmgWL7gnnerPG1gUouqRKRym/U2aA9oq
X-Received: by 2002:a05:6000:2c13:b0:4aa:5396:a7ad with SMTP id
 ffacd0b85a97d-4abb16e2e36mr80318298f8f.31.1796242753739; 
 Wed, 02 Dec 2026 12:19:13 -0800 (PST)
X-Received: by 2002:a05:6000:2c13:b0:4aa:5396:a7ad with SMTP id
 ffacd0b85a97d-4abb16e2e36mr80318269f8f.31.1796242753396; 
 Wed, 02 Dec 2026 12:19:13 -0800 (PST)
Received: from [192.168.0.66] ([78.16.71.220])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a680483sm79474988f8f.28.2026.12.02.12.19.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 12:19:12 -0800 (PST)
Message-ID: <761b659c-c186-4a3e-9268-9922195c5d3a@redhat.com>
Date: Wed, 2 Dec 2026 20:19:11 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/4] crypto/ipsec_mb: add support for IPsecMB 3.0
To: Radu Nicolau <radu.nicolau@intel.com>, dev@dpdk.org,
 Kai Ji <kai.ji@intel.com>
Cc: marcel.d.cornu@intel.com, Pablo de Lara <pablo.de.lara.guarch@intel.com>, 
 David Marchand <david.marchand@redhat.com>,
 Thomas Monjalon <thomas@monjalon.net>,
 Luca Boccassi <luca.boccassi@gmail.com>
References: <20261015141426.2275568-1-radu.nicolau@intel.com>
 <20261015141426.2275568-2-radu.nicolau@intel.com>
From: Kevin Traynor <ktraynor@redhat.com>
Autocrypt: addr=ktraynor@redhat.com; keydata=
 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
In-Reply-To: <20261015141426.2275568-2-radu.nicolau@intel.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: zKr3CDW28CMy7AJjEOPh3gnIPKDT5VP-HzpwNLkuGGs_1796242754
X-Mimecast-Originator: redhat.com
Content-Language: en-US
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/15/26 15:13, Radu Nicolau wrote:
> Add support for IPsecMB release 3.0
>   - removed all _BITLEN enums, all lengths are in bytes
>   - removed feature flag
>   - use non const IMB_MGR
>   - use IMB API instead of function pointers in the GCM PMD
>   - remove ZUC 256 support
> 
> Signed-off-by: Radu Nicolau<radu.nicolau@intel.com>
> Acked-by: Kai Ji<kai.ji@intel.com>
> ---
>   doc/guides/cryptodevs/aesni_gcm.rst          |   4 +-
>   doc/guides/cryptodevs/aesni_mb.rst           |  11 +-
>   doc/guides/cryptodevs/features/aesni_mb.ini  |   2 +-
>   doc/guides/rel_notes/release_26_11.rst       |   4 +
>   drivers/crypto/ipsec_mb/pmd_aesni_gcm.c      | 267 +++++++++++++++----
>   drivers/crypto/ipsec_mb/pmd_aesni_gcm_priv.h |  31 +--
>   drivers/crypto/ipsec_mb/pmd_aesni_mb.c       | 107 +++++---
>   drivers/crypto/ipsec_mb/pmd_aesni_mb_priv.h  |  53 +++-
>   8 files changed, 356 insertions(+), 123 deletions(-)

Hi Kai/Radu,

I have a question about 25.11 branch. 25.11 branch was released with 
IPsecMB 2.0 support and we shouldn't remove that support or any features.

However, IPsecMB 3.0 is the latest on any of the supported Fedora 
versions since F42 was EoL. If IPsecMB 3.0 is installed it causes a 
build failure e.g. [0] which is not good. If I downgrade IPsecMB to 2.0 
or remove it the build works.

If I backport this patch (ignoring it removes functionality) there are 
still build errors.

So the options for 25.11 would be to:
1. add support for IPsecMB 3.0 while maintaining support for IPsecMB
2. add version check on IPsecMB and only build ipsec_mb if version 2.0 
is detected
3. document that IPsecMB 2.0 must be used on Fedora and let build break 
if someone has IPsecMB 3.0 package installed on Fedora

I would be happy with option 1. if it's not too intrusive, or option 2. 
I don't really like option 3. having a broken build on all supported 
Fedoras.

What do you think ?

[0] 
https://github.com/kevintraynor/dpdk-stable/actions/runs/46484286815/job/142080239593#step:12:2399
