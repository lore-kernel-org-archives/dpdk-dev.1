Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70718606A332
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=PCWM0GHD
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id BC881401BE;
	Mon, 21 Dec 2026 13:06:55 +0100 (CET)
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by mails.dpdk.org (Postfix) with ESMTPS id BA7D2402B6
 for <dev@dpdk.org>; Fri, 18 Dec 2026 11:45:48 +0100 (CET)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so14152755e9.0
 for <dev@dpdk.org>; Fri, 18 Dec 2026 02:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=6wind.com; s=google; t=1797590748; x=1798195548; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=C6ZC7R6qqL5xRI7QWEJ9VA6r6XOOadwg6E8enJStg9o=;
 b=PCWM0GHD91IW0OavFgAIhTEIRBU4BX0eQ9A8MD4USyTeJKqCAjiUWcg9oTj8iFExxt
 2DpCrkOLlr5aZblOQT6IBbpYDB3y7K9C9cmKOZfQTFFYZyhH76OhWDXl10p7sF9ud427
 wqzChFVCVDgVCNrmEkHlABZ62sabzY0FfMTJ3dNXcqQ+O6g9fJ+Oxdl6p7CGz37PodAE
 uBckFnwowJdiSe+6is2a0FQTG3Ki9JmkflN/fTjTWuckQVCZ1WCvE3KWxItkSm+5+hv/
 iUnY6Z93B5dC3XtVFKhMWWzH7fJPug8JjPM9naMddnGrxVFrLUQGHScdIQV7tr45XU4q
 0GzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797590748; x=1798195548;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C6ZC7R6qqL5xRI7QWEJ9VA6r6XOOadwg6E8enJStg9o=;
 b=CEiZf3CK5t5RNy4+EewCuRDGWnAdbjNAgcbEZiWw0r4XzoqcVk8b+03BzER91Bo7az
 FSNbtGMGIFsdwFNa9i+P94J+9JADy9plszV6WeEDBnRwof3R/W2/5kkwiIArFtJUkMSA
 GihJ1Afqttu6+0hDzMrsVgBd8q5DPXu9qipgq+6CuZIVnL/Rj+UWgax6CtrZFnOS/2VJ
 BVAiTYDeR6E0jSFar5MOBbdqMcFW+9IgUKlMBUTf1S6OSXjPzEmLhTM0Jttagx4ro5p9
 8OMcDFXW8LSE1s5TOK3piym/bIb2kL6e7CUO1wkNbRuD9t/ITfKrwdYuUCQfO2lKmoXo
 9nLg==
X-Gm-Message-State: AB4q+uHaYmgQRm8ZlmPpDcnl4bOi/5suuoL9cFFvsUKsxVFx+9zOrSsV
 Q/L8g/rk2wMgy5Aa8XA340aYTK9qzpa7WTYoilJrnttdhBYwHePyire60ajLBb1IYRI=
X-Gm-Gg: AZFdTZdHi7xgE1HY5mgyGA7qNyvZjtxXUSSpwv6qwLKpob2iuqDn2r0Gb2CvKmKsbwO
 kRme3NBtBqF6l7On1PKsjqo1AIH+FYYPIBCmPK6mTpgJqMxbRhPthb5XJzg5uXdne6CfNXr1w9p
 HXMKUeKdgPyf5IbOF9QtyMxJOnTN7GjEiSBwLf2AWRUj4gd8UGV++qXt6+xNrNnIZdnD6DLm4IK
 mgDubEFEebvrkPtFzwWAPpQKkt7h4EAB78REgqrayArzDVt65Hog6SochO/QNeTh6jnFYwM+7nF
 e2bvX1V2efeqeHbYW25k7taBJtGRwIbrulOJm4LH26BeJLuNC0jbh7rk/8Ipr50cWiDsrWebjhM
 oiXV16n/hEtdIwlq7M1djnjcRS2IMbNf6DRq4Qpgd+pJo7UOQONwfk9h8+dNazZ31hNiQl8TPvC
 IB9YQr8jXzrS2iddBZ/lXtNNSWqKSBdyfXOX7dLo5KwnddHYOh0nHZt47eL6S4KhRXLEksHkQxa
 YpwC8o5WMkurZY0cps5W6ZFtHR+ox21w/AaI++5BF4SUKYK6GZaFi0aVrKZooO0iszsflp8RWrM
 rJVghwIY977omYlD2okxAuctIyIXdv9EPVvK+Y/f4t7ze6jxVb3ft7yux1D3gonyYAUJDKW6fKy
 9WmSdRR3rVUwF5xbg
X-Received: by 2002:a05:600c:384f:b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bd9e116e16mr85076295e9.25.1797590748150; 
 Fri, 18 Dec 2026 02:45:48 -0800 (PST)
Received: from dokken.dev.6wind.com ([185.13.181.2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda46af74bsm31554035e9.2.2026.12.18.02.45.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 02:45:47 -0800 (PST)
From: Maxime Gouin <maxime.gouin@6wind.com>
To: shaibran@amazon.com, evgenys@amazon.com, amitbern@amazon.com,
 atrwajee@amazon.com
Cc: dev@dpdk.org,
	stable@dpdk.org
Subject: [PATCH 0/1] net/ena: fix Rx after a port restart on m8i
Date: Fri, 18 Dec 2026 11:44:23 +0100
Message-ID: <20261218104440.257682-1-maxime.gouin@6wind.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 13:06:53 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Problem
-------

On AWS m8i instances, an ENA port stops receiving after a restart
(rte_eth_dev_stop() then rte_eth_dev_start()):

- no packet reaches the Rx queues, rx_missed_errors increases;
- no error is reported by the driver (bad_desc_num, bad_req_id, bad_desc,
  unknown_error and mbuf_alloc_fail stay at 0), the admin commands succeed;
- the first start after the probe works;
- the state persists across a new probe of the DPDK driver, only a probe of
  the Linux ena driver recovers it.

The same driver works on m6i instances. On m8i, the Linux ena driver
survives an ip link down/up.

Any application that restarts the port is affected, for instance on an MTU
change that toggles the Rx scatter.

Cause
-----

ena_start() starts the Rx queues first: it creates them, posts their
buffers and writes the Rx doorbells. Then it creates the Tx queues.

On m8i, the device loses the Rx doorbell value when a Tx queue is created
after it was written: writing the Rx doorbell again after the creation of
the Tx queues, with the same tail and without posting any new buffer,
restores the reception. The queue indexes and doorbell offsets are the
same on both starts and do not overlap.

The Linux ena driver does not hit this because it uses another order in
ena_up(): it creates the Tx queues first, then the Rx queues, and posts the
Rx buffers once all the queues are created.

Fix
---

Create the Tx queues before the Rx queues in ena_start(), as the Linux
driver does. The error path stops the queues in the reverse order.

The fix is based on the Linux driver order and was verified empirically:
the device behaviour is not documented, the cause above was established by
the experiments below.

Verification
------------

testpmd on m8i.xlarge, DPDK 25.11.3 (ENA PMD 2.14.0), vfio-pci in no-IOMMU
mode, port stop + port start, device rebound to the Linux driver and back
before each run:

Rx still broken after the restart:

- original sequence: Rx queues created and filled, then Tx queues created;
- original sequence, Rx CQs created without INTERRUPT_MODE_ENABLED;
- same, plus ena_com_set_dev_mtu() called again on start.

Rx working after the restart:

- original sequence, then Rx doorbell written again with the same tail;
- Rx buffers posted after the creation of all the queues;
- Tx queues created before the Rx queues (this patch).

The patch applies unchanged to the main branch (27.03-rc0), where it builds
with -Dwerror=true (gcc 13.3).

Not tested: the patch on m6i and on other instance types.

Reproduction
------------

Setup: an m8i.xlarge instance with a secondary ENI, a peer instance in the
same subnet, ICMP allowed between them.

1. Build testpmd:

       meson setup build -Denable_apps=test-pmd \
           -Denable_drivers=bus/pci,bus/vdev,mempool/ring,net/ena
       ninja -C build

2. Bind the secondary ENI (0000:28:00.0 here) to vfio-pci:

       modprobe vfio-pci
       echo 1 > /sys/module/vfio/parameters/enable_unsafe_noiommu_mode
       echo 1024 > /sys/kernel/mm/hugepages/hugepages-2048kB/nr_hugepages
       ip link set <netdev of the secondary ENI> down
       ./usertools/dpdk-devbind.py -b vfio-pci 0000:28:00.0

3. Start testpmd and ping the ENI private IP from the peer:

       ./build/app/dpdk-testpmd -l 0-2 -a 0000:28:00.0 -- -i \
           --rxq=2 --txq=2 --rss-udp
       testpmd> set fwd rxonly
       testpmd> set verbose 1
       testpmd> start

   The ICMP requests are displayed.

4. Restart the port and ping again:

       testpmd> stop
       testpmd> port stop 0
       testpmd> port start 0
       testpmd> start

   Without the patch, nothing is displayed and rx_missed_errors increases
   in "show port xstats 0". With the patch, the requests are displayed.

Before each run, reset the device by rebinding it to the Linux driver:

    ./usertools/dpdk-devbind.py -b ena 0000:28:00.0
    ./usertools/dpdk-devbind.py -b vfio-pci 0000:28:00.0

Open questions for the ENA maintainers
--------------------------------------

- Is there a requirement on the order of the IO queue creation, or on when
  the Rx buffers may be posted?
- Why is the first start after the probe not affected, and why does the
  state survive the device reset done by the DPDK driver?

Maxime Gouin (1):
  net/ena: create Tx queues before Rx queues on start

 drivers/net/ena/ena_ethdev.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

-- 
2.43.0

