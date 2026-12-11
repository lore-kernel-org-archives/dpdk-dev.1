Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE79606A325
	for <dpdk-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PubgNPvu
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 543A04275C;
	Fri, 11 Dec 2026 18:30:08 +0100 (CET)
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com
 [209.85.216.41])
 by mails.dpdk.org (Postfix) with ESMTPS id B5AF940E01
 for <dev@dpdk.org>; Fri, 11 Dec 2026 18:30:06 +0100 (CET)
Received: by mail-pj1-f41.google.com with SMTP id
 98e67ed59e1d1-3b49a6e8212so732102a91.2
 for <dev@dpdk.org>; Fri, 11 Dec 2026 09:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797010205;
 x=1797615005; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=escB1ftqfTzByEvPZP+yInR7Fdkh/JdrfFndrMT4Nrs=;
 b=PubgNPvuywcbfQGBgL+rDGY4UeS+oyHU5xr6Wi1Eau5gI03Km0lWe1XWnkyxEER1hO
 /tqE1UR23EJQHOf0pWZtXCxlGsyfZnE7QOLuWwUfykmTS7BVoM7QpQ7+vJ1bs+5Jknr/
 I44CmcXU0QvoghqAAM97JEWQHiCV7DCl3wFp7Dq/8sVbdn9DC+eXj/mcsIDhJ1lxeHt8
 om1RS4zwWX+9AMvGHffV3cAM9rA23CO/SS/6p9v9gz9UMenkh3XZA0PMAdWZT/qQuW4o
 N1fehZxR7MIdKy7ysoTx+5FFVVPSJ5TGSppOWzkXhO+hOxBwwqf5I8WgQmCrpFMni1hZ
 6pVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010205; x=1797615005;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=escB1ftqfTzByEvPZP+yInR7Fdkh/JdrfFndrMT4Nrs=;
 b=VOLUTO7PotUhp0VrLhBsLM4MRtnhYYq8nR/s/sha7Z7zNRhmTll61RAgQ1xpI5KGFv
 3K5KwyQEEicrzPumRmYLo5Y8vmGrL4KFsqeOB8nVE5BCynejJAg5prEBGUtGp4hCiKup
 QxkO5KnOVBeBMEhpEy6xHRsiuu3+X0e2kgXona/+Wyxe+Ox4COXR/AEK0MvL+P/Dc2H8
 EiGyEiQNILdhYiu88lwTUeyHGKtZHpufnFUPNbnAjr8RdgJnS5lLuC/adJYikO6uoYY5
 bjceq9nU0fECyQMm3gyxqBgPejqEq09DV2fKF66/R9s65PqKLbg0zQ53gWmN4BAuuvlE
 +M3g==
X-Forwarded-Encrypted: i=1;
 AL+hErHt8wFfCAxGjW/TTudBJJENcrC/loemESmi4dzxWUGSm8gujhdFM2rNHqmSk7N2yyNCKgs=@dpdk.org
X-Gm-Message-State: AB4q+uEkqD3IwK/QMC0ixNedi6YLZLC3wgG3jBxC22mAqCgFPQdV/2Nc
 +4aL/9dgb7wtrIOWAgLM55YGikXGuMBc6XVmOVzld8610Hby085DB3+MYjSg/WZaKw0=
X-Gm-Gg: AZFdTZeOrMZScjv5f4fmw+BvgfYyu7BaV/UEqjSGgm8doMsZwiDNtsPBkHwSEpQtM//
 N1nt8vADgZ6KY1w8JeQmKaJ602i5yCzR085Epf6TCzhNSJULPsqX4LNofpqmk712mQwnH4bXbl2
 X3F4i7cKzLIfv240u4xCgCHTMA3lKqWu1pbk0iijr0cm3zfXMHiEEbHR1C1PkpLvPwfCXQozUxq
 KtsTX4zE4+1sYN7Pb071Wq0NpfO5F6/Q/JEDg3nmPDBJWcLK0otwA5zGESt3+KdA6fs0yUfnuN6
 SpgaaHk54T4bZwWF0dhJc/W7YdIoeWgAemesgurLa303HNvp6f7HYbtY+sWw7WJNpct9PP7dfCb
 Rc1KHMgsGAKJ2hVS1XfbhPAg3rCx1Hs7Sh2bQx05O0n2DA0uYOlhSe2GIW5XbT45j3zjg6/5wWO
 5/Qykjw60jRJ94NJTzcyRf7CqkFK3Fuhubx1H+EcdPMGZ/DGjVY+FaMrGuQpM3PCha1uHJfQxX0
 RlsnCEFhXFLl4YpQaNsqPMMbm6AsPSoEfpNbOvP5BieBTknHhGO/Afk6TenrWVCz6Cg2hjwQX9w
 q7uR4d8VzDrmnce58wrLxF8F3COIrXedhlLmF1AXCMoPW2DeTmQFZ0rEHRTFm6+gPM6lPV8=
X-Received: by 2002:a17:90b:4c0a:b0:3b3:ec88:72a6 with SMTP id
 98e67ed59e1d1-3b8ba1c6724mr3234970a91.3.1797010204788; 
 Fri, 11 Dec 2026 09:30:04 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf08f04asm4547404a91.12.2026.12.11.09.30.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 09:30:04 -0800 (PST)
Date: Fri, 11 Dec 2026 09:29:58 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Dariusz Sosnowski <dsosnowski@nvidia.com>
Cc: Thomas Monjalon <thomas@monjalon.net>, Andrew Rybchenko
 <andrew.rybchenko@oktetlabs.ru>, Dmitry Kozlyuk <dmitry.kozliuk@gmail.com>,
 Viacheslav Ovsiienko <viacheslavo@nvidia.com>, Bing Zhao
 <bingz@nvidia.com>, Ori Kam <orika@nvidia.com>, Suanming Mou
 <suanmingm@nvidia.com>, Matan Azrad <matan@nvidia.com>, <dev@dpdk.org>
Subject: Re: [RFC PATCH 0/8] probe ports by network interface name
Message-ID: <20261211092958.05b6dd9a@phoenix.local>
In-Reply-To: <20261211135056.2698688-1-dsosnowski@nvidia.com>
References: <20261211135056.2698688-1-dsosnowski@nvidia.com>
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

On Fri, 11 Dec 2026 14:50:48 +0100
Dariusz Sosnowski <dsosnowski@nvidia.com> wrote:

> Goal of this RFC is to provide a more ergonomic way to probe
> ports associated with existing Linux network interface.
> This patchset contains a minimal working example for mlx5 driver.
> Hopefully this could also benefit other drivers
> relying on network interfaces, such as tap or af_packet.
> 
> Bifurcated network drivers use existing system interfaces
> as a backend for DPDK port, such as Linux netdev or IB devices
> in case of mlx5 driver.
> 
> On Linux, NVIDIA NICs with embedded switch (E-Switch) expose
> additional representor netdevs for each port connected to the switch.
> Probing representors requires:
> 
> - knowledge of switch topology to properly encode representor,
> - knowledge of the primary PCI/auxiliary device for the switch.
> 
> First requires users to translate netdev to representor devarg,
> to encode PF and VF or SF number, along with possible
> PCI controller index in case of representors of external vports.
> This is done for example through parsing netdev's phys_port_name
> string or relevant devlink port attributes.
> 
> Second requires more complex logic in case of mlx5 driver.
> For setups with shared E-Switch, such as Multiport E-Switch,
> there are multiple PFs connected by a single IB device.
> User is required to provide the BDF of the PF bound to the IB device,
> which involves traversal of whole netdev to IB port, to IB device
> topology.
> 
> This series adds the "kernel_ifname" argument
> in the class layer of the Ethernet class:
> 
>   class=eth,kernel_ifname=<name>[/driver=<driver>,args...]
> 
> It selects a single port by its network interface name.
> EAL calls a new optional class callback with the class layer.
> Without bus layer, ethdev asks the callbacks registered by drivers
> for the device of the network interface,
> and sets the bus and the name of the device.
> The PMD gets the name from the class layer.
> EAL does not know the "kernel_ifname" key.
> 
> The bus layer cannot be given with "kernel_ifname",
> because the driver finds the device.
> "kernel_ifname" is not accepted in the device arguments
> of the simplified syntax, or in the driver layer.
> 
> This patchset specifically forbids usage of "kernel_ifname"
> and "representor" together, because resulting probing logic
> would become too complex. For example:
> 
>   class=eth,kernel_ifname=pf0vf3,representor=vf[0-1]
> 
> Opens a question how to implement and define the logic:
> 
> - probe union of matched ports
> - probe intersection of matched ports
> - kernel_ifname names the device,
>   representor means representor on the device
>   - this also contradicts one of the goals
>     which is to use ifname in place of representor
> 
> Combining two device arguments leads to more "loose" API.
> Combination is rejected to simplify the probing API.
> 
> The new class callback is added at the end of struct rte_class,
> which is in a public header.
> Classes are defined only by DPDK libraries,
> so the size change is ignored in the ABI check.
> Is it acceptable in 27.03?
> 
> Series contains:
> 
> - Patch 1 - Small mlx5 fix for error handling on devargs parse.
> - Patch 2 - Fix ethdev port iteration with "class=eth,..." devargs
>   which have a driver layer.
> - Patch 3 - Add rte_if_nametoindex() to avoid platform-dependent code
>   at ethdev layer.
> - Patch 4 - Add an optional class callback to EAL,
>   called by rte_devargs_parse() with the class layer.
>   Without bus layer, the class may designate the device.
> - Patch 5 - Add "kernel_ifname" class argument to ethdev:
>   device lookup through callbacks registered by drivers,
>   port iteration, and a helper for PMDs.
> - Patch 6 - Allow iteration by device name in all buses which support
>   "name" bus parameter. This allows mlx5 SFs to be properly iterated on
>   with RTE_ETH_FOREACH_MATCHING_DEV() macro.
> - Patch 7 - Add mlx5 common function finding the device
>   of a network interface through RDMA netlink.
> - Patch 8 - Add mlx5 support for probing ports
>   by kernel_ifname device argument.
> 
> Dariusz Sosnowski (8):
>   net/mlx5: fix error code on devargs parsing failure
>   ethdev: fix port iteration with driver layer
>   eal: add function to get network interface index
>   eal: allow device class to designate device
>   ethdev: add network interface name device argument
>   ethdev: support port iteration on generic buses
>   common/mlx5: find device of network interface
>   net/mlx5: support probing port by network interface name
> 
>  devtools/libabigail.abignore                  |   7 +
>  doc/api/doxy-api-index.md                     |   1 +
>  doc/guides/nics/mlx5.rst                      |  25 ++++
>  doc/guides/prog_guide/devargs.rst             |   4 +
>  doc/guides/prog_guide/ethdev/ethdev.rst       |  12 ++
>  .../common/mlx5/linux/mlx5_common_auxiliary.c |   2 +-
>  drivers/common/mlx5/linux/mlx5_common_os.c    | 103 ++++++++++++++
>  drivers/common/mlx5/mlx5_common.h             |   4 +
>  drivers/common/mlx5/mlx5_common_private.h     |   1 +
>  drivers/common/mlx5/windows/mlx5_common_os.c  |  16 +++
>  drivers/net/mlx5/linux/mlx5_os.c              |  53 ++++++-
>  drivers/net/mlx5/mlx5.c                       |   8 +-
>  lib/eal/common/eal_common_devargs.c           |   8 ++
>  lib/eal/include/meson.build                   |   1 +
>  lib/eal/include/rte_class.h                   |  16 +++
>  lib/eal/include/rte_devargs.h                 |   4 +
>  lib/eal/include/rte_if.h                      |  41 ++++++
>  lib/eal/unix/meson.build                      |   1 +
>  lib/eal/unix/rte_if.c                         |  22 +++
>  lib/eal/windows/meson.build                   |   1 +
>  lib/eal/windows/rte_if.c                      |  16 +++
>  lib/ethdev/ethdev_driver.h                    |  58 ++++++++
>  lib/ethdev/rte_class_eth.c                    | 131 ++++++++++++++++++
>  lib/ethdev/rte_ethdev.c                       |  25 ++--
>  24 files changed, 545 insertions(+), 15 deletions(-)
>  create mode 100644 lib/eal/include/rte_if.h
>  create mode 100644 lib/eal/unix/rte_if.c
>  create mode 100644 lib/eal/windows/rte_if.c
> 
> --
> 2.43.0
>

You don't need to add rte_if_nametoindex(). Instead use the common pattern
of introducing needed wrappers in Windows OS shim. Doing it that way
keeps EAL smaller. Also ifnames are not a stable thing, they can change
while application is running.


The AI review came up with some things.

Review: [RFC 0/8] probe port by kernel network interface name
Dariusz Sosnowski, 11 Dec 2026

Applied cleanly to main (27.03-rc0). EAL, ethdev, bus and net/null
build with -Dwerror=true on Linux after patch 8. common/mlx5 and
net/mlx5 were not compiled (no rdma-core in the build environment).

Series summary
--------------

The direction is reasonable: the key lives in the eth class layer,
the resolver hook is generic in ethdev, and only the bond case
really needs driver knowledge (RDMA netlink). Four things need
rework before this goes past RFC:

- Patch 4 changes the layout of struct rte_class, which is in an
  installed header and registered through the stable
  rte_class_register(). 27.03 is not an ABI window.
- Patch 3 adds a public EAL API that is not needed; a Windows
  header shim for if_nametoindex() is enough.
- The interface name is resolved again at every step (resolver,
  probe, each iterator match) instead of once; only the ifindex is
  stable while the application runs.
- Two -a options resolving to the same device are silently
  collapsed to one, and the bond path in patch 8 can spawn the
  same representor twice under different port names.


Patch 3/8 eal: add function to get network interface index
-----------------------------------------------------------

Warning:

A new public header and experimental API is too much for a
one-line wrapper. The only caller, eth_kernel_ifname_cmp(), checks
for 0 and never looks at rte_errno, so the wrapper adds nothing.

Drop this patch. Windows has if_nametoindex() with the POSIX
signature in iphlpapi, so a header shim alongside the existing
dirent.h and sys/queue.h shims is enough:

  /* lib/eal/windows/include/net/if.h */
  #ifndef _NET_IF_H_
  #define _NET_IF_H_

  #include <rte_windows.h>
  #include <iphlpapi.h>

  #ifndef IF_NAMESIZE
  #define IF_NAMESIZE 16
  #endif

  #endif

Add iphlpapi to the EAL Windows ext_deps next to ws2_32. Keep it
as its own header rather than in rte_os_shim.h, so iphlpapi is not
pulled into every user of the shim. ethdev then includes
<net/if.h> and calls if_nametoindex() directly.


Patch 4/8 eal: allow device class to designate device
------------------------------------------------------

Warning:

struct rte_class is in rte_class.h, which is in the public headers
list, and rte_class_register() is exported as a stable symbol. An
out-of-tree class built against the old header has no
devargs_parse member; rte_devargs_parse() then reads past the end
of that object and calls whatever is there. The abignore entry
justifies this with "classes are defined only by DPDK libraries",
which the API does not enforce.

Either wait for the 27.11 ABI window, or keep the struct unchanged
and add a separate registration, for example:

  __rte_experimental
  int rte_class_devargs_parse_register(struct rte_class *cls,
                                       rte_class_devargs_parse_t fn);

with the callback table kept privately in eal_common_class.c.

Info:

The bus hook runs inside rte_devargs_layers_parse() but the new
class hook runs only in rte_devargs_parse(). rte_dev_iterator_init()
calls rte_devargs_layers_parse() directly and never sees the class
designation. Fine for this series, but the asymmetry should be
stated in the rte_class_devargs_parse_t doc comment.


Patch 5/8 ethdev: add network interface name device argument
-------------------------------------------------------------

Warning:

The interface name is a user-changeable label, and the series
keeps it as the reference long after probe. The name is not
interpreted anywhere (good), but it is turned into an ifindex
independently at each step:

  - eth_devargs_parse() -> resolver -> if_nametoindex() in
    mlx5_kernel_ifname_dev_name()
  - mlx5_os_pci_probe_pf() / mlx5_os_auxiliary_probe(),
    if_nametoindex() again
  - eth_kernel_ifname_cmp(), if_nametoindex() for every port on
    every iteration step

Only the ifindex is stable while the application runs. Names are
not: at boot, udev rules and NetworkManager rename interfaces while
the application may already be starting. Each lookup can see a
different name space:

  - before the rename, the configured name does not exist yet and
    probe fails with "No device found"
  - worse, the configured name may be a transient kernel name
    (eth1) that at that moment belongs to a different netdev, so
    the wrong port is probed
  - between probe and the testpmd attach iteration, the port can be
    renamed and is no longer found
  - a secondary process re-parsing the same devargs string through
    hotplug_mp later resolves a different device or none

Resolve the name once, in eth_devargs_parse(), and carry the
ifindex from there on:

  - resolver callback takes the ifindex:
      typedef int (*rte_eth_kernel_ifname_resolve_t)(
              unsigned int ifindex, struct rte_devargs *da);
  - struct rte_eth_devargs holds "unsigned int kernel_ifindex"
    instead of the char[16] name, and the mlx5 probe paths compare
    list[i].ifindex / spawn.ifindex against it directly
  - rte_eth_iterator_init() resolves kernel_ifname once and rewrites
    the class string to an ifindex key, so eth_dev_match() compares
    dev_info.if_index against a number and never touches the name

The name should only appear in log messages after that point.

Resolving once fixes everything after probe, but not the boot race
at the lookup itself; that is inherent to selecting by name. The
documentation in ethdev.rst and mlx5.rst must say so: the
application has to start after interface naming has settled (for
systemd, order the unit after the udev and NetworkManager units
that rename the interface), and transient kernel names must not be
used.

Devargs from the EAL command line are matched to devices with
rte_bus_find_devargs(), which returns the first entry with the
same bus and name. Both of these resolve to the same PCI device:

  -a class=eth,kernel_ifname=pf0vf0 -a class=eth,kernel_ifname=pf0vf1

The second entry is never used and pf0vf1 is silently not probed.
The same happens when mixed with a legacy
"-a <BDF>,representor=vf1". The representor syntax can express a
list; kernel_ifname cannot, so users will hit this immediately.
At minimum reject it: in rte_devargs_add(), fail when an entry with
the same bus and name is already in devargs_list. Better, allow a
list value (kernel_ifname=[pf0vf0,pf0vf1]) and resolve each name,
requiring they designate the same device.

Info:

eth_kernel_ifname_cmp() matches any port whose dev_info.if_index
equals the interface. af_xdp and tap also report the netdev they
are attached to, so "class=eth,kernel_ifname=eth1" in testpmd
port attach will also set up an af_xdp port bound to eth1. Restrict
the iterator match to ports whose rte_device is the one the
resolver designated, or document it.

rte_eth_devargs_parse_kernel_ifname() must be called after
rte_eth_devargs_parse() because the latter clears eth_devargs.
That ordering dependency is easy to get wrong in the next PMD;
consider folding it into a single helper taking struct rte_devargs.

A generic Linux fallback resolver in ethdev, reading the
/sys/class/net/<name>/device link (PCI function or auxiliary SF),
would cover PF, VF, SF and representor netdevs of any driver.
Only the mlx5 bond case needs the RDMA netlink walk in patch 7.
Without it the new class key works for one vendor only.

Release notes entry for the new class argument is missing.


Patch 6/8 ethdev: support port iteration on generic buses
----------------------------------------------------------

Info:

The commit message describes a bug (ports of an attached auxiliary
device are not set up by testpmd) present since the auxiliary bus
was added. Add a Fixes: tag and Cc: stable@dpdk.org, like patch 2.


Patch 8/8 net/mlx5: support probing port by network interface name
-------------------------------------------------------------------

Warning:

In the bond branch of mlx5_os_pci_probe_pf(), kernel_ifname now
accepts PFVF/PFSF/PFHPF ports of every bonded PF under the owner
PCI device, with pf_bond = pf_num. build_port_name() prefixes the
port name with dpdk_dev->name, so a PF1 representor probed this way
is named "<PF0 BDF>_mlx5_bond_0_...pf1vf0", while probing PF1 with
representor=pf1vf0 names it "<PF1 BDF>_mlx5_bond_0_...pf1vf0".
The already-spawned check in mlx5_dev_spawn() is by name only, so
the same vport can end up as two ethdev ports. Either keep the
spawn under the PCI function that owns the PF (resolve to that
function in patch 7 rather than the bond owner), or make
build_port_name() use the PF's own address for bond representors.

Info:

mlx5_os_parse_eth_devargs() sets rte_errno = EINVAL for every
parse failure; the helpers return a negative errno, use it:

  ret = rte_eth_devargs_parse_kernel_ifname(dev->devargs, eth_da);
  if (ret < 0) {
          ...
          rte_errno = -ret;
          return ret;
  }

Same applies to the two sites fixed in patch 1.
