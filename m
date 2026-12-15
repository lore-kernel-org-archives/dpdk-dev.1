Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD345606A31F
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 01:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QQkxkfXM
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 7D629400FE;
	Tue, 15 Dec 2026 02:36:30 +0100 (CET)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 2F70F400FD
 for <dev@dpdk.org>; Tue, 15 Dec 2026 02:36:29 +0100 (CET)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f1a4443407so1187665ad.3
 for <dev@dpdk.org>; Mon, 14 Dec 2026 17:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797298587;
 x=1797903387; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1m/vY5JVuyfXSfB6r0WAjdCbrVVfDzV+SBoLkK47ywY=;
 b=QQkxkfXMz+34d1Qt3evfth6P9rjcvv3vB7MMZzICVzeamkqqceEa+ALdBjvx328Lu2
 dkvhD3J3I/LacDE5vMfLmxCBK5rKrNTyyN4fk7Dr4JZZus9Y+QiNYSLFmWGB/7uJxi7N
 nLQb8xgkIJETNwELXGqKjIIaBOabhx/0hWxRR8jxmT9irC9dloi02iNOaCEV0o0I7M36
 5tK2FxXCqNcQIaPaaocf7UpKvlj1TspRiFL8yR7tLTGxPbq0A9y1RgBoG3XJaFHAi6pp
 qbGetqW1JeG9SLE10hMEP+wLISiXgvKp/5regGiRsLJv+reguLUFQFp+W+5glwKdPcH9
 CvSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797298587; x=1797903387;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1m/vY5JVuyfXSfB6r0WAjdCbrVVfDzV+SBoLkK47ywY=;
 b=GMpbDs6RdnMU4EsGs9BmBOKYZ27JL8Qx54iyPU8BflcZSMhW/z8m+fyKANrRtnumnT
 1X7Cc95XGGzEgOvWZ6wKKo/0PXdbAnx0YXiwIJrlEUPjPzwCd+2uSp/iWVJOK8uMqqrY
 2po5yr7aIgbxaJz37d9dMK592Iqh71Kk5Fo0mp/4ky9/AOSzhIYNLoazQBHwPrfeI34N
 YVU7o9P2ssJ5IzaVSfgj9DDupLmH2cWN4eJaS9gUqvAPmyENFBhQsSGKq1n6jRaoeoiz
 ZY9SqsUP/BIjObSH9rDAXTA7/cRM2fpGuomlKlI5OsfLLxS9PbWv6d8XQdNj8PV35Q0A
 ulzw==
X-Gm-Message-State: AB4q+uEnPQzwh2JOZwv2wA1hzHdXWYwTvr0MadzR4WfJSSr2GlAs5yhk
 deO3exG3xJacwcYX8QW5rQZKy4f55VWutdX7b47rM3pPZcfY2YThPyv3/YlFU2pOUE8=
X-Gm-Gg: AZFdTZeeJ/for6Ds5uV4yorf7RsqtKwL5CjuTYl+T9FwBJi5HH2nwxTU6JWNoJmCvWs
 dtw0i/1tlPeU4GtrLMIaDTjjERz2TC8eUUgtRF47OQzrEO9MqXh766cvr8EHRoEBIoeK2N6/KcN
 nSe02v+uv99LrTccuw0pQSHpILmKzBuuJuk1naCLDOoeXdGYtUWfpnMN0//wtQeI58Y6v+xan8v
 e3h8rx75uffbUJQy9t5NAMibVcyQ5+98Dr5CJo10UpgAUCygLkK81iTjcGnZGv29eWq9mOW4pH/
 xUawtlI/nV4fsZxn9GhD1AgVy9QHJfgXM05vtUpqYyJ0IW9NumvanEVwb+tDtd5+3nE2KMUzmD5
 Js2+sXZ00HSOIAH1DPmQ5IdlMzsb6fo4ciZeGoO9dWx4fo3KRrMDKOsuAAb9+A8cKy73f5tDJaJ
 6lkbSdXaXP8mimg/AIstK9+JCbry6UlNMt07jr9kMUF0useRHdC7CF94luo4TlzU66ARgYSIQBZ
 QPMwyF5GP2yo6anBiTPx/kEj10DhKIFlj64Wn0bckY3newVxLRuy3MaLbgjspxswFQUxUfjIb8w
 7rqz4vySafjYXftmFP4wtobLdpjfXIoINOEGIvwrwl5Rb9/RRs+Ea204iOfx09B9RyOaMjY=
X-Received: by 2002:a17:902:e386:b0:2f0:25ea:8faf with SMTP id
 d9443c01a7336-2f4a93dfab3mr50535985ad.36.1797298587487; 
 Mon, 14 Dec 2026 17:36:27 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a59c3esm1728215ad.35.2026.12.14.17.36.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:36:27 -0800 (PST)
Date: Mon, 14 Dec 2026 17:36:24 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Girish Kumar <2girishkumar@gmail.com>
Cc: dev@dpdk.org, bruce.richardson@intel.com
Subject: Re: [PATCH] kernel/freebsd/nic_uio: add write-combining for BAR mmap
Message-ID: <20261214173624.1fbd36e0@phoenix.local>
In-Reply-To: <CANxMjWTbntHgVkkDJOaaiebHyiMMtsONUZQOCiiQgd+nyyzwZg@mail.gmail.com>
References: <CANxMjWTbntHgVkkDJOaaiebHyiMMtsONUZQOCiiQgd+nyyzwZg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 07:38:21 -0800
Girish Kumar <2girishkumar@gmail.com> wrote:

> AWS ENA LLQ (and similar PMDs) need write-combining on the memory BAR
> used for descriptor/header push. Linux provides this via igb_uio
> wc_activate=1 and resourceN_wc. FreeBSD nic_uio previously mapped BARs
> with default attributes only, so LLQ suffered poor PCI push performance.

What about virtio-pci? Not I consider igb_uio deprecated at this point.
