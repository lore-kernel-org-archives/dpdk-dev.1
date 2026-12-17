Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0136B606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwaZws0G
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 07C1B402C0;
	Thu, 17 Dec 2026 13:54:43 +0100 (CET)
Received: from mail-qv1-xf2c.google.com (mail-qv1-xf2c.google.com
 [IPv6:2607:f8b0:4864:20::f2c])
 by mails.dpdk.org (Postfix) with ESMTPS id AC96A402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 13:54:41 +0100 (CET)
Received: by mail-qv1-xf2c.google.com with SMTP id
 6a1803df08f44-924480e90edso5809106d6.2
 for <dev@dpdk.org>; Thu, 17 Dec 2026 04:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797512080; x=1798116880; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1ambg1Ufikd8506hArlHV0YTK+eJiAktw7KKaPWCCow=;
 b=iwaZws0G8bQIIzZ8GjKF1aiL5xl2kRh5JZMwuqOfq8nlODbM56XlT3G0qx9Db42gyI
 gpC6nrWzPvrIuTKgEnjv6cPKLvMDnTQfFXhhQJ9B2Z0+Edvxh49ND0ul6Wzp4vZBHXT6
 sM9TvsLlrNtuT1uHkSYLq2EIz2s5631VYos6T6U1uNSHLkA5K9Zn1/rHbixYI2SrIOMU
 lNQp72oVMMO9fcFqMuPKBhZzTrUrvSwgUzK8FUYOBUQ6nASSzjX4JLFkd5IFT4ux5uxD
 +yRu2BzjN6pYu3NXhL2iYqTVvj6BmoeOwKlgoMbococU1/w4ukqehKjNflBdSn2hBUGv
 HkUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797512080; x=1798116880;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1ambg1Ufikd8506hArlHV0YTK+eJiAktw7KKaPWCCow=;
 b=Q05sgdV3kdwUjpSvDoFX3dwqvPWsqcnHOzX/pc5UC3O3GQvNIw9gZN781bTeO3Mbju
 aVl2rCjf94672fDhk0ppHTsL5M/qzLkBdXsPs1umnvYmot9I/1AquJm3JxBfgAuRezbs
 pLJOdRLE6MxHUWYCXjbykMpXhpAPhEI/Z3tU4IRF5KLgjwiDcucL36sNF0DXtwfd9weP
 PtkUh0UpnRQf2DMIXn3ms9mZA8a8PDXwewhM9AfvcUfvVcxjlSxADhKQF5hLtS20O94N
 SjTJP9qlPv51UHT/l1Zv9T3yt0Un3lQ2hogWQ7CiSj83Y6Li7i8m8WbQCwt8yaU+YQ65
 tIew==
X-Forwarded-Encrypted: i=1;
 AL+hErEp9y09vk+2YGphbr5Do3IqDl0XEryu52OLKxos2v7WczS+9ye7LAjC38eaGurnPOYH0q4=@dpdk.org
X-Gm-Message-State: AB4q+uGdSTYNVHpSXYIi7yxtg3tSOcpd2FSj0lYKGikfesUm/BWc55Av
 xzbTXe5dtQpsiCoOgl7QkRdCP8sEBtHGfr4/+uYgFUzvgMH1KMvW5OaD
X-Gm-Gg: AZFdTZeY62iS2yVfPZjRhbscDNWYUB8Q5Z+JVrin28wo6d7Wej8ztydYfg/rt2B6XJi
 E5BJ5NO91I19EJzFyNMizkiCJPkUsD7oaUN557Kh1fbWcY7l7FY/kZP3BBvLXj/G+Kq6+xB/wAm
 W2Kpb4LtLfvju1+7s9OzyOkUT5nZvNVBo3kQa7je8M65Q+7mYezmZBIINd5geFPYDN15eDDb/+A
 Uyq1Y5uGXh+gU631Ql5KD7NOiwR1HGFnB7yHePtjo2F0H4b2nWe5OvWK5JHTz11CLLdrU6XilsK
 VrO4elGCslSNxaw7G3yx2zhGbw+sYiR0SHDfjf7OwTQhHuig3yLoXFSecWSnMa9/3ZNZpnEsr6+
 Pvgyq4g6keUpsHrQTdVgIId3do1xnJqb7ohDMD3+MMTVKoKmR35nFHEO5i0AA+y6TGdo/Mrltb2
 NmU7/NneseKn7+RS6DkLQtOeFbiyMNt37w2cRyCfg23NKch+OQb0YYGnKtt6fq14gOjnBL0GH5R
 mwYjecDgZ6hJfcT7KRKMowTJFJtXIKtoGMKHC2TIu/ZChsP/64MOcJ5ufq+XcZftBXiYPXHy0rw
 Ljjq2yu2jwaUG4D7X3HB1aESybNowC3eJLt8ZnElmW7pDXHiOxfT//cXUzp4Dw1CvqKQD1yZvgi
 rXMNXC9ZjZVzNCTUILLIo/IFNx65P/HWbAsYnt6U1lx6RSC6Et9/YPDZq+CTKYgPAoN1MkaBW8e
 E00Vz88g==
X-Received: by 2002:a05:6214:5296:b0:921:7305:47c with SMTP id
 6a1803df08f44-924533a21ebmr29167946d6.52.1797512080322; 
 Thu, 17 Dec 2026 04:54:40 -0800 (PST)
Received: from freepad.sicorp.iliad.local (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243581b1bdsm43571796d6.25.2026.12.17.04.54.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:54:40 -0800 (PST)
Sender: Maxime Leroy <maxime.leroys@gmail.com>
From: Maxime Leroy <maxime@leroys.fr>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: Prashant Gupta <prashant.gupta_3@nxp.com>, Jun Yang <jun.yang@nxp.com>,
 dev@dpdk.org, Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@oss.nxp.com>
Subject: Re: [PATCH 00/60] DPAA2 and FSLMC driver improvements
Date: Thu, 17 Dec 2026 13:54:37 +0100
Message-ID: <20261217125438.1029189-1-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210103922.1ce9fd26@phoenix.local>
References: <20261210103922.1ce9fd26@phoenix.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, Stephen Hemminger wrote:
> The series is too large to review or merge as one unit: 60 patches,
> [...] Please split it and resend in pieces:

+1 on the split. Please also send the Rx interrupt patches (48 to 51,
53, 54) as their own series. We use that code in grout on LX2160A and
I want to test it alone.

I reply on the patches for the points not covered above. I read the
series with the help of Claude and I have not run it on hardware yet.

Where my review of v4-S3 52/65 stands with this series:

1. CPU frequency governor: the code is gone, thanks.

2. DPIO consumption: the per-lcore mode is the default again and the
per-queue mode is optional, thanks. But why two modes? See 54/60.

3. IRQ affinity in the Rx burst: it is now set in
rx_queue_intr_enable(), with the real CPU instead of the lcore id,
thanks. In per-queue mode the stashing destination is still
programmed from the Rx burst, with an MC command.

4. Outstanding VDQ when a queue moves: handled in per-queue mode only
(see 54/60).

5. Eventfd registration: see 48/60.

6. Documentation: the guide now describes both modes and the DPIO
requirement.

For the Rx interrupts, two series on the list already cover what 48/60
and the per-queue mode of 54/60 are for. I give the links in my reply
on 48/60:

- [PATCH v2 0/6] examples/l3fwd-power: fix Rx interrupt mode for
shared FD PMDs

- [PATCH 0/2] interrupts: fix Rx interrupt of a queue that moves to
another thread

Maxime Leroy
