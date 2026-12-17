Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14043606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x5wdljjH
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id CF59A4041A;
	Thu, 17 Dec 2026 13:54:49 +0100 (CET)
Received: from mail-qk1-x729.google.com (mail-qk1-x729.google.com
 [IPv6:2607:f8b0:4864:20::729])
 by mails.dpdk.org (Postfix) with ESMTPS id A9328402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 13:54:47 +0100 (CET)
Received: by mail-qk1-x729.google.com with SMTP id
 af79cd13be357-94c649bfee7so53233185a.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 04:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797512086; x=1798116886; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UOchR21PHSQNLD0VOYfnCgmptnAE3IjYcoMKBXFDtyU=;
 b=x5wdljjHnJT/dDsrEzuEFH4KA6gpU9+nI0ZwMTY2Ri0XG1krKwob4K616nPVTBiIIS
 XqO1mP1AdDG/5A5MOZOJwPMsBJ3lKJfmVnmvAsoz5qRGKqgPC2fGBBQaZkdS5ix3hNsu
 yt0IWLksbMUOoz0RJcqelnRT8nU3FSc7Un372BDX2KCiKGGL5MDh5DDQ6SQfhN3vPy+u
 mE54uaaFF9IHMGjTu57Xrfna8vkSKm1Oyvy9ky8Tramwhmll0JlQtyLpkU+Tv7y0BiuN
 YndrpxR5pPixLllkWU/NpHD8tfy4G3J1yFnQLOiZQ+M2URWmSac+VtVwdazNBqtDumTo
 dHUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797512086; x=1798116886;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UOchR21PHSQNLD0VOYfnCgmptnAE3IjYcoMKBXFDtyU=;
 b=kcCOB4uK4NzylNnf6ehAcKU4P80oW7KX/SrkW38vTBAv/K9piwtG/mqlILALuHHBbe
 2jA5mWqp9PsOZMucW5xwWuY3im8BBRn7lHwWImMq1rS5C4pMQ51lfvuhL220jJbFowph
 E4orIu/mzG1SqWW+fExgxhgRzKVkOmyajWYP9uQxLl0wgIzmvDCUXDANwBAjmBoxHglz
 A0AnN8b4bcmjsfGZzBn+BchjJj/3pSQCtmcmvVCsWKoDDBIznqKOoaoumW1YyEuUTjYq
 FJSdo+PL6+y9ki/x7yMCuDnj/OZ3jF1bkORURgJtRfCjwKXZ0TQ3LdlswRWULU6kY9b8
 oyLg==
X-Gm-Message-State: AB4q+uEvEVG6wKXKz/u0UYva+IVZCwbCFkhQfAdImVnrPxRIx+3HoRty
 +w5VR61s1qc09RvF6HRCDxvHzB5P0TGHrlDNDUyI5xikmcHVYFyfsnMU
X-Gm-Gg: AZFdTZdad5Itm3rCLfWUMX9vHN5FNXdbV0ELFW365mC1btYl/LVDkRaIKHT05NN8ka2
 hXE9EayKsSRjvvG92b1OfE/a7WLlNHhIXpOzl/IOY7p7YKZlZQFjQXu+0EmjCf++aBwveWky1HY
 ltqevQj5kmiSfjo8NHVHF+EIdNYqmbs6jXK7t0pLpCL5BVOi4d1ZYzxXrZHmR5XK7kp1VHKdBXA
 duQ5Se4kWDlslJ9d3RhpZVyCXeWiuqKNTsM91uA0MSIO6apkpDNZ/7rmtGpEvwcH8rIkRsQx4Tf
 pAvIR8crbE0w3HO5DgQ3l75Fo+MCVGZIFshUMaCCEWfYw/J4va/N1E2Cz4KUDPzyCmeSegAaHJK
 LXppw89XYGW2f4UzBBrMrgiCpuPsqrn7H1DxjWcvf1lrh7FAdCd24EvyFDZUUcVUfXoMpZMNiol
 4OYnoRo5FlnUetfn/AVzfQAS8ZBmEaP1Q5CqDQHUpv+AGgyfTOLwxgWgks+D20raFY/skBDyJZs
 LfnSkkySv+Ikl0HnKD0wLtBgzNSUs4AFkBEOGJNFFSPGgQdiBakpUMW+cRwK7/9miM1RpD+Tu8q
 j+KLLzZsTsd37Pk2QTEjbCr4giTsh/M5aYRybfOudUTNYsC3cxvyHafU5Kpild7le+thMeclh9q
 EUStPQTYP3M0Eh3NJ0eH2+lkNxfAwDCPm9smu40I0rXDntuCXfrqWwgeMV5lKcU4OskZwXGN0cQ
 +qvW8/QQ==
X-Received: by 2002:a05:620a:4005:b0:949:60f3:1cdc with SMTP id
 af79cd13be357-94f0ea77f31mr282298285a.10.1797512086322; 
 Thu, 17 Dec 2026 04:54:46 -0800 (PST)
Received: from freepad.sicorp.iliad.local (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3eb77cc8sm409287985a.27.2026.12.17.04.54.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:54:46 -0800 (PST)
Sender: Maxime Leroy <maxime.leroys@gmail.com>
From: Maxime Leroy <maxime@leroys.fr>
To: Prashant Gupta <prashant.gupta_3@nxp.com>,
	Jun Yang <jun.yang@nxp.com>
Cc: dev@dpdk.org, Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@oss.nxp.com>,
 Stephen Hemminger <stephen@networkplumber.org>
Subject: Re: [PATCH 53/60] drivers: consolidate DPAA2 Rx dequeue paths
Date: Thu, 17 Dec 2026 13:54:43 +0100
Message-ID: <20261217125443.1029240-1-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-54-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-54-prashant.gupta_3@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, Prashant Gupta wrote:
> --- a/drivers/net/dpaa2/dpaa2_rxtx.c
> +++ b/drivers/net/dpaa2/dpaa2_rxtx.c
> -	/* the error-queue drain runs on the regular portal (DPAA2_PER_LCORE_PORTAL);
> -	 * the channel/interrupt path owns the ethrx portal, so skip it there
> -	 */
> -	if (!by_channel && unlikely(priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG))
> -		dpaa2_dev_rx_err_pkts_dump(priv->rx_err_vq);
[...]
> +	if (unlikely(priv->flags & DPAA2_RX_ERROR_QUEUE_FLAG))
> +		dpaa2_dev_rx_err_pkts_dump(priv->rx_err_vq);

This guard comes from the 26.07 Rx interrupt code. v5-S3 01/14 already
removed it from the prefetch burst. This patch removes it from both Rx
bursts, and the commit log does not mention it.

dpaa2.rst still says the opposite of the code. In "Rx queue
interrupts", it says that the Rx error queue is not drained while a
queue runs in interrupt mode.

Please restore the guard in dpaa2_dev_rx() and dpaa2_dev_prefetch_rx(),
or explain why it has to go and fix the guide.

Maxime Leroy
