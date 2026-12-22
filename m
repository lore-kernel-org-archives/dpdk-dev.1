Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E4E606A683
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 16:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=SrlLc4HW
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D94BE401CC;
	Tue, 22 Dec 2026 17:10:35 +0100 (CET)
Received: from forward103d.mail.yandex.net (forward103d.mail.yandex.net
 [51.250.60.163])
 by mails.dpdk.org (Postfix) with ESMTPS id 84171401C2
 for <dev@dpdk.org>; Tue, 22 Dec 2026 17:10:34 +0100 (CET)
Received: from mail-nwsmtp-smtp-production-main-98
 (mail-nwsmtp-smtp-production-main-98.yp-c.yandex.net)
 by forward103d.mail.yandex.net (postfix) with ESMTPS id 920D9C00A9;
 Tue, 22 Dec 2026 19:10:33 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-98 with ESMTPSA id
 VAixdV8eweA0-VusfPQhp; Tue, 22 Dec 2026 19:10:33 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1797955833; bh=/Rib0DS8VfnDTayhlaoADYJoJ2IaFKCByvm/1BgO940=;
 h=Message-ID:Date:Cc:Subject:To:From;
 b=SrlLc4HWYZJ7HbJugi9J8UF7wV9IvRLFt+8bk5HEEGwZ4b+P1erH/CC16PNmIJBfP
 qKDHpqu2n7ynJR7I5rUnjVMNiVrFLN1+aleLxpbY/l5gnmaevnJvUr2otsfRdxgvmw
 DtOmlkWJZJcCLwYXT6GRCsz5b6Ae6844FWx6GO7A=
Authentication-Results: mail-nwsmtp-smtp-production-main-98;
 dkim=pass header.i=@yandex.ru
From: Roman Khromenok <roma55592@yandex.ru>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com,
	konstantin.v.ananyev@yandex.ru
Subject: [PATCH] build: add meson options for compile-time limits
Date: Tue, 22 Dec 2026 18:10:31 +0200
Message-ID: <20261222161031.1013320-1-roma55592@yandex.ru>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several compile-time limits are hardcoded in rte_config.h and public
headers. Changing them currently requires editing those files on every
DPDK update.

Add meson options max_memseg_lists, max_memseg_per_type,
max_mem_mb_per_type, memzone_namesize, mp_max_param_len,
ip_frag_max_frag and ip_frag_tbl_stat. Default values are unchanged.

These values are part of the ABI of a given build. Primary and
secondary processes must use the same values.

Signed-off-by: Roman Khromenok <roma55592@yandex.ru>
---
 config/meson.build                            | 27 +++++++++++++++++++
 config/rte_config.h                           |  7 -----
 doc/guides/linux_gsg/build_dpdk.rst           |  6 +++++
 .../prog_guide/env_abstraction_layer.rst      | 17 +++++++-----
 .../prog_guide/ip_fragment_reassembly_lib.rst |  5 +++-
 doc/guides/rel_notes/release_27_03.rst        |  9 +++++++
 doc/guides/sample_app_ug/ip_reassembly.rst    |  4 +--
 lib/eal/include/rte_eal.h                     |  2 ++
 lib/eal/include/rte_memzone.h                 |  2 ++
 meson_options.txt                             | 14 ++++++++++
 10 files changed, 76 insertions(+), 17 deletions(-)

diff --git a/config/meson.build b/config/meson.build
index bfac1cd93d..33d80607e7 100644
--- a/config/meson.build
+++ b/config/meson.build
@@ -392,6 +392,33 @@ endforeach
 
 # set other values pulled from the build options
 dpdk_conf.set('RTE_MAX_ETHPORTS', get_option('max_ethports'))
+if get_option('max_memseg_lists') < 1
+    error('max_memseg_lists must be >= 1')
+endif
+if get_option('max_memseg_per_type') < 1
+    error('max_memseg_per_type must be >= 1')
+endif
+if get_option('max_mem_mb_per_type') < 1
+    error('max_mem_mb_per_type must be >= 1')
+endif
+if get_option('memzone_namesize') < 32
+    error('memzone_namesize must be >= 32')
+endif
+if get_option('mp_max_param_len') < 256
+    error('mp_max_param_len must be >= 256')
+endif
+if get_option('ip_frag_max_frag') < 1
+    error('ip_frag_max_frag must be >= 1')
+endif
+dpdk_conf.set('RTE_MAX_MEMSEG_LISTS', get_option('max_memseg_lists'))
+dpdk_conf.set('RTE_MAX_MEMSEG_PER_TYPE', get_option('max_memseg_per_type'))
+dpdk_conf.set('RTE_MAX_MEM_MB_PER_TYPE', get_option('max_mem_mb_per_type'))
+dpdk_conf.set('RTE_MEMZONE_NAMESIZE', get_option('memzone_namesize'))
+dpdk_conf.set('RTE_MP_MAX_PARAM_LEN', get_option('mp_max_param_len'))
+dpdk_conf.set('RTE_LIBRTE_IP_FRAG_MAX_FRAG', get_option('ip_frag_max_frag'))
+if get_option('ip_frag_tbl_stat')
+    dpdk_conf.set('RTE_LIBRTE_IP_FRAG_TBL_STAT', true)
+endif
 dpdk_conf.set('RTE_LIBEAL_USE_HPET', get_option('use_hpet'))
 dpdk_conf.set('RTE_ENABLE_STDATOMIC', get_option('enable_stdatomic'))
 dpdk_conf.set('RTE_ENABLE_TRACE_FP', get_option('enable_trace_fp'))
diff --git a/config/rte_config.h b/config/rte_config.h
index c2593d1c50..2c229ac33e 100644
--- a/config/rte_config.h
+++ b/config/rte_config.h
@@ -42,9 +42,6 @@
 #define RTE_CACHE_GUARD_LINES 1
 #define RTE_MAX_HEAPS 32
 #define RTE_MAX_LCORE_VAR 131072
-#define RTE_MAX_MEMSEG_LISTS 128
-#define RTE_MAX_MEMSEG_PER_TYPE 32768
-#define RTE_MAX_MEM_MB_PER_TYPE 65536
 #define RTE_MAX_TAILQ 32
 #define RTE_LOG_DP_LEVEL RTE_LOG_INFO
 #define RTE_MAX_VFIO_CONTAINERS 64
@@ -98,10 +95,6 @@
 /* rawdev defines */
 #define RTE_RAWDEV_MAX_DEVS 64
 
-/* ip_fragmentation defines */
-#define RTE_LIBRTE_IP_FRAG_MAX_FRAG 8
-// RTE_LIBRTE_IP_FRAG_TBL_STAT is not set
-
 /* rte_power defines */
 #define RTE_MAX_LCORE_FREQS 64
 #define RTE_MAX_UNCORE_FREQS 64
diff --git a/doc/guides/linux_gsg/build_dpdk.rst b/doc/guides/linux_gsg/build_dpdk.rst
index ca00ab6eea..5112f1943e 100644
--- a/doc/guides/linux_gsg/build_dpdk.rst
+++ b/doc/guides/linux_gsg/build_dpdk.rst
@@ -131,6 +131,12 @@ For example, to set the ``max_lcores`` value to 256, you can either:
 
 * run ``meson configure -Dmax_lcores=256`` inside the build folder after the initial meson run.
 
+The same mechanism applies to other compile-time limits, for example
+``-Dmax_ethports=64``, ``-Dmax_memseg_lists=512``, ``-Dmemzone_namesize=64``
+and ``-Dmp_max_param_len=512``.
+Changing these values alters the ABI of that build.
+Primary and secondary processes must use the same values.
+
 Some of the DPDK sample applications in the `examples` directory can be
 automatically built as part of a meson build too.
 To do so, pass a comma-separated list of the examples to build to the
diff --git a/doc/guides/prog_guide/env_abstraction_layer.rst b/doc/guides/prog_guide/env_abstraction_layer.rst
index 2f13ee846e..3e41085461 100644
--- a/doc/guides/prog_guide/env_abstraction_layer.rst
+++ b/doc/guides/prog_guide/env_abstraction_layer.rst
@@ -198,16 +198,19 @@ All possible virtual memory space that can ever be used for hugepage mapping in
 a DPDK process is preallocated at startup, thereby placing an upper limit on how
 much memory a DPDK application can have. DPDK memory is stored in segment lists,
 each segment is strictly one physical page. It is possible to change the amount
-of virtual memory being preallocated at startup by editing the following config
-variables:
+of virtual memory being preallocated at startup by changing the following
+meson build options:
 
-* ``RTE_MAX_MEMSEG_LISTS`` controls how many segment lists can DPDK have
-* ``RTE_MAX_MEMSEG_PER_TYPE`` sets the default number of segments each memory type
-  can have (where "type" is defined as "page size + NUMA node" combination)
-* ``RTE_MAX_MEM_MB_PER_TYPE`` sets the default amount of memory each
-  memory type can address
+* ``max_memseg_lists`` (``RTE_MAX_MEMSEG_LISTS``) controls how many segment lists
+  DPDK can have
+* ``max_memseg_per_type`` (``RTE_MAX_MEMSEG_PER_TYPE``) sets the default number of
+  segments each memory type can have (where "type" is defined as
+  "page size + NUMA node" combination)
+* ``max_mem_mb_per_type`` (``RTE_MAX_MEM_MB_PER_TYPE``) sets the default amount of
+  memory each memory type can address
 
 Normally, these options do not need to be changed.
+Primary and secondary processes must be built with the same values.
 
 Runtime Override of Per-Page-Size Memory Limits
 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
diff --git a/doc/guides/prog_guide/ip_fragment_reassembly_lib.rst b/doc/guides/prog_guide/ip_fragment_reassembly_lib.rst
index fb273c9dc9..8ed22d9e00 100644
--- a/doc/guides/prog_guide/ip_fragment_reassembly_lib.rst
+++ b/doc/guides/prog_guide/ip_fragment_reassembly_lib.rst
@@ -102,5 +102,8 @@ mark the table entry as invalid and return NULL to the caller.
 Debug logging and Statistics Collection
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
-The RTE_LIBRTE_IP_FRAG_TBL_STAT config macro controls statistics collection for the Fragment Table.
+The ``RTE_LIBRTE_IP_FRAG_TBL_STAT`` config macro controls statistics collection for the Fragment Table.
 This macro is not enabled by default.
+It can be enabled with the meson option ``ip_frag_tbl_stat``.
+The maximum number of fragments per packet is ``RTE_LIBRTE_IP_FRAG_MAX_FRAG``
+and can be changed with the meson option ``ip_frag_max_frag``.
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..ba54c025ca 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,15 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Added meson options for memory, IPC and IP reassembly limits.**
+
+  Added build options ``max_memseg_lists``, ``max_memseg_per_type``,
+  ``max_mem_mb_per_type``, ``memzone_namesize``, ``mp_max_param_len``,
+  ``ip_frag_max_frag`` and ``ip_frag_tbl_stat``.
+  Default values are unchanged.
+  Changing these options alters the ABI of that build, and primary and
+  secondary processes must use the same values.
+
 
 Removed Items
 -------------
diff --git a/doc/guides/sample_app_ug/ip_reassembly.rst b/doc/guides/sample_app_ug/ip_reassembly.rst
index b998c1b370..9925d311ca 100644
--- a/doc/guides/sample_app_ug/ip_reassembly.rst
+++ b/doc/guides/sample_app_ug/ip_reassembly.rst
@@ -197,8 +197,8 @@ Debug logging and Statistics Collection
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 
 The ``RTE_LIBRTE_IP_FRAG_TBL_STAT`` controls statistics collection for the IP fragment table.
-This macro is disabled by default, but it can be enabled by modifying the appropriate line
-in ``config/rte_config.h``.
+This macro is disabled by default, but it can be enabled with the meson option
+``-Dip_frag_tbl_stat=true``.
 To make ip_reassembly print the statistics to the standard output,
 the user must send either an USR1, INT or TERM signal to the process.
 For all of these signals, the ip_reassembly process prints Fragment table statistics for each Rx queue,
diff --git a/lib/eal/include/rte_eal.h b/lib/eal/include/rte_eal.h
index 7241f3be5d..aef431a88a 100644
--- a/lib/eal/include/rte_eal.h
+++ b/lib/eal/include/rte_eal.h
@@ -158,7 +158,9 @@ bool rte_mp_disable(void);
 
 #define RTE_MP_MAX_FD_NUM	253  /* The max amount of fds (see SCM_MAX_FD) */
 #define RTE_MP_MAX_NAME_LEN	64   /* The max length of action name */
+#ifndef RTE_MP_MAX_PARAM_LEN
 #define RTE_MP_MAX_PARAM_LEN	256  /* The max length of param */
+#endif
 struct rte_mp_msg {
 	char name[RTE_MP_MAX_NAME_LEN];
 	int len_param;
diff --git a/lib/eal/include/rte_memzone.h b/lib/eal/include/rte_memzone.h
index 5a0e1b8a15..e1e3f8c25b 100644
--- a/lib/eal/include/rte_memzone.h
+++ b/lib/eal/include/rte_memzone.h
@@ -47,7 +47,9 @@ extern "C" {
  */
 struct __rte_packed_begin rte_memzone {
 
+#ifndef RTE_MEMZONE_NAMESIZE
 #define RTE_MEMZONE_NAMESIZE 32       /**< Maximum length of memory zone name.*/
+#endif
 	char name[RTE_MEMZONE_NAMESIZE];  /**< Name of the memory zone. */
 
 	rte_iova_t iova;                  /**< Start IO address. */
diff --git a/meson_options.txt b/meson_options.txt
index 340d9d0a9a..5063c58b71 100644
--- a/meson_options.txt
+++ b/meson_options.txt
@@ -32,6 +32,10 @@ option('ibverbs_link', type: 'combo', choices : ['static', 'shared', 'dlopen'],
        'Linkage method (static/shared/dlopen) for NVIDIA PMDs with ibverbs dependencies.')
 option('include_subdir_arch', type: 'string', value: '', description:
        'subdirectory where to install arch-dependent headers')
+option('ip_frag_max_frag', type: 'integer', value: 8, description:
+       'maximum number of fragments per packet in the IP reassembly table')
+option('ip_frag_tbl_stat', type: 'boolean', value: false, description:
+       'enable IP fragment table statistics collection')
 option('kernel_dir', type: 'string', value: '', description:
        '[Deprecated] Value unused. Previously, path to the kernel for building kernel modules.')
 option('machine', type: 'string', value: 'auto', description:
@@ -40,12 +44,22 @@ option('max_ethports', type: 'integer', value: 32, description:
        'maximum number of Ethernet devices')
 option('max_lcores', type: 'string', value: 'default', description:
        'Set maximum number of cores/threads supported by EAL; "default" is different per-arch, "detect" detects the number of cores on the build machine.')
+option('max_mem_mb_per_type', type: 'integer', value: 65536, description:
+       'maximum memory in MB that each memory type can address')
+option('max_memseg_lists', type: 'integer', value: 128, description:
+       'maximum number of memseg lists')
+option('max_memseg_per_type', type: 'integer', value: 32768, description:
+       'maximum number of memory segments per memory type')
 option('max_numa_nodes', type: 'string', value: 'default', description:
        'Set the highest NUMA node supported by EAL; "default" is different per-arch, "detect" detects the highest NUMA node on the build machine.')
 option('enable_iova_as_pa', type: 'boolean', value: true, description:
        'Support the use of physical addresses for IO addresses, such as used by UIO or VFIO in no-IOMMU mode. When disabled, DPDK can only run with IOMMU support for address mappings, but will have more space available in the mbuf structure.')
+option('memzone_namesize', type: 'integer', value: 32, description:
+       'maximum length of a memzone name')
 option('mbuf_refcnt_atomic', type: 'boolean', value: true, description:
        'Atomically access the mbuf refcnt.')
+option('mp_max_param_len', type: 'integer', value: 256, description:
+       'maximum length of parameters in multi-process IPC messages')
 option('platform', type: 'string', value: 'native', description:
        'Platform to build, either "native", "generic" or a SoC. Please refer to the Linux build guide for more information.')
 option('pkt_mbuf_headroom', type: 'integer', value: 128, description:
-- 
2.47.3

