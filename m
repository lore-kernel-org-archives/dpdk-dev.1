Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C97606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 20:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XaDH2hvC
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id CABED402C4;
	Thu, 17 Dec 2026 21:28:50 +0100 (CET)
Received: from mail-pf1-x436.google.com (mail-pf1-x436.google.com
 [IPv6:2607:f8b0:4864:20::436])
 by mails.dpdk.org (Postfix) with ESMTPS id 8CF50402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 21:28:49 +0100 (CET)
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8e44359a6c7so549663b3a.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 12:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797539328;
 x=1798144128; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S2UtRyoKQQfslUsXNJSG01cAcdRzRbeuI5Ye9veG28o=;
 b=XaDH2hvCWtEirhSJxAzitcptnrcQALc2dtNCSRSgpWxWWad9Rv76mPkipKgIBRTSf6
 Dm5SQF5j5FO0rIKxUp2n1gZFUgVv7DvtIjgptFCFOVSWbkFX9XkJYHqx0i9DVSutmvrL
 lm/E8UQKsFmWbrnoVnrriVu5XOgN3HS+ol/LJ1OrGOUNVr067Ct2Y61VUyl/2Qhri1A7
 a7oPjAbHoXH2E2nufnMzlETqXnYAMJRl3CZL5kJFcWjDWZXMslv5jQyWLs1COA/8F/Km
 qgvrY7bKVLUhMcRq5UDDAc/CwSduIULOGBFhDmFfz5FsGE7sgP742gqyHGArv4UstQUX
 +Kjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539328; x=1798144128;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=S2UtRyoKQQfslUsXNJSG01cAcdRzRbeuI5Ye9veG28o=;
 b=qje1hj0oWNgZzcRVEmFndiZr1zPdyG7e8HlzX+88zKjn0WSaMGcdNMtzDqymdApdBv
 kEgBKDuNtWPu+JsFG/lii0x593GkKRGPs4z7uADs7dcPwGjI+K6oTSqL2QnSqPf0bm3g
 MB1kBfnFVNDNKpX/tkOg1OE+5A0RdsrpHM1tJ989BwbU+PTUk6t1bApJjoQam0DRNNgG
 OFat7df3iUJc9CxNDf+UZf94rFzB1LlyOiv+L/FWjU+AJhQKFJ2q8h3uMG1xllgmQJDQ
 TilhK38u8BaDRYbj8FH43tSXwSmr0O5loNc+dBPK+Fs02piJ1IpPVfhPc9RdIkrt3EbV
 ASuA==
X-Gm-Message-State: AB4q+uHutguuNGGN6D1kkOvSQ2LJYhsMhLx1PylB8z1w0UZV7w6/K1f3
 gd1B4GP5xx+Ot2ABNd3+yYCzTuz5aCH5nxHXEx1+yIBQvwdr2ZHZISUhfcOndpAA0LprDI3hFpt
 121DdtjA=
X-Gm-Gg: AZFdTZeljY19fP0XbcqzUFDwOH2bfjM3H3GFcyArzNdfUZ+dX8KGDZV0vZX5rrEfi5t
 jLs+ihF2DQdu4n/cJ2Jm4YeXOsiNI2oq/9/rJXdeq/SZdi+5koW0YtxDHQKAKYEdIwJsarnU6tD
 zQTjCTOrkrDIFg1BOeeAIZCNYOQd1jXL3L+Oycd8xjNYv3JvLkvXXT0dQ7FYKmsaKb+DF8AXMVe
 xs9tPie8qndp2afSA2AvC3NaMeWsCtSK1kWZhOSW+nPFYuk/m2+IpTKbsmeE/uxK4SHfAaWikLr
 w9VgUrLEa+4iM+cns46oPKCx0U6gZjqR0HZ0uypB9rfjuuky7FbaO0l8TS4d/cj4bQIXorpZ8Yj
 3ZU3f4obYoU2n3mHrbXYQaCunflgtSdhKBodiBKGe3hDX2IumYIcz9COPaOp9t6CapCJ4vI9SGx
 ms6f0TQoGHwdE2K/+ZOhJWicLa6mThCwlo0m6ndHEygjS7dKbKWBeiHxjflo21wlacAWOdS2Ia7
 eThxj0jzBX2vCJUq3ZQp/D3bAmViiC+cD9KO7vxvd+UWH8YYAFkklzWZFsyCsLfzuPVJJi02Ok/
 ubrKPkdfng061tXOXo96KEfR+ILFVu6cAryssA2mU7gL6XvxXT2u8SEMRblhzsFjX8p3PKppBIl
 3sydwERlIu/FCSg==
X-Received: by 2002:a05:6a00:2301:b0:886:458a:42e9 with SMTP id
 d2e1a72fcca58-8f210ee2d4bmr2400959b3a.49.1797539327458; 
 Thu, 17 Dec 2026 12:28:47 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a598d4fsm9285419b3a.47.2026.12.17.12.28.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:28:47 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 00/22] rte_flow: fixes and infrastructure improvements
Date: Thu, 17 Dec 2026 12:27:12 -0800
Message-ID: <20261217202845.1535754-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211183019.955767-1-stephen@networkplumber.org>
References: <20261211183019.955767-1-stephen@networkplumber.org>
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

This series began as simple exercise in putting logic in the rte_flow
API to validate arguements and grew as it uncovered multiple issues
with error handling.

Most drivers duplicate the same argument checks and that is a potential
source of bugs. Some checks, like rejecting a pattern with no END item,
were not done anywhere. This was found by fuzz testing of the 25.11
ixgbe driver done by Aleksei Davydov.

The first three patches are unrelated driver bug fixes found while
auditing callers of rte_flow_error_set().

This series adds basic checks of parameters at the ethdev layer before
calling the driver, on both the validate and the create path. In
addition, checks are made for requirements that are documented but
never enforced, like NULL fields and non-zero reserved bits.

Any new code needs functional tests. The null PMD gains flow operations
for this, accepting a rule that does nothing so a rule can be followed
through create and destroy, not just rejected.

Stephen Hemminger (22):
  net/ntnic: do not set flow error on success
  net/cnxk: fix flow error reporting arguments
  net/cnxk: fix remaining flow error reporting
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
 app/test/test_ethdev_flow_validate.c          | 604 ++++++++++++++++++
 config/rte_config.h                           |   2 +
 doc/guides/nics/null.rst                      |   3 +
 doc/guides/prog_guide/ethdev/flow_offload.rst |   6 +
 doc/guides/rel_notes/release_27_03.rst        |  17 +
 drivers/net/bnxt/bnxt_flow.c                  |  47 --
 drivers/net/cnxk/cn10k_flow.c                 |   2 +-
 drivers/net/cnxk/cn20k_flow.c                 |   2 +-
 drivers/net/cnxk/cnxk_flow.c                  |  23 +-
 drivers/net/cnxk/cnxk_flow_common.c           |   4 +-
 drivers/net/cnxk/cnxk_rep_flow.c              |  42 +-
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
 drivers/net/ntnic/ntnic_filter/ntnic_filter.c |   1 -
 drivers/net/null/rte_eth_null.c               | 149 ++++-
 drivers/net/qede/qede_filter.c                |  21 -
 drivers/net/sfc/sfc_flow.c                    |  20 -
 drivers/net/sfc/sfc_flow_tunnel.c             |   7 -
 drivers/net/sfc/sfc_mae.c                     |   6 -
 drivers/net/sxe2/sxe2_flow.c                  |  35 -
 drivers/net/txgbe/txgbe_flow.c                | 126 ----
 drivers/net/zxdh/zxdh_flow.c                  |  19 -
 lib/ethdev/rte_flow.c                         | 141 +++-
 lib/ethdev/rte_flow.h                         |   8 +-
 34 files changed, 1002 insertions(+), 630 deletions(-)
 create mode 100644 app/test/test_ethdev_flow_validate.c

-- 
2.53.0

