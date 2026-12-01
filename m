Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DAB606A32D
	for <dpdk-dev@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=georgmueller@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=fE+8TdaC
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 57A80402E1;
	Fri,  4 Dec 2026 15:47:48 +0100 (CET)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by mails.dpdk.org (Postfix) with ESMTPS id EBF284027A
 for <dev@dpdk.org>; Tue,  1 Dec 2026 13:16:54 +0100 (CET)
DKIM2-Signature: i=1; m=1; t=1796127413; mf=PGdlb3JnbXVlbGxlckBnbXgubmV0Pg==;
 rt=PGRldkBkcGRrLm9yZz4=; d=gmx.net;
 s=s31663417:rsa-sha256:kFcZ4utJBG4NAwGUdcQ9GMqjvq4E
 5JznCf8+7BmGGe5e00n5tRqfZ9Hxb8//+Zem5PGAXfrL7tb4xXnpYk0cYEeCzRVhOoSuKNTKN0l
 S+i4IOVXgZljjXU8H5d+XOvKyFjsfpTbefygDTBMcJm2KTRIsQ/7ru6EoKE0kxbHHP5BbDnAAGd
 h6xHRdrGh/0RhN7/g2TNjDYEsyigMXPsPUrckztCI8UlYnuTRox/4ZIAsnG1nC1Qq14JEDji5oz
 Bf3R8JSwxTE/OPTh13iurYT5BheIF5zkdQ2vJV8uip3X41y/bh0nWcDsy9bVEpkbipz9xb89ug0
 ZCPq+m/R5iQbIQ==;
Message-Instance: m=1; h=sha256: Yfz3v9VDIajdRZA/6IYD9KPO2tI4dFadThLbsUR6dAI=:
 KgWnxUNiqSkBz8pqpfNtbcYsH5tpkjE1ah7jFeysQqQ=, sha512:
 JVoP9tD2XtB0nyY0N3yA0uO6VIOh+oWj5cxbvlchGmS/Fe/rRLU3nJeJWkZM3Et3r6H0S6Fh1ir3y+FY/I7+/A==:
 7kTTWrBY9ACHY0+5aNNNNVt2P1EWtwo1MoUryFw097T+4Npr7xY3N+Y6GqYMy1Uerhkc5dSH9HjHfLA93zn4rg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1796127413; x=1796732213; i=georgmueller@gmx.net;
 bh=Z6u0v7QtlfJvKgGWzZHfNfZNCEJfpiLrx4kbwMaoRMs=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=fE+8TdaCZjAmCXnePgQ4Bb+VtwsdWMPfTPe8nk5j2cqcIgoOSLzkNb8MwLV/b/ly
 gEh8dxphhh9jjk80KCUJEZclIxhLiUgTGcdHxgWgQ8vJBoSb4s1qUtg8gBPbg8TOo
 TyHM1AXOb4knQWn3N5p0zmcYuTLP4zKKL6kMBXRAqKC40Z94lORaTqUu3lc3piY1b
 tyfI2+SxRsSvoRD9I+gR3J7i/8yQBNmU6qfAI/kf9RsAPE/R39Ow1v91o7zYq/COb
 1XrBVz0kuUCTrus6i1nhNuz70cVXyrP0dBuHZEwsuh0nIFRDs9rJC9S2PgSpjJPvv
 WGcwuO/pRwNx5ONZxg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MvK4Z-1yPN120wr3-015kJg; Tue, 01
 Dec 2026 13:16:53 +0100
From: =?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>
To: Thomas Monjalon <thomas@monjalon.net>,
 Vladimir Medvedkin <vladimir.medvedkin@intel.com>,
 Jingjing Wu <jingjing.wu@intel.com>
Cc: dev@dpdk.org, =?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
 stable@dpdk.org, Bruce Richardson <bruce.richardson@intel.com>
Subject: [PATCH v2] net/iavf: fix max Rx frame size to respect PF limit
Date: Tue,  1 Dec 2026 13:16:31 +0100
Message-ID: <20261201121632.319219-1-georgmueller@gmx.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126170503.1365081-1-georgmueller@gmx.net>
References: <20261126170503.1365081-1-georgmueller@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:eBEtLFGP9tXegcamyTpX9X+OT8l03D2OVwpUdUnVXXkxPlU5LK5
 DaiAGcIDCvag2VBZ3yjpm8c7/z9BdKMsoeT0a37tbKuz1tCDjacVMyFfzxd8nhVhE9VUtqO
 Ta3ECgS5/3iZnjvdE9f+2l4jjPuR07Kw8TGVIjAb9FSYCxkrVp0gbpxh5JmTCd7FrWeA5ya
 cM08OD1jWyaBGFiBcjLEQ==
UI-OutboundReport: notjunk:1;M01:P0:RSTQzIXWiK8=;PfExumkre6tEYGd0eqGJWhhE0+N
 d/Hj34nL34At61B9t1Q6MwYP3ETKGcg2aq7B8qVYZZXTafiUtNflVKFEXs3Do/pnrQvHBIl2D
 WaF1m98oFrgovv2jsmDYii/vyXElgPAQHeznj/ckAwrBl4/um77RT06/lEybWZcPtz5q/1AXj
 dj4LqrAjZAPr1qHrkPgnIEOm//AN8Oae3QsvRoV4lVY1kO9dtzGXzrWdLA7qywFbGA8wqynko
 foT+3v6L8FEpmtfrrQ6Vd3vUR3wABOPpCqX6FkNA4VkHpYnqv0BXhavo+2v8Lu1dEn+4UN4Sf
 gEagzXPMVNhD6Vbm+mmKTe6MJbMMZtHDst+WAdn7oTcvBz/DyLOTB2RqS3cDCPop22pN50SBM
 uNbLU+VmPb+qiAa/cSrpnJEs9oXNIhGlorkvvxBaAJE/6Ed4nmhZ0hA/TDoMUsSvizloA1Kfz
 u10VzwYsVOJl88Ono0AIGTk7m/4nZfDQuIdm3uWMz65mnmgVzF8biWajQI9qK1GdwiusN2Tjl
 ZWmkIjfLz5/Y8e6gJwK0eT0RHa8hPITvojMbMGnmlnpZAL6f9tN2yPFKKEaDy9R1ZVRbMnE7o
 ozccX0bvT2PN24ws8+LFblmX0iZ7Bg5PH5tE8Jx6hhYKtadWuja3WBcqAhWj4s4HtMxUrnNYg
 B88MUW81aiD/e77xnXYunvFGbOYToaQSweGKSRG+5uTBiVoe/HLbvLhQuuY9Y96hA7lxtK8QC
 H+CmCqZoGC5CGXnPb6Ua3ECvrmaYsfFjdRKTzAYnivMP2pGXeLz5UJHIO11MzcXL79e7PuU17
 gIJY9n7awtR39hr9jlS0tXwejL6jUBLuzpHeBIwL+KcbN2eomc0sC8gR/u71Tse3lxDwN3Jlw
 3yPC5uzHXiD75xmFBEmlSWkyxHPBdRs5skQQgIwldzn35HYwOwqFCS6KOXq5CElkinCuaSDYr
 Pjj7kwD6wo5KPkvXZ2cgvauDt2o92IO5ljBSeDKHTSHe5I0IEuexLGl24dnqbAixcSgb3J3tQ
 T2TPghzw7F6qWXSqgK0UKp9JgjvtCV2zaic1UTmAEFVBJFsEL7zmL6jbE3YwqSuXYs+YpKC+R
 wyi786RfHfh9jRTSkYgmBCXZrJhXRbrq96d8RSjqhssYL2rfAEqYs9OsT6pN9lrNq7YZ8yT7s
 3Yh0aWrY25g97V5nSvh/eGTNkHnZEamUJzN4BxOzC+g69v//r3Lwfj+VSwZHfXIZI+ZOWEvsJ
 XTFngynW3UwxjHU6Ft3GNdLqI/KxoBqB5SipBfgFtKJKsz/0PZbRsI49/XwpwKS4dD6ahdYgU
 ZZ8RmpJ4esbhx/5yp9eTuh8Nh/ih4mOo2r9tyKbSavFFZDAqJFdU0OoInvFfEBLOvB4DYMmjh
 IzPa9jOcTMCNIOd1sMo2tJvhOSYcQJJSfrPzdDK2w/anKRa7487DuWE3sygHB6yD5kN9JVRwu
 ZwDSzlmxEXWxtuzhldr+rhSEt4JrMkXycERs1cfe7T8P9iPF5SJ6stoWJGo58QYpeyhjv9ioo
 NzQs5Kr4samoF6MYn9HdDJ/n9Fb7Hlw04Q4KrBnluSo7z7OFOc/AlB19WKSz/YGaA7kpO9V/G
 4skt8DI11n1E47BFfEJTBvrY1JUGcUH6eKLVeUmbPcaX5Czrl8gvvVsFR/hBOwDjcVJCIRft1
 v/ey0s5NblI+4YtUcvaIlkVxULo30ETkwlwZD0LRW2bhx+P+jA69uqAoIR+1abA7/h/BH2tmN
 OS62Tm/DzP8Snt1u7U60yr8X4ldRvIEjZpk7FlrdpeByUfl2Mm5PQdt+aCjsxBsXWHU8T1UZx
 awLSjme7jZNCEUCIqvCuND5J0zz33halvSlidOpRkE9W31A7VOEijfYzwXwhDDOxMKJnnb9NT
 rdoq7Z1qNdmpm//y3QzC/R5XTXc4j2hS8V7X/wlwkw5bmGTAiQvb4NiE0LIYbn65j1bJqCF6r
 BrzAwA3V1fgpigO5k9debTOWffZuEy8L7i50W+k288sZ090Qc1UAw/ybu/N73mljTe1KgwrjG
 lDrvCnzNiLHezuWqxCgJKeCSJq+XH5SbqmlFC7/m1yaOhwNkb0Fjl7k3Lp9wHRwnUUezgT1Ms
 OWp3WessRRcJREsh3mt/10XLYkYesqS6Tjg6yki2skxxZdC4eKVQHSdxFiB+GBpUbTqV7/CL0
 a2HClQNTXl3nzCatGTb4GSbLx5z4P/+EMTtB5PTNMYPKEiD+7QfsqKYhpOQsioMD7B+hFKIVC
 Flt+idU7+7zpsZuEp3iffFJZaxH+2gCtII+W9D1Jk69wiw/VttdNfAMGVsddjrr2mlcambD+g
 b9N1Q2AdnlkicojKbqfx/s6YUqHeYkSbyX4uj0b9hbdcZglaRHs1M/JVlqCyltTe4rK5yqyaS
 vE4cPR5stZ1NCmQXsUlrX5nGaaaRNFUvXw5tZN7X4d37hdAgn56EANz3HcSHxRP1WolM9yPlk
 X91kRKlfxDOsvm/y4s7Vg+rgb6uuqY4y1Kjb/nZLB9ErOLgL+euIIvw0T5ZgBqujNxW+mTAgp
 ycxyYLz07F56lwBfvJ1Ucnx5d4rTNdGLYg4DhgFNtZYbjn8tmqU3WOusrb9eHlzbr/kpVo3iK
 /Dq8llTSKTXymXcnLqWu8f7VqNGjkoavRliSB5sWWR7M7BNKitIhg9vyVD2wxC+JEHb0speq9
 h5uO6kG3dhs0T0LqAWQpQqgpyE54Tikjju2sSrIoHgjQL+96Zy/cqwSjmX4J4hK0ZgU8ApTsG
 tmUkVLvv2tAO+1O+C9YVwf+teR9HnvMEtJZUegfG7+ra8M+qYwQeKctwAeTJDsE66PnMQgTqV
 z9mQx+S69HwwDvqOEmnXeoJDAl2LXlDEZ09hApB4BGIaUwfKSq2vA+3KK04LeNbQf0Q7Nyc2r
 CUY/ApauA2UW2Hw1xt2mtIN4SBzu3IkD6NSsATIlmx+4KZRnry0iZYzQvdQgSBKaLgQuYkmxz
 Kq5teysm3S6s04XMvMcZwfZM92XYcQQ9xYBsuBU2VT4yZDCgK4TfmdJyxPLy/+UBSiu/vfZci
 zhSOtD0jD8Wu7GsNT//c0+tKQTQOktNAzU/ulbTDq5crtzzQ2HxmAd/UiBESJOwvWGGtU9KVM
 HnBRXYJjp+5Cbdo6QXS+Cde+sRpmsJPyM9jvF0Bm/fcjxxpQdLkGovnXej5MO5GJvNMdnMR0W
 S95hwovIigWDpJDF5JV4gir9BRb5Xb3wuNsVoH0Dy7g0jzTmfLfk9TSGwtW+Jn3BPSfQ+/0nB
 O/oVnycB6Sb9X5yANmM+Bn3orfnnf+j3DMJz7SJvuW0NvJ8w+ONNDIfptk7lx5NFu8D1Pj7Cb
 MDj5l4zh1G9MffP5tOMaEum7y8iEUco0ALinmSlffEzfheWKWN/R7uNWWAVM4bthI0F37CkVW
 3djFQx5hYf+nU7Wd3ot97squWhD8tcv5M79UG7EQvmuKRwfXPJl0wXWZs0ENDpIYVQjNPmZ7O
 9pMrElEO9KjT++QcNGG8R25P0/1a2zcjajOW8ZdoLbnxwnTuI4v7sKTAm0qmlV/jlj2dGAZII
 OasfTxILgEudiGSakMrQSuNLJzpmIPB4d7D0tjUc8+8KEZaF+Z8AIoXxsNgMgoNE4eeXIBJQT
 4Hzodql031LwMkNvbcBbZHlJ8C878aeRcRPCvjPYDciTaPPn9f3asdfOE56v+6THs10PMAhhX
 K/auywMoi5G5KWAEEQd+aGt1qRJ2M0yylqcoO8OLGuRshARa2Bz6/ha5Ly9hwEfzTsSKuH2AP
 i6GYuby1BkSTcV3u8EANg4a9k9gbUQ9xftPVDbv4zZYFAuJ9yJk7KFYsBz/Q1K49NAsa+ZDXu
 vaSkapPZn4NS1x+TYoCKx0UVPnSr+n16dj7nA067Ed9jJj6hHBN2V9WGjJz66zRgba4ZPGzcR
 75ovuOAZ8iZ4+GdUm6N/hHKNDlJooi4VM9hPV2Owt9hyb0BP2/pjhgJLsqsPsLx8uSji8OFkJ
 zQf3WDZSk9IAuKxGNxdX+fbW2ksrc4TdcnIRP1s+zZA7pnllwDnMj6Rz8yeyLci+PnsfMxmK1
 YDv9mAOZBM0xQRacBSlpWHEyn7AjycUINgVeudWsPt9Gnt5zqTRCbl32tykdLNpVTBfe5co1l
 4l/frSkdpcBvEcsQ9tlcr0WTiXYf9gP8j1wniGf/xgzPBqQxD4RrsjhdvgVh15piHbbDkrYsP
 tb89s3iqqUN31AH7LRasgWOmNLY3saN+fL7qSobYcK979Dtjk7tSIYk6UaokPQvFRudxKgEIn
 7TIDkbPVTYFdqeiQopRUhr0i67zLj3J42+IOCZJ27peebbuZNNBotiK7MsFxZq2Al1gQQ9RHX
 yZBEsEwluJxDNiHMN2XkyrKBIit+uDVx3XR6JXE2BL1EoMN3jR/nfeT1TUsSXBFp8sKEBrgS3
 oOFjxd+I1WVcJXE7nMPieyt5hr6I4sJ2KurUiu/ZoSe1LVqtxGzb+TE+k4++4H/2KpiXVb5Yy
 kfMO+Ud15wgWIU/SSkPDvjKFQJJMHCTlipCW/dN8PljxYNQWPUT+EXPwCwsGmK7oj47Ymky4q
 xyX2kvntkMWPhrDEdq83ipvQjOhenAlSK9lawGGJ0wqbTovDK31es9RsEdtgHgXHQGGV9fQzZ
 Ruoa3IzQ69aGY4uCZKvw9DPwTfIw+sDPWvhYAkSEF3KSIQMDS1P9D+ITVZGGqrs294B4tUFkA
 WmgxJxGLWjdtSiSmwWBGSpmW4vKDmGQvf5p+t5ERjcJkaAyCAoAjy8gEBZqpV86UW+hYd96kx
 Q+CEhHkfDXRhylEsFtaMtDwiIfKGhn9OkqKSkizkUBfgAcmMKZazURgEr255GBMYA9StLAxoC
 MAud5jxbAdN2/R/tAsRVELNxc4k6DEb/ogJm9a4QZtrY5YIR4cV8GFwMH2G4Lgg3sDYtUDzgL
 WvzpN2T7z/84M/Jz5/Cv7+/0USW91jpnNpzX6Ublm97q9KApF86rM2VtawJh3mo1BAV6OO5fd
 lx8LkCxFVYM/Sc8Q1MX5xKfBeOUdr2hBYjwF8T6LjRrxtzdSbYh/P79fV9/IyOyCbH3SlyTKy
 A2X/31GAjjcfIKt45MybCzK6m2fIIeHQ6QqRcAKTD6VS63sEnu7VxKfMRMnGeHP1u3xF+qgSz
 f300Ib827pUfWtI0RTXE3TZ4ClLlnODvFl/zxiV0KNzTvmFU1ixTDo2FlkY3DaIqLI+KsPSke
 QF4F/xz6sOZy+F+8a3d5yqfkIka6SVXKIT3jTpXFs0qTIqozOne3cPspIDKAImQtT60O+Ih+Z
 ewctvXlV4TrHphhoQMTEpVE99KDQ99/OsAxCj+SZVtsqx+91rhRVwoE6h5ushgOPnZII1z6fA
 eND/NGpUVob4r979Uo2epiJTrnydO+cG1Ht3JwDoeUEA5XL/qml8FymgWLUruegiyTNWA/omJ
 k5VTPMqnrHDUmLCDVpmg5bk+T3iQ+AP5/bxI0ROAq9ucmDAml7MYDL74pmlf5xp3OcY5nkJTg
 fCJaq/hy4DnUbIDl3OmOCW/gmH7nM+PJL71vhTupSKInySnjKHRoycx1AY30dp5rabSCW9B3N
 RTBa5CZr6WjJ/8g3aNyErxYUPxtZT7oCXJDqMnUPa+fxPs9pWw/nHBn8BlPYw4evDrOvv5SPU
 hfEBEQs6K7vqurnXkOQWQL8dMQZFVheIReDGR/1wKnE04vK3BR4N/YhWyopbdiml7/uHViYXg
 S/87P2JygTTxAP5mVIAxMe9K2u/aJIJMVCUXj78BVcbnjomsLXNfH4eh1PGs1Jdb62W2kKa7Q
 eif4rRKxoJcAuPEq1zyHSil8SsgwodV8ChbWr/1gVmVl1F/2lmUvM3CAP0MAXq9TAIG+tEbJG
 bIngAr/aV4gT2pEIE2q5mN38phRpg+a4BRxV/6jhPm7j8BHRUN0bxPXZyHH6vYfMB4IMKmBAk
 mIR8u1matWgdsysg8pbfrLCeaxblX3XcreIMzK7RmK6RfEhyDyyiY8m5Cy1JdH6cR4HwSiou/
 yM8hY7gWhgeOQZ/RR8wjTbEUDnCudcMBEGqv4QVyjleCDZ+cXYDtEQb2L8Fx11NvrkMsh3Qjq
 usUrVH/p0P4tw8hDdGPLd1cp529sKwgdcB13IW6yKkC+Ls82DO8oVVuewqmYVxxdHU/E/D/6d
 Zn6KgUyqw2RIhN55H/U6F+FXLlpQqRoVGMzgCT/17b1EQe2uuzTSIeKyWkWPtxaegtIOXvJxt
 07qpfmDe2Q8/5jeo3Gy8ihFmkQRlLhVLOEZJzbGT4W2uyANzbAg+f/e8XMzsMtOgB4OEzprFT
 1Kf359CrKhpAFcGfSpghW/JIbhZhdVSW1+PocNL2XLp0RSbQdGWSqZ59E6etX+o8LXQ3MLs5G
 OZ59ICJ09Dkx7LuZ+xYlbsW2hYpC8m4XQxIFzUsUjWQN/DRPQjl/TiK9gSPJ29ivYH0zNRtV/
 fwOtV9m4szPaUwBQKFYCykkOQfmsb1ngZNmrtV1Zo2MixrF1rDIS7k+tdg3i14UVTo/WTzMvR
 //4wWSAwCt9xU3EuyiMX1shYHfBZSbn08IB712kenxb97k+msmS8uobucEt43Z45GipqqWoHb
 Pki1g9S80eyl+sjdHIk36Gwws0+WHSrR79iBSAvM2kS76ZBQSk7ZzJK7BHdLfiRO6FQqJs/qw
 KkGGhFmAlcmoLTJg7a3O8UOW1TsDkScN47UC0yIluKaMI5LevpIWmnQBGQ/41MZqXIrQ3PsN8
 23/tSxy2fUYy44QohU12NgtC0QDBwS769n1ASlfEZdS6tAjys0S6qpw58zHbHr/vLrW5EXWoQ
 DfjCmbiiHKhRngHJe44qGgwbXdY+zA80BLQwGpT/lEZR07vCFnqyNDQD1a+wAXo++1q9jy4if
 Wt2avFoGwexNwjnjYy9N67GXrJKvdLkc4nMn0kMvxpG0JPQgxU0Ce4i51LBzs0m0WORSrZuZI
 Sx+q39bhKVxCwMSMggefhkv5oqHnT4eK6nI55Z7cUh5U0HZYLlVxkpxAnaghWXu24Q97ZM/AK
 oQzyijC5Fk7SHMhbHkbN70wn+CUpUfoD+xeBytnX3//NUWCAuiuUV76n15LfFpPLGjuD0ZraH
 XlF/HY4m6WVrHQ63lep8sT6A9HnVg4Z0pvkt0ns9Yt3y7nQShkgd1ZHq8NBkH1d2tll4VO6S7
 yHzDJY0TZp0obfotmBu0Zr4g4IKtfDAmsvN3xfmU7Ph3kOY39LB/obvZ/RgEmuKZTaGYyJ0/Q
 5lsbqEKANKMF3uYIlkObjlY3dVKz2tYZC+g363sR/1STMZlLlfSvdesZz2ZtghQOn7nj9wAxp
 7y/ZHCKRftOQX6LL1p+L1DAJ5lJECC63hhUlRZ/pYwOMqp+SGW/ndCqgIi90r0UXjg8=
X-Mailman-Approved-At: Fri, 04 Dec 2026 15:47:46 +0100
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

Linux PFs report the max frame size of the VF in max_mtu of the VF
resources, minus 4 bytes for a port VLAN, and reject
VIRTCHNL_OP_CONFIG_VSI_QUEUES with a larger max_pkt_size. The driver
always reported 9728 bytes as max Rx packet length instead. With a port
VLAN on an ice PF and an MTU of 9702, starting the port failed with
"Failed to execute command VIRTCHNL_OP_CONFIG_VSI_QUEUES".

Report the PF limit as max_rx_pktlen, so ethdev rejects a larger MTU
at configuration time, and use it for the Rx queue check. Fall back to
9728 if the PF reports 0 or a value out of range.

Fixes: 69dd4c3d0898 ("net/avf: enable queue and device")
Cc: stable@dpdk.org

Suggested-by: Bruce Richardson <bruce.richardson@intel.com>
Signed-off-by: Georg M=C3=BCller <georgmueller@gmx.net>
=2D--
v2:
* report the PF limit as max_rx_pktlen, so that ethdev rejects a larger
  MTU at configuration time, instead of silently clamping max_pkt_len
  at port start (suggested by Bruce Richardson)
* add .mailmap entry
=20
Tested with a VF in a port VLAN on an Intel E810-C (ice PF).

 .mailmap                             |  1 +
 drivers/net/intel/iavf/iavf_ethdev.c | 25 ++++++++++++++++++++++---
 2 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/.mailmap b/.mailmap
index a0096fb97a..09015b13d3 100644
=2D-- a/.mailmap
+++ b/.mailmap
@@ -546,6 +546,7 @@ Gena Tertychnyi <genter@microsoft.com>
 Geoff Thorpe <geoff.thorpe@nxp.com>
 Geoffrey Le Gourri=C3=A9rec <geoffrey.le_gourrierec@6wind.com>
 Geoffrey Lv <geoffrey.lv@gmail.com>
+Georg M=C3=BCller <georgmueller@gmx.net>
 Georg Sauthoff <mail@gms.tf>
 George Prekas <prekageo@amazon.com>
 George Wilkie <george.wilkie@intl.att.com> <gwilkie@brocade.com>
diff --git a/drivers/net/intel/iavf/iavf_ethdev.c b/drivers/net/intel/iavf=
/iavf_ethdev.c
index 10069feae2..84e9b0ae10 100644
=2D-- a/drivers/net/intel/iavf/iavf_ethdev.c
+++ b/drivers/net/intel/iavf/iavf_ethdev.c
@@ -779,10 +779,29 @@ iavf_dev_configure(struct rte_eth_dev *dev)
 	return 0;
 }
=20
+/*
+ * The PF reports the max frame size of the VF in max_mtu,
+ * reduced by the VLAN tag if a port VLAN is set.
+ * A value of 0 or out of range means the PF does not report a limit.
+ */
+static uint32_t
+iavf_get_max_frame_size(struct iavf_info *vf)
+{
+	uint32_t max_frame_size =3D vf->vf_res->max_mtu;
+
+	if (max_frame_size < RTE_ETHER_MIN_MTU + IAVF_ETH_OVERHEAD ||
+	    max_frame_size > IAVF_FRAME_SIZE_MAX)
+		return IAVF_FRAME_SIZE_MAX;
+
+	return max_frame_size;
+}
+
 static int
 iavf_init_rxq(struct rte_eth_dev *dev, struct ci_rx_queue *rxq)
 {
 	struct iavf_hw *hw =3D IAVF_DEV_PRIVATE_TO_HW(dev->data->dev_private);
+	struct iavf_info *vf =3D IAVF_DEV_PRIVATE_TO_VF(dev->data->dev_private);
+	uint32_t max_frame_size =3D iavf_get_max_frame_size(vf);
 	struct rte_eth_dev_data *dev_data =3D dev->data;
 	uint16_t buf_size, max_pkt_len;
 	uint32_t frame_size =3D dev->data->mtu + IAVF_ETH_OVERHEAD;
@@ -797,11 +816,11 @@ iavf_init_rxq(struct rte_eth_dev *dev, struct ci_rx_=
queue *rxq)
=20
 	/* Check if maximum packet length is set correctly.  */
 	if (max_pkt_len <=3D RTE_ETHER_MIN_LEN ||
-	    max_pkt_len > IAVF_FRAME_SIZE_MAX) {
+	    max_pkt_len > max_frame_size) {
 		PMD_DRV_LOG(ERR, "maximum packet length must be "
 			    "larger than %u and smaller than %u",
 			    (uint32_t)IAVF_ETH_MAX_LEN,
-			    (uint32_t)IAVF_FRAME_SIZE_MAX);
+			    max_frame_size);
 		return -EINVAL;
 	}
=20
@@ -1193,7 +1212,7 @@ iavf_dev_info_get(struct rte_eth_dev *dev, struct rt=
e_eth_dev_info *dev_info)
 	dev_info->max_rx_queues =3D max_queue_pairs;
 	dev_info->max_tx_queues =3D max_queue_pairs;
 	dev_info->min_rx_bufsize =3D IAVF_BUF_SIZE_MIN;
-	dev_info->max_rx_pktlen =3D IAVF_FRAME_SIZE_MAX;
+	dev_info->max_rx_pktlen =3D iavf_get_max_frame_size(vf);
 	dev_info->max_mtu =3D dev_info->max_rx_pktlen - IAVF_ETH_OVERHEAD;
 	dev_info->min_mtu =3D RTE_ETHER_MIN_MTU;
 	dev_info->hash_key_size =3D vf->vf_res->rss_key_size;
=2D-=20
2.56.1

