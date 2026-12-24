Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5FE606A31A
	for <dpdk-dev@archiver.kernel.org>; Thu, 24 Dec 2026 02:55:26 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 12CA24026F;
	Thu, 24 Dec 2026 03:55:06 +0100 (CET)
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
 by mails.dpdk.org (Postfix) with ESMTPS id A9DD7402B8
 for <dev@dpdk.org>; Thu, 24 Dec 2026 03:55:01 +0100 (CET)
X-QQ-mid: zesmtpgz5t1798080892t9eb15378
X-QQ-Originating-IP: fDI9yKucJifKxyC4IN5PX3CZiYqZfR9jdChyDB8aTMM=
Received: from lap-jiawenwu.trustnetic.com ( [115.192.4.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 24 Dec 2026 10:54:51 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9447490675057390540
EX-QQ-RecipientCnt: 3
From: Jiawen Wu <jiawenwu@trustnetic.com>
To: dev@dpdk.org,
	Stephen Hemminger <stephen@networkplumber.org>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>
Subject: [RFC PATCH 05/29] net/nse: add device capability discovery and hw
 config
Date: Thu, 24 Dec 2026 10:54:08 +0800
Message-Id: <20261224025432.17972-6-jiawenwu@trustnetic.com>
X-Mailer: git-send-email 2.21.0.windows.1
In-Reply-To: <20261224025432.17972-1-jiawenwu@trustnetic.com>
References: <20261224025432.17972-1-jiawenwu@trustnetic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:trustnetic.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: Mm/8i8/T4ynerTpOmGAZ8iUhkh/4pOtFkh/3IGEKDA31hjL6k6WcBkrt
 0hrY8HvNyJ5wL3Xvw5MqvUQCDGlfqHDo+d9ggdMR7ShjXW+d/QqZNRGWx++1m/QtnFOjol3
 tfrQiZn4MPRTQZUJpHuonRY5c9j7YkeKOp5Mm+KKWF6Fz9YsPTDFC+JgKruC1Bi3/YgEUo0
 7U4XzXZ497nW+nHWkYMtxa86B08WbkXsUyLoAHijHqvIcNd4ry2PJkpFPLnTP3cMdmS4QkX
 fyXAYDhDb1jDcVkc1KkVo0niy0eFdwnIbECWempnedMRd45p/Ebgho+TWAnT4z5WuAO1mqc
 yrjI4wagLkm2iwoStGvcJu55zFF2SDht8DiNOUf1OzptqkFrDIf1j6tJYpwl4wZlwlCauXN
 +9gxU9VculQunKeKg+BnA/XPUfLdT9XtLmL+PjmiCLKferDSNZArRgr5nBBObUr03/1Flb5
 GNS8xH/2JjEA5lq+ZVpel+bNJMw5AwDuXFrhppw5DO2bWBL7ZLWMHRofH8hp24dRkg16bp2
 1JruSmR+ccSWb7T+wPC/DkfoppdhtkAHaMlVjulevw/3PboJZwas60+COjMd9xBnTRsLOVF
 VwS1AU5f4TfTX9lixTsHe78xV/IMKp38Q6ht+rXcRsgrjfn6grhPsqKSXGtxyeL3T4q90q/
 aRuvQlWP2x/DO7PU/W3tVuRTvjjwXcbqUmWS12MXv+xKIH2OzrGDfXBPWWSNhQ84ZmzUsQv
 7F8lzxAQfcQlhWgrRkEDIIZENG/QuGwpcEPRb0YMgShfVQ/cs0dptr7zXiBY4EO84rculkq
 X4S9RZll5MowX7bbTsT8VSdYT1LTxW9+nuF86LRdIEBfmgGbMPDuE/cyrDUIEztgYNkucOB
 ID0pfxX9d9Yowo4yhog7egmysm0NfkspJFWkEJ7c/ceD4ThiI6icp4cCe2HRIE3o8Lm5ngy
 cFtzeAxVt57VHEx+9N0jp7quJAeVUrF/3U+JuwLaMLLW6SPStVI11UR3zyWbvji6Wpq0wQo
 2A6BLijtyAbeKhbyiiwboBEpeCkurgIqaarbwA7lyq758pl1saUSWE1h2V7a5Y1OzJN7lNd
 Q==
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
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

Query the firmware for the capabilities of this PF, then initialize the
per-MAC hardware and firmware configuration.

Signed-off-by: Jiawen Wu <jiawenwu@trustnetic.com>
---
 drivers/net/nse/meson.build           |   2 +
 drivers/net/nse/nse_adminq.h          |  48 ++++
 drivers/net/nse/nse_bitops.h          | 351 ++++++++++++++++++++++++++
 drivers/net/nse/nse_common.c          | 300 ++++++++++++++++++++++
 drivers/net/nse/nse_common.h          |   5 +
 drivers/net/nse/nse_fw_conf.c         |  44 ++++
 drivers/net/nse/nse_fw_conf.h         |  18 ++
 drivers/net/nse/nse_hw_conf.c         | 189 ++++++++++++++
 drivers/net/nse/nse_hw_conf.h         |  82 ++++++
 drivers/net/nse/nse_hw_conf_am_asic.h |  58 +++++
 drivers/net/nse/nse_hw_conf_am_fpga.h |  47 ++++
 drivers/net/nse/nse_hw_conf_ms.h      |  34 +++
 drivers/net/nse/nse_type.h            | 103 ++++++++
 13 files changed, 1281 insertions(+)
 create mode 100644 drivers/net/nse/nse_bitops.h
 create mode 100644 drivers/net/nse/nse_fw_conf.c
 create mode 100644 drivers/net/nse/nse_fw_conf.h
 create mode 100644 drivers/net/nse/nse_hw_conf.c
 create mode 100644 drivers/net/nse/nse_hw_conf.h
 create mode 100644 drivers/net/nse/nse_hw_conf_am_asic.h
 create mode 100644 drivers/net/nse/nse_hw_conf_am_fpga.h
 create mode 100644 drivers/net/nse/nse_hw_conf_ms.h

diff --git a/drivers/net/nse/meson.build b/drivers/net/nse/meson.build
index b82e9dead4..5ab2eb5286 100644
--- a/drivers/net/nse/meson.build
+++ b/drivers/net/nse/meson.build
@@ -7,6 +7,8 @@ sources = files(
         'nse_mem.c',
         'nse_aqm.c',
         'nse_fwmng.c',
+        'nse_hw_conf.c',
+        'nse_fw_conf.c',
 )
 
 deps += ['hash', 'net']
diff --git a/drivers/net/nse/nse_adminq.h b/drivers/net/nse/nse_adminq.h
index 3bec5c06a4..ae20ebe665 100644
--- a/drivers/net/nse/nse_adminq.h
+++ b/drivers/net/nse/nse_adminq.h
@@ -92,6 +92,53 @@ struct __rte_packed_begin nse_aqc_xchg_sw_fw_ver {
 	__le32 refused_by_fw;
 } __rte_packed_end;
 
+struct __rte_packed_begin nse_aqc_discover_cap_elem {
+	__le16 cap_id;		/* capability ID */
+	u8 major_ver;		/* currently, not used at all. */
+	u8 minor_ver;
+	union {
+		struct __rte_packed_begin {
+			__le32 val0;	/* depending on specific capability */
+			__le32 val1;
+			__le32 val2;
+		} __rte_packed_end;
+		struct __rte_packed_begin {
+			__le32 val32;
+			__le32 val64;
+		} __rte_packed_end;
+	};
+} __rte_packed_end;
+
+enum nse_aqc_discover_cap_elem_id {
+	NSE_AQC_CAP_ID_BASIC		= 0,
+	NSE_AQC_CAP_ID_VSI_SPACE,
+	NSE_AQC_CAP_ID_LANRXQ_SPACE,
+	NSE_AQC_CAP_ID_LANTXQ_SPACE,
+	NSE_AQC_CAP_ID_IRQ_SPACE,
+	NSE_AQC_CAP_ID_VF_SPACE,
+	NSE_AQC_CAP_ID_LAN_TX_CQ_SPACE,
+	NSE_AQC_CAP_ID_RDMA_QSET_SPACE,
+	NSE_AQC_CAP_ID_HW_PLATFORM,
+	NSE_AQC_CAP_ID_LINK_TYPES_SPEEDS,
+	NSE_AQC_CAP_ID_MAX,
+};
+
+/* struct for cmd: NSE_AQ_OPC_DISCOVER_FUNC_CAPS */
+struct __rte_packed_begin nse_aqc_discover_func_caps {
+	/*
+	 * Number of capability elements. For input, specify how many elements
+	 * can be written in caps[]. For output, the actual element count
+	 * written back by FW.
+	 */
+	__le32 count;
+	struct nse_aqc_discover_cap_elem caps[0];
+} __rte_packed_end;
+
+/* Capability elements that fit in an NSE_AQ_MAX_BUF_LEN response buffer. */
+#define NSE_AQC_DISCOVER_CAP_ELEMS_MAX \
+	((NSE_AQ_MAX_BUF_LEN - sizeof(__le32)) / \
+	 sizeof(struct nse_aqc_discover_cap_elem))
+
 enum nse_adminq_opc_category {
 	NSE_AQ_OPC_CATEGORY_BASIC	= 0x0,
 	NSE_AQ_OPC_CATEGORY_MISC	= 0x1,
@@ -111,6 +158,7 @@ enum nse_adminq_opc_category_basic_subcodes {
 	NSE_AQ_OPC_XCHG_SW_FW_VER		= 0x1,
 	NSE_AQ_OPC_PING_FW			= 0x2,
 	NSE_AQ_OPC_Q_SHUTDOWN			= 0x3,
+	NSE_AQ_OPC_DISCOVER_FUNC_CAPS		= 0x4,
 	NSE_AQ_OPC_CATEGORY_BASIC_MAX,
 };
 
diff --git a/drivers/net/nse/nse_bitops.h b/drivers/net/nse/nse_bitops.h
new file mode 100644
index 0000000000..a52d138f3e
--- /dev/null
+++ b/drivers/net/nse/nse_bitops.h
@@ -0,0 +1,351 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_BITOPS_H_
+#define _NSE_BITOPS_H_
+
+#include <rte_bitops.h>
+
+/* Define the size of the bitmap chunk */
+typedef u32 nse_bitmap_t;
+
+#define BITS_PER_BYTE		8
+#define DIVIDE_AND_ROUND_UP(a, b) (((a) + (b) - 1) / (b))
+
+/* Number of bits per bitmap chunk */
+#define BITS_PER_CHUNK		(BITS_PER_BYTE * sizeof(nse_bitmap_t))
+/* Determine which chunk a bit belongs in */
+#define BIT_CHUNK(nr)		((nr) / BITS_PER_CHUNK)
+/* How many chunks are required to store this many bits */
+#define BITS_TO_CHUNKS(sz)	DIVIDE_AND_ROUND_UP((sz), BITS_PER_CHUNK)
+/* Which bit inside a chunk this bit corresponds to */
+#define BIT_IN_CHUNK(nr)	((nr) % BITS_PER_CHUNK)
+/* How many bits are valid in the last chunk, assumes nr > 0 */
+#define LAST_CHUNK_BITS(nr)	((((nr) - 1) % BITS_PER_CHUNK) + 1)
+/* Generate a bitmask of valid bits in the last chunk, assumes nr > 0 */
+#define LAST_CHUNK_MASK(nr)	(((nse_bitmap_t)~0) >> \
+				 (BITS_PER_CHUNK - LAST_CHUNK_BITS(nr)))
+
+#define nse_declare_bitmap(A, sz) \
+	nse_bitmap_t A[BITS_TO_CHUNKS(sz)]
+
+/*
+ * These bitmaps are shared between control paths and interrupt/service
+ * contexts, so all accesses go through the EAL atomic bit operations.
+ * A bit taken as a guard uses acquire ordering, a bit being published or
+ * released uses release ordering, and a plain flag read uses relaxed
+ * ordering.
+ */
+
+/**
+ * nse_is_bit_set - Check state of a bit in a bitmap
+ * @nr: the bit to check
+ * @bitmap: the bitmap to check
+ *
+ * Returns true if bit nr of bitmap is set. False otherwise. Assumes that nr
+ * is less than the size of the bitmap.
+ */
+static inline bool nse_is_bit_set(u16 nr, const nse_bitmap_t *bitmap)
+{
+	return rte_bit_atomic_test(&bitmap[BIT_CHUNK(nr)], BIT_IN_CHUNK(nr),
+				   rte_memory_order_relaxed);
+}
+
+/**
+ * nse_clear_bit - Clear a bit in a bitmap
+ * @bitmap: the bitmap to change
+ * @nr: the bit to change
+ *
+ * Clears the bit nr in bitmap. Assumes that nr is less than the size of the
+ * bitmap.
+ */
+static inline void nse_clear_bit(u16 nr, nse_bitmap_t *bitmap)
+{
+	rte_bit_atomic_clear(&bitmap[BIT_CHUNK(nr)], BIT_IN_CHUNK(nr),
+			     rte_memory_order_release);
+}
+
+/**
+ * nse_set_bit - Set a bit in a bitmap
+ * @bitmap: the bitmap to change
+ * @nr: the bit to change
+ *
+ * Sets the bit nr in bitmap. Assumes that nr is less than the size of the
+ * bitmap.
+ */
+static inline void nse_set_bit(u16 nr, nse_bitmap_t *bitmap)
+{
+	rte_bit_atomic_set(&bitmap[BIT_CHUNK(nr)], BIT_IN_CHUNK(nr),
+			   rte_memory_order_release);
+}
+
+/**
+ * nse_test_and_clear_bit - Atomically clear a bit and return the old bit value
+ * @nr: the bit to change
+ * @bitmap: the bitmap to change
+ *
+ * Check and clear the bit nr in bitmap. Assumes that nr is less than the size
+ * of the bitmap.
+ */
+static inline bool
+nse_test_and_clear_bit(u16 nr, nse_bitmap_t *bitmap)
+{
+	return rte_bit_atomic_test_and_clear(&bitmap[BIT_CHUNK(nr)],
+					     BIT_IN_CHUNK(nr),
+					     rte_memory_order_acquire);
+}
+
+/**
+ * nse_test_and_set_bit - Atomically set a bit and return the old bit value
+ * @nr: the bit to change
+ * @bitmap: the bitmap to change
+ *
+ * Check and set the bit nr in bitmap. Assumes that nr is less than the size of
+ * the bitmap.
+ */
+static inline bool
+nse_test_and_set_bit(u16 nr, nse_bitmap_t *bitmap)
+{
+	return rte_bit_atomic_test_and_set(&bitmap[BIT_CHUNK(nr)],
+					   BIT_IN_CHUNK(nr),
+					   rte_memory_order_acquire);
+}
+
+/* nse_zero_bitmap - set bits of bitmap to zero.
+ * @bmp: bitmap to set zeros
+ * @size: Size of the bitmaps in bits
+ *
+ * Set all of the bits in a bitmap to zero. Note that this function assumes it
+ * operates on an nse_bitmap_t which was declared using nse_declare_bitmap. It
+ * will zero every bit in the last chunk, even if those bits are beyond the
+ * size.
+ */
+static inline void nse_zero_bitmap(nse_bitmap_t *bmp, u16 size)
+{
+	memset(bmp, 0, BITS_TO_CHUNKS(size) * sizeof(nse_bitmap_t));
+}
+
+/**
+ * nse_and_bitmap - bitwise AND 2 bitmaps and store result in dst bitmap
+ * @dst: Destination bitmap that receive the result of the operation
+ * @bmp1: The first bitmap to intersect
+ * @bmp2: The second bitmap to intersect wit the first
+ * @size: Size of the bitmaps in bits
+ *
+ * This function performs a bitwise AND on two "source" bitmaps of the same size
+ * and stores the result to "dst" bitmap. The "dst" bitmap must be of the same
+ * size as the "source" bitmaps to avoid buffer overflows. This function returns
+ * a non-zero value if at least one bit location from both "source" bitmaps is
+ * non-zero.
+ */
+static inline int
+nse_and_bitmap(nse_bitmap_t *dst, const nse_bitmap_t *bmp1,
+	       const nse_bitmap_t *bmp2, u16 size)
+{
+	nse_bitmap_t res = 0, mask;
+	u16 i;
+
+	/* Handle all but the last chunk */
+	for (i = 0; i < BITS_TO_CHUNKS(size) - 1; i++) {
+		dst[i] = bmp1[i] & bmp2[i];
+		res |= dst[i];
+	}
+
+	/* We want to take care not to modify any bits outside of the bitmap
+	 * size, even in the destination bitmap. Thus, we won't directly
+	 * assign the last bitmap, but instead use a bitmask to ensure we only
+	 * modify bits which are within the size, and leave any bits above the
+	 * size value alone.
+	 */
+	mask = LAST_CHUNK_MASK(size);
+	dst[i] = (dst[i] & ~mask) | ((bmp1[i] & bmp2[i]) & mask);
+	res |= dst[i] & mask;
+
+	return res != 0;
+}
+
+/**
+ * nse_or_bitmap - bitwise OR 2 bitmaps and store result in dst bitmap
+ * @dst: Destination bitmap that receive the result of the operation
+ * @bmp1: The first bitmap to intersect
+ * @bmp2: The second bitmap to intersect wit the first
+ * @size: Size of the bitmaps in bits
+ *
+ * This function performs a bitwise OR on two "source" bitmaps of the same size
+ * and stores the result to "dst" bitmap. The "dst" bitmap must be of the same
+ * size as the "source" bitmaps to avoid buffer overflows.
+ */
+static inline void
+nse_or_bitmap(nse_bitmap_t *dst, const nse_bitmap_t *bmp1,
+	      const nse_bitmap_t *bmp2, u16 size)
+{
+	nse_bitmap_t mask;
+	u16 i;
+
+	/* Handle all but last chunk */
+	for (i = 0; i < BITS_TO_CHUNKS(size) - 1; i++)
+		dst[i] = bmp1[i] | bmp2[i];
+
+	/* We want to only OR bits within the size. Furthermore, we also do
+	 * not want to modify destination bits which are beyond the specified
+	 * size. Use a bitmask to ensure that we only modify the bits that are
+	 * within the specified size.
+	 */
+	mask = LAST_CHUNK_MASK(size);
+	dst[i] = (dst[i] & ~mask) | ((bmp1[i] | bmp2[i]) & mask);
+}
+
+/**
+ * nse_xor_bitmap - bitwise XOR 2 bitmaps and store result in dst bitmap
+ * @dst: Destination bitmap that receive the result of the operation
+ * @bmp1: The first bitmap of XOR operation
+ * @bmp2: The second bitmap to XOR with the first
+ * @size: Size of the bitmaps in bits
+ *
+ * This function performs a bitwise XOR on two "source" bitmaps of the same size
+ * and stores the result to "dst" bitmap. The "dst" bitmap must be of the same
+ * size as the "source" bitmaps to avoid buffer overflows.
+ */
+static inline void
+nse_xor_bitmap(nse_bitmap_t *dst, const nse_bitmap_t *bmp1,
+	       const nse_bitmap_t *bmp2, u16 size)
+{
+	nse_bitmap_t mask;
+	u16 i;
+
+	/* Handle all but last chunk */
+	for (i = 0; i < BITS_TO_CHUNKS(size) - 1; i++)
+		dst[i] = bmp1[i] ^ bmp2[i];
+
+	/* We want to only XOR bits within the size. Furthermore, we also do
+	 * not want to modify destination bits which are beyond the specified
+	 * size. Use a bitmask to ensure that we only modify the bits that are
+	 * within the specified size.
+	 */
+	mask = LAST_CHUNK_MASK(size);
+	dst[i] = (dst[i] & ~mask) | ((bmp1[i] ^ bmp2[i]) & mask);
+}
+
+/**
+ * nse_find_next_bit - Find the index of the next set bit of a bitmap
+ * @bitmap: the bitmap to scan
+ * @size: the size in bits of the bitmap
+ * @offset: the offset to start at
+ *
+ * Scans the bitmap and returns the index of the first set bit which is equal
+ * to or after the specified offset. Will return size if no bits are set.
+ */
+static inline u16
+nse_find_next_bit(const nse_bitmap_t *bitmap, u16 size, u16 offset)
+{
+	u32 bit;
+	u16 i;
+
+	if (offset >= size)
+		return size;
+
+	/* Handle the chunk holding the offset separately: drop the bits below
+	 * the offset before looking for the first set one.
+	 */
+	i = BIT_CHUNK(offset);
+	if (bitmap[i] != 0) {
+		nse_bitmap_t word = bitmap[i] >> BIT_IN_CHUNK(offset);
+
+		if (word != 0) {
+			bit = (u32)i * BITS_PER_CHUNK + BIT_IN_CHUNK(offset) +
+			      rte_bsf32(word);
+			return (u16)RTE_MIN(bit, size);
+		}
+	}
+
+	/* Now we handle the remaining chunks, if any */
+	for (i++; i < BITS_TO_CHUNKS(size); i++) {
+		if (bitmap[i] != 0) {
+			bit = (u32)i * BITS_PER_CHUNK + rte_bsf32(bitmap[i]);
+			return (u16)RTE_MIN(bit, size);
+		}
+	}
+	return size;
+}
+
+/**
+ * nse_find_first_bit - Find the index of the first set bit of a bitmap
+ * @bitmap: the bitmap to scan
+ * @size: the size in bits of the bitmap
+ *
+ * Scans the bitmap and returns the index of the first set bit. Will return
+ * size if no bits are set.
+ */
+static inline u16 nse_find_first_bit(const nse_bitmap_t *bitmap, u16 size)
+{
+	return nse_find_next_bit(bitmap, size, 0);
+}
+
+#define nse_for_each_set_bit(_bitpos, _addr, _maxlen)	\
+	for ((_bitpos) = nse_find_first_bit((_addr), (_maxlen)); \
+	     (_bitpos) < (_maxlen); \
+	     (_bitpos) = nse_find_next_bit((_addr), (_maxlen), (_bitpos) + 1))
+
+/**
+ * nse_is_any_bit_set - Return true of any bit in the bitmap is set
+ * @bitmap: the bitmap to check
+ * @size: the size of the bitmap
+ *
+ * Equivalent to checking if nse_find_first_bit returns a value less than the
+ * bitmap size.
+ */
+static inline bool nse_is_any_bit_set(nse_bitmap_t *bitmap, u16 size)
+{
+	return nse_find_first_bit(bitmap, size) < size;
+}
+
+/**
+ * nse_bitmap_set - set a number of bits in bitmap from a starting position
+ * @dst: bitmap destination
+ * @pos: first bit position to set
+ * @num_bits: number of bits to set
+ *
+ * This function sets bits in a bitmap from pos to (pos + num_bits) - 1.
+ * Note that this function assumes it is operating on a bitmap declared using
+ * nse_declare_bitmap.
+ */
+static inline void
+nse_bitmap_set(nse_bitmap_t *dst, u16 pos, u16 num_bits)
+{
+	u16 i;
+
+	for (i = pos; i < pos + num_bits; i++)
+		nse_set_bit(i, dst);
+}
+
+/**
+ * nse_bitmap_hweight - hamming weight of bitmap
+ * @bm: bitmap pointer
+ * @size: size of bitmap (in bits)
+ *
+ * This function determines the number of set bits in a bitmap.
+ * Note that this function assumes it is operating on a bitmap declared using
+ * nse_declare_bitmap.
+ */
+static inline int
+nse_bitmap_hweight(nse_bitmap_t *bm, u16 size)
+{
+	u16 i, chunks = BITS_TO_CHUNKS(size);
+	int count = 0;
+
+	for (i = 0; i < chunks; i++) {
+		nse_bitmap_t word = bm[i];
+
+		/* Bits beyond the bitmap size are never set by nse_set_bit(),
+		 * but the last chunk may carry unused bits from a previous
+		 * wider use, so mask them off.
+		 */
+		if (i == chunks - 1)
+			word &= LAST_CHUNK_MASK(size);
+		count += rte_popcount32(word);
+	}
+
+	return count;
+}
+
+#endif /* _NSE_BITOPS_H_ */
diff --git a/drivers/net/nse/nse_common.c b/drivers/net/nse/nse_common.c
index 7408ffacef..e16ac639be 100644
--- a/drivers/net/nse/nse_common.c
+++ b/drivers/net/nse/nse_common.c
@@ -2,6 +2,7 @@
 /* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
 
 #include "nse_osdep.h"
+#include "nse_devids.h"
 #include "nse_hw_reg.h"
 #include "nse_status.h"
 #include "nse_type.h"
@@ -9,6 +10,27 @@
 #include "nse_fwmng.h"
 #include "nse_common.h"
 
+static int nse_set_mac_type(struct nse_hw *hw)
+{
+	if (hw->vendor_id != PCI_VENDOR_ID_WANGXUN)
+		return NSE_ERR_DEV_NOT_SUP;
+
+	if (hw->device_id == NSE_DEV_ID_AMBER_FPGA ||
+		hw->device_id == NSE_DEV_ID_AMBER_FDBTACXX ||
+		hw->device_id == NSE_DEV_ID_AMBER_FDBTACRX ||
+		hw->device_id == NSE_DEV_ID_AMBER_DDATACRX ||
+		hw->device_id == NSE_DEV_ID_AMBER_DDATAIRX ||
+		hw->device_id == NSE_DEV_ID_AMBER_FQATACRX ||
+		hw->device_id == NSE_DEV_ID_AMBER_DQATACXX)
+		hw->mac_type = NSE_MAC_TYPE_AMBER;
+	else if (hw->device_id == NSE_DEV_ID_MOONSTONE)
+		hw->mac_type = NSE_MAC_TYPE_MOONSTONE;
+	else
+		return NSE_ERR_DEV_NOT_SUP;
+
+	return NSE_SUCCESS;
+}
+
 static int nse_reset_wait_complete(struct nse_hw *hw, u16 wait_flags)
 {
 	u16 high_reset_wait_timeout, pf_reset_wait_timeout;
@@ -124,11 +146,259 @@ static int nse_pf_reset(struct nse_hw *hw)
 	return nse_reset_wait_complete(hw, reset_wait_flags);
 }
 
+/**
+ * nse_aq_discover_func_caps
+ * @hw: pointer to the HW struct
+ *
+ * Send cmd: nse_aqc_opc_discover_func_caps to FW
+ * Caller should provide buf and buf_size as IN/OUT arguments.
+ */
+static int
+nse_aq_discover_func_caps(struct nse_hw *hw, void *buf, u16 buf_size)
+{
+	struct nse_aq_desc desc;
+
+	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_BASIC,
+			      NSE_AQ_OPC_DISCOVER_FUNC_CAPS);
+
+	return nse_aq_send_cmd(hw, &desc, buf, buf_size);
+}
+
+static int
+nse_parse_func_caps(struct nse_hw *hw,
+		    struct nse_aqc_discover_func_caps *aqc_func_caps)
+{
+	u32 cap_elem_count = le32_to_cpu(aqc_func_caps->count);
+	struct nse_hw_func_caps *func_caps = &hw->func_caps;
+	struct nse_aqc_discover_cap_elem *cap_elem = NULL;
+	u16 cap_elem_id = 0;
+	u32 val = 0;
+	u32 i = 0;
+
+	memset(func_caps, 0, sizeof(hw->func_caps));
+
+	if (cap_elem_count == 0 || cap_elem_count > NSE_AQC_DISCOVER_CAP_ELEMS_MAX)
+		return NSE_ERR_INVAL_SIZE;
+
+	for (i = 0; i < cap_elem_count; i++) {
+		cap_elem = &aqc_func_caps->caps[i];
+		cap_elem_id = le16_to_cpu(cap_elem->cap_id);
+
+		if (cap_elem_id == NSE_AQC_CAP_ID_BASIC) {
+			val = le32_to_cpu(cap_elem->val0);
+			func_caps->pcore_id	= NSE_G(val, 0xF, 0);
+			func_caps->pcore_pf_id	= NSE_G(val, 0xF, 4);
+			func_caps->dma_id	= NSE_G(val, 0xF, 8);
+			func_caps->dma_pf_id	= NSE_G(val, 0xF, 12);
+			func_caps->chan_id	= NSE_G(val, 0xF, 16);
+			func_caps->chan_pf_id	= NSE_G(val, 0xF, 20);
+			func_caps->lan_id	= NSE_G(val, 0xF, 24);
+			func_caps->pf_type	= NSE_G(val, 0xF, 28);
+
+			val = le32_to_cpu(cap_elem->val1);
+			func_caps->lan_bitmap        = NSE_G(val, 0xF, 0);
+			func_caps->pcore_0_pf_bitmap = NSE_G(val, 0xF, 8);
+			func_caps->pcore_1_pf_bitmap = NSE_G(val, 0xF, 16);
+			if (!func_caps->pcore_id)
+				func_caps->cur_pcore_pf_bitmap = func_caps->pcore_0_pf_bitmap;
+			else
+				func_caps->cur_pcore_pf_bitmap = func_caps->pcore_1_pf_bitmap;
+		} else if (cap_elem_id == NSE_AQC_CAP_ID_VSI_SPACE) {
+			func_caps->vsi_space_valid = le32_to_cpu(cap_elem->val0) & 0x1;
+			func_caps->first_vsi = le32_to_cpu(cap_elem->val1) & 0xFF;
+			func_caps->last_vsi = le32_to_cpu(cap_elem->val2) & 0xFF;
+		} else if (cap_elem_id == NSE_AQC_CAP_ID_LANRXQ_SPACE) {
+			func_caps->lanrxq_space_valid = le32_to_cpu(cap_elem->val0) & 0x1;
+			func_caps->first_lanrxq = le32_to_cpu(cap_elem->val1) & 0xFFFF;
+			func_caps->last_lanrxq = le32_to_cpu(cap_elem->val2) & 0xFFFF;
+		} else if (cap_elem_id == NSE_AQC_CAP_ID_LANTXQ_SPACE) {
+			func_caps->lantxq_space_valid = le32_to_cpu(cap_elem->val0) & 0x1;
+			func_caps->first_lantxq = le32_to_cpu(cap_elem->val1) & 0xFFFF;
+			func_caps->last_lantxq = le32_to_cpu(cap_elem->val2) & 0xFFFF;
+		} else if (cap_elem_id == NSE_AQC_CAP_ID_IRQ_SPACE) {
+			func_caps->irq_space_valid = le32_to_cpu(cap_elem->val0) & 0x1;
+			func_caps->first_irq = le32_to_cpu(cap_elem->val1) & 0xFFFF;
+			func_caps->last_irq = le32_to_cpu(cap_elem->val2) & 0xFFFF;
+		} else if (cap_elem_id == NSE_AQC_CAP_ID_VF_SPACE) {
+			func_caps->vf_space_valid = le32_to_cpu(cap_elem->val0) & 0x1;
+			func_caps->first_vf = le32_to_cpu(cap_elem->val1) & 0xFF;
+			func_caps->vf_num = le32_to_cpu(cap_elem->val2) & 0xFF;
+		} else if (cap_elem_id == NSE_AQC_CAP_ID_LAN_TX_CQ_SPACE) {
+			func_caps->lan_txcq_space_valid = le32_to_cpu(cap_elem->val0) & 0x1;
+			func_caps->first_lan_txcq = le32_to_cpu(cap_elem->val1) & 0xFFFF;
+			func_caps->last_lan_txcq = le32_to_cpu(cap_elem->val2) & 0xFFFF;
+		} else if (cap_elem_id == NSE_AQC_CAP_ID_RDMA_QSET_SPACE) {
+			func_caps->rdma_qset_space_valid = le32_to_cpu(cap_elem->val0) & 0x1;
+			func_caps->first_rdma_qset = le32_to_cpu(cap_elem->val1) & 0xFFFF;
+			func_caps->last_rdma_qset = le32_to_cpu(cap_elem->val2) & 0xFFFF;
+		} else if (cap_elem_id == NSE_AQC_CAP_ID_HW_PLATFORM) {
+			func_caps->hw_platform_valid = le32_to_cpu(cap_elem->val0) & 0x1;
+			func_caps->hw_platform = le32_to_cpu(cap_elem->val1);
+		} else if (cap_elem_id == NSE_AQC_CAP_ID_LINK_TYPES_SPEEDS) {
+			func_caps->supported_link_types_speeds_from_fw = 1;
+			func_caps->supported_link_speeds = le32_to_cpu(cap_elem->val32);
+			func_caps->supported_link_types = le64_to_cpu(cap_elem->val64);
+		} else {
+			nse_info(hw, "unknown func_cap element ID: %d",
+				 cap_elem_id);
+		}
+	}
+
+	func_caps->func_caps_valid = true;
+	return NSE_SUCCESS;
+}
+
+/**
+ * nse_get_caps
+ * @hw: pointer to the HW struct
+ *
+ * Send the cmd: nse_aqc_opc_discover_func_caps to FW
+ * Parse the response, and init nse_hw -> struct nse_hw_func_caps func_caps
+ */
+static int nse_get_caps(struct nse_hw *hw)
+{
+	struct nse_aqc_discover_func_caps *aqc_func_caps = NULL;
+	u32 cap_elem_count = 0;
+	int status;
+
+	aqc_func_caps = rte_zmalloc(NULL, NSE_AQ_MAX_BUF_LEN, 0);
+	if (!aqc_func_caps)
+		return NSE_ERR_NOMEM;
+
+	cap_elem_count = NSE_AQC_DISCOVER_CAP_ELEMS_MAX;
+
+	aqc_func_caps->count = cpu_to_le32(cap_elem_count);
+
+	status = nse_aq_discover_func_caps(hw, aqc_func_caps,
+					   NSE_AQ_MAX_BUF_LEN);
+	if (!status)
+		status = nse_parse_func_caps(hw, aqc_func_caps);
+
+	rte_free(aqc_func_caps);
+
+	return status;
+}
+
+static int
+nse_sanity_check_caps(struct nse_hw *hw)
+{
+	struct nse_hw_func_caps *func_caps = &hw->func_caps;
+	struct nse_hw_conf *hw_conf = &hw->hw_conf;
+	int status = NSE_SUCCESS;
+	u8 peer_lan_id = 0;
+
+	if (!func_caps->func_caps_valid) {
+		nse_err(hw, "the whole func_caps_valid = FALSE");
+		status = NSE_ERR_PARAM;
+	}
+
+	/* copy these fields from func_caps to hw, for later runtime easy reference */
+	hw->pcore_id		= func_caps->pcore_id;
+	hw->pcore_pf_id		= func_caps->pcore_pf_id;
+	hw->dma_id		= func_caps->dma_id;
+	hw->dma_pf_id		= func_caps->dma_pf_id;
+	hw->chan_id		= func_caps->chan_id;
+	hw->chan_pf_id		= func_caps->chan_pf_id;
+	hw->lan_id		= func_caps->lan_id;
+	hw->lan_bitmap		= func_caps->lan_bitmap;
+	hw->cur_pcore_pf_bitmap = func_caps->cur_pcore_pf_bitmap;
+
+	hw->pf_type		= func_caps->pf_type;
+	if (hw->pf_type == NSE_PF_TYPE_MH_DPU_SECONDARY)
+		hw->is_mh_dpu_secondary_pf = true;
+	else
+		hw->is_mh_dpu_secondary_pf = false;
+
+	/* shortcut for future check */
+	if (hw->lan_id & 0x1)
+		peer_lan_id = hw->lan_id & ~(0x1);
+	else
+		peer_lan_id = hw->lan_id | 0x1;
+
+	if (hw->lan_bitmap & (1 << peer_lan_id))
+		hw->is_only_lan_in_chan = false;
+	else
+		hw->is_only_lan_in_chan = true;
+
+	if (hw->mac_type == NSE_MAC_TYPE_MOONSTONE)
+		hw->is_only_lan_in_chan = true;
+
+	if (!func_caps->vsi_space_valid ||
+	    func_caps->first_vsi > func_caps->last_vsi ||
+	    (func_caps->last_vsi - func_caps->first_vsi) >= hw_conf->max_vsi_space) {
+		nse_err(hw, "vsi_space_valid=%d, first_vsi=%d, last_vsi=%d",
+			func_caps->vsi_space_valid,
+			func_caps->first_vsi, func_caps->last_vsi);
+		status = NSE_ERR_PARAM;
+	}
+
+	if (!func_caps->lanrxq_space_valid ||
+	    func_caps->first_lanrxq > func_caps->last_lanrxq ||
+	    (func_caps->last_lanrxq - func_caps->first_lanrxq) >= hw_conf->max_lan_rxq_space) {
+		nse_err(hw,
+			"lanrxq_space_valid=%d, first_lanrxq=%d, last_lanrxq=%d",
+			func_caps->lanrxq_space_valid,
+			func_caps->first_lanrxq, func_caps->last_lanrxq);
+		status = NSE_ERR_PARAM;
+	}
+
+	if (!func_caps->lantxq_space_valid ||
+	    func_caps->first_lantxq > func_caps->last_lantxq ||
+	    (func_caps->last_lantxq - func_caps->first_lantxq) >= hw_conf->max_lan_txq_space) {
+		nse_err(hw,
+			"lantxq_space_valid=%d, first_lantxq=%d, last_lantxq=%d",
+			func_caps->lantxq_space_valid,
+			func_caps->first_lantxq, func_caps->last_lantxq);
+		status = NSE_ERR_PARAM;
+	}
+
+	/* need symmetric lan-rxq/txq space */
+	if (func_caps->first_lanrxq != func_caps->first_lantxq ||
+	    func_caps->last_lanrxq != func_caps->last_lantxq) {
+		nse_err(hw, "lan rxq / txq space not symmetric");
+		nse_err(hw, "\tfirst_lanrxq=%d, last_lanrxq=%d",
+			func_caps->first_lanrxq, func_caps->last_lanrxq);
+		nse_err(hw, "\tfirst_lantxq=%d, last_lantxq=%d",
+			func_caps->first_lantxq, func_caps->last_lantxq);
+		status = NSE_ERR_PARAM;
+	}
+
+	if (!func_caps->irq_space_valid ||
+	    func_caps->first_irq > func_caps->last_irq ||
+	    (func_caps->last_irq - func_caps->first_irq) >= hw_conf->max_irq_space) {
+		nse_err(hw, "irq_space_valid=%d, first_irq=%d, last_irq=%d",
+			func_caps->irq_space_valid, func_caps->first_irq,
+			func_caps->last_irq);
+		status = NSE_ERR_PARAM;
+	}
+
+	if (func_caps->lan_txcq_space_valid &&
+	    (func_caps->first_lan_txcq > func_caps->last_lan_txcq ||
+	     ((func_caps->last_lan_txcq - func_caps->first_lan_txcq) >=
+	      hw_conf->max_lan_txcq_space))) {
+		nse_err(hw,
+			"lan_txcq_space_valid=%d, first_lan_txcq=%d, last_lan_txcq=%d",
+			func_caps->lan_txcq_space_valid,
+			func_caps->first_lan_txcq, func_caps->last_lan_txcq);
+		status = NSE_ERR_PARAM;
+
+		/* Even CQ space not right, we can still use LAN with TXQ
+		 * traditional mode, without CQ
+		 */
+		func_caps->lan_txcq_space_valid = 0;
+	}
+
+	return status;
+}
+
 static int
 nse_clear_pf_cfg(struct nse_hw *hw)
 {
 	struct nse_aq_desc desc;
 
+	if (nse_is_hw_static_fea_set(hw, NSE_HW_STATIC_FEA_SWITCH_LEGACY))
+		return NSE_SUCCESS;
+
 	nse_fill_dflt_aq_desc(&desc, NSE_AQ_OPC_CATEGORY_SWITCH, NSE_AQ_OPC_CLEAR_PF_CFG);
 
 	return nse_aq_send_cmd(hw, &desc, NULL, 0);
@@ -144,6 +414,12 @@ int nse_init_hw(struct nse_hw *hw)
 
 	PMD_INIT_FUNC_TRACE();
 
+	status = nse_set_mac_type(hw);
+	if (status) {
+		nse_err_s(hw, status, "FAIL to set MAC type");
+		return status;
+	}
+
 	nse_init_lock(&hw->fwmng_lock);
 	nse_fwmng_clear_rsp(hw, false, NSE_FWMNG_CLEAR_RSP_ALL);
 
@@ -159,6 +435,30 @@ int nse_init_hw(struct nse_hw *hw)
 		goto err_shutdown_adminq;
 	}
 
+	status = nse_get_caps(hw);
+	if (status) {
+		nse_err_s(hw, status, "FAIL to get caps");
+		goto err_shutdown_adminq;
+	}
+
+	status = nse_init_hw_conf(hw);
+	if (status) {
+		nse_err_s(hw, status,  "FAIL to init hw conf");
+		goto err_shutdown_adminq;
+	}
+
+	status = nse_init_fw_conf(hw);
+	if (status) {
+		nse_err_s(hw, status, "FAIL to init fw conf");
+		goto err_shutdown_adminq;
+	}
+
+	status = nse_sanity_check_caps(hw);
+	if (status) {
+		nse_err_s(hw, status, "FAIL to sanity check caps");
+		goto err_shutdown_adminq;
+	}
+
 	status = nse_clear_pf_cfg(hw);
 	if (status) {
 		nse_err_s(hw, status, "FAIL to clear pf cfg");
diff --git a/drivers/net/nse/nse_common.h b/drivers/net/nse/nse_common.h
index 0afde2ce45..536825a6d4 100644
--- a/drivers/net/nse/nse_common.h
+++ b/drivers/net/nse/nse_common.h
@@ -22,4 +22,9 @@ void nse_shutdown_adminq(struct nse_hw *hw, bool drv_unloading);
 int nse_init_hw(struct nse_hw *hw);
 void nse_deinit_hw(struct nse_hw *hw);
 
+bool nse_is_hw_static_fea_set(struct nse_hw *hw, unsigned int f);
+int nse_init_hw_conf(struct nse_hw *hw);
+bool nse_is_fw_fea_set(struct nse_hw *hw, unsigned int f);
+int nse_init_fw_conf(struct nse_hw *hw);
+
 #endif /* _NSE_COMMON_H_ */
diff --git a/drivers/net/nse/nse_fw_conf.c b/drivers/net/nse/nse_fw_conf.c
new file mode 100644
index 0000000000..9a5305292a
--- /dev/null
+++ b/drivers/net/nse/nse_fw_conf.c
@@ -0,0 +1,44 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include "nse_type.h"
+#include "nse_common.h"
+#include "nse_status.h"
+#include "nse_fw_conf.h"
+
+bool nse_is_fw_fea_set(struct nse_hw *hw, unsigned int f)
+{
+	if (f >= NSE_FW_FEA_FLAGS_NBITS)
+		return false;
+
+	return nse_is_bit_set(f, hw->fw_conf.fw_fea);
+}
+
+static void nse_init_fw_conf_amber(struct nse_hw *hw)
+{
+	struct nse_fw_conf *conf = &hw->fw_conf;
+
+	nse_set_bit(NSE_FW_FEA_SUPPORT_DDP, conf->fw_fea);
+
+	if (hw->hw_conf.hw_platform == NSE_HW_PLATFORM_ASIC)
+		nse_set_bit(NSE_FW_FEA_SUPPORT_LLDP, conf->fw_fea);
+}
+
+static void nse_init_fw_conf_moonstone(struct nse_hw *hw)
+{
+	struct nse_fw_conf *conf = &hw->fw_conf;
+
+	nse_clear_bit(NSE_FW_FEA_SUPPORT_DDP, conf->fw_fea);
+}
+
+int nse_init_fw_conf(struct nse_hw *hw)
+{
+	if (hw->mac_type == NSE_MAC_TYPE_AMBER)
+		nse_init_fw_conf_amber(hw);
+	else if (hw->mac_type == NSE_MAC_TYPE_MOONSTONE)
+		nse_init_fw_conf_moonstone(hw);
+	else
+		return NSE_ERR_NOT_SUP;
+
+	return NSE_SUCCESS;
+}
diff --git a/drivers/net/nse/nse_fw_conf.h b/drivers/net/nse/nse_fw_conf.h
new file mode 100644
index 0000000000..9044c135ff
--- /dev/null
+++ b/drivers/net/nse/nse_fw_conf.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_FW_CONF_H
+#define _NSE_FW_CONF_H
+
+enum nse_fw_fea_flags {
+	NSE_FW_FEA_SUPPORT_DDP,
+	NSE_FW_FEA_SUPPORT_NSCI,
+	NSE_FW_FEA_SUPPORT_LLDP,
+	NSE_FW_FEA_FLAGS_NBITS	/* must be last */
+};
+
+struct nse_fw_conf {
+	nse_declare_bitmap(fw_fea, NSE_FW_FEA_FLAGS_NBITS);
+};
+
+#endif /* _NSE_FW_CONF_H */
diff --git a/drivers/net/nse/nse_hw_conf.c b/drivers/net/nse/nse_hw_conf.c
new file mode 100644
index 0000000000..25577c6caf
--- /dev/null
+++ b/drivers/net/nse/nse_hw_conf.c
@@ -0,0 +1,189 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#include "nse_type.h"
+#include "nse_common.h"
+#include "nse_status.h"
+#include "nse_hw_conf_am_asic.h"
+#include "nse_hw_conf_am_fpga.h"
+#include "nse_hw_conf_ms.h"
+
+bool nse_is_hw_static_fea_set(struct nse_hw *hw, unsigned int f)
+{
+	if (f >= NSE_HW_STATIC_FEA_FLAGS_NBITS)
+		return false;
+
+	return nse_is_bit_set(f, hw->hw_conf.hw_static_fea);
+}
+
+static void nse_init_hw_conf_amber_common(struct nse_hw_conf *conf)
+{
+	nse_clear_bit(NSE_HW_STATIC_FEA_TDM_ONLY_CQ_WB, conf->hw_static_fea);
+	nse_set_bit(NSE_HW_STATIC_FEA_TDM_SUPPORT_TNL_CSUM, conf->hw_static_fea);
+	nse_set_bit(NSE_HW_STATIC_FEA_TDM_SUPPORT_TNL_TSO, conf->hw_static_fea);
+	nse_set_bit(NSE_HW_STATIC_FEA_TDM_SUPPORT_PVID, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_TDM_ONLY_HANDLE_L2TAG1, conf->hw_static_fea);
+	nse_set_bit(NSE_HW_STATIC_FEA_RCF_HAVE_FDIR, conf->hw_static_fea);
+	nse_set_bit(NSE_HW_STATIC_FEA_DB_HAVE_TRT, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_DB_RPB_SHARED_BY_MULTI_PORTS, conf->hw_static_fea);
+	nse_set_bit(NSE_HW_STATIC_FEA_PSR_SUPPORT_TNL, conf->hw_static_fea);
+	nse_set_bit(NSE_HW_STATIC_FEA_SWITCH_FLEX, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_SWITCH_LEGACY, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_SWITCH_ONLY_VEPA, conf->hw_static_fea);
+	nse_set_bit(NSE_HW_STATIC_FEA_PTP_SUPPORT_FINE_MODE, conf->hw_static_fea);
+	nse_set_bit(NSE_HW_STATIC_FEA_MISC_SUPPORT_SIOV, conf->hw_static_fea);
+	nse_set_bit(NSE_HW_STATIC_FEA_MISC_SUPPORT_SCTP_CRC, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_MISC_SUPPORT_WOL, conf->hw_static_fea);
+
+	conf->hw_lmac_type = NSE_HW_LMAC_TYPE_1;
+}
+
+/* asic or pldm */
+static void nse_init_hw_conf_amber_asic(struct nse_hw_conf *conf)
+{
+	conf->hw_platform = NSE_HW_PLATFORM_ASIC;
+
+	conf->main_clock_freq = NSE_AM_ASIC_MAIN_CLOCK_FREQ;
+	conf->ptp_ref_clock_freq = 500000000;		/* 500 MHz*/
+
+	conf->max_bw_per_lan_channel = NSE_AM_ASIC_MAX_BW_PER_LAN_CH;
+
+	conf->max_vsi_space = NSE_AM_ASIC_MAX_VSI_SPACE;
+	conf->max_irq_space = NSE_AM_ASIC_MAX_IRQ_SPACE;
+	conf->max_lan_rxq_space = NSE_AM_ASIC_MAX_LAN_RXQ_SPACE;
+	conf->max_lan_txq_space = NSE_AM_ASIC_MAX_LAN_TXQ_SPACE;
+	conf->max_lan_txcq_space = NSE_AM_ASIC_MAX_LAN_TXCQ_SPACE;
+	conf->max_rdma_qset_space = NSE_AM_ASIC_MAX_RDMA_QSET_SPACE;
+
+	conf->fdir_max_num_pfilter = NSE_AM_ASIC_FDIR_MAX_NUM_PFILTER;
+	conf->fdir_max_num_sfilter = NSE_AM_ASIC_FDIR_MAX_NUM_SFILTER;
+
+	conf->max_tc_allowed = 8;
+
+	conf->rpb_pb_total_size_per_lan = NSE_AM_ASIC_RPB_PB_TOTAL_SIZE_PER_LAN;
+	conf->rpb_pb_total_size_per_lan_channel = NSE_AM_ASIC_RPB_PB_TOTAL_SIZE_PER_LAN_CH;
+
+	conf->tdb_pb_sz_total = NSE_AM_ASIC_TDB_PB_SZ_TOTAL;
+
+	conf->trt_pb_sz_total = NSE_AM_ASIC_TRT_PB_SZ_TOTAL;
+	conf->trt_pb_sz_per_lan_dedicated_dflt = NSE_AM_ASIC_TRT_PB_SZ_PER_LAN_DEDICATE_DFLT;
+	conf->trt_pb_sz_tmp_buf_size_dflt = NSE_AM_ASIC_TRT_PB_SZ_TMP_BUF_SIZE_DFLT;
+
+	conf->meter_tick_ns = NSE_AM_ASIC_METER_TICK_NS;
+
+	conf->sched_qid2lnid_table_tdm_pe_boundary_offset =
+		NSE_AM_ASIC_SCHED_QID2LNID_TBL_TDM_PE_BDRY_OFFSET;
+	conf->sched_node_table_initial_tree_size = NSE_AM_ASIC_SCHED_NODE_TBL_INIT_TREE_SIZE;
+	conf->sched_node_table_available_size = NSE_AM_ASIC_SCHED_NODE_TBL_AVAL_SIZE;
+}
+
+static void nse_init_hw_conf_amber_fpga(struct nse_hw_conf *conf)
+{
+	conf->hw_platform = NSE_HW_PLATFORM_FPGA;
+
+	conf->main_clock_freq = NSE_AM_FPGA_MAIN_CLOCK_FREQ;
+	conf->ptp_ref_clock_freq = 25000000;		/* 25 MHz*/
+
+	conf->max_bw_per_lan_channel = NSE_AM_FPGA_MAX_BW_PER_LAN_CH;
+
+	conf->max_vsi_space = NSE_AM_FPGA_MAX_VSI_SPACE;
+	conf->max_irq_space = NSE_AM_FPGA_MAX_IRQ_SPACE;
+	conf->max_lan_rxq_space = NSE_AM_FPGA_MAX_LAN_RXQ_SPACE;
+	conf->max_lan_txq_space = NSE_AM_FPGA_MAX_LAN_TXQ_SPACE;
+	conf->max_lan_txcq_space = NSE_AM_FPGA_MAX_LAN_TXCQ_SPACE;
+
+	conf->max_rdma_qset_space = NSE_AM_FPGA_MAX_RDMA_QSET_SPACE;
+
+	conf->fdir_max_num_pfilter = NSE_AM_FPGA_FDIR_MAX_NUM_PFILTER;
+	conf->fdir_max_num_sfilter = NSE_AM_FPGA_FDIR_MAX_NUM_SFILTER;
+
+	conf->max_tc_allowed = 8;
+
+	conf->rpb_pb_total_size_per_lan = NSE_AM_FPGA_RPB_PB_TOTAL_SIZE_PER_LAN;
+	conf->rpb_pb_total_size_per_lan_channel = NSE_AM_FPGA_RPB_PB_TOTAL_SIZE_PER_LAN_CH;
+
+	conf->tdb_pb_sz_total = NSE_AM_FPGA_TDB_PB_SZ_TOTAL;
+
+	conf->trt_pb_sz_total = NSE_AM_FPGA_TRT_PB_SZ_TOTAL;
+	conf->trt_pb_sz_per_lan_dedicated_dflt = NSE_AM_FPGA_TRT_PB_SZ_PER_LAN_DEDICATE_DFLT;
+	conf->trt_pb_sz_tmp_buf_size_dflt = NSE_AM_FPGA_TRT_PB_SZ_TMP_BUF_SIZE_DFLT;
+
+	conf->meter_tick_ns = NSE_AM_FPGA_METER_TICK_NS;
+
+	conf->sched_qid2lnid_table_tdm_pe_boundary_offset =
+		NSE_AM_FPGA_SCHED_QID2LNID_TBL_TDM_PE_BDRY_OFFSET;
+	conf->sched_node_table_initial_tree_size = NSE_AM_FPGA_SCHED_NODE_TBL_INIT_TREE_SIZE;
+	conf->sched_node_table_available_size = NSE_AM_FPGA_SCHED_NODE_TBL_AVAL_SIZE;
+}
+
+static void nse_init_hw_conf_moonstone(struct nse_hw_conf *conf)
+{
+	conf->hw_platform = NSE_HW_PLATFORM_FPGA;
+
+	conf->main_clock_freq = NSE_MS_MAIN_CLOCK_FREQ;
+	conf->ptp_ref_clock_freq = 200000000;		/* 200 MHz */
+
+	conf->max_bw_per_lan_channel = NSE_MS_MAX_BW_PER_LAN_CH;
+
+	conf->max_vsi_space = NSE_MS_MAX_VSI_SPACE;
+	conf->max_irq_space = NSE_MS_MAX_IRQ_SPACE;
+	conf->max_lan_rxq_space = NSE_MS_MAX_LAN_RXQ_SPACE;
+	conf->max_lan_txq_space = NSE_MS_MAX_LAN_TXQ_SPACE;
+	conf->max_lan_txcq_space = NSE_MS_MAX_LAN_TXCQ_SPACE;
+
+	conf->max_rdma_qset_space = NSE_MS_MAX_RDMA_QSET_SPACE;
+
+	conf->max_tc_allowed = 8;
+
+	conf->rpb_pb_total_size_per_lan = NSE_MS_RPB_PB_TOTAL_SIZE_PER_LAN;
+	conf->rpb_pb_total_size_per_lan_channel = NSE_MS_RPB_PB_TOTAL_SIZE_PER_LAN_CH;
+
+	conf->tdb_pb_sz_total = NSE_MS_TDB_PB_SZ_TOTAL;
+
+	conf->sched_qid2lnid_table_tdm_pe_boundary_offset =
+		NSE_MS_SCHED_QID2LNID_TBL_TDM_PE_BDRY_OFFSET;
+	conf->sched_node_table_initial_tree_size = NSE_MS_SCHED_NODE_TBL_INIT_TREE_SIZE;
+	conf->sched_node_table_available_size = NSE_MS_SCHED_NODE_TBL_AVAL_SIZE;
+
+	nse_set_bit(NSE_HW_STATIC_FEA_TDM_ONLY_CQ_WB, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_TDM_SUPPORT_TNL_CSUM, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_TDM_SUPPORT_TNL_TSO, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_TDM_SUPPORT_PVID, conf->hw_static_fea);
+	nse_set_bit(NSE_HW_STATIC_FEA_TDM_ONLY_HANDLE_L2TAG1, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_RCF_HAVE_FDIR, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_DB_HAVE_TRT, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_DB_RPB_SHARED_BY_MULTI_PORTS, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_PSR_SUPPORT_TNL, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_SWITCH_FLEX, conf->hw_static_fea);
+	nse_set_bit(NSE_HW_STATIC_FEA_SWITCH_LEGACY, conf->hw_static_fea);
+	nse_set_bit(NSE_HW_STATIC_FEA_SWITCH_ONLY_VEPA, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_PTP_SUPPORT_FINE_MODE, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_MISC_SUPPORT_SIOV, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_MISC_SUPPORT_SCTP_CRC, conf->hw_static_fea);
+	nse_clear_bit(NSE_HW_STATIC_FEA_MISC_SUPPORT_WOL, conf->hw_static_fea);
+
+	conf->hw_lmac_type = NSE_HW_LMAC_TYPE_2;
+}
+
+int nse_init_hw_conf(struct nse_hw *hw)
+{
+	struct nse_hw_func_caps *func_caps = &hw->func_caps;
+	struct nse_hw_conf *conf = &hw->hw_conf;
+
+	if (hw->mac_type == NSE_MAC_TYPE_AMBER) {
+		if (func_caps->hw_platform_valid &&
+		    func_caps->hw_platform == NSE_HW_PLATFORM_ASIC)
+			nse_init_hw_conf_amber_asic(conf);
+		else
+			nse_init_hw_conf_amber_fpga(conf);
+
+		nse_init_hw_conf_amber_common(conf);
+	} else if (hw->mac_type == NSE_MAC_TYPE_MOONSTONE) {
+		nse_init_hw_conf_moonstone(conf);
+	}
+
+	if (conf->hw_lmac_type == NSE_HW_LMAC_TYPE_UNKNOWN)
+		return NSE_ERR_NOT_SUP;
+
+	return NSE_SUCCESS;
+}
diff --git a/drivers/net/nse/nse_hw_conf.h b/drivers/net/nse/nse_hw_conf.h
new file mode 100644
index 0000000000..cd444f5ce0
--- /dev/null
+++ b/drivers/net/nse/nse_hw_conf.h
@@ -0,0 +1,82 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_HW_CONF_H
+#define _NSE_HW_CONF_H
+
+enum nse_hw_platform {
+	NSE_HW_PLATFORM_ASIC,
+	NSE_HW_PLATFORM_FPGA,
+};
+
+enum nse_hw_static_fea_flags {
+	NSE_HW_STATIC_FEA_TDM_ONLY_CQ_WB,
+	NSE_HW_STATIC_FEA_TDM_SUPPORT_TNL_CSUM,
+	NSE_HW_STATIC_FEA_TDM_SUPPORT_TNL_TSO,
+	NSE_HW_STATIC_FEA_TDM_SUPPORT_PVID,
+	NSE_HW_STATIC_FEA_TDM_ONLY_HANDLE_L2TAG1,
+	NSE_HW_STATIC_FEA_RCF_HAVE_FDIR,
+	NSE_HW_STATIC_FEA_DB_HAVE_TRT,
+	NSE_HW_STATIC_FEA_DB_RPB_SHARED_BY_MULTI_PORTS,
+	NSE_HW_STATIC_FEA_PSR_SUPPORT_TNL,
+	NSE_HW_STATIC_FEA_SWITCH_FLEX,
+	NSE_HW_STATIC_FEA_SWITCH_LEGACY,
+	NSE_HW_STATIC_FEA_SWITCH_ONLY_VEPA,
+	NSE_HW_STATIC_FEA_PTP_SUPPORT_FINE_MODE,
+	NSE_HW_STATIC_FEA_MISC_SUPPORT_SIOV,
+	NSE_HW_STATIC_FEA_MISC_SUPPORT_SCTP_CRC,
+	NSE_HW_STATIC_FEA_MISC_SUPPORT_WOL,
+	NSE_HW_STATIC_FEA_FLAGS_NBITS	/* must be last */
+};
+
+#define NSE_HW_LMAC_TYPE_UNKNOWN		0x0
+#define NSE_HW_LMAC_TYPE_1			0x1
+#define NSE_HW_LMAC_TYPE_2			0x2
+
+struct nse_hw_conf {
+	enum nse_hw_platform hw_platform;	/* ASIC/PLDM, or FPGA */
+
+	unsigned int main_clock_freq;		/* in HZ */
+	unsigned int ptp_ref_clock_freq;	/* in HZ */
+
+	unsigned int max_bw_per_lan_channel;
+
+	unsigned short max_vsi_space;	/* NSE_MAX_VSI is max-max */
+	unsigned short max_irq_space;
+	unsigned short max_lan_rxq_space;
+	unsigned short max_lan_txq_space;
+	unsigned short max_lan_txcq_space;
+	unsigned short max_rdma_qset_space;
+
+	unsigned int fdir_max_num_pfilter;
+	unsigned int fdir_max_num_sfilter;
+
+	unsigned int max_tc_allowed;
+
+	unsigned int rpb_pb_total_size_per_lan;
+	unsigned int rpb_pb_total_size_per_lan_channel;
+
+	unsigned int tdb_pb_sz_total;
+
+	unsigned int trt_pb_sz_total;
+	unsigned int trt_pb_sz_per_lan_dedicated_dflt;
+	unsigned int trt_pb_sz_tmp_buf_size_dflt;
+
+	unsigned int meter_tick_ns;
+
+	unsigned int sched_qid2lnid_table_tdm_pe_boundary_offset;
+	unsigned int sched_node_table_initial_tree_size;
+	unsigned int sched_node_table_available_size;
+
+	unsigned int hw_lmac_type;
+
+	nse_declare_bitmap(hw_static_fea, NSE_HW_STATIC_FEA_FLAGS_NBITS);
+};
+
+/*
+ * Some common items are defined here, not differentiate between ASIC and FPGA
+ */
+#define NSE_SCHED_INITIAL_SE_ROOT_SEID		0	/* (0 >> 1) */
+#define NSE_SCHED_INITIAL_NODE_ROOT_TNID	0
+
+#endif	/* _NSE_HW_CONF_H */
diff --git a/drivers/net/nse/nse_hw_conf_am_asic.h b/drivers/net/nse/nse_hw_conf_am_asic.h
new file mode 100644
index 0000000000..877eb6d554
--- /dev/null
+++ b/drivers/net/nse/nse_hw_conf_am_asic.h
@@ -0,0 +1,58 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_HW_CONF_AM_ASIC_H
+#define _NSE_HW_CONF_AM_ASIC_H
+
+#define NSE_AM_ASIC_MAIN_CLOCK_FREQ	500000000	/* 500 MHz */
+
+#define NSE_AM_ASIC_MAX_BW_PER_LAN_CH	100000000	/* 100G, in Kbps */
+
+#define NSE_AM_ASIC_MAX_VSI_SPACE		256
+#define NSE_AM_ASIC_MAX_IRQ_SPACE		1024
+#define NSE_AM_ASIC_MAX_LAN_RXQ_SPACE		1024
+#define NSE_AM_ASIC_MAX_LAN_TXQ_SPACE		1024
+#define NSE_AM_ASIC_MAX_LAN_TXCQ_SPACE		256
+#define NSE_AM_ASIC_MAX_RDMA_QSET_SPACE		288
+
+#define NSE_AM_ASIC_FDIR_MAX_NUM_PFILTER	8192
+#define NSE_AM_ASIC_FDIR_MAX_NUM_SFILTER	32768
+
+#define NSE_AM_ASIC_RPB_PB_TOTAL_SIZE_PER_LAN		352
+#define NSE_AM_ASIC_RPB_PB_TOTAL_SIZE_PER_LAN_CH	704
+#define NSE_AM_ASIC_TDB_PB_SZ_TOTAL			0x280	/* 640 KB per LAN-channel */
+
+/* 80 * 2 + 32 = 192 KB */
+#define NSE_AM_ASIC_TRT_PB_SZ_TOTAL			192
+#define NSE_AM_ASIC_TRT_PB_SZ_PER_LAN_DEDICATE_DFLT	80
+#define NSE_AM_ASIC_TRT_PB_SZ_TMP_BUF_SIZE_DFLT		32
+
+#define NSE_AM_ASIC_METER_TICK_NS			48
+
+/*
+ * defined in TX-scheduler workbook
+ *
+ *	Node table: 2048 = (1024 * SE)
+ */
+#define NSE_AM_ASIC_SCHED_NODE_TBL_SIZE				2048
+#define NSE_AM_ASIC_SCHED_QID2LNID_TBL_TDM_PE_BDRY_OFFSET	1024
+
+#define NSE_AM_ASIC_SCHED_INIT_NODE_PORT_0_TNID			2
+#define NSE_AM_ASIC_SCHED_INIT_NODE_PORT_1_TNID			3
+#define NSE_AM_ASIC_SCHED_INIT_NODE_PORT_2_TNID			4
+#define NSE_AM_ASIC_SCHED_INIT_NODE_PORT_3_TNID			5
+
+#define NSE_AM_ASIC_SCHED_INIT_NODE_PORT_0_TC_TNID_START	6
+#define NSE_AM_ASIC_SCHED_INIT_NODE_PORT_0_TC_TNID_END		14
+#define NSE_AM_ASIC_SCHED_INIT_NODE_PORT_1_TC_TNID_START	14
+#define NSE_AM_ASIC_SCHED_INIT_NODE_PORT_1_TC_TNID_END		22
+#define NSE_AM_ASIC_SCHED_INIT_NODE_PORT_2_TC_TNID_START	22
+#define NSE_AM_ASIC_SCHED_INIT_NODE_PORT_2_TC_TNID_END		30
+#define NSE_AM_ASIC_SCHED_INIT_NODE_PORT_3_TC_TNID_START	30
+#define NSE_AM_ASIC_SCHED_INIT_NODE_PORT_3_TC_TNID_END		38
+
+#define NSE_AM_ASIC_SCHED_NODE_TBL_INIT_TREE_SIZE	38
+#define NSE_AM_ASIC_SCHED_NODE_TBL_AVAL_SIZE \
+	(NSE_AM_ASIC_SCHED_NODE_TBL_SIZE - NSE_AM_ASIC_SCHED_NODE_TBL_INIT_TREE_SIZE)
+
+#endif	/* _NSE_HW_CONF_ASIC_H */
diff --git a/drivers/net/nse/nse_hw_conf_am_fpga.h b/drivers/net/nse/nse_hw_conf_am_fpga.h
new file mode 100644
index 0000000000..be8bcc3545
--- /dev/null
+++ b/drivers/net/nse/nse_hw_conf_am_fpga.h
@@ -0,0 +1,47 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_HW_CONF_AM_FPGA_H
+#define _NSE_HW_CONF_AM_FPGA_H
+
+#define NSE_AM_FPGA_MAIN_CLOCK_FREQ	25000000	/* 25 MHz */
+
+#define NSE_AM_FPGA_MAX_BW_PER_LAN_CH	2000000		/* 2G (2 1G physical port), in Kbps */
+
+#define NSE_AM_FPGA_MAX_VSI_SPACE		32
+#define NSE_AM_FPGA_MAX_IRQ_SPACE		32
+#define NSE_AM_FPGA_MAX_LAN_RXQ_SPACE		32
+#define NSE_AM_FPGA_MAX_LAN_TXQ_SPACE		32
+#define NSE_AM_FPGA_MAX_LAN_TXCQ_SPACE		32
+#define NSE_AM_FPGA_MAX_RDMA_QSET_SPACE		32
+
+#define NSE_AM_FPGA_FDIR_MAX_NUM_PFILTER	512
+#define NSE_AM_FPGA_FDIR_MAX_NUM_SFILTER	2048
+
+#define NSE_AM_FPGA_RPB_PB_TOTAL_SIZE_PER_LAN		44
+#define NSE_AM_FPGA_RPB_PB_TOTAL_SIZE_PER_LAN_CH	88
+#define NSE_AM_FPGA_TDB_PB_SZ_TOTAL			0x20	/* 32 KB per LAN-channel */
+
+/* 3 * 2 + 2 = 8 KB */
+#define NSE_AM_FPGA_TRT_PB_SZ_TOTAL			8
+#define NSE_AM_FPGA_TRT_PB_SZ_PER_LAN_DEDICATE_DFLT	3
+#define NSE_AM_FPGA_TRT_PB_SZ_TMP_BUF_SIZE_DFLT		2
+
+#define NSE_AM_FPGA_METER_TICK_NS			960
+
+#define NSE_AM_FPGA_SCHED_NODE_TBL_SIZE				128
+#define NSE_AM_FPGA_SCHED_QID2LNID_TBL_TDM_PE_BDRY_OFFSET	32
+
+#define NSE_AM_FPGA_SCHED_INIT_NODE_PORT_0_TNID			2
+#define NSE_AM_FPGA_SCHED_INIT_NODE_PORT_1_TNID			3
+
+#define NSE_AM_FPGA_SCHED_INIT_NODE_PORT_0_TC_TNID_START	4
+#define NSE_AM_FPGA_SCHED_INIT_NODE_PORT_0_TC_TNID_END		12
+#define NSE_AM_FPGA_SCHED_INIT_NODE_PORT_1_TC_TNID_START	12
+#define NSE_AM_FPGA_SCHED_INIT_NODE_PORT_1_TC_TNID_END		20
+
+#define NSE_AM_FPGA_SCHED_NODE_TBL_INIT_TREE_SIZE	20
+#define NSE_AM_FPGA_SCHED_NODE_TBL_AVAL_SIZE \
+	(NSE_AM_FPGA_SCHED_NODE_TBL_SIZE - NSE_AM_FPGA_SCHED_NODE_TBL_INIT_TREE_SIZE)
+
+#endif	/* _NSE_HW_CONF_AM_FPGA_H */
diff --git a/drivers/net/nse/nse_hw_conf_ms.h b/drivers/net/nse/nse_hw_conf_ms.h
new file mode 100644
index 0000000000..c49ed4dc11
--- /dev/null
+++ b/drivers/net/nse/nse_hw_conf_ms.h
@@ -0,0 +1,34 @@
+/* SPDX-License-Identifier: BSD-3-Clause */
+/* Copyright (c) 2015 - 2026 Beijing WangXun Technology Co., Ltd. */
+
+#ifndef _NSE_HW_CONF_MS_H
+#define _NSE_HW_CONF_MS_H
+
+#define NSE_MS_MAIN_CLOCK_FREQ		415000000	/* 415MHz */
+
+#define NSE_MS_MAX_BW_PER_LAN_CH	400000000	/* 400G, in Kbps */
+
+#define NSE_MS_MAX_VSI_SPACE		8
+#define NSE_MS_MAX_IRQ_SPACE		64
+#define NSE_MS_MAX_LAN_RXQ_SPACE	32
+#define NSE_MS_MAX_LAN_TXQ_SPACE	32
+#define NSE_MS_MAX_LAN_TXCQ_SPACE	32
+#define NSE_MS_MAX_RDMA_QSET_SPACE	32
+
+#define NSE_MS_RPB_PB_TOTAL_SIZE_PER_LAN	2048
+#define NSE_MS_RPB_PB_TOTAL_SIZE_PER_LAN_CH	2048	/* 2 MB in KB unit */
+#define NSE_MS_TDB_PB_SZ_TOTAL			0x280	/* 640 KB per LAN-channel */
+
+#define NSE_MS_SCHED_NODE_TBL_SIZE			128
+#define NSE_MS_SCHED_QID2LNID_TBL_TDM_PE_BDRY_OFFSET	32
+
+#define NSE_MS_SCHED_INIT_NODE_PORT_0_TNID		2
+
+#define NSE_MS_SCHED_INIT_NODE_PORT_0_TC_TNID_START	4
+#define NSE_MS_SCHED_INIT_NODE_PORT_0_TC_TNID_END	12	/* < last */
+
+#define NSE_MS_SCHED_NODE_TBL_INIT_TREE_SIZE	12
+#define NSE_MS_SCHED_NODE_TBL_AVAL_SIZE \
+	(NSE_MS_SCHED_NODE_TBL_SIZE - NSE_MS_SCHED_NODE_TBL_INIT_TREE_SIZE)
+
+#endif	/* _NSE_HW_CONF_MS_H */
diff --git a/drivers/net/nse/nse_type.h b/drivers/net/nse/nse_type.h
index eea0c67444..03f5184b6c 100644
--- a/drivers/net/nse/nse_type.h
+++ b/drivers/net/nse/nse_type.h
@@ -7,6 +7,9 @@
 #include "nse_osdep.h"
 #include "nse_adminq.h"
 #include "nse_aqm.h"
+#include "nse_bitops.h"
+#include "nse_hw_conf.h"
+#include "nse_fw_conf.h"
 
 #define DRV_VERSION_MAJOR	0
 #define DRV_VERSION_MINOR	1
@@ -34,6 +37,81 @@ struct nse_bus_info {
 	u8 bus_num;
 };
 
+/* MAC types */
+enum nse_mac_type {
+	NSE_MAC_TYPE_UNKNOWN = 0,
+	NSE_MAC_TYPE_AMBER,
+	NSE_MAC_TYPE_MOONSTONE,
+};
+
+enum nse_pf_type {
+	NSE_PF_TYPE_NORMAL		= 0,
+	NSE_PF_TYPE_MH_DPU_PRIMARY	= 1,
+	NSE_PF_TYPE_MH_DPU_SECONDARY	= 2,
+	NSE_PF_TYPE_MAX,
+};
+
+struct nse_hw_func_caps {
+	bool func_caps_valid;	/* the whole struct contains valid data */
+
+	u8 hw_platform_valid;
+	u32 hw_platform;
+
+	/* basic info */
+	u8 pcore_id;
+	u8 pcore_pf_id;
+	u8 dma_id;
+	u8 dma_pf_id;
+	u8 chan_id;
+	u8 chan_pf_id;
+	u8 lan_id;
+	enum nse_pf_type pf_type;
+
+	u8 lan_bitmap;
+	u8 pcore_0_pf_bitmap;
+	u8 pcore_1_pf_bitmap;
+	u8 cur_pcore_pf_bitmap;
+
+	/* vsi space info */
+	u8 vsi_space_valid;
+	u8 first_vsi;
+	u8 last_vsi;
+
+	/* lan-rxq space info */
+	u8 lanrxq_space_valid;
+	u16 first_lanrxq;
+	u16 last_lanrxq;
+
+	/* lan-txq space info */
+	u8 lantxq_space_valid;
+	u16 first_lantxq;
+	u16 last_lantxq;
+
+	/* irq space info */
+	u8 irq_space_valid;
+	u16 first_irq;
+	u16 last_irq;
+
+	/* VF space info */
+	u8 vf_space_valid;
+	u8 first_vf;
+	u8 vf_num;	/* max VF supported */
+
+	/* lan-txcq space info */
+	u8 lan_txcq_space_valid;
+	u16 first_lan_txcq;
+	u16 last_lan_txcq;
+
+	/* rdma-qset space info */
+	u8 rdma_qset_space_valid;
+	u16 first_rdma_qset;
+	u16 last_rdma_qset;
+
+	u8 supported_link_types_speeds_from_fw;	/* if told by FW */
+	u32 supported_link_speeds;
+	u64 supported_link_types;
+};
+
 /* Port hardware description */
 struct nse_hw {
 	u8 *hw_addr;
@@ -48,6 +126,31 @@ struct nse_hw {
 	u16 subsystem_vendor_id;
 	struct nse_bus_info bus;
 
+	enum nse_mac_type mac_type;
+
+	/* basic info from nse_hw_func_caps */
+	u8 pcore_id;
+	u8 pcore_pf_id;
+	u8 dma_id;
+	u8 dma_pf_id;
+	u8 chan_id;
+	u8 chan_pf_id;
+	u8 lan_id;
+	u8 lan_bitmap;
+	u8 cur_pcore_pf_bitmap;
+
+	enum nse_pf_type pf_type;
+	bool is_mh_dpu_secondary_pf;
+
+	/* have any sibling PF using the same Channel ? */
+	bool is_only_lan_in_chan;
+	/* have any sibling PF using the same DMA ? */
+	bool is_only_pf_in_dma;
+
+	struct nse_hw_func_caps func_caps;	/* function capabilities */
+	struct nse_hw_conf hw_conf;
+	struct nse_fw_conf fw_conf;
+
 	unsigned int probe_remove_state;
 
 	struct nse_lock fwmng_lock; /* for serializing fwmng */
-- 
2.51.0

