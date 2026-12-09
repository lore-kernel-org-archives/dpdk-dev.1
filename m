Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94381606A680
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 16:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=monjalon.net header.i=@monjalon.net header.a=rsa-sha256 header.s=fm1 header.b=lbauahN2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jPzfnVxf
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 8711440281;
	Wed,  9 Dec 2026 17:01:54 +0100 (CET)
Received: from fout-a5-smtp.messagingengine.com
 (fout-a5-smtp.messagingengine.com [103.168.172.148])
 by mails.dpdk.org (Postfix) with ESMTPS id 14A884026D
 for <dev@dpdk.org>; Wed,  9 Dec 2026 17:01:53 +0100 (CET)
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
 by mailfout.phl.internal (Postfix) with ESMTP id 1877CEC02E4
 for <dev@dpdk.org>; Wed,  9 Dec 2026 11:01:52 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 11:01:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=monjalon.net; h=
 cc:content-transfer-encoding:content-type:date:date:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm1; t=1796832112; x=
 1796918512; bh=VutQwFEsmQYRWx0463pkp9Q7u/SR/UzkXeCnYPXfg4g=; b=l
 bauahN295AvdYotXHEF2X56ggdJ5AZHgt6f8DSXPW1FEb2fefc4mLOGeE6nv9dNz
 dEvwE0BGozOBtNfl1xvwKqoBSVAfX0KTgwpkF+vrgmCJpdhU+OL5bxPOanqNZa29
 DwWxTEIITf138EDvlm3I5ymwN0yMwGJRnqBFggZI+htWTqWRLncfihzb+W3jXww4
 TM/AfpSYMVhB/f23SC97dd+BiH0fjRyLPCYfNYxzIlvRQ+9dng17QyLf9SdKLZCi
 Ru1mBLItUfb7D9KugvhnKIe8BkJkbUIQJmiDUtHiTxfjFaT8X1zc24leQDNbAC1q
 HcFwzQNOnmtSN1lZ8oJHg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:content-type
 :date:date:feedback-id:feedback-id:from:from:in-reply-to
 :in-reply-to:message-id:mime-version:references:reply-to:subject
 :subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm1; t=1796832112; x=1796918512; bh=VutQwFEsmQYRWx0463pkp9Q7u/SR
 /UzkXeCnYPXfg4g=; b=jPzfnVxf3YtCspBzBW9Co1azGWtCrfzWhWB20wkBIa7O
 95XpR3v99W063zMI/bXfq7wRqr1OLjVqbjHG666VNI+82cGxMinzQH+Mh2/Ijs5L
 aPYz+1/jrinbFGFl92VygXQb+4rXJaJipaSh0lnjTz1Ac8wGhLcWqjZHUI90LHNP
 4qd1iaHnw3ZvxnJ4OBRpNM4GEOTiH18Xz+3w8Txu8Px/mrS0mn7H8g51YG/HWb3H
 gTt5d1KRbxGPUAx8asckUxAeSOu9iY+P/Mk6b2FqOFv/w3EpEFkPKAfTULWsbZe4
 WxWgBL9Wq0nN00tx7yG0FatWQS5UEGnHsTQN1215Dg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=monjalon.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796832112; d=monjalon.net;
 mf=PHRob21hc0Btb25qYWxvbi5uZXQ+; rt=PGRldkBkcGRrLm9yZz4=;
 s=fm1:rsa-sha256:ju9tikIW0MundxqMus54kb5rzVV6jyHJXK8o3ynFAIcIOYZ
 Gf7t0YLFNu4TiDrWspRgHbB9nQJRzfZoHW8YiybUfzf/jaoK7Xl5UjA2DK+M4vsS
 lGh34ghroIHCgJEBQV6HkxOrCeHXYqiE14vDBcpwhH03Y6sXaPKxkxkB1Rm9RONR
 02tfIXVVuG2QAvhau266qH3ojJ5Ra6E9mlBPgiesW0QQnt6Hx7gwfCnQjjj6zUnC
 iNcbtJlKYFuNWy1lpjv7F0jK/F9v4cI8hEcW4CjVW91mfpOe0qrncUfMM6l3L3Rw
 /zwVChjQQAbfQMMM1HimAFr9VBSR4Li5TnSxapg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=10;
 hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
 message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:sO3+v12jcHthosQCAKoBATFKSD74g4pnz5zmx2DnXQQ=:Zm6nzu5XRZ9lw7i5KinEHrsca/S04vmfzJNBoSNKvAs=;
X-ME-Sender: <xms:b3sZa7gIocqUuiqFCTr-u-utToxUPTySuvJhy5dxVy-7z4uswapZ_Q>
 <xme:b3sZa96XowCvejoIauCD6xu28L3C43OrujbYQgOsRqoH-QEo8aoHS5UFrnnpOxnrZ
 jQOBQGjhCjQ6rikEBTdC0ap5OLLRm4gpmpTctl_N5mFsY42Y7J6d-w>
X-ME-Received: <xmr:b3sZa2Lqcc1T40tn4YyU3OUMfyz33WKvg_tl4tqG9AlM1GbDvWIDKph58G71WjpAdv771wDDsTp204yVb6A1AXzJXDI2>
X-ME-Proxy-Cause: dmFkZTEnQMSbEasmRJZThzUkgd0fiO8AnNkbmwu/JvZP6YfB8amu/uFzj9eFRN3MwP15Re
 T3K0mQ5XDly+YoR8KPZdef7EYy2kQMYUXEjo2R1BkEeMuuJdqyMnSBQC2PlYmtTSpY56Ih
 CWKdgIHyfnTpTG5q1dffNcDL6ia6ARjsxXG69f/owZZvVRlojrNmD3/KoCydKxtS3yXYCF
 ejvcEZEHPrSt1PV8AYZi2RnRHRWGrkJnSfdoFfUuuymIpGITIQeFI6rOoe470b20vqdUhe
 MDPTogkeMmwe1pI9zfO7ULEJoqHCopcAXSZUGK+MQGUN3FND9oqPzG2APjBMXwqcyzP3fR
 Bm+Q+q3dcbAoovqcVZHWcsbhMOTqyxC8nQbg0EVVh/u/BpVPZ3WjahDuCR52vSWj9LHhwf
 GxrynE18T9MlxgMTlsNDQEWXXP1wJ1KFLXtSZD5ResaHjtVIdvFapMUs6S1TmYVMPWi/9c
 Mzp9VjQ7mi3W18TLwC2ZtAvp++A4D03gPoeiATnPJ5xQTBEUkhZsb7//54okxLImfEZAG+
 M4q3wJXcb0J1Lk9k+5jGKqBZ1cswV9OL3Hf+Gcjmvn2PuhJffFrJ9X9KWcPPpPM+YFxiTp
 Dryd7eniMyVE3wrIyNUXvhQtyZL/CGX4wEs8fmFkmUZaj+3/y5NEEV2R/YlQ
X-ME-Proxy: <xmx:b3sZa1HsDIfctI0lqCxY9NCHziGZLFwTXYyMlhBovLk2p48WhdljEw>
 <xmx:b3sZa8XPn7G_P2jhs3vjiFML4VCildQtc3Anxig9LOJqLkBlrLAJQQ>
 <xmx:b3sZawj2x_3T2JuH3uNJ88auu5zK2I7pKJshAcTJSWbxahRvblGpEQ>
 <xmx:b3sZa9TmsxX_qPOi9vMfVwtMYjRaGhTSNQK4CYT23P822_v-tv2FeQ>
 <xmx:cHsZa7xL_Sd4xmGLrEnN9YqU1sNq-S_AvFqDbwGh-ZiFE_HhJkMn8PtF>
Feedback-ID: i47234305:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for <dev@dpdk.org>; 
 Wed, 9 Dec 2026 11:01:51 -0500 (EST)
From: Thomas Monjalon <thomas@monjalon.net>
To: dev@dpdk.org
Subject: [PATCH v2 0/3] ipc: improve message parameters handling
Date: Wed,  9 Dec 2026 16:18:11 +0100
Message-ID: <20261209160138.1144689-1-thomas@monjalon.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261103170717.1243319-1-thomas@monjalon.net>
References: <20261103170717.1243319-1-thomas@monjalon.net>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While trying to increase the devargs length limit from IPC messaging,
some implementation details were improved in IPC handling.

v2: convert devargs as flexible array, avoid its copy,
    and add more static asserts for all IPC messages

Thomas Monjalon (3):
  ipc: avoid copying hotplug requests
  ipc: increase hotplug devargs limit
  ipc: check message parameter sizes at build time

 drivers/bus/fslmc/fslmc_vfio.c             |  8 +++
 drivers/bus/vdev/vdev.c                    |  4 ++
 drivers/common/mlx5/mlx5_common_mp.h       |  5 +-
 drivers/crypto/ipsec_mb/ipsec_mb_private.h |  6 +-
 drivers/net/af_xdp/rte_eth_af_xdp.c        |  5 +-
 drivers/net/ena/ena_ethdev.c               |  8 ++-
 drivers/net/hns3/hns3_ethdev.h             |  6 +-
 drivers/net/mana/mana.h                    |  7 +-
 drivers/net/memif/rte_eth_memif.c          |  5 +-
 drivers/net/mlx4/mlx4.h                    |  6 +-
 drivers/net/netvsc/hn_ethdev.c             |  4 ++
 drivers/net/sxe2/sxe2_mp.h                 |  4 ++
 drivers/net/tap/rte_eth_tap.c              |  5 +-
 drivers/net/virtio/virtio_user_ethdev.c    |  4 ++
 lib/eal/common/eal_common_dev.c            | 52 +++++++--------
 lib/eal/common/eal_common_proc.c           |  6 +-
 lib/eal/common/hotplug_mp.c                | 74 ++++++++++------------
 lib/eal/common/hotplug_mp.h                | 15 +++--
 lib/eal/common/malloc_mp.h                 |  5 ++
 lib/eal/linux/eal_vfio.h                   |  5 ++
 lib/eal/windows/eal_mp.c                   |  8 +--
 lib/pdump/rte_pdump.c                      |  8 +++
 22 files changed, 166 insertions(+), 84 deletions(-)

-- 
2.56.1

