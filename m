Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CD1606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 05:08:20 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 241DF401C0;
	Tue, 22 Dec 2026 06:08:19 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org [95.142.172.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 4B18D4018C
 for <dev@dpdk.org>; Tue, 22 Dec 2026 06:08:17 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id 29F3048328; Tue, 22 Dec 2026 06:08:17 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/core Bug 2418] eal/linux: alloc_seg() failure path re-reserves
 with MAP_FIXED and clobbers other threads' mappings (SEGV_ACCERR)
Date: Tue, 22 Dec 2026 05:08:16 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: DPDK
X-Bugzilla-Component: core
X-Bugzilla-Version: 26.07
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: major
X-Bugzilla-Who: craig.white@imaginecommunications.com
X-Bugzilla-Status: UNCONFIRMED
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: Normal
X-Bugzilla-Assigned-To: dev@dpdk.org
X-Bugzilla-Target-Milestone: ---
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 target_milestone
Message-ID: <bug-2418-3@https.bugs.dpdk.org/>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
X-Bugzilla-URL: https://bugs.dpdk.org/
Auto-Submitted: auto-generated
X-Auto-Response-Suppress: All
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://bugs.dpdk.org/show_bug.cgi?id=3D2418

            Bug ID: 2418
           Summary: eal/linux: alloc_seg() failure path re-reserves with
                    MAP_FIXED and clobbers other threads' mappings
                    (SEGV_ACCERR)
           Product: DPDK
           Version: 26.07
          Hardware: x86
                OS: Linux
            Status: UNCONFIRMED
          Severity: major
          Priority: Normal
         Component: core
          Assignee: dev@dpdk.org
          Reporter: craig.white@imaginecommunications.com
  Target Milestone: ---

When alloc_seg() (lib/eal/linux/eal_memalloc.c) fails to map a hugepage into
its memseg list slot, the recovery path re-reserves the range with
eal_get_virtual_area(addr, ..., EAL_RESERVE_FORCE_ADDRESS), i.e.
mmap(addr, len, PROT_NONE, MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED).

From the moment the reservation is gone until it is re-reserved, the range =
is
a hole in the process address space. In a multi-threaded process another
thread (or libc / a JVM) can get a mapping placed in that hole: an mmap()ed
shared memory segment, a new thread stack, a malloc arena. The MAP_FIXED
re-reservation then silently replaces that mapping with PROT_NONE, and the
next access faults with SIGSEGV / SEGV_ACCERR, usually in a thread that has
nothing to do with DPDK.

The existing comment at the end of the recovery path warns that somebody el=
se
could map into the hole and be overridden "in the future". The more immedia=
te
problem is the re-reservation itself: it overrides whatever was mapped there
in the meantime.


AFFECTED CODE (v26.07)
----------------------
lib/eal/linux/eal_memalloc.c, alloc_seg():

- Line 561/569: the page is mapped over the reservation with
  mmap(addr, alloc_sz, PROT_READ|PROT_WRITE,
       MAP_SHARED|MAP_POPULATE|MAP_FIXED, fd, map_offset).
  On failure it jumps to "unmapped:" because "the previous region might have
  been unmapped anyway" (lines 572-578). On our kernel (5.15) it has been.

- Lines 654-655 ("mapped:"): for failures after a successful mmap (SIGBUS,
  bad IOVA, wrong NUMA node) the code calls munmap(addr, alloc_sz)
  explicitly, which creates the same hole on any kernel.

- Lines 656-659 ("unmapped:"): flags =3D EAL_RESERVE_FORCE_ADDRESS;
  eal_get_virtual_area(addr, &alloc_sz, alloc_sz, 0, flags), which reaches
  eal_mem_reserve() (lib/eal/unix/eal_unix_memory.c:71-76) and adds
  MAP_FIXED.


HOW WE HIT IT
-------------
- DPDK 26.07 plus the Intel Media Transport Library (MTL) patch set. Those
  patches only touch drivers/net/intel/*, VERSION and config, nothing in
  lib/eal.
- Ubuntu 22.04.5, kernel 5.15.0-170-generic, x86_64 (AMD, 1 NUMA node).
- Hugepages: 4096 x 2 MiB reserved. The 1 GiB size is supported by the CPU =
and
  listed in sysfs, but its nr_hugepages and nr_overcommit_hugepages are bot=
h 0.
- EAL is initialised by MTL with --in-memory --match-allocations
  --file-prefix ..., inside a multi-threaded process (a JVM hosting native
  media code; dozens of threads creating mappings and threads concurrently).

In --in-memory mode EAL treats the 1 GiB size as usable even with zero pages
reserved (lib/eal/linux/eal_hugepage_info.c, hugepage_info_init()), so it
creates a 64 GiB, 1 GiB-aligned memseg list for it. When a heap expansion
falls through to that list, alloc_seg()'s mmap() fails (no 1 GiB pages) and
the recovery path above runs.

Observed while restarting the application repeatedly (each crash happened
4-19 s after process start):

  1. RMI worker thread, pthread_mutex_lock on an mmap()ed POSIX shm segment,
     SEGV_ACCERR, fault address at +0.984 GiB into the 64 GiB ---p region
  2. JVM thread starting a new thread, pthread_create (new thread stack),
     SEGV_ACCERR, fault address at +1.000 GiB (just below the 1 GiB boundar=
y)
  3. Video Tx worker thread, pthread_mutex_lock on an mmap()ed POSIX shm
     segment, SEGV_ACCERR, fault address at +0.992 GiB

In every case the fault address is inside the 1 GiB-aligned, PROT_NONE
64 GiB region (the 1 GiB memseg list), in its first 1 GiB slot, near the to=
p.
That matches a mapping placed top-down by the kernel into the freshly vacat=
ed
1 GiB hole and then replaced by the MAP_FIXED re-reservation. Frequency:
3 crashes in 10 restarts of the application.

Workaround that confirms the mechanism: passing --pagesz-mem 1G:0 when no
1 GiB pages are reserved. EAL then creates no 1 GiB memseg list
(lib/eal/common/eal_common_dynmem.c:149-150), so alloc_seg() never attempts
a 1 GiB page. Result on the same host: 0 crashes in 30 restarts (60 EAL
process starts). This avoids the trigger on hosts without 1 GiB pages but
not the bug: any failed alloc_seg(), of any page size, opens the same windo=
w.


SUGGESTED FIX
-------------
1. "mapped:" path: instead of munmap() followed by a re-reserve, replace our
   own mapping atomically with a single
     mmap(addr, alloc_sz, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED, -=
1,
0).
   MAP_FIXED over a range we still own swaps it in one step, with no hole.

2. "unmapped:" path: the state of the range is unknown, so re-reserve with
   EAL_RESERVE_FORCE_ADDRESS_NOREPLACE (MAP_FIXED_NOREPLACE) instead of
   EAL_RESERVE_FORCE_ADDRESS. If the reservation survived, this fails
   harmlessly with EEXIST. If another thread mapped into the hole, we leave
   the hole (the existing CRIT log covers it) instead of destroying their
   mapping.

3. Optional: avoid the hole altogether by mapping the hugepage at a
   kernel-chosen address and moving it into place with
   mremap(MREMAP_MAYMOVE|MREMAP_FIXED) only on success. Whether hugetlb
   mremap() works depends on the kernel, so 1 and 2 are the minimal change.

Related, possibly separate: should --in-memory mode create a memseg list for
a hugepage size that has neither reserved nor overcommit pages? Skipping it
would avoid the 64 GiB reservation, and this failure path, on most x86 host=
s.


REPRODUCER
----------
Not yet reduced to a standalone program. A likely minimal reproducer:
- On a host with 0 x 1 GiB pages, start EAL with --in-memory.
- Exhaust or fragment the 2 MiB heap so that an rte_malloc() growth tries
  the 1 GiB list.
- Meanwhile, have a second thread loop on mmap()/munmap() of small anonymous
  regions and touch them.

The second thread should eventually fault with SEGV_ACCERR on a region insi=
de
the 1 GiB memseg list.

(Analysis prepared with AI assistance - Claude Opus 5.5)

--=20
You are receiving this mail because:
You are the assignee for the bug.=
