Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0018E606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:54:50 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 383BC40264;
	Thu, 24 Dec 2026 03:54:49 +0100 (CET)
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
 by mails.dpdk.org (Postfix) with ESMTPS id 1FDBB40236
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:54:46 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080880t0cad55f6
X-QQ-Originating-IP: uPjml4ouFpeZGCtJRGRB5/U8IM2DVrn3agLH6JEy6/8=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:54:37 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15362324230113748727
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 00/29] net/nse: introduce Wangxun NSE PMD
Date: Thu, 24 Dec 2026 10:54:03 +0800
Message-Id: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: OLsBWtCIHsg6x/AJNeJ71Wy7ZTsUoqrHlejCSFEbsYDXQ9D6Spu/ZNB0
 mA/kFVDsfH0xdzy9+pvsr9ajpm4QnwgzbygkVBW+wa5i9hfjNGZBI7NyiV4sJbr5y2QDH5r
 bdt4x/x4fL0lRXPb03FGqTwEM5/EOD6TJszRKx3TTICJROqokbVGBsuTyzW3c+FbJS34bWd
 hEzmu0IrbzE3tdAQe8MjFmaWCAase95WtxAuWjNzlBFh+GGg+VLr/jMRjEmi9ffDJCLTWdW
 WhadYnyLIrVhSlxCtp+NrL7aIu6drArUvadS/BRrDDbzoEDaD+XjlpPURXe2+qQ08sLrD0I
 WpxtGuPN3vAhuqpp1kJHr3ZiLNRpNCWhMf2bmoiwZErNhifm4XYYugCRsFqhbw5ZjqrwADg
 8gMq5WJkapZ9erwJOe429UHMwsvCxhuEI1xHNOFao04c1ZAs3L3JPO1FqpkSRRH9HGCJdRB
 y1iBj8IzAepemso5QhyM/PSgnG/9n99Uy0WqoEQHvBTaDQwG/xFr94Y0WEwyQxzFR+Dqr15
 D+I9Itq6UpJd/DiukQV13V5+UVL1Eq7q75qjOziUMygEhy60e64RC+I2el/Jryey5RleanI
 92jshZuiYATpYRT12VQnGuLxqk20LA8UM4oDhpfrt/SO/yoFUSGt3r1ek0uPhyTiA1ZvlNr
 LtfyVJ1FddM9w1z6VjR0wnpSNplMWPDbIqd3Ls+JA21CvplrLJE64fj2fenQOcpCKgZ3uXo
 TyZN/Yz+kBH830p2iVN8NiQ4heNfzPThDjfRXKA9gNLyCOF6vAYQC5bIylALWxVH9AfiMvW
 5cNbfZFy/emYsAtQTjY9p0ZDp3Y9nF1ATg4HbHhXIPw3tYZggEs+2TES8ewmdITKSTAAuI+
 jN/V6UxuxMEwGRe8iOQwYGUik86+HtJ3ZgTWMI/546l5Sz0Dkt7DvNhnOVQIQHaXuwYJnSB
 tcoRTqgqHK37B4UnkRhixNfOerrHU6HqOCEZNL+xM/zsmVHx5Y091jeZDnSxpPw8DR5g7PB
 5zf614ESDf/mFQBC96scJyDamyMumr9sFwydLulA==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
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

This series introduces the NSE poll mode driver for Wangxun NSE Ethernet
NICs, including the FF60XX device families.

The control path uses AQM firmware commands for device setup,
capability discovery, link management and reset handling. Link changes
and reset events are processed by a service task and an asynchronous
event handler thread.

The series is split into logical patches adding the firmware interface
and hardware configuration, LMAC/PHY management, switch and Tx scheduler
support, VSI and queue management, scalar Rx/Tx datapaths, interrupts
and service task, link management, MAC/VLAN/RSS configuration,
statistics, UDP tunnel offload and reset recovery.

The datapath supports multiple queues, scattered and buffer-split Rx,
VLAN/QinQ offload, checksum offload, TSO, RSS, MAC/VLAN filtering,
promiscuous and all-multicast modes, and link status events. The driver
also provides extended statistics and firmware version reporting.

This RFC covers the PF driver. Additional features, including SR-IOV/VF
support, flow API/FDIR, PTP, DCB and vectorized Rx/Tx paths, are not
included in this series and are planned for follow-up series.

Jiawen Wu (29):
  net/nse: add initial driver skeleton
  net/nse: add status type and logging support
  net/nse: add admin queue support
  net/nse: reset PF and clear PF configuration
  net/nse: add device capability discovery and hw config
  net/nse: add LMAC/PHY initialization
  net/nse: add MAC address initialization
  net/nse: add PF initialization
  net/nse: add switch filter management
  net/nse: add Tx scheduler initialization
  net/nse: initialize PF resource trackers
  net/nse: add VSI initialization
  net/nse: add VSI filter rules
  net/nse: add device lifecycle operations
  net/nse: add Rx and Tx queue management
  net/nse: add scalar packet reception
  net/nse: add scalar packet transmission
  net/nse: add PF interrupt support
  net/nse: add service task and AdminQ event handling
  net/nse: add link status query and control
  net/nse: add link status change events
  net/nse: add LMAC PHY link management
  net/nse: add MAC address configuration
  net/nse: add promiscuous and all-multicast mode support
  net/nse: add statistics counters
  net/nse: add VLAN filter and offload support
  net/nse: add RSS configuration support
  net/nse: add UDP tunnel port offload support
  net/nse: add reset support

 doc/guides/nics/features/nse.ini       |   37 +
 doc/guides/nics/index.rst              |    1 +
 doc/guides/nics/nse.rst                |  121 +
 doc/guides/rel_notes/release_27_03.rst |    4 +
 drivers/net/meson.build                |    1 +
 drivers/net/nse/meson.build            |   31 +
 drivers/net/nse/nse_adminq.h           | 1743 ++++++++++
 drivers/net/nse/nse_aqm.c              | 1248 ++++++++
 drivers/net/nse/nse_aqm.h              |   65 +
 drivers/net/nse/nse_bitops.h           |  351 ++
 drivers/net/nse/nse_common.c           | 2018 ++++++++++++
 drivers/net/nse/nse_common.h           |   98 +
 drivers/net/nse/nse_devids.h           |   24 +
 drivers/net/nse/nse_ethdev.c           | 3356 +++++++++++++++++++
 drivers/net/nse/nse_ethdev.h           |  168 +
 drivers/net/nse/nse_fltr.c             |  971 ++++++
 drivers/net/nse/nse_fltr.h             |   35 +
 drivers/net/nse/nse_fw_conf.c          |   44 +
 drivers/net/nse/nse_fw_conf.h          |   18 +
 drivers/net/nse/nse_fwmng.c            |   60 +
 drivers/net/nse/nse_fwmng.h            |   54 +
 drivers/net/nse/nse_hw_conf.c          |  189 ++
 drivers/net/nse/nse_hw_conf.h          |   82 +
 drivers/net/nse/nse_hw_conf_am_asic.h  |   58 +
 drivers/net/nse/nse_hw_conf_am_fpga.h  |   47 +
 drivers/net/nse/nse_hw_conf_ms.h       |   34 +
 drivers/net/nse/nse_hw_reg.h           |  118 +
 drivers/net/nse/nse_lan_tx_rx.c        | 1674 ++++++++++
 drivers/net/nse/nse_lan_tx_rx.h        |  744 +++++
 drivers/net/nse/nse_lib.c              | 2827 ++++++++++++++++
 drivers/net/nse/nse_lib.h              |  126 +
 drivers/net/nse/nse_list.h             |  123 +
 drivers/net/nse/nse_lmac_phy.c         | 4078 ++++++++++++++++++++++++
 drivers/net/nse/nse_lmac_phy.h         |  518 +++
 drivers/net/nse/nse_logs.h             |  114 +
 drivers/net/nse/nse_mem.c              |   50 +
 drivers/net/nse/nse_mem.h              |   17 +
 drivers/net/nse/nse_osdep.h            |  135 +
 drivers/net/nse/nse_ptype.h            |  725 +++++
 drivers/net/nse/nse_rxtx.c             | 3439 ++++++++++++++++++++
 drivers/net/nse/nse_rxtx.h             |  239 ++
 drivers/net/nse/nse_sched.c            | 3404 ++++++++++++++++++++
 drivers/net/nse/nse_sched.h            |   77 +
 drivers/net/nse/nse_status.h           |  218 ++
 drivers/net/nse/nse_switch.c           | 1898 +++++++++++
 drivers/net/nse/nse_switch.h           |  183 ++
 drivers/net/nse/nse_switch_legacy.c    | 1065 +++++++
 drivers/net/nse/nse_switch_legacy.h    |   46 +
 drivers/net/nse/nse_type.h             |  841 +++++
 drivers/net/nse/nse_vsi_vlan.c         |  652 ++++
 drivers/net/nse/nse_vsi_vlan.h         |   49 +
 51 files changed, 34218 insertions(+)
 create mode 100644 doc/guides/nics/features/nse.ini
 create mode 100644 doc/guides/nics/nse.rst
 create mode 100644 drivers/net/nse/meson.build
 create mode 100644 drivers/net/nse/nse_adminq.h
 create mode 100644 drivers/net/nse/nse_aqm.c
 create mode 100644 drivers/net/nse/nse_aqm.h
 create mode 100644 drivers/net/nse/nse_bitops.h
 create mode 100644 drivers/net/nse/nse_common.c
 create mode 100644 drivers/net/nse/nse_common.h
 create mode 100644 drivers/net/nse/nse_devids.h
 create mode 100644 drivers/net/nse/nse_ethdev.c
 create mode 100644 drivers/net/nse/nse_ethdev.h
 create mode 100644 drivers/net/nse/nse_fltr.c
 create mode 100644 drivers/net/nse/nse_fltr.h
 create mode 100644 drivers/net/nse/nse_fw_conf.c
 create mode 100644 drivers/net/nse/nse_fw_conf.h
 create mode 100644 drivers/net/nse/nse_fwmng.c
 create mode 100644 drivers/net/nse/nse_fwmng.h
 create mode 100644 drivers/net/nse/nse_hw_conf.c
 create mode 100644 drivers/net/nse/nse_hw_conf.h
 create mode 100644 drivers/net/nse/nse_hw_conf_am_asic.h
 create mode 100644 drivers/net/nse/nse_hw_conf_am_fpga.h
 create mode 100644 drivers/net/nse/nse_hw_conf_ms.h
 create mode 100644 drivers/net/nse/nse_hw_reg.h
 create mode 100644 drivers/net/nse/nse_lan_tx_rx.c
 create mode 100644 drivers/net/nse/nse_lan_tx_rx.h
 create mode 100644 drivers/net/nse/nse_lib.c
 create mode 100644 drivers/net/nse/nse_lib.h
 create mode 100644 drivers/net/nse/nse_list.h
 create mode 100644 drivers/net/nse/nse_lmac_phy.c
 create mode 100644 drivers/net/nse/nse_lmac_phy.h
 create mode 100644 drivers/net/nse/nse_logs.h
 create mode 100644 drivers/net/nse/nse_mem.c
 create mode 100644 drivers/net/nse/nse_mem.h
 create mode 100644 drivers/net/nse/nse_osdep.h
 create mode 100644 drivers/net/nse/nse_ptype.h
 create mode 100644 drivers/net/nse/nse_rxtx.c
 create mode 100644 drivers/net/nse/nse_rxtx.h
 create mode 100644 drivers/net/nse/nse_sched.c
 create mode 100644 drivers/net/nse/nse_sched.h
 create mode 100644 drivers/net/nse/nse_status.h
 create mode 100644 drivers/net/nse/nse_switch.c
 create mode 100644 drivers/net/nse/nse_switch.h
 create mode 100644 drivers/net/nse/nse_switch_legacy.c
 create mode 100644 drivers/net/nse/nse_switch_legacy.h
 create mode 100644 drivers/net/nse/nse_type.h
 create mode 100644 drivers/net/nse/nse_vsi_vlan.c
 create mode 100644 drivers/net/nse/nse_vsi_vlan.h

-- 
2.51.0

