Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C65F606A692
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 19:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NSrvEXZb
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 4E41B40203;
	Thu, 31 Dec 2026 20:04:18 +0100 (CET)
Received: from mail-pf1-x432.google.com (mail-pf1-x432.google.com
 [IPv6:2607:f8b0:4864:20::432])
 by mails.dpdk.org (Postfix) with ESMTPS id CC431401F4
 for <dev@dpdk.org>; Thu, 31 Dec 2026 20:04:16 +0100 (CET)
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8f29820c39fso2741454b3a.0
 for <dev@dpdk.org>; Thu, 31 Dec 2026 11:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1798743855;
 x=1799348655; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ctLn4WleF/yFMI+q//3TdccPtcJAP6+B1tPaCPtzHU8=;
 b=NSrvEXZbStENtIoEYkSauPcAjMqOZ//2uo+uAuX7aQKDRzUiBN2I+4Sfr+s+3cIj2H
 5ncUdVZ+a0zNRCGrDvW8f3dP6Vyf699W+CGiBInjTCXpxLF2jQ3pdz6J+tq2ksJDJGTd
 AwnkAcnhezQc6rMTD6BQ265QqNqK+B4iQxrAB6+gmhkgLHJO6dr4DboOQFp5mHiJhr3v
 NNKN7FfEQmxRhlC+7HC/KalDWSpd5+hj9MTBdBtQUgObx0R2IylI2jDkOZv4IZVBfhqy
 aIMzfGDB0k3vjfZqvsyG3MYISj1CTdR6OF5BQ9fK0ywQK9hYvK+Qwces1jyAhuN6XKry
 GrsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798743855; x=1799348655;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ctLn4WleF/yFMI+q//3TdccPtcJAP6+B1tPaCPtzHU8=;
 b=MAAx+7dnHBKCtFwQl60ce8e9McyFsRVBKNIDHQaDb6YpDOOWgmhvMZi8WxUTJGdX+L
 tu254aDqi+78HbmcORmlv1CTAGMMUlBwATaJKAgXP1E4l8oso9OYVv5jcLnhiXNNjQjq
 BYm33uQXZgPRSXQRzZLzQONmtPkrAHuLx4WIZ+Dz1oLZzvIbu26MhaYo9iyHW2klJmce
 dBqZoJZyI+ozov8479RvH/8Nke9f6cpiF3IyDGSti3moaRhlQ5D8H7gQnURlQ0+aGVo+
 DOgO6QUX8BjhnMRvlD/UEeisk8d1AOhscK/EkOj4oc3NRQRMA6rm2PCtWsQTwHgWRxiU
 /rlw==
X-Forwarded-Encrypted: i=1;
 AL+hErGF4O3FkEJclCV7MM+jR8hBkk1FUjORbS6xBUpRJO7qJ8DXHBL7DU2f80wa9f7yRjlUF/8=@dpdk.org
X-Gm-Message-State: AB4q+uG8tw64IFT/c2/tCYBM7vWG98DIJfA/5Us0l3SKeOw96X6E+865
 KAD4tnSzjYSf4h5XTi7vKcNoO3eSbrJkQvXh8UDz/tDwfnuQLCVsdDUkT8F6cy4jpa0=
X-Gm-Gg: AZFdTZdjuWN5Hd2B+TVyjMsFzcW2WV8LfsWEUifSaDOMXLu0lrRsPCuIvIN411NHZK/
 akLC17nuqqKgLXeSBwkf9RhE9EbjGj26G+bgQ/G5GoOwpwZuimbaYft1WStjrQooEIF1Nylvcso
 BEoitEzoyDzyRnmix+/lNt+5eFn478h/5RYAqgP4zRi2jn5cxxGhw7vaaQeopQhJFq0I7vIgCDl
 DRzMQ+0LHLTwf4J6CAMKFRb+9eXkLnkwuxy3eakFv/DSnIohCwWsGue4eM5rANWVuc7yYUlETJm
 07ofnNmkEQDqGtnpo/OpovP28IsA2jyHZLsMnfjJYB3mQe4sFkl4VDUTRa0jHLAmcdMkRiG7mfJ
 1JS/BHugNQtAGUkoYhkUvTJDD1jUQp3EteGi4aiPj34av8hnXqcelM2qgbobSr4OIx+NlsYcT18
 PG5Lg1SdPI3ZsfssSi/nkVLvZZ83IQdMxAi3dYPEdg7r4Dp5uklCyBG2/LHcwcKYYPT+00YoepS
 hincm33OcZBQ/02CSxTExwediiBqqLeLLQhfcg0I+WC/xio2Vx51WXGfWWex6mbfX4e334Ho5eS
 FWggyfFeln8iIDDdm/NlH01D8JhlIcydY+iB+3G7ZcVNjTzpX/bCz+YQVvnHOZzTSaUY9qD4POR
 QfWtj/jz4qyjid64m
X-Received: by 2002:aa7:8885:0:b0:89f:37a0:b2cb with SMTP id
 d2e1a72fcca58-8f274dac7e6mr24546220b3a.49.1798743855089; 
 Thu, 31 Dec 2026 11:04:15 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2d8070e1csm7158248b3a.33.2026.12.31.11.04.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 11:04:14 -0800 (PST)
Date: Thu, 31 Dec 2026 11:04:13 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Liangxing Wang <wangliangxing@hygon.cn>
Cc: <aman.deep.singh@intel.com>, <dev@dpdk.org>, <stable@dpdk.org>
Subject: Re: [PATCH v2] app/testpmd: fix reading peer MAC addresses from a file
Message-ID: <20261231110413.5aa62048@phoenix.local>
In-Reply-To: <20261230083253.20951-1-wangliangxing@hygon.cn>
References: <20261225065926.3841202-1-wangliangxing@hygon.cn>
 <20261230083253.20951-1-wangliangxing@hygon.cn>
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 16:32:53 +0800
Liangxing Wang <wangliangxing@hygon.cn> wrote:

> When using --eth-peers-configfile, fgets() retains the trailing
> newline, causing rte_ether_unformat_addr() to reject an otherwise
> valid MAC address with the following error:
> 
>     Bad MAC address format on line 1
> 
> This affects all multi-line configuration files as well as
> single-line files ending with a newline.
> 
> Stop at the first space, tab, CR, LF or '#' to handle LF and CRLF
> line endings and allow inline comments.
> 
> Fixes: d036e6a149b7 ("net: be more restrictive with ethernet address format")
> Cc: stable@dpdk.org
> 
> Suggested-by: Stephen Hemminger <stephen@networkplumber.org>
> Signed-off-by: Liangxing Wang <wangliangxing@hygon.cn>
> ---

Did a couple other related changes and applied to next-net.
Now handles blank lines, and documented the change.
