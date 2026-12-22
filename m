Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F4D606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 21:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MXnk9fc+
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C75BB4022E;
	Tue, 22 Dec 2026 22:32:11 +0100 (CET)
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com
 [IPv6:2607:f8b0:4864:20::430])
 by mails.dpdk.org (Postfix) with ESMTPS id 2D3CF401DF
 for <dev@dpdk.org>; Tue, 22 Dec 2026 22:32:10 +0100 (CET)
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8c4cc85a315so745802b3a.0
 for <dev@dpdk.org>; Tue, 22 Dec 2026 13:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797975128;
 x=1798579928; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GLLQ+UjK3p+3ZONgYaj+9ap/3L66qUGaqxQ14M8D4iE=;
 b=MXnk9fc+PjAYpZvKdDYpU8JBE95x/LC1Y2YCKINCeobC2aGuwkBFBq+g4tAdQBpzwx
 QmJdvmdVmxTlMGPWZjxCfj4Max5OV+WjvSAiEO3JJKU+xaBHWVXYBMW5ElAPybxUacLo
 sJvZ5PCqp2h4PV2OH7gwFUGM5txS178UDBpLrickfIRGSyU2JRfce5iXxuuIyioPvmyh
 ViiA7zQ++4Ebza3UcpH8tqahNqJzi1D30e7d+iK8Mip24cXUjaSNYdIEwXY4AR/Bc8yW
 Vfxfqx7cdrz8AOVtpN42mHjcUTO0HB082ALxfvZ4IkEasN7BaTekp3qpuOjs9t54nfVi
 4n0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797975128; x=1798579928;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GLLQ+UjK3p+3ZONgYaj+9ap/3L66qUGaqxQ14M8D4iE=;
 b=GbiwSlCrdvOKVXa211sjIrGjbN1+CBEN9DkSfkuS0etUa4kJNvUYRsvYLSCbPuQAez
 nJRLrq4OIL5WGtaLBo9lAepb13yGKz6JXKXGDO6YACm2nbW4yZfRKqehcKYb2a46bfE1
 TkpsojyWZTrKv4EtUj78GaLLPeTcpWhXQNziijl+vgvSNhZ59GdDnolw55xKCoGxnFPc
 XLUsI2cD/irD1iWaGXYdc2HiMWcM7SEoUPegKvkoUn46+RMjDG4jRAEikDkLGhJNa/CE
 7Bf7/1grX5t1NK5bEm4VrE8P23KZ8a08nDEYCjM4Ict/qvRUu5ycyCCciUGvUWsNsNka
 A8lg==
X-Gm-Message-State: AB4q+uE3OLjXvPNSOJaux8hybNA23rVkqHV6zbYRSe5ytSXRBrb4idA2
 Av2J06P8WVPMulCxC3t6L8rm8iSekYFDEsopex/Aj8GgZe3PMMJv0jrcgRuARhSiRKVcK5yT/ba
 TRTVS+nc=
X-Gm-Gg: AZFdTZfu65eDl1BGpqFYcUCPtDh/dfPFdS1swvGZ/036hUFHwCKoX+akS7BACLY06we
 CTSHCVNi1g4A0O9V4kPXOEXgYjnw/ZNd6V7P8Mk3bnyBqJRva7RefuqXEzt78dI8fzLodSGJeZb
 rc04NBRsNXCGpk43ZOeqwwB06GN34A62oJQJzW0hUvZeZZk0WHrf0e3EqmisCxMs2TwJHwdK0b2
 9dXJCqb9xkbBYSrr09xjFQEBL8muwlJDNFBdx7RPkmtux9s16SK7rWc8mJgqPU6NjHcaSVNVCoG
 2X5z6GJd1u2sdpwTGuwN76KCzbrKb1DzX91Upda9MLLa+OCIYgSfJhJGo8OEbqddItCwaXSbOYT
 tNsI2unDfMZGG+gLCP0ppkfjtHYMT+r0Gq9LelX3TuZypnOkmWD42ZWocgINGGVwQ8O7wV8OCOg
 4Mk+mOXufzU3qskuIwcMWoMeiLmX+7eAvegaemugCh4i0/D/H9/2xEpOWD/tURbmN1Z/ED2/wnw
 mWREj8DwIgQGoSP8S3eR8zO8JJu/ftYSogGn8gMRQ7NEhVDUBl0/gWTgf/K9YXmGAIyIVNBS3Ao
 4PLgIJcPI+BZ4eI2Z9ayWqZ6MYp3lw4I/KhdW/jS8ZeUrN6s46KFKQ9pHIv7+WNG3xY+r5cl/pG
 ZitxuFoqZJBNulw==
X-Received: by 2002:a05:6a00:218c:b0:882:e3a6:27c9 with SMTP id
 d2e1a72fcca58-8f274e02b3amr2992086b3a.30.1797975128464; 
 Tue, 22 Dec 2026 13:32:08 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24625346fsm9274278b3a.27.2026.12.22.13.32.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 13:32:08 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Ferruh Yigit <ferruh.yigit@amd.com>, Raslan Darawsheh <rasland@nvidia.com>,
 Thomas Monjalon <thomas@monjalon.net>
Subject: [PATCH] net/tap: fix device count underflow for TUN ports
Date: Tue, 22 Dec 2026 13:32:06 -0800
Message-ID: <20261222213206.832575-1-stephen@networkplumber.org>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With a TUN port and a TAP port open, closing the TUN port unregisters
the TAP port's IPC handler while that port is still in use. Closing a
TUN port alone drives the device count negative, so a later TAP probe
skips registering its handler and secondary processes can no longer
sync queues.

tap_devices_count tracks how many ports need the IPC handler, and only
the TAP probe paths increment it and register the handler. The TUN
probe paths do neither. tap_dev_close() does not distinguish the two:
it decrements for every port and unregisters when the count reaches
one, so a TUN close consumes a TAP port's reference.

Only adjust the count and unregister the handler when closing a TAP
port, matching what probe registered. Both the primary and secondary
close paths need this; they unregister different handlers but share
the counter.

Fixes: c9aa56edec8e ("net/tap: access primary process queues from secondary")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 drivers/net/tap/rte_eth_tap.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/net/tap/rte_eth_tap.c b/drivers/net/tap/rte_eth_tap.c
index 01f9942cb7..998f1c78ed 100644
--- a/drivers/net/tap/rte_eth_tap.c
+++ b/drivers/net/tap/rte_eth_tap.c
@@ -1111,9 +1111,12 @@ tap_dev_close(struct rte_eth_dev *dev)
 	if (rte_eal_process_type() != RTE_PROC_PRIMARY) {
 		free(dev->process_private);
 		dev->process_private = NULL;
-		if (tap_devices_count == 1)
-			rte_mp_action_unregister(TAP_MP_REQ_START_RXTX);
-		tap_devices_count--;
+		/* Only TAP ports are counted and register an IPC handler */
+		if (internals->type == ETH_TUNTAP_TYPE_TAP) {
+			if (tap_devices_count == 1)
+				rte_mp_action_unregister(TAP_MP_REQ_START_RXTX);
+			tap_devices_count--;
+		}
 		return 0;
 	}
 
@@ -1180,9 +1183,12 @@ tap_dev_close(struct rte_eth_dev *dev)
 	free(dev->process_private);
 	dev->process_private = NULL;
 
-	if (tap_devices_count == 1)
-		rte_mp_action_unregister(TAP_MP_KEY);
-	tap_devices_count--;
+	/* Only TAP ports are counted and register an IPC handler */
+	if (internals->type == ETH_TUNTAP_TYPE_TAP) {
+		if (tap_devices_count == 1)
+			rte_mp_action_unregister(TAP_MP_KEY);
+		tap_devices_count--;
+	}
 	/*
 	 * Since TUN device has no more opened file descriptors
 	 * it will be removed from kernel
-- 
2.53.0

