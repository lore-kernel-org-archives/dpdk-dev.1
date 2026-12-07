Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01CD606A31F
	for <dpdk-dev@archiver.kernel.org>; Mon,  7 Dec 2026 11:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W3do3Cpi
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 27538402DB;
	Mon,  7 Dec 2026 12:20:36 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by mails.dpdk.org (Postfix) with ESMTPS id C5D0E402DA
 for <dev@dpdk.org>; Mon,  7 Dec 2026 12:20:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796642433;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=VAb+X2uWaA/zcuv1qWLG5/BCrMqbtUlmS9WgRhwVXXE=;
 b=W3do3CpiJEbMsrbBA3ZqKEd7f9IAtQ6X3lMqrhoCY3LScWAkAcvCViM5bUh6rTTvUSo4T5
 pumF/ID8kXlW3LyKsQ4jaGKILr7IWU21mDdl25uKhkLgifQ+pPw8vNSlzwub+4wdwxH1me
 P4j+9qjwOSJDWflyR1VhAKV5WvTHIDk=
X-MC-Rep: binary re single
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-528-rlq_-XtWNCKe53VEML1BTQ-1; Mon, 7 Dec 2026 11:20:31 +0000
X-MC-Unique: rlq_-XtWNCKe53VEML1BTQ-1
X-Mimecast-MFC-AGG-ID: rlq_-XtWNCKe53VEML1BTQ_1796642430
Received: by mail-lf1-f69.google.com with SMTP id
 2adb3069b0e04-5c3a5e0632bso116707e87.2
 for <dev@dpdk.org>; Mon, 07 Dec 2026 03:20:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796642429; x=1797247229;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VAb+X2uWaA/zcuv1qWLG5/BCrMqbtUlmS9WgRhwVXXE=;
 b=UrD7chcnTYJPm5MZ4+v1z99pso0sS9osxAW92Cyyy1YPUGA/en++y5drwuQzmPjx2X
 GIrdm6h0ijFMqhDdGP4N20z2hICZtaYU0I/qsfX04/7Dd2qCpCpcPkWQkxLjV/Plnf/j
 UrsExpXh68Orkg3x7lNdwS1iNvrNxNeVKD9girrBFfGoTxwi0WGyMpuZykbY2VLYQT9X
 xqAyuTiHt4ta0ffQNzU1P9kkyZXE+J1YXE6lXNJR7VOGu3s473RsbyIGgpfwTfo/VC3o
 CQladx97wBXK9Y9aKvMe0bfHeeI85Cur44URxrgLHqcn2NluEytmgeFV5unE1EnLMPNp
 ybrg==
X-Forwarded-Encrypted: i=1;
 AL+hErE7cQaGJripZO15pvzSIExhUvoq//Sr3iIt207To0bPRCL4I5H1LOfl932D05XdafYo1+I=@dpdk.org
X-Gm-Message-State: AB4q+uEKBgjM9/ur2XhstsV9XiwuyS49YJZClk+IuRjI+1pMVYMIUi3G
 4Crbj2th5u9S/kE/XQiDvR7Po0olAZ4SZsK+nmZ0fG5DIgVryLnMYDeGrhEedTgdCslJtG1Hws8
 8zy47N0Jy+Z556o5WUU7ZfEblECpEcdl/5/B446tybYkSoer2CTj+xj04DbpdmX1SGuW7hjLZIN
 pMFCDGfCUIXwMVxnFO/sM=
X-Gm-Gg: AZFdTZcwnoX0nizacikywoMPoH75mEuxO91YrxT43aV8GSozdxaBXZiVoU7cNHCXP43
 JKzRUciOBFlZY3yRCet1SnC0zUhIuMGsPvOl6ces3NljB7OUE6/Kk5SJFAuOWjrEi4Iek6dsak9
 3P0VF63pHlTrCVyhdO9Uhwam8/WfE72w0ztWd0uEisJNg2z9zm/kxlfsPEGNwplBs36Gd7amBft
 Xa4ztfO06RnIgMBToRZpv4YcOiHSXem0o4cruDVt7Y4rCl8
X-Received: by 2002:a05:6512:4011:b0:5c3:9b9f:f8d9 with SMTP id
 2adb3069b0e04-5c39b9ffa5emr1073587e87.29.1796642429500; 
 Mon, 07 Dec 2026 03:20:29 -0800 (PST)
X-Received: by 2002:a05:6512:4011:b0:5c3:9b9f:f8d9 with SMTP id
 2adb3069b0e04-5c39b9ffa5emr1073582e87.29.1796642428989; Mon, 07 Dec 2026
 03:20:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201103906.2722589-1-cheryl.bansal@altera.com>
 <20261202124353.873889-1-cheryl.bansal@altera.com>
In-Reply-To: <20261202124353.873889-1-cheryl.bansal@altera.com>
From: David Marchand <david.marchand@redhat.com>
Date: Mon, 7 Dec 2026 12:20:16 +0100
X-Gm-Features: Aa3M54rZdsHWTOirx1D3t9rJQJ0IdprU5wveXNEuk9svKJeAobmcDj6gGQ25HlQ
Message-ID: <CAJFAV8w3dS7AE3mbVKd5dVCP8d2JzU7ZbyWUD24xDaMJztkY-Q@mail.gmail.com>
Subject: Re: [PATCH v3] bus/pci: map selected BARs from the driver
To: Cheryl Bansal <cheryl.bansal@altera.com>
Cc: chenbox@nvidia.com, nipun.gupta@amd.com, stephen@networkplumber.org, 
 dev@dpdk.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 1zrNtaRoQA98pInmITC_pO6lj0LhOxgz7jj2es02LSo_1796642430
X-Mimecast-Originator: redhat.com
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Cheryl,

On Wed, 2 Dec 2026 at 13:44, Cheryl Bansal <cheryl.bansal@altera.com> wrote:
>
> Not all PCI devices require every BAR to be mapped within DPDK; in some
> architectures, specific BARs must remain unmapped so they can be managed by
> external mechanisms. To support this, this patch introduces a new API
> enabling drivers to specify arguments for selective BAR mapping.

On the proposed API, we have precedents with drivers not setting
RTE_PCI_DRV_NEED_MAPPING for various reasons (virtio for example can
work with ioports as well).
Not setting it means the driver must be careful to unmap when needed
rather than let the bus code handle it.

Afaiu we are missing a way to pass this bar_mask information from the
driver to the bus.
What if we added a callback in the pci driver definition?
The bus code calls it *once* in the primary process to select the bars
to map, and nothing more is needed.

This is just a suggestion I don't know what the best API is.
WDYT?

>
> As a concrete use case, the proposed Altera MCDMA driver
> (https://patches.dpdk.org/project/dpdk/list/?series=39993) currently maps
> BAR2 (the PIO region) unconditionally. Certain hardware designs require
> this PIO BAR to stay unmapped for out-of-band access. Following the
> acceptance of this API, the Altera MCDMA driver will be updated to adopt
> selective BAR mapping.

Nit: I understand you want to convince about the benefit of this
change, but this paragraph does not belong in a final commitlog.
You could write this in a cover letter, or as a Note: right before the
commit revision below...


>
> Signed-off-by: Cheryl Bansal <cheryl.bansal@altera.com>
> ---

... iow, here.


> v3:
> * Document the return value: 0, -EINVAL for a mask above BAR5,
>   negative on mapping failure, and positive if no supported kernel
>   driver is found.
> * On Windows the mask is recorded only. Netuio maps the BARs at probe.
> * Drop the unused errno.h and rte_kvargs.h includes.
>
> v2:
> * Drop the PCI bus devarg. A driver calls rte_pci_map_device_bars()
>   from probe() and does not set RTE_PCI_DRV_NEED_MAPPING.
>   A failed map is the driver's probe error.
> * Rebased on v26.11. For 27.03.
>
>  drivers/bus/pci/bsd/pci.c        | 25 +++++++++++++---
>  drivers/bus/pci/linux/pci.c      | 25 +++++++++++++---
>  drivers/bus/pci/linux/pci_vfio.c |  4 +++
>  drivers/bus/pci/pci_common_uio.c | 49 ++++++++++++++++----------------
>  drivers/bus/pci/private.h        | 14 +++++++++
>  drivers/bus/pci/rte_bus_pci.h    | 21 ++++++++++++++
>  drivers/bus/pci/windows/pci.c    | 12 ++++++++
>  7 files changed, 118 insertions(+), 32 deletions(-)
>
> diff --git a/drivers/bus/pci/bsd/pci.c b/drivers/bus/pci/bsd/pci.c
> index 2d29f8d2e2..5c10f2e823 100644
> --- a/drivers/bus/pci/bsd/pci.c
> +++ b/drivers/bus/pci/bsd/pci.c
> @@ -48,10 +48,8 @@
>   * PCI probing under BSD.
>   */
>
> -/* Map pci device */
> -RTE_EXPORT_SYMBOL(rte_pci_map_device)
> -int
> -rte_pci_map_device(struct rte_pci_device *dev)
> +static int
> +pci_map_device(struct rte_pci_device *dev)
>  {
>         int ret = -1;
>

What a pity we have this code copy/pasted in FreeBSD, Linux and Windows... :-(.
I sent a cleanup on this topic.
https://patches.dpdk.org/project/dpdk/patch/20261207103301.859340-1-david.marchand@redhat.com/


> @@ -70,6 +68,25 @@ rte_pci_map_device(struct rte_pci_device *dev)
>         return ret;
>  }
>
> +/* Map pci device */
> +RTE_EXPORT_SYMBOL(rte_pci_map_device)
> +int
> +rte_pci_map_device(struct rte_pci_device *dev)
> +{
> +       return rte_pci_map_device_bars(dev, 0);

I would rather avoid this quirk, and call with PCI_BAR_MASK_ALL.
This makes the helper pci_get_bar_mask unneeded.


> +}
> +
> +RTE_EXPORT_INTERNAL_SYMBOL(rte_pci_map_device_bars)
> +int
> +rte_pci_map_device_bars(struct rte_pci_device *dev, uint8_t bar_mask)
> +{
> +       if (bar_mask > PCI_BAR_MASK_ALL)
> +               return -EINVAL;
> +
> +       RTE_PCI_DEVICE_INTERNAL(dev)->bar_mask = bar_mask;

Related to my question about the API.

Do we need to store this info in the device?
The bars are already tracked in various ways in UIO or VFIO implementations.


> +       return pci_map_device(dev);
> +}
> +
>  /* Unmap pci device */
>  RTE_EXPORT_SYMBOL(rte_pci_unmap_device)
>  void

[snip]

> diff --git a/drivers/bus/pci/pci_common_uio.c b/drivers/bus/pci/pci_common_uio.c
> index 52a10f806a..4635216eff 100644
> --- a/drivers/bus/pci/pci_common_uio.c
> +++ b/drivers/bus/pci/pci_common_uio.c
> @@ -27,7 +27,7 @@ EAL_REGISTER_TAILQ(rte_uio_tailq)
>  static int
>  pci_uio_map_secondary(struct rte_pci_device *dev)
>  {
> -       int fd, i = 0, j, res_idx;
> +       int fd, i, j;
>         struct mapped_pci_resource *uio_res;
>         struct mapped_pci_res_list *uio_res_list =
>                         RTE_TAILQ_CAST(rte_uio_tailq.head, mapped_pci_res_list);
> @@ -38,15 +38,11 @@ pci_uio_map_secondary(struct rte_pci_device *dev)
>                 if (rte_pci_addr_cmp(&uio_res->pci_addr, &dev->addr))
>                         continue;
>
> -               /* Map all BARs */
> -               for (res_idx = 0; res_idx != PCI_MAX_RESOURCE; res_idx++) {
> -                       /* skip empty BAR */
> -                       if (dev->mem_resource[res_idx].phys_addr == 0)
> +               /* Replay primary mappings (indexed by BAR) */
> +               for (i = 0; i != PCI_MAX_RESOURCE; i++) {
> +                       if (uio_res->maps[i].size == 0)
>                                 continue;
>
> -                       if (i >= uio_res->nb_maps)
> -                               return -1;
> -
>                         /*
>                          * open devname, to mmap it
>                          */
> @@ -80,9 +76,7 @@ pci_uio_map_secondary(struct rte_pci_device *dev)
>                                 }
>                                 return -1;
>                         }
> -                       dev->mem_resource[res_idx].addr = mapaddr;
> -
> -                       i++;
> +                       dev->mem_resource[i].addr = mapaddr;
>                 }
>                 return 0;
>         }
> @@ -95,11 +89,12 @@ pci_uio_map_secondary(struct rte_pci_device *dev)
>  int
>  pci_uio_map_resource(struct rte_pci_device *dev)
>  {
> -       int i, map_idx = 0, ret;
> +       int i, ret;
>         uint64_t phaddr;
>         struct mapped_pci_resource *uio_res = NULL;
>         struct mapped_pci_res_list *uio_res_list =
>                 RTE_TAILQ_CAST(rte_uio_tailq.head, mapped_pci_res_list);
> +       uint8_t bar_mask = pci_get_bar_mask(dev);
>
>         /* allocate uio resource */
>         ret = pci_uio_alloc_resource(dev, &uio_res);
> @@ -110,31 +105,34 @@ pci_uio_map_resource(struct rte_pci_device *dev)
>         if (rte_eal_process_type() != RTE_PROC_PRIMARY)
>                 return pci_uio_map_secondary(dev);
>
> -       /* Map all BARs */
> +       /* Index maps[] by BAR number */
>         for (i = 0; i != PCI_MAX_RESOURCE; i++) {
> +               if ((bar_mask & (1 << i)) == 0)
> +                       continue;
> +
>                 /* skip empty BAR */
>                 phaddr = dev->mem_resource[i].phys_addr;
>                 if (phaddr == 0)
>                         continue;
>
>                 ret = pci_uio_map_resource_by_index(dev, i,
> -                               uio_res, map_idx);
> +                               uio_res, i);
>                 if (ret)
>                         goto error;
> -
> -               map_idx++;
>         }
>
> -       uio_res->nb_maps = map_idx;
> +       uio_res->nb_maps = PCI_MAX_RESOURCE;

So, IIUC, this changes the ("compact") map into a fixed size array of
all the possible bars.

Not the fault of this patch, but the mix of various limits in the
different code is messy.
It seems all maps (UIO/VFIO) could be sized against PCI_MAX_RESOURCE...


>
>         TAILQ_INSERT_TAIL(uio_res_list, uio_res, next);
>
>         return 0;
>  error:
> -       for (i = 0; i < map_idx; i++) {
> -               pci_unmap_resource(uio_res->maps[i].addr,
> -                               (size_t)uio_res->maps[i].size);
> -               rte_free(uio_res->maps[i].path);
> +       for (i = 0; i < PCI_MAX_RESOURCE; i++) {
> +               if (uio_res->maps[i].addr != NULL) {
> +                       pci_unmap_resource(uio_res->maps[i].addr,
> +                                       (size_t)uio_res->maps[i].size);
> +                       rte_free(uio_res->maps[i].path);
> +               }
>         }
>         pci_uio_free_resource(dev, uio_res);
>         return -1;
> @@ -149,6 +147,8 @@ pci_uio_unmap(struct mapped_pci_resource *uio_res)
>                 return;
>
>         for (i = 0; i != uio_res->nb_maps; i++) {
> +               if (uio_res->maps[i].addr == NULL)
> +                       continue;
>                 pci_unmap_resource(uio_res->maps[i].addr,
>                                 (size_t)uio_res->maps[i].size);
>                 if (rte_eal_process_type() == RTE_PROC_PRIMARY)
> @@ -166,10 +166,11 @@ pci_uio_remap_resource(struct rte_pci_device *dev)
>         if (dev == NULL)
>                 return -1;
>
> -       /* Remap all BARs */
> +       /* Remap mapped BARs only */
>         for (i = 0; i != PCI_MAX_RESOURCE; i++) {
> -               /* skip empty BAR */
> -               if (dev->mem_resource[i].phys_addr == 0)
> +               /* skip empty or unmapped BAR */
> +               if (dev->mem_resource[i].phys_addr == 0 ||
> +                               dev->mem_resource[i].addr == NULL)

We want to *re*map, meaning that it only concerns mapped entries.
So it seems checking only dev->mem_resource[i].addr is enough.


>                         continue;
>                 map_address = mmap(dev->mem_resource[i].addr,
>                                 (size_t)dev->mem_resource[i].len,


-- 
David Marchand
