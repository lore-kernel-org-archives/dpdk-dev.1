Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA87606A336
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=c+4pUamv
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 0984140614;
	Wed,  2 Dec 2026 18:03:19 +0100 (CET)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by mails.dpdk.org (Postfix) with ESMTPS id F3B6740613
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:03:17 +0100 (CET)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-89d6bd67045so27100b3a.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:03:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796230996;
 x=1796835796; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1jdnVunI+cXAWJ3evqDYJszwKsPxycPLZFHNcz8oKyA=;
 b=c+4pUamvrcXxJDjrjAoamshU2JZFHt2/IW8hUYVIJhyhEwlfn/qcaIW2GkfE0cFK9g
 6rnB9FYH90FGVXum3kRt9l4vDCxB4CY9e/FgLf2bif8SwEBmR8/atSDs4DvZENK4X9Wr
 sS1MjPQDc0br81ywODnb8XZ1Vanr2MVgc5lSELdaMZGQw+34lfjumbVakiooZ+QctFnm
 uMyEy90RCvdCUWN6Yp2xRgDZ6GnahRWGmrZ3RAT80k0lfLFtEzOCV8yWl/esLWnuk/YR
 +cOUVqlwupE4FCAfPGr2Wyy5vj/JVBb2KdaHjLHsZGfSEMa3sqP/xrqOS7JkVCadYISu
 okig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796230996; x=1796835796;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1jdnVunI+cXAWJ3evqDYJszwKsPxycPLZFHNcz8oKyA=;
 b=s0wKcdvPCHXPDIIGyrfrr/qP1/tGOKEGJHggnt+e1sUTS247Q3xS0KCuOxMB2vqefo
 qRCdJtOeFIM3uHvW45ML4b0S1C6y+zJK3S1kxPFQEo93sE9vrahuvPypyexxBxG3ivC1
 5xBuzg7tnbO1ELghyxk7KAAl7L7xxGVHOUJDwRx1X88XASHjgGw1ZR8lgv2sm1DjLpPq
 JQiyyEMf45HEvrKxoSVqe0d/MUhfPar7gbXCLU4w/+KVHEtj3YLUEun0g2xAuryzmTl/
 c8pliz+U8R1BGbFlpJMSJEg6vI6SPjvUX167VjX20HS2QgUKn6LvphKb2WtJFjdfdKcO
 fbDw==
X-Gm-Message-State: APuU4Z8Q1xOwZgSacrXL/Ecm/u07iZhDk+oWEQZaEb8rcxY39B5BWMl3
 ITY+ZMTt+gjmbkIJAPgoq+Xk6oKzrPvs53BvIQ1goDrJ51spQoGabBqbuzUHw+QKFTA=
X-Gm-Gg: AZFdTZegL86stj4pbOqHzvJa1Q906mPuzxmx4G8xsB6dP9NZYBLIuwZJcUMrAgAhL82
 oUxQNIwym143qkiTGkgP8KZRCvUUHE9SSQQw8YyoT7Mz1D/W+Fw70n13ptY2Z5YJsZSnfWojIYi
 sF9DyHajk1L+zPo2vZICeSrlp2p7wDR3eJBJcLL0igqbLOyK1K4/e13Osodv0vTKJ1OuMjQ1sjq
 WWB1mxM5iayY+mre/dWAD/LpxaR6uJtH9d4wOER9ExCBQ2la2rAsHwKXYRsQ8lmq4kcb3OvKQGC
 y0KUIErq8PpAVDs3TORgH0jyh213u6xbgT2aKUlyfAzD8or9IrJ5O3aSgywj7rrRbAnog87TFOH
 QR1OGd2UxhTTvFr32V+6bOvr2dMLRZykvyLa7WtrBzwDEx56W+wTjPJfE3hzACBDmcTAIz0QOX+
 1g83zb5rbmkI5YyOEG6YWEgAAVMqpVHW9zfmqz1CCIofr4eFT5olLMrCRcSWJFoF9f6PA0nTsLs
 r1/U1OQCc0A7UVkq4rSuYT90eq2vJSIeixgcpCOuNKUe7hL0aDur2wvqtL/DHsooDXBb1xf6JyX
 gtfnFSUf+mAKU0aiMoM8zlMuyoO2eU2CJtUCjsfA4xvAXXBriFPkhVIFZpRemLK6idb+6FAE0ZW
 bQ5w9Hb0Pge9MdtY=
X-Received: by 2002:a05:6a00:84d:b0:883:4a94:8132 with SMTP id
 d2e1a72fcca58-8c7dd9d6a17mr30026443b3a.20.1796230996448; 
 Wed, 02 Dec 2026 09:03:16 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87343f726sm23133261b3a.36.2026.12.02.09.03.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 09:03:16 -0800 (PST)
Date: Wed, 2 Dec 2026 09:03:14 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: scott.k.mitch1@gmail.com
Cc: dev@dpdk.org
Subject: Re: [RFC v1] net/af_packet: add io_uring TX acceleration
Message-ID: <20261202090314.66531ee7@phoenix.local>
In-Reply-To: <20260204161202.36805-1-scott.k.mitch1@gmail.com>
References: <20260204161202.36805-1-scott.k.mitch1@gmail.com>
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
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  4 Feb 2026 08:12:02 -0800
scott.k.mitch1@gmail.com wrote:

> @@ -834,6 +1119,12 @@ rte_pmd_init_internals(struct rte_vdev_device *dev,
>  		       unsigned int qdisc_bypass,
>  		       const char *fanout_mode,
>  			bool txpollnotrdy,
> +			bool tx_io_uring_enabled,
> +			uint32_t tx_io_uring_sq_size,
> +			uint32_t tx_io_uring_sq_thread_idle_ms,
> +			uint32_t *tx_io_uring_kq_cores,
> +			uint32_t tx_io_uring_kq_cores_size,
> +			uint32_t tx_io_uring_wq_num,

These all look like they should be in one struct.
