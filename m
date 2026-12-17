Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD10F606A32E
	for <dpdk-dev@archiver.kernel.org>; Thu, 17 Dec 2026 15:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5JWHKiE
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 2DB2F4041D;
	Thu, 17 Dec 2026 16:34:40 +0100 (CET)
Received: from mail-yw1-x1136.google.com (mail-yw1-x1136.google.com
 [IPv6:2607:f8b0:4864:20::1136])
 by mails.dpdk.org (Postfix) with ESMTPS id 8D6E1402BF
 for <dev@dpdk.org>; Thu, 17 Dec 2026 16:34:38 +0100 (CET)
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b4e2fcc300so7373847b3.2
 for <dev@dpdk.org>; Thu, 17 Dec 2026 07:34:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521676; cv=none;
 d=google.com; s=arc-20260327;
 b=lopaGi9Ksr8R0xxBXLQq1u8i6HEu7TnPZAI1UuB9rSLkJxmcl2HUbftuu8FXY677Xp
 wQK62oRyilg+l+aO92SeTNBRa521+xyYpjf3QrNeQRN5GPt9v+c4t7MvpzRWoB4NfYwL
 I113O0fmoFyfNQ1Guw+CYacNadYzVdETggfMJFOw8+3gi6xcS58PA5f8IydQnmDEKjwJ
 asajQUElu4Xcbb2VVn4Vyi2R9wqZ4TQgtW+Hwmf1cjui84rj3WbyAUxjfaZIlclx/Wcl
 o1rDQPkxFgZNAnqjOsxEHnKPURGZ7UdCQTQ8pMw+IbQjG7rv+gmUHf0S53t+3nRPGub3
 lopA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=asH7n8QMmMcI3BggWEixNKhDl9jiyb96Vvs4Sx3hYsw=;
 fh=nFl4Iyw1H6UpJvUZ2EY+joHF7qxg6AZ8kkmodChgTQg=;
 b=SpNQ6LWAycAvKb6OWB/cwQoeY3+ew3enEUS4A1HKhistkVGD6jIaTxAjPUX50Bd5pr
 9Ja1SLlbzrMmwUccJL200CaDYIyBqWCmxkCQPAV3b5tMljZfxmQu8PbHyXSpOJ9YpW9U
 qJ3W9ou4i9K56vUwkpdgmMdwoipaVB/7AWXx2GMIf+R5H+XA7XMAHnIJX9BvAHt7jhzW
 dsA9BQLvdC9X3cuaQRipErevkWadZA1fkrRdq0qTn1PSAFf0Fz+FQAPxJ7DHDbebw0L5
 DiyQB8A0E79ND1guVro/uT51r9+t0BnapBS3NwyEGxANR5qt20MSVzwfCfAcvlSHGuqJ
 NKlw==; darn=dpdk.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797521676; x=1798126476; darn=dpdk.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=asH7n8QMmMcI3BggWEixNKhDl9jiyb96Vvs4Sx3hYsw=;
 b=D5JWHKiEAClPqI7uUo6519QSLs8lEtufVLbFavsPZWuTONJaPva/dCWU5IFgyYKioK
 U6H0sRk9V36zdNp/nQdVJ8XbzwJzxu7Ddk95duiKiFlDH/1KpWJamqO8zyjhn5SkqSju
 oaIriQKwfWjpy+NRz/1V5cz9SQd2NijJe4aBcau6RNy2wZFOwKvF4+dAjx/A/zBPw/DT
 jR1jozxL3m8FCP7e4qiaJ6mPWr01ltlfB+ewykgMJr2fePjfoiK7j4nX4uj2jDtHHfeN
 nOGDjOAAT2XNswejCtNYbWhgLFjYkPROHijUP8gPi+/Xf7aK5+GpwmKwebaVOp4dJIXM
 BYDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797521676; x=1798126476;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=asH7n8QMmMcI3BggWEixNKhDl9jiyb96Vvs4Sx3hYsw=;
 b=gwAPR4ia0QSVbaF0vo3T4TYbYDxTBoiEXTf5HS+PTK790j0PpIQuPJJlWOFANjcoVm
 bI+xENfXRZ/IySOVmXznToUJfn28JyZAOOBkU1UuqHBGjqwQrOU/1A4wtLgNMoL24nAd
 Sc6gYf/6Frs/XOOg6g29nsUfHivIV/T8m4Ud4xrg0PnTlSqGIPiachA6wKgqhgrmVUx3
 9UvYgctHJQZ6HcD8Ydagd7ZNAcbU61ur1dThDhxdwIcxppPpyXnZA0uJSng8CMJXGb0I
 YD3ylvexAcYWX6u+DisArLmVkOF7UDBqsDGbjEs91EtGSGZ8scGtQ2IgGhbHyG2QWLHq
 9lLg==
X-Gm-Message-State: AB4q+uFdMdZfk710+tuthFqkaFy2ysINbzsm9H4gBA39m0BLLZJxvzqR
 bF6SKHBniM8+hH52ENIzAQUCf+bASjUIJCBSzkCxPOKvAiwIUx81O8DcWAFmpYtsut8IRu6xNcl
 wK1z2I0+FUO/mVKAyk2HfXJ1jcZ57llh7PvmrhXU=
X-Gm-Gg: AZFdTZcO7e1H6zrU5eyL68+iLT4N6Dw8BlnfBAfTmMmITBm1zkqTljrPtbpbbKgDGgO
 YVBcFbnjHAC80f9MR+GRdfkut4HvfGqbVQAB1YTETGTBy9vvxh1Fia6vTNdsg+DqOByCz0pxux+
 ranlD2oNE188aSSulP+RawV598smij04i6om4jEQkcxGBQeNgNcK9ELgjzSo3QbjuWpCIO7KVay
 UEltnkHnms5J5opP/ggG4b/i6+H+EvuNmsu0eUH/+T0Zyn1ONSnV3vBNKLzXNvmj/Q5dhjRNdwn
 L9wC0W9wYSUqqGNXfGiAwaJ510alEtslJ1NxHzLsOVqJ5mS7TYyfO3uXN6hdRr2ovr52RDtk6Em
 7ip0QnnZBGjlejfUDP+edJT7AFi84RX9+sqVdSp6++UPYCGSPLufqNoGB3ICbRfx1Y8mvq/1+qf
 T3gDs=
X-Received: by 2002:a05:690c:a85c:10b0:8b3:2d9f:e5e4 with SMTP id
 00721157ae682-8b7d89b45afmr4856557b3.23.1797521676143; Thu, 17 Dec 2026
 07:34:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216114109.82220-1-amiyaranjan.mohakud@gmail.com>
 <20261216182208.96761-1-amiyaranjan.mohakud@gmail.com>
 <CAL+mCpP56B7qS_Hs23j9VwCC3W7hGW10GWMsag-m9NAe4RPPOA@mail.gmail.com>
In-Reply-To: <CAL+mCpP56B7qS_Hs23j9VwCC3W7hGW10GWMsag-m9NAe4RPPOA@mail.gmail.com>
From: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
Date: Thu, 17 Dec 2026 21:04:24 +0530
X-Gm-Features: Aa3M54qdvkR8MNTBdBvvKsNKS8EduKcdMIMJWrKwAE3sNrR_dvx2S_qiKVlIC_U
Message-ID: <CAL+mCpN2EHi5cvR1trsPmcGjnENB8yJk6NibX=7SsnKrkY0x4w@mail.gmail.com>
Subject: Re: [PATCH v3] net/mana: fix port teardown in PCI remove
To: dev@dpdk.org
Cc: longli@microsoft.com, weh@microsoft.com, stable@dpdk.org
Content-Type: multipart/alternative; boundary="000000000000fb8ea10662d62080"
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

--000000000000fb8ea10662d62080
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

AI suggestions:
-----------------------

Netvsc owns the port lifecycle. hn_remove_delayed() is scheduled once per
port (one alarm per INTR_RMV event). Each alarm handles its own port:

Alarm =E2=91=A0 (for port 0): stop port 0 =E2=86=92 close port 0 =E2=86=92 =
rte_dev_remove =E2=86=92
mana_pci_remove
Alarm =E2=91=A1 (for port 1): stop port 1 =E2=86=92 close port 1 =E2=86=92 =
rte_dev_remove (device
already gone)

If mana_pci_remove releases all ports in alarm =E2=91=A0, it races with the=
 data
path (the hn_recv_pkts crash you're seeing). If it releases only one port,
it's doing netvsc's job.

The cleanest fix is to remove the port teardown loop entirely from
mana_pci_remove and let each hn_remove_delayed alarm handle its own port.
The NULL guard in mp.c protects against mana_shared_data being freed by
alarm =E2=91=A0's mana_pci_remove before alarm =E2=91=A1 stops port 1.

Does it make sense @Stephen Hemminger?

Thanks
Amiya


On Thu, 17 Dec 2026 at 18:06, Amiya Ranjan Mohakud <
amiyaranjan.mohakud@gmail.com> wrote:

> With this v3 change  [PATCH v3] net/mana: fix port teardown in PCI remove
> <https://inbox.dpdk.org/dev/20261216182208.96761-1-amiyaranjan.mohakud@gm=
ail.com/#r>,
> I see some crashes during VF removal (echo 1 | sudo tee
> /sys/bus/pci/devices/7870:00:00.0/remove).
> Trace:
> --------
> Program terminated with signal SIGSEGV, Segmentation fault.
> #0  0x00007f5e04df6273 in hn_recv_pkts (prxq=3D0x1800648c0,
> rx_pkts=3D0x7f5d097bce00, nb_pkts=3D<optimized out>) at
> ../drivers/net/netvsc/hn_rxtx.c:1690
>
> warning: 1690 ../drivers/net/netvsc/hn_rxtx.c: No such file or directory
> [Current thread is 1 (Thread 0x7f5d097fa680 (LWP 29013))]
> warning: Unsupported auto-load script at offset 0 in section
> .debug_gdb_scripts
> of file /opt/vc/sbin/../lib/libPacketdGo.so.
> Use `info auto-load python-scripts [REGEXP]' to list them.
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D CURREN=
T THREAD =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
>
> #0  0x00007f5e04df6273 in hn_recv_pkts (prxq=3D0x1800648c0,
> rx_pkts=3D0x7f5d097bce00, nb_pkts=3D<optimized out>) at
> ../drivers/net/netvsc/hn_rxtx.c:1690
>         rxq =3D 0x1800648c0
>         hv =3D <optimized out>
>         vf_dev =3D <optimized out>
>         nb_rcv =3D 0
> #1  0x0000559325e3da8b in rte_eth_rx_burst (nb_pkts=3D64,
> rx_pkts=3D0x7f5d097bce00, queue_id=3D0, port_id=3D<optimized out>) at
> /home/dp-dev/velocloud.src/build/x86_64-edge/include/dpdk/rte_ethdev.h:63=
19
>         nb_rx =3D <optimized out>
>         p =3D <optimized out>
>         qd =3D <optimized out>
>         nb_rx =3D <optimized out>
>         p =3D <optimized out>
>         qd =3D <optimized out>
>         cb =3D <optimized out>
>
> Looking into it. Looks to be an after-effect of port-cleanup being done a=
s
> part of mana_pci_remove.
>
> Thanks
> Amiya
>
>
> On Wed, 16 Dec 2026 at 23:52, Amiya Ranjan Mohakud <
> amiyaranjan.mohakud@gmail.com> wrote:
>
>> mana_pci_probe_mac() registers each port as "<pci_name>_port<N>",
>> but mana_pci_remove() calls rte_eth_dev_pci_generic_remove() which
>> looks up rte_eth_dev_allocated(pci_dev->device.name). That bare PCI
>> name never matches a mana port name, so generic_remove returns 0
>> without calling mana_dev_uninit() or releasing any port.
>>
>> As a result mana_pci_remove() frees the shared memzone and sets
>> mana_shared_data to NULL while every mana port is still alive with
>> its queues, MRs, interrupt handler and ib_ctx in place. When
>> hn_remove_delayed() fires later via EAL alarm and calls
>> rte_eth_dev_stop() -> mana_dev_stop() -> mana_mp_req_on_rxtx(),
>> the NULL mana_shared_data pointer is dereferenced, causing a crash.
>>
>> Fix by iterating all ports of the PCI device with
>> RTE_ETH_FOREACH_DEV_OF() and explicitly stopping, uninitializing,
>> and releasing each one before the shared data teardown, following
>> the pattern used by other multi-port drivers such as bnxt. In the
>> primary process, stop and uninitialize each port to release queues,
>> MRs, interrupt handlers and IB resources. In the secondary process,
>> only unmap the doorbell page and free the per-process private data,
>> since all other resources belong to the primary. Remove the
>> rte_eth_dev_pci_generic_remove() call since the ports are now
>> properly cleaned up.
>>
>> Fixes: 517ed6e2d590 ("net/mana: add basic driver with build environment"=
)
>> Cc: stable@dpdk.org
>>
>> Signed-off-by: Amiya Ranjan Mohakud <amiyaranjan.mohakud@gmail.com>
>> ---
>>  drivers/net/mana/mana.c | 37 ++++++++++++++++++++++++++++++++++++-
>>  1 file changed, 36 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/net/mana/mana.c b/drivers/net/mana/mana.c
>> index f624cde6b9..ad081771ab 100644
>> --- a/drivers/net/mana/mana.c
>> +++ b/drivers/net/mana/mana.c
>> @@ -2556,12 +2556,47 @@ mana_dev_uninit(struct rte_eth_dev *dev)
>>         return ret;
>>  }
>>
>> +static void
>> +mana_dev_secondary_uninit(struct rte_eth_dev *dev)
>> +{
>> +       struct mana_process_priv *priv =3D dev->process_private;
>> +
>> +       if (priv =3D=3D NULL)
>> +               return;
>> +
>> +       if (priv->db_page !=3D NULL)
>> +               munmap(priv->db_page, rte_mem_page_size());
>> +       rte_free(priv);
>> +       dev->process_private =3D NULL;
>> +}
>> +
>>  /*
>>   * Callback from PCI to remove this device.
>>   */
>>  static int
>>  mana_pci_remove(struct rte_pci_device *pci_dev)
>>  {
>> +       uint16_t port_id;
>> +       int ret;
>> +
>> +       RTE_ETH_FOREACH_DEV_OF(port_id, &pci_dev->device) {
>> +               struct rte_eth_dev *eth_dev =3D &rte_eth_devices[port_id=
];
>> +
>> +               if (rte_eal_process_type() =3D=3D RTE_PROC_PRIMARY) {
>> +                       ret =3D rte_eth_dev_stop(port_id);
>> +                       if (ret)
>> +                               DRV_LOG(ERR, "port %u stop failed: %d",
>> +                                       port_id, ret);
>> +                       ret =3D mana_dev_uninit(eth_dev);
>> +                       if (ret)
>> +                               DRV_LOG(ERR, "port %u uninit failed: %d"=
,
>> +                                       port_id, ret);
>> +               } else {
>> +                       mana_dev_secondary_uninit(eth_dev);
>> +               }
>> +               rte_eth_dev_release_port(eth_dev);
>> +       }
>> +
>>         rte_spinlock_lock(&mana_shared_data_lock);
>>         if (rte_eal_process_type() =3D=3D RTE_PROC_PRIMARY) {
>>                 RTE_VERIFY(mana_local_data.primary_cnt > 0);
>> @@ -2593,7 +2628,7 @@ mana_pci_remove(struct rte_pci_device *pci_dev)
>>         }
>>         rte_spinlock_unlock(&mana_shared_data_lock);
>>
>> -       return rte_eth_dev_pci_generic_remove(pci_dev, mana_dev_uninit);
>> +       return 0;
>>  }
>>
>>  static const struct rte_pci_id mana_pci_id_map[] =3D {
>> --
>> 2.50.1 (Apple Git-155)
>>
>>

--000000000000fb8ea10662d62080
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div style=3D"font-family:trebuchet ms,sans-serif;col=
or:rgb(103,78,167)" class=3D"gmail_default">AI suggestions:</div><div style=
=3D"font-family:trebuchet ms,sans-serif;color:rgb(103,78,167)" class=3D"gma=
il_default">-----------------------</div><div style=3D"font-family:trebuche=
t ms,sans-serif;color:rgb(103,78,167)" class=3D"gmail_default"><br></div><d=
iv style=3D"font-family:trebuchet ms,sans-serif;color:rgb(103,78,167)" clas=
s=3D"gmail_default">Netvsc owns the port lifecycle. hn_remove_delayed() is =
scheduled once per port (one alarm per INTR_RMV event). Each alarm handles =
its own port:<br><br>Alarm =E2=91=A0 (for port 0): stop port 0 =E2=86=92 cl=
ose port 0 =E2=86=92 rte_dev_remove =E2=86=92 mana_pci_remove<br>Alarm =E2=
=91=A1 (for port 1): stop port 1 =E2=86=92 close port 1 =E2=86=92 rte_dev_r=
emove (device already gone)<br><br>If mana_pci_remove releases all ports in=
 alarm =E2=91=A0, it races with the data path (the hn_recv_pkts crash you&#=
39;re seeing). If it releases only one port, it&#39;s doing netvsc&#39;s jo=
b.<br><br>The cleanest fix is to remove the port teardown loop entirely fro=
m mana_pci_remove and let each hn_remove_delayed alarm handle its own port.=
 The NULL guard in mp.c protects against mana_shared_data being freed by al=
arm =E2=91=A0&#39;s mana_pci_remove before alarm =E2=91=A1 stops port 1.<br=
><br></div><div style=3D"font-family:trebuchet ms,sans-serif;color:rgb(103,=
78,167)" class=3D"gmail_default">Does it make sense @Stephen Hemminger?</di=
v><br clear=3D"all"></div><div><div dir=3D"ltr" class=3D"gmail_signature" d=
ata-smartmail=3D"gmail_signature"><div dir=3D"ltr"><div><span style=3D"font=
-family:verdana,sans-serif">Thanks</span></div><div><span style=3D"font-fam=
ily:verdana,sans-serif">Amiya</span><br></div></div></div></div><br></div><=
br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=
=3D"gmail_attr">On Thu, 17 Dec 2026 at 18:06, Amiya Ranjan Mohakud &lt;<a h=
ref=3D"mailto:amiyaranjan.mohakud@gmail.com">amiyaranjan.mohakud@gmail.com<=
/a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><=
div dir=3D"ltr"><div><div style=3D"font-family:trebuchet ms,sans-serif;colo=
r:rgb(103,78,167)" class=3D"gmail_default">With this v3 change=C2=A0=C2=A0<=
a href=3D"https://inbox.dpdk.org/dev/20261216182208.96761-1-amiyaranjan.moh=
akud@gmail.com/#r" id=3D"m_-7898949311514549824m_4653984082107978751gmail-t=
" target=3D"_blank">[PATCH v3] net/mana: fix port teardown in PCI remove </=
a>, I see some crashes=C2=A0during VF removal (echo 1 | sudo tee /sys/bus/p=
ci/devices/7870:00:00.0/remove).</div><div style=3D"font-family:trebuchet m=
s,sans-serif;color:rgb(103,78,167)" class=3D"gmail_default">Trace:</div><di=
v style=3D"font-family:trebuchet ms,sans-serif;color:rgb(103,78,167)" class=
=3D"gmail_default">--------</div><div style=3D"font-family:trebuchet ms,san=
s-serif;color:rgb(103,78,167)" class=3D"gmail_default">Program terminated w=
ith signal SIGSEGV, Segmentation fault.<br>#0 =C2=A00x00007f5e04df6273 in h=
n_recv_pkts (prxq=3D0x1800648c0, rx_pkts=3D0x7f5d097bce00, nb_pkts=3D&lt;op=
timized out&gt;) at ../drivers/net/netvsc/hn_rxtx.c:1690<br><br>warning: 16=
90	../drivers/net/netvsc/hn_rxtx.c: No such file or directory<br>[Current t=
hread is 1 (Thread 0x7f5d097fa680 (LWP 29013))]<br>warning: Unsupported aut=
o-load script at offset 0 in section .debug_gdb_scripts<br>of file /opt/vc/=
sbin/../lib/libPacketdGo.so.<br>Use `info auto-load python-scripts [REGEXP]=
&#39; to list them.<br><br>=0C=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D CURRENT THREAD =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<br><br>#0 =C2=A00x00007f5e04df6273 =
in hn_recv_pkts (prxq=3D0x1800648c0, rx_pkts=3D0x7f5d097bce00, nb_pkts=3D&l=
t;optimized out&gt;) at ../drivers/net/netvsc/hn_rxtx.c:1690<br>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 rxq =3D 0x1800648c0<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 hv =3D=
 &lt;optimized out&gt;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 vf_dev =3D &lt;optimi=
zed out&gt;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 nb_rcv =3D 0<br>#1 =C2=A00x00005=
59325e3da8b in rte_eth_rx_burst (nb_pkts=3D64, rx_pkts=3D0x7f5d097bce00, qu=
eue_id=3D0, port_id=3D&lt;optimized out&gt;) at /home/dp-dev/velocloud.src/=
build/x86_64-edge/include/dpdk/rte_ethdev.h:6319<br>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 nb_rx =3D &lt;optimized out&gt;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 p =3D=
 &lt;optimized out&gt;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 qd =3D &lt;optimized =
out&gt;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 nb_rx =3D &lt;optimized out&gt;<br>=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 p =3D &lt;optimized out&gt;<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 qd =3D &lt;optimized out&gt;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 c=
b =3D &lt;optimized out&gt;</div><div style=3D"font-family:trebuchet ms,san=
s-serif;color:rgb(103,78,167)" class=3D"gmail_default"><br></div><div style=
=3D"font-family:trebuchet ms,sans-serif;color:rgb(103,78,167)" class=3D"gma=
il_default">Looking into it. Looks to be an after-effect of port-cleanup be=
ing done as part of=C2=A0<span>mana_pci_remove.</span></div><br clear=3D"al=
l"></div><div><div dir=3D"ltr" class=3D"gmail_signature"><div dir=3D"ltr"><=
div><span style=3D"font-family:verdana,sans-serif">Thanks</span></div><div>=
<span style=3D"font-family:verdana,sans-serif">Amiya</span><br></div></div>=
</div></div><br></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">On Wed, 16 Dec 2026 at 23:52, Amiya Ranjan Mohakud &lt;<a h=
ref=3D"mailto:amiyaranjan.mohakud@gmail.com" target=3D"_blank">amiyaranjan.=
mohakud@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);p=
adding-left:1ex">mana_pci_probe_mac() registers each port as &quot;&lt;pci_=
name&gt;_port&lt;N&gt;&quot;,<br>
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
</blockquote></div>

--000000000000fb8ea10662d62080--
