Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD4E606A31A
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gnDiwyst
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 58A7140E01;
	Fri, 11 Dec 2026 18:37:13 +0100 (CET)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by mails.dpdk.org (Postfix) with ESMTPS id 22D6640DDC
 for <dev@dpdk.org>; Fri, 11 Dec 2026 18:37:11 +0100 (CET)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f03920c477so10803065ad.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 09:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797010629;
 x=1797615429; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ElPJlRPLcGu3jGc6DvWUWYgqmwSRIoIFgsT0ezeROgY=;
 b=gnDiwystsM0MA1NMx62cofBESdCxBdflQNWzjpi4dyV0paf7PRh0KZQVPuxyTe+dhe
 yZHtjGRcF6M2WIfkRtsGRC/oJdK8PcYvEOdpp8UK/UIq875yPH0ijiZIK/iiNk5RlDhT
 0NQOLSBuYW3g7cpUs30AwB54XffjZa9bc4KRymyQ93tMUanfSTon+oJNC6WRtn3W/8QG
 Pfocz1ZG80p6ws01HwiTQ723Oz2KhTMKxgeHz+k5HVLnux8BypE9zgAzAdTbx0TabL8a
 UzA9sg3ZWBfjuLv+C2qrlgGpFbY0ZQnTrcrNZEbC6IOTljZs8GXGsKjkG21Ui0oZkkJe
 lvnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010629; x=1797615429;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ElPJlRPLcGu3jGc6DvWUWYgqmwSRIoIFgsT0ezeROgY=;
 b=Vl5X2ZfVWf+St35vIUa+y5lP5BL3EtJut4j54isv/c/AdJAnYz+1zRTDanMHQoca/k
 vtPP/cMzWIcc9oDz6+PoS5yd8uPaOCY2n6Ww7AvE7iXdWfY3O916i734fb94UOyBWgc6
 RyypFrLChvzDvp7ROFsmqhsQrZ1+miqsluOGAgLJwxmxVGzn57bsRsCeQhPv5NefxSDN
 sXohyhPYOF8SlguYWMkiHA3Uo+uL3KBd2RCSUc8JeWmfHqZ5As/rkXZ8n6SPhf1VtCvK
 DkdjqYF8MEK4wn6osWn9hbij8wVM4ZxmYO5Icyzh0MUHNPRrcRlFqOdZVOApS17/4uY2
 RQfA==
X-Forwarded-Encrypted: i=1;
 AL+hErEHbzKS34KWg7nlYYAQxoexBnFEMSfNW5KB9AF5WzHROgrLOGJ3x8OOpVIsQDcFoE2VoAc=@dpdk.org
X-Gm-Message-State: AB4q+uFxE/wPo9neb/tcDzzTrQXYRNyfjmaDFntrxjimt04niYuzZt5Z
 Rv/tuH/cNoZp2zbDKFWXQTlUqiRxtSc22Cpjg+YGBpdLaprRUTgiHaEBGx18yATTRG0=
X-Gm-Gg: AZFdTZeEF4Vp7GKpKmD+pSCxTCE6s+ar1Fk4+g7flQDZytyqy8OfF/ASHDuodvLtcjo
 wRvUNI94cRGVYI4gvTRJGgs0YBt0CyLilfbruEgjqIUqp7JxpPBbJTHVCmbroM6T2TjJJiq1ct2
 HgVluZGhl/5KNL2vgFT1VZ/xvU7m6PXmXOr+z/1bhBnHpEgtxRhp/zT6snEvP/yPjGp95pbaZPE
 j7KqcA+NTrkcL4RMM3ncyWpp0DpoVtZvd9AM9OJKsejOaplj7I5ExZ1Yga+A7G8pk7q+8+GDi4x
 HUHYEF6f8AZn4uwLkrlaCAhn8KCO40UIdr+QCcYM6y57YEgPvj8Ck+x3lvbyeJceod/htVvXJ75
 Kg0GNdhNkyIfkgKK1AmUvNE/YiHysaS+LhU5y1qiZwaKy965UjebdQ24Z7Fq5vnHtAbtZVzXvP3
 sdFihkWLvrz9exd5f3dELePN45fp0yB7V6sEw85hx1JQrq6CBaAgPKCQ9y/nWGfHakk+pB85Ehz
 UEHBckN+IyxgrSXlcNfbqwrLO8hoeNYQ+oTmg/vYN/6hfSMQXRabO2ELGxY6bRyZYKLfSZeIjKc
 lqLH0gwdMRJRxA3mA4uPvj1kUsmFPdltyrolwNxBKiTqXYRIafpAXfauL6hzOxNnD1UJzw4=
X-Received: by 2002:a17:902:d545:b0:2ed:2b2f:8632 with SMTP id
 d9443c01a7336-2f47b8f094cmr34693375ad.22.1797010629240; 
 Fri, 11 Dec 2026 09:37:09 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d990914sm22609075ad.27.2026.12.11.09.37.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:37:08 -0800 (PST)
Date: Fri, 11 Dec 2026 09:37:07 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dariusz Sosnowski <dsosnowski@nvidia.com>
Cc: Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>, <dev@dpdk.org>
Subject: Re: [PATCH 00/13] net/mlx5: support nested E-Switch
Message-ID: <20261211093707.17ab05d8@phoenix.local>
In-Reply-To: <20261026162709.1292958-1-dsosnowski@nvidia.com>
References: <20261026162709.1292958-1-dsosnowski@nvidia.com>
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
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 26 Oct 2026 17:26:56 +0100
Dariusz Sosnowski <dsosnowski@nvidia.com> wrote:

> NVIDIA NICs and DPUs have an embedded switch (E-Switch)
> to which all associated functions (PFs, VFs, SFs) and physical ports
> are connected through virtual ports (vports).
> When E-Switch is in switchdev mode, it is exposed as a single IB device
> with multiple ports, owned by the PF (E-Switch manager).
> Uplink and each of the representor netdevs are bound to one of the IB device ports.
> mlx5 PMD probes the PF device and spawns ethdev ports
> for the uplink and for representors selected through representor devargs.
> Type and location of each port in the E-Switch topology
> are derived from phys_port_name of the related netdev.
> 
> Future FW and Linux kernel releases will introduce nested E-Switch.
> Nested E-Switch groups a set of VFs or SFs into a new E-Switch instance.
> Its architecture is similar to the regular E-Switch:
> there is a single IB device with multiple ports,
> owned by one of the grouped functions, which serves as the E-Switch manager
> (transfer proxy) of the nested E-Switch.
> Remaining grouped functions are bound to other IB device ports
> and serve as representors.
> 
> However, nested E-Switch differs from the regular one in ways
> which break assumptions made by mlx5 PMD:
> 
> - Ports of nested E-Switch are netdevs of real VFs/SFs,
>   not representor netdevs created on the PF.
>   Each of these functions has its own PCI or auxiliary device,
>   but the IB device can be opened only through the device of E-Switch manager.
>   mlx5 PMD assumes a one-to-one relation between rte_device and mlx5 common device,
>   and that all ethdev ports in a single E-Switch are spawned on the same rte_device.
> - These netdevs do not have phys_port_name.
>   Instead, they are related to devlink ports with VIRTUAL flavour.
> 
> Goal of this patchset is to allow mlx5 PMD to probe ports of nested E-Switch.
> Each of the grouped VFs/SFs is probed using its own PCI or auxiliary device,
> which mlx5 PMD associates with the IB device of the nested E-Switch.
> Representor devargs are not required for such ports
> and ethdev port name is the name of the probed device.
> Probing of ports not related to VIRTUAL devlink ports is unchanged.
> Other mlx5 class drivers (compress, crypto, regex, vdpa)
> still allow probing only through the IB device owner.
> 
> - Patches 1-5 - Rework Netlink helpers in common/mlx5,
>   so that they can be used in common driver code, before any ethdev port is spawned.
>   IB port number and IB port to ifindex queries no longer require
>   the IB port to netdev cache, generic netdev query is separated from switch info query,
>   and parent device (bus and device name) of a netdev is queried.
>   Also adds a check whether given device is an auxiliary device.
> - Patch 6 - When mlx5 common device is created, gathers a list of associated devices.
>   For each IB device port, the parent device of related netdev is added to the list.
> - Patch 7 - Uses associated devices list to find mlx5 common device for the probed rte_device
>   and passes the probed rte_device to mlx5 class drivers.
>   Only class drivers which explicitly opt in can be probed
>   through a device other than the IB device owner.
> - Patches 8-9 - Add Netlink queries for the devlink port related to a netdev
>   (through IFLA_DEVLINK_PORT attribute, available since Linux 6.2)
>   and for flavour of that devlink port.
> - Patch 10 - Adds a common check whether given device is managed by any mlx5 driver.
> - Patch 11 - Adds MLX5_ETH_FOREACH_SIBLING macro, which iterates over mlx5 ethdev ports
>   sharing the same mlx5 common device. It replaces iteration over ports
>   sharing the same rte_device, which is no longer valid for nested E-Switch.
> - Patch 12 - Allows probing mlx5 networking driver through associated PCI devices (VFs).
>   Ports related to VIRTUAL devlink ports are recognized as nested E-Switch ports:
>   port of IB device owner is the E-Switch manager, others are representors.
>   Only the port related to the probed device is spawned.
> - Patch 13 - Allows probing mlx5 networking driver through associated auxiliary devices (SFs).
>   Auxiliary device with multiport IB device is treated as nested E-Switch port.
> 
> Dariusz Sosnowski (13):
>   common/mlx5: rework IB port number query
>   common/mlx5: allow ifindex query without cache
>   common/mlx5: separate netdev info from switch info
>   common/mlx5: query parent device over Netlink
>   common/mlx5: add check for auxiliary device
>   common/mlx5: gather associated devices
>   common/mlx5: always use EAL device for probing
>   common/mlx5: query devlink port for netdevs
>   common/mlx5: get devlink port by port index
>   common/mlx5: add check for managed device
>   net/mlx5: add sibling device iteration macro
>   net/mlx5: allow associated devices
>   net/mlx5: allow multiport auxiliary device probe
> 
>  drivers/common/mlx5/linux/meson.build        |   6 +
>  drivers/common/mlx5/linux/mlx5_common_os.c   | 164 ++++++
>  drivers/common/mlx5/linux/mlx5_common_os.h   |   4 +
>  drivers/common/mlx5/linux/mlx5_nl.c          | 578 ++++++++++++++-----
>  drivers/common/mlx5/linux/mlx5_nl.h          |  67 ++-
>  drivers/common/mlx5/mlx5_common.c            | 108 +++-
>  drivers/common/mlx5/mlx5_common.h            |  54 ++
>  drivers/common/mlx5/windows/mlx5_common_os.c |  19 +
>  drivers/common/mlx5/windows/mlx5_common_os.h |   1 +
>  drivers/compress/mlx5/mlx5_compress.c        |   1 +
>  drivers/crypto/mlx5/mlx5_crypto.c            |   1 +
>  drivers/net/mlx5/linux/mlx5_ethdev_os.c      |  24 +-
>  drivers/net/mlx5/linux/mlx5_os.c             | 280 +++++++--
>  drivers/net/mlx5/linux/mlx5_os.h             |   2 +-
>  drivers/net/mlx5/mlx5.c                      |  81 ++-
>  drivers/net/mlx5/mlx5.h                      |   8 +
>  drivers/net/mlx5/mlx5_ethdev.c               |  40 +-
>  drivers/net/mlx5/mlx5_flow.c                 |  24 +-
>  drivers/net/mlx5/mlx5_mac.c                  |   8 +-
>  drivers/net/mlx5/mlx5_trigger.c              |  10 +-
>  drivers/net/mlx5/windows/mlx5_os.c           |  25 +-
>  drivers/regex/mlx5/mlx5_regex.c              |   1 +
>  drivers/vdpa/mlx5/mlx5_vdpa.c                |   1 +
>  23 files changed, 1221 insertions(+), 286 deletions(-)
> 
> --
> 2.43.0
> 


Lots of issues from AI review, this patch is not ready to merge.

Review: [PATCH v2 00/13] mlx5 associated devices / nested E-Switch

Series applies to main (27.03-rc0) and every commit builds with
-Dwerror=true for common/mlx5 + net/mlx5 (Linux, rdma-core 50).

Series summary

The lookup from rte_device to mlx5_common_device now goes only
through cdev->associated_devices. That list is filled in the primary
only, emptied on any fill error, and is never fixed up on removal.
That gives three regressions in existing (non-nested) setups:
secondary processes, netlink failure at create time, and hot-unplug.
See 06, 07 and 12. The simplest fix for most of them is to keep the
owner match in to_mlx5_device() unconditionally and treat the list
as an extension only.


Patch 06/13 common/mlx5: gather associated devices

Error: on failure the error path frees every entry, including the
owner entry inserted at the top of the function:

    release_return:
        while (ret < 0 && !TAILQ_EMPTY(&cdev->associated_devices)) {

mlx5_common_dev_create() then logs "Only owner device is allowed"
and continues, but after 07 the owner is no longer findable:
to_mlx5_device(cdev->dev) returns NULL. Remove returns -ENODEV and
leaks the cdev; a probe-again creates a second cdev on the same IB
device. Failures here are ordinary (no NETLINK_RDMA in a container,
mlx5_nl_portnum() failing on an old kernel). Free only the entries
added after the owner:

    release_return:
        if (ret < 0) {
            while ((assoc = TAILQ_FIRST(&cdev->associated_devices))
                   != NULL && !assoc->is_rte_device) {
                TAILQ_REMOVE(&cdev->associated_devices, assoc, next);
                mlx5_free(assoc);
            }
        }

(The owner is inserted first with TAILQ_INSERT_HEAD and the others
also at the head, so the owner is last. Insert the others with
TAILQ_INSERT_TAIL, or just walk and skip is_rte_device entries.)

Warning: for a multi-port IB device (VF-LAG bond, MPESW, socket
direct) the second PF's PCI device is now an associated device of
whichever PF is probed first. Before this series probing PF1 created
its own cdev. Now it finds PF0's cdev, and with probe_associated == 0
(all classes until 12) drivers_probe() fails with "Invalid device".
After 12, net on PF1 fails with ENOENT unless the port is VIRTUAL.
Which PF becomes the owner also depends on probe order. Restrict
association to the case it is meant for (ports whose devlink flavour
is VIRTUAL) or explain in the commit log why bond/MPESW users are
not affected.

Info: the commit log says the bus/name entries are "later on probe
... matched to allocated rte_device and replaced with that info".
Nothing in the series does that replacement; fix the text or the
code. Typo in 07 log: "prepars".


Patch 07/13 common/mlx5: always use EAL device for probing

Error: mlx5_associated_device_contains() falls through to the
bus/name compare for is_rte_device entries. dev and info share a
union, so info.bus_name is the rte_device pointer and info.dev_name
is NULL:

    if (assoc->is_rte_device && rte_dev == assoc->dev)
        return true;
    if (mlx5_dev_matches(rte_dev, assoc->info.bus_name,
                         assoc->info.dev_name))

That runs strcmp() on the bytes of a struct rte_device, and if it
ever matches, rte_pci_addr_parse(NULL). This runs for every probe
lookup. Make the cases exclusive:

    if (assoc->is_rte_device) {
        if (rte_dev == assoc->dev)
            return true;
        continue;
    }

Error: secondary process. mlx5_common_dev_create() jumps to exit
before mlx5_os_fill_associated_devices() in a secondary, so the list
is empty and to_mlx5_device() never matches anything there.
mlx5_common_dev_remove() returns -ENODEV, the cdev leaks, and
rte_dev_dma_map()/unmap() fail in the secondary. Keep the direct
owner check in to_mlx5_device():

    TAILQ_FOREACH(cdev, &devices_list, next) {
        if (rte_dev == cdev->dev ||
            mlx5_associated_device_contains(cdev, rte_dev))
            return cdev;
    }

That also covers the empty-list case from 06.


Patch 11/13 net/mlx5: add sibling device iteration macro

Info: mlx5_hw_proxy_port_allowed_stop() changes meaning. Before, any
other started port in the domain blocked the stop. Now only
representors do, so in MPESW a started second uplink (master, not
representor) no longer blocks stopping the proxy. If intended, say
so in the commit log.

Info: the trailing check in mlx5_eth_find_next_sibling() is dead;
the loop already leaves port_id == RTE_MAX_ETHPORTS:

    -	if (port_id >= RTE_MAX_ETHPORTS)
    -		return RTE_MAX_ETHPORTS;
    -
     	return port_id;


Patch 12/13 net/mlx5: allow associated devices

Error: mlx5_net_remove() now iterates MLX5_ETH_FOREACH_SIBLING(cdev),
which compares priv->sh->cdev. In a secondary, priv and sh are the
primary's shared memory, so priv->sh->cdev is the primary's cdev,
while the cdev passed in is the one the secondary allocated. No port
matches and nothing is closed on secondary detach. The old
RTE_ETH_FOREACH_DEV_OF(port_id, cdev->dev) worked in both. Either
keep the device-based iteration for remove, or compare by IB device
(sh) instead of cdev pointer.

Error: removing an associated device tears down the whole common
device. mlx5_common_dev_remove(assoc_dev) finds the owner's cdev,
calls drivers_remove(cdev, cdev->classes_loaded), which now closes
every sibling port including the owner's, then frees the cdev. EAL
still considers the owner device probed; its later remove gets
-ENODEV. The reverse order (owner removed first) leaves the
associated rte_devices with a driver but no cdev. Remove needs to
close only ports whose eth_dev->device == the removed device, and
release the cdev only when the owner itself goes away (or refcount
the cdev across its probed devices).

Warning: probe order dependency. If EAL probes an associated device
before the owner (higher-BDF owner, or SF numbering in 13),
to_mlx5_device() finds no cdev, mlx5_common_dev_create() tries to
open an IB device for a function that has none, and the probe fails
permanently. At least document that the owner must be probed first.
Better: fail with a clear message naming the requirement.

Warning: rte_eth_copy_pci_info(list[i].eth_dev, list[i].pci_dev) now
copies the owner's PCI info into ports whose eth_dev->device is the
associated device. That sets the wrong numa_node, and socket direct
is exactly the case where the two functions sit on different nodes.
Use the probed device:

    -	list[ns].pci_dev = owner_pci_dev;
    +	list[ns].pci_dev = RTE_BUS_DEVICE(dev, *list[ns].pci_dev);

(dev is known to be PCI on this path.) Keep owner_pci_dev only where
the owner's address is really needed (owner_pci for IB matching).

Info: check_virtual_port() opens a NETLINK_GENERIC socket and
resolves the devlink family for every NOTSET port, and each
associated-device probe walks all IB ports again. With N VF ports
that is O(N^2) socket opens at startup. Open the genl socket and
resolve the family once in mlx5_os_pci_probe_pf() and pass them
down.


Patch 13/13 net/mlx5: allow multiport auxiliary device probe

Error: 12 had an explicit runtime check in mlx5_os_auxiliary_probe()
rejecting cdev->dev != dev. This patch replaces it with
MLX5_ASSERT(cdev->dev == dev) in
mlx5_auxiliary_fill_single_spawn_data(). That path is reachable for
an associated SF when NETLINK_RDMA cannot be opened (the code falls
back to portnum = 1). In a non-debug build it then spawns the
associated SF on IB port 1 of the owner device. Keep a real check:

    if (cdev->dev != dev) {
        DRV_LOG(ERR, "dev %s is not owner of %s, cannot probe"
                " without NETLINK_RDMA",
                dev->name, cdev->dev->name);
        rte_errno = ENOTSUP;
        return -rte_errno;
    }

Warning: SF probe previously needed no RDMA netlink. Now a socket
open failure falls back to single port, but mlx5_nl_portnum()
returning 0 fails the probe outright. Treat both the same way (fall
back to portnum = 1 for the owner), or plain single-port SFs regress
on systems where the nldev query fails.

Info: rte_eth_representor_info_get() on an SF E-Switch master now
reaches mlx5_representor_info_fill(), which does
RTE_BUS_DEVICE(dev->device, struct rte_pci_device) on an auxiliary
device. This was already wrong for SFs, but 13 is what makes SFs
E-Switch managers. Guard with mlx5_dev_is_pci().
