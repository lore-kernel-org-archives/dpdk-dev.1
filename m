Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4D8606A322
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 18:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ScynHFnh
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id CD117402D5;
	Wed,  2 Dec 2026 19:55:41 +0100 (CET)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 1D591402D1
 for <dev@dpdk.org>; Wed,  2 Dec 2026 19:55:40 +0100 (CET)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-38644aedba1so22615840eec.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 10:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796237738; x=1796842538; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NDDk23SQnq6DHCmikDdcm35MOkwx4GfAMxnEbL8kBPY=;
 b=ScynHFnh5y5aH2nVJlh9HTkYCRb6zdUWdyTrS574uODCkFFOPhYJHy5AGNv2Het2RL
 Gd98Qi5kt7ya3Zc/dUd0tkAae/FV9o7EA48wxS5si1hKDp8LXElBTEf1wS/1Irqg0xht
 OVGJrzXHaZH8qxbn98enEeYJH91BRXo613ajY+JFn4m/siiNUaeBo8JPPkn4CRl2QQBj
 lNTZCK+9x0qjzuOQWK5puIvLOXwVo4OraY39PUBCa9T5HaSK6Z+/QZwSPOw1/4oqCtVf
 Olc7Vm1yfZKBJ2Zv8ocvRHh6RMu9Z6L4drxj6NPtjvzW6/k9//B+OzyQIXGuaUp34UsV
 M2Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796237738; x=1796842538;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NDDk23SQnq6DHCmikDdcm35MOkwx4GfAMxnEbL8kBPY=;
 b=dgK1SzRzCaJSfav5ko9Tidn95/vL34tiiphBY1uENkTg2gc3GWg/UHS/fD258OOcig
 XE+YjfiPfACmVL8AK+VqGCDml5N55rqag9LPFEoVsF+ifcnhCozrqKihCIKqqWJ/DWi/
 N63ah2Wjvj7lkS0UFVispBP/GfqxEu+NZ04NLVWGTPs2ONSxmrdkibNRqoboziHfRXLz
 3FlIjzFVKlBmDAmPDH4xO2ancCvgK4fqB9O1bhVbEk9XD1pdVYoBalc82rnzGnVxyEkW
 jviEb0jn6K5h2lL/U7qPNV6s5MG8AsKuq841IFDwI15yIWjKumueRJZTodxPwhwaQtqx
 44cA==
X-Gm-Message-State: APuU4Z8m8OW96A5BDem8EUhLNowAyTZq35n3GBQicU1tku3apnssNjBM
 +CyLXTtwthfk1jzrIWD878pLBzmlfIx5I/IbxPutTCmNAD9k/Pbt3GtOLt1iwA==
X-Gm-Gg: AZFdTZcFHz6B1ZB0vEq4JtoSFbS7NA52v2YO649zTAaWI21mamDc6j/NLMbzvi7xFta
 +qo/ZE19gaAj90VR8V9DUIFKO6zGo8d1TudXv6/qUT8kMa4EHIFoVJ4cDsQvdNFB+5yEgpTHTOO
 MbFgPbiiKs9ZRUr+vXqWFGyM9kF9dQXqKRLP+iUBli/QGihIDaA+gnvOpVKMq0jJnrWu+pLGykT
 ip8ASje0bZlKJoAokmxqZuEmezAm3NiSryFKaykW2jo08JWqEYTclhYkidueR5J9nx39MaS+cX1
 O03xXYa53bSVu66OS9AwfGKbAPjNGbqN+dBLCj2StamhhyfK5Dyg0WF8xtGxeJ64N5FkLWTmRqQ
 DuHibWPJUpHn76ilPnNHfrLO6COBJ7UFA/slrg3uKPxY2kJILE9C6buhesEpEsiwbsl0M/FF8QF
 A53kokqwfeISd5lp9JONXhgFfLLQaisT48Zhm5v7s/oMhRUmKWe9Vt03H2m57cvUHv2+Cyd7Xdu
 AYuapmmvluGS5/DGv4NU6/uX++0JIB8nntUyqbd0S+iJPuhxs5XUpargSY6wwzAI5fzTYZojQbW
 bNu+HtnCQfmZJyOpwSUde6dBesVDNCneLsDw1/DfsVL8DLXWhLj6piiVWzXXY14rtKYNg5eV+g=
 =
X-Received: by 2002:a05:7300:601e:b0:376:6aea:ab with SMTP id
 5a478bee46e88-3856c5b58e2mr42289492eec.3.1796237738273; 
 Wed, 02 Dec 2026 10:55:38 -0800 (PST)
Received: from mr55p01nt-relayp01.apple.com ([17.199.97.123])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386992b404bsm103172414eec.1.2026.12.02.10.55.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 10:55:37 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v3 0/2] net/af_packet: add io_uring Tx acceleration
Date: Wed,  2 Dec 2026 10:54:18 -0800
Message-ID: <20261202185420.17858-1-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201223626.97745-1-scott.k.mitch1@gmail.com>
References: <20261201223626.97745-1-scott.k.mitch1@gmail.com>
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

Kick the af_packet Tx ring through an io_uring SQPOLL thread instead of
sendto(), so the kernel's Tx processing runs on a kernel thread rather
than the PMD lcore. Patch 1 adds common liburing detection, patch 2 uses
it in af_packet.

Depends-on: series-40243 ("net/af_packet fixes and Tx features")

v3:
* No longer an RFC: io_uring stays in af_packet. (Stephen)
* New patch 1/2 detects liburing (>= 2.4) in config/meson.build and sets
  RTE_HAS_LIBURING. (Stephen)
* Probe fails if tx_io_uring_enabled is set and io_uring can't be set
  up, instead of falling back to sendto(). (Stephen)
* io_uring devargs are passed in one struct; __rte_unused replaces
  RTE_SET_USED(); shared_uring_rings needs no #ifdef; shorter logs.
  (Stephen)
* A kick that finds the submission queue full falls back to sendto()
  instead of being dropped.
* Probe fails if the kernel lacks IORING_OP_SEND (Linux 5.6), and
  IOSQE_CQE_SKIP_SUCCESS is used only where supported (5.17); before,
  every kick failed on older kernels and Tx stalled.
* The kick runs on every non-empty burst; sendto() error accounting is
  unchanged.
* Docs: tx_io_uring_q_cpu indexing with tx_io_uring_wq_num,
  sq_thread_idle=0, and Tx queue selection by the SQPOLL thread CPU.
* Tests skip when io_uring SQPOLL is unavailable, check that the SQPOLL
  thread exists, wait long enough for it to sleep at HZ=100, and require
  stable thread counts; a new test checks that probe fails cleanly.

Scott Mitchell (2):
  config: detect liburing
  net/af_packet: add iouring Tx acceleration

 app/test/test_pmd_af_packet.c             | 391 ++++++++++++++++++++++
 config/meson.build                        |   6 +
 doc/guides/nics/af_packet.rst             |  24 ++
 doc/guides/rel_notes/release_27_03.rst    |   1 +
 drivers/net/af_packet/meson.build         |   7 +
 drivers/net/af_packet/rte_eth_af_packet.c | 327 +++++++++++++++++-
 6 files changed, 752 insertions(+), 4 deletions(-)

-- 
2.54.0 (Apple Git-157)

