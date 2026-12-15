Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA29606A31D
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 14:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sUreHTwa
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 1E87340205;
	Tue, 15 Dec 2026 15:43:26 +0100 (CET)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by mails.dpdk.org (Postfix) with ESMTPS id D1584401C5
 for <dev@dpdk.org>; Tue, 15 Dec 2026 15:43:24 +0100 (CET)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso6717055ad.2
 for <dev@dpdk.org>; Tue, 15 Dec 2026 06:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797345803;
 x=1797950603; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PVBkSbiFuyE4vdgr+GvEWAU8uV4bNwCcFSTXfN+rZ+U=;
 b=sUreHTwaVKRGmD+7Xzc5VztgORRbrk/2CFeS2T4kTCgxvrKe9SyUTEIXI3cjuMlmis
 mDR3dmKdQxX16JA1pc6tlU6twpW/F3OBssXU1Bo8/8nNRr67tY1cRGTyMzdi3m2jihv5
 nyZKFMTdtvdOjCdbZZiyunP6gGB645AnUQKq2lnNkE5PT7Hagbfst0LnXQXJj+ZYXyYc
 bSxGo1e5gRY4V/iCPCOsPGo0NcRRcjsBu5jsrpI6sgo+sNm0aKrzqy2yMe6E/RD8Zwhh
 J3wB3Ir838yBt+LGSlHLkBeVJmYIYKyOfEiYT3H5fZjvJ0qa2b8XaKekHrc4WIW+4Hpa
 2mWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797345803; x=1797950603;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PVBkSbiFuyE4vdgr+GvEWAU8uV4bNwCcFSTXfN+rZ+U=;
 b=z6IXS7V1I6YjoDr5v2/x1zrZMxLYEbTPBBh3K76vN42mFoR8q8jdM1WCsvufjHI8Nd
 xgeMgurb3lPYXJJws4/wXX2ZbiZMnAwomWzLP+g0ofuiFmJv3ALyfbK1iSEb0Jlw3rZg
 ZrLCMfBTedzPHX6STpq2JNspqUmL3OTQiRb3pH9eOLoAIQ1lAcws2+yKHt2wrnIl61rp
 zBSVO1eOLCDviH1yR/iUe7ktbTHqm7qEaUT+R+no3Q62UjgTO6721UQCuiPMkPD5WOjg
 rQZf5PicrtpPDWcKoXTJiRCzDxGRF/ZEjBusT4xIInDOGICsBdtWpZMnxrhtFCWCODgz
 NC7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGfoShPofYK9yrm0BvdjiYAXdLm2epnBCcWPDvG8rMaLc1D+8LCkJcDmY06hU5Vq7bpRvY=@dpdk.org
X-Gm-Message-State: AB4q+uGTTr2mc9D86f5JonCtkhfiAdxspIKBjzwFI/wEUIA2PFc5gnNb
 YZeimbOGwA26Omn30TJTJn9vqsCw3bLEwYthyG+F5Tz54jc8+9tjfU7fS0VYZyeHm2E=
X-Gm-Gg: AZFdTZd1EWeoogSHJkeOx69fLy4gMU767aFEGX9u/p8kPGKO83CfzuQiEtiY9xzoiFI
 4cGCzYkEFEz+krVqyvYZNwK+XqlDS3CdpE9QaTqjL+m4Xs9pKd2dGWdbVneZeBjHuzbzwTPXNBD
 gdD54nnThT8/m8i5MxtGcSy0Ti78rMVALeAuuNWnN6l5EepOXNWgL9hiiP9z2bz2rPNY+I5soJb
 zDk3sU5e4EgoY1IZhx0dLhYLmZy0nD1PLc5wdtadVAeYthOdXm2JsyNzhzukjbKUaFrlgXwF2zG
 xQ3SBGA1TGoIlBRywse16ZHiS713PyhN9yErVtRL85GrSQ/ear1qVUr3YnMKRzeaF+kTezR6IEc
 bqVR5mDrwBEqltCbNxnjwTCt9wAnvBoh6R9Y/9DnKZ6v4NMXCsG7X0ljI782A8K3o/ML3Jtu6SB
 Rt9wZSCNtukaU/NBnmRemayBQu3tEBa3uN5khmSzylDS8rrydnzcYe8FQTd6aF0aSWTnyA7bBFT
 yqd2PQtGTT+RRjGd+AS3EjiNwCGKmcQP6xtCkheuW23NDwhkCJNwjTE9ahrwldZV6cQLAnV5+mh
 r7uWMqVh/hR/EjUKmDPWg8oZzsAApdSQlAo1zPvbrbMqN7ybVPZR9J5m/DBwNmZ3Ay/a66oLNQn
 dPaWL3LeZVYAnyv6o
X-Received: by 2002:a17:903:11c7:b0:2f1:6b63:14a9 with SMTP id
 d9443c01a7336-2f4a9212817mr83319825ad.4.1797345803064; 
 Tue, 15 Dec 2026 06:43:23 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5095e395fsm22530715ad.3.2026.12.15.06.43.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:43:22 -0800 (PST)
Date: Tue, 15 Dec 2026 06:43:20 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Evgeny Sokolov <Evgeny.Sokolov@infotecs.ru>
Cc: Kishore Padmanabha <kishore.padmanabha@broadcom.com>, Ajit Khaparde
 <ajit.khaparde@broadcom.com>, <dev@dpdk.org>, <stable@dpdk.org>,
 <stuart.schacher@broadcom.com>
Subject: Re: [PATCH] Adding type casts for the case when the int size is 16
 bits
Message-ID: <20261215064320.081ebcaa@phoenix.local>
In-Reply-To: <20261215081255.835496-1-Evgeny.Sokolov@infotecs.ru>
References: <20261215081255.835496-1-Evgeny.Sokolov@infotecs.ru>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 08:12:55 +0000
Evgeny Sokolov <Evgeny.Sokolov@infotecs.ru> wrote:

> Found by InfoTeCS on behalf of Linux Verification Center (linuxtesting.org) with SVACE.
> 
> Signed-off-by: Sokolov Evgeny <Evgeny.Sokolov@infotecs.ru>
> Cc: stable@dpdk.org
> Cc: stuart.schacher@broadcom.com
> ---
>  drivers/net/bnxt/tf_ulp/bnxt_tf_pmd_shim.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)
>  mode change 100644 => 100755 drivers/net/bnxt/tf_ulp/bnxt_tf_pmd_shim.c
> 
> diff --git a/drivers/net/bnxt/tf_ulp/bnxt_tf_pmd_shim.c b/drivers/net/bnxt/tf_ulp/bnxt_tf_pmd_shim.c
> old mode 100644
> new mode 100755
> index 81e335da59..c4ae5b1b89
> --- a/drivers/net/bnxt/tf_ulp/bnxt_tf_pmd_shim.c
> +++ b/drivers/net/bnxt/tf_ulp/bnxt_tf_pmd_shim.c
> @@ -502,13 +502,13 @@ bnxt_pmd_global_reg_hndl_to_data(uint64_t handle, uint16_t *port,
>  				 uint8_t *upar_id, uint8_t *type,
>  				 uint16_t *udp_port)
>  {
> -	*type    = (handle >> ULP_GLOBAL_TUNNEL_TYPE_SHIFT) &
> +	*type    = ((uint64_t)handle >> ULP_GLOBAL_TUNNEL_TYPE_SHIFT) &
>  		   ULP_GLOBAL_TUNNEL_TYPE_MASK;
> -	*upar_id = (handle >> ULP_GLOBAL_TUNNEL_UPARID_SHIFT) &
> +	*upar_id = ((uint64_t)handle >> ULP_GLOBAL_TUNNEL_UPARID_SHIFT) &
>  		   ULP_GLOBAL_TUNNEL_UPARID_MASK;
> -	*port    = (handle >> ULP_GLOBAL_TUNNEL_PORT_ID_SHIFT) &
> +	*port    = ((uint64_t)handle >> ULP_GLOBAL_TUNNEL_PORT_ID_SHIFT) &
>  		   ULP_GLOBAL_TUNNEL_PORT_ID_MASK;
> -	*udp_port = (handle >> ULP_GLOBAL_TUNNEL_UDP_PORT_SHIFT) &
> +	*udp_port = ((uint64_t)handle >> ULP_GLOBAL_TUNNEL_UDP_PORT_SHIFT) &
>  		   ULP_GLOBAL_TUNNEL_UDP_PORT_MASK;
>  }
>  
> @@ -519,13 +519,13 @@ bnxt_pmd_global_reg_data_to_hndl(uint16_t port_id, uint8_t upar_id,
>  				 uint64_t *handle)
>  {
>  	*handle = 0;
> -	*handle	|=  (udp_port & ULP_GLOBAL_TUNNEL_UDP_PORT_MASK);
> +	*handle	|=  ((uint64_t)udp_port & ULP_GLOBAL_TUNNEL_UDP_PORT_MASK);
>  	*handle	<<= ULP_GLOBAL_TUNNEL_UDP_PORT_SHIFT;
> -	*handle	|=  (port_id & ULP_GLOBAL_TUNNEL_PORT_ID_MASK) <<
> +	*handle	|=  ((uint64_t)port_id & ULP_GLOBAL_TUNNEL_PORT_ID_MASK) <<
>  		ULP_GLOBAL_TUNNEL_PORT_ID_SHIFT;
> -	*handle	|= (upar_id & ULP_GLOBAL_TUNNEL_UPARID_MASK) <<
> +	*handle	|= ((uint64_t)upar_id & ULP_GLOBAL_TUNNEL_UPARID_MASK) <<
>  		ULP_GLOBAL_TUNNEL_UPARID_SHIFT;
> -	*handle |= (type & ULP_GLOBAL_TUNNEL_TYPE_MASK);
> +	*handle |= ((uint64_t)type & ULP_GLOBAL_TUNNEL_TYPE_MASK);
>  }
>  
>  /* Sets or resets the tunnel ports.

NAK this patch is AI rubbish

Subject: Re: [PATCH] Adding type casts for the case when the int size is 16 bits

On Tue, 15 Dec 2026 08:12:55 +0000
Evgeny Sokolov <Evgeny.Sokolov@infotecs.ru> wrote:

> Found by InfoTeCS on behalf of Linux Verification Center
> (linuxtesting.org) with SVACE.

Error: file mode change 100644 => 100755
  The patch makes bnxt_tf_pmd_shim.c executable. Drop the mode change.

Error: commit message does not describe the problem
  DPDK does not support platforms with 16-bit int, so the stated
  rationale does not apply. The body only names the tool. Say what
  the defect is and why the change fixes it.

Warning: most of the casts are no-ops
  In bnxt_pmd_global_reg_hndl_to_data(), handle is already uint64_t,
  so (uint64_t)handle changes nothing. Drop those four hunks.

  In bnxt_pmd_global_reg_data_to_hndl(), the udp_port and type terms
  are not shifted before being OR'd into the uint64_t *handle, so the
  conversion is already done by the compound assignment. upar_id is
  masked to 0xff and shifted by 8, which fits in int.

  The only real issue is the port_id term:

	(port_id & ULP_GLOBAL_TUNNEL_PORT_ID_MASK) << 16

  port_id promotes to int. For port_id >= 0x8000 the shift goes into
  the sign bit, which is undefined, and the negative result then sign
  extends into the udp_port field of the handle. Port ids are bounded
  by RTE_MAX_ETHPORTS, so this is not reachable in practice, but it is
  a valid cleanup. Reduce the patch to:

	*handle	|=  ((uint64_t)port_id & ULP_GLOBAL_TUNNEL_PORT_ID_MASK) <<
		ULP_GLOBAL_TUNNEL_PORT_ID_SHIFT;

Warning: subject needs component prefix
  Use something like:
	net/bnxt: fix signed shift in tunnel handle packing

Warning: Signed-off-by does not match author
  From: is "Evgeny Sokolov", Signed-off-by is "Sokolov Evgeny".
  Use the same name in both.

Info: Cc: stable without Fixes:
  If this goes to stable, add a Fixes: tag with a 12-character hash
  for the commit that introduced the packing code. Since the case is
  not reachable with any valid port id, dropping Cc: stable is also
  fine.
