Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF9E606A32F
	for <dpdk-dev@archiver.kernel.org>; Sat, 19 Dec 2026 12:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=monjalon.net header.i=@monjalon.net header.a=rsa-sha256 header.s=fm1 header.b=qsO7eTry;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wv+3Afr0
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6C2304002B;
	Sat, 19 Dec 2026 13:11:19 +0100 (CET)
Received: from fout-a4-smtp.messagingengine.com
 (fout-a4-smtp.messagingengine.com [103.168.172.147])
 by mails.dpdk.org (Postfix) with ESMTPS id 3EBC940024
 for <dev@dpdk.org>; Sat, 19 Dec 2026 13:11:17 +0100 (CET)
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
 by mailfout.phl.internal (Postfix) with ESMTP id 08A03EC0116
 for <dev@dpdk.org>; Sat, 19 Dec 2026 07:11:16 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-03.internal (MEProxy); Sat, 19 Dec 2026 07:11:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=monjalon.net; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1797682276;
 x=1797768676; bh=MImhIaUKzZQq0j5JvklJnEUkhGLmjetoELrwLeCQoHs=; b=
 qsO7eTryX/UXF7KBe1BhYxigRmhCZS9fKKyNdxkOv1RtdjxzwMoDxCmkOe22UJHi
 0lISDUNa5ab5p5yq6p0aB5WlIpnCt2xvt1uxBw5zS9v5X5S6phAUHsvy6I4jZe91
 qpLjwbL5F/T24UNRQBTos+U7nBhjCzlQpHJYQby/Q6lYtYff9qiPfm2PYrTPub2w
 WczOVDYfGuCOv6V1Vwx0lTsrwQvgYPk5YphbtrSfQvqZZgmPhGWB9zNPKs8EbGgg
 Ny4TWQtQzbG75+g5YelIiPmXefZK8DAnI/7F89wFSVNo51qnarrJMV2j7PglaQXw
 +ATa7FHlgf09e7IC7/QDLQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797682276; x=
 1797768676; bh=MImhIaUKzZQq0j5JvklJnEUkhGLmjetoELrwLeCQoHs=; b=w
 v+3Afr0LFXiKTzwQUFF3CDSFFhc3zyqMYzF6Oi8s8XPk2UepwKIFhwF9iOiE8gUz
 3Nmc8QSaifHsRZ+pI59gczm1HqMqiTa04vUkFZ34/q4rweTCcnI8KUqBsQj+oTeq
 3E5mPWmFRSlBi+eBvLTN3UhSa6MzUwoRrtcQiFB1b54kMdlsrMyZ+o7r/nvj21WZ
 SOCzNkxMRUv44IYMDIyqoKlPtCGXgbsWoA/n+rfPzs7pQiTWy5GBOZKDZffGwovX
 z8oRS5LmoT4akePfCQQapu2ibQ3YKuclMKG3hK/8aN+9nAJeFm+1JL07f5qPTP6R
 fhWuHjyqMGpntlbvOQN6w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=monjalon.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797682276; d=monjalon.net;
 mf=PHRob21hc0Btb25qYWxvbi5uZXQ+; rt=PGRldkBkcGRrLm9yZz4=;
 s=fm1:rsa-sha256:nbYVsHCibW85UjVS+BTCxeU2e5vk8rCLbLsP+I3ocKScWcy
 /zO76tY9aa+kU5EmXVFzFSnHGnnAbgc4OxRHHH8ZCgJXWZstld90c6Sfd/bfsNGw
 DN5FQ1H2yolSXtnxRRa0XSNy74iC5dEAMV23NrrvUJX4q/qygpLOc02gt08EE/CC
 dbDn/WAq0oqu3x4fGFF0JKkd+xYkKdBbh1NKvpS174gGo3b0Ed7D/u6CeI+dkgy5
 mHhv3/a68fgHuoxweeZ4UoRJNH4vXcgQvKKb9f/x2XjG0WLC3RLW5M1cvFlVNElF
 GjAxHIVdDYm24HDhomyOXcj66802YHrLLDoY9eg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:jKtnyREDWEQTddHTxslXMowMuL7oNwmw+6AvBmkmF8c=:MImhIaUKzZQq0j5JvklJnEUkhGLmjetoELrwLeCQoHs=;
X-ME-Sender: <xms:YnQma-8WgFkczcGj-VZ8lcD5uwnr1AZyrf7YSu09BoMpN94CMfCP5Q>
 <xme:YnQma4zdxeiS4WI5Fj44YPvQMegQkrUos1cRiJ-HrY8XXrF3QBOgjzUnQO0UfjN1i
 Y7ivK7EVjq1MhvM8JoVYC-MtqIPK95GB24DUsUC7oUz7R2_NgPKjvw>
X-ME-Received: <xmr:YnQmaz54NfqmVlJWhqwiFMuyc2-y3RiaEAgzeG6MD3OP-tqixRe3K-Lj565puiUbXBju1shmytOoWBf51Y4jpLo>
X-ME-Proxy-Cause: dmFkZTE8Uz63RSo6hDCTo3EAQLcXeVfNlEB7eiC6kkeJTCwn2Zg6+aikIwH8x3VPpkidbj
 EJnf9f1H4I+5MLocUTSwuBkCHE08FEUgqtyUbEHW2hi7NUzJL4FQxXxKni/iEwL50GA0mM
 4zUgpyO2VahdEA1CeMEl692PWOG5HyN7t3t0w755h5bwHdW4wOFxpEJvmkOnPicCoogm9+
 6zB2W/SeI/SeDV8W0BpkofVZuHJ5t6uArUAMViUx1jJIfo5UoDI36H/7bSGTCSjP2/JAsi
 rltOG5n0utwJQfIVgTAnUSodo57LwDMWr1nSWhqN+wPTCFxJpf8HLR3cjtJhTuI35CcOk1
 HNYebVCKKrEOg5sdfHZJiXYBEiZCrd2hEqo4AE2fq4ahHhKWBxHYa6ixpv+gOKzJjt4quj
 ObXo6BAvqXAVJ9wK90d3tYu2GFSzrGRmaP0TAz6ad9vbc0zRWxFk3bf8CPdy8SRQPrQqrF
 n85ahW1tvoi+/TrEAPLHGhFCGUGvIHQKov7ZzjofATtXAMlaVr+V66EvVQBeK6yOiJABr7
 nvFL91YAiDUHqCRgLTSUDdIL9JyI67HI1i4JAjV439KJjVBGWp01MZUqPlFSypHsiA8QGi
 TqIhTlWDNgMQsBx7wxCKiD7yjATNvmqg/1gvs1Ue03kom9k84+78adZmJmpw
X-ME-Proxy: <xmx:YnQma3_hXL7bGTRCLoiVGnrYVBXYjkpwvIrrTZyLFlVmie83ateMsQ>
 <xmx:YnQmawrbxBZpGSpq5FwHtR_hKjyKvCKjt243GkH_yUd7C1mjxrdi3A>
 <xmx:YnQmawpdvZwaZj8Lqm7nOk1_zhIwMPVP902DBwcfrklAScPAb2yNGw>
 <xmx:YnQma70nrneQTk9qg-XA4KqNi3_NTnH8Hdhdv1nUHHB6MC-NDBQXKA>
 <xmx:ZHQma4-5n7RvVhWvTC3b86LX9YY5U7ghWpXxUwZFmyQGbMMXG7odedv0>
Feedback-ID: i47234305:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 07:11:13 -0500 (EST)
From: Thomas Monjalon <thomas@monjalon.net>
To: Wenbo Cao <caowenbo@mucse.com>
Cc: dev@dpdk.org, Stephen Hemminger <stephen@networkplumber.org>,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com, caowenbo@mucse.com,
 Bruce Richardson <bruce.richardson@intel.com>
Subject: Re: [RFC 01/26] net/rnpgbe: add driver skeleton
Date: Sat, 19 Dec 2026 13:11:12 +0100
Message-ID: <i1kmF1zFRFOu96dQAwp0NA@monjalon.net>
In-Reply-To: <4B1D33747DC73270+20261219102129.927297-2-caowenbo@mucse.com>
References: <20261219102129.927297-1-caowenbo@mucse.com>
 <4B1D33747DC73270+20261219102129.927297-2-caowenbo@mucse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

19/12/2026 11:21, Wenbo Cao:
> +The rnpgbe ethdev PMD (``librte_net_rnpgbe``) provides support for Mucse
> +N210 and N500 Ethernet controllers. It is a separate driver from the
> +RNP PMD, which supports the Mucse N10 family.

Why do you need a separate driver?
Is it really different?
I'm asking because Intel was creating many drivers
and now they make effort to have a common codebase to ease maintenance...

Lesson learnt: avoid splitting your efforts.


