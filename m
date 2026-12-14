Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 030B8606A322
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=amicon.ru header.i=@amicon.ru header.a=rsa-sha256 header.s=mail header.b=fkEnbL45
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 3816D401DA;
	Tue, 15 Dec 2026 11:20:37 +0100 (CET)
Received: from pmg.amicon.ru (unknown [77.108.111.100])
 by mails.dpdk.org (Postfix) with ESMTPS id 75C7A400D2;
 Mon, 14 Dec 2026 15:27:55 +0100 (CET)
Received: from pmg.amicon.ru (localhost.localdomain [127.0.0.1])
 by pmg.amicon.ru (Proxmox) with ESMTP id 7B355101B2E;
 Mon, 14 Dec 2026 17:27:54 +0300 (MSK)
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
DKIM-Signature: v=1; a=rsa-sha256; d=amicon.ru; s=mail; c=simple/simple;
 t=1797258474; h=from:subject:to:date:message-id;
 bh=QM4B4yW/el1UfwvY7ygTCXMt9obnZ8lszi05gxQlkS4=;
 b=fkEnbL45DBxDSDJwkRpnWSAwfhRuzc23uESqEpsDDpWUmwuBfVWmB6ufdA3eGKSGvMuALDRFVQm
 CszVLnrpFGkOR5F8+/5B5UdQLfVwgKaVNybDVZfmUEDH/NL13Q0l07lvxpIGv4Qkm8RAGirS8KPpW
 qmo5wmB/U4LytFRaHzD21Dg2LYwO1J5VOygJgnUe8MhbuWiSNHyd/yYKqgjOGqgwja3NCPnoqutYf
 lqN2wHC6TiDW8r3o0BK9rxaWA+d+j+ooaRUlIm9dWypSM1WyYKuoyzR1stdKqE3++zh9BnNJ0mo1F
 Ick7iTr1Kv71jLYEGKT/ZEdUr+3k7DwCrNUA==
From: Artem Novikov <naa@amicon.ru>
To: <bruce.richardson@intel.com>
CC: <dev@dpdk.org>, <stable@dpdk.org>, <rrv@amicon.ru>, <abaranov@amicon.ru>, 
 <sdl.dpdk@linuxtesting.org>, Artem Novikov <naa@amicon.ru>
Subject: [PATCH v2 1/2] net/e1000: propagate VF mailbox errors
Date: Mon, 14 Dec 2026 17:27:44 +0300
Message-ID: <20261214142745.491533-1-naa@amicon.ru>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210082754.12413-1-naa@amicon.ru>
References: <20261210082754.12413-1-naa@amicon.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Tue, 15 Dec 2026 11:20:34 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

e1000_write_msg_read_ack() discards failures returned by both
write_posted() and read_posted(). It also does not verify whether the PF
acknowledged or rejected the request. Since its callers and the
multicast callback return void, these failures cannot reach the PMD.

As a result, igbvf may report a successful port start when application
of the requested maximum receive packet length was not confirmed. The
multicast address API may likewise report success when the PF did not
acknowledge the VF multicast filter update.

Return the mailbox status from e1000_write_msg_read_ack() and require an
ACK response without NACK. Propagate maximum receive packet length
failures through VF Rx initialization. Make the multicast callback
return status and propagate it through the common wrapper. Convert base
driver errors to -EIO at the PMD boundary.

Advertise the same frame limit that the PF uses for SET_LPE. The
mailbox request already includes Ethernet and VLAN overhead.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 8a5eeb9c056f ("e1000: update base driver")
Cc: stable@dpdk.org

Signed-off-by: Andrey Baranov <abaranov@amicon.ru>
Signed-off-by: Artem Novikov <naa@amicon.ru>
---
v2: Add Andrey Baranov's Signed-off-by. No code changes.

 drivers/net/intel/e1000/base/e1000_82575.h   |  2 +-
 drivers/net/intel/e1000/base/e1000_api.c     | 13 ++++---
 drivers/net/intel/e1000/base/e1000_api.h     |  4 +--
 drivers/net/intel/e1000/base/e1000_hw.h      |  3 +-
 drivers/net/intel/e1000/base/e1000_ich8lan.c | 14 ++++----
 drivers/net/intel/e1000/base/e1000_mac.c     | 15 ++++----
 drivers/net/intel/e1000/base/e1000_mac.h     |  4 +--
 drivers/net/intel/e1000/base/e1000_vf.c      | 38 ++++++++++++++------
 drivers/net/intel/e1000/base/e1000_vf.h      |  5 +--
 drivers/net/intel/e1000/em_ethdev.c          |  6 +++-
 drivers/net/intel/e1000/igb_ethdev.c         | 10 ++++--
 drivers/net/intel/e1000/igb_pf.c             |  4 +--
 drivers/net/intel/e1000/igb_rxtx.c           |  6 ++--
 13 files changed, 79 insertions(+), 45 deletions(-)

diff --git a/drivers/net/intel/e1000/base/e1000_82575.h b/drivers/net/intel/e1000/base/e1000_82575.h
index e2364606d5..4aed1e8d5c 100644
--- a/drivers/net/intel/e1000/base/e1000_82575.h
+++ b/drivers/net/intel/e1000/base/e1000_82575.h
@@ -345,7 +345,7 @@ enum e1000_promisc_type {
 };
 
 void e1000_vfta_set_vf(struct e1000_hw *, u16, bool);
-void e1000_rlpml_set_vf(struct e1000_hw *, u16);
+s32 e1000_rlpml_set_vf(struct e1000_hw *hw, u16 max_size);
 s32 e1000_promisc_set_vf(struct e1000_hw *, enum e1000_promisc_type type);
 void e1000_write_vfta_i350(struct e1000_hw *hw, u32 offset, u32 value);
 u16 e1000_rxpbs_adjust_82580(u32 data);
diff --git a/drivers/net/intel/e1000/base/e1000_api.c b/drivers/net/intel/e1000/base/e1000_api.c
index 19ba8b575b..83a26b7788 100644
--- a/drivers/net/intel/e1000/base/e1000_api.c
+++ b/drivers/net/intel/e1000/base/e1000_api.c
@@ -615,12 +615,15 @@ void e1000_write_vfta(struct e1000_hw *hw, u32 offset, u32 value)
  *  Updates the Multicast Table Array.
  *  The caller must have a packed mc_addr_list of multicast addresses.
  **/
-void e1000_update_mc_addr_list(struct e1000_hw *hw, u8 *mc_addr_list,
-			       u32 mc_addr_count)
+s32
+e1000_update_mc_addr_list(struct e1000_hw *hw, u8 *mc_addr_list,
+			 u32 mc_addr_count)
 {
-	if (hw->mac.ops.update_mc_addr_list)
-		hw->mac.ops.update_mc_addr_list(hw, mc_addr_list,
-						mc_addr_count);
+	if (hw->mac.ops.update_mc_addr_list != NULL)
+		return hw->mac.ops.update_mc_addr_list(hw, mc_addr_list,
+						       mc_addr_count);
+
+	return E1000_SUCCESS;
 }
 
 /**
diff --git a/drivers/net/intel/e1000/base/e1000_api.h b/drivers/net/intel/e1000/base/e1000_api.h
index 1f81f49bd5..059d634db0 100644
--- a/drivers/net/intel/e1000/base/e1000_api.h
+++ b/drivers/net/intel/e1000/base/e1000_api.h
@@ -41,8 +41,8 @@ s32 e1000_disable_pcie_primary(struct e1000_hw *hw);
 void e1000_config_collision_dist(struct e1000_hw *hw);
 int e1000_rar_set(struct e1000_hw *hw, u8 *addr, u32 index);
 u32 e1000_hash_mc_addr(struct e1000_hw *hw, u8 *mc_addr);
-void e1000_update_mc_addr_list(struct e1000_hw *hw, u8 *mc_addr_list,
-			       u32 mc_addr_count);
+s32 e1000_update_mc_addr_list(struct e1000_hw *hw, u8 *mc_addr_list,
+			     u32 mc_addr_count);
 s32 e1000_setup_led(struct e1000_hw *hw);
 s32 e1000_cleanup_led(struct e1000_hw *hw);
 s32 e1000_check_reset_block(struct e1000_hw *hw);
diff --git a/drivers/net/intel/e1000/base/e1000_hw.h b/drivers/net/intel/e1000/base/e1000_hw.h
index 335a018776..033e9a3db0 100644
--- a/drivers/net/intel/e1000/base/e1000_hw.h
+++ b/drivers/net/intel/e1000/base/e1000_hw.h
@@ -756,7 +756,8 @@ struct e1000_mac_operations {
 	s32  (*get_link_up_info)(struct e1000_hw *, u16 *, u16 *);
 	s32  (*led_on)(struct e1000_hw *);
 	s32  (*led_off)(struct e1000_hw *);
-	void (*update_mc_addr_list)(struct e1000_hw *, u8 *, u32);
+	s32  (*update_mc_addr_list)(struct e1000_hw *hw, u8 *mc_addr_list,
+				   u32 mc_addr_count);
 	s32  (*reset_hw)(struct e1000_hw *);
 	s32  (*init_hw)(struct e1000_hw *);
 	s32  (*set_eee)(struct e1000_hw *, bool, bool, bool);
diff --git a/drivers/net/intel/e1000/base/e1000_ich8lan.c b/drivers/net/intel/e1000/base/e1000_ich8lan.c
index ed86c24af6..cb22a78df5 100644
--- a/drivers/net/intel/e1000/base/e1000_ich8lan.c
+++ b/drivers/net/intel/e1000/base/e1000_ich8lan.c
@@ -51,9 +51,8 @@ STATIC bool e1000_check_mng_mode_pchlan(struct e1000_hw *hw);
 STATIC int  e1000_rar_set_pch2lan(struct e1000_hw *hw, u8 *addr, u32 index);
 STATIC int  e1000_rar_set_pch_lpt(struct e1000_hw *hw, u8 *addr, u32 index);
 STATIC s32 e1000_sw_lcd_config_ich8lan(struct e1000_hw *hw);
-STATIC void e1000_update_mc_addr_list_pch2lan(struct e1000_hw *hw,
-					      u8 *mc_addr_list,
-					      u32 mc_addr_count);
+static s32 e1000_update_mc_addr_list_pch2lan(struct e1000_hw *hw,
+					   u8 *mc_addr_list, u32 mc_addr_count);
 STATIC s32  e1000_check_reset_block_ich8lan(struct e1000_hw *hw);
 STATIC s32  e1000_phy_hw_reset_ich8lan(struct e1000_hw *hw);
 STATIC s32  e1000_set_lplu_state_pchlan(struct e1000_hw *hw, bool active);
@@ -2194,9 +2193,9 @@ STATIC int e1000_rar_set_pch_lpt(struct e1000_hw *hw, u8 *addr, u32 index)
  *  Updates entire Multicast Table Array of the PCH2 MAC and PHY.
  *  The caller must have a packed mc_addr_list of multicast addresses.
  **/
-STATIC void e1000_update_mc_addr_list_pch2lan(struct e1000_hw *hw,
-					      u8 *mc_addr_list,
-					      u32 mc_addr_count)
+static s32
+e1000_update_mc_addr_list_pch2lan(struct e1000_hw *hw, u8 *mc_addr_list,
+				 u32 mc_addr_count)
 {
 	u16 phy_reg = 0;
 	int i;
@@ -2208,7 +2207,7 @@ STATIC void e1000_update_mc_addr_list_pch2lan(struct e1000_hw *hw,
 
 	ret_val = hw->phy.ops.acquire(hw);
 	if (ret_val)
-		return;
+		return E1000_SUCCESS;
 
 	ret_val = e1000_enable_phy_wakeup_reg_access_bm(hw, &phy_reg);
 	if (ret_val)
@@ -2227,6 +2226,7 @@ STATIC void e1000_update_mc_addr_list_pch2lan(struct e1000_hw *hw,
 
 release:
 	hw->phy.ops.release(hw);
+	return E1000_SUCCESS;
 }
 
 /**
diff --git a/drivers/net/intel/e1000/base/e1000_mac.c b/drivers/net/intel/e1000/base/e1000_mac.c
index f794e24b75..c7fa52c0b8 100644
--- a/drivers/net/intel/e1000/base/e1000_mac.c
+++ b/drivers/net/intel/e1000/base/e1000_mac.c
@@ -97,17 +97,17 @@ bool e1000_null_mng_mode(struct e1000_hw E1000_UNUSEDARG *hw)
 }
 
 /**
- *  e1000_null_update_mc - No-op function, return void
+ *  e1000_null_update_mc - No-op function, returns 0
  *  @hw: pointer to the HW structure
  *  @h: dummy variable
  *  @a: dummy variable
  **/
-void e1000_null_update_mc(struct e1000_hw E1000_UNUSEDARG *hw,
-			  u8 E1000_UNUSEDARG *h, u32 E1000_UNUSEDARG a)
+s32
+e1000_null_update_mc(struct e1000_hw *hw, u8 *h, u32 a)
 {
 	DEBUGFUNC("e1000_null_update_mc");
 	UNREFERENCED_3PARAMETER(hw, h, a);
-	return;
+	return E1000_SUCCESS;
 }
 
 /**
@@ -590,8 +590,9 @@ static void e1000_i21x_mta_workaround(struct e1000_hw *hw)
  *  Updates entire Multicast Table Array.
  *  The caller must have a packed mc_addr_list of multicast addresses.
  **/
-void e1000_update_mc_addr_list_generic(struct e1000_hw *hw,
-				       u8 *mc_addr_list, u32 mc_addr_count)
+s32
+e1000_update_mc_addr_list_generic(struct e1000_hw *hw, u8 *mc_addr_list,
+				  u32 mc_addr_count)
 {
 	u32 hash_value, hash_bit, hash_reg;
 	int i;
@@ -618,6 +619,8 @@ void e1000_update_mc_addr_list_generic(struct e1000_hw *hw,
 	E1000_WRITE_FLUSH(hw);
 	if (hw->mac.type == e1000_i210 || hw->mac.type == e1000_i211)
 		e1000_i21x_mta_workaround(hw);
+
+	return E1000_SUCCESS;
 }
 
 /**
diff --git a/drivers/net/intel/e1000/base/e1000_mac.h b/drivers/net/intel/e1000/base/e1000_mac.h
index 0b56178e5d..7d0cbf08f4 100644
--- a/drivers/net/intel/e1000/base/e1000_mac.h
+++ b/drivers/net/intel/e1000/base/e1000_mac.h
@@ -11,7 +11,7 @@ void e1000_null_mac_generic(struct e1000_hw *hw);
 s32  e1000_null_ops_generic(struct e1000_hw *hw);
 s32  e1000_null_link_info(struct e1000_hw *hw, u16 *s, u16 *d);
 bool e1000_null_mng_mode(struct e1000_hw *hw);
-void e1000_null_update_mc(struct e1000_hw *hw, u8 *h, u32 a);
+s32  e1000_null_update_mc(struct e1000_hw *hw, u8 *h, u32 a);
 void e1000_null_write_vfta(struct e1000_hw *hw, u32 a, u32 b);
 int  e1000_null_rar_set(struct e1000_hw *hw, u8 *h, u32 a);
 s32  e1000_blink_led_generic(struct e1000_hw *hw);
@@ -37,7 +37,7 @@ s32  e1000_get_speed_and_duplex_fiber_serdes_generic(struct e1000_hw *hw,
 s32  e1000_id_led_init_generic(struct e1000_hw *hw);
 s32  e1000_led_on_generic(struct e1000_hw *hw);
 s32  e1000_led_off_generic(struct e1000_hw *hw);
-void e1000_update_mc_addr_list_generic(struct e1000_hw *hw,
+s32  e1000_update_mc_addr_list_generic(struct e1000_hw *hw,
 				       u8 *mc_addr_list, u32 mc_addr_count);
 int e1000_rar_set_generic(struct e1000_hw *hw, u8 *addr, u32 index);
 s32  e1000_set_default_fc_generic(struct e1000_hw *hw);
diff --git a/drivers/net/intel/e1000/base/e1000_vf.c b/drivers/net/intel/e1000/base/e1000_vf.c
index 488ac3a94b..44833a7267 100644
--- a/drivers/net/intel/e1000/base/e1000_vf.c
+++ b/drivers/net/intel/e1000/base/e1000_vf.c
@@ -18,7 +18,8 @@ STATIC s32 e1000_get_link_up_info_vf(struct e1000_hw *hw, u16 *speed,
 				     u16 *duplex);
 STATIC s32 e1000_init_hw_vf(struct e1000_hw *hw);
 STATIC s32 e1000_reset_hw_vf(struct e1000_hw *hw);
-STATIC void e1000_update_mc_addr_list_vf(struct e1000_hw *hw, u8 *, u32);
+static s32 e1000_update_mc_addr_list_vf(struct e1000_hw *hw,
+				       u8 *mc_addr_list, u32 mc_addr_count);
 STATIC int  e1000_rar_set_vf(struct e1000_hw *, u8 *, u32);
 STATIC s32 e1000_read_mac_addr_vf(struct e1000_hw *);
 
@@ -353,15 +354,28 @@ STATIC u32 e1000_hash_mc_addr_vf(struct e1000_hw *hw, u8 *mc_addr)
 	return hash_value;
 }
 
-STATIC void e1000_write_msg_read_ack(struct e1000_hw *hw,
-				     u32 *msg, u16 size)
+static s32
+e1000_write_msg_read_ack(struct e1000_hw *hw, u32 *msg, u16 size)
 {
 	struct e1000_mbx_info *mbx = &hw->mbx;
 	u32 retmsg[E1000_VFMAILBOX_SIZE];
-	s32 retval = mbx->ops.write_posted(hw, msg, size, 0);
+	s32 retval;
 
-	if (!retval)
-		mbx->ops.read_posted(hw, retmsg, E1000_VFMAILBOX_SIZE, 0);
+	retval = mbx->ops.write_posted(hw, msg, size, 0);
+	if (retval != E1000_SUCCESS)
+		return retval;
+
+	retval = mbx->ops.read_posted(hw, retmsg, E1000_VFMAILBOX_SIZE, 0);
+	if (retval != E1000_SUCCESS)
+		return retval;
+
+	if ((retmsg[0] & E1000_VT_MSGTYPE_NACK) != 0)
+		return -E1000_ERR_MBX;
+
+	if ((retmsg[0] & E1000_VT_MSGTYPE_ACK) == 0)
+		return -E1000_ERR_MBX;
+
+	return E1000_SUCCESS;
 }
 
 /**
@@ -373,8 +387,9 @@ STATIC void e1000_write_msg_read_ack(struct e1000_hw *hw,
  *  Updates the Multicast Table Array.
  *  The caller must have a packed mc_addr_list of multicast addresses.
  **/
-void e1000_update_mc_addr_list_vf(struct e1000_hw *hw,
-				  u8 *mc_addr_list, u32 mc_addr_count)
+static s32
+e1000_update_mc_addr_list_vf(struct e1000_hw *hw, u8 *mc_addr_list,
+			    u32 mc_addr_count)
 {
 	u32 msgbuf[E1000_VFMAILBOX_SIZE] = {0};
 	u16 *hash_list = (u16 *)&msgbuf[1];
@@ -410,7 +425,7 @@ void e1000_update_mc_addr_list_vf(struct e1000_hw *hw,
 		mc_addr_list += ETH_ADDR_LEN;
 	}
 
-	e1000_write_msg_read_ack(hw, msgbuf, E1000_VFMAILBOX_SIZE);
+	return e1000_write_msg_read_ack(hw, msgbuf, E1000_VFMAILBOX_SIZE);
 }
 
 /**
@@ -436,14 +451,15 @@ void e1000_vfta_set_vf(struct e1000_hw *hw, u16 vid, bool set)
  *  @hw: pointer to the HW structure
  *  @max_size: value to assign to max frame size
  **/
-void e1000_rlpml_set_vf(struct e1000_hw *hw, u16 max_size)
+s32
+e1000_rlpml_set_vf(struct e1000_hw *hw, u16 max_size)
 {
 	u32 msgbuf[2];
 
 	msgbuf[0] = E1000_VF_SET_LPE;
 	msgbuf[1] = max_size;
 
-	e1000_write_msg_read_ack(hw, msgbuf, 2);
+	return e1000_write_msg_read_ack(hw, msgbuf, 2);
 }
 
 /**
diff --git a/drivers/net/intel/e1000/base/e1000_vf.h b/drivers/net/intel/e1000/base/e1000_vf.h
index 4bec21c935..ae37fbb6fb 100644
--- a/drivers/net/intel/e1000/base/e1000_vf.h
+++ b/drivers/net/intel/e1000/base/e1000_vf.h
@@ -173,7 +173,8 @@ struct e1000_mac_operations {
 	void (*clear_vfta)(struct e1000_hw *);
 	s32  (*get_bus_info)(struct e1000_hw *);
 	s32  (*get_link_up_info)(struct e1000_hw *, u16 *, u16 *);
-	void (*update_mc_addr_list)(struct e1000_hw *, u8 *, u32);
+	s32  (*update_mc_addr_list)(struct e1000_hw *hw, u8 *mc_addr_list,
+				   u32 mc_addr_count);
 	s32  (*reset_hw)(struct e1000_hw *);
 	s32  (*init_hw)(struct e1000_hw *);
 	s32  (*setup_link)(struct e1000_hw *);
@@ -261,6 +262,6 @@ enum e1000_promisc_type {
 /* These functions must be implemented by drivers */
 s32  e1000_read_pcie_cap_reg(struct e1000_hw *hw, u32 reg, u16 *value);
 void e1000_vfta_set_vf(struct e1000_hw *, u16, bool);
-void e1000_rlpml_set_vf(struct e1000_hw *, u16);
+s32 e1000_rlpml_set_vf(struct e1000_hw *hw, u16 max_size);
 s32 e1000_promisc_set_vf(struct e1000_hw *, enum e1000_promisc_type);
 #endif /* _E1000_VF_H_ */
diff --git a/drivers/net/intel/e1000/em_ethdev.c b/drivers/net/intel/e1000/em_ethdev.c
index 80029aa87b..4249b31124 100644
--- a/drivers/net/intel/e1000/em_ethdev.c
+++ b/drivers/net/intel/e1000/em_ethdev.c
@@ -2015,6 +2015,7 @@ eth_em_set_mc_addr_list(struct rte_eth_dev *dev,
 			uint32_t nb_mc_addr)
 {
 	struct e1000_hw *hw;
+	s32 ret;
 
 	/*
 	 * This function calls into the base driver, which in turn will use
@@ -2025,7 +2026,10 @@ eth_em_set_mc_addr_list(struct rte_eth_dev *dev,
 		return -E_RTE_SECONDARY;
 
 	hw = E1000_DEV_PRIVATE_TO_HW(dev->data->dev_private);
-	e1000_update_mc_addr_list(hw, (u8 *)mc_addr_set, nb_mc_addr);
+	ret = e1000_update_mc_addr_list(hw, (u8 *)mc_addr_set, nb_mc_addr);
+	if (ret != E1000_SUCCESS)
+		return -EIO;
+
 	return 0;
 }
 
diff --git a/drivers/net/intel/e1000/igb_ethdev.c b/drivers/net/intel/e1000/igb_ethdev.c
index c65a468b26..e41651ddb0 100644
--- a/drivers/net/intel/e1000/igb_ethdev.c
+++ b/drivers/net/intel/e1000/igb_ethdev.c
@@ -2428,7 +2428,9 @@ eth_igbvf_infos_get(struct rte_eth_dev *dev, struct rte_eth_dev_info *dev_info)
 	struct e1000_hw *hw = E1000_DEV_PRIVATE_TO_HW(dev->data->dev_private);
 
 	dev_info->min_rx_bufsize = 256; /* See BSIZE field of RCTL register. */
-	dev_info->max_rx_pktlen  = 0x3FFF; /* See RLPML register. */
+	dev_info->max_rx_pktlen = RTE_ETHER_MAX_JUMBO_FRAME_LEN;
+	dev_info->max_mtu = dev_info->max_rx_pktlen -
+			E1000_ETH_OVERHEAD - VLAN_TAG_SIZE;
 	dev_info->max_mac_addrs = hw->mac.rar_entry_count;
 	dev_info->tx_offload_capa = RTE_ETH_TX_OFFLOAD_VLAN_INSERT |
 				RTE_ETH_TX_OFFLOAD_IPV4_CKSUM  |
@@ -4799,6 +4801,7 @@ eth_igb_set_mc_addr_list(struct rte_eth_dev *dev,
 			 uint32_t nb_mc_addr)
 {
 	struct e1000_hw *hw;
+	s32 ret;
 
 	/*
 	 * This function calls into the base driver, which in turn will use
@@ -4809,7 +4812,10 @@ eth_igb_set_mc_addr_list(struct rte_eth_dev *dev,
 		return -E_RTE_SECONDARY;
 
 	hw = E1000_DEV_PRIVATE_TO_HW(dev->data->dev_private);
-	e1000_update_mc_addr_list(hw, (u8 *)mc_addr_set, nb_mc_addr);
+	ret = e1000_update_mc_addr_list(hw, (u8 *)mc_addr_set, nb_mc_addr);
+	if (ret != E1000_SUCCESS)
+		return -EIO;
+
 	return 0;
 }
 
diff --git a/drivers/net/intel/e1000/igb_pf.c b/drivers/net/intel/e1000/igb_pf.c
index e7f77e69da..8b228207fe 100644
--- a/drivers/net/intel/e1000/igb_pf.c
+++ b/drivers/net/intel/e1000/igb_pf.c
@@ -399,11 +399,9 @@ igb_vf_set_rlpml(struct rte_eth_dev *dev, uint32_t vf, uint32_t *msgbuf)
 {
 	struct e1000_hw *hw = E1000_DEV_PRIVATE_TO_HW(dev->data->dev_private);
 	uint16_t rlpml = msgbuf[1] & E1000_VMOLR_RLPML_MASK;
-	uint32_t max_frame = rlpml + RTE_ETHER_HDR_LEN + RTE_ETHER_CRC_LEN;
 	uint32_t vmolr;
 
-	if (max_frame < RTE_ETHER_MIN_LEN ||
-			max_frame > RTE_ETHER_MAX_JUMBO_FRAME_LEN)
+	if (rlpml < RTE_ETHER_MIN_LEN || rlpml > RTE_ETHER_MAX_JUMBO_FRAME_LEN)
 		return -1;
 
 	vmolr = E1000_READ_REG(hw, E1000_VMOLR(vf));
diff --git a/drivers/net/intel/e1000/igb_rxtx.c b/drivers/net/intel/e1000/igb_rxtx.c
index ef531f1cd4..b5dafd2d45 100644
--- a/drivers/net/intel/e1000/igb_rxtx.c
+++ b/drivers/net/intel/e1000/igb_rxtx.c
@@ -2633,8 +2633,10 @@ eth_igbvf_rx_init(struct rte_eth_dev *dev)
 	hw = E1000_DEV_PRIVATE_TO_HW(dev->data->dev_private);
 
 	/* setup MTU */
-	max_len = dev->data->mtu + E1000_ETH_OVERHEAD;
-	e1000_rlpml_set_vf(hw, (uint16_t)(max_len + VLAN_TAG_SIZE));
+	max_len = dev->data->mtu + E1000_ETH_OVERHEAD + VLAN_TAG_SIZE;
+	ret = e1000_rlpml_set_vf(hw, (uint16_t)max_len);
+	if (ret != E1000_SUCCESS)
+		return -EIO;
 
 	/* Configure and enable each RX queue. */
 	rctl_bsize = 0;

