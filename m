Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332C8606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xqnqzEOn
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id AEDBC40619;
	Thu, 17 Dec 2026 13:54:59 +0100 (CET)
Received: from mail-qt1-x82f.google.com (mail-qt1-x82f.google.com
 [IPv6:2607:f8b0:4864:20::82f])
 by mails.dpdk.org (Postfix) with ESMTPS id 9D6AC40611
 for <dev@dpdk.org>; Thu, 17 Dec 2026 13:54:58 +0100 (CET)
Received: by mail-qt1-x82f.google.com with SMTP id
 d75a77b69052e-560479d5bbfso7731701cf.2
 for <dev@dpdk.org>; Thu, 17 Dec 2026 04:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797512097; x=1798116897; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IBEMPTrXauqdiOs4YjPADRqPJSQR2fDP7CAF3q4G5VA=;
 b=xqnqzEOnslj+W8BSKIah5iGwqjGfDuiItmD+kjqilzTnrJX8Da1/E2W1VzuE7yGKQ0
 RxhNIeZtqx9TJdjOlbP/6X2ugpV0KSJgGWHoPqRoaOe9vvWtUKto1gMYyyl5zVBDZxiZ
 6yru1dq8VZL6rxBD97K9ad0/BEQVwJ3whkLEkqtFIGDTdHdIVyrjQixNFZZrCxVsil4d
 78QtIDUaGNrDlp0eTJkdiN19HsN5Lb5oJvaQfeJn5HmvwIqvd/bPn4HPG9iqgpBK5WO/
 sug7JncKTvw+p/UItvo87D2CGQSNcoUInpy19o+ZOgtu0YQfWq6lNsXS423t3y7pU/4T
 bMcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797512097; x=1798116897;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IBEMPTrXauqdiOs4YjPADRqPJSQR2fDP7CAF3q4G5VA=;
 b=SQZiWJgiz7cehWo38Tlh9zlzZx7ph1bJnYHZfwZV1JfPefqidKNpfRZuHdcygdRtUM
 M/g//al8uxdkvuD66Xh26/Nk5EUPx7vFx8YId/OfCgy6s1e5P/TmZTjBVT5lwf6lNDFf
 xl0YPvaibBtl/1wr07qNlORey8KMCCCvTmDEtoPUytRlYrlXiUOks5NfeYW/m7SUde1v
 G5T+aGxqhKvk8Cx6D4iUfPeT1Q8yz0i1AEEzPkAFL3p8L949fTkR5zlt1t7fw0uRESZZ
 kMrit0wPh1mEeEVN+Y3gM/9u9YWwd61qP+EJRgSetyo3V8BOeyvVEWN0YeksUrnoITW7
 KqWw==
X-Gm-Message-State: AB4q+uFx/vQia5+kXZJ4NO9eYhLuVsIvEH7+Fv2vBItvYDT05fDWYhBt
 JTzqwpLdppLa0CkJK4CS+A1mwxsCJny2zcqzdtnFtM2ECHoakEowiiZQ
X-Gm-Gg: AZFdTZdCXh1goOppNKnQ/YK0voIMFVMaQ0zIZ5FBS/Y1EXF1SpLnUMck7F6htJdoWtG
 BYn6rbdHHQVCgQ5UXUrxhL+zNYG9ixVRHoqhTHdOwxM4ivjheWnY/Tmvet1TX7KtAK6wBYJcA+2
 bghtdHqWmQxR23uDkx+Z6SY3dPHVIZ/wPEA3lLAHztUhQ2OU6aUWkAhvvsKLsn4SIfc6QRGOCPF
 5aEbJCWfD1XLkltHbLYVE7/WI0Kw/wCZ/bRhWnsiNAS9ukQaDOvF8wrtTCcZn5aTMh+T4YQLRCr
 09qCKd7hUateP86aK8eE9H5p1s+hoFn5HL32g84uMKjLifbVZS+9llyhlhbICgIkMOMIonVrCoF
 WoY3ZW8jge+X20l/5e2tLH/S6nVadnvVIs0HoB47TZxoI1vtByuA3VqA+dfV7IvrQplc5rroJiB
 ACMg+mthRXtecg0ZAbEMxK9ddzrT5xHBLgmFxyJRQ53UhLp5ymllopwAigTZKOcKQ/0m7VEITUk
 u03BI9+ct53+l5rhUWa4N1+sg4xSUfHKhQ9Env+w/u46oSO/1yYYNtm7fsnXWDRnAH2LToqr7NV
 IVdg+W6gfhrS0oJfYcMfcanCyazir1+3yuTHSHwOV9jGH/n9WNp19zlxKFOlyvwU8yDQ3X995ct
 Lqii+HeVvg0V/iIt0qHbqGVAXZz96usWW24iAzE+Bk8ifGU/OmPORzJUgPVkBebLWP7AEmSedrZ
 7BC/LxSA==
X-Received: by 2002:a05:622a:1b9f:b0:560:260d:cb5 with SMTP id
 d75a77b69052e-56050a2924dmr21464991cf.34.1797512097389; 
 Thu, 17 Dec 2026 04:54:57 -0800 (PST)
Received: from freepad.sicorp.iliad.local (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9243581ee77sm43381356d6.31.2026.12.17.04.54.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:54:57 -0800 (PST)
Sender: Maxime Leroy <maxime.leroys@gmail.com>
From: Maxime Leroy <maxime@leroys.fr>
To: Prashant Gupta <prashant.gupta_3@nxp.com>,
	Jun Yang <jun.yang@nxp.com>
Cc: dev@dpdk.org, Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@oss.nxp.com>,
 Stephen Hemminger <stephen@networkplumber.org>
Subject: Re: [PATCH 44/60] net/dpaa2: cache per-Rx-queue DPNI configuration
Date: Thu, 17 Dec 2026 13:54:55 +0100
Message-ID: <20261217125455.1029414-1-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-45-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-45-prashant.gupta_3@nxp.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026, Prashant Gupta wrote:
> --- a/drivers/net/dpaa2/dpaa2_ethdev.c
> +++ b/drivers/net/dpaa2/dpaa2_ethdev.c
> -	memset(&cfg, 0, sizeof(struct dpni_queue));
[...]
> +	if (cfg.cgid == DPAA2_INVALID_CGID) {
[...]
> @@ -1160,6 +1166,19 @@ dpaa2_dev_rx_queue_setup(struct rte_eth_dev *dev,
> +	if (!priv->rx_queue_cfg_valid[rx_queue_id]) {
> +		/* Release leaves destination and FLC programmed in hardware. */
> +		ret = dpni_get_queue(dpni, CMD_PRI_LOW, priv->token, DPNI_QUEUE_RX,
> +				dpaa2_q->tc_index, dpaa2_q->flow_id, &cfg, &qid);

dpaa2_dev_rx_queue_setup() now uses cfg before it is set: the memset is
removed, and the block that fills cfg is added at the end of the
function. By then, cfg has been passed to dpni_set_queue(), and
cfg.cgid has been used as an index in cgid_in_use[].

Patch 45 moves this block to the top, so only a bisect is affected.
Please move it here.

Maxime Leroy
