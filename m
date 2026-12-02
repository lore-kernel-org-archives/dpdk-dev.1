Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED3F606A322
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 19:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OqWfBdU9
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 23940402D5;
	Wed,  2 Dec 2026 20:11:41 +0100 (CET)
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com
 [209.85.217.51])
 by mails.dpdk.org (Postfix) with ESMTPS id 318A1402D1
 for <dev@dpdk.org>; Wed,  2 Dec 2026 20:11:40 +0100 (CET)
Received: by mail-vs1-f51.google.com with SMTP id
 ada2fe7eead31-7d2d95c5d81so118271137.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 11:11:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238699; cv=none;
 d=google.com; s=arc-20260327;
 b=pLwjhpBCy5jR9v55kwwRs8R4Wz/yNYfGyL8FLXTb7i6SYWh3uxijcvrFSxzYGtIQvy
 jiPYIG2z1d27LDjJnm9nyPnQn/6wdpqQGMWNx15De/YFkzySqj0l4URSgMLPwHQj4Qqc
 keFWX2wedLuuQ9dHoj8a5QUnM7Cgq4fZMhh1btx1ulW6ceUbKUW8o8KeM38K8EZmlOni
 Pr+02+yqUlds/nHeUrzH+VASIiL3I3XAFkaomSrKMWSe0m64PdOebqw8phmErAbeiNLS
 vPyvWt3JuC7f7ESM6VfkAiz4nmFXr9k33AR6tZNZIZ427c5JXjshBO4NZu1fJPgMFVLi
 KeVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=qfWH+2OLMArx8jpI4QBhbOJ3FLiNmCj+YWp1+ajyG7s=;
 fh=2WjViije9L75ewcOOVpsLfAZ6FrYuF9HjLaIm6fTOd8=;
 b=ghrBHfWnhn9Nd7hvpJOHmgcMHbbYLeE9+mUBSwZRv85q0jX+n1DRFr9mDz7YqL4HFR
 fGEKfi93MIwn6SdsuNjXzN73QYPASb1jRcS1DmOfOWB+8RyBneElJ+7DikRA5aYsBjSR
 JDokV6e3wJI+LxEwyh7LNcHAwz1brcmrZQml7n0hhdkV5dSfSRQG5pqsYGgoR+KCyjhj
 3J2kliSPFPy2sWzBKTwKpg78dTqS5aiNtYNtJEyxb5ZTuDa+F9XkrMZUl/0A4QzFf0ZC
 jYttKv1lZ6RdAowr1mnlfUt9WFsBdzJ1AjKv2dkLWMEMhcD95bz36n1rkZdK7Ej90x6S
 /Rsg==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796238699; x=1796843499; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=qfWH+2OLMArx8jpI4QBhbOJ3FLiNmCj+YWp1+ajyG7s=;
 b=OqWfBdU9WdGeOB+sDtB3DIRe/Kua5JnOm2ttcFsZ0L+L2YugflU6mPwaunplsDWb21
 /xw/XNH3i7/Vd9Sg//5v3D/SDJrNopnpc6Ri61noGYV9FsuOUI32csmXkXIEZWb0tucI
 3KDUJvJ5jea1Epop5YV8GTjE3lfrjh7mAoXuWISI4c0ppZYUK9/LRvFYe9tkrCcUq/4V
 a17BYGECVRu8cSAn9FJi1CzFPzX6EEdJ4c7bpP4lQlBHlpEMsZegH1ft0YWibR+RtMHK
 e5msdTdlEaP+/zoEPx6oeqw/O0OLyzNnkDWHags9nuLl91RcdC/10SxlKi1Jsdhv7gI0
 GO9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796238699; x=1796843499;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qfWH+2OLMArx8jpI4QBhbOJ3FLiNmCj+YWp1+ajyG7s=;
 b=yRFf1kB4KoqT42OcqJ3bgJ5lMXac1DiWBGNrNoPD/f6MVKF/89YMriXHOySwQw+fNv
 8N0dUBgUnWtZ5nnnMmeZeWfqPraR+f5xJ0KDAcpQrC3J4qESSCXGpUMupROCFaEotOpX
 kIASqNsPfvb0GgG1b1B8Bwgk1pdZhwyj9Z244/4DDlQqQ4cewpEawOoJyg0YofMBu9EH
 X8V82g7M1PqV9hmfC0ks4an3oIrXndoRqLtKdFB6MeSf4zLkLFLckMzO52gxfw/YngWw
 F8gl6PxIs8P7vCHjChKz8qF0BaHuks3k3mweHaPhbWxf6JOlc3VkMsyFKwhvKe/LUcFq
 TR6w==
X-Gm-Message-State: APuU4Z/LTZTZ6J1slT1BibnBhjTbhgyTOu07C9gifIWtZP2hWcw6Sqkc
 AWe+OlAR8U9hKEVsKN7v7Yp60v0IF2aZh7GfKa4wLJ3dF1wGizsA7Cit1UtxbUCkwYd0egYVKX7
 mKtkJm7SdfMFj3mqp+7UHzD50wVuhQIg=
X-Gm-Gg: AZFdTZeBZULi/qYCEJHXOACaRlo89K3ZKnjJgkhaqjyFD1fA3dEM3X7mS360J2jlTFp
 1HZRwCijkgEyDc0BBv28BdYRZw1bJIeNqutlU+pm9cmdUudU13d/NxKpufI/YFV6qJvPaIved+2
 cIGG/aYCk5NNjrhkVDs417VfJhfhaS1j0q/ZJPX26AyVMIydk6OGoJxtvLb4g3nGtogHUzMo9cX
 L2Z2b5o+givwQSwkP37Bvm9oDuSBpEX/LH3rfPVawNa9Z9yc6BXVNpPhG8aS6PuLw0onmkD5Hbp
 msFTLeFenypZj+ovYvQrnA1Ftsy8BkQFyVnbmgLbZE+qVf4bjbxRgWmqdMK//9ErttDWThripnI
 xJENNpRrXRQugBTcNsqw5hMriBgPM45hS4/UGVOQ3Sx0DDu8IKDOjNr3Fbfd2LSFWIc8XduUHvp
 pzTLzqDYaW9OMBd/+UPrmSR7wTCcxwStEBl8dUzVKkfxQCrInJg0vy+Zo3ftUWb/Ot+yZ/Cakh
X-Received: by 2002:a05:6102:5126:b0:7c2:b741:2391 with SMTP id
 ada2fe7eead31-7d6dba096cbmr20163037137.30.1796238699003; Wed, 02 Dec 2026
 11:11:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201222405.88922-1-scott.k.mitch1@gmail.com>
 <20261202171804.50287-1-scott.k.mitch1@gmail.com>
 <20261202171804.50287-6-scott.k.mitch1@gmail.com>
 <20261202092910.2a2fa186@phoenix.local>
In-Reply-To: <20261202092910.2a2fa186@phoenix.local>
From: Scott Mitchell <scott.k.mitch1@gmail.com>
Date: Wed, 2 Dec 2026 11:11:28 -0800
X-Gm-Features: Aa3M54rscRxtXgjeMstJf6S9Di8rOCtA9cGs93afHl_2nC85N_uegpt5UcWZu8g
Message-ID: <CAFn2buDrjiusyx5LfUwbTmtS3oVy7nZNdLZ7R8RjSWAq7sJReg@mail.gmail.com>
Subject: Re: [PATCH v8 5/8] net/af_packet: reject invalid ring parameters at
 probe
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com, 
 mb@smartsharesystems.com
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> That message is getting to long. I would just put in blocksize and framesize. And check the doc file
> that the constraints are there.

will fix in v9
