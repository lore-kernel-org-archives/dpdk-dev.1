Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE50B606A31D
	for <dpdk-dev@archiver.kernel.org>; Mon, 14 Dec 2026 13:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U1sZUmYL
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 60DF5401D1;
	Mon, 14 Dec 2026 14:52:44 +0100 (CET)
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com
 [209.85.216.46])
 by mails.dpdk.org (Postfix) with ESMTPS id 07EBC40679
 for <dev@dpdk.org>; Mon, 14 Dec 2026 07:22:05 +0100 (CET)
Received: by mail-pj1-f46.google.com with SMTP id
 98e67ed59e1d1-3b83df6b9baso1309837a91.3
 for <dev@dpdk.org>; Sun, 13 Dec 2026 22:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797229323; x=1797834123; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5IGF0sZDcXkotbI2EG4IFOYQp+bmVHTZKn4iPmz0Cnw=;
 b=U1sZUmYLYc96c5FvFHE1r/cswbRLUVLjsFaKUOfC1VlK9T476t1yDWsogD7UtaIRXb
 ml0oDTthDPkV8Fwx/LTNHu/XH/poPIGg92/jmDagtjOMuZ5aHuQGS+6ex9RgOE3thO8D
 L23orQf+Qrj9Ml0myCen+mEG74kLq4I6KGjbIUPLg/0Fxo9DUQU602geugqmsZUuYTaQ
 48RbCV2Ix/9H1SKcaV3bCbGPPOr9KJQ8K6QFx7fSTWGJXSKxMiSc1GmGID+rDn55JQfA
 uF0Q4KC/aHBxYJOIcS1sbW7qk4D6B+/Vx/UcolDxoIh19jCc8V9NNJg0vG0g8+EmNq0E
 xH/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229323; x=1797834123;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5IGF0sZDcXkotbI2EG4IFOYQp+bmVHTZKn4iPmz0Cnw=;
 b=FwQYMcLOK9qJpDHHNBjVx3Xi/ptQXQ7zFJMf1vLyGMDrz0hwOheHwlGExZTbMSsmSS
 oUOGwx8arMo+07WLze13Js79z+BVpbdnE/pZfLW5ApMmpId8TZLn37eeUne0TVjFsvPE
 EcfH+E2NoHf4OqNeVR4iqzZYSU/Mfrp6x6pswWgXxqJeb5wYQzQzf/ZOD6Y2juxY78sZ
 3vkimLhowueXudTi7iYnz/mWYdZeXLpXLc/CPIZf1JFJSnxMd2yuOLKIWlItskCZgcJa
 1OhPFoV87yZ9raNsFIvzmW7lrfE3HUhc3vYuwChy+R5d+C29vlxGfq/m4hF7/+LgtuF/
 EJeQ==
X-Gm-Message-State: AB4q+uFNkezr9icjpRDPNsRb9dpoOrd8HFRPY+zCkssQrrLbgFCzIYnt
 mUtkFUhqYpFBYQpFScwQMGJ7PQ6ywr5xXo5Qm/9wBxlk2HxZu1mJfHod1wgL0YzN
X-Gm-Gg: AZFdTZfVbsL5nc57inpWTnkJHmmtnyhFoSJo6X2LPI7trrzwO4vzKwA8ocQlcUlzGeC
 ALDqtNktYzerY5fIgTaaUvwtkQgYGf1LJMRLfqXeqGaZz+Ojo5mBOYfsiZBqBsxteropTcKoCPx
 DEHH68xM1AFEFjcIgtuY+oOwtywvnJLm7zNex4bAAYeexaUFTg34BpVKet7Hwt7pPQTXFmGr21J
 zIpqb8weWjQuIREcNtrnxE0mS9Wq6bg6jpqjbemK1Smr9aISZqlZlaKfS8Vh9dcz35KVNZtwkhs
 kVtWkYcCn3bHhnsrXeRDC3H6rT3c2mpcAKnqntcww+F0aobcGFYaEuwzsFjo+UlZi4xHzqh+r8C
 47ak8Pacm43LpBm496mCbDk5SdhPIlZ+LVorTP9cwAaK7m6k6AOcsgQDOA4KElfc8zxp4tktUn3
 TSKEcFZNod4s+sBbChMgrId6Zvi4IvbwctMGQfgqk+hzz0bvZ1nTqbbd0MAHLGX+z3taKo8x9sE
 tNfamhZ9O3cIK09lpRbZteM7y3r9rQQK21qYRwA6xrp9Pp3nfRYjubTkWPjs3wrxuWWofqNZvRT
 utc+Y96N28N6l3qoiY2ChG1vTvzMzrXapZbM/a9zZFJ6QM/FFgq9z6mEtpnHNBdEePHpydwQzo6
 CEKT3ug==
X-Received: by 2002:a17:90b:4a46:b0:3b0:abb7:3fdc with SMTP id
 98e67ed59e1d1-3b8ea01166emr3996888a91.60.1797229323102; 
 Sun, 13 Dec 2026 22:22:03 -0800 (PST)
Received: from amiya73TMT9m.aristanetworks.com ([49.207.232.16])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea45646ac4sm2591103b3a.45.2026.12.13.22.22.01
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 13 Dec 2026 22:22:02 -0800 (PST)
From: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
To: dev@dpdk.org
Cc: stable@dpdk.org,
	Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
Subject: [PATCH] net/mana: fix null dereference on VF removal
Date: Mon, 14 Dec 2026 11:51:56 +0530
Message-ID: <20261214062156.33452-1-amiyaranjan.mohakud@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 14:52:31 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a MANA PCI device is removed (e.g. VF hotplug via net_netvsc),
mana_pci_remove() frees the shared memzone and sets mana_shared_data
to NULL. If a delayed callback such as hn_remove_delayed() fires
after this point and calls rte_eth_dev_stop() -> mana_dev_stop() ->
mana_mp_req_on_rxtx(), the function dereferences the now-NULL
mana_shared_data pointer at the secondary_cnt check, causing a
segfault.

Add a NULL guard on mana_shared_data before accessing secondary_cnt.

Fixes: 57aa3ec91ecf ("net/mana: fix multi-process tracking")
Cc: stable@dpdk.org

Signed-off-by: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
---
 drivers/net/mana/mp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/mana/mp.c b/drivers/net/mana/mp.c
index f278bcdce5..6b2a7547e8 100644
--- a/drivers/net/mana/mp.c
+++ b/drivers/net/mana/mp.c
@@ -381,7 +381,8 @@ mana_mp_req_on_rxtx(struct rte_eth_dev *dev, enum mana_mp_req_type type)
 		return -EINVAL;
 	}
 
-	if (rte_atomic_load_explicit(&mana_shared_data->secondary_cnt, rte_memory_order_relaxed) == 0)
+	if (!mana_shared_data ||
+	    rte_atomic_load_explicit(&mana_shared_data->secondary_cnt, rte_memory_order_relaxed) == 0)
 		return 0;
 
 	mp_init_msg(&mp_req, type, dev->data->port_id);
-- 
2.50.1 (Apple Git-155)

