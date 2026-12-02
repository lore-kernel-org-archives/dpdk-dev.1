Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A79606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fG0gdnS2
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E3D7A40608;
	Wed,  2 Dec 2026 18:04:41 +0100 (CET)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 8741A402D5
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:04:40 +0100 (CET)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8b600fae14dso5214973b3a.2
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796231079;
 x=1796835879; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=g5hHch4myuiNB7MV2gmq4Ydaf83ALjBFUx22nZ4rBVo=;
 b=fG0gdnS26euKsPxQAf7Qh6t3eZ1R24m7qAP3xOu/KeK6diS0pzJ9jH7rrn/82fwbp1
 1b5/HNM1/f+wGn2vAwgGni26CKIi/YEXBfY1p0RMd6iXAtSWvCANShOzXK3A3x1XsqYk
 gtBIdKCLbuFyx0/EvA/M89q+DaSkby6zS56AdXpiHtId3Xoc856sLU2j+dXX7JXNjg7m
 5KKJAofhUT9gpYvKMElR0fDurxtx3uEevFFB1QZlPA5DgVZswsdKwIHopTNzHbI1sb0m
 dKT7HXIy3Enyua84YSfpzGiDaDyUjpRoKG7V7QMYZOt4K6JFg+il+veTOkAgDZtZ3ixO
 k6xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796231079; x=1796835879;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g5hHch4myuiNB7MV2gmq4Ydaf83ALjBFUx22nZ4rBVo=;
 b=W5Ktgjs4rsd7YqPwjJDnj1vujleoL82npJVeYjHrmd18l8+cRQ7kwxyWV050lBy167
 HS+5O3XGDd+GN37xXAsWhnH+ZW2EMgX6bD5Y1LcAQbzUJZvPmZvWC2G8pAAV1gA93o8B
 nKjn6u328Zh80a3/tz9vUvuW1sO/Eo8WbtxedhVe9BeDL2w9Ng8jjmVc7+91oX9AoEFo
 ls2As1rfSIhUHBCRzDmjfFc7upt9zj0I5Qmn1ieZ+RCYqlCAwmbkc+8tmcRPDhHH8XnD
 516YaSDg9VaH/CfNMoBXapmRAxpGO9TMGhK+9ZmbpzEiw0O1Ieo/c03DT6kWCsKvMeYb
 fIqQ==
X-Gm-Message-State: APuU4Z9eikmpu4Wz8dA3XvocBCun1F6d2X99TC9vbC/vtn8OFj1hZpvw
 OguHXBEyVZvSqbbp/CEXaJLLu78pPB4vrl9DlY5xb7zZlkl+r5C8/zPl+rPIzg0NCf0=
X-Gm-Gg: AZFdTZerwHkj9gfqXhe5QYsY2/NqJ+0KVJyB6t6/XZ7lMfyGB8DMwo4KhtjYIcDVPOa
 armw1bBHC/qQNvbOqQcbn8T7QDyah+cOwUUitTG5bfeFqxgYYLr1b8DhLD80AemM0dkOBplxfsj
 Kwsyk8nVXThoZqQVSWPPzvw/PhLrMsBkapoV9/ckdty8W9yP6I2pntRkT+tWPAQPhIrAebNoXGE
 wrmTtV3yo1wwfW2x4Y6oOrAZzgUw8kMDjm82UNDzrkG/TYRmZtAtlqXZYMQOo1bTZuA0bqqe+3e
 aBGZg+RWkfOIB3RB6Bya2G/24Xlz9ORc7ROsM746Vkkp9B/vr3auXnVFF/qYPtH3q7x/imRUOy3
 qzAlsSSoji6oPvO7U9zyBdXIV3BBvPId/LoKTY7ltIoqCqgoOBvHny9sn8BNjYTD6loCH4EhrnU
 sdQTBkgY9sX/XGsGO5mO5T7jywooEI0FF6XwMH8uxKbjHcTi0s7WQlHm7nzAhjSVhplZwh2gxaz
 yvCC67+0oNqlozf7ilHpUJLzzNYEj4yH/3TCxiTsOAdmR1jrkrW5Y4vs1yw2o6qUCmAGFZxDY7F
 Dj+FIxg8gBTSP32YFtKQskihCJREMSGbP6H6607o1Sh6lLY2yp9CD+xR6iKdoB0IXpmrhA==
X-Received: by 2002:a05:6a21:1f8e:b0:400:bd0d:8e21 with SMTP id
 adf61e73a8af0-4014c7554acmr40249236637.32.1796231078777; 
 Wed, 02 Dec 2026 09:04:38 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c8706844a0sm22516826b3a.1.2026.12.02.09.04.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 09:04:38 -0800 (PST)
Date: Wed, 2 Dec 2026 09:04:35 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: scott.k.mitch1@gmail.com
Cc: dev@dpdk.org
Subject: Re: [RFC v1] net/af_packet: add io_uring TX acceleration
Message-ID: <20261202090435.5dc1399d@phoenix.local>
In-Reply-To: <20260204161202.36805-1-scott.k.mitch1@gmail.com>
References: <20260204161202.36805-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  4 Feb 2026 08:12:02 -0800
scott.k.mitch1@gmail.com wrote:

> +#ifdef RTE_NET_AF_PACKET_HAVE_LIBURING
> +	rte_free(internals->shared_uring_rings);
> +#endif

you might be able to skip #ifdef if shared_uring_rings is not inside #ifdef.
If not using uring then it will always be NULL and rte_free(NULL) is like free(NULL)
and always ok.
