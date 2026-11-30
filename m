Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41816606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 21:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KJkDBBRJ
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E2B6D40E37;
	Mon, 30 Nov 2026 22:52:46 +0100 (CET)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by mails.dpdk.org (Postfix) with ESMTPS id 9533B40B92
 for <dev@dpdk.org>; Mon, 30 Nov 2026 22:52:28 +0100 (CET)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8b2f59de176so7748054b3a.2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 13:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796075547;
 x=1796680347; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r4PxGnKgSG7lzXbAGI/oB63IP4mZLi65UAT+o2ATMhE=;
 b=KJkDBBRJ3kor15OLpM/7AhJGi1/rrwjEeePsohKNih0ijuxM5ZkKdxMfAO91j0ZpwZ
 2483Br8Qs+p+IbCgwO7jy/WAs+/g4a557yaj6KiWveyMTf5GSM3qOg+rAIQb9hD/bq2v
 0jdM3AbXenJcL+snIFXhkn5xc8cgresEVrHHDh1oz4j9az6t3TIzcWj+gYamPbP6Etrt
 kInMunUJxJDFcemFNzgoB0U5u+4N/gY1PeX+/NpYkUobbElEjq5mXOPKKiUvmHqL7qgx
 YaC7jjP8sFqbv28HYn2MDudbo7kY+2VJmOZ4hdFHgm1atXYR9YDMcyfsYoyzqKNke/TE
 Copw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075547; x=1796680347;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=r4PxGnKgSG7lzXbAGI/oB63IP4mZLi65UAT+o2ATMhE=;
 b=aIzsu+p2x4QJKSzWxGqIy+nZWF89pETcCO626IQ64D2AMMBEcJ4RqMXDlPlNcRlQW4
 sWKUcOaRF/fWpxL70LfMnCATVu32Bv+vFQRZiWuXslwjBlLYzUdO/LTF9mwVbEpPApKH
 jeBTxB8PfPfU4XIxU8GDW14zixd+E4oyIDWrXI87WnWq1LCehiWabn4GZ5JDi9JSWQqx
 Z+f7IXGFb8QJolg81KJZaI1a5Sen3Yrxy8V43GQPDhKURiUJk5byJ/n5akSOKZWfF6m/
 a6GbcTNRy/YWeW4yRNdlrhio+fz9ljboE0pD1Lrk/l278awRijwGEWfsW7XpYf8KpZw5
 qlVg==
X-Gm-Message-State: APuU4Z81DYzL7/rdaf1vRIKR8qrd7dpJV08bm8tbJcftszHAHGjrsbP7
 SBrnH6wep83dmk3mXwghp9uyaeb7aKi1L7XyOagdQwECgYgbvsBBxWMBEEeqO/+8BoX/g8bQDq9
 JYx5b0vs=
X-Gm-Gg: AZFdTZfwR83awz0StNy7Yj40UR78E2/nnCcpX4COUuZ3NVfRHHNlbJORKrSBmabuqYF
 Kp2z2dFkiypEjfwd8TMMzI3d7MzpL6UD0tjFGOY/g6n7O+le4doU9PH5j6VhWgC/4HPoEfgqxRe
 pnLLAHP+r1d1+o3yzaKWNOfrYTzAX74WlmixXEUubaPzexjv4RWhcFZIPS2YCcOWyboSoZ5Ycq6
 ENd7Qh/Uuv6lEDYrVNJfY1/YJo/MdoCgfpD+zvzvILo3S2x4DWpj5PgHdFXrMmjLMmgAXcodpeN
 znZzHbfIFDRU1noQkrnlf85aTUecoTXlQmyf1zwd0QjE4tVSYkgrp8ynK6nAI91miGCtRnGMReo
 xzPg/HRzL61nXSvCxObsl2AnHKUMh+wPFCwDOPx5ixePU4AdjfgaC7iE0I+GrQ+MQNde/NxGvjj
 aD1dSvGKjaQTljhl/r6oa2RoGpSK1V4diEhNievH4ZbbPPIEtKQuAMyr0dq1BDthMwPolSlsDZz
 OuMZ5cucWzyOw1ANHWxKRVQkfaFHBnx2k/Zvo/WwT9fJzAO0lMwI2OLjN/GD7RKOAcUi972awF/
 S9nVTBrxyuKbz2MvDWw7yxRVBSEsbkZrkldxSyQblCyxwPbxqh38cFdfANpB/K2q/NNr
X-Received: by 2002:a05:6a00:450c:b0:869:84b4:4b36 with SMTP id
 d2e1a72fcca58-8c87b4f3436mr34717174b3a.16.1796075547073; 
 Mon, 30 Nov 2026 13:52:27 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e45756sm18561940b3a.27.2026.11.30.13.52.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:52:26 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH v2 33/38] lib: remove unreachable statements
Date: Mon, 30 Nov 2026 13:49:39 -0800
Message-ID: <20261130215203.886245-34-stephen@networkplumber.org>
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
after a return and returns after a switch where every case
returns.

Remove them. Extra defensive code does not help: with the trailing
return gone, adding a case that forgets to return becomes a
compiler error instead of silently returning zero.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 lib/cmdline/cmdline_parse_num.c | 2 --
 lib/efd/rte_efd.c               | 6 ------
 lib/fib/rte_fib.c               | 1 -
 lib/fib/rte_fib6.c              | 1 -
 lib/sched/rte_sched.c           | 1 -
 lib/vhost/vhost_crypto.c        | 1 -
 6 files changed, 12 deletions(-)

diff --git a/lib/cmdline/cmdline_parse_num.c b/lib/cmdline/cmdline_parse_num.c
index 4cfc900391..ab2a55eb82 100644
--- a/lib/cmdline/cmdline_parse_num.c
+++ b/lib/cmdline/cmdline_parse_num.c
@@ -285,7 +285,6 @@ cmdline_parse_num(cmdline_parse_token_hdr_t *tk, const char *srcbuf, void *res,
 		} else {
 			return -1;
 		}
-		break;
 
 	case DEC_NEG_OK:
 		if (nd.type == RTE_INT8 &&
@@ -307,7 +306,6 @@ cmdline_parse_num(cmdline_parse_token_hdr_t *tk, const char *srcbuf, void *res,
 		} else {
 			return -1;
 		}
-		break;
 	default:
 		debug_printf("error\n");
 		return -1;
diff --git a/lib/efd/rte_efd.c b/lib/efd/rte_efd.c
index 4dfc0ec9a4..9d5969e151 100644
--- a/lib/efd/rte_efd.c
+++ b/lib/efd/rte_efd.c
@@ -1286,8 +1286,6 @@ efd_lookup_internal(const struct efd_online_group_entry * const group,
 		const uint32_t hash_val_a, const uint32_t hash_val_b,
 		enum efd_lookup_internal_function lookup_fn)
 {
-	efd_value_t value = 0;
-
 	switch (lookup_fn) {
 
 #if defined(RTE_ARCH_X86)
@@ -1296,7 +1294,6 @@ efd_lookup_internal(const struct efd_online_group_entry * const group,
 					group->lookup_table,
 					hash_val_a,
 					hash_val_b);
-		break;
 #endif
 #if defined(RTE_ARCH_ARM64)
 	case EFD_LOOKUP_NEON:
@@ -1304,7 +1301,6 @@ efd_lookup_internal(const struct efd_online_group_entry * const group,
 					group->lookup_table,
 					hash_val_a,
 					hash_val_b);
-		break;
 #endif
 	case EFD_LOOKUP_SCALAR:
 	/* Fall-through */
@@ -1314,8 +1310,6 @@ efd_lookup_internal(const struct efd_online_group_entry * const group,
 					hash_val_a,
 					hash_val_b);
 	}
-
-	return value;
 }
 
 RTE_EXPORT_SYMBOL(rte_efd_lookup)
diff --git a/lib/fib/rte_fib.c b/lib/fib/rte_fib.c
index 184210f380..17909f0759 100644
--- a/lib/fib/rte_fib.c
+++ b/lib/fib/rte_fib.c
@@ -115,7 +115,6 @@ init_dataplane(struct rte_fib *fib, __rte_unused int socket_id,
 	default:
 		return -EINVAL;
 	}
-	return 0;
 }
 
 RTE_EXPORT_SYMBOL(rte_fib_add)
diff --git a/lib/fib/rte_fib6.c b/lib/fib/rte_fib6.c
index 770becdb61..e2cbf0db25 100644
--- a/lib/fib/rte_fib6.c
+++ b/lib/fib/rte_fib6.c
@@ -113,7 +113,6 @@ init_dataplane(struct rte_fib6 *fib, __rte_unused int socket_id,
 	default:
 		return -EINVAL;
 	}
-	return 0;
 }
 
 RTE_EXPORT_SYMBOL(rte_fib6_add)
diff --git a/lib/sched/rte_sched.c b/lib/sched/rte_sched.c
index daa31e8b99..1f0d99d40b 100644
--- a/lib/sched/rte_sched.c
+++ b/lib/sched/rte_sched.c
@@ -2920,7 +2920,6 @@ grinder_handle(struct rte_sched_port *port,
 
 	default:
 		rte_panic("Algorithmic error (invalid state)\n");
-		return 0;
 	}
 }
 
diff --git a/lib/vhost/vhost_crypto.c b/lib/vhost/vhost_crypto.c
index 38a7bd75d6..da59d84126 100644
--- a/lib/vhost/vhost_crypto.c
+++ b/lib/vhost/vhost_crypto.c
@@ -107,7 +107,6 @@ cipher_algo_transform(uint32_t virtio_cipher_algo,
 		break;
 	default:
 		return -VIRTIO_CRYPTO_BADMSG;
-		break;
 	}
 
 	return 0;
-- 
2.53.0

