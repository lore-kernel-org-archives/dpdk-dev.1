Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AE2606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 23:35:07 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1D0BC4021E;
	Wed, 23 Dec 2026 00:35:06 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org
 [IPv6:2001:4b98:dc0:51:216:3eff:feac:53b])
 by mails.dpdk.org (Postfix) with ESMTPS id 558934018A
 for <dev@dpdk.org>; Wed, 23 Dec 2026 00:35:05 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id 0128C408FC; Wed, 23 Dec 2026 00:35:04 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/core Bug 2420] dpdk-validate-bpf accepts LD_IMM64 instructions
 with non-zero reserved fields in the second 64-bit slot
Date: Tue, 22 Dec 2026 23:35:04 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: DPDK
X-Bugzilla-Component: core
X-Bugzilla-Version: 27.03
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: tombox1337@gmail.com
X-Bugzilla-Status: UNCONFIRMED
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: Normal
X-Bugzilla-Assigned-To: dev@dpdk.org
X-Bugzilla-Target-Milestone: ---
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 target_milestone
Message-ID: <bug-2420-3@https.bugs.dpdk.org/>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://bugs.dpdk.org/show_bug.cgi?id=3D2420

            Bug ID: 2420
           Summary: dpdk-validate-bpf accepts LD_IMM64 instructions with
                    non-zero reserved fields in the second 64-bit slot
           Product: DPDK
           Version: 27.03
          Hardware: x86
                OS: Linux
            Status: UNCONFIRMED
          Severity: normal
          Priority: Normal
         Component: core
          Assignee: dev@dpdk.org
          Reporter: tombox1337@gmail.com
  Target Milestone: ---

## Summary

`dpdk-validate-bpf` accepts wide `LD_IMM64` (`0x18`) instructions whose sec=
ond
64-bit pseudo-instruction slot contains non-zero reserved fields (`offset=
=3D1`,
`opcode=3D0x07`, or `dst_reg=3D1`), printing `Validation succeeded.` and ex=
iting
`0` across plain, ASan, and UBSan builds.

Per [IETF RFC 9669 =C2=A73.2 (Wide Instruction
Encoding)](https://www.rfc-editor.org/rfc/rfc9669.html#section-3.2), the se=
cond
64-bit slot of a 128-bit wide instruction has reserved `opcode`, `regs`, and
`offset` fields that must be zero (`0`).

## Environment

- **Project**: DPDK (`https://github.com/DPDK/dpdk`)
- **Version / Commit**: `27.03.0-rc0`
(`ddb3b0c47d172d951b1b3660e8acd754a6a92eb0`)
- **OS / Architecture**: Ubuntu 24.04.5 LTS (`x86_64`)
- **Compilers / Build tools**: `gcc 13.3.0` (plain), `clang-18 18.1.3` (ASa=
n /
UBSan), `meson 1.3.2`, `ninja 1.11.1`

## Build commands

```sh
# Plain
meson setup build-plain dpdk \
  -Dplatform=3Dgeneric -Ddefault_library=3Dstatic \
  -Ddisable_drivers=3D -Denable_drivers=3Dbus/vdev,mempool/ring,net/null \
  -Denable_apps=3Dtest-pmd,validate-bpf -Dtests=3Dfalse -Dexamples=3D
ninja -C build-plain app/dpdk-validate-bpf

# ASan / UBSan (identical flags with CC=3Dclang-18 and -Db_sanitize=3Daddre=
ss or
-Db_sanitize=3Dundefined)
```

## Testcases

- [test-3.o]
  ```text
  18 00 00 00 2a 00 00 00  # ld_imm64 r0, 42 (slot 0)
  00 00 01 00 00 00 00 00  # slot 1 with reserved offset=3D1 (must be 0)
  95 00 00 00 00 00 00 00  # exit
  ```
- [test-4.o]
  ```text
  18 00 00 00 2a 00 00 00  # ld_imm64 r0, 42 (slot 0)
  07 00 00 00 00 00 00 00  # slot 1 with reserved opcode=3D0x07 (must be 0)
  95 00 00 00 00 00 00 00  # exit
  ```
- [test-5.o]
  ```text
  18 00 00 00 2a 00 00 00  # ld_imm64 r0, 42 (slot 0)
  00 01 00 00 00 00 00 00  # slot 1 with reserved dst_reg=3D1 (must be 0)
  95 00 00 00 00 00 00 00  # exit
  ```

## Steps to reproduce

```sh
./build-plain/app/dpdk-validate-bpf --no-prog-args --section=3D.text
testcases/test-3.o
./build-plain/app/dpdk-validate-bpf --no-prog-args --section=3D.text
testcases/test-4.o
./build-plain/app/dpdk-validate-bpf --no-prog-args --section=3D.text
testcases/test-5.o
```

## Observed output


```text
--- Testcase: test-3.o ---
[plain] exit=3D0 output=3DValidation succeeded.
[asan] exit=3D0 output=3DValidation succeeded.
[ubsan] exit=3D0 output=3DValidation succeeded.

--- Testcase: test-4.o ---
[plain] exit=3D0 output=3DValidation succeeded.
[asan] exit=3D0 output=3DValidation succeeded.
[ubsan] exit=3D0 output=3DValidation succeeded.

--- Testcase: test-5.o ---
[plain] exit=3D0 output=3DValidation succeeded.
[asan] exit=3D0 output=3DValidation succeeded.
[ubsan] exit=3D0 output=3DValidation succeeded.
```

Expected behavior: validation should reject all three ELF objects with a
non-zero exit status.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
