Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90C3606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 00:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rEBaUMuu
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id B3F5F40E43;
	Mon, 30 Nov 2026 01:28:37 +0100 (CET)
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com
 [209.85.215.174])
 by mails.dpdk.org (Postfix) with ESMTPS id 8398040E22
 for <dev@dpdk.org>; Mon, 30 Nov 2026 01:28:29 +0100 (CET)
Received: by mail-pg1-f174.google.com with SMTP id
 41be03b00d2f7-cded697ba49so873313a12.1
 for <dev@dpdk.org>; Sun, 29 Nov 2026 16:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1795998508;
 x=1796603308; darn=dpdk.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r4PxGnKgSG7lzXbAGI/oB63IP4mZLi65UAT+o2ATMhE=;
 b=rEBaUMuuOzEAbHzZV7O0qUdwVNu06mVNtpEvWuKXEAKjMsGbw/1W51lieXgDxZHoYQ
 uh+ieslSM2+AWnr35BCnnkGJK4UgS5Ba/8sA/mOWo3VfpItvWRPD2OD2LSQ2SlZH0dZH
 YqJsKX9uHMcHvycfcz54c7V6vakA9zy9GqLZN+qEPNrs4TJZTUts3KF3iLxuVep6B+Si
 FpdYui7ginhW9C+aXM+BC4XV1o6eiz1XCZPnoEomeb+yx/Iv9npwAok4UTYiD6g6bwvg
 J+ZY7nmNQucWSbvn4tqS5Dd3RBDl0ZROrQ3Lvj8s+DK3MN9FY2KqnGDNuFJw6T29GMfF
 /PUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795998508; x=1796603308;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=r4PxGnKgSG7lzXbAGI/oB63IP4mZLi65UAT+o2ATMhE=;
 b=0f4iC3BdzTwMFCkMKPiz2ZdqCZq+tRMooKGkeus2UZy79w/L3Eg8rCqgii9ze61LBV
 Ar9JUgKDFr8rLfcRbFXeZFoVqWUoiRpvngn8eceqDE1ZEXPOh4b/N1RDpcCBb7iwT/JU
 ewiB73lkTlbezS6fPidluiZvOkFnV0k1p4viUiN2Mh6qM9xEN7h4cLEhO9f5cA1rn5xd
 43YQ0FLtBNZMYy7mVYW7QL2+w2VfFD1zmZL2VGmqCzF7J1cgnqM+gCp4TBf79b5VtwPW
 IQoUNON54A5sRnqPhTBIPvvKfzTFQrHnBihrvtX7GbqMdMVbE8KpjszgbGKbi6/nyYrH
 fUQQ==
X-Gm-Message-State: APuU4Z9kTUmWZjR0CVJ3a7ityQsWlf5U3Uw3INWx2j8ZZ1Veu7rZoKow
 3j69DjFo1CkyFhIvG+V9IuWB3B56D/l1SmSTtXMjd834oinZKg1BqHZEjBVHja5SmYt0+yk3RyY
 TE8OPc8w=
X-Gm-Gg: AZFdTZc+ZdpVhs+vocMHs6oLWnDhH2vd4Sr4aeWuk5A3qH9tXvr844ihFE9sZU4ZmY1
 tKhYFdaR2AT94eerGj6aialH/FpQ0b9rkqqv32cbPceKI7nZQvLLtjFzK9jNi0yFjzvxfrtLLn9
 cxQ9fUuCUmnf+RXJwUCtdB6fiQiMAWs+l3uCgkk4+ZA0H0YClfzv+GdjhyrnWraHhBYfljRQ5YG
 Tp4Qca/OBMHHnLrPAxSHCgqklX+vYWbOSP/Iq6ULUhpzUjfjC156LlJA3XdEprUnCCkiWKdkMhe
 pOLBqtgqc3bMxCRSaKGFw1w4b+sVI1iVDJKZzwxZKyk/VDYRjT7DFQ6qeYCibDYTXU7RSnpINPl
 S8Po8vGWkzge894JRjAsygbjy8ke53Sav9LfR6amfOu7aAeHBVUgDmQqyzwRWOR8U6q+IoG+m9F
 A0EiHJZ2zdfZ7bcVnK+xI/HFxmCgWw6G1xGgB5AtKhBimFiOzjMU4tbK8/hM2Yd8LLaWveX2gej
 wK6QrcwKIcaEqohEoaBcpq11PaN4r16lMEOivn6P/6lxsZy4OE/yzhh146hrVVemJ7QlxWwuuMe
 yid1RZ2vXkPygPLFmE0DYgGXSRaSw0Er2AfuC6Atix0AvMrxjI4b2NyWBVNEcl7DiKk7
X-Received: by 2002:a17:90b:388b:b0:3b4:574:3bd6 with SMTP id
 98e67ed59e1d1-3b41c982e09mr31552161a91.66.1795998507924; 
 Sun, 29 Nov 2026 16:28:27 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm19455840a91.0.2026.11.29.16.28.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 16:28:27 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: dev@dpdk.org
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Yipeng Wang <yipeng1.wang@intel.com>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Cristian Dumitrescu <cristian.dumitrescu@intel.com>,
 Maxime Coquelin <maxime.coquelin@redhat.com>,
 Chenbo Xia <chenbox@nvidia.com>
Subject: [PATCH 32/37] lib: remove unreachable statements
Date: Sun, 29 Nov 2026 16:27:17 -0800
Message-ID: <20261130002752.2342213-33-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130002752.2342213-1-stephen@networkplumber.org>
References: <20261130002752.2342213-1-stephen@networkplumber.org>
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

