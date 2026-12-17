Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50566606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 06:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k+1loLy7
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 69D5E402BF;
	Thu, 17 Dec 2026 07:17:27 +0100 (CET)
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com
 [IPv6:2607:f8b0:4864:20::62e])
 by mails.dpdk.org (Postfix) with ESMTPS id 4337C402A4
 for <dev@dpdk.org>; Thu, 17 Dec 2026 07:17:26 +0100 (CET)
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f4f5bf835dso3355975ad.1
 for <dev@dpdk.org>; Wed, 16 Dec 2026 22:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797488245; x=1798093045; darn=dpdk.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JFJxsFP7Be/meDVn9etBERE/4y7mTka9+8ZvXfYekzY=;
 b=k+1loLy7qU+lk0/NusYDLSgSDEpOELNMZ9Y6yQRNZS40cXN/rzFbmI5j0y6tgZo2jy
 OyRBMgyoQTFpkT8YxYz6KP720JrhFUx08oUpGtAN5hK6wZ3+R5KW6JVBBcmiv05AdhHK
 gdwK+TNBA+W7qD6hGHMJbhVWXk7RR0VaPvXvpf6hxyg+OdkMBw/WlFy+LZ2nKU7B6CR2
 sUTDmMzBxwcO20jYh26qVaLMWWywO7yYbxlEYQoLXhp1wCs+DPWrBCol7UePogQRYqF7
 XbHPkws7Z8RB1b/+wyk/jNZ6wIXOHZcBzrKPw10T4yvsfdd0woa1toEJpVsu4f8OWVBx
 HCcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797488245; x=1798093045;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JFJxsFP7Be/meDVn9etBERE/4y7mTka9+8ZvXfYekzY=;
 b=AEZWGv91oHfeduGxjRFkcPx05+F756+Yu90MKNZM975gN7KWwYjHOPhmL4pp0AErSw
 3tKSkbXEGGcn4tLtuWTBOtKScUNtgbUoqvRlMVzUl4mbgRsdV9yjimE+1n1tGN8usewp
 CDCctJ/0O7jflogj3xaDTBJYfXqt5lXQR/18jZU/SdxTH0bwktlKUdI3jMXZOWh10nPI
 AhSRmpIGvCvhmQBsbgJI+kp3Ya+2SeTIhkMdUm/RLKPKGVkNzFV4l49tPRyh2GwQQJjF
 wHvRAXepbCvmJYUCbKxJyfxDdx4T8xRiRQ6EiZJXJUpBY+EjTieKZIwbQLFP9q8Lr8+4
 dHLg==
X-Forwarded-Encrypted: i=1;
 AL+hErG9Dno/vm0gZhaytrkfFO0T+5JkXstu1atTmg2XX0s5hjMbrDyYus9Z5eK4C1PDXY++PmM=@dpdk.org
X-Gm-Message-State: AB4q+uFLyy0I4INZqWR3+y+pqMmrR82BjUVW7YZpg27u1tNF4E6qAL3u
 +rvgjOYzL3FdDV0G56e6SYxsuG7k8Kc9zaTu52GeganRqMSucKekGNHl
X-Gm-Gg: AZFdTZcujaTUkBE8s+ky4KSP+a/9+2xoEEFmdxbW79/3cBVOQDgHq72R5SG2+15DdWX
 zS68zuWkNCFDsTpk9iLBQ/6imLevjPklXWCgaxWDcCd4avVnPyuWhEh25jGl5NgJC307H7HfGA4
 Fwre3SRjOPa97KpyNI2SPlccWJ1ZDfBsaZfc+oyZ2aO2+DETSuRPw/uLfzpSpsXZZ7NOjXG4bt3
 NUmi2Z1eDDHkqFD3gyS4IX7/Q8mn8Uf2HdfgOCxmv5A4fycJpc6n0TnBkkonTjWRaT2s3g/ygsV
 Lnq4AFNxY232XlZOiggIV6dph2BU1JI/CRLlUWlqoQI+uZcqQCwse7XPIoTG4d49uQVUG7GTw5M
 niupfHbb/wY5B1UPWyN3FPHFKVJjDeNZrTLk6Al3fHkWEnvFBqgI5AuCWILX1aGqjxxugWB1mDg
 obvagFvHioZYJcM4FtBRE+56cOKp5192Dz0PjhqHfo5VU9Prpg1dUQX0FYwviP3LCd8z7is41WB
 Xt6AnfspXa6rmMrKhEngp8YZzBiih87+py0dDItUatCLxjsK5CcbjPuPkNB+zZrhGU/scpHMN9o
 O0P0VCpr8oLUdUfVtQXN3jpdvPc/YfajZ0h9OAxr4hsXhNIgKYOFhcVgCf8Qx4Lp8+g3aDssLxH
 UpcWcXgQjaWlB9nFrtH14s0Z+dPZLCH0mds210dSpumo+rr6uUwi4c5IANBHjLuc=
X-Received: by 2002:a17:902:fda3:b0:2f4:9af5:4b9b with SMTP id
 d9443c01a7336-2f548b551demr7939235ad.47.1797488244522; 
 Wed, 16 Dec 2026 22:17:24 -0800 (PST)
Received: from matrix (c-73-222-131-163.hsd1.ca.comcast.net. [73.222.131.163])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f52a5508b5sm32536085ad.34.2026.12.16.22.17.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 22:17:24 -0800 (PST)
Date: Wed, 16 Dec 2026 22:16:52 -0800
From: Kumar Sanghvi <divinekumar@gmail.com>
To: Bruce Richardson <bruce.richardson@intel.com>
Cc: Thomas Monjalon <thomas@monjalon.net>, dev@dpdk.org, ksanghvi@zscaler.com
Subject: Re: [PATCH] kernel/freebsd: add NUMA domain selection for contigmem
Message-ID: <ayN+VDFeQIvXddUJ@matrix>
References: <20261024174117.804304-1-divinekumar@gmail.com>
 <ayJynG76BVe3e27M@bricha3-mobl1.ger.corp.intel.com>
 <ayLSEw+xXLQWu27W@matrix>
 <ayLv3bByaGAbEcYp@bricha3-mobl1.ger.corp.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayLv3bByaGAbEcYp@bricha3-mobl1.ger.corp.intel.com>
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 08:09:01PM +0000, Bruce Richardson wrote:
> For simplicity - as I took the simplest possible approach for
> multi-instance above - I would tend towards keeping the single contigmem,
> and making the following changes:
> * for input settings add num_buffers_domX sysctl values to allow specifying
>   per-domain counts rather than a global one.
> * for output settings, have the kernel module export hw.contigmem.domain.X
>   for each buffer (like hw.contigmem.physaddr.X which we have now)

Sounds good, I'll rework the patch along those lines: loader tunables
hw.contigmem.num_buffers_dom<N>, taking precedence over num_buffers
when set, with strict per-domain allocation, and hw.contigmem.domain.<i>
exported for every buffer. I plan to derive domain.<i> from the
buffer's physical address, so it is also meaningful when no per-domain
counts are given and buffers are placed by the default policy.

I'll keep the EAL side out of this series, so it can follow your
multi-instance patches, and I'm happy to review and test those on
dual-socket systems when they are out.

v2 will also include a small separate fix for building contigmem on
FreeBSD 15, where SYSCTL_NODE_CHILDREN no longer exists.

> The big question in all designs is how much we need to keep compatibility.
> Are there any cases where we do need to have DPDK apps built against DPDK today
> running alongside DPDK apps linked with a future DPDK which supports
> multi-instance and NUMA? All thoughts on that point welcome!

In our deployments all DPDK applications on a host are upgraded
together, so we don't need old and new versions side by side, but I
can't speak for other users.

On the contigmem side, the changes above are additive: an existing EAL
ignores the new sysctls and keeps mapping buffers from the start of the
device, so it keeps working on its own, but it would not take or respect
the per-buffer locks of newer instances. If mixing does turn out to
matter, one option would be for contigmem to export the per-buffer
reference count it already keeps, so that a newer EAL could skip, or
refuse to start on, buffers that are mapped by an instance that doesn't
use the locks.

> 
> /Bruce
> 
> PS: Overall the best longer term design for BSD memory management would be
> to largely overhaul it to be much closer to Linux, such that we get memory
> mapping on demand from the apps - i.e. no need for explicit limiting memory
> via -m.  That's a bigger job, I expect, and one I haven't looked into (or
> asked AI's to investigate yet). In an ideal world, other than different
> device nodes for mapping, we should have commonality between linux and bsd.

Agreed.

Thanks,
Kumar.

