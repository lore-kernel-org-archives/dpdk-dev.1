Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974F8606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 02:40:46 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id DED2B4018C;
	Mon, 21 Dec 2026 03:40:44 +0100 (CET)
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
 by mails.dpdk.org (Postfix) with ESMTPS id 56F7B4018B
 for <dev@dpdk.org>; Mon, 21 Dec 2026 03:40:39 +0100 (CET)
X-QQ-mid: esmtpgz15t1797820828tf6496c50
X-QQ-Originating-IP: XloexZ2hVIB2QtOp/xCTvtCaUFR1AWViutGbxaIXlG8=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Mon, 21 Dec 2026 10:40:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15178175863880369318
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: Wenbo Cao <caowenbo@mucse.com>, Thomas Monjalon <thomas@monjalon.net>,
 dev@dpdk.org, Anatoly Burakov <anatoly.burakov@intel.com>,
 yaojun@mucse.com, dong100@mucse.com
Subject: Re: [RFC 00/26] net/rnpgbe: add Mucse N210 and N500 PMD
Date: Mon, 21 Dec 2026 10:40:25 +0800
Message-ID: <471ACFF84FC71E71+20261221024025.1868692-1-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219103358.2d2d93f4@phoenix.local>
References: <9DD8EFB94C1ED29D+20261219102129.927297-1-caowenbo@mucse.com>
 <20261219103358.2d2d93f4@phoenix.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MR/iVh5QLeiejXe/5i7jC18xre2EWzjntJpOhQK1bym8O+/Ezpdp7RUn
 E30K1d6XkjTtXNwt+WUMYGy/kBMsBXUSG4n4+9CqcXOEBsL0nQHxf5CmVvMgGSrrpR1Af+J
 u6iYNFiszufT5YH6dC2hnqW1jOz3dgc9K9Sfj6NIodxwoYFcleVC7W5u86f9V3JjDTQY2cx
 ktiq3alyxJOHIxE7IM4am81fHfK0A8ZXUyXsplGCTct4r7HRAX0IjfFS3WX2TMUjzZM/dwX
 m3MW9nvFGZEhA4PuU8RLpfFaaa1oYNmHIekSxy/2aqe3NL3ciCQYwozJm/cL4lb4rqIrQ3m
 uuL4MRfo8AjeUq/rqzcbYhGtfvBrvoq8gWow/si//aThUJ34g9cmcxnHJXOIXZupYSq2O0o
 Ulvi1zmQIq13gclCjtPDOq7ULigZOA53+IbCs/TcfJ2EIzY+4b1/z0S3qHUYKI88speJVss
 f0C4CdnWJG66Kx8YCqGbsUBjaJJiIeZaBo5etQFH0cqwTlHPuPKF9TIkxC+vnp10CM5p7aT
 CUO6r6J3zsgWtDpOsM55WWgAM/zXxMuRIKlL2uwO7Gvgq/2P6SlyH/g+0TwKJMRknC3VVHK
 kMi3dpMc7a08Ce5blAppcfpnsJTQuh57Sg7nd6+iyg+2WYyLB3pP2mCNFA6ed1JOtSJlwIg
 7RIkHv/I3gbrGxzm2LEMxnyXoJvAS1fd6ycvl2zSrtfqXdMhRa3HqIRJqhwsTyLUQQ7ptsL
 dmw1p/URngx9i8JOCvLYbn2xqPRis0FOoHoxQBq0zLM1sVzNOtx43bjJfxkHHT+l0+utO5d
 asLO4fxAJjUKuUVds77uyzuh4Rb9Of5bab+8ipJ0gRTug2IAQefCe9jPBqTB+fofwTdINjr
 G677xga2jMV8x4mmJPAjCRXksgXjDSr3qjY00cBrKNbn4e2sw+zOM41iQrAy41kPOvQts1R
 5EnhXDwNpLlBjDqavFVdf1c9K1DYVp1lSVUg8u/1aaLkx+vgTjmvGIUhuaonueMmtZXCa4g
 nJ5MJMbTfH+HE2rD8H+kYbtPMmE0BZFZmmYNsfBo5FTjxBe4EMWJ7TeWq3aTo=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas, Stephen,

Thank you both for your feedback.

I agree that we should share common code between the two drivers to
avoid duplication and reduce long-term maintenance effort.

N10 and N210/N500 are based on different hardware architectures. One of
the main differences is how hardware resources are managed.

On N10, a single PCI physical function (PF) can manage up to four
physical ports. Closing one port must not affect the other ports sharing
the same PF. On N210/N500, each PF manages a single physical port and
its associated resources.

The two architectures also differ in their MAC implementations, Rx/Tx
descriptor formats and offload capabilities.

We propose organizing both drivers under a common Mucse directory,
following a structure similar to drivers/net/intel:

drivers/net/mucse/
    common/
    rnp/
    rnpgbe/

The common code would include firmware command and message definitions,
mailbox protocol helpers, DMA register definitions, and shared RSS and
VLAN configuration logic.

Where the hardware interfaces are identical, both PMDs would use the
same implementation so that fixes and improvements can be maintained in
one place.

Our preference is to retain two independent PMDs, net/rnp and
net/rnpgbe, with separate resource management, MAC operations and Rx/Tx
datapaths for each architecture.

Would this approach address your concerns?

Thanks,
Wenbo
