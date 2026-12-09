Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9D3606A32D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 12:08:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=monjalon.net header.i=@monjalon.net header.a=rsa-sha256 header.s=fm1 header.b=sVwSG5LS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=M4zTxoF4
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id EADD440276;
	Wed,  9 Dec 2026 13:08:49 +0100 (CET)
Received: from fhigh-a2-smtp.messagingengine.com
 (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
 by mails.dpdk.org (Postfix) with ESMTPS id 3B0534026D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 13:08:49 +0100 (CET)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 4E2A31400109
 for <dev@dpdk.org>; Wed,  9 Dec 2026 07:08:48 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 07:08:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=monjalon.net; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm1; t=1796818128;
 x=1796904528; bh=1NuAL3LjwtQ9zZVKyxKb4jmDkGQmUjRgsQpgwTdVUWY=; b=
 sVwSG5LSaWAAWtrkaADDuCVuOcgitPCG6K40ZoHAi5Apy9a92DXctL3JINqiu5NV
 X+K0uN6dDF2fFLunA2NAYsbSlVToPK+fJB1eUnDwvvC51Nz1NXo4tLAKfIOteomL
 k5aGyjEZPFVM68lgOJ8RhzdGnmBkrOdbmesXUwkxcZV0wBcmHJ6DhWV1O1h7KrbO
 5jTct1+11EEGlFrPyntlzu3jIZzAhDVUd9z5zvTavdMQJE9Tsa90Rn5MJi7z+XRD
 VkecvGeB4Md7Z5XWYZhhR5im+lemqj4oIrojrYLbKXDb/M6c53+kCShPDpdeNIoD
 rHW7QdPewwVf/lIdwgeaxQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796818128; x=
 1796904528; bh=1NuAL3LjwtQ9zZVKyxKb4jmDkGQmUjRgsQpgwTdVUWY=; b=M
 4zTxoF4cpgeVsdgxHn2lKK2zjo/wy1ZVHRHVvuIL0wfIbVS0jzn4iRIlJZNl2xZa
 GSCgLSNk8Os2f1PigoL04SLCr7Q9yGgchJruQTBj/lPCSeVgafeo55LwasWNOIv8
 fZqQchIFrsl/20XccyuktfsFR5pfFJYgt92wRLE3rHaWguzf5GvRfNWu53WJgv/d
 /8urvLctSXRAYW+2DGJld77b9TxnDuqYYze/6EMgaa2Y+bVq0OZYsVBTIb8+LLva
 uhR7/maC6K5aX0/t5yLxy+3cxwCZrSwweKpDiuyiWGwfNlDMnahJBzrBzWEHN15z
 8sr0IfXwv5gmu1MDpeDsQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=monjalon.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796818128; d=monjalon.net;
 mf=PHRob21hc0Btb25qYWxvbi5uZXQ+; rt=PGRldkBkcGRrLm9yZz4=;
 s=fm1:rsa-sha256:s6YK7WZ6d57P0xmqOXcQTsU4JNjjyxbDBFoy+HHoXKgeD9l
 0YaxYPsTvf5fSofVKYxvOpCb9n5oNQJr1ZNIELRGSVnHxCdhFWRbQWmlampjEOu/
 2v0QLBvH4m8K11t9VB5JTBxZKXQqmwTESCLEZH9GHcze8bqdcBC+JSfBkANlIKeI
 BRPPlJ6xOcpMXZoBweBjx9G6gQQVU7InfYe28YdSk9awdrSqQyW82r8D6YSH34UJ
 NCoCu+EhmhPohVp9Rzwv67XM6KnkyKlxr4isVMHb55cNz8YFzrUUynN5+imgy8jk
 aQgHwETYt9QS9Jg3zcDQklteiDQBNXULs+UHuUA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:x04Y2rSAR0TF68pPmtrQtqwIdj56voo2KUW3KyACVPs=:oYQQeRCzIegy7d/hT1lTxJmW5GcdF/CfCpkI5ht4eO4=;
X-ME-Sender: <xms:z0QZa6rl3Uesu1GizSXO_PflF6qilGBWSqu_SQwc7E-C9tvRBdCyoA>
 <xme:z0QZawYJVAPNfQTJvHSXdxUk3d921WWkVXIs_jitEo2lXIPs8F854Lmtx3mUVcTVT
 vHYKNZs2X5oKM3kUgEVDJ2JZt6fc77CNsI1-I6gX9HKUuuV0Q8C>
X-ME-Received: <xmr:z0QZayS3zNqtvXt-nOqlsEvsCsphsEzXdpkhFLcndMdwJNE4WYyUVJFIo-761tfzai61gohI8Bkx_N7AN8eE6d8>
X-ME-Proxy-Cause: dmFkZTFOFzEFTlpjyc3z4jaK+HLOYEdFGAxmgRjiOZC4bsqobSRuYdjduu9cnO6igHNSTj
 vJwl/rEFM5LPaUlixUOPRtcP3tl6y0YXIHpSFnh98ZctxHwjIABh2gYXWstAo2dTZp03aL
 /DtC7/HQjU7PR7tqprMgMR2EAQpwA1no7CHneC6Hc3K2PX5Tu+tG8iyEwEubLFLEhZVkKm
 vAdD6WBx6bkQ3S3w6RxfBMVCdUDSy2Fovzn1hZJQ5IKn0Eg4zevZZ/8UNUBxc7oADKXtDw
 IMgNqWM59CCSW/fSd7DMCelPwaZH8iZ0jOJ6uJkRObnWDA0HirvEURvvXw9jCY4VSvjpOP
 MPjFYRAryZfOmu0jTkyp3hK+cI5E74SvVTWsW45QaQyk0i/hKIFcxkeoSP54tL6HJ1Eu94
 XCOVN1/SfHhTH9MoHKQrc3E+jNF8buAQeSPSd/WSd4xzt9Y0h0OAdoNfwOUW+ChIzQ0Tl3
 UfgqnW0aoYZ6B+V9/FAev+TNhlTZQQKuQhp/JXBE0205Rka7VEGtRS7q88+L97yZKJKHsS
 kKE6q1XWFyPZr/8NQ243iBWOuICDNv1/esdcKwXdjkly4e073pMKz5FLlP154kxHSDP6Vz
 h6M4ZsO5NPfluV780XVOcAN/AjXJnOZO9NS2yeDve4aAXcl4LQyZr7myGMYQ
X-ME-Proxy: <xmx:z0QZa37TdS0NGzhBx9LQ-VVrty2r5vXNf9JIiZgq7cqnBo_yNjuwtw>
 <xmx:z0QZa3xKKeGFWBIdueuj48-R_galMEnlRhE6sqbkIbFy8HvLYdeXuQ>
 <xmx:z0QZa2Tf_oxIl16Ek8u_EB7UXUBE9jA3PDhm6TBvavaXGOqliUgthw>
 <xmx:z0QZa2UDUxv0TOKEwtSorpOY3Xg9lxpRAzShaNy3RVQu_uk8_hrOvg>
 <xmx:0EQZa7yLHPbx6FFAx9dWjgWeEIG5q7tqx0vta6BJpnp5UZcKusbpX9Wv>
Feedback-ID: i47234305:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 07:08:46 -0500 (EST)
From: Thomas Monjalon <thomas@monjalon.net>
To: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
Cc: dev@dpdk.org, Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/5] net/qcom_ethqos: add skeleton for new PMD
Date: Wed, 09 Dec 2026 13:08:45 +0100
Message-ID: <HrFHjFbiS1KQkguu8yHGMg@monjalon.net>
In-Reply-To: <20261208083238.1127320-2-pkiran@qti.qualcomm.com>
References: <20261208083238.1127320-1-pkiran@qti.qualcomm.com>
 <20261208083238.1127320-2-pkiran@qti.qualcomm.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

08/12/2026 09:32, Kiran Patchala:
> From: Kiran Patchala <kiran.patchala@oss.qualcomm.com>
> 
[...]
> Co-developed-by: Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
> Signed-off-by: Mohan Degalwade <mohan.degalwade@oss.qualcomm.com>
> Signed-off-by: Kiran Patchala <kiran.patchala@oss.qualcomm.com>

It's not clear what Co-developed-by means here.
In DPDK we add the tags in chronological order,
and use Signed-off-by only for those adding significant changes.
So you should probably start with the author's signoff,
followed by the co-developer one.
If you feel "Co-developed-by" is needed, I think it should appear last
or in replacement of the Signoff.

One more note: please register to the mailing-list,
it will avoid manual moderation of your messages.

Thank you


