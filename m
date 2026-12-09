Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01832606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 18:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sUtyE/+F
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id E864F402DF;
	Wed,  9 Dec 2026 19:15:45 +0100 (CET)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by mails.dpdk.org (Postfix) with ESMTPS id 386EA4028E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 19:15:45 +0100 (CET)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8c4cc85a315so828437b3a.0
 for <dev@dpdk.org>; Wed, 09 Dec 2026 10:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796840144;
 x=1797444944; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gp+THxah+Dat+8EI4dY+ySvKQWMg1uFSxZrvi5G/Yic=;
 b=sUtyE/+FsAILea2lAdcDatWXqRoOQ5QV4lsvstzqEOE2HgpXpN8JJealBnYbgwWB/2
 nR97Sr9OrZ4YCTXNGGR1/ZxjIY6pfpZ9ZvtClgAy+5YCXEz4wTJMvd0+MoSV5H+NG7cR
 warlVzoFnEZcegegFjvE3Hf9R4SrmVX6nl3iFB6CWyfFcDJxBR0iNinKYk73sSszLMvy
 Bf/EHMc3iIU70lOGWdmiWrASl6f5YUaG69UKjJyiNnVn2qp/6pmCOoAjRRZOv3uoGprI
 TszZ2/1ZCWjrj1PpxalyUU9fNf2mNkgieJwLUTFAUfvuc/cu6tvNNZ3lfloUBkE/Tke2
 4PTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840144; x=1797444944;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gp+THxah+Dat+8EI4dY+ySvKQWMg1uFSxZrvi5G/Yic=;
 b=l+lz3FCDo2oxktibor8Pz0CS5DGI3SamQijShPHh4ftt/QtcbHDlKwX9G6jJ4/6Ljz
 MKcoNefD5Q2vGkf55OPz8lzux5UYb06AQwJwT6iAZyzf5/o8JYswJXwaE5AKE3A5lYkh
 0hLEKpeeH4hQWiwlKkGgwLUjeriryLPV4RDYYyEzGkXiSBnUS5/q8PLHHAmYcBXhITZu
 DcsnI7OkL9YdmOtisrEXq3uq4pH/pca7F+RNLmEPP64jz2DWUW2ekfjctWt0RiuLZhwQ
 AK301qK8WFY6sQT485AZoS1BeuVSvaNQVoDcqgGZfwCoSD6CYjxf6QtlPjEI5cONIHpm
 r0Nw==
X-Gm-Message-State: AB4q+uFGlouw3FoTOir03J0WW/8JWrMi2Sbyan/xpltbpZa58SgBF5dB
 Z5M/r5X6f7030pLKujiqWklM9SzpYMDMoxx6VjW5T5kpqqqAFI6oTRe7yeS6qcKXaXfCJqqgtUk
 VHO7E
X-Gm-Gg: AZFdTZdWBrz81IlzXARim/p31gpoAwzPFFsrmydp+9EWGnJcVeDLP2N9KSdMudqoboP
 6TLzHuZ1ilSQ0Cqo4BAg/FZ/2aqV2m31S+PIuQWDX0K4lUZ0pfsMkIPJUtQ3VXlojilaTelwRmf
 4kMIZOgFJbVzrxt1V5y6FSDEBAkdOJ2wibLTQX8SquJOC1BQLKS/UoySsXGF6be8EVLyz7N065K
 zxNC50jds7lFkRaKC074kEP5YBuzuL1VpqtdNdkL3Mmd8d5O8ADa4k/BeTkFCfPojCKKBVANs0r
 /keMygBomg751+/A/ErwH+ofiY5VCCIZcyGTU8o6uvGWLZMNzU19GMpqAAdSS645Az0wDpx3Xtl
 1PNdkcTFxCUGJabyqBclbzguVsYhmBbgvRpjW/Ob4VEOldOHMNOGoWyhMuj0dl443wXlUrKjOlk
 P+3M0z4DydY+BTk9Jo8XQzPujzDenvCaTtWbS2LO+QH1xh+m7fjN1m8b4lDky2/zQcG34ut+kxK
 OJLbANrxqtsurD34pp1f3kJsC0Mj+1YSKUnk4CyVbiELlUA+CvKTX/18fePz54MIYnzHEaSMWLx
 XTrjnRWHgdWf7g+Wl4HwJAroO/eaiXF5D/YhwbKTDAF2zlWOSTdm57RkJcVP5VdZnUztXw==
X-Received: by 2002:a17:90b:5685:b0:3b4:a90:7f3b with SMTP id
 98e67ed59e1d1-3b86f4f96f6mr3929231a91.56.1796840143637; 
 Wed, 09 Dec 2026 10:15:43 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d211219sm329029a91.2.2026.12.09.10.15.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:15:43 -0800 (PST)
Date: Wed, 9 Dec 2026 09:41:20 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Scott Mitchell <scott.k.mitch1@gmail.com>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com
Subject: Re: [PATCH] net/af_packet: report Rx checksum status
Message-ID: <20261209094120.52f791f1@phoenix.local>
In-Reply-To: <20261209075039.26587-1-scott.k.mitch1@gmail.com>
References: <20261209075039.26587-1-scott.k.mitch1@gmail.com>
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

On Tue,  8 Dec 2026 23:50:39 -0800
Scott Mitchell <scott.k.mitch1@gmail.com> wrote:

> The kernel reports in tp_status whether a received packet's L4 checksum
> was verified by the NIC or kernel (TP_STATUS_CSUM_VALID), or is partial
> because the packet comes from the local stack (TP_STATUS_CSUMNOTREADY).
> When Rx UDP or TCP checksum offload is enabled, report these as
> RTE_MBUF_F_RX_L4_CKSUM_GOOD and RTE_MBUF_F_RX_L4_CKSUM_NONE.
> 
> Applications on veth, for example, then no longer see packets from the
> local stack as having bad checksums.
> 
> Signed-off-by: Scott Mitchell <scott.k.mitch1@gmail.com>
> ---

Since kernel doesn't do IP checksum offload, maybe the af_packet PMD
should offer IP checksum offload and do it in SW. The checksum itself
is trivial to compute, most of the work is managing the offload flags.
