Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DAF606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue,  1 Dec 2026 22:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kz28sq/+
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6D96D402BD;
	Tue,  1 Dec 2026 23:25:26 +0100 (CET)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by mails.dpdk.org (Postfix) with ESMTPS id A6FC6402B8
 for <dev@dpdk.org>; Tue,  1 Dec 2026 23:25:24 +0100 (CET)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-3863db981d4so17012415eec.0
 for <dev@dpdk.org>; Tue, 01 Dec 2026 14:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796163923; x=1796768723; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NR5cj/iikav4ZIW1nC15LHZShkMQTimqd4l8cTE9qbg=;
 b=Kz28sq/+f4VZZe4y5EoZvZGrYeAetPBylWzOLGk1Nxa7t81FtB23q+AyLBjVs/+7dv
 Y7M3qCj02rrNV8rIXMb2JTLhID0KrQyRZNi8//Y3Si/GlodQaZDTPtIRKbG4bN4ZpDkx
 j0nRr3PDdjF1yBCsEhk2CUCEWPg7h3rWk7Gsx2W3l1Z2xu+CcSLHgViyHGE1Uc4IS8So
 LWrjaDp8HuUgmB07ROYNXUQq7kyOnIswW2oGzl7eJH4nw4xx0VnTLIVBrS6v4OspHPN8
 VF3XtjfuA0GtSshxVukHGq6YS0OuDGjHA26RxkmqJl3RiMfcqblLxlPGIiucZmZeLkHe
 U0tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796163923; x=1796768723;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NR5cj/iikav4ZIW1nC15LHZShkMQTimqd4l8cTE9qbg=;
 b=ofs3vYEF2TC56PhuT022h/mdycnWLFwshuhD1zSCw+Z0ZjXtM8E/L9+deisetef/Pm
 Z2yvl1dJthw9F3HE95DJxaC+nIASM51TkKfHtDWP+QeTBcIywuCIvLsXqp1VcKyLXsIw
 qTjhseumU0Ug+i0w38l0daMeCnf+MUVn+TKAasAkvViW+tQ8MDJaK87/W1Ut36MPw2fU
 lzsku6zZSwrp9gpsG51HXLMSaTr2R8hbDtp9fLpGpYPEBAfSApzlKd/Yg1sSzY2yhJpO
 epZsAWq0o53O8XIk/2jfqscWfZeasMY6H05A+LTLhYpgVLs443YxQ6TcoaiiQmYakoWZ
 DqJw==
X-Gm-Message-State: APuU4Z/jsznHOC5Nw4bjQixkvyKZi03tgyArmsQXl2Dgb6jdLUCIfO2U
 e1lLcYqy22RMsRhjiDTMDZCFC7RchPdfhc8V/a3OwX9pcFRahEyo/S7oZF1UTA==
X-Gm-Gg: AZFdTZdIKr3DFsmqeyiWCJ77ryc7qYifEdPNEmuG333/uav3p/xzLqt4pqKcBsvgfuI
 ObayW2AE9g8J8WGVXXZo6Cov0CEOCmgLXsr+3sH+3j4UImcp6luQRiAuUl1rXCmCUFaRMZFm4Dl
 AxZi/nnxeEeI0ZxGlFlJxK3Ic5zuWZT4cCWpcujcxwTVlwcesEdtNJDX04tAwNgJCJyAlmdTiJv
 7fbOnqKI0aA+cfetH/VfL/3hoplQisepIdPuzqySiQY09m6hLtMPgfwo3iGS7OFEtF8b17U0Eue
 QF0nVmftzqQPdCtGgvWeth9P81boYVqRTf+aJmMiHcfG4L4B8H9aF4NxgyVZGkPwCdoJ04HIJIc
 Y0eWmZM0hq1b7Voobnr9m2B8drWybFzxmkeyhXQ0hHOgx6Hs3V+lcTSTNrQfTI1ma5i3Ln9vzw0
 +yaV52H2Gw/S7ibIkwaR9rnttduZtMA5SwO2aRmhk0r/GU9Kbla9JO/Gp74Q5NPL94X6tkhhezx
 2XUxa8PQf17daEhgubeSvH/EG+S77+9670gZ2SaRDmlDR/7r+1G3e8pLLReYxXWWuqiKZl+t8D3
 B5NgWiy2ETbsLqIEMLhCCSrlsjuxqvotmJr46WOOwu7/dKJhUwWuX8kaU4aSGc/uRA5dYkBi0g=
 =
X-Received: by 2002:a05:7301:6181:10b0:386:b2ac:1f17 with SMTP id
 5a478bee46e88-386b2ac2832mr28777857eec.7.1796163922790; 
 Tue, 01 Dec 2026 14:25:22 -0800 (PST)
Received: from mr55p01nt-relayp02.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd40c5sm138009198eec.10.2026.12.01.14.25.22
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:25:22 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 David Marchand <david.marchand@redhat.com>,
 Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v7 0/4] net/af_packet: correctness, performance, cksum
Date: Tue,  1 Dec 2026 14:24:01 -0800
Message-ID: <20261201222405.88922-1-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20260206011141.2377-1-scott.k.mitch1@gmail.com>
References: <20260206011141.2377-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes and improvements for the af_packet PMD. Each patch adds tests to
app/test/test_pmd_af_packet.c.

1/4 fixes tp_status memory ordering and frame addressing.
2/4 bulk-frees TX mbufs.
3/4 adds a txpollnotrdy devarg so TX does not block in poll().
4/4 adds software TX checksum offload, shared with the tap driver.

Depends-on: patch-<fix id> ("test/cksum: fix EtherType of IPv6 TCP packet")

v7:
- rebase on 27.03-rc0
- fix the gcc build of 4/4 (address of packed member)
- 1/4: acquire/release fences for tp_status (rte_smp_*mb() was removed)
- 2/4: keep VLAN insertion before the size check
- 3/4: parse txpollnotrdy with parse_uint()
- move release notes to 27.03
- add tests

Scott Mitchell (4):
  net/af_packet: fix thread safety and frame calculations
  net/af_packet: RX/TX bulk free, unlikely hint
  net/af_packet: tx poll control
  net/af_packet: add software checksum offload support

 app/test/test_cksum.c                     | 231 ++++++
 app/test/test_pmd_af_packet.c             | 813 ++++++++++++++++++++++
 doc/guides/nics/af_packet.rst             |   6 +-
 doc/guides/nics/features/af_packet.ini    |   2 +
 doc/guides/rel_notes/release_27_03.rst    |   6 +
 drivers/net/af_packet/rte_eth_af_packet.c | 249 +++++--
 drivers/net/tap/rte_eth_tap.c             |  70 +-
 lib/net/rte_net.c                         |  70 ++
 lib/net/rte_net.h                         |  25 +
 9 files changed, 1332 insertions(+), 140 deletions(-)

-- 
2.54.0 (Apple Git-157)

