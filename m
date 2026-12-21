Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6153606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 08:53:06 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C3E214018B;
	Mon, 21 Dec 2026 09:53:04 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org [95.142.172.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 974BD40041
 for <dev@dpdk.org>; Mon, 21 Dec 2026 09:53:03 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id 3E9ED41182; Mon, 21 Dec 2026 09:53:03 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/vhost/virtio Bug 2417] vhost: rte_vhost_avail_entries union
 type confusion on packed queues and off-by-one indirect table check in
 fill_vec_buf_packed_indirect
Date: Mon, 21 Dec 2026 08:53:02 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: DPDK
X-Bugzilla-Component: vhost/virtio
X-Bugzilla-Version: 25.11
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: anznu1l@gmail.com
X-Bugzilla-Status: UNCONFIRMED
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: Normal
X-Bugzilla-Assigned-To: dev@dpdk.org
X-Bugzilla-Target-Milestone: ---
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 target_milestone
Message-ID: <bug-2417-3@https.bugs.dpdk.org/>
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

https://bugs.dpdk.org/show_bug.cgi?id=3D2417

            Bug ID: 2417
           Summary: vhost: rte_vhost_avail_entries union type confusion on
                    packed queues and off-by-one indirect table check in
                    fill_vec_buf_packed_indirect
           Product: DPDK
           Version: 25.11
          Hardware: All
                OS: Linux
            Status: UNCONFIRMED
          Severity: normal
          Priority: Normal
         Component: vhost/virtio
          Assignee: dev@dpdk.org
          Reporter: anznu1l@gmail.com
  Target Milestone: ---

Environment:
- DPDK version: verified on latest main branch and DPDK 25.11.4 LTS
- Component: lib/vhost (lib/vhost/vhost.c, lib/vhost/virtio_net.c,
lib/vhost/vhost.h)
- OS / Arch: Linux x86_64 (architecture-independent)

Description:
While running OASIS VirtIO v1.2 Packed Virtqueue conformance tests against =
DPDK
lib/vhost, we found two bugs affecting packed virtqueues
(VIRTIO_F_RING_PACKED):

1. rte_vhost_avail_entries() reads vq->avail->idx without checking
vq_is_packed(dev), causing union type confusion with vq->driver_event->flags
   - Location: lib/vhost/vhost.c:1472-1502 on main (line 1497; line 1528 in
25.11.4 LTS)
   - Root cause:
     In lib/vhost/vhost.h:176-179, struct vhost_virtqueue defines an anonym=
ous
union:
         union {
             struct vring_avail *avail;
             struct vring_packed_desc_event *driver_event;
         };
     In rte_vhost_avail_entries():
         ret =3D *(volatile uint16_t *)&vq->avail->idx - vq->last_used_idx;
     There is no vq_is_packed(dev) check. When VIRTIO_F_RING_PACKED is
negotiated, offset +2 of that union pointer is NOT vring_avail.idx, but
vring_packed_desc_event.flags (0x0 =3D ENABLE, 0x1 =3D DISABLE, 0x2 =3D DES=
C).
   - Impact:
     Calling rte_vhost_avail_entries() on an active packed virtqueue reads
driver_event->flags (0..2) and subtracts vq->last_used_idx modulo 2^16. For
example, on a completely empty packed queue after processing 6 descriptors
(last_used_idx =3D 6, driver_event->flags =3D 0), rte_vhost_avail_entries()=
 returns
65530 instead of 0 (or dereferences NULL if driver_event is unmapped).

2. Off-by-one rejection of spec-compliant indirect tables (nr_descs =3D=3D
vq->size) and missing indirect/continuation checks in packed ring parsing
   - Location: lib/vhost/virtio_net.c:729-733 on main
(fill_vec_buf_packed_indirect; line 926 in 25.11.4 LTS)
   - Root cause:
     Per OASIS VirtIO v1.2 Section 2.8.7, an indirect descriptor table may
contain up to Queue Size descriptors ("A driver MUST NOT set the
VIRTQ_DESC_F_INDIRECT flag if the indirect descriptor table contains more t=
han
Queue Size descriptors").
     In the split ring path in the same file (lib/vhost/virtio_net.c:586), =
DPDK
checks:
         if (unlikely(nr_descs > vq->size))
             return -1;
     However, in the packed ring path (fill_vec_buf_packed_indirect,
lib/vhost/virtio_net.c:730), it uses '>=3D' instead of '>':
         nr_descs =3D desc_len / sizeof(struct vring_packed_desc);
         if (unlikely(nr_descs >=3D vq->size)) {
             free_ind_table(idescs);
             return -1;
         }
     This off-by-one rejects valid requests whose indirect descriptor table=
 has
nr_descs =3D=3D vq->size entries.
   - Additional packed specification checks in fill_vec_buf_packed /
fill_vec_buf_packed_indirect (lib/vhost/virtio_net.c:729-755, 794-818):
     a) desc_len =3D=3D 0 or (desc_len % sizeof(struct vring_packed_desc)) =
!=3D 0 is
silently truncated by integer division (e.g., desc_len =3D 0 or 8 yields nr=
_descs
=3D 0 and returns 0 instead of -1).
     b) Setting both VRING_DESC_F_INDIRECT | VRING_DESC_F_NEXT on an outer
descriptor (forbidden by VirtIO v1.2 Section 2.8.7), or nested
VRING_DESC_F_INDIRECT on inner indirect entries, is not rejected.
     c) In fill_vec_buf_packed (lines 814-818), when chaining across direct
descriptors via VRING_DESC_F_NEXT, ++avail_idx advances to the next slot
without checking desc_is_avail(&descs[avail_idx], wrap_counter) on the
continuation descriptor.

Steps to Reproduce:
1. Negotiate VIRTIO_F_RING_PACKED on a vhost-user port, process N > 2
descriptors so vq->last_used_idx > 2, leave the ring empty, and call
rte_vhost_avail_entries(vid, qid): observe a bogus large uint16_t return va=
lue
(driver_event->flags - vq->last_used_idx) instead of 0.
2. On a packed virtqueue with vq->size =3D 16 and VIRTIO_RING_F_INDIRECT_DE=
SC
negotiated, submit a valid indirect descriptor with desc->len =3D 16 *
sizeof(struct vring_packed_desc) (256 bytes, nr_descs =3D 16 =3D=3D vq->siz=
e):
fill_vec_buf_packed_indirect() returns -1 and drops the buffer.

Suggested Fix:
1. In rte_vhost_avail_entries() (lib/vhost/vhost.c:1497), branch on
vq_is_packed(dev) and count available packed descriptors by probing
desc_is_avail() from vq->last_avail_idx (tracking avail_wrap_counter
wrap-around up to vq->size) instead of dereferencing vq->avail->idx.
2. In fill_vec_buf_packed_indirect() (lib/vhost/virtio_net.c:730), change
'nr_descs >=3D vq->size' to 'nr_descs > vq->size', and reject (desc->flags &
VRING_DESC_F_NEXT), desc_len =3D=3D 0, (desc_len % sizeof(struct
vring_packed_desc)) !=3D 0, and inner (descs[i].flags & VRING_DESC_F_INDIRE=
CT).

--=20
You are receiving this mail because:
You are the assignee for the bug.=
