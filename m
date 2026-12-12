Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C31C606A338
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UX1TzN7Y
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 9FC0E401C4;
	Mon, 14 Dec 2026 14:52:41 +0100 (CET)
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com
 [209.85.167.175])
 by mails.dpdk.org (Postfix) with ESMTPS id 76F04402A2
 for <dev@dpdk.org>; Sat, 12 Dec 2026 06:32:22 +0100 (CET)
Received: by mail-oi1-f175.google.com with SMTP id
 5614622812f47-57ed36fe639so829675b6e.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 21:32:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797053541; cv=none;
 d=google.com; s=arc-20260327;
 b=czuJDRG7d3n1DT4Umr9uY11+n4BVAjnVhz264dxige1tpC2u5U0+wM8CkmWZijtV1o
 jKMC38L1/b7+AJQ7MjK5mqoHP15oh3Cb96vsWVzvBmoR7MfaHztPp6kiz+XD0QzwybJ0
 luaGOSnD9BsdjyZa/Tpvm10ru/yRN/tAjFmWzg/elyzEBhY1vAaKrPOlXkzm0pnc9BU6
 sPowUmSZ/NFJxKZsdgU8pE4f4/dKVJCccYGuTYqT12eKwBvCLfKTDK2rR0Kw09DkkY1A
 HjQobJHUu6C6GjaxeZSZkCatikTXWDL8GkvOei1k/YxPCuEc63+nSgvvksHfvXVO1nPm
 mYmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=TspJYWm/syPkgdSVPRqiIzxKUBXwNYxx5tcBuC6L3M8=;
 fh=eUqWHLlhrxpykrabbQYbmT5B5FclN6p18glcXqrZikU=;
 b=Hbh8DOmCf5PGuea7ZxQHezIJRaWrdy6cOXPK2T37SxTg3hWGUsJnas+lrHYv/1LvLJ
 RxXuRqS54OMnrnEVUJdsrn7pGrJH3TvfVGl8y5qBpjGDQQbfSNpJFYvHcaYeFX75a42W
 7pSg37xvqk9rTtUKQw8DBQKWxjb8dnnC5jyELRAGVk3OByOqM+PrPQ/uz46eLtc3C0Dp
 gBp8+5P3BQ+PA3FkKwfPqsTfUv6R/thqR9hWb8LMqjfituboqsnd1ACcVpsLb9i+xlPk
 supIwmw8TZHqEZd42uf9ujqWQIW2bXRRyh51h5BMBPt4uaB6sE3AGD5m9pXYHjWGn9Vd
 /GVg==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797053541; x=1797658341; darn=dpdk.org;
 h=content-type:to:subject:message-id:date:mime-version:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TspJYWm/syPkgdSVPRqiIzxKUBXwNYxx5tcBuC6L3M8=;
 b=UX1TzN7YxEM33xEXjlTuCRQlTKNQXltTueguHsM8fQD1lMjQxwXB5zb7YOzlKwRcuU
 9mvehoXc4wLnl5DtBCkYq9t7aDfaLavOzFv1e5SJN0BDrHlHXyz5NhiQitmBBFssYsMw
 uqHHYcp844rUjkTCh9s+1mnhNE9IslOrOlTeI5aBqGtsrqAJa9MZ9o/BSOMcGglBbmaN
 AlCtYEGBBEPXrKS5AiVnH55a2vWY1zs1VU+e3NpNBjsCkdPZl8g9fLZFcUuQFlanY8gY
 iFB/PxINdT0EZ77vpdn0CLCQCdN3W3B0/aoS2YE8Pejcbqy18xJJhLgjlzSJLORqDJ0S
 H6Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797053541; x=1797658341;
 h=content-type:to:subject:message-id:date:mime-version:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TspJYWm/syPkgdSVPRqiIzxKUBXwNYxx5tcBuC6L3M8=;
 b=yClMTXxD+WlaxDvl3yl9Wn8Th8zJbctptuZi4UCmaWNBt6LWLhKYui2C7BJKTuUVw5
 2NBVP2iOi3KOizXMZFvJz24k3YFFh7uVjttBnU8NJJIBsz2OaX8tc04K/v8PL6RM2j91
 2BnU37wCzyQWY6fRdSdX8FHK7PziFg51WFzkzqRgI8J3cB7kAexu79hkQqgQJyhXaXpI
 VOhsMXfhkEhz8ujmped0FTZi9FZ7Lr1kgtFM3QvWE+muSyKCaSh0V3V58/9ssjA+Gi4C
 0rL2h6h8JblcZHf1cNcB/fmGfDvERJpEDCAjc7w7QkYgS1HSzQMUDCFXclRjAZ2KV4Bn
 6/Dg==
X-Gm-Message-State: AB4q+uHdNUgqjNXNyky+XRMS/I9GsUU7KZjWx5UNnBPX2VOWdwRnIipT
 ocOanSfBoLwVq2NcL0FyIOZAVvsTk9B12L0vZKgMl/gWZTHsjvhy6WlzKzqAJvuXkLRrNpePBnw
 tAP4j6n5cd1IWt5Yoz5J2dkfhYauokK0yTU7eh+c=
X-Gm-Gg: AZFdTZd60gGiqcXBimjEix9e/i3YOlZJCzEjqZ6GLxfyq63lO0QDw8BdQmU0LSqvRr3
 /bp136EtX9TZgvmeT8EjT27udQdivp12j8p1+L51JvwYwktuWi1UvyFnvHlv6sApLGL5ffEc8Pc
 Zwtl9cbGm6d6qjR3AARZnEAzG53NX/U0SSgIVEumpOgVhec2CGZs17oIY0vTC7cFYtbMkZFU8cJ
 k4om1qjDhdJNnHsgjzDBUUJq3YVWvOLrpzVVft+abfxLvYNHPq4JmOwIrZ/d7haQPp/KSAB+OhT
 e39AnccoW3lf+URhJVZzmQG4ZcB5ICMJrg2UMWd2j2EGoSKYbUcpECf0Y0YrQ4y/o2lqvuNO4IP
 Rk0we/SuwWbLTlFkrtP+NwQukjQqKNDAh7NcubkFtYg==
X-Received: by 2002:a05:6808:1389:b0:53a:ad3c:17aa with SMTP id
 5614622812f47-57fe9bc07b8mr731340b6e.55.1797053541165; Fri, 11 Dec 2026
 21:32:21 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 12 Dec 2026 05:32:19 +0000
From: mattopensourcecont@gmail.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 05:32:19 +0000
X-Gm-Features: Aa3M54qRjt_8Tx-i_4oH1Zd9qTNEvZvdyuHs-kPuOVx4gkEbIZuOqc3n2Dj3QZk
Message-ID: <CALq-nLC+HQvifA1fFNB=4O-q05AYCm1jrkvMNSOM4N2VXfxNKg@mail.gmail.com>
Subject: Re: [PATCH] test/cksum: fix EtherType of IPv6 TCP packet
To: dev@dpdk.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Mon, 14 Dec 2026 14:52:31 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Scott,

Tested on a Lenovo Legion 5, Ubuntu 24.04.5, x86_64, master
checkout, branch test-cksum-173506.

Before the patch:
  ./build/app/test/dpdk-test --no-huge -l 0-1 -- cksum_autotest
  Test OK

After applying pw173506 and rebuilding with ninja -C build:
  ./build/app/test/dpdk-test --no-huge -l 0-1 -- cksum_autotest
  Test OK

Tested-by: Matt Goralka <mattopensourcecont@gmail.com>
