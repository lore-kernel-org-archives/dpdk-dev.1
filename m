Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F70606A339
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 06:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YeyCiCaA
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7B3C64026D;
	Wed,  9 Dec 2026 07:33:04 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id CFA174021E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 07:33:02 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f0213202fdso3735465ad.3
 for <dev@dpdk.org>; Tue, 08 Dec 2026 22:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796797981; x=1797402781; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WZ0/OF+uPiSG/BcMkEPBQBaIEZnivaTU70L5sUA0dIY=;
 b=YeyCiCaAZ4mPHyWZG1iJ4byUhzI/U7wG78nq4M1DCF49lOvjWOBNgU+VbGrwj/d9sx
 gRDXwvaDdLgfuZZo538WTf4WHsDGWkWBUUZxnEUXw+XEUzR4kdTrIYTuYDJN3A4x1LTx
 jjAZYzhkmToL/jxJOHPTBVuotRYYA3rq4ZgKIaXOCGJbD9Tm1zY4L3A2qxt/jHKMkxVw
 0CIt8mFhGDQ7RVY27HZ8cXAs4e+1VaOnRs7NJv1TcKEhtfatZe7CSQvRCG33Mbu82gUu
 LYf3lCMwuu4Db1SAXc9OTWx2Jrq+aAXFP7aFScOGH/TX1xBXXh6ViYQ7bahFxUA1wwGD
 Yi8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796797981; x=1797402781;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WZ0/OF+uPiSG/BcMkEPBQBaIEZnivaTU70L5sUA0dIY=;
 b=VXUta+V0To7RhA0UC5fMGiXx5IwRAuR/ONToTP2jStQn2rOrgn1lqS1VW5OFGwT8wX
 thCXqLKBWk4qKsLENz8Bem8MlXlaQ1IUdXd45BNy/xxQNiGOoDKwXG2XsxZJGYMSBBZP
 dUSEm6WG4uQIfK639dGErHT2NVt5zTJ4oocdXiO0HcucXrkjxnS0wrvOp8Bp3ysrubSa
 82Y7gp48q+7MOnUpsQ7JnSbnvKYgqx3PRA+xCbtRppfrIIBRsV60YKJkBvsIwLoxlsxg
 jN27lbIUNuwWDGcoy4eNlvYOuL99FaLGpsBYUfp+r7qxwY85VDpYra0LYrwPlmMDM8bn
 JWcw==
X-Gm-Message-State: AB4q+uGtNYafLLHAQghP7/3cmVZcBQpNCffWDF/qVo4B/+JWXcp7Zm3S
 D3lM7ZCfQ2LFbQGcz3pOxAh0Iw/yn+TY5Zg9lffjNdu2b4PTdbM69NJ0P9lYzA==
X-Gm-Gg: AZFdTZch6qC3VYAOMjGbhb45tUmyALeO9xA9jeaAqeW++cTjdkUDJ9dHMmKTOsljHSJ
 PtfkX4vfVIdr0Sw2ZkKY6jkjJdZe5kvoEOS4dg3ooFW9dC+2QuXYt2vzeh75ZLgpZVsez1px+5h
 GblvL5BszAzoFZ9iqhhJiuXabHVKi+hPSx2JCcoNDQsAKX9uzUZTvh6m1TjRLr+CIA9A+s1fj5Z
 +HOKi6xXxU4sJqHjYxTg4lPZqTaK5viyGj7sOvkByDyFnlnIFMgxZOheHVw/FE8WNRC/LXFT4Sh
 DIYp6u3AQc6Cv7NXxUGJ+AuAajbJfWEiVcYPKwSDkcdPtN1H5DbzM6AM0RKcsMZAt4Eem9VkGQp
 0/Pj2cQS53AgACbM8sqj4UFMZAuby8xmSyG+UXGM6BOsjVsycgDtn9Wv5eJNLtK91Blv4ud6/rH
 bHZ+XTWTrEV90ZorLiPxTyBmeUqFI9rdyjojAa4xSSxLvfw4ZaRtJ5HOIWoiLmnNktGChoQ0GSz
 ZqxuMshH6qYg26iWs0X4LE6yUZIuVJh5QJ7ecuOY9v//cuGzSW3hyjJkH7B0HWQqcYh+0EV3Ycw
 3nlKC8mj6wYhzMVp6WaKhIKUiwpWAfaznY/h7+UcZi453JppEo3ctF4ulIxoNAk6KxEloN03Ewl
 cggsGDsn/ZpcNIb0dIXgLaJ3svzmMz/LzaH92CJeZEOvqk6BvJFpGXg40FMie
X-Received: by 2002:a17:902:f712:b0:2ed:790:b8f8 with SMTP id
 d9443c01a7336-2f42c348f5bmr18144295ad.2.1796797981110; 
 Tue, 08 Dec 2026 22:33:01 -0800 (PST)
Received: from mr41p01nt-relayp01.apple.com ([207.225.234.147])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c40effbsm8980455ad.72.2026.12.08.22.33.00
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 22:33:00 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v12 0/7] net/af_packet ring and Tx fixes
Date: Tue,  8 Dec 2026 22:32:51 -0800
Message-ID: <20261209063258.56468-1-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208082459.27417-1-scott.k.mitch1@gmail.com>
References: <20261208082459.27417-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes for af_packet ring handling and for a Tx burst that could block,
then a Tx cleanup.

Patches 1-3 and 6 are fixes for stable, and 4 tests them. 5 and 7 are
not for stable.

v12:
* "add Tx checksum offload" is dropped; Tx checksum offload will come
  as a separate series using PACKET_VNET_HDR. (Stephen)
* Datapath Rx drops are reported as ierrors; imissed keeps the kernel
  ring drops. (Stephen)
* Probe reports which ring parameter is invalid, one message per
  parameter, and the af_packet.rst paragraph on frames and blocks is
  reworded. (Stephen)

v11:
* Rx drops frames the kernel truncated (tp_snaplen < tp_len) and counts
  them as missed, with a test; the commit message notes the lower
  maximum MTU for a given frame size and that the host's own outgoing
  GSO packets are dropped too unless ignore_outgoing is set. (Stephen)
* Rings of 2GB or more are rejected at probe, since the mmap() length
  is 32-bit; documented. (Stephen)
* "do not block in Tx when the ring is full" is tagged as a stable fix
  and moved ahead of the Tx cleanup, so it backports on its own; its
  test moved to the cleanup patch. Patches 1-3 and 6 apply to main
  without the rest. (Stephen)
* Datapath Rx drops have their own counter, so the datapath and
  stats_get() don't both update rx_dropped_pkts.
* The Tx checksum commit message no longer claims support for IPv6
  Routing headers, which need the final destination in the
  pseudo-header; features/af_packet.ini marks checksum offload "P"
  (Tx only).
* af_packet.rst examples follow the page size rule for blocksz.

v10:
* Frame size must hold a minimum Ethernet frame after the 66 byte Rx
  offset (minimum 144), so the maximum Rx length can't wrap; documented
  and tested with framesz=64. (Stephen)
* Fixes tags of "fix maximum Rx packet length" corrected. (Stephen)
* "clean up Tx and bulk free mbufs" commit message mentions its tests.
  (Stephen)

v9:
* tp_status helpers cast to (uint32_t __rte_atomic *). (Stephen)
* The invalid ring parameter error prints blocksz, framesz and framecnt
  instead of describing the constraints; af_packet.rst documents them,
  including the 2GB blocksz limit. (Stephen)

v8:
* Split as suggested: the memory ordering and frame address fixes are
  separate stable patches; the test, ring parameter validation and Tx
  cleanup are their own patches. Dropped unrelated changes from the
  fixes (counter types, loop form).
* tp_status uses rte_atomic_load/store_explicit with acquire/release
  instead of fences, as libpcap and memif do. (Stephen)
* New fix: the maximum Rx packet length and MTU used the Tx frame
  offset, so packets up to 34 bytes over the real limit were silently
  truncated.
* Invalid ring parameters are rejected at probe, matching what
  packet_set_ring() rejects, instead of logged as warnings; the hint
  warnings are gone, so configurations the kernel accepts still work.
  (Stephen)
* The Tx kick runs on every burst, so a full ring drains on later
  bursts once the kernel can send again. The ring full test now checks
  this. (Stephen)
* Removed poll() from Tx instead of adding the txpollnotrdy devarg. A
  full ring returns a short count, so Tx no longer blocks. (Stephen)
* Checksums are computed in the ring frame after the copy, so the
  checksum code does not modify the mbuf. Dropped
  rte_net_ip_udptcp_cksum_mbuf() and the tap conversion, and with them
  the dependency on "test/cksum: fix EtherType of IPv6 TCP packet".
  (Stephen, Morten) IPv6 extension headers are supported; packets with
  tunnel offload flags are dropped.
* Tests use ring geometry derived from the page size.

Scott Mitchell (7):
  net/af_packet: fix frame status memory ordering
  net/af_packet: fix frame address with unused block tail
  net/af_packet: fix maximum Rx packet length
  test/af_packet: add frame layout tests
  net/af_packet: reject invalid ring parameters at probe
  net/af_packet: do not block in Tx when the ring is full
  net/af_packet: clean up Tx and bulk free mbufs

 app/test/test_pmd_af_packet.c             | 741 ++++++++++++++++++++++
 doc/guides/nics/af_packet.rst             |  23 +-
 drivers/net/af_packet/rte_eth_af_packet.c | 171 ++---
 3 files changed, 849 insertions(+), 86 deletions(-)

-- 
2.54.0 (Apple Git-157)

