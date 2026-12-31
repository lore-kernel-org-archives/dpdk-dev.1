Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD4C606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 02:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaguarmicro.com header.i=@jaguarmicro.com header.a=rsa-sha256 header.s=selector2 header.b=LiigIzO2
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id DF2CC40138;
	Thu, 31 Dec 2026 03:39:39 +0100 (CET)
Received: from OS8PR02CU002.outbound.protection.outlook.com
 (mail-japanwestazon11022107.outbound.protection.outlook.com [40.107.75.107])
 by mails.dpdk.org (Postfix) with ESMTPS id 381B740117
 for <dev@dpdk.org>; Thu, 31 Dec 2026 03:39:37 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vI0wUeDG2snM8xhi7Z36rq7xCLlZlp/wLLOIfOxg8ovHh+F8W2V/NmeontG3pAQVxsqKK16KeqUXQS0o9p8KAp+0cEgSmat3dlmjyu2JbF2p41lB5Ik83OJB31yPoh8g84/EmzqVVZRZ3+uirzgwCKLXkY2geHDnzOGgLj/MTN/hH6eTqC9Wh4s6+lPcYeEDYxT5s5e/qyA6XJOvBtNlGXgXMqF3ueUpRROMc31AFSX18NgW1RAdQD3UXifS04dRatGfftHPAnMXKWEJA7htvEAuDL72rZBx0KhvUH2Sl0r0mYrjorMmiUakjiZh7Ei0a09i2lXLDNavR3QtdxE0gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QWaGKgQN3lN6aLWYUg9TRKyp4ozq6s6CeloA4WuwlRE=;
 b=bMSTNuQGoMEpcyfdwSUwnCsuQSIQsgAAnv9lsSV4HX6/229OOoq+56CibL47LdKKWND4ycIcegeHPKiKQ7SpmWcYHg+ooOZ9Jpdlx8EkrrY44R94S/Tj+tZw69MqIu6fFL6eZO4pOOHCyFLz3qhZ3Q7tSXuQ3n6eIamHLoUBmlTBIGlSLj/mWSv4wptJ9AmYGYfVrPbh6Jq50wtJ/bWj7OPTDUkFPTqGuWQjIOq7/zl60WNi+ZOICLLXDH8uZw/L/UvfqfekBPkUfBcfKP2G5ghe+75rLdFc40X07cthsF3LXFoOIjZrs8QUOn0+W8X9TJBdtZj/GYaixsachNIDbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=jaguarmicro.com; dmarc=pass action=none
 header.from=jaguarmicro.com; dkim=pass header.d=jaguarmicro.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaguarmicro.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QWaGKgQN3lN6aLWYUg9TRKyp4ozq6s6CeloA4WuwlRE=;
 b=LiigIzO2Ecgp/Hg/hYRwSvKKr405oI2N4+yMaolFRiBpx1WEVyxCWypj4xM2uO1b1m/K3I8NS/qHN6WWJnCUKEGfHlXvB01gfufmE2l/dSpYgWgN/OgMfnM3RUk+MP39g7agSm8doWftU3NP5raLLI7tIcTexjC6Yp6KvQYhn7Ci1XaPOvNnZe7x4/NdJ/Ply1v/i1A0vO55cVqDH/N/Pge8BgmEtUHDWIlmaNfljuPEWLe53shbKFbwwdsvTStWePr/W8OXicV5cN1i4WPRIzQsd5XPbcaA/6wLUT17pdGsEsqfK0mAk2o1cvRqahdK7hw5foHWs/q2bPBxqaZ7Vg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=jaguarmicro.com;
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com (2603:1096:400:210::12)
 by OSNPR06MB9290.apcprd06.prod.outlook.com with HTTP via P2P;
 Thu, 31 Dec 2026 02:39:32 +0000
Received: from TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb]) by TY0PR06MB5305.apcprd06.prod.outlook.com
 ([fe80::b027:f83d:d9c2:9edb%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:39:32 +0000
From: Jayden Tian <jayden.tian@jaguarmicro.com>
To: dev@dpdk.org
Cc: stephen@networkplumber.org, thomas@monjalon.net, david.marchand@redhat.com,
 gibson.yang@jaguarmicro.com
Subject: [PATCH v1 00/15] net/jmnd2: add Yunbao JMND2 PMD
Date: Thu, 31 Dec 2026 10:39:01 +0800
Message-ID: <20261231023917.245044-1-jayden.tian@jaguarmicro.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: JH0PR01CA0062.apcprd01.prod.exchangelabs.com
 (2603:1096:990:57::6) To TY0PR06MB5305.apcprd06.prod.outlook.com
 (2603:1096:400:210::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TY0PR06MB5305:EE_|OSNPR06MB9290:EE_
X-MS-PublicTrafficType: Email
client-request-id: 633955d5-947e-401d-9096-d1dcfb3aa603
request-id: 5cbedbf0-2225-43fb-3c68-08df66e74d0b
X-MS-Office365-Filtering-Correlation-Id: 5cbedbf0-2225-43fb-3c68-08df66e74d0b
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|23010399003|376014|52116014|1800799024|56012099006|6133799003|3023799007|18002099003|55112099003|261026121527099003|261021121427099003|261022075727099003|261028144727099003|261021135927099003|261022105027099003|261102123227099003|261009223027099003|261026140227099003|10067099003|38350700014;
X-Microsoft-Antispam-Message-Info: dZHkfmTVV1J6TOPznFDYhDLeAg/E5EwXzj0ijwV4FRBOiZVZZuu5EyxExhb22aXYq3YmvxHW1kfALt5ddplys9iW49f8Pf9TSRVWXdJy/Tm+xt00kmoiXFiO8BwmuEB237JmzRc+yVjDrdPOxih/WkVxNssC/kB665+D40Ztzt41ELmk0TESsq7CZM6ZVf/ru77tuGVvF5kYPrwynIg1MsWc9DHu5AHA5YBG+a3K9vtWlZc/q5CVS048vi/jj9dL7WI5NhJXxDiCJjHgTwHbUoCBRFgqsQyDKybR27b7fnkWzk9XrnDZJkJOZadQ3/LZXQ69SedDldX2BEix5pJ6h4VrRUhOeWtSfqyX53wxh75mOR5aBx2jMJt1yfPMO8+Q9W5Gvvp/4TcTYn7G5o8m7r+9UXufpy4mW/fTf/z0PkBh7zaCqPN9DemBptYdjIq0UEY864ZuT9yLZ3e3dtvO4P0SSiRUfufNbcS9iP84/hVV4+D8PcpjQLgGR9sIc14iOuBNDZI4qQws4rOQM3rFWoVdO3JAQCdC3plD+s/sQyDYl7MQdlPqmw1Zy8K8VEzH5f9NBr0jJIX7IiDZMfgqdgbrgbRaqaDl80UYcdbNqTEVnGaIqM1j2b1FVXA2EEmj8R4zKjKxpVN9o+GRjICB3f/EBr+RT8NX1eh32zII2hdvKJ78chECtOfhKnacyMUCzodSGBzXzaYsDHL9Xmvqx4E5yR/g3sYRMKy8Lhn7fEw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(23010399003)(376014)(52116014)(1800799024)(56012099006)(6133799003)(3023799007)(18002099003)(55112099003)(261026121527099003)(261021121427099003)(261022075727099003)(261028144727099003)(261021135927099003)(261022105027099003)(261102123227099003)(261009223027099003)(261026140227099003)(10067099003)(38350700014);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mIZIED3O6I6ikUNcgWZ75ZxLt/qIPHlDRSAK19oRiGZ71tHOPoRSBfaYUZj8?=
 =?us-ascii?Q?dHY6eRZjB8mTRA7GkDvBihXbM6Rmkeu5vvFdoFIO0sxYb7DoOlBKkgjuME/x?=
 =?us-ascii?Q?OdQUjp4noZ9BZEriRwFx7k6lchsU3P9dAU7CO8ZoucyX8kUC+LiN3IuMJg5J?=
 =?us-ascii?Q?Gql7/LID+ntw+QqOA5VgQXfDa+iafZaIbl3108ajsLnJbyhj/6tmhyA/1Se4?=
 =?us-ascii?Q?8dVsdls0ys+1GzK/4miyA+uYTq6JivIsyMlAAm34GgieCjqn+JdCYBMPYA4Q?=
 =?us-ascii?Q?xjddrdkJpUN7t0+Ix/4kUkawSeKNRvlMtu9PUnr26UlG62zgf8esdLoR0YCK?=
 =?us-ascii?Q?Q0t6yFzQ3UVpqjWPU9TIfffMZqeVRSDCEGvsRzX2M5djoF6RF8xUFlcjZ7GJ?=
 =?us-ascii?Q?LM0RWg/gdXIvD5iOYqejZzREeFvSAWCAE2lajidEsFDP9dQUvjD/iC2USyy1?=
 =?us-ascii?Q?aekawgvWK9xgz2NUq5giT9WudpHOtPbxK0+AOYqNLig9nA5P0lbjwd9EX6W8?=
 =?us-ascii?Q?5/YFnNts8x2Evxp9PRAMuAKclvuVwPe8p299Qj0bJ5UEzh/ICgBqhxZ63/7M?=
 =?us-ascii?Q?GMDrufOAgr58KUmCVBdYRY0BsTe1+AJ7Ozt28lt1xkcvqScHmMQ9ULfMmKfV?=
 =?us-ascii?Q?VCOU/J5VeqRuxUqs8A7BJJb0R/NuMc/jAITWvuEFs6nE5czfEA8KgkoWDNJS?=
 =?us-ascii?Q?/GdMu9CIaGJyQhCo1MUwejtYWa9D9qJKhvrA018xys6Q65GxzMdlpphJuyZa?=
 =?us-ascii?Q?Knapp45T3DT8qalH7LdV0Pjpj+aoaGL0FyBco+i+kVNxMd6QSbG06hTNOrXg?=
 =?us-ascii?Q?cgdLyVUjkGtBIpCbjqWmmXjSz6gIQRHAVnve56eNPF9H2OoXA1zrcC2Ud2gE?=
 =?us-ascii?Q?Uct0P5H6O4RmqBCEsZSrya0iStJB/Y85fBCgGy39/FZHuXs9tAb1Kk6VwcI1?=
 =?us-ascii?Q?liqhj+Q4W5qL0sJXqgol43sQlRZdVJa/OersdxkNXSTxLk3Ybl2pmoRG2/xc?=
 =?us-ascii?Q?JYMuYlqd/0exaDvJmjY6PzoIArDIK8kpY4X+mVfscHslfKB+FdaeOqXftdSK?=
 =?us-ascii?Q?cLQSX42XFhU01dr8zzkjru1UY2YtYNLIoaPKY6a2xQbo28aKkCetInKHedTl?=
 =?us-ascii?Q?FLYta1qYIKOHuiSbmJQ5WA6/UAjz4V2mxmOkb/gP8K4Awdyugk5bmGiJAOCG?=
 =?us-ascii?Q?JfeYq2vhZjJhdx8cCK3isRrfSJ3oHiSgm3An1tzrAu4OyRAmIaZWo8Rv3Dqd?=
 =?us-ascii?Q?rJJ1lCP1CteIUXtyj0/ukCZy0Qnh4q4GtHGiWIacb+20+BcK1pdIX+6/hbXs?=
 =?us-ascii?Q?1Dyf9beovquseFtHSQRVZ6PlY/3PIIfdhco4Qkwxh6hlw02Cs8BB+X2twVMY?=
 =?us-ascii?Q?NTSvHie0gecgfsxlD5/zOG6gzUmZfbGjVRVh5lafba5xWDu/7Ixp13utB9YW?=
 =?us-ascii?Q?y/nkctSB6jVe6W+jpcJ9KM9MkO0Wo1gg/bH6+4cO1xq8oOHWgCaUWUjZNkBN?=
 =?us-ascii?Q?C/aEzEwnYmXoNbB14au2I/7iEkt8679xtsy40an22BHZUKWVa40cB+4yTK/8?=
 =?us-ascii?Q?e90NuLng3Oe5Sxvg3h4tB2wfxJZ9rBz4Vd0QmFZzcBc5gzBq/XeIhFvAWotJ?=
 =?us-ascii?Q?sK8i2jrODlbdeGbuMA8sn2LrTGF1mn4x6Wn9rwxgYTqF1JE6XHU8FgpR+dYP?=
 =?us-ascii?Q?21re9fImhRtMeDCnVaoPhTKKfuIcta5AjbQVlT6lEj7oKSzDLInVhxpXJyI+?=
 =?us-ascii?Q?p5wzoRCotmTQHqPPzTEm/Kz46G+RDVU=3D?=
X-OriginatorOrg: jaguarmicro.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cbedbf0-2225-43fb-3c68-08df66e74d0b
X-MS-Exchange-CrossTenant-AuthSource: TY0PR06MB5305.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 02:39:32.6932 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 1e45a5c2-d3e1-46b3-a0e6-c5ebf6d8ba7b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dlTzy+JmS3HgdfMqoFj6Fp8aJEkz+10MLaRW0Jeq+9IVKsgbL9aAI9Xd6nl6LoShwuJQWzkcvs+WhRqjaCoyLXVpZODVX58td0J+G/gyuI0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR06MB9290
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series introduces the Yunbao JMND2 Ethernet poll mode driver
(net/jmnd2) along with its shared common library (common/jmnd2) for the
YunbaoFengchi 2.0 NIC series (25/100/200/400 Gb/s adapters, PF and
SR-IOV VF).

Architecture
------------
JMND2 is a pure user space PMD with no dependency on a vendor kernel
module or verbs library. The data path programs queues and doorbells
directly, while control operations use a BAR-based command channel to
communicate with device firmware (version 10.1.27 or later):

- drivers/common/jmnd2: registers the jmnd2_pci PCI driver, negotiates
  device capabilities, and provides the firmware command channel.
- drivers/net/jmnd2: registers the jmnd2_eth class driver implementing
  ethdev operations on top of common/jmnd2.

Supported hardware
------------------
Vendor ID 0x1f53, Device ID 0x1b20 (PF) and 0x1b21 (VF):
- YunbaoFengchi 2.0 NIC N1400 Series (1x400GbE)
- YunbaoFengchi 2.0 NIC N2025 Series (2x25GbE)
- YunbaoFengchi 2.0 NIC N2100 Series (2x100GbE)
- YunbaoFengchi 2.0 NIC N2200 Series (2x200GbE)

Key features
------------
- Multi-queue Rx/Tx, queue start/stop, scattered Rx, multi-segment Tx
- Jumbo frames (up to 10218-byte MTU) and MTU update
- Link status, speed configuration, and link status events
- Promiscuous, allmulticast, and unicast/multicast MAC filtering
- RSS hash (inner/outer headers), 40-byte key update, and RETA update
- CRC keeping, packet type parsing, descriptor status, burst/queue info
- Basic per-queue statistics and firmware version query
- Multi-process support (data path and queries in secondary processes)

Patch organization
------------------
- Patches 01-04: common/net skeletons, MAINTAINERS, PCI probe/remove
- Patches 05-06: BAR command path and device command helpers
- Patches 07-09: device init, Rx/Tx queue setup, and Rx/Tx burst
- Patches 10-15: link update, stats, Rx filtering/MTU, RSS, packet
  types, and descriptor status / info queries

Known limitations
-----------------
- Not a bifurcated driver; PF/VF must be bound to vfio-pci, igb_uio,
  or uio_pci_generic.
- Linux on x86-64 and ARMv8 only (32-bit, FreeBSD, and Windows are not
  supported).
- Runtime queue setup is not supported; deferred queue start is ignored.
- Secondary processes support data path and queries only (control ops
  return -E_RTE_SECONDARY).

Testing
-------
- Tested on x86-64 (Intel and AMD) and ARM64 (Arm Neoverse N2)
  platforms.

Jayden Tian (15):
  common/jmnd2: add base skeleton
  net/jmnd2: add skeleton
  common/jmnd2: add PCI driver and class registration
  net/jmnd2: add probe and remove
  common/jmnd2: add command path
  common/jmnd2: add device commands
  net/jmnd2: add device init
  net/jmnd2: support Rx and Tx queues
  net/jmnd2: add Rx and Tx burst
  net/jmnd2: support link update
  net/jmnd2: support basic stats
  net/jmnd2: support Rx filtering and MTU update
  net/jmnd2: support RSS
  net/jmnd2: support packet types
  net/jmnd2: support descriptor status and info queries

 .mailmap                                      |    2 +
 MAINTAINERS                                   |    8 +
 doc/guides/nics/features/jmnd2.ini            |   29 +
 doc/guides/nics/index.rst                     |    1 +
 doc/guides/nics/jmnd2.rst                     |  281 ++
 doc/guides/rel_notes/release_27_03.rst        |    5 +
 drivers/common/jmnd2/jmnd2_common_chl.c       |   87 +
 drivers/common/jmnd2/jmnd2_common_chl.h       |   24 +
 drivers/common/jmnd2/jmnd2_common_core.c      |  558 ++++
 drivers/common/jmnd2/jmnd2_common_core.h      |   29 +
 drivers/common/jmnd2/jmnd2_common_logs.c      |    7 +
 drivers/common/jmnd2/jmnd2_common_logs.h      |   16 +
 drivers/common/jmnd2/jmnd2_common_pci.c       |  179 ++
 drivers/common/jmnd2/jmnd2_common_priv.h      |  191 ++
 drivers/common/jmnd2/jmnd2_dev_cmds.c         |  701 +++++
 drivers/common/jmnd2/jmnd2_dev_cmds.h         |  203 ++
 .../common/jmnd2/jnet_channel/jmnd2_cmd_api.c |  115 +
 .../common/jmnd2/jnet_channel/jmnd2_cmd_api.h |  250 ++
 .../common/jmnd2/jnet_channel/jmnd2_cmdpath.c |  723 +++++
 drivers/common/jmnd2/jnet_cmd/jnet_cmd_enum.h |  114 +
 .../common/jmnd2/jnet_cmd/jnet_cmd_struct.h   |  407 +++
 drivers/common/jmnd2/meson.build              |   21 +
 drivers/meson.build                           |    1 +
 drivers/net/jmnd2/jmnd2.h                     |  394 +++
 drivers/net/jmnd2/jmnd2_common.c              |   44 +
 drivers/net/jmnd2/jmnd2_common.h              |   18 +
 drivers/net/jmnd2/jmnd2_ethdev.c              | 2614 +++++++++++++++++
 drivers/net/jmnd2/jmnd2_ethdev.h              |   12 +
 drivers/net/jmnd2/jmnd2_features.c            |  211 ++
 drivers/net/jmnd2/jmnd2_features.h            |  108 +
 drivers/net/jmnd2/jmnd2_hwrm.c                |  286 ++
 drivers/net/jmnd2/jmnd2_hwrm.h                |   25 +
 drivers/net/jmnd2/jmnd2_logs.c                |   13 +
 drivers/net/jmnd2/jmnd2_logs.h                |   35 +
 drivers/net/jmnd2/jmnd2_rss.c                 |  382 +++
 drivers/net/jmnd2/jmnd2_rss.h                 |   67 +
 drivers/net/jmnd2/jmnd2_rxtx.c                | 2192 ++++++++++++++
 drivers/net/jmnd2/jmnd2_rxtx.h                |  315 ++
 drivers/net/jmnd2/jmnd2_stats.c               |  118 +
 drivers/net/jmnd2/jmnd2_stats.h               |   14 +
 drivers/net/jmnd2/meson.build                 |   21 +
 drivers/net/meson.build                       |    1 +
 42 files changed, 10822 insertions(+)
 create mode 100644 doc/guides/nics/features/jmnd2.ini
 create mode 100644 doc/guides/nics/jmnd2.rst
 create mode 100644 drivers/common/jmnd2/jmnd2_common_chl.c
 create mode 100644 drivers/common/jmnd2/jmnd2_common_chl.h
 create mode 100644 drivers/common/jmnd2/jmnd2_common_core.c
 create mode 100644 drivers/common/jmnd2/jmnd2_common_core.h
 create mode 100644 drivers/common/jmnd2/jmnd2_common_logs.c
 create mode 100644 drivers/common/jmnd2/jmnd2_common_logs.h
 create mode 100644 drivers/common/jmnd2/jmnd2_common_pci.c
 create mode 100644 drivers/common/jmnd2/jmnd2_common_priv.h
 create mode 100644 drivers/common/jmnd2/jmnd2_dev_cmds.c
 create mode 100644 drivers/common/jmnd2/jmnd2_dev_cmds.h
 create mode 100644 drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.c
 create mode 100644 drivers/common/jmnd2/jnet_channel/jmnd2_cmd_api.h
 create mode 100644 drivers/common/jmnd2/jnet_channel/jmnd2_cmdpath.c
 create mode 100644 drivers/common/jmnd2/jnet_cmd/jnet_cmd_enum.h
 create mode 100644 drivers/common/jmnd2/jnet_cmd/jnet_cmd_struct.h
 create mode 100644 drivers/common/jmnd2/meson.build
 create mode 100644 drivers/net/jmnd2/jmnd2.h
 create mode 100644 drivers/net/jmnd2/jmnd2_common.c
 create mode 100644 drivers/net/jmnd2/jmnd2_common.h
 create mode 100644 drivers/net/jmnd2/jmnd2_ethdev.c
 create mode 100644 drivers/net/jmnd2/jmnd2_ethdev.h
 create mode 100644 drivers/net/jmnd2/jmnd2_features.c
 create mode 100644 drivers/net/jmnd2/jmnd2_features.h
 create mode 100644 drivers/net/jmnd2/jmnd2_hwrm.c
 create mode 100644 drivers/net/jmnd2/jmnd2_hwrm.h
 create mode 100644 drivers/net/jmnd2/jmnd2_logs.c
 create mode 100644 drivers/net/jmnd2/jmnd2_logs.h
 create mode 100644 drivers/net/jmnd2/jmnd2_rss.c
 create mode 100644 drivers/net/jmnd2/jmnd2_rss.h
 create mode 100644 drivers/net/jmnd2/jmnd2_rxtx.c
 create mode 100644 drivers/net/jmnd2/jmnd2_rxtx.h
 create mode 100644 drivers/net/jmnd2/jmnd2_stats.c
 create mode 100644 drivers/net/jmnd2/jmnd2_stats.h
 create mode 100644 drivers/net/jmnd2/meson.build

-- 
2.43.0

