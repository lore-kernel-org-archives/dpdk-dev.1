Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD70606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:55:00 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4E86C40285;
	Thu, 24 Dec 2026 03:54:53 +0100 (CET)
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
 by mails.dpdk.org (Postfix) with ESMTPS id C33EF402A4
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:54:51 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080885t0ca5fbd2
X-QQ-Originating-IP: x6nRw6L/1uD1uqoO0Twt+KPdzx/J+VCbuCAXM4wY/kE=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:54:44 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8888130915368792552
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 02/29] net/nse: add status type and logging support
Date: Thu, 24 Dec 2026 10:54:05 +0800
Message-Id: <20261224025432.17972-3-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: OfARS1tHiMjegqqI5lYc1TP0R81Zd58yAgjUy0/S6bTzdo/1lNZLjQI8
 B/S7D4H4SLBVOTfbqta6ZNv60COjda6tyiepOlnICKg0eyOuCB2KsKHCkErBg2IwOed+Qp8
 UPzmxIorOyzZZu0w5TNwJ6Ov5uNus57YUhqwTc4IAP7Re9fgYBbaNpqLJAb7nDIvcXfT5OX
 E/pKpbkjZoku6B+3glMy3G0uGROAQK3AL7QquyoQa6Hn8f5depIiq4fYzLJIHjdOH3+PxGG
 i140BM43N2D9iUcCvX83K7/D5s8ZLAGlmbTU0eANqb4yeIAiXnUBJl2hRJ2TWcvkAOb9bRw
 5gSsA6RESklIrfzjF9VefDY2xLGE0RsiHd6a4uN00ekCL9GJlqZGKAV2GQJ55S+kkYZF7Jf
 FWfYMafcXvPhFhJ2oEIaywmHKwm/DPxLBXqUFJSGD00hawdGiRxIRfxoEEsELaYEU5FT0d9
 GasYlIQV1kf9ql0hU8d8Z/GMM7ACyXUPRUVxG6G73AQM1cbbAuu7ga+VMCD0ka3eJs3iz95
 LE/VbFxaNlv9fmtRo3sOWIhjgwc0cMAMh21lSLosy8olmGKAMcagRhWwWT3iWYszjg925lo
 tkXEkFTXQ7Hps2pgq+hjE/w4QoZ1HSsUrhW0CDf9LJKvCUsGYaqD6qlzk02UsribDZWtw+Z
 NpmeO8P2CUYXJ8siNc65W2biG4GzLasJo0EbGAR2zu4HZWmMWJFZYghsCbrVXZcS3IIwQHb
 MTPIZrH9HCRZOlk9b6COQSM9jUtfOkjbQ79AXy2LwAEdnTfRQPjqgS08afS+jM0S3lXcF4X
 +Fcgm2vaMmcdqV6VeCGHyEjJNSEQcRQ8LZGlq5jJUXFaY4/etUzTOZ92Pzw/Hda16R/ulva
 UPlX9J6ARqlrxowtLYiaRgbzidH38Pk1BqohLPjUnLm1xpm/+Ga2/NJiTU+VTmBeY4wgNv2
 zRhMCnf8OeDlzU84SHT/jy9bs8mS+B2B1Huwlt7urliuN/jmyGrAzKFXPapW4H0MfzXYIHv
 gR6vOMaeFdvwfKGNITPNY4YtYMJkg=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the driver's logging macros and the devarg that selects which debug
messages are printed.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 doc/guides/nics/nse.rst      |  35 ++++++
 drivers/net/nse/nse_ethdev.c |  89 ++++++++++++++-
 drivers/net/nse/nse_logs.h   |  69 +++++++++++
 drivers/net/nse/nse_status.h | 215 +++++++++++++++++++++++++++++++++++
 drivers/net/nse/nse_type.h   |  10 ++
 5 files changed, 417 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/nse/nse_status.h

diff --git a/doc/guides/nics/nse.rst b/doc/guides/nics/nse.rst
index 0597cfe155..356777f8ba 100644
--- a/doc/guides/nics/nse.rst
+++ b/doc/guides/nics/nse.rst
@@ -6,3 +6,38 @@ NSE Poll Mode Driver
 
 The NSE PMD (**librte_net_nse**) provides poll mode driver support
 for Wangxun 200G/100G/25G/10G Ethernet NICs.
+
+Configuration
+-------------
+
+Dynamic Logging Parameters
+~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+One may leverage EAL option "--log-level" to change default levels
+for the log types supported by the driver. The option is used with
+an argument typically consisting of two parts separated by a colon.
+
+NSE PMD provides the following log types available for control:
+
+- ``pmd.net.nse.driver`` (default level is **notice**)
+
+  Affects driver-wide messages unrelated to any particular devices.
+
+- ``pmd.net.nse.init`` (default level is **notice**)
+
+  Extra logging of the messages during PMD initialization.
+
+Runtime Configuration
+~~~~~~~~~~~~~~~~~~~~~
+
+The following ``devargs`` options can be enabled at runtime. They must
+be passed as part of EAL arguments. For example,
+
+.. code-block:: console
+
+   dpdk-testpmd -a 01:00.0,hw_debug_mask=0x1 -- -i
+
+- ``hw_debug_mask`` (default **0**)
+
+  Bitmask of debug message categories to print. Value ``0`` disables
+  driver debug messages.
diff --git a/drivers/net/nse/nse_ethdev.c b/drivers/net/nse/nse_ethdev.c
index 21cad4608c..2544304873 100644
--- a/drivers/net/nse/nse_ethdev.c
+++ b/drivers/net/nse/nse_ethdev.c
@@ -1,7 +1,10 @@
 /* SPDX-License-Identifier: BSD-3-Clause */
 /* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
 
+#include <errno.h>
+#include <stdlib.h>
 #include <ethdev_pci.h>
+#include <rte_kvargs.h>
 #include <rte_log.h>
 
 #include "nse_devids.h"
@@ -9,6 +12,13 @@
 #include "nse_logs.h"
 #include "nse_ethdev.h"
 
+#define NSE_HW_DEBUG_MASK_ARG		"hw_debug_mask"
+
+static const char * const nse_valid_devargs[] = {
+	NSE_HW_DEBUG_MASK_ARG,
+	NULL
+};
+
 static const struct eth_dev_ops nse_eth_dev_ops;
 
 static const struct rte_pci_id pci_id_nse_map[] = {
@@ -23,6 +33,73 @@ static const struct rte_pci_id pci_id_nse_map[] = {
 	{ .vendor_id = 0, /* sentinel */ },
 };
 
+static int
+parse_u64_base16(__rte_unused const char *key, const char *value, void *args)
+{
+	uint64_t *num = args;
+	unsigned long tmp;
+	char *tailp;
+
+	if (value == NULL || args == NULL)
+		return -EINVAL;
+
+	errno = 0;
+	tmp = strtoul(value, &tailp, 16);
+	if (*value == '\0' || *tailp != '\0')
+		return -EINVAL;
+
+	if (errno == ERANGE || tmp > UINT64_MAX)
+		return -ERANGE;
+
+	*num = (uint64_t)tmp;
+
+	return 0;
+}
+
+static int
+nse_parse_devargs(struct rte_eth_dev *dev)
+{
+	struct nse_adapter *ad = (struct nse_adapter *)dev->data->dev_private;
+	struct rte_devargs *devargs = dev->device->devargs;
+	struct rte_kvargs *kvlist = NULL;
+	struct nse_hw *hw = &ad->hw;
+	int ret = 0, i = 0;
+
+	const struct {
+		const char *name;
+		arg_handler_t handler;
+		void *data;
+	} tbl[] = {
+		{ NSE_HW_DEBUG_MASK_ARG, parse_u64_base16, &hw->debug_mask },
+		{ NULL, NULL, NULL }
+	};
+
+	/* give some default values */
+	hw->debug_mask = 0;
+
+	if (devargs == NULL)
+		return 0;
+
+	kvlist = rte_kvargs_parse(devargs->args, nse_valid_devargs);
+	if (kvlist == NULL) {
+		PMD_INIT_LOG(ERR, "Invalid kvargs key");
+		return -EINVAL;
+	}
+
+	for (i = 0; tbl[i].name; i++) {
+		ret = rte_kvargs_process(kvlist, tbl[i].name,
+			tbl[i].handler, tbl[i].data);
+		if (ret) {
+			PMD_INIT_LOG(ERR, "Invalid kvargs value for %s",
+				     tbl[i].name);
+			break;
+		}
+	}
+
+	rte_kvargs_free(kvlist);
+	return ret;
+}
+
 static int
 nse_dev_init(struct rte_eth_dev *dev, void *param)
 {
@@ -30,6 +107,7 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 	struct rte_pci_device *pci_dev = RTE_CLASS_TO_BUS_DEVICE(dev, *pci_dev);
 	struct nse_adapter *ad = dev->data->dev_private;
 	struct nse_hw *hw = &ad->hw;
+	int ret = 0;
 
 	dev->dev_ops = &nse_eth_dev_ops;
 
@@ -41,10 +119,17 @@ nse_dev_init(struct rte_eth_dev *dev, void *param)
 	hw->device_id = pci_dev->id.device_id;
 	hw->subsystem_vendor_id = pci_dev->id.subsystem_vendor_id;
 	hw->subsystem_device_id = pci_dev->id.subsystem_device_id;
+	hw->bus.bus_num = pci_dev->addr.bus;
+	hw->bus.device = pci_dev->addr.devid;
+	hw->bus.func = pci_dev->addr.function;
 
 	if (init_param && init_param->in_probe_first)
 		hw->probe_remove_state = NSE_PROBE_REMOVE_STATE_IN_PROBE;
 
+	ret = nse_parse_devargs(dev);
+	if (ret)
+		return ret;
+
 	hw->probe_remove_state = 0;
 
 	return 0;
@@ -134,7 +219,9 @@ static const struct eth_dev_ops nse_eth_dev_ops = {
 RTE_PMD_REGISTER_PCI(net_nse, rte_nse_pmd);
 RTE_PMD_REGISTER_PCI_TABLE(net_nse, pci_id_nse_map);
 RTE_PMD_REGISTER_KMOD_DEP(net_nse, "* igb_uio | uio_pci_generic | vfio-pci");
-
+RTE_PMD_REGISTER_PARAM_STRING(net_nse,
+			      NSE_HW_DEBUG_MASK_ARG "=0xXXXX"
+);
 RTE_LOG_REGISTER_SUFFIX(nse_logtype_init, init, NOTICE);
 RTE_LOG_REGISTER_SUFFIX(nse_logtype_driver, driver, NOTICE);
 #ifdef RTE_ETHDEV_DEBUG_RX
diff --git a/drivers/net/nse/nse_logs.h b/drivers/net/nse/nse_logs.h
index 74d69e62fb..c461c6b9b6 100644
--- a/drivers/net/nse/nse_logs.h
+++ b/drivers/net/nse/nse_logs.h
@@ -4,6 +4,11 @@
 #ifndef _NSE_LOGS_H_
 #define _NSE_LOGS_H_
 
+#include <inttypes.h>
+#include <rte_log.h>
+
+#include "nse_status.h"
+
 extern int nse_logtype_init;
 extern int nse_logtype_driver;
 
@@ -17,6 +22,70 @@ extern int nse_logtype_driver;
 
 #define PMD_INIT_FUNC_TRACE() PMD_INIT_LOG(DEBUG, " >>")
 
+#define nse_log(h, level, ...) \
+do { \
+	struct nse_hw *hw_ = (h);                                     \
+	if (hw_ == NULL) {                                            \
+		RTE_LOG_LINE(level, NSE_DRIVER, "nse: " __VA_ARGS__); \
+	} else {                                                      \
+		RTE_LOG_LINE_PREFIX(level, NSE_DRIVER,                \
+				    "nse %02x:%02x.%x: ",             \
+				    hw_->bus.bus_num RTE_LOG_COMMA    \
+				    hw_->bus.device RTE_LOG_COMMA     \
+				    hw_->bus.func,                    \
+				    __VA_ARGS__);                     \
+	} \
+} while (0)
+
+#define nse_info(hw, ...) nse_log(hw, INFO, __VA_ARGS__)
+#define nse_warn(hw, ...) nse_log(hw, WARNING, __VA_ARGS__)
+#define nse_err(hw, ...) nse_log(hw, ERR, __VA_ARGS__)
+
+/* Error logging with status */
+#define nse_err_s(h, s, fmt, ...) \
+do { \
+	struct nse_hw *hw_ = (h);                                        \
+	if (hw_ == NULL) {                                               \
+		RTE_LOG_LINE(ERR, NSE_DRIVER,                            \
+			     "nse : " fmt ", status=%d(%s)",             \
+			     ##__VA_ARGS__, s, nse_stat_str(s));         \
+	} else {                                                         \
+		RTE_LOG_LINE(ERR, NSE_DRIVER,                            \
+			     "nse %02x:%02x.%x: " fmt ", status=%d(%s)", \
+			     hw_->bus.bus_num, hw_->bus.device,          \
+			     hw_->bus.func,                              \
+			     ##__VA_ARGS__, s, nse_stat_str(s));         \
+	} \
+} while (0)
+
+#define nse_debug(h, m, ...) \
+do { \
+	struct nse_hw *hw_ = (h);                                     \
+	if (hw_ == NULL) {                                            \
+		RTE_LOG_LINE(DEBUG, NSE_DRIVER, "nse: " __VA_ARGS__); \
+	} else if (((m) & hw_->debug_mask)) {                         \
+		RTE_LOG_LINE_PREFIX(DEBUG, NSE_DRIVER,                \
+				    "nse %02x:%02x.%x: ",             \
+				    hw_->bus.bus_num RTE_LOG_COMMA    \
+				    hw_->bus.device RTE_LOG_COMMA     \
+				    hw_->bus.func,                    \
+				    __VA_ARGS__);                     \
+	} \
+} while (0)
+
+#define nse_debug_array(hw, type, buf, len) \
+do { \
+	struct nse_hw *hw_l = hw;                      \
+	u16 len_l = len;                               \
+	u8 *buf_l = buf;                               \
+	int i;                                         \
+\
+	for (i = 0; i < len_l; i += 8)                 \
+		nse_debug(hw_l, type,                  \
+			  "0x%04X  0x%016" PRIx64,     \
+			  i, *((u64 *)((buf_l) + i))); \
+} while (0)
+
 #ifdef RTE_ETHDEV_DEBUG_RX
 extern int nse_logtype_rx;
 #define RTE_LOGTYPE_NSE_RX nse_logtype_rx
diff --git a/drivers/net/nse/nse_status.h b/drivers/net/nse/nse_status.h
new file mode 100644
index 0000000000..dbd1b7058c
--- /dev/null
+++ b/drivers/net/nse/nse_status.h
@@ -0,0 +1,215 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_STATUS_H_
+#define _NSE_STATUS_H_
+
+/* Status Error Codes */
+enum nse_status {
+	NSE_SUCCESS				= 0,
+
+	/* Generic codes : Range -1..-49 */
+	NSE_ERR_PARAM				= -1,
+	NSE_ERR_NOT_IMPL			= -2,
+	NSE_ERR_NOT_READY			= -3,
+	NSE_ERR_NOT_SUP				= -4,
+	NSE_ERR_BAD_PTR				= -5,
+	NSE_ERR_INVAL_SIZE			= -6,
+	NSE_ERR_EPERM				= -7,
+	NSE_ERR_DEV_NOT_SUP			= -8,
+	NSE_ERR_RST_FAILED			= -9,
+	NSE_ERR_FW_API_VER			= -10,
+	NSE_ERR_NOMEM				= -11,
+	NSE_ERR_CFG				= -12,
+	NSE_ERR_RANGE				= -13,
+	NSE_ERR_ALREADY_EXISTS			= -14,
+	NSE_ERR_DOES_NOT_EXIST			= -15,
+	NSE_ERR_IN_USE				= -16,
+	NSE_ERR_MAX_LIMIT			= -17,
+	NSE_ERR_HIGH_RST_ON			= -18,
+	NSE_ERR_HW_TABLE			= -19,
+	NSE_ERR_AGAIN				= -20,
+	NSE_ERR_BUSY				= -21,
+	NSE_ERR_IN_PROG				= -22,
+	NSE_ERR_IO				= -23,
+
+	/* special error codes related to FW: Range: -80, -99*/
+	NSE_ERR_FW_IN_UPDATE			= -80,
+
+	/* AQM SQ/RQ specific error codes. Range -100..-109 */
+	NSE_ERR_AQ_ERROR			= -100,
+	NSE_ERR_AQ_TIMEOUT			= -101,
+	NSE_ERR_AQ_FULL				= -102,
+	NSE_ERR_AQ_NO_WORK			= -103,
+	NSE_ERR_AQ_EMPTY			= -104,
+	NSE_ERR_AQ_FW_CRITICAL			= -105,
+};
+
+/**
+ * nse_stat_str - convert status err code to a string
+ * @stat_err: the status error code to convert
+ */
+static inline const char *nse_stat_str(int stat_err)
+{
+	switch (stat_err) {
+	case NSE_SUCCESS:
+		return "SUCCESS";
+	case NSE_ERR_PARAM:
+		return "ERR_PARAM";
+	case NSE_ERR_NOT_IMPL:
+		return "ERR_NOT_IMPL";
+	case NSE_ERR_NOT_READY:
+		return "ERR_NOT_READY";
+	case NSE_ERR_NOT_SUP:
+		return "ERR_NOT_SUPPORTED";
+	case NSE_ERR_BAD_PTR:
+		return "ERR_BAD_PTR";
+	case NSE_ERR_INVAL_SIZE:
+		return "ERR_INVAL_SIZE";
+	case NSE_ERR_EPERM:
+		return "ERR_EPERM";
+	case NSE_ERR_DEV_NOT_SUP:
+		return "ERR_DEVICE_NOT_SUPPORTED";
+	case NSE_ERR_RST_FAILED:
+		return "ERR_RESET_FAILED";
+	case NSE_ERR_FW_API_VER:
+		return "ERR_FW_API_VER";
+	case NSE_ERR_NOMEM:
+		return "ERR_NO_MEMORY";
+	case NSE_ERR_CFG:
+		return "ERR_CFG";
+	case NSE_ERR_RANGE:
+		return "ERR_OUT_OF_RANGE";
+	case NSE_ERR_ALREADY_EXISTS:
+		return "ERR_ALREADY_EXISTS";
+	case NSE_ERR_DOES_NOT_EXIST:
+		return "ERR_DOES_NOT_EXIST";
+	case NSE_ERR_IN_USE:
+		return "ERR_IN_USE";
+	case NSE_ERR_MAX_LIMIT:
+		return "ERR_MAX_LIMIT";
+	case NSE_ERR_HIGH_RST_ON:
+		return "ERR_HIGH_RESET_ONGOING";
+	case NSE_ERR_HW_TABLE:
+		return "ERR_HW_TABLE";
+	case NSE_ERR_AGAIN:
+		return "ERR_AGAIN";
+	case NSE_ERR_BUSY:
+		return "ERR_BUSY";
+	case NSE_ERR_IN_PROG:
+		return "ERR_IN_PROGRESS";
+	case NSE_ERR_IO:
+		return "ERR_IO";
+	case NSE_ERR_FW_IN_UPDATE:
+		return "ERR_FW_IN_UPDATE";
+	case NSE_ERR_AQ_ERROR:
+		return "ERR_AQ_ERROR";
+	case NSE_ERR_AQ_TIMEOUT:
+		return "ERR_AQ_TIMEOUT";
+	case NSE_ERR_AQ_FULL:
+		return "ERR_AQ_FULL";
+	case NSE_ERR_AQ_NO_WORK:
+		return "ERR_AQ_NO_WORK";
+	case NSE_ERR_AQ_EMPTY:
+		return "ERR_AQ_EMPTY";
+	case NSE_ERR_AQ_FW_CRITICAL:
+		return "ERR_AQ_FW_CRITICAL";
+	default:
+		return "ERR_UNKNOWN";
+	}
+}
+
+/* AdminQ Error Codes */
+enum nse_aq_err {
+	NSE_AQ_RC_OK			= 0,	/* Success */
+	NSE_AQ_RC_EIO,				/* I/O error */
+	NSE_AQ_RC_EINVAL,			/* Invalid argument */
+	NSE_AQ_RC_ERANGE,			/* Parameter out of range */
+	NSE_AQ_RC_EPERM,			/* Operation not permitted */
+	NSE_AQ_RC_EFAULT,			/* Bad address */
+	NSE_AQ_RC_ENOENT,			/* No such element */
+	NSE_AQ_RC_EEXIST,			/* Object already exists */
+	NSE_AQ_RC_EAGAIN,			/* Try again */
+	NSE_AQ_RC_EBUSY,			/* Device or resource busy */
+	NSE_AQ_RC_ETIMEOUT = NSE_AQ_RC_EBUSY,
+	NSE_AQ_RC_EINPROGRESS,
+	NSE_AQ_RC_ENOMEM,			/* Out of memory */
+	NSE_AQ_RC_ENOSPC,			/* No space left or allocation failure */
+	NSE_AQ_RC_ENOTSUPP,
+	NSE_AQ_RC_EBADOP = NSE_AQ_RC_ENOTSUPP,
+
+	/* The range [96 - 127] starts here. */
+	NSE_AQ_RC_EACCES_FW_IN_UPDATE	= 127, /* FW live Update in progress */
+};
+
+/**
+ * nse_aq_err_to_status - convert AdminQ error code to status error code
+ * @aq_err: the AdminQ error code to convert
+ */
+static inline int nse_aq_err_to_status(int aq_err)
+{
+	switch (aq_err) {
+	case NSE_AQ_RC_OK:
+		return NSE_SUCCESS;
+	case NSE_AQ_RC_EIO:
+		return NSE_ERR_CFG;
+	case NSE_AQ_RC_EINVAL:
+		return NSE_ERR_PARAM;
+	case NSE_AQ_RC_ERANGE:
+		return NSE_ERR_RANGE;
+	case NSE_AQ_RC_EPERM:
+		return NSE_ERR_EPERM;
+	case NSE_AQ_RC_EFAULT:
+		return NSE_ERR_BAD_PTR;
+	case NSE_AQ_RC_ENOENT:
+		return NSE_ERR_DOES_NOT_EXIST;
+	case NSE_AQ_RC_EEXIST:
+		return NSE_ERR_ALREADY_EXISTS;
+	case NSE_AQ_RC_EAGAIN:
+		return NSE_ERR_AGAIN;
+	case NSE_AQ_RC_EBUSY:
+		return NSE_ERR_BUSY;
+	case NSE_AQ_RC_EINPROGRESS:
+		return NSE_ERR_IN_PROG;
+	case NSE_AQ_RC_ENOMEM:
+		return NSE_ERR_NOMEM;
+	case NSE_AQ_RC_ENOSPC:
+		return NSE_ERR_MAX_LIMIT;
+	case NSE_AQ_RC_ENOTSUPP:
+		return NSE_ERR_NOT_SUP;
+	case NSE_AQ_RC_EACCES_FW_IN_UPDATE:
+		return NSE_ERR_FW_IN_UPDATE;
+	default:
+		return NSE_ERR_CFG;
+	}
+}
+
+/* debug masks - set these bits in hw->debug_mask to control output */
+#define NSE_DBG_SYS			BIT_ULL(1)
+#define NSE_DBG_MISC			BIT_ULL(2)
+#define NSE_DBG_FW			BIT_ULL(3)
+#define NSE_DBG_LMAC_PHY		BIT_ULL(4)
+#define NSE_DBG_LAN			BIT_ULL(5)
+#define NSE_DBG_DCB			BIT_ULL(6)
+#define NSE_DBG_SCHED			BIT_ULL(7)
+#define NSE_DBG_RCF			BIT_ULL(8)
+#define NSE_DBG_PTP			BIT_ULL(9)
+#define NSE_DBG_SW			BIT_ULL(10)
+#define NSE_DBG_RDMA			BIT_ULL(11)
+#define NSE_DBG_NVM			BIT_ULL(12)
+#define NSE_DBG_SCHED_AQC		BIT_ULL(13)
+#define NSE_DBG_SRIOV			BIT_ULL(14)
+#define NSE_DBG_LMAC_PHY_DETAIL		BIT_ULL(15) /* for periodic logic */
+#define NSE_DBG_MISC_DETAIL		BIT_ULL(16)
+#define NSE_DBG_AQM_ERR			BIT_ULL(26)
+#define NSE_DBG_AQM_MSG			BIT_ULL(27)
+#define NSE_DBG_AQM_DESC		BIT_ULL(28)
+#define NSE_DBG_AQM_BUF			BIT_ULL(29)
+#define NSE_DBG_AQM_ALL			(NSE_DBG_AQM_ERR	| \
+					 NSE_DBG_AQM_MSG	| \
+					 NSE_DBG_AQM_DESC	| \
+					 NSE_DBG_AQM_BUF)
+#define NSE_DBG_USER			BIT_ULL(31)
+#define NSE_DBG_ALL			0xFFFFFFFFFFFFFFFFULL
+
+#endif /* _NSE_STATUS_H_ */
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index 3cd92d9bee..0ea1441a01 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -11,15 +11,25 @@ enum nse_probe_remove_state {
 	NSE_PROBE_REMOVE_STATE_IN_REMOVE = 2,
 };
 
+/* Bus parameters */
+struct nse_bus_info {
+	u16 device;
+	u8 func;
+	u8 bus_num;
+};
+
 /* Port hardware description */
 struct nse_hw {
 	u8 *hw_addr;
 
+	u64 debug_mask; /* NSE_DBG_XXX */
+
 	/* pci info */
 	u16 device_id;
 	u16 vendor_id;
 	u16 subsystem_device_id;
 	u16 subsystem_vendor_id;
+	struct nse_bus_info bus;
 
 	unsigned int probe_remove_state;
 };
-- 
2.51.0

