Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E39DD606A336
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 17:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J/UnC34N
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A1432402DF;
	Wed,  9 Dec 2026 18:29:31 +0100 (CET)
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com
 [209.85.215.181])
 by mails.dpdk.org (Postfix) with ESMTPS id 6DBE14028E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 18:29:30 +0100 (CET)
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-cdece95eca4so534780a12.1
 for <dev@dpdk.org>; Wed, 09 Dec 2026 09:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796837369;
 x=1797442169; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aKd/Se6YHvslCSuGxSddOVgFmnJCB2ZlLWpQNm/4Uq0=;
 b=J/UnC34N6wwCD5/q0cuRcsnm6ZwAsR/g8jFdFzq5AL8Gf7VetECUdXVpCwxO4TE+5n
 /YgwARt4FZIFJ8d0vN+VCTcpS9VWlCq5AO/p6+tWaF0DZzs61ZWdB8m3p8wn5PfAofof
 98OdZdjAttZBs81q5Efyme0ggQzhqBq2Y8EC+dhFqNMcXVVBHKHq6T9c+gd3e2gOCovi
 NuTOevg0TGjj+uL7KEqgq2cONE6suS6VqHIK5yYxNqeaUTPaan1OGw7xXftsP9mvRM2/
 k3Z1jc9rSa3s+h+t097oMtGAm7e4ux630rSwjztDgnGFbrd5naMM+OFUNM+TF7wHHlrE
 MfOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796837369; x=1797442169;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aKd/Se6YHvslCSuGxSddOVgFmnJCB2ZlLWpQNm/4Uq0=;
 b=2agD6/SSkEByjGA+4l5DgbDuiCYJ/VkKwt2I5z8Cv5P1lH4l5ZLu80oFFKooO+6OY/
 ycCYGwLhqyGItNIjNg08iir4+RV0Wo+GTmYrRu2MBo02apVeFn7k3bctcmdujGppV9rJ
 KSZpeJgkU3TobqXPqqLIbSLMtsii4XAbw4a0odGSLq3fQxzjH++7356KHZmpTVsOdipg
 I21WiRryhGb52AfQd6zY1s5obhRM5s2MGFsiWVSjp2B8YmX8neIs9NV68R/Tms+UwG1k
 XZ+LraqeywprH8DkGvY6GovdlPPwXJsmZV2nBjamB2X+2fqeYWXK258gd8nfOtvNwE3k
 tP+g==
X-Gm-Message-State: AB4q+uE7PFwumiIV9ZV7vbN39zYL9dMZ48r2KryRBMyBo8eMlFuTXGx/
 oP3B71/HD9fgGkd32kpm7a+peoDB6KXupUvk9MWWH/mvFau0MILRYXaKET/Px6SGunU=
X-Gm-Gg: AZFdTZe5PKohPbmV9R87QuN1UtS+3XGFyukW/qJSBVXISKukUFMFI2shCTAUKhqGTq5
 lNV3xyoNlU2p71OUOezbHTncvO4AA/ex/TokTUP/xiB7aRnUxTtCHZyMfDgaC6fdgr66cPMtud1
 K6yatrl/rFNqjeKwsl+CZ6LO264ZaOaaVlueuwrCHj838cfQPhXP0fxApa7XCc67jTQxEV+NC8h
 UbkT0WQXAuyt2bpGEjItWIZJShE0tjo58FQIVoWBimGjAUuL95zZoeP4wUUNNfHLM26+/KWSAKZ
 Q+88lD3hC6eIK83evQwSCJkODTZuhyzWN2/+/wC5kTlqFC3ryNWvO2svht7DZap3kme7eEvvd2o
 +f5guesI/Ir/Yn9pEIQq3hCMpSiQgr1nqIE3EXqxPe0BEv1U9yNNvjNk4jxDwF5cq9BoGXPRt02
 NVon3c3iLyKnpYcGU3PmbEeHL41qkBoIGVZN7tudFPHH8poRLMFFio1RhwSgza7mbnicOMDpB45
 bxusv/0yaQY3ZLUOfV+MSzYfGeBQUHOeExW5S1TIyS144Gl9KjM2vr4E1HEOD4SwsUjWZKXqbG/
 CuPV6rxvqwt4/lEkRHoi3ZxPEB2ruNsNMfl/45p8nbJMujt//s7h6MuEM0R0sE8bn00Srw==
X-Received: by 2002:a17:90b:560d:b0:3b4:ac3:8af2 with SMTP id
 98e67ed59e1d1-3b86f6bab5fmr3072670a91.27.1796837368808; 
 Wed, 09 Dec 2026 09:29:28 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d357b68sm131280a91.6.2026.12.09.09.29.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 09:29:28 -0800 (PST)
Date: Wed, 9 Dec 2026 09:29:27 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Scott Mitchell <scott.k.mitch1@gmail.com>
Cc: dev@dpdk.org, thomas@monjalon.net, david.marchand@redhat.com,
 mb@smartsharesystems.com
Subject: Re: [PATCH v12 0/7] net/af_packet ring and Tx fixes
Message-ID: <20261209092927.534b0024@phoenix.local>
In-Reply-To: <20261209063258.56468-1-scott.k.mitch1@gmail.com>
References: <20261208082459.27417-1-scott.k.mitch1@gmail.com>
 <20261209063258.56468-1-scott.k.mitch1@gmail.com>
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  8 Dec 2026 22:32:51 -0800
Scott Mitchell <scott.k.mitch1@gmail.com> wrote:

> Fixes for af_packet ring handling and for a Tx burst that could block,
> then a Tx cleanup.
> 
> Patches 1-3 and 6 are fixes for stable, and 4 tests them. 5 and 7 are
> not for stable.
> 
> v12:
> * "add Tx checksum offload" is dropped; Tx checksum offload will come
>   as a separate series using PACKET_VNET_HDR. (Stephen)
> * Datapath Rx drops are reported as ierrors; imissed keeps the kernel
>   ring drops. (Stephen)
> * Probe reports which ring parameter is invalid, one message per
>   parameter, and the af_packet.rst paragraph on frames and blocks is
>   reworded. (Stephen)

Applied to next-net
