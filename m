Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F0C606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 16:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=d7wRkw/n
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 9418040279;
	Mon, 30 Nov 2026 17:51:30 +0100 (CET)
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com
 [209.85.215.226])
 by mails.dpdk.org (Postfix) with ESMTPS id 1D5B14026E
 for <dev@dpdk.org>; Mon, 30 Nov 2026 17:51:29 +0100 (CET)
Received: by mail-pg1-f226.google.com with SMTP id
 41be03b00d2f7-cde5a7d79b0so5443815a12.2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 08:51:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057487; x=1796662287;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Yu/tsnFQM29tEz2gpXOQigPXUWB2+vD3b0TAlYp7y/I=;
 b=NlShGwPGDlXS9fneSlk0UJ5v3PsZTulnymnKSQcBrA8VwiU/iBv91NtpmVAkFGZTwS
 m53DSSvJZp0DnMjMP4oRLR6HCdcVD3xJ1F3td+HJ/2Jw3gEyJCm3yRdwpvDvCNNX4w30
 F3QJu0ugLLBQQKje2EszO2o0arC/wNZyh8g99+wYjITGxzUAbfWwetH4HiFMrzfdYDZN
 Tn2g8Viby25K7SogxZOxxVzRMyd1ApfDrEyYi2kHg5TJ7wHMouXvaxckxV+e2gAo43eu
 WhfDKOX3MazKzMlJku5orcaUTirdhF0IeP6OSbKXlcMtZMNo0m2/IpNzqeX+2GbXBN6p
 1N8Q==
X-Gm-Message-State: APuU4Z9G+Hp+Gh+weIC1uF9hNzstBdzwlL3CP6bOD50inBW6CkONzisv
 edNA4pS1c2fHJ0AtojAVCp4+i5TqtgXeUkEOV02nPX4NK647ha/PS2KQ1KVpqz0Ng67yAKtLEVH
 yoJjlyeJwYBIYYaGDk6XY/wjKTOe3NfGLeQtixUkIhzJMRZPh4/U2UJcaxa+5RnVadtnJDYmv22
 bL5yQ95xNC6E02VtgR9lu3/tLzCbuvVnApJCJk2tsJ7/8XbXPwCehMbPmveOytxsNBjvnUmnJVg
 q7eqQ==
X-Gm-Gg: AZFdTZfuyfHmYxDOSL+Lihs435+PJwul9Z+RtXkMAVqv7qoJDWsKidqT+EQUwtd9+ae
 XubrtMzDdIfIwr4Yy3m0VmCg4ypIQFL3S2a4xW/smLb04Bs43jTYzWmckdYHWI/egQknfcFtiv6
 3xwojC9u9O0Z2gYsfTsy7/NS1+f8LNe+fC++8NSYpSrSd4FebqSmlMKHowMU6ZKbm67Ic8/E7J4
 60beksWXat/h6ErZGeWM/kvfTmocRsZEKo/bc2DbzVJGH0byYwI0WqEGUVpJ4aLm6w3ajQzwUAI
 cWp/d72i0SC0ZO/fR7nZ+SssiqSkxx7kXolgYfVDXdNAk8OJehNvhcTa1yVv8/bPwvtRokS2TVb
 zOduROEvEhoiO3IzGRLXM8/H6QzJFdCIg+FBl3iV/2JofkuWvL0bysK/+vOdMR4gtpEi3GpsN60
 hzb4LML/kZuGYREuRue3lJ80focNClNGY3yp0YAurPNX+n5A==
X-Received: by 2002:a17:90b:2f07:b0:3b5:a68:297c with SMTP id
 98e67ed59e1d1-3b50a689b5cmr18938308a91.66.1796057487029; 
 Mon, 30 Nov 2026 08:51:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3b411775fa6sm23350633a91.1.2026.11.30.08.51.26
 for <dev@dpdk.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:51:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-ed1-f69.google.com with SMTP id
 4fb4d7f45d1cf-6a615ab0c06so11628498a12.2
 for <dev@dpdk.org>; Mon, 30 Nov 2026 08:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=broadcom.com; s=google; t=1796057485; x=1796662285; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Yu/tsnFQM29tEz2gpXOQigPXUWB2+vD3b0TAlYp7y/I=;
 b=d7wRkw/nLnIi2aDwYG0ffXwn7AYbBvW2Q7DhUtE4pYHG94KOib2+DN8JB/kmTuPsz5
 VJexLiz7KS086+zOh56B/WROFjz11YlCUI3NeXedOG1nrBnB1TPp42n1tisWJIvbmKKQ
 TxnEAAKSFCDRfwm+ks+kwhhXzn4CbD/rTa9wY=
X-Received: by 2002:a05:6402:4028:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bb079203damr15693688a12.5.1796057484500; 
 Mon, 30 Nov 2026 08:51:24 -0800 (PST)
X-Received: by 2002:a05:6402:4028:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bb079203damr15693655a12.5.1796057483924; Mon, 30 Nov 2026
 08:51:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cku3Z3NASyqANwzCcnMu7g@monjalon.net>
In-Reply-To: <cku3Z3NASyqANwzCcnMu7g@monjalon.net>
From: Kishore Padmanabha <kishore.padmanabha@broadcom.com>
Date: Mon, 30 Nov 2026 11:51:06 -0500
X-Gm-Features: Aa3M54o2-J-S47U3vH8fTvOJ10S3qJaMFExTF-FoxqEZxgF2QtgCS0cGfh-gfsw
Message-ID: <CA+BST0=9LUCtLBCg5P=HoTZik5EJWTaEswiEdHY=91_+yUDhFQ@mail.gmail.com>
Subject: Re: DPDK release candidate 26.11-rc4
To: Thomas Monjalon <thomas@monjalon.net>
Cc: dpdk <dev@dpdk.org>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature";
 micalg=sha-256; boundary="00000000000064f20106618138e7"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000064f20106618138e7
Content-Type: multipart/alternative; boundary="0000000000005386ac066181383a"

--0000000000005386ac066181383a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

HI,


We have completed the verification of DPDK v26.11-rc4. Please find the test
report details below:

Broadcom - DPDK Patch Testing
DPDK v26.11-rc4 (tag v26.11-rc4, commit c36aa2ffce)

- [Truflow Improvement] Multi-flow support: Created single and multiple
VxLAN ingress and egress flows (IPv4/IPv6, partial masks, priorities,
overlapping flows), checked flow hit counters, rejection of unsupported
flows, TruFlow resource usage and multi-instance (hot-up) behaviour.
- Verify 3 vector processing modes in testpmd: Checked the burst mode
reported for the default (AVX2), SSE and Scalar paths and when
scatter/multi-segment disables vector mode, including a loop of the three
modes under background traffic.
- DPDK RSS RTE action verification [PF]: Created rte_flow RSS flows
(L2/L3/L4 with masks, IPv4/IPv6, RSS levels, queue lists, group id),
invalid and duplicate queue rejection, queue redirection, VLAN and VxLAN
traffic, and dynamic queue stop/start.
- DPDK + IPGRE Tunnelling [TCP/UDP+IPV4] with and without CSO: Ran GRE
tunnelled TCP/UDP traffic through testpmd, with and without checksum
offload, including good and bad inner/outer checksum packets.
- DPDK + VxLan Tunnelling traffic/CSO: Ran VxLAN tunnelled traffic
(IPv4/IPv6) through testpmd, with and without checksum offload, including
good and bad inner/outer checksum packets.
- Linux: DPDK Baseline Conformance: Verified link speed, MTU, RSS
(IPv4/IPv6), CSO/TSO offloads, stress testing (link toggles, testpmd
stability) and statistics (xstats).
- DPDK DTS Verification: Executed the DPDK Test Suite (DTS) Python
framework: smoke tests (device binding, device listing in testpmd) and unit
tests (meson fast-tests and driver-tests).


- Operating System:
     RHEL 9.6 (kernel: 5.14.0-570.24.1.el9_6.x86_64) with gcc version
11.5.0 20240719 (Red Hat 11.5.0-5)


Systems Tested:
- Dell PowerEdge R750 server (x86_64)
- NICs:

     - THOR2 - P2200

     - THOR - P2100

     - WH+ - Broadcom Adv. Dual 25Gb Ethernet
- Firmware/Driver Version: 240.1.134.0

Thanks,
Kishore

On Fri, Nov 20, 2026 at 8:21=E2=80=AFAM Thomas Monjalon <thomas@monjalon.ne=
t> wrote:

> A new DPDK release candidate is ready for testing:
>         https://git.dpdk.org/dpdk/tag/?id=3Dv26.11-rc4
>
> There are 44 new patches in this snapshot.
>
> Release notes:
>         https://doc.dpdk.org/guides/rel_notes/release_26_11.html
>
> Please test and report issues on bugs.dpdk.org.
>
> You may share some release validation results
> by replying to this message at dev@dpdk.org
> and by adding tested hardware in the release notes.
>
> We'll close the 26.11 release cycle
> once we have received enough positive validation results.
>
> Thank you everyone
>
>
>

--0000000000005386ac066181383a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p class=3D"MsoNormal" style=3D"margin:0in;font-size:12pt;=
font-family:Aptos,sans-serif">HI,</p><p class=3D"MsoNormal" style=3D"margin=
:0in;font-size:12pt;font-family:Aptos,sans-serif"><br></p><p class=3D"MsoNo=
rmal" style=3D"margin:0in;font-size:12pt;font-family:Aptos,sans-serif">We h=
ave completed the verification of DPDK v26.11-rc4. Please
find the test report details below:<br>
<br>
Broadcom - DPDK Patch Testing<br>
DPDK v26.11-rc4 (tag v26.11-rc4, commit c36aa2ffce)<br>
<br>
- [Truflow Improvement] Multi-flow support: Created single and multiple VxL=
AN
ingress and egress flows (IPv4/IPv6, partial masks, priorities, overlapping
flows), checked flow hit counters, rejection of unsupported flows, TruFlow
resource usage and multi-instance (hot-up) behaviour.<br>
- Verify 3 vector processing modes in testpmd: Checked the burst mode repor=
ted
for the default (AVX2), SSE and Scalar paths and when scatter/multi-segment
disables vector mode, including a loop of the three modes under background
traffic.<br>
- DPDK RSS RTE action verification [PF]: Created rte_flow RSS flows (L2/L3/=
L4
with masks, IPv4/IPv6, RSS levels, queue lists, group id), invalid and
duplicate queue rejection, queue redirection, VLAN and VxLAN traffic, and
dynamic queue stop/start.<br>
- DPDK + IPGRE Tunnelling [TCP/UDP+IPV4] with and without CSO: Ran GRE
tunnelled TCP/UDP traffic through testpmd, with and without checksum offloa=
d,
including good and bad inner/outer checksum packets.<br>
- DPDK + VxLan Tunnelling traffic/CSO: Ran VxLAN tunnelled traffic (IPv4/IP=
v6)
through testpmd, with and without checksum offload, including good and bad
inner/outer checksum packets.<br>
- Linux: DPDK Baseline Conformance: Verified link speed, MTU, RSS (IPv4/IPv=
6),
CSO/TSO offloads, stress testing (link toggles, testpmd stability) and
statistics (xstats).<br>
- DPDK DTS Verification: Executed the DPDK Test Suite (DTS) Python framewor=
k:
smoke tests (device binding, device listing in testpmd) and unit tests (mes=
on
fast-tests and driver-tests).</p>

<p class=3D"MsoNormal" style=3D"margin:0in;font-size:12pt;font-family:Aptos=
,sans-serif"><br>
- Operating System:<br>
=C2=A0 =C2=A0 =C2=A0RHEL 9.6 (kernel: 5.14.0-570.24.1.el9_6.x86_64) with gc=
c
version 11.5.0 20240719 (Red Hat 11.5.0-5)</p>

<p class=3D"MsoNormal" style=3D"margin:0in;font-size:12pt;font-family:Aptos=
,sans-serif">=C2=A0 =C2=A0<br>
Systems Tested:<br>
- Dell PowerEdge R750 server (x86_64)<br>
- NICs:</p>

<p class=3D"MsoNormal" style=3D"margin:0in;font-size:12pt;font-family:Aptos=
,sans-serif">=C2=A0 =C2=A0 =C2=A0- THOR2 - P2200</p>

<p class=3D"MsoNormal" style=3D"margin:0in;font-size:12pt;font-family:Aptos=
,sans-serif">=C2=A0 =C2=A0 =C2=A0- THOR - P2100</p>

<p class=3D"MsoNormal" style=3D"margin:0in;font-size:12pt;font-family:Aptos=
,sans-serif">=C2=A0 =C2=A0 =C2=A0- WH+ - Broadcom Adv. Dual 25Gb Ethernet</=
p>

<span style=3D"font-size:12pt;font-family:Aptos,sans-serif">- Firmware/Driv=
er Version: 240.1.134.0<br>
<br>
</span><div><span style=3D"font-size:12pt;font-family:Aptos,sans-serif">Tha=
nks,</span></div><div><span style=3D"font-size:12pt;font-family:Aptos,sans-=
serif">Kishore=C2=A0</span></div></div><br><div class=3D"gmail_quote gmail_=
quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Nov 20, 2026=
 at 8:21=E2=80=AFAM Thomas Monjalon &lt;<a href=3D"mailto:thomas@monjalon.n=
et">thomas@monjalon.net</a>&gt; wrote:<br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,=
204);padding-left:1ex">A new DPDK release candidate is ready for testing:<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"https://git.dpdk.org/dpdk/tag/?id=3D=
v26.11-rc4" rel=3D"noreferrer" target=3D"_blank">https://git.dpdk.org/dpdk/=
tag/?id=3Dv26.11-rc4</a><br>
<br>
There are 44 new patches in this snapshot.<br>
<br>
Release notes:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"https://doc.dpdk.org/guides/rel_note=
s/release_26_11.html" rel=3D"noreferrer" target=3D"_blank">https://doc.dpdk=
.org/guides/rel_notes/release_26_11.html</a><br>
<br>
Please test and report issues on <a href=3D"http://bugs.dpdk.org" rel=3D"no=
referrer" target=3D"_blank">bugs.dpdk.org</a>.<br>
<br>
You may share some release validation results<br>
by replying to this message at <a href=3D"mailto:dev@dpdk.org" target=3D"_b=
lank">dev@dpdk.org</a><br>
and by adding tested hardware in the release notes.<br>
<br>
We&#39;ll close the 26.11 release cycle<br>
once we have received enough positive validation results.<br>
<br>
Thank you everyone<br>
<br>
<br>
</blockquote></div>

--0000000000005386ac066181383a--

--00000000000064f20106618138e7
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
tJVewHuOmXgWQxNWV7Oiszu1d9xAcqyj65s1PrEIIaHnxEM3eTK+teecLEy8QymZjjDTrCHg4x36
2AczdlQAIiq5TSAucGja5VP8g1zTnfL/RAxEZvLS471GABptArolXY2hMVHdVEYcTduZlu8aHARc
phXveOB5/l3bPqpMVf2aFalv4ab733Aw6cPuQkbtwpMFifp9Y3s/0HGBfADomK4OeDTDJfuvCp8g
a907E48SjOJBGkh6c6B3ace2XH+CyB7+WBsoK6hsrV5twAXSe7frgP4lN/4Cm2isQl3D7vXM3PBQ
ddI2aZzmewTfbgZptt4KCUhZh+t7FGB6ZKppQ++Rx0zsGN1s71MtjJnhXvJyPs9UyL1n7KQPTEX/
07kwIwdMjxC/hpbZmVq0mVccpMy7FYlTuiwFD+TEnhmxGDTVTJ267fcfrySVBHioA7vugeXaX3yL
SqGQdCWnsz5LyCxWvcfI7zjiXJLwefechLp0LWEBIH5+0fJPB1lfiy1DUutGDJTh9WZHeXfVVFsf
rSQ3y0VaTqBESMjYsJnFFYQJ9tZJScBluOYacW6gqPGC6EU+bNYC1wpngwVayaQQMIIGpzCCBI+g
AwIBAgIMTxuM8PbwRQIs9uJeMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDYyMDEzNTIxOFoXDTI3MDYyMTEzNTIxOFowgekxCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzETMBEGA1UEBBMKUGFkbWFuYWJoYTEQMA4GA1UEKhMHS2lzaG9yZTEWMBQGA1UEChMNQlJP
QURDT00gSU5DLjEoMCYGA1UEAwwfa2lzaG9yZS5wYWRtYW5hYmhhQGJyb2FkY29tLmNvbTEuMCwG
CSqGSIb3DQEJARYfa2lzaG9yZS5wYWRtYW5hYmhhQGJyb2FkY29tLmNvbTCCASIwDQYJKoZIhvcN
AQEBBQADggEPADCCAQoCggEBALtFWP+ax39qiJZsJuukdoqMyp0GWGaJ6MdaHvAxXWiEY5zmTiVU
QnpmNYp5SO1Cd1cBqDB0dcelQbiQ1qh+lnlUchJLR63y0ysUvUNvqV493q8+pHCm/2jPb0/R9rec
/jxwM9jaPAVkhGBwvudSfOAQlMPORtAHZyLHKFINcsNfLrGP/3lx+zj30v5tmDN7isOLWos7Jm/U
qRdC7UuUiXgX7q8xXd1MQlA95O73IY/Qb/y0ChEjGPb+U1wr+OsAWJ5fcjQXA/ffBb2GmMp9OUOs
wVNq8iHfie9nzNaaRw+yoyn0ovoiq2W3Q6r+U53ha/lz0itqCrJZN+G0MFf+cX8CAwEAAaOCAeMw
ggHfMA4GA1UdDwEB/wQEAwIFoDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggr
BgEFBQcwAoY6aHR0cDovL3NlY3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1l
Y2EyMDIzLmNydDA5BggrBgEFBQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2Ny
NnNtaW1lY2EyMDIzMGUGA1UdIAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGg
MgoDAjA0MDIGCCsGAQUFBwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5
LzBBBgNVHR8EOjA4MDagNKAyhjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWlt
ZWNhMjAyMy5jcmwwKgYDVR0RBCMwIYEfa2lzaG9yZS5wYWRtYW5hYmhhQGJyb2FkY29tLmNvbTAT
BgNVHSUEDDAKBggrBgEFBQcDBDAfBgNVHSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAdBgNV
HQ4EFgQURIyot+ZP/mdwQsofZexqAvOm5pMwDQYJKoZIhvcNAQELBQADggIBAKc5gYnhyTf+f6cm
kAHy1a4cLIWou43yaS+M/r69Pv44EVYvHxqt0mMvKh3U40Y+pHKph+VCjdoINKCd1SaqAFIqqEO4
XHWrFi3QAI3snUB6spPIoHN/srAcpX9tdrnAlyK593pq+H+mTMoFIGBP/oc8XCtaDgHp37rpuK9Q
qhF9h5cEJWgShmD7/Q02YydW3jsioy8HdTUD9fib1fRwiSc9uGq8JV5NJsYiJsi9FUz7kTUPohO0
h6U9tRUVmAf9gPbU46rin9By5X4Lt1jKge5O0vFEawCTr/pLmDcIf7CqRZfBoNalKOsBDovoeAOf
pXmQzQEMhnaf93MvbFvZaxC9Ir92DR45BH42xZuLKcQVUsqyLKwC6kEZg81AnZsRAUVpMvqiGbVb
hZnabsHragNY7Br3VCA2OaWk9yRRjt1UwzfIEEMNWqZeQzzAqKIR3XdXIrqAUlMQOX42tSV9FaIv
PSmR3uaH2M0/bRtz4TE1qRuTsLlr+XEGMxHssK7u7+WYM7EGF3ueZLcE7WmnwXEFli5Y5QX0SnmT
W8uDQvdvRdxXg4lkBLyifOudYTP3fULjpD6RWQPFlUPlh8F5QQEdKlfKW94rGD+O0u4sWi/msZw0
6VTvZ6C2BbUMJAo7coFff48NkW2xfICC8Kn1eU1eiWCrPSAls8STm9q25wOQMYICVzCCAlMCAQEw
YjBSMQswCQYDVQQGEwJCRTEZMBcGA1UEChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMfR2xv
YmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0EgMjAyMwIMTxuM8PbwRQIs9uJeMA0GCWCGSAFlAwQCAQUA
oIHHMC8GCSqGSIb3DQEJBDEiBCBkBqtbGrkkG+OAHIB1ug2QKDtFxEJDdD5bTxkQItaCYzAYBgkq
hkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0yNjExMzAxNjUxMjVaMFwGCSqG
SIb3DQEJDzFPME0wCwYJYIZIAWUDBAEqMAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZI
hvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCGSAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQCnGEup6jEI
1mt+NZRwBM0umCJcyRKO3eXR5ZPU1gQv5TjPFeI7g2R6gRVx+4iZGuRC/w9ZslP51kq4kPZpwgr8
bRGPeEmmTieuxRzEVQR9eNEgj4nv07huWXmQsADAziU+xH6fIvGqVz5gTrBokIxPwCPdO/+5IZd+
uE3NBYo+D4BBcHTxPlZliKNT5uug6lN0tx34pTvJQu2kgfn7l0IY7SRXSQ5peYynL2/CXJx+x2yG
bSislwz6UGVhvX0JKpncyD57fwcDjZ5B1U1Iqe15fGik3UflF+R5feZr0PtEaOwoFqUmITNkPqPT
3PNB4GV6zjYkPmL/2MInKoD/Hs7x
--00000000000064f20106618138e7--
