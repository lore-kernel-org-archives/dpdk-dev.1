Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E605E606A32D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 11:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EuOUJqfa
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id B7612402DF;
	Thu, 17 Dec 2026 12:39:08 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by mails.dpdk.org (Postfix) with ESMTPS id 6C652402C0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:39:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797507546;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=lAmlFV613ST6BVStN1Yhj15U6PHeT1giuNKqvV+2MAY=;
 b=EuOUJqfafEInfkccwho8LzvTRKd/sv/b9Y/DakA4YkL/mMCLv2P6oVcCCTxDBSND5+KMAA
 PT22FYG3iadK1H5QdcD4oP0UCW+WIPvDDysJdFost0kOllABk7tSBDui9LJuIKrIovo+aa
 2KjRB1yzJoTSctfyD5/TipnQTAaVglU=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-494-ukesEfYqNSayTiVqHPwJXg-1; Thu, 17 Dec 2026 11:39:04 +0000
X-MC-Unique: ukesEfYqNSayTiVqHPwJXg-1
X-Mimecast-MFC-AGG-ID: ukesEfYqNSayTiVqHPwJXg_1797507543
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bc0a182ed9so7780435e9.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 03:39:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797507543; x=1798112343;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lAmlFV613ST6BVStN1Yhj15U6PHeT1giuNKqvV+2MAY=;
 b=jiZ4LNJqpzoKdemkQ9nLjGH+XfEoTn9fwsi/iQ7c2vS2Vi7mujorQRDmguwCpo37b4
 7u2ympIiwLnOAXkhJS4KmHn9hRam4/1BR/GT4Pfi1YH+zcI+1AQFGybMI8+ddKGmmZYb
 Pyk+lxBEGHNRrCiei6+76Fv3SRcb5fn+WKj2uBELF4cQUHqFP6tBmAky+jzRJG0wlpf3
 lbWWoZU1msOT8wOB6fI7m9byhNLvx0+XRzF0oPbSf1r7C5pHE07yGLUudN7PDmZPp/7t
 2GV/zVg6IXkGLFYxOKdgb9olQJYmGX5SFdlo7KBgS5PLschU6IyVhhXHrFkU59mJ0eJ0
 oRbg==
X-Forwarded-Encrypted: i=1;
 AL+hErFx3jVkT/tAYmhPWfaYYwuX0xzK2Ed5kZpzfWW5HR8PDENyd+s3KipMDgxn86kC+VXDwDc=@dpdk.org
X-Gm-Message-State: AB4q+uG8HnTNWkYe0bBXWdQDCU/FRBVeyzREND3xPkPIydml0aofzrxx
 4Ji49sYVHD9wODjpkdJqi06ENLIIsdc06/N1uf8aN8bGMDWMgO6dJcEZzS6MR+k2aQpPCigHYKx
 Qy462vfjVxIdSST4CdXVJ7Hpq5ririjb0gPV80G+UdvsR
X-Gm-Gg: AZFdTZeM1tR428D2bPl3eDqQamHhIVPwRV0PIWJyobVf2rTTCnhPTNoMs5dEPBqG9JD
 nRDMi8bAVAzy1j4RqdbBht8HG84q1l+18isGWxZFwqBDfoc+u2fIm6ypU4LrnZqZp5U2nno5PTD
 vb//A60mfcg39BYEjAUiZOcP3j2K6JAb6dw/2FFj5Blq6IkqMV6/OMouDcptzp8BmyCBWKB/naW
 d9iRP4gBaQ/mwdr89hHSO/ZnAEfwTtV8HZBTkZvA6FzS1PXLqUAj2AeZPueq2BQg7NFUPG1cB2W
 ntylt0Cmm3kA5Kk+SAVKpBzw5C4SYgl3NL++JX7KCglL4ydYWCW10GkwU7ZE2nZmxQj/2kuL8QJ
 pVifNtBYRO3ltllu8mrrFFUadb+Zlqz1taZeNXBO9IKyTnc4/EA6e2hcNzmdw
X-Received: by 2002:a05:600c:630f:b0:4bd:993d:39e7 with SMTP id
 5b1f17b1804b1-4bd9e0aea58mr31160115e9.9.1797507542971; 
 Thu, 17 Dec 2026 03:39:02 -0800 (PST)
X-Received: by 2002:a05:600c:630f:b0:4bd:993d:39e7 with SMTP id
 5b1f17b1804b1-4bd9e0aea58mr31159525e9.9.1797507542530; 
 Thu, 17 Dec 2026 03:39:02 -0800 (PST)
Received: from [192.168.0.66] ([78.16.71.107])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd9348a0basm92700445e9.2.2026.12.17.03.39.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 03:39:01 -0800 (PST)
Message-ID: <deeaa215-1209-47d6-a2f7-35b755ccf87f@redhat.com>
Date: Thu, 17 Dec 2026 11:39:00 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 25.11] table: fix no cast overflow
To: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>,
 Stephen Hemminger <stephen@networkplumber.org>
Cc: Cristian Dumitrescu <cristian.dumitrescu@intel.com>, dev@dpdk.org,
 stable@dpdk.org
References: <20261113143429.6366-1-ms.bulatov7@gmail.com>
 <CAEyM3Y0WgRTmaD0G-=cdcjRyYB4ru9dyU=vLqb_9taXUizVPgw@mail.gmail.com>
 <20261209084917.65ecaca0@phoenix.local>
 <CAEyM3Y0=DCfJ-ufdHPp4Csiajmk1WKjreRLw2vk98X+7YFv+dQ@mail.gmail.com>
From: Kevin Traynor <ktraynor@redhat.com>
Autocrypt: addr=ktraynor@redhat.com; keydata=
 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
In-Reply-To: <CAEyM3Y0=DCfJ-ufdHPp4Csiajmk1WKjreRLw2vk98X+7YFv+dQ@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: AKcgUmT99KP6SStwCh8n-t86GwgQUeHV7HYlmR-Yuc0_1797507543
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 11:09, Марк Булатов wrote:
> I have incorporated all feedback into the new version of the patch:
> [PATCH 25.11 v2] table: fix overflow issue during table lookups
> (submitted on December 10, 2026). I also submitted the patch for
> the 25.11 version, as this code is no longer present in the `main`
> branch (b9f15a731fdaedecdbf68859448aa73f5f152688). However,
> I do not see the new version of the patch in the general Patchwork
> list. Could you please clarify if anything else is required on my part,
> or should I simply wait for the patch to be accepted?
> 

Hi Mark,

There is no patchwork for the stable mailing list, given that there are 
very few patches that are for stable only and not also required for dev.

Nothing else required on your part. It needs Ack from maintainers or 
reviewers.

> The same applies to all other patches I submitted on 2026-12-10.
> I have applied all requested changes based on the feedback
> received, but they do not appear in the Patchwork list.
> 
> [PATCH v2] table: fix overflow of 32-bit fields
> [PATCH v2] net/qede/base: fix division by zero
> 

These are for dev list, and they are in patchwork:
https://patchwork.dpdk.org/project/dpdk/patch/20261210164835.8010-1-ms.bulatov7@gmail.com/
https://patchwork.dpdk.org/project/dpdk/patch/20261210164100.6774-1-ms.bulatov7@gmail.com/

It is just post the 26.11 release, so you should expect that these 
patches will be reviewed before the 27.03 release. If you look at the 
number of patches in patchwork you'll see what the delay is...reviews 
welcome!

Kevin.

> On Wed, 9 Dec 2026 at 19:49, Stephen Hemminger
> <stephen@networkplumber.org> wrote:
>>
>> On Wed, 9 Dec 2026 11:36:26 +0300
>> Марк Булатов <ms.bulatov7@gmail.com> wrote:
>>
>>> Hi,
>>> Gentle ping on this patch. Please let me know if any changes or further
>>> information are needed (I will fix the tags "Fixes" and the "From" field in
>>> version 2 of the patch).
>>> Thanks,
>>> Mark.
>>
>> This patch dos not apply to current DPDK and was not valid.
>>
>> AI review:
>> Review: [PATCH 25.11] table: fix no cast overflow
>> Checked against v25.11 lib/table/rte_table_hash_key{8,16,32}.c
>>
>> Error
>>
>> 1. The patch changes nothing. In all three create_ext functions:
>>
>>          uint64_t bucket_size, stack_size, total_size;
>>          uint32_t n_buckets_ext, i;
>>          ...
>>          total_size = sizeof(struct rte_table_hash) +
>>                  (p->n_buckets + n_buckets_ext) * bucket_size + stack_size;
>>
>>     bucket_size is uint64_t, so the multiplication is already done in
>>     64 bits by the usual arithmetic conversions. The cast added here is
>>     on an operand that gets converted anyway. Same object code before
>>     and after.
>>
>>     The commit message says the sum fits in 32 bits (true: n_buckets
>>     <= 2^31, n_buckets_ext <= 2^30 + 3) and the multiply overflows
>>     (false). This is an SVACE false positive.
>>
>> 2. The real 32-bit overflow is a few lines further down and is not
>>     touched. struct rte_table_hash has
>>
>>          uint32_t n_buckets;
>>          uint32_t bucket_size;
>>
>>     and every index into f->memory[] is uint32_t * uint32_t:
>>
>>          f->stack = (uint32_t *)
>>                  &f->memory[(p->n_buckets + n_buckets_ext) * f->bucket_size];
>>
>>          bucket = ... &f->memory[bucket_index * f->bucket_size];
>>
>>          bucket = ... &f->memory[(f->n_buckets + bucket_index) *
>>                          f->bucket_size];
>>
>>     plus the lookup macros and the lru create loop. total_size is
>>     computed in 64 bits and the allocation succeeds, but once the
>>     bucket array passes 4 GB (e.g. key32, 2^24 buckets of 256 bytes)
>>     these offsets wrap and stack/buckets alias low memory in the
>>     table. key8 line 418, key16 line 431, key32 line 441 for the
>>     stack pointer; the bucket lookups are in add/delete/lookup.
>>
>>     If the goal is to fix overflow here, fix those. Either make the
>>     offset 64-bit:
>>
>>          &f->memory[(size_t)bucket_index * f->bucket_size]
>>
>>     at each site (a small inline helper taking f and index would
>>     avoid repeating it), or reject tables that need more than
>>     UINT32_MAX bytes of buckets in create:
>>
>>          if ((uint64_t)(p->n_buckets + n_buckets_ext) * bucket_size >
>>              UINT32_MAX) {
>>                  TABLE_LOG(ERR, "%s: table %s too large", __func__, p->name);
>>                  return NULL;
>>          }
>>
>>     (and the equivalent for n_buckets * bucket_size in create_lru).
>>     The second is the smaller change and does not touch the fast path.
>>
>> Info
>>
>> - Fixes: tags use 10 character hashes; DPDK wants 12.
>> - Subject prefix "[PATCH 25.11]" sent to dev@: this code is the same
>>    on main. A fix goes to main first and is backported from there.
>> - The commit message should state the conditions under which the
>>    bug triggers (table size), not only the tool that reported it.
>>
>> Recommend: reject as is; resubmit against main fixing the f->memory
>> index arithmetic.
> 

