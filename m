Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF496606A31A
	for <dpdk-dev@archiver.kernel.org>; Tue, 22 Dec 2026 23:29:08 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id DF1554021E;
	Wed, 23 Dec 2026 00:29:06 +0100 (CET)
Received: from inbox.dpdk.org (inbox.dpdk.org
 [IPv6:2001:4b98:dc0:51:216:3eff:feac:53b])
 by mails.dpdk.org (Postfix) with ESMTPS id 531A94018A
 for <dev@dpdk.org>; Wed, 23 Dec 2026 00:29:05 +0100 (CET)
Received: by inbox.dpdk.org (Postfix, from userid 33)
 id 15CCA40418; Wed, 23 Dec 2026 00:29:05 +0100 (CET)
From: bugzilla@dpdk.org
To: dev@dpdk.org
Subject: [DPDK/core Bug 2419] BPF interpreter and x86-64 JIT disagree on
 BPF_END | BPF_TO_LE (16-bit and 32-bit) upper-bit zero extension
Date: Tue, 22 Dec 2026 23:29:04 +0000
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
Message-ID: <bug-2419-3@https.bugs.dpdk.org/>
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

https://bugs.dpdk.org/show_bug.cgi?id=3D2419

            Bug ID: 2419
           Summary: BPF interpreter and x86-64 JIT disagree on BPF_END |
                    BPF_TO_LE (16-bit and 32-bit) upper-bit zero extension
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

On little-endian x86-64, loading the same eBPF RX filter into unmodified
`dpdk-testpmd` produces opposite packet-forwarding decisions between the BPF
interpreter (`bpf-load rx 0 0 -`) and the x86-64 BPF JIT (`bpf-load rx 0 0 =
J`)
for both 16-bit and 32-bit `BPF_END | BPF_TO_LE` (`0xd4`, `imm=3D16` and
`imm=3D32`).

Per [IETF RFC 9669 =C2=A74.2 (Byte Swap
Instructions)](https://www.rfc-editor.org/rfc/rfc9669.html#section-4.2),
`BPF_TO_LE` with `imm=3D16` or `imm=3D32` converts the low 16 or 32 bits of=
 `dst`
to little-endian and zero-extends the result to 64 bits.

- **Testcase 1 (`test-1.o`)**: loads `0x12345678` into `r0`, applies `to_le=
16
r0` (`0xd4`, `imm=3D16`), and returns `0x5678` (forward packet) if `r0 =3D=
=3D
0x5678`, otherwise `0` (drop packet).
  - Under the **interpreter (`-`)**, `dpdk-testpmd --forward-mode=3Dio` dro=
ps
every received packet (`TX-packets: 0`).
  - Under the **x86-64 JIT (`J`)**, the exact same ELF object forwards every
received packet (`TX-packets` equals `RX-packets`).
- **Testcase 2 (`test-2.o`)**: loads `0x1122334455667788` into `r0` via
`LD_IMM64`, applies `to_le32 r0` (`0xd4`, `imm=3D32`), shifts right by 32 b=
its,
and returns `1` (forward packet) if the upper 32 bits are zero, otherwise `=
0`
(drop packet).
  - Under the **interpreter (`-`)**, `dpdk-testpmd --forward-mode=3Dio` dro=
ps
every received packet (`TX-packets: 0`).
  - Under the **x86-64 JIT (`J`)**, the exact same ELF object forwards every
received packet (`TX-packets` equals `RX-packets`).

Both plain and ASan builds of `dpdk-testpmd` exhibit the same differential
behavior.

## Environment

- **Project**: DPDK (`https://github.com/DPDK/dpdk`)
- **Version / Commit**: `27.03.0-rc0`
(`ddb3b0c47d172d951b1b3660e8acd754a6a92eb0`)
- **OS / Architecture**: Ubuntu 24.04.5 LTS (`x86_64`)
- **Compilers / Build tools**: `gcc 13.3.0` (plain), `clang-18 18.1.3` (ASa=
n),
`meson 1.3.2`, `ninja 1.11.1`

## Build commands

```sh
# Plain build
meson setup build-plain dpdk \
  -Dplatform=3Dgeneric -Ddefault_library=3Dstatic \
  -Ddisable_drivers=3D -Denable_drivers=3Dbus/vdev,mempool/ring,net/null \
  -Denable_apps=3Dtest-pmd,validate-bpf -Dtests=3Dfalse -Dexamples=3D
ninja -C build-plain app/dpdk-testpmd app/dpdk-validate-bpf

# ASan build
CC=3Dclang-18 meson setup build-asan dpdk \
  -Dplatform=3Dgeneric -Ddefault_library=3Dstatic \
  -Ddisable_drivers=3D -Denable_drivers=3Dbus/vdev,mempool/ring,net/null \
  -Denable_apps=3Dtest-pmd,validate-bpf -Dtests=3Dfalse -Dexamples=3D \
  -Db_sanitize=3Daddress
ninja -C build-asan app/dpdk-testpmd app/dpdk-validate-bpf
```

## Testcases

- [test-1.o](../testcases/test-1.o) ([hex](../testcases/test-1.hex),
[json](../testcases/test-1.json))
  ```text
  b7 00 00 00 78 56 34 12  # mov64 r0, 0x12345678
  d4 00 00 00 10 00 00 00  # to_le16 r0
  15 00 01 00 78 56 00 00  # jeq r0, 0x5678, +1
  b7 00 00 00 00 00 00 00  # mov64 r0, 0
  95 00 00 00 00 00 00 00  # exit
  ```
- [test-2.o](../testcases/test-2.o) ([hex](../testcases/test-2.hex),
[json](../testcases/test-2.json))
  ```text
  18 00 00 00 88 77 66 55  # ld_imm64 r0, 0x1122334455667788 (slot 0)
  00 00 00 00 44 33 22 11  # (slot 1)
  d4 00 00 00 20 00 00 00  # to_le32 r0
  77 00 00 00 20 00 00 00  # rsh64 r0, 32
  15 00 02 00 00 00 00 00  # jeq r0, 0, +2
  b7 00 00 00 00 00 00 00  # mov64 r0, 0
  95 00 00 00 00 00 00 00  # exit
  b7 00 00 00 01 00 00 00  # mov64 r0, 1
  95 00 00 00 00 00 00 00  # exit
  ```

## Steps to reproduce

```sh
# Interpreter (-)
(sleep 0.3; echo "bpf-load rx 0 0 - testcases/test-1.o"; echo "start"; slee=
p 1;
echo "stop"; echo "quit") \
  | ./build-plain/app/dpdk-testpmd -l 0-1 -m 256 --no-huge --in-memory --no=
-pci
--vdev=3Dnet_null0 \
      -- --no-mlockall --total-num-mbufs=3D2048 --forward-mode=3Dio -i

# x86-64 JIT (J)
(sleep 0.3; echo "bpf-load rx 0 0 J testcases/test-1.o"; echo "start"; slee=
p 1;
echo "stop"; echo "quit") \
  | ./build-plain/app/dpdk-testpmd -l 0-1 -m 256 --no-huge --in-memory --no=
-pci
--vdev=3Dnet_null0 \
      -- --no-mlockall --total-num-mbufs=3D2048 --forward-mode=3Dio -i
```

(Repeat with `testcases/test-2.o`, and optionally with
`ASAN_OPTIONS=3Ddetect_leaks=3D0 ./build-asan/app/dpdk-testpmd`.)

## Observed output


```text
--- Testcase: test-1.o ---
[plain / interpreter (bpf-load rx 0 0 -)]
0:Success
  RX-packets: 100808704      RX-dropped: 0             RX-total: 100808704
  TX-packets: 0              TX-dropped: 0             TX-total: 0
[plain / jit (bpf-load rx 0 0 J)]
0:Success
  RX-packets: 144871968      RX-dropped: 0             RX-total: 144871968
  TX-packets: 144871968      TX-dropped: 0             TX-total: 144871968
[asan / interpreter (bpf-load rx 0 0 -)]
0:Success
  RX-packets: 22062016       RX-dropped: 0             RX-total: 22062016
  TX-packets: 0              TX-dropped: 0             TX-total: 0
[asan / jit (bpf-load rx 0 0 J)]
0:Success
  RX-packets: 31774624       RX-dropped: 0             RX-total: 31774624
  TX-packets: 31774624       TX-dropped: 0             TX-total: 31774624

--- Testcase: test-2.o ---
[plain / interpreter (bpf-load rx 0 0 -)]
0:Success
  RX-packets: 88685536       RX-dropped: 0             RX-total: 88685536
  TX-packets: 0              TX-dropped: 0             TX-total: 0
[plain / jit (bpf-load rx 0 0 J)]
0:Success
  RX-packets: 145261664      RX-dropped: 0             RX-total: 145261664
  TX-packets: 145261664      TX-dropped: 0             TX-total: 145261664
```

Expected behavior: interpreter and x86-64 JIT should both forward all packe=
ts
(`TX-packets =3D=3D RX-packets`).

--=20
You are receiving this mail because:
You are the assignee for the bug.=
