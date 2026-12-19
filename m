Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB10E606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 10:22:08 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id EEA6B402CB;
	Sat, 19 Dec 2026 11:21:50 +0100 (CET)
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
 by mails.dpdk.org (Postfix) with ESMTPS id 29F53402D1
 for <dev@dpdk.org>; Sat, 19 Dec 2026 11:21:45 +0100 (CET)
X-QQ-mid: zesmtpgz5t1797675694tc9245277
X-QQ-Originating-IP: GgVQb/Dmy1GF8vaxjuLYOHJnNZln/NI9HIoXI3OHEy4=
Received: from nic-Precision-7920-Tower.. ( [203.174.112.180])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Sat, 19 Dec 2026 18:21:32 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 11250611591198266182
EX-QQ-RecipientCnt: 7
From: Wenbo Cao <caowenbo@mucse.com>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Thomas Monjalon <thomas@monjalon.net>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com
Subject: [RFC 00/26] net/rnpgbe: add Mucse N210 and N500 PMD
Date: Sat, 19 Dec 2026 18:21:03 +0800
Message-ID: <9DD8EFB94C1ED29D+20261219102129.927297-1-caowenbo@mucse.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mucse.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: N6qfSVgljG6X4zd5/9T18+Pxx4aAwAfiahpb9k2oK9Kp1imgRzrpPEDk
 21VOOrfCQ3Q2f8d5wxMponxw5PLEyVHD2nC89Bxum+274sD5gMSWWSwI9K9g5Soc9JrDFwN
 qC3vbOWbkxkIu4UkkiQzMVHkU6cy9mV7Ikit7X5MnXPlSWgaLTVzSi8oDmjJH6BH5x6uhjy
 9AIeIzMe7fIAzEbfGfPy/n4J0ujsKe9kMw3LmzmGjBnmAV4oj0qbI0L71YDQO6pALarxP98
 On+Y7TYwHykfEeiyA+k3P4Hi3/bbXA5t2uC4QfZYuxS9C/6F2EIpkXbxxgKp21aAkNCc686
 +YMwSa78pnXBTseT2dPF7JRvMomjWi+a6Q8x9fYFlkrTBQeyiQbBubVzBbtYskqt0rpzRVj
 f0uDN1eygcS4Ujq+n7kcozu6WI0boFVs/BN6DNeaA4LTngJbgBRWxE3v5Ycla/rWsfgMJQO
 6G3KsTjvPlp3sfs5OVj7kAc94teoowwwejKMRxNmHxVZkvEOl/z3rcTRAwBA9AbG8BuwAo4
 P1vRNl0JjHf9A6zISEj3Vejlk+lvqUaxGoMIQnTUwRt4UDig8EzAmDIudi7t+mg5lOGjbbk
 YH7QnoNnzG4jBmcfAMy3EI8/Phgyayvi16XLsKt7JXjItmmr6JGaewzSU6x4ATqRhY9xOz/
 xAl39MssZCybScRaZDQt2boXpHfIg4gGsa3RZ23kjv73jsgH6U/QjjF7ZbEgGMri7hHXecm
 rHiU6MsG1miejIHU3g+0bzE5NKLuHslA4wA2BHtpuaTg5ZjfWSZd4TfOY/9kqmw+q3IBCOX
 D3v/qXNR17BqQ+LRthKmkf3yoR7YY1gMH6XszvfZTqmdjJ43Dv/kyG65Zcf+311k1lI7eJ0
 VCyzqpO32tMmu+u+4GHQ4ZDPRJkdCREUwVXB3zjo2vl04Hfh0qSGdBxqMI8jApVpbb4WpCQ
 PLXKirj8KVxadhNU7V2s6EyFyMg99Z15EGBEwFhCfiO3nRlyh19tWxZ3ZCvajpHXyaYp5FA
 tiCrv65xt/6aM0Q70pe8tYJdwMqcpOjw6SRVmUfF7jqr1EPS66wdgPo5vgR1Fnwgepc6Zhl
 g==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This RFC proposes a Linux ethdev PMD for the physical functions of
Mucse N210 and N500 Ethernet controllers. It supports the primary
DPDK process.

N500 and N10 are different chip designs. The existing net/rnp PMD
maps multiple N10 ports to a single PCI function. The proposed
net/rnpgbe PMD creates one ethdev per function and uses the N210/N500
BAR2 register layout, firmware mailbox and DMA rings. A separate PMD
keeps these device-specific operations out of the N10 datapath.

The N210 and N500 share the same queue and MAC operations. The base
layer selects the firmware mailbox offsets from the PCI device ID.

The series includes RSS and RETA configuration, MAC and VLAN filters,
scattered Rx, MTU, flow control and statistics. Both Rx verification
and Tx checksum generation cover IPv4 headers and TCP, UDP and SCTP
over IPv4 and IPv6. SGMII copper ports support auto-negotiation at
10 Mbps, 100 Mbps and 1 Gbps.

On an earlier revision, I tested two N500 ports (8848:8308) bound
to vfio-pci at 1 Gbps. Testing covered bidirectional packet integrity,
port restarts, multi-segment Tx, scattered Rx, RSS and RETA updates,
VLAN insertion and stripping, and Rx allocation failure accounting.

I would appreciate feedback on the proposed driver split and the
queue stop and retry behavior, particularly when multiple queues
share DMA status registers.

This series targets dpdk-next-net/for-main.

Wenbo Cao (26):
  net/rnpgbe: add driver skeleton
  net/rnpgbe: add control plane framework
  net/rnpgbe: add hardware definitions and register access
  net/rnpgbe: add PF mailbox transport
  net/rnpgbe: initialize PCI resources and PF mailbox
  net/rnpgbe: add firmware command interface
  net/rnpgbe: discover MAC address and link state
  net/rnpgbe: add Rx and Tx queue management
  net/rnpgbe: add basic Rx and Tx datapaths
  net/rnpgbe: add queue lifecycle operations
  net/rnpgbe: add basic queue statistics
  net/rnpgbe: add MAC configuration and enable controls
  net/rnpgbe: add firmware link event operations
  net/rnpgbe: add link configuration and MAC control
  net/rnpgbe: support link status change events
  net/rnpgbe: add receive address filtering
  net/rnpgbe: add multicast hash filtering
  net/rnpgbe: add RSS base operations
  net/rnpgbe: configure RSS and RETA
  net/rnpgbe: add MTU control and multi-segment support
  net/rnpgbe: add VLAN filtering
  net/rnpgbe: add Rx VLAN stripping
  net/rnpgbe: add Tx VLAN insertion
  net/rnpgbe: add MAC flow control
  net/rnpgbe: add Rx and Tx checksum offloads
  net/rnpgbe: add extended statistics

 MAINTAINERS                            |    6 +
 doc/guides/nics/features/rnpgbe.ini    |   29 +
 doc/guides/nics/index.rst              |    1 +
 doc/guides/nics/rnpgbe.rst             |  174 +++
 doc/guides/rel_notes/release_27_03.rst |    9 +
 drivers/net/meson.build                |    1 +
 drivers/net/rnpgbe/base/meson.build    |   17 +
 drivers/net/rnpgbe/base/rnpgbe_dma.h   |  120 ++
 drivers/net/rnpgbe/base/rnpgbe_fw.c    |  328 +++++
 drivers/net/rnpgbe/base/rnpgbe_fw.h    |  136 ++
 drivers/net/rnpgbe/base/rnpgbe_hw.c    |  186 +++
 drivers/net/rnpgbe/base/rnpgbe_hw.h    |   63 +
 drivers/net/rnpgbe/base/rnpgbe_mac.c   |  363 +++++
 drivers/net/rnpgbe/base/rnpgbe_mac.h   |   38 +
 drivers/net/rnpgbe/base/rnpgbe_mbx.c   |  396 ++++++
 drivers/net/rnpgbe/base/rnpgbe_mbx.h   |   34 +
 drivers/net/rnpgbe/base/rnpgbe_rss.c   |  228 +++
 drivers/net/rnpgbe/base/rnpgbe_rss.h   |   45 +
 drivers/net/rnpgbe/base/rnpgbe_vlan.c  |  113 ++
 drivers/net/rnpgbe/base/rnpgbe_vlan.h  |   22 +
 drivers/net/rnpgbe/meson.build         |   17 +
 drivers/net/rnpgbe/rnpgbe.h            |  102 ++
 drivers/net/rnpgbe/rnpgbe_ethdev.c     |  510 +++++++
 drivers/net/rnpgbe/rnpgbe_logs.h       |   16 +
 drivers/net/rnpgbe/rnpgbe_pmd_ops.c    | 1758 ++++++++++++++++++++++++
 drivers/net/rnpgbe/rnpgbe_pmd_ops.h    |   23 +
 drivers/net/rnpgbe/rnpgbe_rxtx.c       | 1193 ++++++++++++++++
 drivers/net/rnpgbe/rnpgbe_rxtx.h       |  167 +++
 28 files changed, 6095 insertions(+)
 create mode 100644 doc/guides/nics/features/rnpgbe.ini
 create mode 100644 doc/guides/nics/rnpgbe.rst
 create mode 100644 drivers/net/rnpgbe/base/meson.build
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_dma.h
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_fw.c
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_fw.h
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_hw.c
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_hw.h
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_mac.c
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_mac.h
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_mbx.c
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_mbx.h
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_rss.c
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_rss.h
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_vlan.c
 create mode 100644 drivers/net/rnpgbe/base/rnpgbe_vlan.h
 create mode 100644 drivers/net/rnpgbe/meson.build
 create mode 100644 drivers/net/rnpgbe/rnpgbe.h
 create mode 100644 drivers/net/rnpgbe/rnpgbe_ethdev.c
 create mode 100644 drivers/net/rnpgbe/rnpgbe_logs.h
 create mode 100644 drivers/net/rnpgbe/rnpgbe_pmd_ops.c
 create mode 100644 drivers/net/rnpgbe/rnpgbe_pmd_ops.h
 create mode 100644 drivers/net/rnpgbe/rnpgbe_rxtx.c
 create mode 100644 drivers/net/rnpgbe/rnpgbe_rxtx.h

-- 
2.43.0

