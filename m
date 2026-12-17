Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6373B606A31D
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 12:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipokif03
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 53F71402C0;
	Thu, 17 Dec 2026 13:30:40 +0100 (CET)
Received: from mail-yw1-x112e.google.com (mail-yw1-x112e.google.com
 [IPv6:2607:f8b0:4864:20::112e])
 by mails.dpdk.org (Postfix) with ESMTPS id 1E398402C0
 for <dev@dpdk.org>; Thu, 17 Dec 2026 13:30:39 +0100 (CET)
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-8b4e04eda5aso4894437b3.1
 for <dev@dpdk.org>; Thu, 17 Dec 2026 04:30:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797510638; cv=none;
 d=google.com; s=arc-20260327;
 b=YmZN3HlyITL/pSBgbfiteLD36G05gnqpOmtCWyyvYw4NFNsOzpiNn9BcIek5BEbVtZ
 0jB7fc2TgIuKfAgSB14LQHaolq+N6ocw6lCFu0+skm8NJHHmm2xb5xw5qXZEu8RLiM53
 m0rNKIk6wf7J6xCEPH8p9RKS06veaLX9ay01h5ozsccKD4Jsg9L7DBKBjSQlhX+cCxtj
 t5tQaWRTLQueqNpsigUTx+c9CNnRgFmjcN0AqchueWliNE59uueIuB3YIITtBlwPQhGw
 YRqVl+JRiwJJ1ycHey2+pUWbaOH0Msqd072u2riKpBHMKwFD2kPloWcUIjF6oTcDzVop
 K1UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :dkim-signature;
 bh=u0n7hjvHitPHRBxse7oKHt6qTYPJ2J20Y5eqNjrpdzI=;
 fh=eUqWHLlhrxpykrabbQYbmT5B5FclN6p18glcXqrZikU=;
 b=j9iWd/Dtj1LhpHcRaUCB2RLJyRi+bsPnEE6/8h4KsalAdMbiGwOELVsDReo06dofKM
 OmcP1j80rFg2aNPn5O9JZbr6+8ZhHM7zig1i9hWc5qKVoKsIPZACyGHdfNJk2zXJ+ruh
 GN4SIk1CPIiw8YaMdPR1So/nfBuraY3Ia2lrF44dsN8RudpJIrzIXPkm/3X28LKd22Lm
 RIsYjEez/qlez/T/sUse1J9lwXH0S3bx78lQH3JDFMZB+cL3pjqRYQciu+7D99XTAcEn
 Ox2A5B1IFZzPtSDwxDSghsfcIecJ/60M5MnakWCwQVORmWgEE1x92gRwzpecVOa+Q2oc
 IhMA==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797510638; x=1798115438; darn=dpdk.org;
 h=content-type:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=u0n7hjvHitPHRBxse7oKHt6qTYPJ2J20Y5eqNjrpdzI=;
 b=ipokif03xMXma5wqS4sC0czCKn4mJaZoBfhNBKa6jpSbRu6iUNhtRv7iCt+EDdDtZz
 bXUuvEBCKl9RQ9Lh+B0xU9YU7cvc3mp2jAmV8NP+GlDDI3Br1Oe0n/wrAV5WOoW6ZgfY
 XVKmUqHYc+o3a2s9/NEo6LkzHy7lDySMwcliqzvK0SvAAyKpNMVN+ddh5AOCDgEFPxL8
 mG2oaqwedxhSfluh1XzgexqNLbLJ9+uqwPU8PTJFjurNDJ2rcP1qbzp03F3c99wpUjcy
 hogs+9cxDv9uynrJpnm2tMp3OpUWNLQKCHpUSsAQA3h7KsM4U7121+N2nBwluO5M/sQm
 bKag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510638; x=1798115438;
 h=content-type:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=u0n7hjvHitPHRBxse7oKHt6qTYPJ2J20Y5eqNjrpdzI=;
 b=qyt6hbVjkO5n6jPyqW1G//x1dpg9CqVoqYMufoMRyusox/14Z5E3+SesWl7JHueDji
 KF6z07/rS3B37QUGSwE9eDmUcC4oLWprXtTLu79qDTF30nHdfO9KLFsTAupu/davexA0
 WbZCABdubPCG+o9ZroxACSySj4aGB2nLfKjiHJsPax4ZQA2hxTZRZsYDWx5CST9vFqUM
 Yf1bdEKZ6kSjing36/BbXOinhwykA7qvJif/psa5lDrsMGBHuPzqLXEiUtqFRmdfrn7R
 CRMSmFAVeiWZSSUYLNI5PzkA4GfZKxlEIbod9sZIIGpE2O9z5efYuswF96PVATZpIPbO
 whdw==
X-Gm-Message-State: AB4q+uF6P9Onk2cR7Jey9CGNdqxYxgFg46lcPzS70oB2DikwbYxbuzGp
 h8FIyMaKTydY+VyxaVd3IUn0k+FzD606JGuVjIt1RJioIzVx0YaujWN1YxPVkelQPPIYQwpiagf
 AkE1wWSuCOJfnFFSNBRmqmn30up0uehi+4SB6ZYU=
X-Gm-Gg: AZFdTZfgS0gZQrH4X87491txITl+BT21aWkkC/P6/uz1CP2+HwOH4MXz1Cy8zi2XE/c
 Kkqbb8wQRgjUS8KGXEyZ82p1vZaj/rtKC0gymrh4+AUePzsJVyLcICvLLojG/Z0G2+tAZi20+eE
 QGsb46TBrbwsaf5GZDqSzEACRoY2KKYBGyNZiCniUleMX74PcS+E+smzevPJW5cKtN153HPW5DF
 vNQDsLYGLeHytIBIbLLBeFre8BvyLo6h7Dc30b46OurPOAts9JOJVMoG0Wr/WSyZMXVSxg1Har5
 cWO+u5sHvZSfJb3pdcyWkT4FI7TG6ZYZ8ecaSgbCNVBnR+Cj1eDLAQtJYp9QEwKDRh8GxrvT1V5
 ERoNlc7Ebd8aWCD+aNChvsfSdyEiEnWPD8UJ2IVk5ZvaeoaRD1McEctVzN6o=
X-Received: by 2002:a05:690c:4ca5:b0:8b3:7621:f695 with SMTP id
 00721157ae682-8b7d89e0499mr6533007b3.34.1797510637601; Thu, 17 Dec 2026
 04:30:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216114109.82220-1-amiyaranjan.mohakud@gmail.com>
 <20261216182208.96761-1-amiyaranjan.mohakud@gmail.com>
In-Reply-To: <20261216182208.96761-1-amiyaranjan.mohakud@gmail.com>
From: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
Date: Thu, 17 Dec 2026 18:00:24 +0530
X-Gm-Features: Aa3M54pT4xdenqCYyr5uqCIdJ9qmOn9WKfXQOoWBHCBF6qezipvG1OSi5EXvWec
Message-ID: <CAL+mCpNQErhU2mvUeamYt_farsH2nNP8qGOp9_xPXypmjA0RXQ@mail.gmail.com>
Subject: Re: [PATCH v3] net/mana: fix port teardown in PCI remove
To: dev@dpdk.org
Content-Type: multipart/alternative; boundary="00000000000008c9810662d38fc9"
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000008c9810662d38fc9
Content-Type: text/plain; charset="UTF-8"

With this v3 change  [PATCH v3] net/mana: fix port teardown in PCI remove
<https://inbox.dpdk.org/dev/20261216182208.96761-1-amiyaranjan.mohakud@gmail.com/#r>,
I see some crashes during VF removal (echo 1 | sudo tee
/sys/bus/pci/devices/7870:00:00.0/remove).
Trace:
--------
Program terminated with signal SIGSEGV, Segmentation fault.
#0  0x00007f5e04df6273 in hn_recv_pkts (prxq=0x1800648c0,
rx_pkts=0x7f5d097bce00, nb_pkts=<optimized out>) at
../drivers/net/netvsc/hn_rxtx.c:1690

warning: 1690 ../drivers/net/netvsc/hn_rxtx.c: No such file or directory
[Current thread is 1 (Thread 0x7f5d097fa680 (LWP 29013))]
warning: Unsupported auto-load script at offset 0 in section
.debug_gdb_scripts
of file /opt/vc/sbin/../lib/libPacketdGo.so.
Use `info auto-load python-scripts [REGEXP]' to list them.

====================== CURRENT THREAD =========================

#0  0x00007f5e04df6273 in hn_recv_pkts (prxq=0x1800648c0,
rx_pkts=0x7f5d097bce00, nb_pkts=<optimized out>) at
../drivers/net/netvsc/hn_rxtx.c:1690
        rxq = 0x1800648c0
        hv = <optimized out>
        vf_dev = <optimized out>
        nb_rcv = 0
#1  0x0000559325e3da8b in rte_eth_rx_burst (nb_pkts=64,
rx_pkts=0x7f5d097bce00, queue_id=0, port_id=<optimized out>) at
/home/dp-dev/velocloud.src/build/x86_64-edge/include/dpdk/rte_ethdev.h:6319
        nb_rx = <optimized out>
        p = <optimized out>
        qd = <optimized out>
        nb_rx = <optimized out>
        p = <optimized out>
        qd = <optimized out>
        cb = <optimized out>

Looking into it.


Thanks
Amiya


On Wed, 16 Dec 2026 at 23:52, Amiya Ranjan Mohakud <
amiyaranjan.mohakud@gmail.com> wrote:

> mana_pci_probe_mac() registers each port as "<pci_name>_port<N>",
> but mana_pci_remove() calls rte_eth_dev_pci_generic_remove() which
> looks up rte_eth_dev_allocated(pci_dev->device.name). That bare PCI
> name never matches a mana port name, so generic_remove returns 0
> without calling mana_dev_uninit() or releasing any port.
>
> As a result mana_pci_remove() frees the shared memzone and sets
> mana_shared_data to NULL while every mana port is still alive with
> its queues, MRs, interrupt handler and ib_ctx in place. When
> hn_remove_delayed() fires later via EAL alarm and calls
> rte_eth_dev_stop() -> mana_dev_stop() -> mana_mp_req_on_rxtx(),
> the NULL mana_shared_data pointer is dereferenced, causing a crash.
>
> Fix by iterating all ports of the PCI device with
> RTE_ETH_FOREACH_DEV_OF() and explicitly stopping, uninitializing,
> and releasing each one before the shared data teardown, following
> the pattern used by other multi-port drivers such as bnxt. In the
> primary process, stop and uninitialize each port to release queues,
> MRs, interrupt handlers and IB resources. In the secondary process,
> only unmap the doorbell page and free the per-process private data,
> since all other resources belong to the primary. Remove the
> rte_eth_dev_pci_generic_remove() call since the ports are now
> properly cleaned up.
>
> Fixes: 517ed6e2d590 ("net/mana: add basic driver with build environment")
> Cc: stable@dpdk.org
>
> Signed-off-by: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
> ---
>  drivers/net/mana/mana.c | 37 ++++++++++++++++++++++++++++++++++++-
>  1 file changed, 36 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/mana/mana.c b/drivers/net/mana/mana.c
> index f624cde6b9..ad081771ab 100644
> --- a/drivers/net/mana/mana.c
> +++ b/drivers/net/mana/mana.c
> @@ -2556,12 +2556,47 @@ mana_dev_uninit(struct rte_eth_dev *dev)
>         return ret;
>  }
>
> +static void
> +mana_dev_secondary_uninit(struct rte_eth_dev *dev)
> +{
> +       struct mana_process_priv *priv = dev->process_private;
> +
> +       if (priv == NULL)
> +               return;
> +
> +       if (priv->db_page != NULL)
> +               munmap(priv->db_page, rte_mem_page_size());
> +       rte_free(priv);
> +       dev->process_private = NULL;
> +}
> +
>  /*
>   * Callback from PCI to remove this device.
>   */
>  static int
>  mana_pci_remove(struct rte_pci_device *pci_dev)
>  {
> +       uint16_t port_id;
> +       int ret;
> +
> +       RTE_ETH_FOREACH_DEV_OF(port_id, &pci_dev->device) {
> +               struct rte_eth_dev *eth_dev = &rte_eth_devices[port_id];
> +
> +               if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
> +                       ret = rte_eth_dev_stop(port_id);
> +                       if (ret)
> +                               DRV_LOG(ERR, "port %u stop failed: %d",
> +                                       port_id, ret);
> +                       ret = mana_dev_uninit(eth_dev);
> +                       if (ret)
> +                               DRV_LOG(ERR, "port %u uninit failed: %d",
> +                                       port_id, ret);
> +               } else {
> +                       mana_dev_secondary_uninit(eth_dev);
> +               }
> +               rte_eth_dev_release_port(eth_dev);
> +       }
> +
>         rte_spinlock_lock(&mana_shared_data_lock);
>         if (rte_eal_process_type() == RTE_PROC_PRIMARY) {
>                 RTE_VERIFY(mana_local_data.primary_cnt > 0);
> @@ -2593,7 +2628,7 @@ mana_pci_remove(struct rte_pci_device *pci_dev)
>         }
>         rte_spinlock_unlock(&mana_shared_data_lock);
>
> -       return rte_eth_dev_pci_generic_remove(pci_dev, mana_dev_uninit);
> +       return 0;
>  }
>
>  static const struct rte_pci_id mana_pci_id_map[] = {
> --
> 2.50.1 (Apple Git-155)
>
>

--00000000000008c9810662d38fc9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div style=3D"font-family:trebuchet ms,sans-serif;col=
or:rgb(103,78,167)" class=3D"gmail_default">With this v3 change=C2=A0=C2=A0=
<a href=3D"https://inbox.dpdk.org/dev/20261216182208.96761-1-amiyaranjan.mo=
hakud@gmail.com/#r" id=3D"gmail-t">[PATCH v3] net/mana: fix port teardown i=
n PCI remove </a>, I see some crashes=C2=A0during VF removal (echo 1 | sudo=
 tee /sys/bus/pci/devices/7870:00:00.0/remove).</div><div style=3D"font-fam=
ily:trebuchet ms,sans-serif;color:rgb(103,78,167)" class=3D"gmail_default">=
Trace:</div><div style=3D"font-family:trebuchet ms,sans-serif;color:rgb(103=
,78,167)" class=3D"gmail_default">--------</div><div style=3D"font-family:t=
rebuchet ms,sans-serif;color:rgb(103,78,167)" class=3D"gmail_default">Progr=
am terminated with signal SIGSEGV, Segmentation fault.<br>#0 =C2=A00x00007f=
5e04df6273 in hn_recv_pkts (prxq=3D0x1800648c0, rx_pkts=3D0x7f5d097bce00, n=
b_pkts=3D&lt;optimized out&gt;) at ../drivers/net/netvsc/hn_rxtx.c:1690<br>=
<br>warning: 1690	../drivers/net/netvsc/hn_rxtx.c: No such file or director=
y<br>[Current thread is 1 (Thread 0x7f5d097fa680 (LWP 29013))]<br>warning: =
Unsupported auto-load script at offset 0 in section .debug_gdb_scripts<br>o=
f file /opt/vc/sbin/../lib/libPacketdGo.so.<br>Use `info auto-load python-s=
cripts [REGEXP]&#39; to list them.<br><br>=0C=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D CURRENT THREAD =3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<br><br>#0 =C2=A00x00=
007f5e04df6273 in hn_recv_pkts (prxq=3D0x1800648c0, rx_pkts=3D0x7f5d097bce0=
0, nb_pkts=3D&lt;optimized out&gt;) at ../drivers/net/netvsc/hn_rxtx.c:1690=
<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 rxq =3D 0x1800648c0<br>=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 hv =3D &lt;optimized out&gt;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 vf_dev =
=3D &lt;optimized out&gt;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 nb_rcv =3D 0<br>#1=
 =C2=A00x0000559325e3da8b in rte_eth_rx_burst (nb_pkts=3D64, rx_pkts=3D0x7f=
5d097bce00, queue_id=3D0, port_id=3D&lt;optimized out&gt;) at /home/dp-dev/=
velocloud.src/build/x86_64-edge/include/dpdk/rte_ethdev.h:6319<br>=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 nb_rx =3D &lt;optimized out&gt;<br>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 p =3D &lt;optimized out&gt;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 qd =
=3D &lt;optimized out&gt;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 nb_rx =3D &lt;opti=
mized out&gt;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 p =3D &lt;optimized out&gt;<br=
>=C2=A0 =C2=A0 =C2=A0 =C2=A0 qd =3D &lt;optimized out&gt;<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 cb =3D &lt;optimized out&gt;</div><div style=3D"font-family:t=
rebuchet ms,sans-serif;color:rgb(103,78,167)" class=3D"gmail_default"><br><=
/div><div style=3D"font-family:trebuchet ms,sans-serif;color:rgb(103,78,167=
)" class=3D"gmail_default">Looking into it.</div><div style=3D"font-family:=
trebuchet ms,sans-serif;color:rgb(103,78,167)" class=3D"gmail_default"><br>=
</div><br clear=3D"all"></div><div><div dir=3D"ltr" class=3D"gmail_signatur=
e" data-smartmail=3D"gmail_signature"><div dir=3D"ltr"><div><span style=3D"=
font-family:verdana,sans-serif">Thanks</span></div><div><span style=3D"font=
-family:verdana,sans-serif">Amiya</span><br></div></div></div></div><br></d=
iv><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" cl=
ass=3D"gmail_attr">On Wed, 16 Dec 2026 at 23:52, Amiya Ranjan Mohakud &lt;<=
a href=3D"mailto:amiyaranjan.mohakud@gmail.com">amiyaranjan.mohakud@gmail.c=
om</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex=
">mana_pci_probe_mac() registers each port as &quot;&lt;pci_name&gt;_port&l=
t;N&gt;&quot;,<br>
but mana_pci_remove() calls rte_eth_dev_pci_generic_remove() which<br>
looks up rte_eth_dev_allocated(pci_dev-&gt;<a href=3D"http://device.name" r=
el=3D"noreferrer" target=3D"_blank">device.name</a>). That bare PCI<br>
name never matches a mana port name, so generic_remove returns 0<br>
without calling mana_dev_uninit() or releasing any port.<br>
<br>
As a result mana_pci_remove() frees the shared memzone and sets<br>
mana_shared_data to NULL while every mana port is still alive with<br>
its queues, MRs, interrupt handler and ib_ctx in place. When<br>
hn_remove_delayed() fires later via EAL alarm and calls<br>
rte_eth_dev_stop() -&gt; mana_dev_stop() -&gt; mana_mp_req_on_rxtx(),<br>
the NULL mana_shared_data pointer is dereferenced, causing a crash.<br>
<br>
Fix by iterating all ports of the PCI device with<br>
RTE_ETH_FOREACH_DEV_OF() and explicitly stopping, uninitializing,<br>
and releasing each one before the shared data teardown, following<br>
the pattern used by other multi-port drivers such as bnxt. In the<br>
primary process, stop and uninitialize each port to release queues,<br>
MRs, interrupt handlers and IB resources. In the secondary process,<br>
only unmap the doorbell page and free the per-process private data,<br>
since all other resources belong to the primary. Remove the<br>
rte_eth_dev_pci_generic_remove() call since the ports are now<br>
properly cleaned up.<br>
<br>
Fixes: 517ed6e2d590 (&quot;net/mana: add basic driver with build environmen=
t&quot;)<br>
Cc: <a href=3D"mailto:stable@dpdk.org" target=3D"_blank">stable@dpdk.org</a=
><br>
<br>
Signed-off-by: Amiya Ranjan Mohakud &lt;<a href=3D"mailto:amiyaranjan.mohak=
ud@gmail.com" target=3D"_blank">amiyaranjan.mohakud@gmail.com</a>&gt;<br>
---<br>
=C2=A0drivers/net/mana/mana.c | 37 ++++++++++++++++++++++++++++++++++++-<br=
>
=C2=A01 file changed, 36 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/drivers/net/mana/mana.c b/drivers/net/mana/mana.c<br>
index f624cde6b9..ad081771ab 100644<br>
--- a/drivers/net/mana/mana.c<br>
+++ b/drivers/net/mana/mana.c<br>
@@ -2556,12 +2556,47 @@ mana_dev_uninit(struct rte_eth_dev *dev)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return ret;<br>
=C2=A0}<br>
<br>
+static void<br>
+mana_dev_secondary_uninit(struct rte_eth_dev *dev)<br>
+{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0struct mana_process_priv *priv =3D dev-&gt;proc=
ess_private;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (priv =3D=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (priv-&gt;db_page !=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0munmap(priv-&gt;db_=
page, rte_mem_page_size());<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0rte_free(priv);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;process_private =3D NULL;<br>
+}<br>
+<br>
=C2=A0/*<br>
=C2=A0 * Callback from PCI to remove this device.<br>
=C2=A0 */<br>
=C2=A0static int<br>
=C2=A0mana_pci_remove(struct rte_pci_device *pci_dev)<br>
=C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0uint16_t port_id;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0int ret;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0RTE_ETH_FOREACH_DEV_OF(port_id, &amp;pci_dev-&g=
t;device) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct rte_eth_dev =
*eth_dev =3D &amp;rte_eth_devices[port_id];<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (rte_eal_process=
_type() =3D=3D RTE_PROC_PRIMARY) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0ret =3D rte_eth_dev_stop(port_id);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0if (ret)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0DRV_LOG(ERR, &quot;port %u stop faile=
d: %d&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0port_id, =
ret);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0ret =3D mana_dev_uninit(eth_dev);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0if (ret)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0DRV_LOG(ERR, &quot;port %u uninit fai=
led: %d&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0port_id, =
ret);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0} else {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0mana_dev_secondary_uninit(eth_dev);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0rte_eth_dev_release=
_port(eth_dev);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 rte_spinlock_lock(&amp;mana_shared_data_lock);<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (rte_eal_process_type() =3D=3D RTE_PROC_PRIM=
ARY) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 RTE_VERIFY(mana_loc=
al_data.primary_cnt &gt; 0);<br>
@@ -2593,7 +2628,7 @@ mana_pci_remove(struct rte_pci_device *pci_dev)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 rte_spinlock_unlock(&amp;mana_shared_data_lock)=
;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0return rte_eth_dev_pci_generic_remove(pci_dev, =
mana_dev_uninit);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
=C2=A0}<br>
<br>
=C2=A0static const struct rte_pci_id mana_pci_id_map[] =3D {<br>
-- <br>
2.50.1 (Apple Git-155)<br>
<br>
</blockquote></div>

--00000000000008c9810662d38fc9--
