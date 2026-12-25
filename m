Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707E0606A324
	for <dpdk-dev@archiver.kernel.org>; Fri, 25 Dec 2026 16:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOkyko2m
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 9A85E40260;
	Fri, 25 Dec 2026 17:24:57 +0100 (CET)
Received: from mail-qv1-xf30.google.com (mail-qv1-xf30.google.com
 [IPv6:2607:f8b0:4864:20::f30])
 by mails.dpdk.org (Postfix) with ESMTPS id CCA2940251
 for <dev@dpdk.org>; Fri, 25 Dec 2026 17:24:55 +0100 (CET)
Received: by mail-qv1-xf30.google.com with SMTP id
 6a1803df08f44-9264d6f5122so28006496d6.1
 for <dev@dpdk.org>; Fri, 25 Dec 2026 08:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798215895; x=1798820695; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kyqBF0OVE+Xykca6gBZ8sfuARTl9ESkMiz+32UNSBRQ=;
 b=gOkyko2mRa/pMLO1X39ZJY/MxwWj1l5UbzADI88/7ayBlDqCbFOL1eH3CHt7w3RlXM
 2B0nObeXUW/OKxqYy57JdRhqX2eSZfuv6QITE/0uzw5l2F8JA1eJRvNGPRl7heHueQ4O
 UTdTPLTlfahNz+96Gr59NiIoE4fNMH0SYOGhxZcf2Xp2ZRcX9hFTnBZrpPti7Eq6i76r
 X/g3rG1oVS3K1bNFBexp1DtPZn10GbIGT2i/9dyMCmtQeUYyWqG47nNkpigOOZIQbEqJ
 qB/PPrcX+XeioZte9uGaMXLizredPzRfrUjnGrVzCAYzAHwWas78okC4+FqccQfgrXXZ
 c4wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798215895; x=1798820695;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kyqBF0OVE+Xykca6gBZ8sfuARTl9ESkMiz+32UNSBRQ=;
 b=0J4LmAe7kXLDIi/5aW2wt3cv2r/cOTlqnmRlT+gl+ScVmdCJbCPOL1OBnkcYmZE8L6
 5UXOVacfhl/m5aUeZdAsxNg8XrK6LjgiTJ3zpsgRbpg12O58vkG5Oa2WyjyobSdyOQen
 YXycLa7oISsOjkTV8NzGs166PHT0JTNgPYIfmE9XPlmm9ZeYHmig0n6UuehdeQxzEWNZ
 u7jVHJzaCHL52bdNV5wOq/1pbU+h9zpp7LwycoxdcgTpP3F55S5bDkcaHmqganjspRIv
 4NOk2bSb3uwLfuGiyKwqJ0itYwdtXuD8cDYXx3SwSfb3dTRrhlgvZjq9CJKXdIUwRg9t
 O0Aw==
X-Forwarded-Encrypted: i=1;
 AL+hErGy2/s8n2SdJL3b1e9XTRel/8vCNG8I+nxtBiJL6BQt1Ln0FsS5EznZoAk8POttbCRW+10=@dpdk.org
X-Gm-Message-State: AB4q+uEGD9bZ7jTrtKTRagmV3yHMQZvgPgaZUCCIP0oz7KLjLkwrVJ4F
 YmUxNjuTOT1q2OBm1CN+6rKxB2ao14UEXB4ZI5O9OlST257seAuCzdrX
X-Gm-Gg: AZFdTZcWnV+u/Go4WNHbkkHE+pZrmGlMFxH3X/CSepF/st80dI3ka5PxTpukZcWc0wO
 XRwUnwCwwUvbKvVr7zz/yhkaXI9NruGIfvseqVg01HzgzXw0s8lT8QvdeeqNk5QtvfVFtngu2nw
 FLJqmgpI4wtNoZv1drjfHsONOdSAnHVoLYP4c0ht9fDudZRu5u0qIsLIrZD0wBvUmeDmaKIW32v
 VPnHM387KEnYObPTBSF2+wVU7FTPnHwduaV3Wu28ftELRrU+j/27HP5CmyOQBk7cbvAz/wXPwos
 KamSKojSEFMFg/igDijz59CkoUJjGgdnf7byi6E0uFWzEGNr1MQMm3m/93YF1lbeQ3kTOQQHAHO
 pIFj/35lEzYkw2eit2b4djxBegncxnXp/ur1v8lxGHtPnp+Kw93ce6OjWl7vn7FHCLA2pR84RHl
 fjnSBR9Z2PO0JvcqVMdN9dzG725H+VYgpJF+ruFSJl2+4oIkBpclaE6pRl6jx7j9/BHIPH6lJ36
 ycHEZ72pEFlCwjrZI8hreuS8BAPnr0urmB0657ihmn9Z4kydsc2qX6YpVAi/+YisPTjcWnLOIFJ
 aWH0yhUfwoVsaqyBIuuWxVxCJivpoCFKYB3CIBIR0YsERLtvIg490cCh9Gb3owsbLQvYCZuNwER
 7Qb+gProQceNS8lcK7dwu9x9tnvwtAteShj+5OWbbjaFB9uAEnHwa+Fd8a7WKvT6Mr9aFL2WJU8
 kd9Uprxg==
X-Received: by 2002:a05:6214:27e9:b0:924:49d1:3505 with SMTP id
 6a1803df08f44-9249fe7b9c3mr204764546d6.46.1798215894659; 
 Fri, 25 Dec 2026 08:24:54 -0800 (PST)
Received: from
 runnervmee2he.4xgwln4iv0kutoom5mu5zvxmxb.bx.internal.cloudapp.net
 ([20.51.198.200]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9249faef6c8sm100256556d6.2.2026.12.25.08.24.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 08:24:53 -0800 (PST)
From: Girish Kumar <2girishkumar@gmail.com>
To: bruce.richardson@intel.com
Cc: thomas@monjalon.net, chenbox@nvidia.com, nipun.gupta@amd.com,
 shaibran@amazon.com, evgenys@amazon.com, amitbern@amazon.com,
 atrwajee@amazon.com, dev@dpdk.org, stephen@networkplumber.org
Subject: Re: [PATCH v4 1/2] kernel/freebsd/nic_uio: add write-combining for
 BAR mmap
Date: Fri, 25 Dec 2026 16:24:52 +0000
Message-ID: <20261225162452.2478-1-2girishkumar@gmail.com>
In-Reply-To: <ayjsrcZktEHrGgvK@bricha3-mobl1.ger.corp.intel.com>
References: <20261215032818.2489-1-2girishkumar@gmail.com>
 <20261217081629.2442-1-2girishkumar@gmail.com>
 <20261217081629.2442-2-2girishkumar@gmail.com>
 <ayQIW35efsTp-rcu@bricha3-mobl1.ger.corp.intel.com>
 <20261219144915.2319-1-2girishkumar@gmail.com>
 <ayjsrcZktEHrGgvK@bricha3-mobl1.ger.corp.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bruce,

No special reason for bit 40 -- it was just picked to stay well above
MAX_BARS * PAGE_SIZE while avoiding the sign bit of off_t.

Agreed that overloading the mmap offset is not ideal. Between the two
options, an ioctl (e.g. NIC_UIO_SET_BAR_WC taking the BAR index before
mmap) looks cleaner than a second /dev node:

- Keeps a single /dev/uio@... node per device and standard
  bar * PAGE_SIZE offsets, so secondary processes work unchanged.
- Plugs directly into the per-BAR immutable cache mode planned for v5:
  the ioctl validates eligibility (ENOTSUP if not) and locks the BAR to
  WC under the per-BAR lock (EBUSY if already mapped uncached), so
  subsequent mmaps inherit the locked-in mode.
- Cleanly falls back to uncached via ENOTTY on older nic_uio modules.

If that sounds good to you, I will rework v5 around the ioctl and
retest on FreeBSD.

Thanks,
Girish
