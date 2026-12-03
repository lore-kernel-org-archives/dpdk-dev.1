Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1378606A322
	for <dpdk-dev@archiver.kernel.org>; Thu,  3 Dec 2026 20:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BLfvDbrt
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id AA06B40687;
	Thu,  3 Dec 2026 21:26:04 +0100 (CET)
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com
 [209.85.215.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 6EF6340292
 for <dev@dpdk.org>; Thu,  3 Dec 2026 21:26:03 +0100 (CET)
Received: by mail-pg1-f179.google.com with SMTP id
 41be03b00d2f7-cdb684859cbso158065a12.1
 for <dev@dpdk.org>; Thu, 03 Dec 2026 12:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796329562;
 x=1796934362; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ovKI4T5Y75nDZ6tGUOzZAmgqqVKQvJeQJUlOqOILyxU=;
 b=BLfvDbrtqyFMgTlFE1JsFljTUTi5Kzul3oCY6Yvl+BXcM5FaxieolDtt6F5MeV9Rhb
 lucRMsubtJdJ/pSaeqpdQfYE4/qC6RRUWQsAbHc64eiYw43OAxDBynYGAJw8rLeFId6u
 z2mmwMrl+6Ulz0N9Ply2PzCzA5sUzkC7XTRuUiBAP/3saWViHaJRdxo8iDLjUlVuEvnm
 jDUwDCPRbwUPW31zCyjnPhNsD4lWC/raAz91+M7bJj0yEH1xdRcNX50SeN/uIK/aRiT8
 jX75XUVNcagbi2KpB32YPryDY/IstCs89jgjDnXgNhDQoHOdS6SLPR/RoplqSykahkXQ
 R/Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796329562; x=1796934362;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ovKI4T5Y75nDZ6tGUOzZAmgqqVKQvJeQJUlOqOILyxU=;
 b=OVcvjQAEnZDuMiAAJM0+3DnT39UC8s95ZrxW3QBNG2KPQuXiYmuqf9WylQIGmO8FbB
 lls+qLRU6/LuOR08Aj9mSQ3O3w62ls+vU0mhs4WpGH9+yLZQIjNy26rmoeChnmZ9KOMh
 SnxmKAQh6apfRYqg+dJ0j4nq78nFct3XkLSD1ubp4BQefCUS/6mwox47NP+zXL6IxhbQ
 VTyXILwnlcYXQcYMa8ebS174k9j9d2/Jlc2SMhSS39Liy4wp3JyaFYLLqfMRzsxP114+
 8Y0SAl944BRIhWvQl/N8P/qmHkQjDBuJR+s56Alu0ryRGV0aemLDPpivnjTl4RfHO8Wc
 wtSQ==
X-Gm-Message-State: APuU4Z+pvsnD7o8K/CX3KRgywaUABKioDrg/VKSO1dDtGFHYnug/CgNK
 I4l5oGWbYypLYbDdDEExkRt5qqaGqnJT3S8q3YL0r0SqMjGfbtgp+zQuqjEOIemZv0qa+GbaD1j
 EQm9I2sY=
X-Gm-Gg: AZFdTZc77OwWGPN2//VG8C4cpDvenHsZV4GBOuOneLtTaOAIQ5YJFu+esaIC2M+3B6F
 S6MZpy1mclN3XiumfLudx7RbVXWc+RzDLb7ujwa1lj9vFCNkohhPc/TOQXseV9gnF4bIlXOC353
 sFwmCVLuSTndLmcnDju/t1mo/4mxiKlzd23JJeF6bij0/oxqX0fYnNRlld9dVkNWpYSjqXqIPLs
 LkU5epZlcb1cw/Qs5bCnj+qlDQ3DvBJeDfEkWUpbGYkCPL0I30ayf841q/iwSMYNgOGDYPBxYEM
 HkcgaSL62pEMbTy/ur60OfXmSYL8KvXOoH6ZJDAOMojoGrsz7jUxOs4l7q0CK7n4ljLfIJvFzsH
 q+VG0Jh0r4NmRs7MAf0GXmkl8wQHgL55j/AFCoULUKaJV5G4GQJk3jErOYv4ugXvNyavKstbp2L
 kSZmRWUUdcpXis19TvDRo3KGoltPv7ZlNsOSYNirWDn3Mt8Qd79/cM1+0ciiwfRsE8FtDNW1yxN
 JmVk5HGQD6wl2rYy8E0tXsS1hbvpvGb7VxR8mHiZuGS4yR5gYDIreli0LZWQQpNu/kq196qXWoo
 mexKxkZ8DE7U7X/SMJ3/zKTkNbnFVdXTAYUC8YhTUbkvAMXtDR8SJY6ZhWAAYthwZcUVCA==
X-Received: by 2002:a05:6a20:734f:b0:3e2:6f90:b54c with SMTP id
 adf61e73a8af0-4014c350660mr51755663637.47.1796329561828; 
 Thu, 03 Dec 2026 12:26:01 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce12355f3f4sm69308a12.7.2026.12.03.12.26.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 12:26:01 -0800 (PST)
Date: Thu, 3 Dec 2026 12:25:59 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dimon Zhao <dimon.zhao@nebula-matrix.com>
Cc: dev@dpdk.org, stable@dpdk.org, Leon Yu <leon.yu@nebula-matrix.com>, Sam
 Chen <sam.chen@nebula-matrix.com>
Subject: Re: [PATCH v1 1/1] net/nbl: fix Tx VLAN fallback header overlap
Message-ID: <20261203122559.5928981d@phoenix.local>
In-Reply-To: <20261202025050.3738018-2-dimon.zhao@nebula-matrix.com>
References: <20261202025050.3738018-1-dimon.zhao@nebula-matrix.com>
 <20261202025050.3738018-2-dimon.zhao@nebula-matrix.com>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  2 Dec 2026 10:50:50 +0800
Dimon Zhao <dimon.zhao@nebula-matrix.com> wrote:

> The Tx fallback uses the extended header size as the slot stride.
> On Leonis this is 12 bytes, but the VLAN fallback writes a 30-byte
> header. A single-segment fallback packet consumes two descriptors,
> so consecutive headers start 24 bytes apart. The second header
> overwrites the first packet's EtherType and VLAN fields.
> 
> Use the reserved 32-byte NBL_TX_HEADER_LEN stride for both the
> software header pointer and the descriptor DMA address.
> 
> Fixes: 9d7757dce874 ("net/nbl: simulate VLAN offload")
> Cc: stable@dpdk.org
> Signed-off-by: Dimon Zhao <dimon.zhao@nebula-matrix.com>
> ---

Reviewed clean, applied to next-net
