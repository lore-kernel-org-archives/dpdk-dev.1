Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97DF606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 00:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ijFAqJi/
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4FCDD40168;
	Tue, 15 Dec 2026 01:39:33 +0100 (CET)
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com
 [209.85.215.171])
 by mails.dpdk.org (Postfix) with ESMTPS id 5B1F5400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 01:39:31 +0100 (CET)
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-ce1a8387e58so80768a12.0
 for <dev@dpdk.org>; Mon, 14 Dec 2026 16:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797295169;
 x=1797899969; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WprIb67Ny76tRxVGU1Cnm7u9fl+NmEAmjEMkYHZ/sg4=;
 b=ijFAqJi/sSpowrRxQceRixxgLwNP3GIdDtL5lkfVjVb/ZowPFrONg2syU9CDpNdBRl
 tu+6Nx3CLjhCGGe8UnFPfPaFuVORY6COkGYf0rmh/CvAMsyRkx3hXc9e0A26Y/Hr534n
 +lJZaFHiwAlNSO3dFIgU07oTN7DheSTFzR34P72Ejrmy4ViqHxtcaSqzvL5XcXHb7/f5
 5hX/lhwCEKwnPCBnsFLOKP3p74D+bCrsdAOfctkiPcVmuCnZdM+HMoB4fgQwvUB26cXp
 wmsh8k9+pX3H6baVYbIxMqdNr09bVup8xhgw3cXOX8Tl/W4BIvWsnWmNZ15HURcmmmtJ
 kwBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797295169; x=1797899969;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WprIb67Ny76tRxVGU1Cnm7u9fl+NmEAmjEMkYHZ/sg4=;
 b=cxHVqpECSs1DOOUvnzMIHD43/B3LqOyaRBawMY9FAHBC29jvv27qpDQcnQMX/rpBTH
 /iOBYYgu7nBOjEw+zWMkaohgE0lVHOWehYlmm8aEZAuGcm/aVHMjYNBfrkHq3w7bWITT
 ACha3Rmq1rMxXxJ0Uz4QN8i0WsFjiU9SJ0P4Kpayxc0oqsEWkQ8IMAcimdpZsmPLxtMO
 xyHkwxm0tWd/9ZS6vCe7/vd3yXneARbsyDzVEpXbirVRMNMoHZn/Zhrie8c/rNbUf62l
 5aU1w2Rcn99sZavu367Y0BV9z2mxEqPA77GC118nepGewWrxAjSK+icQdE08gkU7voiq
 YT/Q==
X-Gm-Message-State: AB4q+uH25Pob8nCE/qlfrf7Nf30CmbsvR2KxDw5vBFxtKIVKHlUqPIp2
 LQaa7Xlbz4XOZ+SPn2ZFC/wYEATBpYqungu1Y56m31wmdZIykz3ezm7cg9MflHLcoIg=
X-Gm-Gg: AZFdTZcocKHyUcaS2ubVUdd7bG7yvOMxO2yk98k9l7y4hLvqddY0osWOZTiHP1jxxge
 SrLxiAVXxTLECW2cHxEaGiWTKXTQoEGdqYmpk15l3xveanC3qAPas+zETS5dj0vl4oEkzg1IOIk
 T22ss48V1bCr7CAQtMV718qn+j9lZEhNZxZP+UyyE4qY5Co5ly7LVzXqFfx3lNkxt8nsTkYPw+J
 TPQ7W9WZ32V3VtVZePopq8af7M28dH1Z66owrXo7MrnVJJcT7AiPgw3oAaKaPenXU8As2ESByIw
 QdFikNs7YcA2kwpw9WxrDmHl7bV/QI1+hA33YFT5THNCCM+V8C9hmRFm0uWv29J9USG7x7eFqUQ
 HUXBDRzJyxMLHQTSTIwXTvVuteLdEcQkW/+yJV5H+CTfhVCxah5DEQwg1W3chzGWuB+og+VTvzt
 e2+KXMCOuoIuoBTsjeA4282pYFycI1iyuAaGD4q1k36Kwm2LHP4yXGfgMMp3yuhH4CKEwgU5TCn
 vCFC/biGgxxXkioxKTBx0d7aTEPmxwwuUiL+aJoAyY6zfdSyN45murneEwGzJpmIFjYULxo8KJr
 Yij3w4A0MCVMMjYwAaElmPFRdjta8igoJT79LLrL3FPXV31L4Pw2qseJmxxYq6Q0hSH8zBQ=
X-Received: by 2002:a17:90a:e7cc:b0:3b4:139d:33ba with SMTP id
 98e67ed59e1d1-3b931159efdmr759831a91.4.1797295169535; 
 Mon, 14 Dec 2026 16:39:29 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9352f1945sm148430a91.14.2026.12.14.16.39.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 16:39:29 -0800 (PST)
Date: Mon, 14 Dec 2026 16:39:26 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
Cc: dev@dpdk.org, longli@microsoft.com, weh@microsoft.com, stable@dpdk.org
Subject: Re: [PATCH] net/mana: fix null dereference on VF removal
Message-ID: <20261214163926.4c62764b@phoenix.local>
In-Reply-To: <20261214055653.33015-1-amiyaranjan.mohakud@gmail.com>
References: <20261214055653.33015-1-amiyaranjan.mohakud@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 11:26:53 +0530
Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com> wrote:

> When a MANA PCI device is removed (e.g. VF hotplug via net_netvsc),
> mana_pci_remove() frees the shared memzone and sets mana_shared_data
> to NULL. If a delayed callback such as hn_remove_delayed() fires
> after this point and calls rte_eth_dev_stop() -> mana_dev_stop() ->
> mana_mp_req_on_rxtx(), the function dereferences the now-NULL
> mana_shared_data pointer at the secondary_cnt check, causing a
> segfault.
> 
> Add a NULL guard on mana_shared_data before accessing secondary_cnt.
> 
> Fixes: 57aa3ec91ecf ("net/mana: fix multi-process tracking")
> Cc: stable@dpdk.org
> 
> Signed-off-by: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
> ---

The first one made it into mailing list and patchwork. Why send four times.
If you want revised version send as v2, v3, ...
