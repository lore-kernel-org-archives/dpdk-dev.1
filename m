Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6966B606A336
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 18:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mNYJdEhO
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 668F64064A;
	Wed,  2 Dec 2026 19:08:26 +0100 (CET)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by mails.dpdk.org (Postfix) with ESMTPS id 9D954402D5
 for <dev@dpdk.org>; Wed,  2 Dec 2026 19:08:24 +0100 (CET)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b59eb092f9so69784a91.1
 for <dev@dpdk.org>; Wed, 02 Dec 2026 10:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796234903;
 x=1796839703; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DivFkBqlEK/R3TLeBT2ax1oE2yGupqQvjyyBYib3MH0=;
 b=mNYJdEhOaAFmI1ncb7WVN1R++URTtoE4g1igvirLnckbD5ZfFyeFvIfVkY/M3xL3W4
 hCaT8+gDMdf1nj3WlkzmAHxqeU4ZeSnI6afhdtDS0Wq3rkrH8kWFHIpsnoCZDbgPQM8J
 cT8VIb5h6F8ZEZk5ZidYCqYm2/jdw7Wtsy80+o2G23bQZo/dgpQK+PqFLXORnBpYXrnz
 a50vPEk3ZUUIYFZXsYO9QgXvjizugNDl83YL+/J1Fz2BksmeAtvtFEUJTukr+oxlHHr4
 BBCbD04/qjdMfrwo++MvDJ3/+KQ18tMVcAzgS8g3qIOObZtYpTLaP8GXMAvWyxyws9JT
 84EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796234903; x=1796839703;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DivFkBqlEK/R3TLeBT2ax1oE2yGupqQvjyyBYib3MH0=;
 b=GydtjYPxJd/mBmwxeXGk9BdJ4rMiKDlpi5o3nuOLkJTMgdzwXsUncXCh6cF3K1bi2e
 Zz/+FLT3DwZ5Vr27Y7TplGOfWHR1AG9MrxcU/nv2SUiqEHXyQY5wQ5bfqx80t6Ecm9e4
 vd/TlNprcleSLeLmyKYQa0TiH0qG7WtCuMkplNrLIEzNSVBGBcuazdUxYCWmc5ZG/yMI
 nNFEbkqjlMOFl1Ea9y5PGV6g1pPEYcrZPZOs81JyYoRTW02c0GC6HPgieIYZ1ypp0nCa
 kbv87KpnS+Vqwk5xAHseOOJstb0F5HDsF38v36LcKv8G38Etf60NoDmggQNn2hwrbJR6
 nduA==
X-Gm-Message-State: APuU4Z8CUqKPFfL70S0CgiFOI35XAeoUtGW0qoqgzWDzuGRKNlnivbBi
 fnLD7h1cRzjDTpvvQQvHwxEKrK2GCoK+MGhQolfT9ZyB7N92KuMCAabJ0wFzQPhoBlH20x+Au+F
 GgA144nE=
X-Gm-Gg: AZFdTZcPG7lItS3n0F08AmlNvfmDh0+aInHEP8tdmOykS9b2S7wLMQdv6BjgSHyQydP
 xO+QghqyDQy4atHOm57eLAArq9PdmVJzJdf64MI5Hm0zyhz433ONebS3U+AGqbVURKNI2WpXoee
 qMxfysdFRvvcJMPjDLbtzXQBNJ6LCKYeLIF4T30KJcfQ8pZbCxhTDKAcxy5QjjcUVBgs20uBfGn
 rEhNETEzqy1ktTMKcBybq/vWuR59EnfwPJhjCce0QpS/VvNR4kq2FFBIV7anO0krhFUI5XyCHqm
 duLZF3Es5h170Hf8XX6Qy2yJAjgu2uxRQsbDPAkANBdX653OdhA0ZvbmKkyapmehr6MjG1tdn92
 Oc2jzvQlemwHGfY4qKTVjU2594hsTble7nOaA6hcerGpHswwV5Lx+voeVXcZEflWVOsT1NH1T26
 rShd4sJupz/R6j4aeo4JMqZrpjXLVpkEsMaHekxu3V54jN+1WCFEih/5G8QyUaSgVFLrf2Jv+tg
 8qA6TxecH0UaVELtmGR3lENA8bmC/R+Eq+zQTMp5auZw8lnWFPCJPjjZMiDbAibhkQ0vkY/tCGN
 8g4XZWkDb08kWb5rW7nZhKTJyFSJzb9lEfOBgddKZU5oRs2FYC6hXtp7gwK4LFm3wERj
X-Received: by 2002:a17:90b:4a91:b0:3b5:35eb:5ea8 with SMTP id
 98e67ed59e1d1-3b535eb6064mr14820316a91.24.1796234903101; 
 Wed, 02 Dec 2026 10:08:23 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d65000sm214204a91.11.2026.12.02.10.08.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 10:08:22 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>, stable@dpdk.org,
 Thomas Monjalon <thomas@monjalon.net>,
 Andrew Rybchenko <andrew.rybchenko@oktetlabs.ru>,
 Ori Kam <orika@nvidia.com>
Subject: [PATCH v4 1/8] ethdev: reject hairpin queue in add first Rx callback
Date: Wed,  2 Dec 2026 10:07:34 -0800
Message-ID: <20261202180820.4107462-2-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202180820.4107462-1-stephen@networkplumber.org>
References: <20261028141750.310963-1-stephen@networkplumber.org>
 <20261202180820.4107462-1-stephen@networkplumber.org>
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

rte_eth_add_rx_callback() and rte_eth_add_tx_callback() refuse
hairpin queues, but rte_eth_add_first_rx_callback() was missed.
A callback installed on a hairpin queue is never invoked.

Fixes: cf5516696d77 ("ethdev: add hairpin queue")
Cc: stable@dpdk.org

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/ethdev/rte_ethdev.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/ethdev/rte_ethdev.c b/lib/ethdev/rte_ethdev.c
index 13c82a2783..60dc8aa2c8 100644
--- a/lib/ethdev/rte_ethdev.c
+++ b/lib/ethdev/rte_ethdev.c
@@ -6234,6 +6234,11 @@ rte_eth_add_first_rx_callback(uint16_t port_id, uint16_t queue_id,
 		return NULL;
 	}
 
+	if (rte_eth_dev_is_rx_hairpin_queue(&rte_eth_devices[port_id], queue_id)) {
+		rte_errno = EINVAL;
+		return NULL;
+	}
+
 	struct rte_eth_rxtx_callback *cb = rte_zmalloc(NULL, sizeof(*cb), 0);
 
 	if (cb == NULL) {
-- 
2.53.0

