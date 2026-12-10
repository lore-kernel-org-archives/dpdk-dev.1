Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED867606A329
	for <dpdk-dev@archiver.kernel.org>; Thu, 10 Dec 2026 14:48:48 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A29484029E;
	Thu, 10 Dec 2026 15:48:47 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org [95.142.172.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 7E1C140041
 for <dev@dpdk.org>; Thu, 10 Dec 2026 15:48:46 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id 725724D310; Thu, 10 Dec 2026 15:48:46 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/ethdev Bug 2278] net/hinic3: mailbox last-segment length not
 validated
Date: Thu, 10 Dec 2026 14:48:46 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: DPDK
X-Bugzilla-Component: ethdev
X-Bugzilla-Version: 26.11
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: yejiacheng4@h-partners.com
X-Bugzilla-Status: UNCONFIRMED
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: Normal
X-Bugzilla-Assigned-To: dev@dpdk.org
X-Bugzilla-Target-Milestone: ---
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 target_milestone
Message-ID: <bug-2278-3@https.bugs.dpdk.org/>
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

https://bugs.dpdk.org/show_bug.cgi?id=3D2278

            Bug ID: 2278
           Summary: net/hinic3: mailbox last-segment length not validated
           Product: DPDK
           Version: 26.11
          Hardware: All
                OS: All
            Status: UNCONFIRMED
          Severity: normal
          Priority: Normal
         Component: ethdev
          Assignee: dev@dpdk.org
          Reporter: yejiacheng4@h-partners.com
  Target Milestone: ---

Overview:
The DPDK hinic3 PMD does not validate the combination of seq_id and seg_len
for the last mailbox segment. check_mbox_segment() only checks each field
independently, so a segment with seq_id 42 and seg_len 33..48 makes
recv_mbox_handler() write up to 16 bytes past the 2048-byte receive buffer.
A well-formed message is at most 2040 bytes, so its final segment is at
most 24 bytes and never overflows; the receiver does not enforce that
invariant. If such a segment is delivered, the DPDK PF process performs a
heap out-of-bounds write and crashes.

## Environment
- DPDK v26.11-rc4 on aarch64 (Huawei SP620), Linux
- net/hinic3 PMD, PF bound to vfio-pci and driven by a DPDK process

## Steps to reproduce
Unit level:
1. Feed the receive path with 43 segments: seq_id 0..41 with seg_len 48,
   then seq_id 42 with seg_len 48, with a 2048-byte receive buffer placed
   immediately before a PROT_NONE guard page.
2. Use the real check_mbox_segment()/recv_mbox_handler() extracted from
   v26.11-rc4 unchanged.

Hardware (v26.11-rc4, two PFs driven by the PMD):
1. PF0 is the receiver, with its mailbox buffer placed before a guard page.
2. PF1 is the sender; temporary test instrumentation (not part of the
   driver) bypasses the sender-side size check and sends a 2064-byte
   mailbox message (last segment seq_id 42 / seg_len 48) to PF0.

## Actual
The receiver copies [2016, 2064), i.e. 16 bytes past the 2048-byte buffer:
- Unit level: seg_len 24 and 32 pass; 33 and 48 fault at offset 2048.
- Hardware: PF0 crashes with SIGSEGV within about one second. Backtrace:
      memcpy
      hinic3_mbox_func_aeqe_handler
      hinic3_aeq_poll_msg
      eal_intr_handle_interrupts
  A control run with a normal sender does not crash.

## Expected
A segment with seq_id 42 and seg_len > 32 is rejected and the message is
dropped, so that seq_id * MBOX_SEG_LEN + seg_len never exceeds
MBOX_MAX_BUF_SZ (2048).

## Analysis
- check_mbox_segment() (base/hinic3_mbox.c 317) only checks
  seq_id > SEQ_ID_MAX_VAL (42) and seg_len > MBOX_SEG_LEN (48).
- recv_mbox_handler() computes pos =3D seq_id * MBOX_SEG_LEN (line 368) and
  memcpy's seg_len bytes without a bounds check (lines 369-370).
- The in-tree sender never produces such a segment, and a PF sender is
  already privileged, so this is not claimed as a normally reachable path.
  The only meaningful sources are a non-conforming VF (a malicious guest
  writing its own VF mailbox registers) or a firmware defect; whether the
  firmware permits a VF to deliver such a segment has not been verified.
  Only a DPDK-driven PF is affected.

Suggested fix: reject the segment when
seq_id * MBOX_SEG_LEN + seg_len > MBOX_MAX_BUF_SZ, and validate
recv_mbox->mbox_len against MBOX_MAX_BUF_SZ before handing it to the
handler.

Affected versions: present since v25.11 (introduced by bdc43c2b3a
"net/hinic3: add mailbox communication module").

--=20
You are receiving this mail because:
You are the assignee for the bug.=
