Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4269606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 20:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UhGO3Nww
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id D9B0D401CC;
	Mon, 21 Dec 2026 21:33:55 +0100 (CET)
Received: from mail-pj1-x102b.google.com (mail-pj1-x102b.google.com
 [IPv6:2607:f8b0:4864:20::102b])
 by mails.dpdk.org (Postfix) with ESMTPS id 339BB401C0
 for <dev@dpdk.org>; Mon, 21 Dec 2026 21:33:53 +0100 (CET)
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3bb73409ab1so31952a91.3
 for <dev@dpdk.org>; Mon, 21 Dec 2026 12:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797885232; x=1798490032; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oQJjzDlY7GU7/NXcX6sAggTG7Z3reVRO7v+tWPrjQnE=;
 b=UhGO3NwwiJ30vDynScorEspF6xvu2rwHvfSqRm30i5mLcPCrAITT2fzfkOYCHs2+xn
 Pb4qOHM8LXyNr/GVkwI+FHWAYsup7htjUkuipFw2cOOA+OnBDp6qehXfOMihjb0NM8a4
 b58UVjK3ZZ9a7bpJ25PDXracqCPnXjorZSHZxYFqq0J7PiqLRpOGd+zn0GUK/HueIuzz
 tR/+Wzwo6ZtwET0gd+fGY4NY9QliauNb79QcJq3uhGBcdFGrwEj1e8i3hKAippDWvFzq
 DbzYkPeZuXOw0oAgXHELXJGLCym8XAf5Piqz2CI/D3OlvWf5ff06hwQrLQyY5EIOb7MO
 YY/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797885232; x=1798490032;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oQJjzDlY7GU7/NXcX6sAggTG7Z3reVRO7v+tWPrjQnE=;
 b=C+w8RACOLmX/MIhGqpsdKind34exHlf9yDBLWlktyJorKTYdq4I697pRzoRYjqmIBy
 UdNmnkFD58uVU2vpzQ77cOo0UHw6AZb6JSa90NjCDQMVuSFiCAS+nBCK85cPZmfKFKsx
 QY5dM55RiLDCciXoFJuPx3XKEIopt0nArojnpmelNJcFbX+Cr73009DnSMrquhm6qO6L
 no+2Hl9qPF9itw/ODqMOfjPvxdOZcgBh0all94fxSkcgE3pMu/mYmI8OV7PDoen6KzCj
 pJsPrr3lAJePd1+vt7rrcLfNeAifNR0/1q8frT30UzAzr4k0pAAc7IbxEBzUptR4q5SW
 Z0Ow==
X-Gm-Message-State: AB4q+uGGeFFH/QVHJyFybNP9LvP+y1+UdrPp8fnwyIwynzKD4cgawlpb
 w5tHcoV9iKbeBVT88egGqKsnDhD4Y/wZ5NtxsD3t3gnenRnJ3w5VNmAwFuLfEH6FnbU=
X-Gm-Gg: AZFdTZfTZkzZPLQVD0CSdYvutyX8Bpe/1UpfBFnQRwYPefYyNiAeb+vulnH+nZoSpIP
 Fj0v9rsyvb3ECaGDhbj3H70iYWn4uhCpp7UHOFWN1C8Ig9Kt+syus6+4ux0QmW3ScWn/rUDYbb4
 vf7l+o1ugUHZH1u7Ama9D1WSY5R9Lexkv+L9g5DkViSbRdKgG1k4C7ZtITbVTS571BXyPdg9USv
 KbsvMuh/KZx6TtClTPhCPE/b4q7nmhFza+J/NvSsrE6uO8H/zHxlXJ29aYn2EvaEQOeXpw6+fDt
 nrNUtHP9Nz68CON2ptuN712cQwbSInlx+KLrfMD2WxSciw8RT/HptMEq8cxektEiNDHYeaDQMoH
 gLNjNeNrCqk9oo2213OhuUeaHO2D0vz+4cFgghvzst7oQPLDCgG4/obpuTE5oiTGbcWAi/EWR4O
 RQuB8mbeFLaW03qsLii0U6GrWT7ZsR6ofpzQMoSVHMCXHvfXtuHwQpiqCE4jxRS7mpuTSmeA1+o
 IZ6nRHaNg+bsew6tFRiHC4WjiAUahjvixTbzW4RZ36rk/G5UH956hevSUqYGZJtGCSgRyNZY1ZH
 x3TgxMeaA0exKLVSdY9YSAQHZvMB5NE/u5DSTOJ13XP7ySzY0qoNtlKn4DodMr57ymmq/Z6Rnt1
 js4NZmuviDDJkzNO5a8SifD2nkEvP3+1RNASflUK2H7AnTAG6xk4k16IRvRJ3/hqOSAQ=
X-Received: by 2002:a17:90b:224f:b0:3bb:8113:3f13 with SMTP id
 98e67ed59e1d1-3bbbbad0a1emr8741a91.60.1797885231455; 
 Mon, 21 Dec 2026 12:33:51 -0800 (PST)
Received: from localhost (c-73-222-131-163.hsd1.ca.comcast.net.
 [73.222.131.163]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6b5c49esm14003657a91.16.2026.12.21.12.33.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 12:33:51 -0800 (PST)
From: Kumar Sanghvi <divinekumar@gmail.com>
To: dev@dpdk.org
Cc: bruce.richardson@intel.com,
	thomas@monjalon.net,
	ksanghvi@zscaler.com
Subject: [PATCH v3 2/2] kernel/freebsd: allocate contigmem buffers per NUMA
 domain
Date: Mon, 21 Dec 2026 12:33:22 -0800
Message-Id: <20261221203322.922239-3-divinekumar@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221203322.922239-1-divinekumar@gmail.com>
References: <20261218190724.805088-1-divinekumar@gmail.com>
 <20261221203322.922239-1-divinekumar@gmail.com>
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
 doc/guides/freebsd_gsg/build_dpdk.rst  | 47 ++++++++++++
 doc/guides/rel_notes/release_27_03.rst |  7 ++
 kernel/freebsd/contigmem/contigmem.c   | 99 ++++++++++++++++++++++++--
 3 files changed, 146 insertions(+), 7 deletions(-)

diff --git a/doc/guides/freebsd_gsg/build_dpdk.rst b/doc/guides/freebsd_gsg/build_dpdk.rst
index 9dafa64e84..ebace245a4 100644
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
index 2e52289876..d8eb972bee 100644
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
@@ -135,6 +140,47 @@ contigmem_load(void)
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
+		if (contigmem_num_buffers_dom[d] >
+				RTE_CONTIGMEM_MAX_NUM_BUFS - val) {
+			printf("contigmem: %s %d exceeds the limit of %d buffers in total\n",
+					name, contigmem_num_buffers_dom[d],
+					RTE_CONTIGMEM_MAX_NUM_BUFS);
+			error = EINVAL;
+			goto error;
+		}
+		val += contigmem_num_buffers_dom[d];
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
@@ -150,11 +196,24 @@ contigmem_load(void)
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
@@ -165,6 +224,8 @@ contigmem_load(void)
 		mtx_init(&contigmem_buffers[i].mtx, "contigmem", NULL, MTX_DEF);
 		contigmem_buffers[i].addr = addr;
 		contigmem_buffers[i].refcnt = 0;
+		contigmem_buffers[i].domain =
+			vm_phys_domain(vtophys((vm_offset_t)addr));
 
 		snprintf(index_string, sizeof(index_string), "%d", i);
 		snprintf(description, sizeof(description),
@@ -174,6 +235,30 @@ contigmem_load(void)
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
@@ -182,7 +267,7 @@ contigmem_load(void)
 	return 0;
 
 error:
-	for (i = 0; i < contigmem_num_buffers; i++) {
+	for (i = 0; i < RTE_CONTIGMEM_MAX_NUM_BUFS; i++) {
 		if (contigmem_buffers[i].addr != NULL) {
 			contigfree(contigmem_buffers[i].addr,
 				contigmem_buffer_size, M_CONTIGMEM);
-- 
2.50.1 (Apple Git-155)

