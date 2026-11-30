Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE28606A332
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=R+X3AKm7
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 743DB40E49;
	Mon, 30 Nov 2026 22:52:49 +0100 (CET)
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com
 [209.85.215.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 96D1940B98
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:30 +0100 (CET)
Received: by mail-pg1-f174.google.com with SMTP id
 41be03b00d2f7-cde827b7b95so3828297a12.0
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075549;
 x=1796680349; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZxnuEcEeN257eVRo3LPDbR5DNVj9uW60k6wKbHr3RGY=;
 b=R+X3AKm7aefhG5phuMNAvDaAFsaP9tu8MKpoe/UXQzuyVOdypV0Bky/eQbbG0K7+uI
 As7//cbmpAZiO9eDw8fOJLDqVmGDlppPCje2WlTopQNs2Akn3/VCz/IgqnHqlFAthaQ5
 jZYlmQXke77YhWv0GZAwQwoO5M9LxM0tCL9vvaSgBDpPO0nMhtR83gToWMOroc8/UNJJ
 B2rF04cGbjHTWmRHqBGqNmhzcCvTQsVZCpJgNzGulubo9WP+UDpngKtT09NDlO+D5WAI
 D2tfM2Fz4K6YkmbZeoLOqS7A8Duksh4saTkaD0L7dn4bUibSsDmXcYeGWOwbvJgdK8q0
 +SKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075549; x=1796680349;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZxnuEcEeN257eVRo3LPDbR5DNVj9uW60k6wKbHr3RGY=;
 b=HePw6bZLtHNrxAw4DquJhVtUL58E0PJjKbPJYPB0Nkm9Fsz+10g6ljFz4fiih35imY
 L55Ti5QsteSHl0i0zSjv90R2JV+C0DlEmTH+N/hSfvgvJNLTFEymg/ZDqiM0UTI7IggI
 QJfWU6Etz/XxYTMScrB8m9pEj5ToleuWgiijrcjMH/4/tjMBe7vT8B/6UxIl9OGLg1Bz
 2cvAtm3D7gZVbkYn0dTiEF3nZi1XYjw6b5/8RBa3pgzPm6DpVfuXF3hUE2ODqDC+3Ans
 l/adMSVPObrEpNcW3QPtXEbLet22M0OIoAghmDhOe3NBlfsfNwNcO5gCKQ0deH3BBq7Z
 J2aA==
X-Gm-Message-State: APuU4Z9uYZPEqVI5TYrH5VwThcFzOBg8c9EJMwxS6n/vk4+x9bCeQGVv
 pgStmtq4RDCTdCYMLtjOMDthzhhD80JJAHGEbCHhcamkfb8JmYf6IYzB8Fg0JeCbqAANTjgpsk4
 MuOztAcA=
X-Gm-Gg: AZFdTZeL1FeqlPvGJEBMpjK1K91QFnGhBtMNRfGOYoEfpz6/cRc3PmcBpji1eBF1pMu
 FZrpbEPfZfUhzqdkjMgLOOu+2Mn58YpCHjooJ56Tv/JPMC1g/kk/lz4Wzxz27kmiRQXOn/p7Zn4
 gVB59Z5RZOVFvPl4+4Jn7vkM/4XYchmhLl8P4td6v7KWEgqhqzySs0/rLZ7NyNVeaZ1PYXEDw4h
 Pz13mvJ/ciI+/ZQHgEyoVUuRAW+x7ORBYVC+4vh3HIYShDPRmYvm0NZxwbs6ohs/LK57nryJIZu
 jcDySUBDNo12ugRoGGymQMB2fQM9BcRUoHibFAoPwPJ2SDIZ7LPsacgysAcKg1TzxF2q9HJe01o
 ANBEEZnuzmrky1MDFtP5OxJfVc/DmpEE/wYTJEASCF/nGo+2dG73TI2Ikqd9Xn/YNVzw2Tko450
 +LD3MROsyNnhflHrX3YRMC4SN/CqLRwylkQW6K2YNIOYhzSt+q/GVADWGl2dxtqf+Uo2IzI09d4
 oFNKwwWB3DYuae7BzJhfogaHhvmVL5tPcYjeOVSYf2ereYIo0648FMmrgpYuRF63qe262YPKLZk
 hXSQfiuriR2JaSZBjXYvid86sUeXTK1p5pxu4nl8n4Df6ECGXGVvD6lCDWCot3m0EoMK
X-Received: by 2002:a05:6300:8095:b0:3dd:85a8:4c57 with SMTP id
 adf61e73a8af0-4014c946783mr29856624637.30.1796075548945; 
 Mon, 30 Nov 2026 13:52:28 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:28 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Dariusz Sosnowski <dsosnowski@nvidia.com>
Subject: [PATCH v2 36/38] drivers: remove unreachable statements
Date: Mon, 30 Nov 2026 13:49:42 -0800
Message-ID: <20261130215203.886245-37-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130215203.886245-1-stephen@networkplumber.org>
References: <20261129205006.1440292-1-stephen@networkplumber.org>
 <20261130215203.886245-1-stephen@networkplumber.org>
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

Clang with -Wunreachable-code-aggressive reports break statements
after a return or rte_panic(), and returns after a switch where
every case returns.

Remove them. Extra defensive code does not help: with the trailing
return gone, adding a case that forgets to return becomes a
compiler error instead of silently returning zero.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
Acked-by: Dariusz Sosnowski <dsosnowski@nvidia.com>
---
 drivers/common/cnxk/roc_nix_fc.c              |  2 --
 drivers/common/mlx5/linux/mlx5_nl.c           |  1 -
 drivers/crypto/caam_jr/caam_jr.c              |  1 -
 drivers/crypto/openssl/rte_openssl_pmd.c      |  1 -
 drivers/dma/dpaa/dpaa_qdma.c                  |  2 --
 drivers/event/dsw/dsw_xstats.c                |  1 -
 drivers/ml/cnxk/cnxk_ml_ops.c                 | 10 ----------
 drivers/net/bnx2x/bnx2x.c                     |  2 --
 drivers/net/cnxk/cnxk_ethdev_mtr.c            |  3 ---
 drivers/net/intel/ipn3ke/ipn3ke_representor.c |  3 ---
 drivers/net/intel/ipn3ke/ipn3ke_tm.c          |  1 -
 drivers/net/mlx5/linux/mlx5_mp_os.c           |  1 -
 drivers/net/mlx5/mlx5_flow_dv.c               |  1 -
 drivers/net/mlx5/mlx5_flow_flex.c             |  1 -
 drivers/net/mlx5/mlx5_flow_hw.c               |  1 -
 drivers/net/sfc/sfc_mae.c                     |  2 --
 drivers/vdpa/ifc/ifcvf_vdpa.c                 |  4 ----
 drivers/vdpa/mlx5/mlx5_vdpa_cthread.c         |  1 -
 drivers/vdpa/mlx5/mlx5_vdpa_event.c           |  2 --
 drivers/vdpa/nfp/nfp_vdpa.c                   |  5 -----
 20 files changed, 45 deletions(-)

diff --git a/drivers/common/cnxk/roc_nix_fc.c b/drivers/common/cnxk/roc_nix_fc.c
index 8164a2ba0e..c0ba4c39ed 100644
--- a/drivers/common/cnxk/roc_nix_fc.c
+++ b/drivers/common/cnxk/roc_nix_fc.c
@@ -550,8 +550,6 @@ nix_rx_chan_multi_bpid_cfg(struct roc_nix *roc_nix, uint8_t chan, uint16_t bpid,
 	} else {
 		return roc_nix_chan_bpid_set(roc_nix, chan, bpid, 1, false);
 	}
-
-	return 0;
 }
 
 #define NIX_BPID_INVALID 0xFFFF
diff --git a/drivers/common/mlx5/linux/mlx5_nl.c b/drivers/common/mlx5/linux/mlx5_nl.c
index cc33a9231f..a169bd8387 100644
--- a/drivers/common/mlx5/linux/mlx5_nl.c
+++ b/drivers/common/mlx5/linux/mlx5_nl.c
@@ -2061,7 +2061,6 @@ mlx5_nl_read_events(int nlsk_fd, mlx5_nl_event_cb *cb, void *cb_arg)
 			size -= aligned_len;
 		}
 	}
-	return 0;
 }
 
 static int
diff --git a/drivers/crypto/caam_jr/caam_jr.c b/drivers/crypto/caam_jr/caam_jr.c
index 01a9bed1ff..a77f1fed31 100644
--- a/drivers/crypto/caam_jr/caam_jr.c
+++ b/drivers/crypto/caam_jr/caam_jr.c
@@ -593,7 +593,6 @@ hw_poll_job_ring(struct sec_job_ring_t *job_ring,
 				false_alarm, real_poll,
 				sec_error_code, job_ring->cidx);
 			rte_panic("CAAM JR descriptor NULL");
-			return notified_descs_no;
 		}
 		current_desc = (struct job_descriptor *)
 				caam_jr_dma_ptov(current_desc_addr);
diff --git a/drivers/crypto/openssl/rte_openssl_pmd.c b/drivers/crypto/openssl/rte_openssl_pmd.c
index 8791186fec..3ae8ecf6ac 100644
--- a/drivers/crypto/openssl/rte_openssl_pmd.c
+++ b/drivers/crypto/openssl/rte_openssl_pmd.c
@@ -670,7 +670,6 @@ openssl_set_session_auth_parameters(struct openssl_session *sess,
 						xform->auth.digest_length,
 						xform->auth.key.data,
 						&sess->cipher.ctx);
-		break;
 
 	case RTE_CRYPTO_AUTH_MD5:
 	case RTE_CRYPTO_AUTH_SHA1:
diff --git a/drivers/dma/dpaa/dpaa_qdma.c b/drivers/dma/dpaa/dpaa_qdma.c
index d8bece700a..47e925afab 100644
--- a/drivers/dma/dpaa/dpaa_qdma.c
+++ b/drivers/dma/dpaa/dpaa_qdma.c
@@ -708,8 +708,6 @@ fsl_qdma_enqueue_overflow(struct fsl_qdma_queue *fsl_queue)
 		check_num = 0;
 	}
 	goto overflow_check;
-
-	return 0;
 }
 
 static int
diff --git a/drivers/event/dsw/dsw_xstats.c b/drivers/event/dsw/dsw_xstats.c
index f61dfd80a8..71c3aa6670 100644
--- a/drivers/event/dsw/dsw_xstats.c
+++ b/drivers/event/dsw/dsw_xstats.c
@@ -326,7 +326,6 @@ dsw_xstats_get(const struct rte_eventdev *dev,
 		RTE_ASSERT(false);
 		return -1;
 	}
-	return 0;
 }
 
 struct find_ctx {
diff --git a/drivers/ml/cnxk/cnxk_ml_ops.c b/drivers/ml/cnxk/cnxk_ml_ops.c
index dc05764306..e249fc0ed9 100644
--- a/drivers/ml/cnxk/cnxk_ml_ops.c
+++ b/drivers/ml/cnxk/cnxk_ml_ops.c
@@ -281,8 +281,6 @@ cnxk_ml_dev_xstat_get(struct cnxk_ml_dev *cnxk_mldev, uint16_t obj_idx __rte_unu
 	default:
 		return -1;
 	}
-
-	return 0;
 }
 
 static uint64_t
@@ -485,8 +483,6 @@ cnxk_ml_dev_info_get(struct rte_ml_dev *dev, struct rte_ml_dev_info *dev_info)
 		return cn10k_ml_dev_info_get(cnxk_mldev, dev_info);
 	else
 		return mvtvm_ml_dev_info_get(cnxk_mldev, dev_info);
-
-	return 0;
 }
 
 static int
@@ -815,8 +811,6 @@ cnxk_ml_dev_dump(struct rte_ml_dev *dev, FILE *fp)
 		return cn10k_ml_dev_dump(cnxk_mldev, fp);
 	else
 		return mvtvm_ml_dev_dump(cnxk_mldev, fp);
-
-	return 0;
 }
 
 static int
@@ -1344,8 +1338,6 @@ cnxk_ml_model_start(struct rte_ml_dev *dev, uint16_t model_id)
 		return cn10k_ml_model_start(cnxk_mldev, model);
 	else
 		return tvmrt_ml_model_start(cnxk_mldev, model);
-
-	return 0;
 }
 
 int
@@ -1369,8 +1361,6 @@ cnxk_ml_model_stop(struct rte_ml_dev *dev, uint16_t model_id)
 		return cn10k_ml_model_stop(cnxk_mldev, model);
 	else
 		return tvmrt_ml_model_stop(cnxk_mldev, model);
-
-	return 0;
 }
 
 static int
diff --git a/drivers/net/bnx2x/bnx2x.c b/drivers/net/bnx2x/bnx2x.c
index 2924fed66b..8024d921fe 100644
--- a/drivers/net/bnx2x/bnx2x.c
+++ b/drivers/net/bnx2x/bnx2x.c
@@ -1397,7 +1397,6 @@ static void bnx2x_drain_tx_queues(struct bnx2x_softc *sc)
 					   "Timeout waiting for fp[%d] "
 					   "transmits to complete!", i);
 				rte_panic("tx drain failure");
-				return;
 			}
 
 			count--;
@@ -10938,7 +10937,6 @@ bnx2x_send_final_clnup(struct bnx2x_softc *sc, uint8_t clnup_func,
 		PMD_DRV_LOG(DEBUG, sc, "At timeout completion address contained %x",
 			    (REG_RD(sc, comp_addr)));
 		rte_panic("FLR cleanup failed");
-		return -1;
 	}
 
 	/* Zero completion for nxt FLR */
diff --git a/drivers/net/cnxk/cnxk_ethdev_mtr.c b/drivers/net/cnxk/cnxk_ethdev_mtr.c
index 992e2d446e..e20196da1d 100644
--- a/drivers/net/cnxk/cnxk_ethdev_mtr.c
+++ b/drivers/net/cnxk/cnxk_ethdev_mtr.c
@@ -302,7 +302,6 @@ update_mtr_err(uint32_t act_color, struct rte_mtr_error *error, bool action)
 			str = "Green action is null";
 			goto notvalid;
 		}
-		break;
 	case RTE_COLOR_YELLOW:
 		if (action) {
 			str = "Yellow action is not valid";
@@ -311,7 +310,6 @@ update_mtr_err(uint32_t act_color, struct rte_mtr_error *error, bool action)
 			str = "Yellow action is null";
 			goto notvalid;
 		}
-		break;
 	case RTE_COLOR_RED:
 		if (action) {
 			str = "Red action is not valid";
@@ -320,7 +318,6 @@ update_mtr_err(uint32_t act_color, struct rte_mtr_error *error, bool action)
 			str = "Red action is null";
 			goto notvalid;
 		}
-		break;
 	}
 notsup:
 	return -rte_mtr_error_set(error, ENOTSUP,
diff --git a/drivers/net/intel/ipn3ke/ipn3ke_representor.c b/drivers/net/intel/ipn3ke/ipn3ke_representor.c
index 05aad6cd15..ee9a3844e3 100644
--- a/drivers/net/intel/ipn3ke/ipn3ke_representor.c
+++ b/drivers/net/intel/ipn3ke/ipn3ke_representor.c
@@ -672,7 +672,6 @@ uint32_t addr_hi, struct ipn3ke_hw *hw, uint16_t port_id)
 	statistics = statistics << IPN3KE_REGISTER_WIDTH;
 	statistics += statistics_lo;
 	return statistics;
-
 }
 
 static int
@@ -2587,8 +2586,6 @@ ipn3ke_rpst_scan_handle_request(__rte_unused void *param)
 		if (num == 0 || num == 0xffffff)
 			return 0;
 	}
-
-	return 0;
 }
 
 static int
diff --git a/drivers/net/intel/ipn3ke/ipn3ke_tm.c b/drivers/net/intel/ipn3ke/ipn3ke_tm.c
index 47b7734d4f..166ada60b9 100644
--- a/drivers/net/intel/ipn3ke/ipn3ke_tm.c
+++ b/drivers/net/intel/ipn3ke/ipn3ke_tm.c
@@ -600,7 +600,6 @@ ipn3ke_tm_level_capabilities_get(struct rte_eth_dev *dev,
 					RTE_TM_ERROR_TYPE_LEVEL_ID,
 					NULL,
 					rte_strerror(EINVAL));
-		break;
 	}
 
 	return 0;
diff --git a/drivers/net/mlx5/linux/mlx5_mp_os.c b/drivers/net/mlx5/linux/mlx5_mp_os.c
index ca7b1cfa97..9db9b61feb 100644
--- a/drivers/net/mlx5/linux/mlx5_mp_os.c
+++ b/drivers/net/mlx5/linux/mlx5_mp_os.c
@@ -59,7 +59,6 @@ mlx5_mp_os_handle_port_agnostic(const struct rte_mp_msg *mp_msg,
 	default:
 		return 1;
 	}
-	return -1;
 }
 
 int
diff --git a/drivers/net/mlx5/mlx5_flow_dv.c b/drivers/net/mlx5/mlx5_flow_dv.c
index 9cb7c59b83..9fdb0279ff 100644
--- a/drivers/net/mlx5/mlx5_flow_dv.c
+++ b/drivers/net/mlx5/mlx5_flow_dv.c
@@ -5015,7 +5015,6 @@ mlx5_flow_dv_convert_encap_data(const struct rte_flow_item *items, uint8_t *buf,
 						  RTE_FLOW_ERROR_TYPE_ACTION,
 						  (void *)items->type,
 						  "unsupported item type");
-			break;
 		}
 		temp_size += len;
 	}
diff --git a/drivers/net/mlx5/mlx5_flow_flex.c b/drivers/net/mlx5/mlx5_flow_flex.c
index baa5ddd977..f7f9ebb833 100644
--- a/drivers/net/mlx5/mlx5_flow_flex.c
+++ b/drivers/net/mlx5/mlx5_flow_flex.c
@@ -634,7 +634,6 @@ mlx5_flex_translate_next(struct mlx5_hca_flex_attr *attr,
 		return rte_flow_error_set
 			(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM, NULL,
 			 "unsupported next protocol field mode (OFFSET)");
-		break;
 	case FIELD_MODE_BITMASK:
 		return rte_flow_error_set
 			(error, EINVAL, RTE_FLOW_ERROR_TYPE_ITEM, NULL,
diff --git a/drivers/net/mlx5/mlx5_flow_hw.c b/drivers/net/mlx5/mlx5_flow_hw.c
index 62482c911d..e2ed9c89fa 100644
--- a/drivers/net/mlx5/mlx5_flow_hw.c
+++ b/drivers/net/mlx5/mlx5_flow_hw.c
@@ -723,7 +723,6 @@ mlx5_flow_hw_action_flags_get(const struct rte_flow_action actions[],
 			default:
 				goto error;
 			}
-			break;
 		case RTE_FLOW_ACTION_TYPE_DROP:
 			action_flags |= MLX5_FLOW_ACTION_DROP;
 			break;
diff --git a/drivers/net/sfc/sfc_mae.c b/drivers/net/sfc/sfc_mae.c
index b0e8b02b41..363bf45f42 100644
--- a/drivers/net/sfc/sfc_mae.c
+++ b/drivers/net/sfc/sfc_mae.c
@@ -4448,8 +4448,6 @@ sfc_mae_rule_parse_action_count(struct sfc_adapter *sa,
 
 	return sfc_mae_counter_add(sa, &counter_tmp, counterp);
 
-	return 0;
-
 fail_populate_count:
 fail_more_than_one:
 fail_no_service_core:
diff --git a/drivers/vdpa/ifc/ifcvf_vdpa.c b/drivers/vdpa/ifc/ifcvf_vdpa.c
index 508174ad39..835a1668d7 100644
--- a/drivers/vdpa/ifc/ifcvf_vdpa.c
+++ b/drivers/vdpa/ifc/ifcvf_vdpa.c
@@ -553,8 +553,6 @@ notify_relay(void *arg)
 			ifcvf_notify_queue(hw, qid);
 		}
 	}
-
-	return 0;
 }
 
 static int
@@ -998,8 +996,6 @@ vring_relay(void *arg)
 				ifcvf_notify_queue(&internal->hw, qid);
 		}
 	}
-
-	return 0;
 }
 
 static int
diff --git a/drivers/vdpa/mlx5/mlx5_vdpa_cthread.c b/drivers/vdpa/mlx5/mlx5_vdpa_cthread.c
index 84f611c1ab..978b1dce2a 100644
--- a/drivers/vdpa/mlx5/mlx5_vdpa_cthread.c
+++ b/drivers/vdpa/mlx5/mlx5_vdpa_cthread.c
@@ -225,7 +225,6 @@ mlx5_vdpa_c_thread_handle(void *arg)
 			rte_atomic_fetch_sub_explicit(task.remaining_cnt,
 			1, rte_memory_order_relaxed);
 	}
-	return 0;
 }
 
 static void
diff --git a/drivers/vdpa/mlx5/mlx5_vdpa_event.c b/drivers/vdpa/mlx5/mlx5_vdpa_event.c
index d18cf7d7e5..7deb429f2c 100644
--- a/drivers/vdpa/mlx5/mlx5_vdpa_event.c
+++ b/drivers/vdpa/mlx5/mlx5_vdpa_event.c
@@ -332,7 +332,6 @@ mlx5_vdpa_event_handle(void *arg)
 			}
 			mlx5_vdpa_timer_sleep(priv, max);
 		}
-		return 0;
 	case MLX5_VDPA_EVENT_MODE_ONLY_INTERRUPT:
 		do {
 			virtq = mlx5_vdpa_event_wait(priv);
@@ -344,7 +343,6 @@ mlx5_vdpa_event_handle(void *arg)
 				pthread_mutex_unlock(&virtq->virtq_lock);
 			}
 		} while (1);
-		return 0;
 	default:
 		return 0;
 	}
diff --git a/drivers/vdpa/nfp/nfp_vdpa.c b/drivers/vdpa/nfp/nfp_vdpa.c
index 76d7d616a6..8730398b7d 100644
--- a/drivers/vdpa/nfp/nfp_vdpa.c
+++ b/drivers/vdpa/nfp/nfp_vdpa.c
@@ -483,7 +483,6 @@ nfp_vdpa_stop(struct nfp_vdpa_dev *device,
 			rte_vhost_set_vring_base(vid, i,
 					vdpa_hw->vring[i].last_avail_idx,
 					vdpa_hw->vring[i].last_used_idx);
-
 }
 
 static int
@@ -635,8 +634,6 @@ nfp_vdpa_notify_epoll_wait(uint32_t queue_num,
 			nfp_vdpa_notify_queue(&device->hw, qid);
 		}
 	}
-
-	return 0;
 }
 
 static uint32_t
@@ -841,8 +838,6 @@ nfp_vdpa_vring_epoll_wait(uint32_t queue_num,
 			}
 		}
 	}
-
-	return 0;
 }
 
 static uint32_t
-- 
2.53.0

