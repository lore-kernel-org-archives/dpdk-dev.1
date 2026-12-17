Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEFA7606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VEhzL2fI
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C4E5B40420;
	Thu, 17 Dec 2026 13:54:54 +0100 (CET)
Received: from mail-qv1-xf36.google.com (mail-qv1-xf36.google.com
 [IPv6:2607:f8b0:4864:20::f36])
 by mails.dpdk.org (Postfix) with ESMTPS id 0328E40417
 for <dev@dpdk.org>; Thu, 17 Dec 2026 13:54:53 +0100 (CET)
Received: by mail-qv1-xf36.google.com with SMTP id
 6a1803df08f44-923f5ac8741so7016396d6.0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 04:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797512092; x=1798116892; darn=dpdk.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3Erz1/78ozL+hDuQPS7JnaOnYMMyExBwbMy04RD1L3A=;
 b=VEhzL2fIQwiayPLm67l2ppCbUh8fiBYB2+vJ5nNB7/RZkIrCSR7myFIDaVlssWU+rn
 hsNDEBiCvgDi4K2lZ1zhOjjPfrL/J7LmEZTIaQkXNe0gb4mXpsl1Q+h2HB3BvBFv9sow
 Pd/S+Fq/ALht5FbLhXJb4K1TseRKlPLs+5r7Vn/X1LrVbp7Lb+N8h4Q8kpfVZSdAj6Cv
 9CT4BS3jAyoz2MByusYxta2MDnSpey4YZpKMSKdnmkG5d1BohrSW5yaq6T/g1Vw1zMV8
 qDpJzESzgSCfHjdetzcgiN9xROX0o4j9D1yWelYCBwwyWnvq09EcYoiCe1F0XuxJ1Hbm
 e7Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797512092; x=1798116892;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3Erz1/78ozL+hDuQPS7JnaOnYMMyExBwbMy04RD1L3A=;
 b=zkPQ8K8yrJIyTrvXom6qPAmCy/s3FWWKUYvIUV/+ZtlWPVshiMoZWP2wMHCV0tGLAd
 51wRO+oWb2ZdUX99GkL1CTYPafEV41DbFc8irqS27CcePsQOb8HiSswQUFTKoBpr9Fi1
 ujcFqLI5RGfRtx9RnUhaV1iImh8XW+N6ogmLkUYpEfs1CsdiARe4vdHd5r8JkIjG9sme
 p4CBJbNVaujJXMlOULPQHUxCQlqrGyQQgfERWjINtGrkJ5CBJpF9Yxdcir/2joZnCslL
 GoApYNOUMo8fxH6z4+PBxXPBPBNqndj/NjHeCqA72xw1/PfEVOrmNTyo3EDIb6TNX6A9
 t7BQ==
X-Gm-Message-State: AB4q+uHaqtlic4o1DrRNtc+yLft2pyCgqxAPi8dQLue7+T94HxGX9ooj
 yyWSfJjmgzFC/mwZHpGPtlMgiGjfHhLbFuJRsP3zouN6iEa4WgjFiB7Q
X-Gm-Gg: AZFdTZdUYxXPY0xektECoXYkfY4ihm5h7I0nRTfben8hWJbFAB1eRoeNfFnw952mP48
 uCoWORRuYeTNxbhVTGFErlRgVEnrAnupardjKs1QPPGi3IM5UyRSSV5GJfkMF5spXl6usdQcKf8
 PkAiZuDIzSYXz6TfwDc+p9pwH/AB6njuf6lEAQyFX0ze/dKnk6gr9e50U85Gp45vP0Ozh4MQhxn
 lPO+sfqrSVU82ObidoCi0xNgA2GeR4MOF+UUTExpyzqPKOKq304ZmM1upjCwgR8hKz+ZcCmxNHw
 Fc2TRxn5y2XJvtQhePOd/qft3A3vqp6gkds+163dHud5vSFhPrQN1Y42k1cr1vhEntdUQ+iEm8K
 Y+MTBtNdcEKyoAPGtW7Nhb1pMT1vNp95jd3eO6KlbY8A+n+D6TJnyKiZXE87FswYIDEdPzng4gZ
 q9QoOdcCGsnI9XeMQLr4z8udBYKqMp8yc+VyJ7cialMA7Ew9GVOrItFw7Q7IVrcuiEA5W7zGxN7
 BHbaru9cnvauUblKswrb6obGKJjkFZFeQiUQwGUSVHYSGzm16WruqnY6qqBWVYqw0U4Z5IHrnP2
 te3rJFc3NC5FnGvIY6CjOOhShGNsmf0Gn6NwPY6t8LbSzUHj4QVMBSmbAEvpIgP+GWs9hcgTKkL
 bklY9u6XlAlCkih3ff0U1tmMzSqYNLz59A2M8L5SasnC7gfkRfr26wN9F8KBkTGafHi1Yk9xyPk
 z5LvEtOA==
X-Received: by 2002:a05:6214:43c1:b0:923:e185:5039 with SMTP id
 6a1803df08f44-924533acf45mr28655576d6.12.1797512091913; 
 Thu, 17 Dec 2026 04:54:51 -0800 (PST)
Received: from freepad.sicorp.iliad.local (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924357d3fafsm43753426d6.13.2026.12.17.04.54.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:54:51 -0800 (PST)
Sender: Maxime Leroy <maxime.leroys@gmail.com>
From: Maxime Leroy <maxime@leroys.fr>
To: Prashant Gupta <prashant.gupta_3@nxp.com>,
	Jun Yang <jun.yang@nxp.com>
Cc: dev@dpdk.org, Hemant Agrawal <hemant.agrawal@nxp.com>,
 Sachin Saxena <sachin.saxena@oss.nxp.com>,
 Stephen Hemminger <stephen@networkplumber.org>
Subject: Re: [PATCH 22/60] drivers: provide shared FSLMC DPRTC services
Date: Thu, 17 Dec 2026 13:54:49 +0100
Message-ID: <20261217125449.1029285-1-maxime@leroys.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122942.1609436-23-prashant.gupta_3@nxp.com>
References: <20261210122942.1609436-23-prashant.gupta_3@nxp.com>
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
> --- a/drivers/bus/fslmc/fslmc_bus.c
> +++ b/drivers/bus/fslmc/fslmc_bus.c
> @@ -689,6 +689,9 @@ fslmc_filter_control_devices(void)
> +	if (rte_eal_process_type() == RTE_PROC_PRIMARY)
> +		fslmc_bus_info.rtc_handle = dpaa2_alloc_dprtc_dev();

This allocation comes too early, so rtc_handle is always NULL.

dpaa2_alloc_dprtc_dev() takes a DPRTC from dprtc_dev_list. That list
is filled by dpaa2_create_dprtc_device(), which is called from
fslmc_bus_process_ctrldevs().

But fslmc_bus_probe() calls fslmc_filter_control_devices() first, and
fslmc_bus_process_ctrldevs() after it. So the list is still empty
here.

With a NULL rtc_handle, the timesync read_time, write_time and
adjust_time callbacks return -ENODEV: PTP cannot read or set the
clock anymore.

Please allocate it after fslmc_bus_process_ctrldevs().

Maxime Leroy
