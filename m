Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC0D606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NKSxK2RP
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 6E65940E96;
	Mon, 30 Nov 2026 01:28:40 +0100 (CET)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by mails.dpdk.org (Postfix) with ESMTPS id 9FA3D40E01
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:31 +0100 (CET)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3ae1da332bcso4763047a91.2
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998510;
 x=1796603310; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YONru0/M2B4X9oRtttBznMW4AM9O9tS4NQ+zFkNh7Sg=;
 b=NKSxK2RPkrwOdjbPbvCVEbgDOFpSwFr+wRoChekrmvUnNIc0NwRE5d6csExCMtpUy6
 aIVhwH91Wbu+HsI344FuD/hi6LMo01wnVTb3gDOfDCWJx9kfXnVbJQBliifTmbWDXKNo
 b4lU7NeHxOgPLM6Wpl+3g9huFmoLu2cgtyw5Fi414OzsIuFt1FGBa1wrv2sNS0N5X3J4
 lC2QBL+q38+Gze/mQdHX/s6gwHkHWHdetTWomxh5e881O0qLf4vn8xXzQMsuUilcuD5q
 FbA3ues5NGU13CvKzPr2ObvBHoawO6eabpR5RE7CfFOudBnMxIsmN/GaaWcgZAF8a3o6
 F1Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998510; x=1796603310;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YONru0/M2B4X9oRtttBznMW4AM9O9tS4NQ+zFkNh7Sg=;
 b=eog5LEcGKgLDkmLx4HE77Q/tK8zMsY6axfQsCbq3b6zefylvO2EQ1uQyNTz9E4W+6o
 Yh8reZIHUta6r3G5Z7dxWYm7TLDdEba8SgHTOKzDx4l9cMSt5jXVbci4hOn5lk/rPk43
 l9RUeb7CyjNcGAE3+LKK5M9KgP3Rq5mCbBjt61+1wAv6ufzOPjQIJEQdmW88FQKTJ4xo
 jZy9x3yHgKSziFJR3xMmWojQnRS3V32cZHkyrhr/HARd8dE9h/83Z3tOhiCPQWzO5xVa
 V7+8MvhI4CzNOk2C7ybD4zNyFp3AYXZv0/Hj77HydcoQ5O0p0g6/o3aErmNHebwZeNBm
 FFvw==
X-Gm-Message-State: APuU4Z8fPisPQ5jfPCAKLcv9MLYhVS00t3tsjGzv5rCKQ7E+WIy8lqzW
 8QSAqQWg3mU9c9TcAN7j02fjIj2XUG21KiwHT2VgJ/DC0k8D6nvrKTOHbXP6DqulBB623jEdsGK
 zbQ36kLo=
X-Gm-Gg: AZFdTZdtslxn3ADjwnrQDkow2vYN88Ko01QvBhSiPfpYiNcRY8D3yz6cC/JxWzWGuj7
 2H9TdPRDdAZqjEfVcgjuph62OHpXQ8s7H8a/NzLqaOoVfWDf34Y4NFKx1yH4N7SVWtHQvoasK3/
 O7L1PqmjbJ2gioBJUo5vYzYDD9r5fRf6sg0R5+B+QmFrDiYovKhk7W4807gb1QCzjtfdoy7l6M5
 7+t/8lH/0Ov5BBsngVFfrwKjK6orJMCkDy/agYGC0mRO5Yj1cI6fnEFK3y51DZwn49sZYcK8wpa
 rdXf6p2NWGR9JL+zPVYYho83rBDfSa9/5U3ktl/nj9ngx4gy1QCIpcYcmHXZgFlAquNgQR7rSCV
 bqlUy2u1z/YmkKPp2rbFdLQJSGl6O5IYTuU6Uw/b/Rw82lL+pqmmPQg9b1FjrjPWA3UnCDHxgom
 qL6KoztY2wx9Mz1T9vKMq5IQ2wnwqwyrANeyesb0X0fbo0CSrXsC9ShIcEDXnFjIM5sJkDp9QG/
 IdpJMweU7/yzDLOyaHqe8UBfCXsB/UoChUeCnGMUVWVfcSxd+qcPJgN1D0t2RFERwtUriHkyTsO
 47kzxm1UkUz3N9N8+xtwrP8pd21ixfvcG2/iuYIZK++upkbaSJEeHbu7F7vCFPgKc403
X-Received: by 2002:a17:90b:3c0c:b0:3b5:32db:11b with SMTP id
 98e67ed59e1d1-3b532db04fdmr10717531a91.22.1795998510063; 
 Sun, 29 Nov 2026 16:28:30 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:29 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chas Williams <3chas3@gmail.com>, "Min Hu (Connor)" <humin29@huawei.com>,
 Jingjing Wu <jingjing.wu@intel.com>,
 Bhagyada Modali <bhagyada.modali@amd.com>,
 Raghavendra Ningoji <raghavendra.ningoji@amd.com>,
 Maxime Coquelin <maxime.coquelin@redhat.com>,
 Chenbo Xia <chenbox@nvidia.com>
Subject: [PATCH 34/37] examples: remove unreachable statements
Date: Sun, 29 Nov 2026 16:27:19 -0800
Message-ID: <20261130002752.2342213-35-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130002752.2342213-1-stephen@networkplumber.org>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Clang with -Wunreachable-code-aggressive reports break and return
statements after rte_exit(), which does not return.

Remove them.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 examples/bond/main.c           | 1 -
 examples/l2fwd-jobstats/main.c | 2 --
 examples/l3fwd/main.c          | 4 ----
 examples/ntb/ntb_fwd.c         | 1 -
 examples/vhost/main.c          | 4 +---
 5 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/examples/bond/main.c b/examples/bond/main.c
index 99359cd6fb..1d11a6687d 100644
--- a/examples/bond/main.c
+++ b/examples/bond/main.c
@@ -292,7 +292,6 @@ bond_port_init(void)
 		rte_exit(EXIT_FAILURE,
 				"port %u: promiscuous mode enable failed: %s\n",
 				BOND_PORT, rte_strerror(-retval));
-		return;
 	}
 
 	struct rte_ether_addr addr;
diff --git a/examples/l2fwd-jobstats/main.c b/examples/l2fwd-jobstats/main.c
index f654831897..e6c0cfddc9 100644
--- a/examples/l2fwd-jobstats/main.c
+++ b/examples/l2fwd-jobstats/main.c
@@ -949,8 +949,6 @@ main(int argc, char **argv)
 			rte_exit(EXIT_FAILURE,
 				 "rte_eth_promiscuous_enable:err=%s, port=%u\n",
 				 rte_strerror(-ret), portid);
-			return ret;
-
 		}
 
 		printf("Port %u, MAC address: " RTE_ETHER_ADDR_PRT_FMT "\n\n",
diff --git a/examples/l3fwd/main.c b/examples/l3fwd/main.c
index 5d061a1cf7..f7e6ac7eec 100644
--- a/examples/l3fwd/main.c
+++ b/examples/l3fwd/main.c
@@ -619,8 +619,6 @@ parse_queue_size(const char *queue_size_arg, uint16_t *queue_size, int rx)
 			rte_exit(EXIT_FAILURE, "Invalid rx-queue-size\n");
 		else
 			rte_exit(EXIT_FAILURE, "Invalid tx-queue-size\n");
-
-		return;
 	}
 
 	if (value > UINT16_MAX) {
@@ -630,8 +628,6 @@ parse_queue_size(const char *queue_size_arg, uint16_t *queue_size, int rx)
 		else
 			rte_exit(EXIT_FAILURE, "tx-queue-size %lu > %d\n",
 				value, UINT16_MAX);
-
-		return;
 	}
 
 	*queue_size = value;
diff --git a/examples/ntb/ntb_fwd.c b/examples/ntb/ntb_fwd.c
index a53e8aae24..075ad355f0 100644
--- a/examples/ntb/ntb_fwd.c
+++ b/examples/ntb/ntb_fwd.c
@@ -1081,7 +1081,6 @@ ntb_parse_args(int argc, char **argv)
 			ntb_usage(prgname);
 			rte_exit(EXIT_FAILURE,
 				 "Command line is incomplete or incorrect.\n");
-			break;
 		}
 	}
 }
diff --git a/examples/vhost/main.c b/examples/vhost/main.c
index e7434fd189..b1ad7ac676 100644
--- a/examples/vhost/main.c
+++ b/examples/vhost/main.c
@@ -1431,7 +1431,7 @@ static const struct rte_vhost_device_ops virtio_net_device_ops =
  * This is a thread will wake up after a period to print stats if the user has
  * enabled them.
  */
-static uint32_t
+static __rte_noreturn uint32_t
 print_stats(__rte_unused void *arg)
 {
 	struct vhost_dev *vdev;
@@ -1475,8 +1475,6 @@ print_stats(__rte_unused void *arg)
 
 		fflush(stdout);
 	}
-
-	return 0;
 }
 
 static void
-- 
2.53.0

