Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B287A606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=monjalon.net header.i=@monjalon.net header.a=rsa-sha256 header.s=fm1 header.b=i6VItc9k;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dNDjSsAy
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 65C2340276;
	Wed,  9 Dec 2026 13:11:29 +0100 (CET)
Received: from fhigh-a2-smtp.messagingengine.com
 (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
 by mails.dpdk.org (Postfix) with ESMTPS id A3C174026D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 13:11:28 +0100 (CET)
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
 by mailfhigh.phl.internal (Postfix) with ESMTP id AF1421400036
 for <dev@dpdk.org>; Wed,  9 Dec 2026 07:11:27 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-10.internal (MEProxy); Wed, 09 Dec 2026 07:11:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=monjalon.net; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1796818287;
 x=1796904687; bh=DJBkzBs+GxuGi2j4qZ8TJ3Kv1VWN5G/Lxz9o/kraYR8=; b=
 i6VItc9kHZf0GjILJZhAJkOB6Haihwjo1kOy/AWucknudYFcNhgbZKE7ZjeT8E63
 af/q9FZWCfbDKmXuLAMgLhSM8AEsG0Msqav5Wzb5YdP/nIqWxxFPN1aSAlRAKsy0
 wipgH3hJLubZTOQdjHNFJQ6YKO13fyi13AcSj4xIQNbxWG76unzX2Wrsma4Ynx9d
 SytBIicxPkt+EwVv/dtuwbiFV6XkrAx2W28SLrTpURn5celw8AqH/y7WCXu8EVN1
 x9jXP8UmuvR6LsKcIXOxbxV/JS3JOnx2234AvRrn9KqxnWge953LK5xQ1hc9krfn
 V+bnEgwaYPY8ZXQYKZ8LUQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796818287; x=
 1796904687; bh=DJBkzBs+GxuGi2j4qZ8TJ3Kv1VWN5G/Lxz9o/kraYR8=; b=d
 NDjSsAy866FLGsqrX5jUhUl1tAFtFpWlL9fFJVPhTr6nbv6Ldkrjf//1VCtoqX/K
 or7ooyCuonZ5M/GRVboq4fTKUBGqchsB0aHpuaXmXGabfl7RYBh7ZzCAgVafKmlw
 fd7W3oyZ5zz/DLn4rWK2wh3WCAvsKgSh0a+5IkVBBm7W57QVfEuRNjEVMvrHs6VT
 A3Q4Uy7p2yF7lNBFl699TgzRZCs31hgft6fFmQs5MHrenAD/OSTupmwa8Mw78/0N
 y4zqey3u9dcjJjIIWaq5MLUQOzKCpfwV1zeHFSHEAatjFuJQL7mk3u4XaBnDa+DV
 99bRHI0httj2WPfRSdD9Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=monjalon.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796818287; d=monjalon.net;
 mf=PHRob21hc0Btb25qYWxvbi5uZXQ+; rt=PGRldkBkcGRrLm9yZz4=;
 s=fm1:rsa-sha256:u30yUqJ7WKwOt3NFhBgjfhmcAQisL31M/fVPRPJHNFa1FZj
 mzErdjogmZWgJmlwzWof1IbKI+I5e+mlK5XvJY3ujaUwEu0oBBgP2rlwgMBNJdud
 z9Uj9w9If+Xnh2kgxB/F+r+pw0I/Ym2xy7KQ66k6Q2FQXv330IUIpjg+irCbsy3I
 Ue2lhCkAbhsDyyFiNomCN+1qpwmJ7HDEWJt/y7Ci8kFtAoN+RU1tJwd9e5nQIkf1
 NgIg9v96L1cxRBzbPchrGPo+AxjZwwirxpNN3Ad3SeP7ETAOia6UaJIb8d5YeoEt
 B8z+fF7tmJO6NY/rLtqeIkWWP9iNvHlbYZe9sGw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:VnnIxfkqxqOIkL4lGUPWatnQ9VGCgiOAvnLELcJCmBo=:qIkdKTHslWL/Ztky8PStf6d5nRjHevxizwyeF0/xmpo=;
X-ME-Sender: <xms:b0UZa-nOBTz_ByNaNJsV85EbZxGDdVFQYH7qOkTlMN6lRvQIXrtwXA>
 <xme:b0UZa9ny9HtK7sNjQm1-OPCERv2MaLUbeVZdBdRWQhAiI1TgnN_NV_d85KLWspNKo
 j8OLAjSsFDxRt00RYWr0dRNKgaIoYMKhK2lvi-ZzIwpwITnNiRSfX8>
X-ME-Received: <xmr:b0UZa_vX51GNNI2QRfVAtCnfpRZqPH0jC8g2LgX-tOtzPKIzMvzwIcERvVpo0cMxG6FV1jSCBYJfiIfTQ86yn6k>
X-ME-Proxy-Cause: dmFkZTFOFzEFTlpjyc3z4jaK+HLOYEdFGAxmgRjiOZC4bsqobSRuYdjduu9cnO6igHNSTj
 vJwl/rEFM5LPaUlixUOPRtcP3tl6y0YXIHpSFnh98ZctxHwjIABh2gYXWstAo2dTZp03aL
 /DtC7/HQjU7PR7tqprMgMR2EAQpwA1no7CHneC6Hc3K2PX5Tu+tG8iyEwEubLFLEhZVkKm
 vAdD6WBx6bkQ3S3w6RxfBMVCdUDSy2Fovzn1hZJQ5IKn0Eg4zevZZ/8UNUBxc7oADKXtDw
 IMgNqWM59CCSW/fSd7DMCelPwaZH8iZ0jOJ6uJkRObnWDA0HirvEURvvXw9jCY4VSvjpnv
 kAk8n8tr29B9AiCt0yXs5Y29+gLC4603652vaAMMCVP0J8+sWtHOH01VuvkFzDMwAbHaB9
 k3ZaVsmiz11p+IvLPOdIedKoNhBNfF8T6y6wLAyG5zjRu/czWO15iO1ZEpCOKgkZNICc+z
 NtW49h8rT0FZFQTpStvOYENNRI0D/XbmuwwFEQ/i+nS3n1TkKE/85KNEBL1a2UVc2A+uwZ
 lK+2a6xE+HAOUMuIBQYndqL3/bO+m6lg/cG0xeofi7VXkY7nsQnP8JCi8EYoHrwmPS212O
 7Hg3lw/G6QQvEcK3Sh+pvfBePcSrJQGIqqOBf6fDdlkcn1oCJiJ0dKjN+fvg
X-ME-Proxy: <xmx:b0UZawn5t_vKACSPlXa0bcZVUhBqJAnz8m4ZG9lql8V2tdrAEFjUXg>
 <xmx:b0UZa6soMkcNd-RlXjPDMmLzB1UR7lcX-oZInZQPxR3aNsoc3V04vg>
 <xmx:b0UZa2ezt4teUtR628i9WeuW0mavTU3MK9bvpJdUSWMWORXZjBnpsQ>
 <xmx:b0UZa6z6Q6sU4IoTiGldhSKv5d0-AWuTYgUw3y5Qpv6mmF836PsRkA>
 <xmx:b0UZa8dSD4DoiTy2VUYH4fKX0g5w6FRp8Q9iS2RQzVn60PFsHSiUKVcj>
Feedback-ID: i47234305:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 07:11:26 -0500 (EST)
From: Thomas Monjalon <thomas@monjalon.net>
To: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
Cc: dev@dpdk.org, Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Subject: Re: [PATCH v2 5/5] doc: add qcom_ethqos driver guide
Date: Wed, 09 Dec 2026 13:11:24 +0100
Message-ID: <A9Mi-l-RQdKuHog2oiwAHQ@monjalon.net>
In-Reply-To: <20261208083238.1127320-6-pkiran@qti.qualcomm.com>
References: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
 <20261208083238.1127320-6-pkiran@qti.qualcomm.com>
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

08/12/2026 09:32, Kiran Patchala:
> From: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
> 
> Add the guide for the qcom_ethqos PMD and list it in the NIC drivers index.

In general we prefer doc being added atomically with the code referenced in the doc.
So most of it can be introduced with the driver skeleton,
and features documented with following commits.
This way it is easier to see which code implements what is described in the doc.


