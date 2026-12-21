Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5173D606A31A
	for <dpdk-dev@archiver.kernel.org>; Mon, 21 Dec 2026 10:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=monjalon.net header.i=@monjalon.net header.a=rsa-sha256 header.s=fm1 header.b=XorkLWtV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QbC2SreN
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 73D154018B;
	Mon, 21 Dec 2026 11:52:39 +0100 (CET)
Received: from fhigh-a5-smtp.messagingengine.com
 (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
 by mails.dpdk.org (Postfix) with ESMTPS id 261DA40041
 for <dev@dpdk.org>; Mon, 21 Dec 2026 11:52:38 +0100 (CET)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 9926A1400487
 for <dev@dpdk.org>; Mon, 21 Dec 2026 05:52:36 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-05.internal (MEProxy); Mon, 21 Dec 2026 05:52:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=monjalon.net; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1797850356;
 x=1797936756; bh=vYwJg25oboepBReUPmK0gsZw7b/P8gLHo/uoNOAjlPQ=; b=
 XorkLWtVBGIETvPRl5RLq9hcu/rmvThr46wyNLJL5rxsSIrGP0T2VmmUS0idDaBr
 J6v1V+b6sFKJdUzVLqbmhdUD5/ntVvB1Ky9K+OuHqCP2lKF4b/NB86IeDVqq8qr1
 Wxjlxp5rQ0lPD/thCirDDnWYbKOHa2VOt568xv+uGLU2RE3UVyrC/nlLO3ef+/Vt
 4IIX16VPjgnSfWPhw38tbOLV6BSq1XcoUYnV4sYS4qbMkWSWVY0bNTsmDdYIDEiX
 N3XitrmN1Q6mtscX2swlaXzFCf+SC+AYKW0AuRwQ+5ZeSBkjIjFruRQABfLxeLEs
 8DUvWbutmaPvAOa8Ms5egw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797850356; x=
 1797936756; bh=vYwJg25oboepBReUPmK0gsZw7b/P8gLHo/uoNOAjlPQ=; b=Q
 bC2SreNZ/sYwZ6by4A+nRoNiO6zcv0KwQK11jyAYOCePhFAwJ1bqxWf2LEjKfab6
 K1qmi7poQsIzez1XrOzHhJOjXC/qkGYrhMNOVZTj61i7R4HrLnDt+uwo0nYBFMwE
 9smv2QeHP68p+bse7IMTrWwKmRfEEby2vlNeefO48yok06CeLVtSDMP4rN2PZnk8
 7M20H2D93z4qtAoEiYOLFhYH04EXVNomX2siPCCGYbYKz1woaOu9KI8hfhGJBrh/
 H4MsmJbdoZ7K0ATu0ZXnZGJt5s2lHc40ZHDxMWFBhZ7+C+yg2C4X+NmpPZLS/pSV
 U87xUU0PkBh7oSRPqnTZA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=monjalon.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797850356; d=monjalon.net;
 mf=PHRob21hc0Btb25qYWxvbi5uZXQ+; rt=PGRldkBkcGRrLm9yZz4=;
 s=fm1:rsa-sha256:lGuFKq4iXw3garRvsN6ojLranpEhL8aFuk7Ghglyj95+4gb
 p7kM9oWTznuYEs9gX5IpCNMzbBvsMdLLAzx++eILfie6O7U5wFNDJBk4YPYi61nQ
 2GrnIfzIKaXGOlbpq/t5m1PTNXLUTTBzcxfkHXvdkDCgwcmAQWCe2WZlryuNXZQG
 Q45YSosH8did1gyHKj4MxwT9i28sAJrVykIYsRegbzbmO/yH0vhVoMSyv7JuuqyB
 RYdRSDWXB3z6xY8/WUWnba7MMu4eJ7jmxsWHBSOVkiFPkxECkiYhwLMy/hM/1/Kp
 EgQHn5L+gvhjtaWU8znATTY9CH12+D21xWOKc7Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:lomxZRYm876ZhTli50Y8/7J4eZH8UH7zBx5kKIFee2w=:tE1xRy/YeAZXra2qLmhWCYNJz5V1vpR4Snpq19ZAyNI=;
X-ME-Sender: <xms:9AQpa2TNcstuoi2-hcGUYeaNACCifgFA29G6zWnTDbOLVdW1vZzBcw>
 <xme:9AQpa0ulldjdjbU14jyp0KA-TBB5pfxWZ_K7BAC6cXoXV71ID-NkvLatl1ThoLyGt
 TeVufJ59HB7tHGXXV2vOLptYAXiyiavy56TTTcadakAYd4Nr1RIfrc>
X-ME-Received: <xmr:9AQpa_YKlmuiEFTQpbt5VOVjoG_hLbHbgGSqq_MFUIq50EwiTFxZgosO7ZAggk1h1U-Oz_c9Ym28_ldvKnWf608>
X-ME-Proxy-Cause: dmFkZTGRoANPvvd6Nqu4/MQ5w39ubDywGTpyEtvMFt0PpsnrPpvcV1eb7dqhl19KCHV4+a
 SXHYj4g2JQpcjXPkqCF527ktKtnRT/XbfDdqLPdxJmDbA/OBu6hJgfOUZOzzZ0KXwiD8vV
 9ttB0G6USpowlOKjgCvYWesoG1Fix1NJoTKYl6MYxDj+SInyNL2QKgnFxPsBMK4m/AlAyQ
 uoJN4ZUEMyWfqEcXHh9nPVAaPuB5f/aEqq7oW6abVH+fU6gwXQuAGNjTzXmSnm1YeTtJPj
 yUVdp8KiZqBWLo9TlktO7JMBP49AaolN5s9TdGhDnX8A/KU7zAEVlfHOy4Cpmz/P6LbIhr
 yEa+X4J/au8pEgSNSPIM2DIVS3ebjGNmnRUd631DrVAitcaGEVW6TV0XB7PLsO0XmEPAtH
 bHw3JJd4c/F0hW5YACt4xQglanZEt28j3jIHRbGmyK81eZwqsrr2Pf12WztY7F9OOvWRVL
 2HZzXDUuWKy2QDHOjdsHDMM45773q1NYO8NKKCyS9ahZ/ez4syRPaiA/BjN1BxcjzIjePc
 Hpdc/RXTk4SWbhrYxLEPJQP697zhdK9i1zZcn9OR8ofnIOFNWokZHIhd1W28c6fsQ2KFeE
 R7Oyhwte9HYOLxnYjqdz8miePeHVxpBRxELAkl6PBp0n31hj+cHq//YdUCsQ
X-ME-Proxy: <xmx:9AQpayHw9AIJK163SSLvQVe8ORFcd7-RFnlcDC20CTz3pVEEYCmifg>
 <xmx:9AQpa7w-N5fKJtQX2s4I6DXVdPebAZhXFdD_vaUntRtBYyS6iE9gQw>
 <xmx:9AQpa8kNIMbja8brdNypYo7117iGZpWOyfLaV4xNHj9nPW7TnuwBWg>
 <xmx:9AQpa8lDypF5AX5uaYlHA7bwttnhX4v6nHYaIjL1ejVmUMaxtunnPA>
 <xmx:9AQpa47rJu5EvHcV9aye3Oq73K4LoioZiXBT_b7eWrMB5c9wh-6BHH7a>
Feedback-ID: i47234305:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 05:52:35 -0500 (EST)
From: Thomas Monjalon <thomas@monjalon.net>
To: Wenbo Cao <caowenbo@mucse.com>
Cc: Stephen Hemminger <stephen@networkplumber.org>, dev@dpdk.org,
 Anatoly Burakov <anatoly.burakov@intel.com>, yaojun@mucse.com,
 dong100@mucse.com
Subject: Re: [RFC 00/26] net/rnpgbe: add Mucse N210 and N500 PMD
Date: Mon, 21 Dec 2026 11:52:32 +0100
Message-ID: <gYKtQaJLQMO_Au9J0swo_g@monjalon.net>
In-Reply-To: <471ACFF84FC71E71+20261221024025.1868692-1-caowenbo@mucse.com>
References: <9DD8EFB94C1ED29D+20261219102129.927297-1-caowenbo@mucse.com>
 <20261219103358.2d2d93f4@phoenix.local>
 <471ACFF84FC71E71+20261221024025.1868692-1-caowenbo@mucse.com>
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

21/12/2026 03:40, Wenbo Cao:
> Hi Thomas, Stephen,
> 
> Thank you both for your feedback.
> 
> I agree that we should share common code between the two drivers to
> avoid duplication and reduce long-term maintenance effort.
> 
> N10 and N210/N500 are based on different hardware architectures. One of
> the main differences is how hardware resources are managed.
> 
> On N10, a single PCI physical function (PF) can manage up to four
> physical ports. Closing one port must not affect the other ports sharing
> the same PF. On N210/N500, each PF manages a single physical port and
> its associated resources.
> 
> The two architectures also differ in their MAC implementations, Rx/Tx
> descriptor formats and offload capabilities.
> 
> We propose organizing both drivers under a common Mucse directory,
> following a structure similar to drivers/net/intel:
> 
> drivers/net/mucse/
>     common/
>     rnp/
>     rnpgbe/
> 
> The common code would include firmware command and message definitions,
> mailbox protocol helpers, DMA register definitions, and shared RSS and
> VLAN configuration logic.
> 
> Where the hardware interfaces are identical, both PMDs would use the
> same implementation so that fixes and improvements can be maintained in
> one place.
> 
> Our preference is to retain two independent PMDs, net/rnp and
> net/rnpgbe, with separate resource management, MAC operations and Rx/Tx
> datapaths for each architecture.
> 
> Would this approach address your concerns?

It looks reasonnable.
Something even better would be to keep both PMDs in the same directory.
You can register different drivers from the same directory.
This way you simplify how code is shared.


