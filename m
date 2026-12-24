Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5E6606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 15:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRMTrz55
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C248340285;
	Thu, 24 Dec 2026 16:46:37 +0100 (CET)
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com
 [IPv6:2607:f8b0:4864:20::132b])
 by mails.dpdk.org (Postfix) with ESMTPS id 1F63E4007C
 for <dev@dpdk.org>; Thu, 24 Dec 2026 16:46:36 +0100 (CET)
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38aa42d64daso4792180eec.0
 for <dev@dpdk.org>; Thu, 24 Dec 2026 07:46:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798127194; x=1798731994; darn=dpdk.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cjcqPcWDALEHpABHNB6Q5pK0Gz2cQvxctrSqMldeEVg=;
 b=CRMTrz55qvXxY55MDV+rso7wAMbgVkj9RGDSIMlzzzsyYvUYeS1q1QnE567bK1awWH
 a089+kd6SoPIuqwmZLphjjvceaLbEBeQk4L5ODqqRq/tq6iALmS19lTnxl41E0eQcRzi
 Muzdn1snFtAXSZ/aVlKVUL7ARSG/Zg1dU7GyfvoVd7oaxl3jGGoPXPpHDSo07XJafk3y
 cO+cJneXcdl+Q16vittqiipcgI/aavJnDzOrJcENQ3LhQWm5LM2N4/bci55ZiZFtQXfH
 uNfQf+YRPy4hpxR5JVyJfLEuOccw+/qVvR180DiFELny8kXBtVB8l+sscdxTbEdMIanx
 W3bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798127194; x=1798731994;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cjcqPcWDALEHpABHNB6Q5pK0Gz2cQvxctrSqMldeEVg=;
 b=2niae16ml4qqTkNPqqStvkFWJQF9uj9tv8h68uzALnb8wEe1FzDBN3Hnppv2NAky82
 XujpSzavR1wKLyWX7VLde4jbEr7pxzNAfjzDo3BoCBY20B6NyqzJL9dsV/k0EI+bXEQj
 KAXHLuPgGc9PX/tKt6mQldzTCJLAWeiZB2ulKUq6TBv5nLNVGq3z8Y73W0nDhYvL8F1h
 7SThYquIGLrtCNY/lREoSs96k7NY879hYkaFril+fq/OfpoDDvm+uhFZ1yFhPZvEcmu4
 M5eSWtR6wHFCgTfHwjFmg8qcERUV49mvSYdxIpdVFIpWFdxlUslyexGcEo7gESya4wd3
 WSUg==
X-Forwarded-Encrypted: i=1;
 AL+hErH09u5S8QE4x/zWWWBlcO1l6TOFBSezXbrMpLHnK8KUR6x5IbSjGRd7sJxymMv/9arJocA=@dpdk.org
X-Gm-Message-State: AB4q+uG6RODkztiiEda4zIUqOj6q1FBA9vGmiT0aLS1neSWqCf6A0ulA
 Whta/9aRUQ5Cj6RYPuqjdNP+Fi7pSf9jJ6Uxu6zjYMYjmfFXPz8io1RS
X-Gm-Gg: AZFdTZemEmE/U/SAlIwTUh+9jdK1JLSJsjXdEqiDvouRDxsjZzjSpHgezTLl/bievLr
 grFfp2Tr3G9F4r24QQ1EHMYq+BPpib5HRY1H6LYuEL8cG8szw8cJL/Qji6mcCF+6rAwRK1EzIHr
 axWtHHNDhQOsQo9W+LTy8vECYc+TCxIXiNx1RtC922ZuczIt1xlKxMD7IVnwAwd4zz7hRuB0K6o
 Uvy/IKFobOKIuIXqwsus9AIzit8YNo3yb6AYHhah/Bs3GQEcnF9i+i3U7CRaJH6iKClebdUR9Rw
 Y6C+JDynYx8yEXZPMVTVYVI74ZvT6W9//LRLHk4nornBADYVM+SD/ObJ9pUhvsMpHJPL59f0r6q
 Kh6z4qTpFRSvwAw5WO2lZXVAo0zi3p/2e8fo4ivshc7bd5/5/XX+98jT6HAeSonbgjeDg7K2a8l
 9iJPMUd/v6sp/U4mm8bGjjt7Kv+RApZFahG1TVLqn7Rkhb8CM4sRMiEJhowOM7pftNs29CzHaqi
 Kf9so0HSUaC3XTeuPFn1BrLX9hWLy5EYRs5mQrbWh53wJ6s5MO6ko6h6BZVu6+7H+IkF+sZE0cC
 OAkfpBesBZKG8Fjzvd3dSyx+x/pifnG2dUJJTmKKQ2bvcOgTDldCxZ+jYPKW9R29IXE=
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61b with SMTP id
 5a478bee46e88-38b1487af2bmr13584715eec.3.1798127194240; 
 Thu, 24 Dec 2026 07:46:34 -0800 (PST)
Received: from [192.168.1.11] (mail.forbuysw.info. [66.175.223.235])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2b40ce42sm968286eec.14.2026.12.24.07.46.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 07:46:33 -0800 (PST)
Message-ID: <4cc807ee-0f21-4285-90cf-622c91d72f7d@gmail.com>
Date: Thu, 24 Dec 2026 23:46:29 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] net/txgbe: fix queue index truncation in FDIR rules
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang
 <zaiyuwang@trustnetic.com>, dev@dpdk.org, stable@dpdk.org
References: <20261223163636.43118-1-zhtfdev@gmail.com>
 <20261223163636.43118-3-zhtfdev@gmail.com>
 <20261223155435.6040f5c3@phoenix.local>
Content-Language: en-US
From: Zhang Tengfei <zhtfdev@gmail.com>
In-Reply-To: <20261223155435.6040f5c3@phoenix.local>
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/24/26 07:54, Stephen Hemminger wrote:
> On Thu, 24 Dec 2026 00:36:36 +0800
> Zhang Tengfei <zhtfdev@gmail.com> wrote:
> 
>> The FDIR parser stored the 16-bit queue index in an 8-bit field
>> before checking it against the configured Rx queue count. This could
>> turn an invalid index such as 256 into queue 0. The VF path skipped
>> the check entirely.
>>
>> Validate the QUEUE action configuration in the common action parser
>> before storing the index for both normal and tunnel rules.
>>
>> Fixes: b973ee26747a ("net/txgbe: parse flow director filter")
>> Cc: stable@dpdk.org
>> Signed-off-by: Zhang Tengfei <zhtfdev@gmail.com>
>> ---
> 
> This patch has a warning from AI review:
> 
> On Thu, 24 Dec 2026 00:54:29 +0800
> Zhang Tengfei <zhtfdev@gmail.com> wrote:
> 
>   Patch 2 needs a new commit message, or should be
> dropped.
> 
> [PATCH 2/2] net/txgbe: keep L2 tunnel software filter on delete failure
> 
> Warning: the failure being fixed cannot happen
> 

>      fail.

Hi Stephen,

Thanks for the review.

I agree that the L2 tunnel deletion failure is not reachable with the 
current implementation. I'll drop that patch and resend the FDIR 
deletion fix separately.

It looks like the review comments were intended for my other series, 
"net/txgbe: fix queue index truncation in FDIR rules"

https://patches.dpdk.org/project/dpdk/patch/20261223163636.43118-3-zhtfdev@gmail.com/

Could you please confirm whether there are any concerns with this patch 
on FDIR queue index validation?

