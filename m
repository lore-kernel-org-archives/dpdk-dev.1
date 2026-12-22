Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035A1606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 23:36:37 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id DE3D24021E;
	Wed, 23 Dec 2026 00:36:35 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org [95.142.172.178])
 by mails.dpdk.org (Postfix) with ESMTPS id 032E94018A
 for <dev@dpdk.org>; Wed, 23 Dec 2026 00:36:34 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id E863A40541; Wed, 23 Dec 2026 00:36:33 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/core Bug 2421] MOD32 register modulo by zero returns 0 instead
 of preserving dst in both interpreter and x86-64 JIT
Date: Tue, 22 Dec 2026 23:36:33 +0000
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
Message-ID: <bug-2421-3@https.bugs.dpdk.org/>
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

https://bugs.dpdk.org/show_bug.cgi?id=3D2421

            Bug ID: 2421
           Summary: MOD32 register modulo by zero returns 0 instead of
                    preserving dst in both interpreter and x86-64 JIT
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

For 32-bit register modulo (`BPF_ALU | BPF_MOD | BPF_X`, opcode `0x9c`) when
the divisor register is zero (`0`) or has its low 32 bits equal to zero
(`0x0000000100000000`) loaded via `LD_IMM64`:

1. `dpdk-validate-bpf` accepts both programs (`Validation succeeded.`,
`exit=3D0`) across plain, ASan, and UBSan builds.
2. When loaded as an RX filter in `dpdk-testpmd --forward-mode=3Dio`, **bot=
h**
the BPF interpreter (`bpf-load rx 0 0 -`) and the x86-64 JIT (`bpf-load rx =
0 0
J`) drop 100% of received packets (`TX-packets: 0`), indicating the program
returned `0`.

Per [IETF RFC 9669 =C2=A74.1 (Arithmetic
Instructions)](https://www.rfc-editor.org/rfc/rfc9669.html#section-4.1), 32=
-bit
unsigned modulo by zero leaves the low 32 bits of `dst` unchanged and zeroes
the upper 32 bits (`0x00000000fffffffa` and `0x00000000fffffff3`, both
non-zero, so every packet should be forwarded).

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
ninja -C build-plain app/dpdk-testpmd app/dpdk-validate-bpf

# ASan (identical flags with CC=3Dclang-18 -Db_sanitize=3Daddress)
```

## Testcases

- [test-7.o]
  ```text
  18 00 00 00 fa ff ff ff  # ld_imm64 r0, 0xdeadbeefffffffa (slot 0)
  00 00 00 00 ef be ad de  # (slot 1)
  18 02 00 00 00 00 00 00  # ld_imm64 r2, 0 (slot 0)
  00 00 00 00 00 00 00 00  # (slot 1)
  9c 20 00 00 00 00 00 00  # mod32 r0, r2
  95 00 00 00 00 00 00 00  # exit
  ```
- [test-8.o]
  ```text
  18 00 00 00 f3 ff ff ff  # ld_imm64 r0, 0xdeadbeefffffff3 (slot 0)
  00 00 00 00 ef be ad de  # (slot 1)
  18 02 00 00 00 00 00 00  # ld_imm64 r2, 0x0000000100000000 (slot 0)
  00 00 00 00 01 00 00 00  # (slot 1)
  9c 20 00 00 00 00 00 00  # mod32 r0, r2
  95 00 00 00 00 00 00 00  # exit
  ```

## Steps to reproduce

```sh
./build-plain/app/dpdk-validate-bpf --no-prog-args --section=3D.text
testcases/test-7.o

# Interpreter (-)
(sleep 0.3; echo "bpf-load rx 0 0 - testcases/test-7.o"; echo "start"; slee=
p 1;
echo "stop"; echo "quit") \
  | ./build-plain/app/dpdk-testpmd -l 0-1 -m 256 --no-huge --in-memory --no=
-pci
--vdev=3Dnet_null0 \
      -- --no-mlockall --total-num-mbufs=3D2048 --forward-mode=3Dio -i

# x86-64 JIT (J)
(sleep 0.3; echo "bpf-load rx 0 0 J testcases/test-7.o"; echo "start"; slee=
p 1;
echo "stop"; echo "quit") \
  | ./build-plain/app/dpdk-testpmd -l 0-1 -m 256 --no-huge --in-memory --no=
-pci
--vdev=3Dnet_null0 \
      -- --no-mlockall --total-num-mbufs=3D2048 --forward-mode=3Dio -i
```

(Repeat with `testcases/test-8.o`.)

## Observed output

[Verbatim output log](DPDK-04-output.txt):

```text
--- Testcase: test-7.o ---
[validate/plain] exit=3D0 output=3DValidation succeeded.
[validate/asan] exit=3D0 output=3DValidation succeeded.
[validate/ubsan] exit=3D0 output=3DValidation succeeded.
[testpmd/plain/interpreter (bpf-load rx 0 0 -)]
0:Success
  RX-packets: 2368832        RX-dropped: 0             RX-total: 2368832
  TX-packets: 0              TX-dropped: 0             TX-total: 0
[testpmd/plain/jit (bpf-load rx 0 0 J)]
0:Success
  RX-packets: 150067168      RX-dropped: 0             RX-total: 150067168
  TX-packets: 0              TX-dropped: 0             TX-total: 0

--- Testcase: test-8.o ---
[validate/plain] exit=3D0 output=3DValidation succeeded.
[validate/asan] exit=3D0 output=3DValidation succeeded.
[validate/ubsan] exit=3D0 output=3DValidation succeeded.
[testpmd/plain/interpreter (bpf-load rx 0 0 -)]
0:Success
  RX-packets: 2290592        RX-dropped: 0             RX-total: 2290592
  TX-packets: 0              TX-dropped: 0             TX-total: 0
[testpmd/plain/jit (bpf-load rx 0 0 J)]
0:Success
  RX-packets: 155620192      RX-dropped: 0             RX-total: 155620192
  TX-packets: 0              TX-dropped: 0             TX-total: 0
```

Expected behavior: `r0` should equal `0x00000000fffffffa` /
`0x00000000fffffff3` (non-zero), forwarding all received packets (`TX-packe=
ts
=3D=3D RX-packets`).

--=20
You are receiving this mail because:
You are the assignee for the bug.=
