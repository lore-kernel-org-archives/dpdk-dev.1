Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67B4606A31D
	for <dpdk-dev@archiver.kernel.org>; Sat, 12 Dec 2026 17:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SIaf4XRO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id D8424402D5;
	Sat, 12 Dec 2026 18:53:00 +0100 (CET)
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com
 [209.85.210.182])
 by mails.dpdk.org (Postfix) with ESMTPS id 9ADBC40264
 for <dev@dpdk.org>; Sat, 12 Dec 2026 18:52:59 +0100 (CET)
Received: by mail-pf1-f182.google.com with SMTP id
 d2e1a72fcca58-8e07f81c279so1243708b3a.1
 for <dev@dpdk.org>; Sat, 12 Dec 2026 09:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797097978;
 x=1797702778; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=T/s0Nx5fhf+tRVKMDxg1AWDJPtqKy8/b8VTKPTzmJ2o=;
 b=SIaf4XROoiG7zu8gj+wuSsvLPw5646hPeUdrECk1UycoOosIIN5DSa3PAJ+L0H5+x0
 ecpRFoq7YciYL2xjvZT7opWkHnbN2lYcr30f7Jl340vqxXtG4F67aaInk640zVJ9XbQT
 RdAwCCEQ9JzHMGuG0HJlthdNaok00v1d/q99yVNoXNj7qIJu3ga9kJ3YO129H66g6Y3r
 AuHUlVbqSPr8pqBUr0hqdZF1rI4BgdIdrJ8DZqHrExsasotTrD1V4WJ17XCHwxpX8j5Z
 R16kY97T3gQz/bDCIZdb8jx430EBhi0G84vjDDVfm7/6LsvyQ8QPvEqf6y1AGn7tzK8U
 CkIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797097978; x=1797702778;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=T/s0Nx5fhf+tRVKMDxg1AWDJPtqKy8/b8VTKPTzmJ2o=;
 b=efZngZLH3+ExQqPmJtr+yuPWRb8MZzJV6GAhsVQxVI8t9+DB7Hki6PpoAucj/nRSfr
 qUWW27ZwQSQSHkfUAbnIiluCorgIsQIjEbdBF3JeySb6n85yHie26XsEDyXCMx1gf6u/
 F4brR66eOcy/QBoe3lEVVverZoNzwsXvDDlFib0lpQwJmujz7n9gLOkq316s1Rj4EU+3
 IH91Q2OAfvVRBmVUtDCpNRyC2zgPbK7aTzjYGuMg0TeMvB4XwT8yhERIxkgzPWJWlsKn
 QaB+rbSJEhz6UUowgJKNA1kScLygNV7nchabNB3k79wDsT3XrOXPgoY0Q8wU7B19xlwm
 crZw==
X-Gm-Message-State: AB4q+uF93B7jGTlpDrHgkyAWA5/vftYoKje6Bj4e5mn2afOJKUvPNIeg
 ZkawVu2PGeHFM2TMLQC9P/nqHpzQn8OqSHz66HkSbmlcqm0EBLkpjTid7lWfSgjlDG0=
X-Gm-Gg: AZFdTZfGwY3xovROxNj6NMIIzIO+b+bmC4anMSnM80bjaYVTy3eaDVc8YuNystxK0dw
 lyPN8bEt3rR48K6AbAr4jJ5nsdwA0tboik19gV9OZXCU7Ei582YilKKV4CFo2Z2Dr0L0JSjU75W
 3nlbq8Z4dUk07+rLvX2KfFZPdpwVYLh8VWxMX/aSRT6PguNEHq6GDL0nMorQF56JmUd/oL0pQsi
 MaTigIU55oy7D2LG7ID+54k/Su096iG5C7AhLi/ywQVC8PMHzqOOOMqKQJTA112ZRgooBFIt3VU
 S48Bo5xQsj5uPPyul6qnqoUTOC/THqd7/+/UOsk5i89P1w6RnDnSA9+ouPmpuyOiXELp5jnKi15
 Orn1h95v/b3EFLbjgG9AFS0ShLVwszKhBdSV4gPjXlrz7fXqZP2hOVV8HWzcPnpWHxNn+FQgo5S
 2aSC0t85pmNg4aOWwJljhEyMeXofSKo5+EXfhgOv2NXyVTn7W7l00arV4lct4JoHmtBo23ljyd1
 s/9XX+FFGDK2u0yZnDAmVMJ6qFhacbhYPOhH3TB+0hWwSPqaNueD8kNq85rRJpSHJuaYMBGWDW0
 +3ycvPpA3gXTeD58PAi0kImXLRRDLE3u/DQ2Z7C16yUMyL3ftfG2AvH6JQtmG+HdSbsIIGM=
X-Received: by 2002:a17:90b:2e0c:b0:3b5:67cd:80a7 with SMTP id
 98e67ed59e1d1-3b8e9fe24c9mr1013180a91.17.1797097977831; 
 Sat, 12 Dec 2026 09:52:57 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf339f31sm9196851a91.1.2026.12.12.09.52.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 09:52:57 -0800 (PST)
Date: Sat, 12 Dec 2026 09:52:55 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Scott Mitchell <scott.k.mitch1@gmail.com>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com
Subject: Re: [PATCH v3] net/af_packet: report Rx checksum status
Message-ID: <20261212095255.49ba8983@phoenix.local>
In-Reply-To: <20261212032735.34033-1-scott.k.mitch1@gmail.com>
References: <20261210081227.74083-1-scott.k.mitch1@gmail.com>
 <20261212032735.34033-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 19:27:35 -0800
Scott Mitchell <scott.k.mitch1@gmail.com> wrote:

> The kernel passes the Rx checksum status in the virtio_net_hdr ahead of
> each frame: VIRTIO_NET_HDR_F_DATA_VALID when the NIC or kernel verified
> the L4 checksum (CHECKSUM_UNNECESSARY), and VIRTIO_NET_HDR_F_NEEDS_CSUM
> when the packet comes from the local stack with a partial checksum. When
> Rx UDP or TCP checksum offload is enabled, report these as
> RTE_MBUF_F_RX_L4_CKSUM_GOOD and RTE_MBUF_F_RX_L4_CKSUM_NONE.
> TP_STATUS_CSUM_VALID is not used: before Linux 6.1 it is also set for
> CHECKSUM_COMPLETE, whose L4 checksum nothing has checked.
> 
> The kernel does not report the IPv4 header checksum, so with Rx IPv4
> checksum offload enabled the PMD verifies it in software.
> 
> Applications on veth, for example, then no longer see packets from the
> local stack as having bad checksums.
> 
> Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
> ---
> v3:
> * Rebased on next-net, which now has the Tx checksum patch.


Applied to next-net
