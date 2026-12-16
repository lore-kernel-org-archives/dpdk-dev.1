Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D95606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed, 16 Dec 2026 02:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TVikgun2
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1610240051;
	Wed, 16 Dec 2026 03:48:10 +0100 (CET)
Received: from mail-pj2-x0b.google.com (mail-pj2-x0b.google.com
 [IPv6:2607:f8b0:4864:39::b])
 by mails.dpdk.org (Postfix) with ESMTPS id 4E38B40041
 for <dev@dpdk.org>; Wed, 16 Dec 2026 03:48:09 +0100 (CET)
Received: by mail-pj2-x0b.google.com with SMTP id
 d9443c01a7336-2f19728fa01so12114265ad.0
 for <dev@dpdk.org>; Tue, 15 Dec 2026 18:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797389288; x=1797994088; darn=dpdk.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BAidJDq3YBj0JZtOsv/4an02w73jfUMDuGxVz6t/lfI=;
 b=TVikgun2Stj60qr3ELl/xqAO5XUOE1eMQYCzm2y/kuab9xPaNtEu4zwpirYr6AOPhv
 A/dKcOt+xI7PAtkTII42qHU1nogWpNdJn9zk20IDMNlkwPnVgr66fSB6axKbLlN7OAYJ
 anx7NkuWm03Qwkm/4nvAGbLrlsQ67Hb0n4CKe/A/fIRGdcq6R4kk96aP72gX1CBNVplx
 XIS6o6xI7J5gtJTbs9nDM2zJyQbI3XmZTri46HHFOcyIg57mTYC9rpJvn5hhjBAPIUnj
 88VlBmvC2lmEQQ0td1xM7S0YEH00V1BYXXwIgFxK2tHSu2i7+Cxx0YtL8ny2tm+L7PjA
 x0YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797389288; x=1797994088;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BAidJDq3YBj0JZtOsv/4an02w73jfUMDuGxVz6t/lfI=;
 b=T1wYpChQHUY/66vlxrlG/v823OPOHV8OjhZRJHdr6zzVXzjCaoUayjMCiT9MXSAsWk
 xhbfYTegWa9X2IR3ABi/V4/3obA4QwssUOxPkL/kXpxTmegS8FowvY8uT8iau1Gj9AH+
 2wgUiQLi1isu4KFt54qfMaM8Inm7tx49AKvK08ltc8WhwW21+PQ2w99I72jf+5MGjon6
 xRfrkxRk9JcxGYgvO+1kImKuwOlJVTPnb6sXo8Zu0u9ScRmGauUWJCnlziG1TQmu95SQ
 0rgQweDr6wGndi4R8XkoI4TTPJpFeOzRl3zEv1vpmoXRkLvTq14QNE9XRKKj7CoEpDgI
 sAvQ==
X-Gm-Message-State: AB4q+uGKVb4M3CEyzRmIkZccO5Zi37gAs0yfD5jP7XgsL0b9qAIR/wvB
 Rrl1U1nUFd+67RahzqCbcRpc6OqCBTs8hTLnxljWYFBUtQusqNhmgLKI
X-Gm-Gg: AZFdTZdUecZnN//CHimMzrWJaIMaCbY4Rl0Lry/XSBvpdxO/qI1G9OnoMNn7OWyXxWw
 9BLrZYxnT2FBtUyD1uv4dc0HWdcSfulsmdtAJuOYf3SY7Ihz9heBkx26nyxGV+vQ93RIqD1WPuU
 wLyT+HqOawtxkxgarg950fCtJEbLCDcW8UX+EHNi+Ghdty6xBCKE+CH292qQvGd2reG4SoO8v/l
 PB0wrHzXfQvnalTRliZ2MC3zzJG7VmZ/4C2hhA05m3clNyh3A+lh39tWn6tQzkALMidY2OK8q1o
 9NdkHIzPjLeE5DuSXbk/QtTUgRQEx3f/aFe6iXLQQNYolwnYtxY03XUBn4pg1KrgLWP3nUrm9xV
 GtQOiB9+cS3uWhaiWQ/43+JkRXujbftgx0HMh1iu0Se+Bg9mIL/Iafdb8LjU/tQoSPDgshGBmew
 g0BZq5TyzO5ci4/C4lQcaGY1vmdT27HaXKVlN60C23ml9UteSA8+IQuMXY/F7Wc+IKG7SZN7k7h
 qihZ/VwiQBT7VW0D7rGnOhbFnfyS0YdtmB6s+PI0JBg1wB1/QReFG1p62bChtNfs4Zckig9oDEW
 01DWgjtQY7PlCphH7cflHixiHC++kqtiNy6Jn2nSlg0QXB3sO1QDZatBRKDXYaQSCaOekGOlUNS
 Fc9jd1OBGXsbfV+bV
X-Received: by 2002:a17:903:4688:b0:2f0:4df4:8985 with SMTP id
 d9443c01a7336-2f521265c92mr7284725ad.42.1797389287513; 
 Tue, 15 Dec 2026 18:48:07 -0800 (PST)
Received: from [10.10.4.101] ([111.196.132.39])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9b3c8sm34788575ad.42.2026.12.15.18.48.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 18:48:06 -0800 (PST)
From: Mingyang Wang <sugarbliss1206@gmail.com>
To: mb@smartsharesystems.com, wathsala.vithanage@arm.com,
 bruce.richardson@intel.com, thomas@monjalon.net
Cc: dev@dpdk.org, david.marchand@redhat.com, fengchengwen@huawei.com,
 olivier.matz@6wind.com, tang_junfeng803@163.com
Subject: [PATCH v2 0/4] mbuf: use L1D cache line size for part2 prefetch
Date: Wed, 16 Dec 2026 10:46:05 +0800
Message-Id: <20261216024609.4018417-1-sugarbliss1206@gmail.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261215015339.3359462-1-sugarbliss1206@gmail.com>
References: <20261215015339.3359462-1-sugarbliss1206@gmail.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Kunpeng, the global cache line size is 128 bytes, but an L1 data
cache line is only 64 bytes. Both mbuf prefetch helpers use
rte_prefetch0(), which targets L1D on AArch64. Testing the global
line size therefore skips the prefetch for the second half of the
mbuf.

Use the L1D line size for this decision. Each level inherits its line
size from the next outer level, with L3 defaulting to the global value.
Kunpeng sets only the L2 line size to 64 bytes. L1D inherits this
setting without changing structure alignment.

As Tang Junfeng pointed out, other Arm platforms may also have smaller
L1D lines. This series preserves the existing behaviour for generic
builds and platforms without an override. Defaulting to 64 bytes or
always issuing a second prefetch would add an instruction on systems
where one L1D line already covers the mbuf. Other platforms can opt in
once their cache line sizes have been verified.

Tested on HiSilicon part 0xd02 (MIDR_EL1 0x480fd020), which DPDK
identifies as Kunpeng 930. Linux reports 64/64/128-byte L1D/L2/L3
lines. The native and kunpeng920 builds emit two PRFM PLDL1KEEP
instructions at offsets 0 and 64. Generic Armv8-A retains one.
The native mbuf size and alignment remain 128 bytes.

prefetch_autotest and mbuf_autotest passed on the native Arm system
and in both debug and release builds on Linux (i686 and x86-64).

Changes in v2:
- Use RTE_CACHE_L1_LINE_SIZE, RTE_CACHE_L2_LINE_SIZE and
  RTE_CACHE_L3_LINE_SIZE to match the hardware cache levels, as
  suggested by Chengwen Feng, Bruce Richardson and Morten Brørup.
- Document the defaults and their mapping to the prefetch helpers.
- Clarify when the first prefetch covers both halves of the mbuf.
- Carry Morten's review on patch 2 and acks on patches 3 and 4.

V1: https://patches.dpdk.org/project/dpdk/list/?series=40371

Mingyang Wang (4):
  eal: add per-level cache line size macros
  mbuf: use L1D cache line size for part2 prefetch
  config/arm: set L2 cache line size for Kunpeng 920
  config/arm: set L2 cache line size for Kunpeng 930

 .mailmap               |  1 +
 config/arm/meson.build |  2 ++
 config/rte_config.h    | 16 ++++++++++++++++
 lib/mbuf/rte_mbuf.h    | 16 ++++++++--------
 4 files changed, 27 insertions(+), 8 deletions(-)

-- 
2.33.0

