Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C78606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri, 18 Dec 2026 19:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuWbhu5e
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 36B514062C;
	Fri, 18 Dec 2026 20:14:34 +0100 (CET)
Received: from mail-pf1-x434.google.com (mail-pf1-x434.google.com
 [IPv6:2607:f8b0:4864:20::434])
 by mails.dpdk.org (Postfix) with ESMTPS id 22D654060A
 for <dev@dpdk.org>; Fri, 18 Dec 2026 20:14:32 +0100 (CET)
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8dc85e3adb1so1101832b3a.0
 for <dev@dpdk.org>; Fri, 18 Dec 2026 11:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797621270; x=1798226070; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/gNAZpNyMT3Au7wp2STTyc0A3LWhk1xBC/qWfsLx7+c=;
 b=SuWbhu5ePWdVsyi5iaAGAaum5r2Ip6BulZDtzK5C2XDa49VDapE1H+ye1mxPgPFALG
 3s+JXIg0OEdadAd8AhGfZPPG8+To6AgrbB1030MIR5LOF+tq+jaC0sUYfgFyF8SI2nn8
 hk6G0uMbW8sC7mnw4vVtvyuPmX7GB4AEcia54lbLpja1EPnTp03tJ+RBpwxBMBfJnYO9
 OIO6CASQdrnuiKg3aw6T0OD6TlSK1NK4yNdTArwdIosX/E+rCjXRCB40XvGzeX1monGW
 UEhwusFndJyl4rn7F0WMxZpa0/AK0RXVxXPzhvnqyT/18OIRwrw8WWg+ph/473IfJAc2
 FIYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621270; x=1798226070;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/gNAZpNyMT3Au7wp2STTyc0A3LWhk1xBC/qWfsLx7+c=;
 b=DmOvSPwpsif5HX0qjtlE43Xs1epKGVHDKfm4xZQ+eZs4kE86ckBliLhbLbAW5xazB5
 HL4N9NtGqbcsCG2HB9/Ja6JHadJ3DXm+TOZcaxvC4rPxRDTcoZkmonDOyF/3sul9i83g
 50Dfxw3jBgwJQu1YeFhltn8uT17uOOn8zTsUAdU5NHVOz4oT8Xsu4wCe1kvVBcux2RM1
 Z2n15ut8YioLFxIjd2yGKZmeDUFtlgpD2Py1QlhVdC3xTa9R3xXUaa5zl91DgKDUYxgX
 Q2u3XBOWUINjw4hQezBn+mXch0fgIaIhd3szDSxIhKRlc9MjST+42d81+Haz7qiMqRXV
 t0ZQ==
X-Gm-Message-State: AB4q+uH5hAyz1rjqSgXumHbkXBDdti3cWjD7ph8Rmiw7KvtNn2o6l22X
 TMEj3IVjmuMUCIv03Rn745udzNa7SzDPi9i1qOVYGPP3aF3fLn2mR5tW5fla0ksF6Nw=
X-Gm-Gg: AZFdTZepTojul7woM33zUX3/Yv57EXCqgyO0M8/Ja0EOG/2Sm3ZUCayaJgDduYPqAxQ
 ++ADQs5PCsE/VneZPzGmtELqDhCwolU9ytmGt5FklfJ3WVILOGm0EdcRNg6NUawYXQ9Jh75Yp01
 OiL0QdPFQoRYNq1PK+OHT4MFhK9UIQQf4AFOvRemCj+BF3EALHi6LN+JC5hmKV1MBiviAc/PgHu
 MYEXpRT4HYogUmjec2UrQpNZeMZJ/dnZbJ8CeZcplxvoywknN2VQEjxfx1/FnPAB+xeb4NzwRm8
 nCZ/wsjmCOd4l/fnNWlC/iN4gCKacyUq4lktGZ4E4z8GHd6bB9In7GTE60savefgy67ozd1aVu4
 Y9W9U93kCznb7Z/xsTAdHLYl3wAT3yoYS+CRPBN+kMP46/cLq1TvRFCUw/50YJuMYxkwtrcOqz1
 wrt0vBqOQzpy7cfjoYuICLUjrWKfO2TRhpP/kG8oLD9gOVkx258w+SbOcIbehF8h76HWHblKSnV
 jnO4BkyI9jbwUHDEbG+4qfkFNnsLiliMHmDqdNFo/GjpmOSyq9485hrzwxjLtVBS+W/Y5UELSCq
 Xz39OduJEQj4qK6Le0tYAcfEUu/Cew8hzgEybjANzfS+rvBb9sYnc4oa0MCM14t9TomlVHEi36o
 f4Lgr+NI2w0HH0GQewcdpk9KpySvPhvFiwjvDFHnaO2jGZw==
X-Received: by 2002:a05:6a00:450f:b0:855:eb7b:5804 with SMTP id
 d2e1a72fcca58-8f20ee6ecb3mr5561973b3a.4.1797621270416; 
 Fri, 18 Dec 2026 11:14:30 -0800 (PST)
Received: from localhost (c-73-222-131-163.hsd1.ca.comcast.net.
 [73.222.131.163]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f22caada09sm2352798b3a.55.2026.12.18.11.14.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:14:30 -0800 (PST)
From: Kumar Sanghvi <divinekumar@gmail.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com,
	thomas@monjalon.net,
	ksanghvi@zscaler.com
Subject: [PATCH v2 2/2] kernel/freebsd: allocate contigmem buffers per NUMA
 domain
Date: Fri, 18 Dec 2026 11:07:24 -0800
Message-Id: <20261218190724.805088-3-divinekumar@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218190724.805088-1-divinekumar@gmail.com>
References: <20261024174117.804304-1-divinekumar@gmail.com>
 <20261218190724.805088-1-divinekumar@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kumar Sanghvi <ksanghvi@zscaler.com>

On multi-socket systems, contigmem allocates its buffers with
contigmalloc(), which uses a round-robin domain policy, so the buffers
can land on a remote NUMA domain, and every DMA transfer and packet
copy then crosses the inter-socket interconnect. There is currently no
way to choose the domain, or even to see where the buffers are.

Add the hw.contigmem.num_buffers_dom<N> tunables, one per NUMA domain,
giving the number of buffers to allocate from domain N with
contigmalloc_domainset(DOMAINSET_FIXED(N)). If any of them is set, the
total of them is the number of buffers, and num_buffers is ignored as
an input. Buffers are allocated in order of increasing domain number.
If none is set, the behaviour is unchanged.

The placement is strict. The module load fails with EINVAL if a value
is negative, if the total is zero or exceeds the maximum number of
buffers, or if a domain that does not exist is given buffers, and with
ENOMEM, naming the domain, if a domain cannot provide a buffer.

Report where the buffers are. For all buffers, whatever the allocation
mode, the new read-only hw.contigmem.domain.<i> sysctl gives the NUMA
domain of buffer i, derived from its physical address with
vm_phys_domain(), next to the existing hw.contigmem.physaddr.<i>. The
read-only hw.contigmem.num_buffers_dom<N> sysctls, one for each domain
of the system, give the number of buffers actually placed in each domain.

Also free all the buffers in the error path of the module load without
looking at num_buffers, which may be larger than the buffer array when
it is invalid.

The EAL is not changed: it keeps reporting all contigmem memory as
socket 0, so applications keep requesting memory from socket 0 or
SOCKET_ID_ANY.

Tested on FreeBSD 13.2, dual-socket Intel Xeon Gold 6442Y (2 x 24
cores, 2 NUMA domains): for default, single-domain and mixed counts,
the domain reported for each buffer matched its physical address;
invalid values failed with EINVAL, and an unsatisfiable request failed
with ENOMEM naming the domain. An unmodified EAL (dpdk-helloworld)
mapped all buffers, all in the requested domain.

The effect of placement was measured with an earlier version of this
change, which placed all buffers in one domain with the same
contigmalloc_domainset(DOMAINSET_FIXED()) call (as num_buffers_dom1
does here). With Intel E810 25G NICs attached to socket 1, a DPDK
application on socket 1 received packets with a poll-mode driver and
copied them to three packet-processing applications, also on socket 1,
driven by httperf TCP traffic (1000 connections, 128 KB objects).
Measured with Intel PCM (pcm, pcm-memory, pcm-numa) at steady state,
default round-robin placement vs. all buffers in domain 1:
  - remote memory bandwidth of the poll-mode thread:
    ~1800 MB/s -> ~0 MB/s
  - incoming UPI traffic: 2340 MB/s -> 77 MB/s (-97%)
  - power: 7 W lower (5 W CPU + 2 W DIMM)

Signed-off-by: Kumar Sanghvi <ksanghvi@zscaler.com>
---
 doc/guides/freebsd_gsg/build_dpdk.rst  | 49 ++++++++++++++
 doc/guides/rel_notes/release_27_03.rst |  7 ++
 kernel/freebsd/contigmem/contigmem.c   | 93 ++++++++++++++++++++++++--
 3 files changed, 142 insertions(+), 7 deletions(-)

diff --git a/doc/guides/freebsd_gsg/build_dpdk.rst b/doc/guides/freebsd_gsg/build_dpdk.rst
index 9dafa64e84..2a84632b64 100644
--- a/doc/guides/freebsd_gsg/build_dpdk.rst
+++ b/doc/guides/freebsd_gsg/build_dpdk.rst
@@ -107,6 +107,53 @@ Mapped buffers can be included in core dump using the following tunable::
    Buffers typically hold data processed by the application,
    like network packets, which may contain sensitive information.
 
+On multi-socket systems, the buffers can be allocated from specific
+NUMA domains using one tunable per domain::
+
+   hw.contigmem.num_buffers_dom0=n0
+   hw.contigmem.num_buffers_dom1=n1
+
+Where n0 and n1 are the numbers of buffers to allocate from domains 0 and 1,
+and domain numbers go from 0 to ``vm.ndomains`` - 1.
+If any of these tunables is set, the total of them
+is the number of buffers, ``hw.contigmem.num_buffers`` is ignored as an input
+and reports that total;
+domains without a tunable get no buffers.
+Buffers are allocated in order of increasing domain number.
+The placement is strict: the module fails to load
+if a domain cannot provide all its buffers,
+if a value is negative or the total is zero or too large,
+or if a domain number is not valid on the system.
+If none of the tunables is set, the buffers are allocated
+from any domain, as before.
+
+Placing the buffers in the domain local to the NIC
+and to the cores running the DPDK application
+avoids cross-socket memory traffic.
+The NUMA domain of a device can be found using
+``sysctl dev.<driver>.<unit>.%domain``,
+for example ``sysctl dev.ice.0.%domain``.
+
+After loading, the NUMA domain of each buffer is reported,
+next to its physical address, by::
+
+   sysctl hw.contigmem.domain.<i>
+   sysctl hw.contigmem.physaddr.<i>
+
+for all buffers, including those allocated without per-domain tunables.
+The number of buffers in each domain is reported by
+``hw.contigmem.num_buffers_dom<d>``.
+All these sysctls are read-only;
+the allocation can be changed only by unloading and reloading the module.
+
+.. note::
+
+   The FreeBSD EAL reports all lcores and all contigmem memory as socket 0.
+   Only one heap exists, so a request for memory from any other socket ID
+   cannot be satisfied and fails.
+   The per-domain tunables change only the physical placement of the buffers;
+   applications should keep requesting memory from socket 0 or ``SOCKET_ID_ANY``.
+
 The kernel environment variables can also be specified during boot by placing the
 following in ``/boot/loader.conf``:
 
@@ -115,6 +162,7 @@ following in ``/boot/loader.conf``:
     hw.contigmem.num_buffers=n
     hw.contigmem.buffer_size_MB=m
     hw.contigmem.coredump_enable=1
+    hw.contigmem.num_buffers_dom1=k
 
 The variables can be inspected using the following command::
 
@@ -134,6 +182,7 @@ up time.  This can be achieved by placing lines similar to the following into
     hw.contigmem.num_buffers=1
     hw.contigmem.buffer_size_MB=1024
     hw.contigmem.coredump_enable=1
+    hw.contigmem.num_buffers_dom1=4
     contigmem_load="YES"
 
 .. note::
diff --git a/doc/guides/rel_notes/release_27_03.rst b/doc/guides/rel_notes/release_27_03.rst
index a91813faca..a3a6c02e3a 100644
--- a/doc/guides/rel_notes/release_27_03.rst
+++ b/doc/guides/rel_notes/release_27_03.rst
@@ -55,6 +55,13 @@ New Features
      Also, make sure to start the actual text at the margin.
      =======================================================
 
+* **Added per-domain buffer allocation to the FreeBSD contigmem module.**
+
+  Added the ``hw.contigmem.num_buffers_dom<N>`` tunables
+  to allocate contigmem buffers from chosen NUMA domains,
+  and the ``hw.contigmem.domain.<i>`` sysctls
+  to report the NUMA domain of each buffer.
+
 
 Removed Items
 -------------
diff --git a/kernel/freebsd/contigmem/contigmem.c b/kernel/freebsd/contigmem/contigmem.c
index 2e52289876..805dd9bd35 100644
--- a/kernel/freebsd/contigmem/contigmem.c
+++ b/kernel/freebsd/contigmem/contigmem.c
@@ -34,6 +34,7 @@ __FBSDID("$FreeBSD$");
 struct contigmem_buffer {
 	void           *addr;
 	int             refcnt;
+	int             domain;
 	struct mtx      mtx;
 };
 
@@ -50,6 +51,7 @@ static d_open_t         contigmem_open;
 static d_close_t        contigmem_close;
 
 static int              contigmem_num_buffers = RTE_CONTIGMEM_DEFAULT_NUM_BUFS;
+static int              contigmem_num_buffers_dom[MAXMEMDOM];
 static int64_t          contigmem_buffer_size = 0; /* 0 = not set; resolved in contigmem_load() */
 static int64_t          contigmem_buffer_size_MB = 0; /* 0 = not set; alternative to buffer_size */
 static bool             contigmem_coredump_enable;
@@ -80,6 +82,8 @@ SYSCTL_BOOL(_hw_contigmem, OID_AUTO, coredump_enable, CTLFLAG_RD,
 
 static SYSCTL_NODE(_hw_contigmem, OID_AUTO, physaddr, CTLFLAG_RD, 0,
 	"physaddr");
+static SYSCTL_NODE(_hw_contigmem, OID_AUTO, domain, CTLFLAG_RD, 0,
+	"NUMA domain of each buffer");
 
 MALLOC_DEFINE(M_CONTIGMEM, "contigmem", "contigmem(4) allocations");
 
@@ -122,8 +126,9 @@ static struct cdevsw contigmem_ops = {
 static int
 contigmem_load(void)
 {
-	char index_string[8], description[32];
-	int  i, error = 0;
+	char index_string[8], description[48], name[48];
+	int  i, d, val, left, error = 0;
+	bool per_domain = false;
 	void *addr;
 
 	if (contigmem_buffer_size != 0 && contigmem_buffer_size_MB != 0) {
@@ -135,6 +140,41 @@ contigmem_load(void)
 	else if (contigmem_buffer_size == 0)
 		contigmem_buffer_size = RTE_CONTIGMEM_DEFAULT_BUF_SIZE;
 
+	/*
+	 * Per-domain buffer counts, if any is set, take precedence over
+	 * num_buffers, which is then set to their total.
+	 */
+	for (d = 0, val = 0; d < MAXMEMDOM; d++) {
+		snprintf(name, sizeof(name), "hw.contigmem.num_buffers_dom%d", d);
+		contigmem_num_buffers_dom[d] = 0;
+		if (!getenv_int(name, &contigmem_num_buffers_dom[d]))
+			continue;
+		per_domain = true;
+		if (contigmem_num_buffers_dom[d] < 0) {
+			printf("contigmem: invalid %s %d\n", name,
+					contigmem_num_buffers_dom[d]);
+			error = EINVAL;
+			goto error;
+		}
+		if (contigmem_num_buffers_dom[d] > 0 && d >= vm_ndomains) {
+			printf("contigmem: %s is set, but the system has "
+					"only %d NUMA domain(s)\n", name, vm_ndomains);
+			error = EINVAL;
+			goto error;
+		}
+		val += contigmem_num_buffers_dom[d];
+		if (val > RTE_CONTIGMEM_MAX_NUM_BUFS)
+			break;
+	}
+	if (per_domain) {
+		if (val == 0) {
+			printf("contigmem: no buffers requested in any NUMA domain\n");
+			error = EINVAL;
+			goto error;
+		}
+		contigmem_num_buffers = val;
+	}
+
 	if (contigmem_num_buffers > RTE_CONTIGMEM_MAX_NUM_BUFS) {
 		printf("%d buffers requested is greater than %d allowed\n",
 				contigmem_num_buffers, RTE_CONTIGMEM_MAX_NUM_BUFS);
@@ -150,11 +190,24 @@ contigmem_load(void)
 		goto error;
 	}
 
-	for (i = 0; i < contigmem_num_buffers; i++) {
-		addr = contigmalloc(contigmem_buffer_size, M_CONTIGMEM, M_ZERO,
-			0, BUS_SPACE_MAXADDR, contigmem_buffer_size, 0);
+	for (i = 0, d = -1, left = 0; i < contigmem_num_buffers; i++) {
+		if (per_domain) {
+			while (left == 0)
+				left = contigmem_num_buffers_dom[++d];
+			left--;
+			addr = contigmalloc_domainset(contigmem_buffer_size,
+				M_CONTIGMEM, DOMAINSET_FIXED(d), M_ZERO, 0,
+				BUS_SPACE_MAXADDR, contigmem_buffer_size, 0);
+		} else
+			addr = contigmalloc(contigmem_buffer_size, M_CONTIGMEM,
+				M_ZERO, 0, BUS_SPACE_MAXADDR,
+				contigmem_buffer_size, 0);
 		if (addr == NULL) {
-			printf("contigmalloc failed for buffer %d\n", i);
+			if (per_domain)
+				printf("contigmem: buffer %d: no contiguous memory in NUMA domain %d\n",
+						i, d);
+			else
+				printf("contigmalloc failed for buffer %d\n", i);
 			error = ENOMEM;
 			goto error;
 		}
@@ -165,6 +218,8 @@ contigmem_load(void)
 		mtx_init(&contigmem_buffers[i].mtx, "contigmem", NULL, MTX_DEF);
 		contigmem_buffers[i].addr = addr;
 		contigmem_buffers[i].refcnt = 0;
+		contigmem_buffers[i].domain =
+			vm_phys_domain(vtophys((vm_offset_t)addr));
 
 		snprintf(index_string, sizeof(index_string), "%d", i);
 		snprintf(description, sizeof(description),
@@ -174,6 +229,30 @@ contigmem_load(void)
 				index_string, CTLTYPE_U64 | CTLFLAG_RD,
 				(void *)(uintptr_t)i, 0, contigmem_physaddr, "LU",
 				description);
+
+		snprintf(description, sizeof(description),
+				"NUMA domain of buffer %d", i);
+		SYSCTL_ADD_INT(NULL,
+				SYSCTL_STATIC_CHILDREN(_hw_contigmem_domain), OID_AUTO,
+				index_string, CTLFLAG_RD,
+				&contigmem_buffers[i].domain, 0, description);
+	}
+
+	/* Report the number of buffers actually placed in each domain. */
+	for (d = 0; d < MAXMEMDOM; d++)
+		contigmem_num_buffers_dom[d] = 0;
+	for (i = 0; i < contigmem_num_buffers; i++) {
+		d = contigmem_buffers[i].domain;
+		if (d >= 0 && d < MAXMEMDOM)
+			contigmem_num_buffers_dom[d]++;
+	}
+	for (d = 0; d < vm_ndomains && d < MAXMEMDOM; d++) {
+		snprintf(name, sizeof(name), "num_buffers_dom%d", d);
+		snprintf(description, sizeof(description),
+				"Number of buffers in NUMA domain %d", d);
+		SYSCTL_ADD_INT(NULL, SYSCTL_STATIC_CHILDREN(_hw_contigmem),
+				OID_AUTO, name, CTLFLAG_RD,
+				&contigmem_num_buffers_dom[d], 0, description);
 	}
 
 	contigmem_cdev = make_dev_credf(0, &contigmem_ops, 0, NULL, UID_ROOT,
@@ -182,7 +261,7 @@ contigmem_load(void)
 	return 0;
 
 error:
-	for (i = 0; i < contigmem_num_buffers; i++) {
+	for (i = 0; i < RTE_CONTIGMEM_MAX_NUM_BUFS; i++) {
 		if (contigmem_buffers[i].addr != NULL) {
 			contigfree(contigmem_buffers[i].addr,
 				contigmem_buffer_size, M_CONTIGMEM);
-- 
2.50.1 (Apple Git-155)

