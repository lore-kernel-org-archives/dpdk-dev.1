Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E187F606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gwdtrefQ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 02D12402DE;
	Fri, 11 Dec 2026 19:30:24 +0100 (CET)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 766D840268
 for <dev@dpdk.org>; Fri, 11 Dec 2026 19:30:23 +0100 (CET)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8d1aec63541so752774b3a.3
 for <dev@dpdk.org>; Fri, 11 Dec 2026 10:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797013822;
 x=1797618622; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=cgGYGVvhs4fe29dwhCTmCceenyc2J3ck0Ls2+Sw15AE=;
 b=gwdtrefQu/G8QnUYPVm9JQFJgkJBKcrd2xTDvzhIP7K4wj/fsFuw0JLd0UOL66WWDE
 YV0UGsfXwqtfJsTF0P3GHCBWO6Lqwf1BSsC4tre9kS9PYfabkezks7xYa1hpMXuhrpb+
 n87cdGWtX+0WcMfxUmzzS/UOP7jHXqHXEwiVbM9Ley4V1hRIQbA0xBCMWVH5DTT2+JAd
 gz7PErt0QNgDql6xKxVIELHJAWMNyI7GXbg05u8wZzTg0vEu0X86AVsTeR+PR4v3c3f4
 iF66l23UfpwoLNGL+Hdlu08IVEMMGhy+iu0pGWCaTUN/Ff+ca4r7Ixs/avqogRRQ0Hb2
 EUhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797013822; x=1797618622;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cgGYGVvhs4fe29dwhCTmCceenyc2J3ck0Ls2+Sw15AE=;
 b=O++cFTGBw1ZBMrapNfcYUZTnIyb3QrJ6BRgrj4ISpMNLHMs5AAR1aG2ARrWPV05t0O
 Ie6phe/lqNLpmI8WnNPcRPK22nXK86cqbCdcymnL8f5gG/JB3j6YN96GHum+3LmwN8/V
 xUX+y7sVLnbJEBppuzpUcQKUSgqVqC+gr/GxQ7B8CEH89w5qHAwGazsr7yyEmI4FdgIZ
 YBjskj1Ebw8LJRQW8YmCb/+qwU5/I0n9/MTywI9afBR6LO6DLjClyFmSsykXBOfoQZzP
 xYMZsqY1XIjF9bNNefAX1GwY/9PeDk18CgoM15raPjcDA7Drv8dHp4CnSDa/darpZIWE
 gqSw==
X-Gm-Message-State: AB4q+uEaiMKtQx4r+ukyZijxnVua0nbxoOeTtbEOEMEvZagDvm3AfUaB
 xPI9Lz6pz5sidgXSBeEEj1eaBGDmWJBYcm7H3Chv2ecxjYJq4blILqjjel0k4elOGIMyeIJiDNi
 fC4x8
X-Gm-Gg: AZFdTZf3flsvSK4kvoHeBJWJMp3OXjGyTx/7+px9+VCwCr7bXl/1xnzkdWWFJxP9Go5
 r6OMrT6Ubv7ziKzJjMohIUVQlazOWaj8mh3ALP79xZfT57IyxF5wL6I8xZOC+9J45KTRk/TcYEF
 tRSAKit9CBAIzzERpeUJuqZ7XZlTkEXd5gEZwE37E5N5EzVsIBl01PB1S7Mqu/3CM3JBKklRf3P
 vKwtTEHTMLooJHTELxPdg2zAgQpzrZDsAezAtht/qj2GqZgbwUqTC9mHqORyvWC2h1gnOvY+Xok
 KbYjAO7Zijs3dxHZ2tK9MMNR4k4pFBxCjkUuNgG2ssVvHCIdIYNGBe7khoA6ut6FJVcuxMzIGJC
 JGQ7TSHPBu1X8V36rAmwf/AsNQMi8ko6djra6uf6JifzXITjuX9r2sNUi5GYW0302Ura5RCJejl
 dFA5FAXJjjOdV21+3kubSbs7SjXF4qSDbwhYkYdNd1v2ZXur1pXcS+EX1ZlmeuMGiN09hvruE2j
 Uq4op2ZxM3K6CHyyOhea4/2gSpf32cePbAgHIEJzCqq+gOWQDjDEbVwhxmnG+61h+r6uxeUl8L3
 x9Mg6ey8aBnVdsSwftYNeVobdF3n2WamXmTOh9qJ2qZIGSYZxpIUcmOPwkDK0sttNzzM
X-Received: by 2002:a17:90a:e7c6:b0:3b4:691:d073 with SMTP id
 98e67ed59e1d1-3b8ba871603mr3268625a91.55.1797013821660; 
 Fri, 11 Dec 2026 10:30:21 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf5542b7sm4799070a91.17.2026.12.11.10.30.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 10:30:21 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 00/19] rte_flow enhancements
Date: Fri, 11 Dec 2026 10:28:28 -0800
Message-ID: <20261211183019.955767-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Problems were found by fuzz testing of the 25.11 ixgbe driver done by
Aleksei Davydov. But the problem is more widespread: the existing
rte_flow API is missing a validation step. Most of the existing drivers
duplicate the same checks and that is a potential source of bugs.
And some checks, like invalid patterns without END, are not done
anywhere.

This series adds basic checks of parameters at the ethdev layer before
calling the driver, on both the validate and the create path. In
addition, checks are made for requirements that are documented but
never enforced, like NULL fields and non-zero reserved bits.

Any new code needs functional tests. The null PMD gains flow operations
for this, accepting a rule that does nothing so a rule can be followed
through create and destroy, not just rejected.

With the checks in one place the driver copies can go, one patch per
driver here.

Stephen Hemminger (19):
  ethdev: mark flow error reporting as cold
  ethdev: validate flow rule basics before calling driver
  net/null: add flow operations
  test: add basic unit tests for rte_flow
  net/bnxt: remove redundant flow argument checks
  net/enic: remove redundant flow argument checks
  net/gve: remove redundant flow argument checks
  net/txgbe: remove redundant flow argument checks
  net/e1000: remove redundant flow argument checks
  net/zxdh: remove redundant flow argument checks
  net/hinic3: remove redundant flow argument checks
  net/qede: remove redundant flow argument checks
  net/sxe2: remove redundant flow argument checks
  net/hinic: remove redundant flow argument checks
  net/sfc: remove redundant flow argument checks
  net/hns3: remove redundant flow argument checks
  net/ipn3ke: remove redundant flow argument checks
  net/iavf: remove redundant flow argument check
  net/mvpp2: remove redundant flow argument check

 app/test/meson.build                          |   1 +
 app/test/test_ethdev_flow_validate.c          | 603 ++++++++++++++++++
 config/rte_config.h                           |   2 +
 doc/guides/prog_guide/ethdev/flow_offload.rst |   6 +
 doc/guides/rel_notes/release_27_03.rst        |  11 +
 drivers/net/bnxt/bnxt_flow.c                  |  47 --
 drivers/net/enic/enic_flow.c                  |  75 +--
 drivers/net/enic/enic_fm_flow.c               |  51 +-
 drivers/net/gve/gve_flow_rule.c               |  20 -
 drivers/net/hinic/hinic_pmd_flow.c            |  42 --
 drivers/net/hinic3/hinic3_flow.c              |   7 -
 drivers/net/hns3/hns3_flow.c                  |  26 +-
 drivers/net/intel/e1000/igb_flow.c            |  83 ---
 drivers/net/intel/e1000/igc_flow.c            |   3 -
 drivers/net/intel/iavf/iavf_generic_flow.c    |   6 -
 drivers/net/intel/ipn3ke/ipn3ke_flow.c        |  27 -
 drivers/net/mvpp2/mrvl_flow.c                 |   6 -
 drivers/net/null/rte_eth_null.c               | 154 ++++-
 drivers/net/qede/qede_filter.c                |  21 -
 drivers/net/sfc/sfc_flow.c                    |  20 -
 drivers/net/sfc/sfc_flow_tunnel.c             |   7 -
 drivers/net/sfc/sfc_mae.c                     |   6 -
 drivers/net/sxe2/sxe2_flow.c                  |  35 -
 drivers/net/txgbe/txgbe_flow.c                | 126 ----
 drivers/net/zxdh/zxdh_flow.c                  |  19 -
 lib/ethdev/rte_flow.c                         | 141 +++-
 lib/ethdev/rte_flow.h                         |   8 +-
 27 files changed, 960 insertions(+), 593 deletions(-)
 create mode 100644 app/test/test_ethdev_flow_validate.c

-- 
2.53.0

