Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A61606A322
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 17:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mRku8/dM
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4EA56402E1;
	Wed,  2 Dec 2026 18:27:04 +0100 (CET)
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com
 [209.85.216.54])
 by mails.dpdk.org (Postfix) with ESMTPS id 776BA402D5
 for <dev@dpdk.org>; Wed,  2 Dec 2026 18:27:02 +0100 (CET)
Received: by mail-pj1-f54.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so6326438a91.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 09:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796232421;
 x=1796837221; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=t8vxUjdC4wBsRON3yZ4hJs6FiabRvDg/DX4XnOkx5vo=;
 b=mRku8/dMlp0fmushc92zXlmn0wjquzVNurlbMkIDkFzWSaGZOEgcG6XOWoPjxgNWnF
 6/PhPB57TQhkI97NbR9y0QZE/46C12S+8wlbbfp2aT1yT1VzeT8xo9CkwqKZzd1fPFEJ
 6fTzECZVwyPSrqvBPzby3vxrwL72krj/Ut2qPsGTJnZO9/7CSifu5LVMru5hQI+tH4Lb
 bMs36HXMX7+xzvzzUw070q2XMizzyvVExB09gy4OjDXRjouh9U6feoa5FmmUh7U7haxC
 gJqXaBfkfiafwZUHo7TR4ksIkn83hjdm0j8GM5lTO4aLraNnJDZEprrXG58mReek3l0V
 fqmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796232421; x=1796837221;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t8vxUjdC4wBsRON3yZ4hJs6FiabRvDg/DX4XnOkx5vo=;
 b=zcriiRKHMu3cST3JE1OHi2kKN6w8qDRKe8Ho3Lqv055gO+xMVM+u6NTcwbaVlJci6e
 WghvyBYwAEQi3Zgwk429tWKhIj8Go0HM+Ftk/9VpBsCXHFqY+Vu6qZKw778hjswcT7bQ
 avPikteKrnge2EMcm05R+uK2MuGy7GJu8uqYN7s1sT0kEKxa8ae/TUUwYtCLMP/OcULO
 A89c+8k5HLgRPwZsB7yeUN3+zZeAjrIO+O65GEP7jTGt7Xxz0Gc9drJs4+Lsle4iS2cW
 8Qg6cHfCUhrToHIjwx9tk8oV4Q5uYZhXl/Kdku6J7BlU5ilfTgCXqEy37GTyHe+ferfY
 T7gA==
X-Gm-Message-State: APuU4Z82/VKXnfKSGIipuLihPTYGEiI70o4/XkWnGy9puB3WOXyhUsdy
 XFLjqlMSXp+WRstvNnl1udWxQcbPAasQEqtBLlX6m5mevBjML2ndl1DKWTZRCrjOaww=
X-Gm-Gg: AZFdTZenzWacvEAsXtBcB5/V8Mp72HjtxYgoJuSg0UNBi0DjrbjLcPif4mFoP7RJ/hJ
 3k4EiG5CUDcaNJ3fwDOeeM6tOfz1g92arL3LgCC1kLQBFWpD09G8fZHmXYGc+pWsOCkvDVCdAV3
 SH3aF99u7pDNHB4rOtK6vmll81GqvA0OM3QPlYCO15HNq/sznYJlAd55lT+m5JKRH0REpj27Uz2
 2JlkjrTl0wcXG30+ICxglKzeRRLBZm103zOwqsqLj6k4+E96Si3qR6l4ur4nbKYiCMwh4fSpFR8
 0KIbKTilo4CfQqFiSTt4zzw+cmTJX55RaGwB+8ymHacGAaJQ2bhOe7DGmIYRKxjluS2G49hQUsy
 ao3Q/FGnKxzk7po5Zl8RLRcLyhm6Sc3gJ8tWmOejdiH34fnBDeusOgMV3zprOrP0A2Joe7+xyWt
 L4agH8EkDFDhnDZO0yaFIh625a/h99gtPhiKZbL+Wzdh3Thj6PwCP1x6rMB6y9zjUwnLHUwHVcb
 0X59xvsT9HeE+ax/F81692ksxw1z6C0b7H4LAGautvsdR6LO8blyDcqpRHfcLzfTyRuTp+a84KQ
 KVxdo8ROEe4xL86e+l7T2BrBABArA2ORs2IY7YetXy3BpN+oEvF4p1aiJeqeMyf2kbJlHbN/Dje
 66WMB//A3YyW5yiU=
X-Received: by 2002:a17:90b:4e83:b0:3b3:ff70:4d06 with SMTP id
 98e67ed59e1d1-3b41c9b324emr39705515a91.16.1796232420801; 
 Wed, 02 Dec 2026 09:27:00 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c798cf6bsm113448a91.13.2026.12.02.09.27.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 09:27:00 -0800 (PST)
Date: Wed, 2 Dec 2026 09:26:58 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Scott Mitchell <scott.k.mitch1@gmail.com>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com, linville@tuxdriver.com, stable@dpdk.org
Subject: Re: [PATCH v8 1/8] net/af_packet: fix frame status memory ordering
Message-ID: <20261202092658.502c0d67@phoenix.local>
In-Reply-To: <20261202171804.50287-2-scott.k.mitch1@gmail.com>
References: <20261201222405.88922-1-scott.k.mitch1@gmail.com>
 <20261202171804.50287-1-scott.k.mitch1@gmail.com>
 <20261202171804.50287-2-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  2 Dec 2026 09:17:57 -0800
Scott Mitchell <scott.k.mitch1@gmail.com> wrote:

>  
> +/* tp_status hands a frame between the kernel and us; order frame accesses */
> +static inline uint32_t
> +tpacket_read_status(struct tpacket2_hdr *ppd)
> +{
> +	return rte_atomic_load_explicit((RTE_ATOMIC(uint32_t) *)&ppd->tp_status,
> +			rte_memory_order_acquire);
> +}
> +
> +static inline void
> +tpacket_write_status(struct tpacket2_hdr *ppd, uint32_t status)
> +{
> +	rte_atomic_store_explicit((RTE_ATOMIC(uint32_t) *)&ppd->tp_status, status,
> +			rte_memory_order_release);
> +}
> +

For me, it reads easier if you use __rte_atomic which is alias for _Atomic which is
the type qualifier. This is in a bunch of other places in DPDK already:

/* tp_status hands a frame between the kernel and us; order frame accesses */
static inline uint32_t
tpacket_read_status(struct tpacket2_hdr *ppd)
{
	return rte_atomic_load_explicit((uint32_t __rte_atomic *)&ppd->tp_status,
			rte_memory_order_acquire);
}

static inline void
tpacket_write_status(struct tpacket2_hdr *ppd, uint32_t status)
{
	rte_atomic_store_explicit((uint32_t __rte_atomic *)&ppd->tp_status, status,
			rte_memory_order_release);
}

