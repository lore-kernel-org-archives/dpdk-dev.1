Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C39C606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue,  8 Dec 2026 08:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uylusVWG
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 17BEC40EE4;
	Tue,  8 Dec 2026 09:25:08 +0100 (CET)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com
 [74.125.82.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 4FD8E40ED4
 for <dev@dpdk.org>; Tue,  8 Dec 2026 09:25:07 +0100 (CET)
Received: by mail-dy1-f171.google.com with SMTP id
 5a478bee46e88-3874cf7625cso5426317eec.0
 for <dev@dpdk.org>; Tue, 08 Dec 2026 00:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796718306; x=1797323106; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hoFJJyYJNORotPld6zATkOMsKCF4nVxxjWrB7tg4PTk=;
 b=uylusVWG8H4OJyYr7Q8oXA7WoADVv65txArGsxO9FsMBaWDmR3tW8R77CgZQBJHf+Y
 ebhHtFDpCb92AnbnbPIATK2wXxQkE/MLdAqe9Z+h+HolwEacJPSC8QhwXljJDKuxFkGb
 e3jM7Kw/2Sfhr85QLjaYBxdkh0i2WtAnhbfnrbtkb4mspAahFCmZJjbUuPPKn+EHskuK
 FuZ5+UjKQFEHiwwxiJStpS7theX5LJ7/YrkhcoaIN6hBCS3v6uJecHP5LY1xdGsv7jeP
 7k26gdEG0AGRl6XssZMuJeZVzMSDXkYvIH7huTmO0qsGtRh48W08Sht+ckCGOZhKl3vf
 wkGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796718306; x=1797323106;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hoFJJyYJNORotPld6zATkOMsKCF4nVxxjWrB7tg4PTk=;
 b=ApPrOFoTRAj5sQHLPP6FosJ05wcq7daHV0IXHZ4I9PYaIaCPhP3WmfzlkogOGSD6L4
 I02Oxw6sQAUSFX4VfxP1ioKtwYoETC5sj8BRCRijJNxPXkmjyUA3KgYyOfhoZz8F6Kvx
 wAGNO7XFi+OI21CdxjsyhIoHSedvcYk2d9WtKiA3gs+EvuB+d1XoEEtFQaU6zuNvZ8qc
 hSKr6EhoNffXIfqF6r2CyA0CDQrdqI+M2R6a9doNTaPeaHQFbxuebTs5biTtnBM3w8yO
 z+5XRSKg7rhfQOxJswLnUdLCm5RsZF7maRF1g4vLc0w01Anyfmjzj7+Svuy8T4q6wypP
 BILQ==
X-Gm-Message-State: AB4q+uFsp8gFrKBGgckxSVKextMgQq4w88pKRDpap6i0jtKW0M3NSUrU
 tird3Eq3P6DKZMM2+U+GAq9fLFqacGs295GzlOX7Ra6EGfoK+2UlFq++Y4QtxQ==
X-Gm-Gg: AZFdTZd4FQ5AYqXwJCFUdd76JUxzYxWS/n8dqtkw7jm6eF/6H/lboeJadwnSzckR9c0
 OotS2GC6TBwaxUtjHtyw10QhpJzAk+sO6shH9UW83ZOEPRqKH7Zn1sUFJgsfoJKbJdDFlgwE2A6
 J7dji2kd1FOj9sNknbJOxaq3uzdIcEAuXzr2wrLqOtlOuo6JSzz9QQ1xh7Y6tjyz1XTklHPK0G8
 CAHJeEeRinAB3u4WuVCpahc5eph0ckcOWj8VOni3PKDY1xFzpFGU2hz8ycZeRgc27VhKWsheRBd
 dGIAOOsgkVNTsm3F8CyHY9/jd7hC1yMrZu943XnVmMHTce3WQJ7UT3Uq43Coo196wwU5c8zrl61
 zv6xEB4Y6uLxkcP/KcAsrgmMRZ91fs5v7z9TCfzh1Tc1+VjODVH2yjbG2k6UVNAPXdR5poVpk80
 aQz6GPFrbweU/gQrHm6dp46AQ6ao7ATrg6+UDspq2SqS8xcLF35oHWqDMMtGDfdDp76P1W9WCMa
 rMAtOcMwt+sAYelePUrkbQX+FWW8qbIJgUToi0Jk9P0FqHqdyGRHaTCmuuAemChHxTxMpfMgEWr
 Y0Bwso7yOLRjMTnCZdIUmWJWFRT15hKOaxoxDYVstn7G2x5hXQWDtyMqvSN/jgjyZXJK4UgmC66
 OOXbqLTG0pcP4Qqh9xKTgCYz6+dCj2Tj0KPr6braTY5WnejsDlh6k
X-Received: by 2002:a05:7301:4185:b0:386:b2ac:1f17 with SMTP id
 5a478bee46e88-3875212bab3mr17646040eec.7.1796718305473; 
 Tue, 08 Dec 2026 00:25:05 -0800 (PST)
Received: from mac.com ([136.24.82.250]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218c6a6sm51371395eec.5.2026.12.08.00.25.02
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 00:25:05 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v11 0/8] net/af_packet fixes and Tx features
Date: Tue,  8 Dec 2026 00:24:51 -0800
Message-ID: <20261208082459.27417-1-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204160128.17277-1-scott.k.mitch1@gmail.com>
References: <20261204160128.17277-1-scott.k.mitch1@gmail.com>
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
then a Tx cleanup and software checksum offload.

Patches 1-3 and 6 are fixes for stable, and 4 tests them. 5, 7 and 8
are not for stable.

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

Scott Mitchell (8):
  net/af_packet: fix frame status memory ordering
  net/af_packet: fix frame address with unused block tail
  net/af_packet: fix maximum Rx packet length
  test/af_packet: add frame layout tests
  net/af_packet: reject invalid ring parameters at probe
  net/af_packet: do not block in Tx when the ring is full
  net/af_packet: clean up Tx and bulk free mbufs
  net/af_packet: add Tx checksum offload

 app/test/test_pmd_af_packet.c             | 1071 +++++++++++++++++++++
 doc/guides/nics/af_packet.rst             |   18 +-
 doc/guides/nics/features/af_packet.ini    |    2 +
 doc/guides/rel_notes/release_27_03.rst    |    4 +
 drivers/net/af_packet/rte_eth_af_packet.c |  264 +++--
 5 files changed, 1275 insertions(+), 84 deletions(-)

-- 
2.54.0 (Apple Git-157)

