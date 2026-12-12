Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40409606A31A
	for <dpdk-dev@archiver.kernel.org>; Sat, 12 Dec 2026 20:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vz/acL6v
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 3C6D4402D6;
	Sat, 12 Dec 2026 21:13:28 +0100 (CET)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 812CD40264
 for <dev@dpdk.org>; Sat, 12 Dec 2026 21:13:26 +0100 (CET)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-38190551625so3093268eec.1
 for <dev@dpdk.org>; Sat, 12 Dec 2026 12:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797106405; x=1797711205; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yAjtfD4Ch19j+5RKxSngz1a+UdijmyARhMskbD8zaaA=;
 b=Vz/acL6v2UL9EpUzDKLl4r06go4UghpYnl88uNGRPHHY4vmVX3Jei17YWQCGbs3HVZ
 zzPTPWR7TlFoQYpo16vI3LQ+nBM6WuK2/LAgukMX/5ozeFsaFBaFuoP/V/vsJHVa3Ksi
 Fxnz/bjk3LzPNOgp9pBbp7siLsayelTaVr1bthZ64U6KXYafdqOT5F8ihAi7Owh25DHu
 FOPL7Kna1AKGYBNXfsggB8PxagCro8yfJ6rDgVn/trtVbi3tkmo6Tw+jrzvwe/Pz1cG/
 WPplv2aAzcQ7LBZTdTCYnbpeRc+AaFrbHZ07iQS6ndBk5sd2Nukg4vtF0s4UyBBOWKiD
 iQUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797106405; x=1797711205;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yAjtfD4Ch19j+5RKxSngz1a+UdijmyARhMskbD8zaaA=;
 b=URuyihosao3/Vl6/qDyteoM3qtpOkktyXaWcbNSVCGu27KAka8no4cG9elw+4Y2DCS
 G5D9dP91I0Wn4tHWyc8XO32gcfxx3z7LMt26P5whBwbMaXldaxmnj2zTRYFkB44VudP0
 Eww9C+0AjAy/9lRHZiHZWMHKtvf3A8031jMggME4pgeTuQk3VUmOQRoUd4TB42uvVh5X
 eHxAFpEtFBZIQNBu9DSw6wijkLIjCRfgjrl9plZhueoURknGcPM1cFsoFyI3nLUBHah8
 BVwv5A/gY187P143boc2ytYcKTC2DcNNKEervPpEe/BiINx/j34UOHQ+sQL88ZZBGIB1
 mvtw==
X-Gm-Message-State: AB4q+uHFB5UmQ8cMHWZbMHsRVxKgwoN/d2Ymz3sWo54PRURqOmHiovK0
 JNqmMONmhN/4DxFhFA80DuJPwn7sSTWw5MFSOZTQ6iQ7U8saTd4xk3VCNP9sDw==
X-Gm-Gg: AZFdTZfjnmADQyszeigqcgpHmT93euNECejPOtwOI9f5FRJIBlAxKTxgWO/YbRg/1gT
 Q/AdGVLoH9zGAr6AWRK1oyCwKs2Z9J2gZi7PW7/y8RsH76+5kYgEwb279mMD3NYrM5fT/AJkV+l
 XXznAgf/H9MWQ9nLhzU1W/ZbLbzm3H4MfSnMWhtLtJSkZTarRVDDX7SjqwEWSnDI9kic03p4TZj
 4OA6BxYfHcXTi49Ab3eFiNlfg1HGE6WTR0RmK7EzY2K3rCJKhdQUcBkfvwkdiFa7ZGkRRTR/R13
 UZQo8qgIZCPEk5ElWF0z5jpx/8KP69CLU/sG3xZ0s+/q0DhaUY1vLCY5YtbQvxWU4EwbivuT7rU
 hiT0V3gGO5CjmfvcAl6gR0MoMtfYSX4csA94vFNMxgSigkKHpBFD4783+bs9iw+kqqpPhtYtpLI
 FpMhkgv6Kgn6n8hCGgz3B9XNelQluK5Jng1qrYFzUIE/Ou18t1985gyALXZA9sgAbyziBIzEieL
 JqoLr+mMMAdPScMz5sNjseiYv6xpclVO5WGJPAFvBHYORS4W3F/G9IpytM63pFPfz9/36lIZe6g
 6SdU+JSCn6esUdyclRGyc0FeFijLenXemajA4G9nh21gaJ08GELSCMRXp29zraPAPQLi5DG+g1G
 cj1zXvpcp5H7l8nfIisDqTNjD6ntmzK86
X-Received: by 2002:a05:7300:80c7:b0:387:2fe5:907b with SMTP id
 5a478bee46e88-389f6411f3dmr3028105eec.21.1797106404644; 
 Sat, 12 Dec 2026 12:13:24 -0800 (PST)
Received: from mac.com ([136.24.82.250]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76d7677sm19422400eec.18.2026.12.12.12.13.23
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 12 Dec 2026 12:13:24 -0800 (PST)
From: Scott Mitchell <scott.k.mitch1@gmail.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, Scott Mitchell <scott.k.mitch1@gmail.com>
Subject: [PATCH v6 0/3] net/af_packet: add io_uring Tx acceleration
Date: Sat, 12 Dec 2026 12:13:19 -0800
Message-ID: <20261212201322.73848-1-scott.k.mitch1@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204160714.25381-1-scott.k.mitch1@gmail.com>
References: <20261204160714.25381-1-scott.k.mitch1@gmail.com>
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

Kick the af_packet Tx ring through an io_uring SQPOLL thread instead of
sendto(), so the kernel's Tx processing runs on a kernel thread rather
than the PMD lcore. Patch 1 adds common liburing detection, patch 2 uses
it in af_packet, and patch 3 adds tests.

v6:
* tx_io_uring_enabled=1 alone is a complete configuration: one unpinned
  SQPOLL thread per port. tx_io_uring_threads defaults to 1 (was 0, one
  per queue, which is still accepted) and tx_io_uring_q_cpu stays
  optional. (Stephen)
* tx_io_uring_sq_thread_idle is removed; the idle time is 500 ms.
  (Stephen)
* Rebased on next-net; the af_packet series it depended on is applied,
  so there is no Depends-on.

v5:
* tx_io_uring_sq_size is removed; the SQ has a fixed size of 1024, since
  a kick only tells the kernel to scan the ring. (Stephen)
* Rebased on v10 of "net/af_packet fixes and Tx features".

v4:
* Tests are split into their own patch and check only what the driver
  does; they no longer look at /proc for SQPOLL threads or fds. (Stephen)
* Queue q % tx_io_uring_threads leads each shared SQPOLL thread; the
  shared ring array and its allocation are gone. (Stephen)
* ATTACH_WQ failure, and io_uring devargs the port can't honor, fail
  probe. (Stephen)
* Failed kicks are counted as Tx errors. (Stephen)
* tx_io_uring_wq_num is renamed tx_io_uring_threads. (Stephen)
* IORING_SETUP_SINGLE_ISSUER is dropped; the SQ size is kept in the
  queue; the io_uring members follow the Tx stats; tx_io_uring_q_cpu
  values are no longer on the stack; parameter logs are DEBUG and only
  when enabled. (Stephen)
* io_uring_unregister_files() stays before io_uring_queue_exit(): ring
  exit is asynchronous, so the sockets would outlive close and their
  fanout group would block the next port on the interface.
* Docs: SQPOLL CPU cost, XPS, Tx error counting; liburing is listed
  with the optional libraries. (Stephen)
* The throughput claim is dropped from the commit message. (Stephen)
* The subjects keep "io_uring", so check-git-log warns about the
  underscore.

v3 and earlier: see the v5 cover letter.

Scott Mitchell (3):
  config: detect liburing
  net/af_packet: add io_uring Tx acceleration
  test/af_packet: add io_uring Tx tests

 app/test/test_pmd_af_packet.c             | 354 ++++++++++++++++++++++
 config/meson.build                        |   6 +
 doc/guides/linux_gsg/sys_reqs.rst         |   2 +
 doc/guides/nics/af_packet.rst             |  26 +-
 doc/guides/rel_notes/release_27_03.rst    |   1 +
 drivers/net/af_packet/meson.build         |   5 +
 drivers/net/af_packet/rte_eth_af_packet.c | 282 ++++++++++++++++-
 7 files changed, 663 insertions(+), 13 deletions(-)

-- 
2.54.0 (Apple Git-157)

