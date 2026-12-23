Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B51F606A31A
	for <dpdk-dev@archiver.kernel.org>; Wed, 23 Dec 2026 23:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JI0L7Oqr
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id C4A5740259;
	Thu, 24 Dec 2026 00:54:42 +0100 (CET)
Received: from mail-pf1-x42d.google.com (mail-pf1-x42d.google.com
 [IPv6:2607:f8b0:4864:20::42d])
 by mails.dpdk.org (Postfix) with ESMTPS id F01F84024D
 for <dev@dpdk.org>; Thu, 24 Dec 2026 00:54:40 +0100 (CET)
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so1126006b3a.2
 for <dev@dpdk.org>; Wed, 23 Dec 2026 15:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798070079;
 x=1798674879; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=qpkmuCJWHAob2m/SyO/ww8sizTu9IjTyi5NbZbmQzZU=;
 b=JI0L7OqrgGaCdOypAe/fZnAU2IS6bWR7VvTAvigdHdxjcsroiHeInraj+bDNL1COVt
 N7BH4G3sb71vKnRmEOX8XL9WIs3Hx+Zy9rS34ctluYGawDQ53KB1wxgZO/eeHkib8fzt
 fgripibRUHzx0xyVJ/WaXbnXYDv0onEBPbtE9TCXIR93c5UtvBYRDd0FFtbB24ss35NN
 uHscH8groj2mtMZwdek5whvG48mGnhEC90i4207VinxPoSBdgN+HXLxOChTGLeEXIfn5
 X6qaUkbZQGZ/oNv7W40bydbyAuxDD6PLCCAUN2RFV0H+zHHb15RIhaCY6y7+1OK4pQEb
 gYDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798070079; x=1798674879;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qpkmuCJWHAob2m/SyO/ww8sizTu9IjTyi5NbZbmQzZU=;
 b=k208OawVzmM8GqhpRHB3giGWcWXtFyWxCnv3G3zdUlFJwILnsmeuoiancC/BPfPUan
 YbNUQJOofQUxKJwwwS9tax8UsK+JyDGuZzz0SEIC5BNz1Jovr26y8rINHHtjvGk2TKoc
 mKGWqWN++Zn23lcAnqKU23bm2ya8UM6OvA6nVr0UoIgOaadqgdnUiwvPlBQsQcCIdImT
 VGaQOvRz3n873MSi1yLkxf2/bOgOcZxk1GQvZ5y+V0pci5nK1yGCFCrWlpmFZSmui5eE
 F1wHTlW+nxeyRhYBb1p8Rrr9KeSJDpnWTmv+KVcTn6+X2Xc6eRcYpMgDfHNE5HdTGK7P
 t3gQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG43GxdNHiiCbTW5R7aNBQ1uzgLzIag5FeQGqgztnUTj5xwfqkq6kreldqJJrBpNdAvuc8=@dpdk.org
X-Gm-Message-State: AB4q+uGR30qC2NntnEWzlbRgyZNHp+KVsjIezzfxlAVJcbhka0rk5aNW
 vhD+ApMfV03agpiqP0Wwlkq8eiiFwRjNWdhIXyw9vLQ3Spp019PaDLBjSayuo9PmqeU=
X-Gm-Gg: AZFdTZdoR+EMOvW1l+FGojzkiINxA0oQV0s3DoefV8hZqGRYsp0ZB9hcOUiepSr6Wbh
 Jid6xoUaEhJweM9Na5CseTQxWz6k5eqAOIdEbhzCK7qY/dEhc80bpmjFdaW30sPMSl+HJ0csG1P
 eh3vlngDq5SYKdt9lKGAiUPYJpVUlOwxw1tPx461L8VxtAx6UWFRtdXON75P2qfDtN45hVuaQHj
 YOql+Mxe2KPjvQ9mZ7J5AqYLoPSqj5q7nJRTVuHNkiqOY5rYr7XK8mMJdtc+KtrFJYOKRo0PpuI
 z65RVQFxYsdVkn3lEaSDpq/q3NI1/2MVoQyrxYnCIjmkCw6NeVd3jeVav6rZfU/6oYsoAmHx2OJ
 RFXorMkVg9v59UN4qb6yve+SLBNQmLej1YsRF3KZW9uwP/nNq5BjtkcTufOACzlDeOAq+De2bjq
 YHdQpQGg0TRygB7qwG/o5NLeE/YirfvYijHzAkKNj7TeNwgkMEDB0+A0A3F8VgI6ewgfmAWTJVp
 TrxX2O6ulIzZb+7dfWDZR3kHpU8rwqovWt4t9Ljho743IFmqLOsTM6jnqmLnLCBm6mSG/A5oK9v
 yzbHIN+bSj68vFHPgvOIIyZ8hyJrufC4UFHVYuDso0zHATlxasK6qYgOLX/xWlxuEBXul9Lc2om
 HeqOC/waniuXaLVL2
X-Received: by 2002:a05:6a00:928f:b0:8e3:3a31:40f8 with SMTP id
 d2e1a72fcca58-8f274dc82eamr5469857b3a.30.1798070079223; 
 Wed, 23 Dec 2026 15:54:39 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626bad5sm11941860b3a.33.2026.12.23.15.54.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 15:54:38 -0800 (PST)
Date: Wed, 23 Dec 2026 15:54:35 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Zhang Tengfei <zhtfdev@gmail.com>
Cc: Jiawen Wu <jiawenwu@trustnetic.com>, Zaiyu Wang
 <zaiyuwang@trustnetic.com>, dev@dpdk.org, stable@dpdk.org
Subject: Re: [PATCH 2/2] net/txgbe: fix queue index truncation in FDIR rules
Message-ID: <20261223155435.6040f5c3@phoenix.local>
In-Reply-To: <20261223163636.43118-3-zhtfdev@gmail.com>
References: <20261223163636.43118-1-zhtfdev@gmail.com>
 <20261223163636.43118-3-zhtfdev@gmail.com>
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

On Thu, 24 Dec 2026 00:36:36 +0800
Zhang Tengfei <zhtfdev@gmail.com> wrote:

> The FDIR parser stored the 16-bit queue index in an 8-bit field
> before checking it against the configured Rx queue count. This could
> turn an invalid index such as 256 into queue 0. The VF path skipped
> the check entirely.
> 
> Validate the QUEUE action configuration in the common action parser
> before storing the index for both normal and tunnel rules.
> 
> Fixes: b973ee26747a ("net/txgbe: parse flow director filter")
> Cc: stable@dpdk.org
> Signed-off-by: Zhang Tengfei <zhtfdev@gmail.com>
> ---

This patch has a warning from AI review:

On Thu, 24 Dec 2026 00:54:29 +0800
Zhang Tengfei <zhtfdev@gmail.com> wrote:

 Patch 2 needs a new commit message, or should be
dropped.

[PATCH 2/2] net/txgbe: keep L2 tunnel software filter on delete failure

Warning: the failure being fixed cannot happen

  The commit message says "If the later step failed, the software
  record was already gone and the rule could not be retried."

  There are only two ways the later step can return an error, and
  neither is reachable once the filter has been found:

    - txgbe_e_tag_filter_del() always returns 0. It sets ret = 0 and
      never changes it, including when no matching entry is found.

    - The "Invalid tunnel type" case needs a filter of another type in
      the hash table. The flow parser only creates E_TAG filters, and
      txgbe_dev_l2_tunnel_filter_add() removes any other type.

  So this is a cleanup with no functional change. If you want to keep
  it for consistency with patch 1, say that in the commit message and
  drop the Fixes: and Cc: stable tags. For example:

    net/txgbe: delete L2 tunnel filter from hardware first

    Use the same order as flow director delete: look up the software
    filter, clear the hardware entry, then free the software filter.

    No functional change, since clearing the hardware entry does not
    fail.
