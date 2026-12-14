Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08BA606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amicon.ru header.i=@amicon.ru header.a=rsa-sha256 header.s=mail header.b=HsY4+JWF
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id A5F5340169;
	Tue, 15 Dec 2026 11:20:35 +0100 (CET)
Received: from pmg.amicon.ru (mail.amicon.ru [77.108.111.100])
 by mails.dpdk.org (Postfix) with ESMTPS id 9B632400D2;
 Mon, 14 Dec 2026 15:09:24 +0100 (CET)
Received: from pmg.amicon.ru (localhost.localdomain [127.0.0.1])
 by pmg.amicon.ru (Proxmox) with ESMTP id 0CC2D101B2E;
 Mon, 14 Dec 2026 17:09:21 +0300 (MSK)
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
DKIM-Signature: v=1; a=rsa-sha256; d=amicon.ru; s=mail; c=simple/simple;
 t=1797257360; h=from:subject:to:date:message-id;
 bh=J+rA71CEqrqGkenqTFxK4uWr7n1guO7WQz/W4r57r/4=;
 b=HsY4+JWFhQMa8XnWZVIK8iEXaPVQIlaU0F70pi3byWWpkUp/7Km4wK1vz19vlcL7yT8FIA3oRKM
 nmI/orQBAWIXi46v/dTIaxUdGotg3i9H3acVmKHyA1J3Tf+jrp5VL4PIEsEaVLd1d/sK3hixY2oGf
 aW/s7xagVzjdk4M/+Dk7lu5jtVuwIVC1gDLP1YswV1lrx75RwsaxpVmYsFuWttDsDO8VKtTLysWqY
 2hWFNdxJTYaxGkN4FfUjU6wWMfYZzvF83ZEsVdzlUVIQsUyUf8Qol0KdDfTTToUf/D0D0UxFtOfaq
 CK35nvJCZE90N3LSlpBj7UEcuC4fTDdYgHdg==
From: Artem Novikov <naa@amicon.ru>
To: <dev@dpdk.org>
CC: <rrv@amicon.ru>, <abaranov@amicon.ru>, <bruce.richardson@intel.com>,
 <lvc-project@linuxtesting.org>, <stable@dpdk.org>, Artem Novikov
 <naa@amicon.ru>
Subject: [PATCH v2] net/e1000/base: report ICH8 downshift workaround errors
Date: Mon, 14 Dec 2026 17:09:07 +0300
Message-ID: <20261214140908.488939-1-naa@amicon.ru>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207092149.4121186-1-naa@amicon.ru>
References: <20261207092149.4121186-1-naa@amicon.ru>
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

The downshift workaround sets near-end loopback and then clears it.
If the second write cannot acquire the software flag, the bit may
remain set and the caller receives no indication of the failure.

Return the Kumeran access status. Propagate errors to callers that
return a status, stop PHY power-down before further register accesses,
and log a downshift failure during suspend.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 5a32a257f957 ("e1000: more NICs in base driver")
Cc: stable@dpdk.org
Signed-off-by: Andrey Baranov <abaranov@amicon.ru>
Signed-off-by: Artem Novikov <naa@amicon.ru>
---
v2: Add Andrey Baranov's Signed-off-by. No code changes.

 drivers/net/intel/e1000/base/e1000_ich8lan.c | 40 ++++++++++++--------
 drivers/net/intel/e1000/base/e1000_ich8lan.h |  2 +-
 2 files changed, 26 insertions(+), 16 deletions(-)

diff --git a/drivers/net/intel/e1000/base/e1000_ich8lan.c b/drivers/net/intel/e1000/base/e1000_ich8lan.c
index ed86c24af6..cc2729a4a0 100644
--- a/drivers/net/intel/e1000/base/e1000_ich8lan.c
+++ b/drivers/net/intel/e1000/base/e1000_ich8lan.c
@@ -3287,8 +3287,11 @@ STATIC s32 e1000_set_d0_lplu_state_ich8lan(struct e1000_hw *hw, bool active)
 		/* Call gig speed drop workaround on LPLU before accessing
 		 * any PHY registers
 		 */
-		if (hw->mac.type == e1000_ich8lan)
-			e1000_gig_downshift_workaround_ich8lan(hw);
+		if (hw->mac.type == e1000_ich8lan) {
+			ret_val = e1000_gig_downshift_workaround_ich8lan(hw);
+			if (ret_val)
+				return ret_val;
+		}
 
 		/* When LPLU is enabled, we should disable SmartSpeed */
 		ret_val = phy->ops.read_reg(hw,
@@ -3421,8 +3424,11 @@ STATIC s32 e1000_set_d3_lplu_state_ich8lan(struct e1000_hw *hw, bool active)
 		/* Call gig speed drop workaround on LPLU before accessing
 		 * any PHY registers
 		 */
-		if (hw->mac.type == e1000_ich8lan)
-			e1000_gig_downshift_workaround_ich8lan(hw);
+		if (hw->mac.type == e1000_ich8lan) {
+			ret_val = e1000_gig_downshift_workaround_ich8lan(hw);
+			if (ret_val)
+				return ret_val;
+		}
 
 		/* When LPLU is enabled, we should disable SmartSpeed */
 		ret_val = phy->ops.read_reg(hw,
@@ -5586,7 +5592,9 @@ STATIC s32 e1000_kmrn_lock_loss_workaround_ich8lan(struct e1000_hw *hw)
 	/* Call gig speed drop workaround on Gig disable before accessing
 	 * any PHY registers
 	 */
-	e1000_gig_downshift_workaround_ich8lan(hw);
+	ret_val = e1000_gig_downshift_workaround_ich8lan(hw);
+	if (ret_val)
+		return ret_val;
 
 	/* unable to acquire PCS lock */
 	return -E1000_ERR_PHY;
@@ -5649,8 +5657,9 @@ void e1000_igp3_phy_powerdown_workaround_ich8lan(struct e1000_hw *hw)
 		/* Call gig speed drop workaround on Gig disable before
 		 * accessing any PHY registers
 		 */
-		if (hw->mac.type == e1000_ich8lan)
-			e1000_gig_downshift_workaround_ich8lan(hw);
+		if (hw->mac.type == e1000_ich8lan &&
+		    e1000_gig_downshift_workaround_ich8lan(hw))
+			return;
 
 		/* Write VR power-down enable */
 		hw->phy.ops.read_reg(hw, IGP3_VR_CTRL, &data);
@@ -5681,7 +5690,7 @@ void e1000_igp3_phy_powerdown_workaround_ich8lan(struct e1000_hw *hw)
  *    2) Clear Kumeran Near-end loopback
  *  Should only be called for ICH8[m] devices with any 1G Phy.
  **/
-void e1000_gig_downshift_workaround_ich8lan(struct e1000_hw *hw)
+s32 e1000_gig_downshift_workaround_ich8lan(struct e1000_hw *hw)
 {
 	s32 ret_val;
 	u16 reg_data = 0;
@@ -5690,21 +5699,21 @@ void e1000_gig_downshift_workaround_ich8lan(struct e1000_hw *hw)
 
 	if ((hw->mac.type != e1000_ich8lan) ||
 	    (hw->phy.type == e1000_phy_ife))
-		return;
+		return E1000_SUCCESS;
 
 	ret_val = e1000_read_kmrn_reg_generic(hw, E1000_KMRNCTRLSTA_DIAG_OFFSET,
 					      &reg_data);
 	if (ret_val)
-		return;
+		return ret_val;
 	reg_data |= E1000_KMRNCTRLSTA_DIAG_NELPBK;
 	ret_val = e1000_write_kmrn_reg_generic(hw,
 					       E1000_KMRNCTRLSTA_DIAG_OFFSET,
 					       reg_data);
 	if (ret_val)
-		return;
+		return ret_val;
 	reg_data &= ~E1000_KMRNCTRLSTA_DIAG_NELPBK;
-	e1000_write_kmrn_reg_generic(hw, E1000_KMRNCTRLSTA_DIAG_OFFSET,
-				     reg_data);
+	return e1000_write_kmrn_reg_generic(hw, E1000_KMRNCTRLSTA_DIAG_OFFSET,
+					    reg_data);
 }
 
 /**
@@ -5825,8 +5834,9 @@ void e1000_suspend_workarounds_ich8lan(struct e1000_hw *hw)
 out:
 	E1000_WRITE_REG(hw, E1000_PHY_CTRL, phy_ctrl);
 
-	if (hw->mac.type == e1000_ich8lan)
-		e1000_gig_downshift_workaround_ich8lan(hw);
+	if (hw->mac.type == e1000_ich8lan &&
+	    e1000_gig_downshift_workaround_ich8lan(hw))
+		DEBUGOUT("Gig downshift workaround failed\n");
 
 	if (hw->mac.type >= e1000_pchlan) {
 		e1000_oem_bits_config_ich8lan(hw, false);
diff --git a/drivers/net/intel/e1000/base/e1000_ich8lan.h b/drivers/net/intel/e1000/base/e1000_ich8lan.h
index 43360400bc..72d3e426a4 100644
--- a/drivers/net/intel/e1000/base/e1000_ich8lan.h
+++ b/drivers/net/intel/e1000/base/e1000_ich8lan.h
@@ -290,7 +290,7 @@
 void e1000_set_kmrn_lock_loss_workaround_ich8lan(struct e1000_hw *hw,
 						 bool state);
 void e1000_igp3_phy_powerdown_workaround_ich8lan(struct e1000_hw *hw);
-void e1000_gig_downshift_workaround_ich8lan(struct e1000_hw *hw);
+s32 e1000_gig_downshift_workaround_ich8lan(struct e1000_hw *hw);
 void e1000_suspend_workarounds_ich8lan(struct e1000_hw *hw);
 u32 e1000_resume_workarounds_pchlan(struct e1000_hw *hw);
 s32 e1000_configure_k1_ich8lan(struct e1000_hw *hw, bool k1_enable);

