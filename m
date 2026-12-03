Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA98606A32D
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 11:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NNFuWCTD
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id F2566402A7;
	Thu,  3 Dec 2026 12:23:57 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by mails.dpdk.org (Postfix) with ESMTPS id DCD894028B
 for <dev@dpdk.org>; Thu,  3 Dec 2026 12:23:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796297035;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=gSmVFZipexT2uB2RLrIOspvuhMajuH18EfIzflbfE1w=;
 b=NNFuWCTDxvBE2C25PkyI25haewchGoCVyfZgSfMWTdnuHNI82VSH8baIJYgwWL9DM1KxGu
 lUFKP0g9Cin60602wKall+epuFkzOkafDN+GG0ame49NVerAfNzhmUGCmEbB40dquveAWM
 kwmFUg3N3NYxpP/m8Hb61djED5gwLlE=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-166-svHydT2fOWefCNY9cYwIXg-1; Thu, 3 Dec 2026 11:23:47 +0000
X-MC-Unique: svHydT2fOWefCNY9cYwIXg-1
X-Mimecast-MFC-AGG-ID: svHydT2fOWefCNY9cYwIXg_1796297026
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4beee84c431so618833f8f.0
 for <dev@dpdk.org>; Thu, 03 Dec 2026 03:23:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796297026; x=1796901826;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gSmVFZipexT2uB2RLrIOspvuhMajuH18EfIzflbfE1w=;
 b=O+bRt0nsLq7eaDjkJw3W0OOPrNAohgiwku6ebw0ev2s06KnKPbH5Eir1B/SYWUvP3+
 q2i2u7jdemNS8AhVzFjCQuwS/nC9ZFd7w5OyFYjSE/kUW2IcrNGGhrFHvxfX215lUQUy
 XWlcPytMbpqL/Wg7P03tI7qyLua/Ib++y+irMgpvECpPFJPfFBvLfkwCNlFYKWeuAR1e
 X/EtS6eAqVgCWfiB3Qm8cMTyd5IRjCboXxo5jpJFXpWgsjT3EMboH1UDr6Xtq2vFTRhi
 1H54gDZTBEH8P5R07Evw2sR/FugDKFGCod3pAQmb97UEXSOUgk595DOBJwPlXf++QUrJ
 2WLw==
X-Forwarded-Encrypted: i=1;
 AL+hErGwVSszNTYR9SAzU2LrFyiObqCz0VhadK0bIxprcLz9zEsL2zzc7UjcGeZVoWe9kEAi+zc=@dpdk.org
X-Gm-Message-State: APuU4Z9eX75a+ZG57a6q5zVSINWF5jzxcgjp/WsnoI6gX5lM5AnTSXg2
 TQNSc4k5WBC3pxgP85QJw/wGTiXr6hzwZ6TlEpokivQLg+7NiFWbgTJLGT5rWFBrncBdyk5hAS5
 VVjzaltbUyFrMPYVg/aZAFRJ3jHqDxCjlDyZNNV7wbYYR
X-Gm-Gg: AZFdTZd4mRD4OzUJFJooSHFuyjjkImg3+MSFnm0vgUBNOAeb3YusykM0qgEVRXrY0Yd
 kliHw4ORkp+qVMm5kiFgcUlpE5As3Wl8Dx4qV3cMmcmsa4GkbC2qfvblWNAcq4vuEeUVQt/XpHL
 PluKB2dK4b72JFy/YVwZEYLDMl6zWyIhZ6ZJMY3D2TGZXPzHx8vccWRZIK3BWYa9pJ5ltJaIj06
 lIXWaOZb8Q74jrb4u6shFgQQC1YXz2KRCMyMekktSXz1DvOCUl4+5tGsc/VmBeUIfwHvPon0g/j
 a+evZiAS+Dz78sm1Eb38Pje91wSjqqaOy1xn+ba4V8WZvYXb4PDJU9pG5B6bT4evd3k50HrZr+i
 yIBVRyWtIMcT84UcIZAmerBw0HpJVGDpXIV/rg4YYh9R0dO1b
X-Received: by 2002:a5d:6f05:0:b0:4b7:6dcb:e909 with SMTP id
 ffacd0b85a97d-4cf44bd70a1mr3362534f8f.8.1796297026341; 
 Thu, 03 Dec 2026 03:23:46 -0800 (PST)
X-Received: by 2002:a5d:6f05:0:b0:4b7:6dcb:e909 with SMTP id
 ffacd0b85a97d-4cf44bd70a1mr3362480f8f.8.1796297025926; 
 Thu, 03 Dec 2026 03:23:45 -0800 (PST)
Received: from [192.168.0.66] ([78.16.71.220])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ceabeb4c7esm5593611f8f.18.2026.12.03.03.23.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 03:23:44 -0800 (PST)
Message-ID: <dca3e74b-f070-4e62-8e0b-5d61ce6ba6fa@redhat.com>
Date: Thu, 3 Dec 2026 11:23:42 +0000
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
 <761b659c-c186-4a3e-9268-9922195c5d3a@redhat.com>
 <55204a83-2ea0-4e12-82c8-c161596ee072@intel.com>
From: Kevin Traynor <ktraynor@redhat.com>
Autocrypt: addr=ktraynor@redhat.com; keydata=
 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
In-Reply-To: <55204a83-2ea0-4e12-82c8-c161596ee072@intel.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ZQhe-uqj_EhWpb9woEbRY7EQtlTELgQ7sxdjUuijhu4_1796297026
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 10:03, Radu Nicolau wrote:
> 
> On 02-Dec-26 8:19 PM, Kevin Traynor wrote:
>> On 10/15/26 15:13, Radu Nicolau wrote:
>>> Add support for IPsecMB release 3.0
>>>   - removed all _BITLEN enums, all lengths are in bytes
>>>   - removed feature flag
>>>   - use non const IMB_MGR
>>>   - use IMB API instead of function pointers in the GCM PMD
>>>   - remove ZUC 256 support
>>>
>>> Signed-off-by: Radu Nicolau<radu.nicolau@intel.com>
>>> Acked-by: Kai Ji<kai.ji@intel.com>
>>> ---
>>>   doc/guides/cryptodevs/aesni_gcm.rst          |   4 +-
>>>   doc/guides/cryptodevs/aesni_mb.rst           |  11 +-
>>>   doc/guides/cryptodevs/features/aesni_mb.ini  |   2 +-
>>>   doc/guides/rel_notes/release_26_11.rst       |   4 +
>>>   drivers/crypto/ipsec_mb/pmd_aesni_gcm.c      | 267 +++++++++++++++----
>>>   drivers/crypto/ipsec_mb/pmd_aesni_gcm_priv.h |  31 +--
>>>   drivers/crypto/ipsec_mb/pmd_aesni_mb.c       | 107 +++++---
>>>   drivers/crypto/ipsec_mb/pmd_aesni_mb_priv.h  |  53 +++-
>>>   8 files changed, 356 insertions(+), 123 deletions(-)
>>
>> Hi Kai/Radu,
>>
>> I have a question about 25.11 branch. 25.11 branch was released with 
>> IPsecMB 2.0 support and we shouldn't remove that support or any features.
>>
>> However, IPsecMB 3.0 is the latest on any of the supported Fedora 
>> versions since F42 was EoL. If IPsecMB 3.0 is installed it causes a 
>> build failure e.g. [0] which is not good. If I downgrade IPsecMB to 
>> 2.0 or remove it the build works.
>>
>> If I backport this patch (ignoring it removes functionality) there are 
>> still build errors.
>>
>> So the options for 25.11 would be to:
>> 1. add support for IPsecMB 3.0 while maintaining support for IPsecMB
>> 2. add version check on IPsecMB and only build ipsec_mb if version 2.0 
>> is detected
>> 3. document that IPsecMB 2.0 must be used on Fedora and let build 
>> break if someone has IPsecMB 3.0 package installed on Fedora
>>
>> I would be happy with option 1. if it's not too intrusive, or option 
>> 2. I don't really like option 3. having a broken build on all 
>> supported Fedoras.
>>
>> What do you think ?
>>
>> [0] https://github.com/kevintraynor/dpdk-stable/actions/ 
>> runs/46484286815/job/142080239593#step:12:2399
> 
> 
> Hi Kevin,
> IPsec MB version 3.0.0 or newer will break any DPDK build for versions 
> 25.11 or older, on any platform. If you have version 3.0.0 installed you 
> need to build DPDK 26.11 or newer, there is no way around it, this is 
> because the 3.0.0 release introduced changes that aren't backwards 
> compatible.
> This behavior is documented in the PMD documentation, where depending on 
> DPDK version you have a range of minimum and maximum versions for 
> supported IPsec MB library - and for 25.11 that range is 1.4 - 1.5.
> 
> Regarding your proposals:
> 1. It could be done, I have to look into it. Probably not the right 
> approach considering that we always had a min-max range of supported 
> versions.
> 2. We currently have a version check only for the min version, maybe we 
> should add one for max as well, especially on older LTS releases.
> 3. Already documented, as per above.
> 
> I would recommend 2.
> 

ok, thanks Radu. I sent a patch for 2. here:
https://mails.dpdk.org/archives/stable/2026-December/061961.html

fyi - there is a similar check in qat with a fallback to openssl, but it 
is not causing any build issues with IPsec MB 3.0.1, so I didn't update.

> Regards,
> Radu

