Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238F2606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f+ukoH6E
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 037D540E32;
	Mon, 30 Nov 2026 22:52:46 +0100 (CET)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by mails.dpdk.org (Postfix) with ESMTPS id 1533A40A89
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:28 +0100 (CET)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so5211968b3a.1
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075546;
 x=1796680346; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WD9zPpQbik1eZ9i2xSADjvO70GnCLGItuKieA6LCcME=;
 b=f+ukoH6EE05r8I3NTsg7bVVLr0FTMb1wFy/3rm/3ROohQTN4mUclVxU2DfbUxyC85n
 2Nbwal/KqfEQkiD5zzXuI5XHd6Mw/xMSsFhLxm1ArEjpPx0gSkC5nxSu/bND711T90Br
 xH72ByASKtEbwg0K0d5PzkfOSoD8IdARqV15a4AR6z0niF+5LjoGU631YmXi4jVjQpbc
 XT0B7Ts6iOrQ6NwqnxzfBb7W6+M2X7gKmJeczuFhBLfbrizBONCymP7bONzYclxSYI9t
 /z+Q/6gbsNZ9Yw5uMd2ZjTLAv5qnVj9C62TB3kxxiBKxjWdh49jywCgDhojgIcibtcij
 vSlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075546; x=1796680346;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WD9zPpQbik1eZ9i2xSADjvO70GnCLGItuKieA6LCcME=;
 b=dO4YFWpMUKQen0zTaYczhGvZdAzrY1WtYe6qBlMb+UuNr0GZXfgsha/Z6B6Lu+ylMW
 9ZvzWLhgWn6ORy8Vbz8JqtOZq+YDcR44+z6FHC4bQDzWFlhRfjnS75et4LUadUv9I2RI
 dbvQv59HXfCvbnBoumZFk1+Z/EPduK4bRYjSZ0n+LCqPX2iQWZ4XlVAnUzQNhCW1yPBd
 oZhCPa5kJQfRgnsUI7kyFP4PK4PF47wkW3JZ94RnIFQjo6ZmXl78rfg706dvVbHg41jE
 SWcGnZOnoTR1yCyTpqpp3TBxRBe1/gxCts5qVeCCyWXtyu4t+EejET1NMaQ4om+bZuj8
 PAnQ==
X-Gm-Message-State: APuU4Z9Sk84Gw/9qZL1+QLYt7ouIQbghrOrIBq139WQJvl+HuRjOYY3l
 exixeWgznwf1Lul/yPIBhQCrmrk+wL6VWXqNA/fAQeOWvupguKTismE7u37q1ggdij6ZQkUsGwn
 J5j/gWi0=
X-Gm-Gg: AZFdTZdQCTTYMPvE8ThUSEOu3Fil27ZTAvW4L7Ui9dKeiB67kA7hSYlh1wk+mXHvyQ+
 zQpvf+1NdV9lSsEOaIxo7t0i41M70IrOTxmi86euXavpjUtD++GY76JUyZ44VkKWZEJCg/u0n9F
 fPGeNzKuq0+BliuDZl0Psw5Hkccj77NXa9an78dXnPPMuw7p2J/GzoHTWkaNNxbvNGxxUjMtQ7C
 gYj1dCLM7V9fyJ0EmbCFl9aiA3BZtcW6YSLisGvxzifUr4a825EqGwPxqyOvUlWAkYHinDQGRfh
 Zjh6+DvEMHB//dTfgq7LYMjc+DiIsICRxcNmfGCsZpj2YL2WP4dAb8g5WKkRgWM/ELxP2t36ghP
 456Nvr3hP88ioNwKaa5nPr9xB15Zx3VyJ7F6IoefwPc1MVeNVofJoI+v2gBV3hG4lBzDPyi0Bu3
 r/MLSWrXG4J2VRJ2llzzGyOCWzh77d3mPTNZ+OO4t9HGOpDY4BDYdymuhAubJB6N6XApWstvrDK
 KzXb4mXigF+kjXpdU8gjp5Legh3iQimEoMMhSmShU0HU3154gzK2Un+EX3ElUf35VezD5tyuPxe
 /1oD9q+8tiPYN7EQtR0Qnr5DCmxY82YZ5XuFsuNmuHEyJSF868MbzVelPbRJc0NlCx2T
X-Received: by 2002:a05:6a00:bb8b:b0:88d:4b30:1c11 with SMTP id
 d2e1a72fcca58-8c8792b6807mr31667761b3a.6.1796075546468; 
 Mon, 30 Nov 2026 13:52:26 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:26 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v2 32/38] lib: mark never returning thread functions
Date: Mon, 30 Nov 2026 13:49:38 -0800
Message-ID: <20261130215203.886245-33-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130215203.886245-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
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

rxa_intr_thread() and vhost_user_client_reconnect() loop forever,
so the return after the loop can never be reached and clang
reports it with -Wunreachable-code-aggressive.

Removing the return is not enough: GCC does not notice that the
loop never exits and warns that a non void function has no return
statement. Mark both functions __rte_noreturn instead, which is
what they are, and drop the dead return.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Acked-by: Bruce Richardson <bruce.richardson@intel.com>
---
 lib/eventdev/rte_event_eth_rx_adapter.c | 4 +---
 lib/vhost/socket.c                      | 4 +---
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/lib/eventdev/rte_event_eth_rx_adapter.c b/lib/eventdev/rte_event_eth_rx_adapter.c
index 26c0a26db1..ba264d0ba0 100644
--- a/lib/eventdev/rte_event_eth_rx_adapter.c
+++ b/lib/eventdev/rte_event_eth_rx_adapter.c
@@ -1163,7 +1163,7 @@ rxa_intr_ring_del_entries(struct event_eth_rx_adapter *rx_adapter,
  * These events are picked up by rxa_intr_ring_dequeue() which is invoked from
  * the adapter service function.
  */
-static uint32_t
+static __rte_noreturn uint32_t
 rxa_intr_thread(void *arg)
 {
 	struct event_eth_rx_adapter *rx_adapter = arg;
@@ -1181,8 +1181,6 @@ rxa_intr_thread(void *arg)
 					epoll_events[i].epdata.data);
 		}
 	}
-
-	return 0;
 }
 
 /* Dequeue <port, q> from interrupt ring and enqueue received
diff --git a/lib/vhost/socket.c b/lib/vhost/socket.c
index 2d3fe1fd53..dd32bb69e2 100644
--- a/lib/vhost/socket.c
+++ b/lib/vhost/socket.c
@@ -446,7 +446,7 @@ vhost_user_connect_nonblock(char *path, int fd, struct sockaddr *un, size_t sz)
 	return 0;
 }
 
-static uint32_t
+static __rte_noreturn uint32_t
 vhost_user_client_reconnect(void *arg __rte_unused)
 {
 	int ret;
@@ -486,8 +486,6 @@ vhost_user_client_reconnect(void *arg __rte_unused)
 		pthread_mutex_unlock(&reconn_list.mutex);
 		sleep(1);
 	}
-
-	return 0;
 }
 
 static int
-- 
2.53.0

