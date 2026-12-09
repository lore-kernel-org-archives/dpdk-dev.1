Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE24606A31D
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 17:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A2KlR87/
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 20898406BB;
	Wed,  9 Dec 2026 18:09:44 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by mails.dpdk.org (Postfix) with ESMTPS id 46A1D402E1
 for <dev@dpdk.org>; Wed,  9 Dec 2026 18:09:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796836182;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=MKuyB+2qKkf1n2as7t3PgqssJHYaHE+L24Wp1DRaatY=;
 b=A2KlR87/DdAFgkiI6xHD0tcrTmi4eWtjM4PeMVuocLspMYupnbmYZlFKRpRrcQiAZcd/r4
 /7JviHTmX1GX3+DmJ4rp8Flx6y/3u0hpIf6313kvGxCWhnBk1oFrQFQAT163+s1UCtK2HO
 k+MZef9IoLSpZGRmlTLAQ5IYjAI+/LA=
X-MC-Rep: binary re single
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-300-F5JOu4GqPYWobK-sdFsgKQ-1; Wed,
 9 Dec 2026 17:09:35 +0000
X-MC-Unique: F5JOu4GqPYWobK-sdFsgKQ-1
X-Mimecast-MFC-AGG-ID: F5JOu4GqPYWobK-sdFsgKQ_1796836173
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id EDAC418FFAED; Wed,  9 Dec 2026 17:09:32 +0000 (UTC)
Received: from rh.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 4068B195606E; Wed,  9 Dec 2026 17:09:28 +0000 (UTC)
From: Kevin Traynor <ktraynor@redhat.com>
To: stable@dpdk.org
Cc: dev@dpdk.org, Abhishek Marathe <Abhishek.Marathe@microsoft.com>,
 Ali Alnubani <alialnu@nvidia.com>, Hemant Agrawal <hemant.agrawal@nxp.com>,
 Jerin Jacob <jerinj@marvell.com>, John McNamara <john.mcnamara@intel.com>,
 Ju-Hyoung Lee <juhlee@microsoft.com>, Kevin Traynor <ktraynor@redhat.com>,
 Luca Boccassi <luca.boccassi@gmail.com>,
 Raslan Darawsheh <rasland@nvidia.com>, Shani Peretz <shperetz@nvidia.com>,
 Thomas Monjalon <thomas@monjalon.net>,
 "Richardson, Bruce" <bruce.richardson@intel.com>
Subject: 25.11.5 patches review and test
Date: Wed,  9 Dec 2026 17:09:22 +0000
Message-ID: <20261209170924.554268-1-ktraynor@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 0hu9MS_kraeOwf_VehAic5WKeH8EZIGABlLNPUw3pQ8_1796836173
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Here is a list of patches targeted for stable release 25.11.5.

The planned date for the final release is 11th January 2027.

Please help with testing and validation of your use cases and report
any issues/results with reply-all to this mail. For the final release
the fixes and reported validations will be added to the release notes.

Note, this is a huge release with almost 500 fixes. So please test
carefully in your areas of interest. 

A release candidate tarball can be found at:

    https://dpdk.org/browse/dpdk-stable/tag/?id=v25.11.5-rc1

These patches are located at branch 25.11 of dpdk-stable repo:
    https://dpdk.org/browse/dpdk-stable/

Thanks.

Kevin

---
Aarnav JP (7):
      common/cnxk: validate xform in inline IPsec session
      test/security: fix 5-fragment IP reassembly vector
      common/cnxk: fix use-after-free during MACsec teardown
      common/cnxk: check Tx scheduler queue allocation bounds
      common/cnxk: check Rx queue before configuring flow control
      common/cnxk: check representor count before copying map
      common/cnxk: check for null callback in CPT interrupt

Adrian Schollmeyer (1):
      build: fix cross-compilation to x86-64

Akhil Goyal (2):
      raw/cnxk_bphy: fix Doxygen documentation
      raw/cnxk_gpio: fix out-of-bound access for negative GPIO

Aleksandr Khromov (1):
      net: fix signed shift overflow in IPv6 checksum

Alexander Goodkind (1):
      net/bnxt: fix aliasing in firmware command writes

Alexey Simakov (3):
      net/enic: check notify set return value during init
      app/graph: fix connection buffer leak
      ip_frag: fix IPv6 fragmentation of short packets

Alok Mishra (1):
      common/cnxk: fix CPT CQ base address calculation

Amiya Ranjan Mohakud (1):
      common/cnxk: fix duplicate mailbox in NPA aura pool init

Anatoly Burakov (26):
      net/nbl: fix use after freeing device
      net/ixgbe: fix missing HW write in IPsec
      net/iavf: fix memory leak on IPsec SP delete
      net/iavf: fix leak on IPsec init failure
      interrupts: fix event array copy in duplicated instance
      eal/linux: fix closing of event FDs not owned by EAL
      net/ice: do not include private headers in testpmd
      net/ixgbe: make ethertype filter table dynamic
      net/ixgbe: fix syn filter priority
      net/ixgbe: fix ntuple filter priority
      net/ixgbe: fix L4 protocol parsing for ntuple
      net/ice: release ACL slot on entry creation failure
      net/ice: fix inconsistent state on FDIR failure
      net/iavf: keep device stopped if start fails
      net/iavf: fix false success on flow validation
      net/iavf: fix memory leaks around IRQ resources
      net/iavf: fix generic flow error-path leaks
      net/iavf: fix IPsec flow metadata leaks
      ethdev: fix flow conversion with null buffer
      ethdev: add missing action types to flow conversion
      ethdev: prevent overflow in indirect flow action conversion
      net/ixgbe: fix EEPROM callback checks
      net/ixgbe: fix PTP packet detection
      ethdev: fix MACsec item support in flow conversion
      net/iavf: fix null engine for egress security flows
      net/iavf: skip RSS teardown during PF-initiated reset

Andrei-Niculae Petre (1):
      examples/l3fwd: fix build with dataplane debug

Andrey Mokrushin (4):
      acl: reject rules with inverted range
      net: fix tunnel parsing of non-IP packets
      gso: fix segmentation of unsupported tunnel packets
      gro: fix returned packet count after UDP fragment merge

Andrey Yudin (1):
      graph: fix xstats of cloned node

Andy Moreton (13):
      common/sfc_efx/base: reduce stack in RSS context table write
      common/sfc_efx/base: reduce stack in get addr regions MCDI
      common/sfc_efx/base: reduce stack in set addr regions MCDI
      common/sfc_efx/base: reduce stack in netport stat describe
      common/sfc_efx/base: fix filter saved spec handling
      common/sfc_efx/base: fix annotations in client MAC addr get
      common/sfc_efx/base: fix annotations in HW-SW mask converter
      common/sfc_efx/base: fix annotations in get fixed port props
      common/sfc_efx/base: fix annotations in SW-HW enum converter
      common/sfc_efx/base: fix annotation in netport stat describe
      common/sfc_efx/base: fix flex array in netport stat describe
      common/sfc_efx/base: fix filter in SW-HW mask converter
      common/sfc_efx/base: rework SW mask to HW enum converter

Anurag Mandal (32):
      net/af_xdp: fix default device plugin path
      net/iavf: defer device start when PF VSI not ready
      net/iavf: change no-poll flag to atomic
      net/iavf: fix VF reset detection on fast ARQ bit flip
      net/iavf: skip flow flush during PF-initiated reset
      doc: fix typo in Intel VF guide
      net/ice: fix PHY capabilities buffer leak
      net/ice: fix disabling outer VLAN insertion
      net/ice: fix unchecked Tx time context allocation
      net/iavf: fix memory leaks in RSS flow engine
      net/i40e: fix floating VEB leak
      net/i40e: fix FDIR memzone leak
      net/iavf: fix RSS rule overwriting an existing one
      net/ice: fix DDP package double free on init failure
      net/ice: fix resource leaks on port close
      net/ice: fix DDP filename leak
      net/ice: fix main VSI leak on init failure
      net/ice: fix MAC and VLAN filter leak on VSI release
      net/ice: fix FDIR resource leak on setup failure
      net/ice: fix ACL profile segment leak
      net/ice: fix RSS rule overwriting an existing one
      net/ice: fix null dereference on ACL init failure
      net/ice: fix DCF hardware init error path
      net/ice: fix DCF parent adapter init error path
      net/ice: fix DCF queue config buffer leak
      net/ice: fix DCF QoS buffer leak on commit
      net/ice: fix DCF QoS bandwidth replay config leak
      net/ice: fix DCF TM config leak on close
      net/ice: fix DCF representor info leak on close
      net/ice: fix DCF port leak on probe failure
      net/iavf: drain in-flight Tx before reset
      net/iavf: keep watchdog armed for the whole reset window

Artem Novikov (3):
      net/ice: remove unreachable DCF scheduler branch
      net/ice: ignore WRED parameters for tail drop in DCF
      net/i40e: fix ethertype filter restore diagnostics

Artin Davari (1):
      app/testpmd: fix crash in flow rule parser

Atul Patel (1):
      net/cpfl: fix VF ID calculation for vCPF

Banoth Saikumar (1):
      net/mlx5: skip DevX Tx memory allocation for Verbs

Bing Zhao (3):
      net/mlx5: process all RDMA monitor Netlink events
      net/mlx5: fix local and host representor name collision
      net/mlx5/hws: fix eCPRI flow matching in strict mode

Bruce Richardson (33):
      net/ring: remove internal devarg
      ethdev: remove use of strncpy
      eventdev: improve bounds checks for names in adapter create
      vhost: remove use of strncpy
      common/cnxk: replace strncpy with strlcpy
      common/mlx5: replace strncpy with strlcpy
      crypto/mvsam: replace strncpy with strlcpy
      crypto/scheduler: replace strncpy with strlcpy
      event/cnxk: replace strncpy with strlcpy
      net/ark: replace strncpy with strlcpy
      net/bnx2x: replace strncpy with strlcpy
      net/cnxk: replace strncpy with strlcpy
      net/dpaa: replace strncpy with strlcpy
      net/ionic: replace strncpy with strlcpy
      net/mlx4: replace strncpy with strlcpy
      net/mlx5: replace strncpy with strlcpy
      net/nfp: replace strncpy with strlcpy
      net/qede: replace strncpy with strlcpy
      net/softnic: replace strncpy with strlcpy
      net/vhost: replace strncpy with strlcpy
      net/virtio: replace strncpy with strlcpy
      net/iavf: disable broken QinQ strip on Rx
      net/iavf: fix VLAN tag placement logic
      net/i40e: fix error handling for QinQ filter
      net/intel: fix overflow on store of single-queue settings
      eal: fix C++ build when stdatomics is set
      net/ice: check for missing fixed speed setting
      net/ice: fix overflow on storing devargs
      net/ice: fix storing field offset arg
      vdpa/ifc: fix argument parsing
      net/e1000: revert queue number
      net/ice: fix silent drop of MAC addresses in ACL rules
      net/iavf: fix outer QinQ tag for tunnelled packets

Chen Zhao (1):
      net/netvsc: fix event buffer leak on realloc failure

Chengwen Feng (1):
      ethdev: fix hiding zero-valued registers in telemetry

Chenna Arnoori (1):
      net/bnxt: fix bounds in MAC address pool index

Christophe Fontaine (1):
      bpf/arm64: fix offset type to allow a negative jump

Ciara Loftus (17):
      app/testpmd: fix stale queue count check order
      net/i40e: preserve RSS RETA across port stop and start
      net/i40e: program default RSS RETA at port configure
      net/ice: fix Tx queue capacity sizing after TM commit
      net/ice: skip TC validation if hierarchy committed
      net/ice: fix Rx queue count reporting after TM commit
      net/ice: update Rx supported offloads masks
      net/ice: fix Rx vector path offload masks
      net/ice: fix ACL entry limit on devices with 8 ports
      net/iavf: fix race between watchdog enable and disable
      net/ice: fix DCF probing when ACL is unavailable
      net/iavf: fix crash in Tx drain on PF reset
      net/iavf: fix event handler leak on init failure
      net/iavf: fix watchdog clearing reset state during recovery
      net/ice: derive Rx/Tx offload capabilities from path masks
      net/iavf: derive Rx/Tx offload capabilities from path masks
      net/iavf: fix reset race condition

Dakota Sicher (1):
      net/bnxt/tf_ulp: fix parent MAC lookup path handling

Dariusz Sosnowski (3):
      net/mlx5: fix mini CQE compression format log
      net/mlx5: fix link interrupt capability on Windows
      net/mlx5: fix link status query

David Marchand (14):
      net/mlx5: fix promiscuous inconsistency on port start
      net/mlx5: reset promiscuous modes on device close
      hash: fix GFNI stubs export
      hash: fix GFNI helpers for building with -O0
      vdpa/mlx5: fix check on error interrupt FD
      eal/freebsd: fix FD leak in alarm subsystem
      test: defer timer initialization
      bus/fslmc: fix device name leak
      net/memif: fix some interrupt FD leaks
      devtools: fix matching in doc check
      drivers/net: fix reported VMDq capability
      doc: fix DCB capability for some Intel drivers
      drivers/net: fix reported RSS capability
      net/tap: fix FD leak on netns change

Dawid Wesierski (2):
      net/iavf: fix bandwidth config of unshaped queues
      net/iavf: fix crash in TM ops without QoS capability

Deepthi Kavalur (1):
      net/ice/base: fix loop counter type in recipe creation

Denis Lyulin (2):
      net/bnxt: fix memset size in Tx queue start
      net/bnxt: fix integer overflow in device reset

Dillon Ladd (1):
      dts: fix TRex packet stream for line rate testing

Dimon Zhao (1):
      net/nbl: fix MTU setting

Dmitriy Matveichev (1):
      net/memif: unregister callback on error in listener handler

Dragos Tarcatu (2):
      examples/l2fwd-event: fix port statistics memset
      eal/x86: check OS support for AVX and AVX512 state

Erez Shitrit (1):
      net/mlx5/hws: add DF bit for IPv4 header in NAT64 action

Evgeny Sokolov (5):
      net/bonding: add log for MAC address restore failure
      net/bnxt: fix MPC channel disable mask
      net/bnxt: check flow RSS config
      net/bnxt: fix context DMA array allocation size
      net/bnxt/tf_ulp: fix meter burst size

Farah Smith (3):
      net/bnxt: check packet type indexing for v3 completion
      net/bnxt/tf_core: fix out-of-bounds read in TCAM get
      net/bnxt/tf_core: add response bounds checks

Frank Dressler (2):
      net/af_packet: fix rollover fanout mode
      doc: fix qdisc bypass default in af_packet guide

Gagandeep Singh (4):
      app/crypto-perf: reset mbuf state for IPsec outbound
      crypto/dpaa2_sec: fix GCM decrypt buffer overflow
      crypto/dpaa2_sec: fix FLE pool leak on sec FD failure
      bus/dpaa: simplify buffer release loop

Harman Kalra (1):
      common/cnxk: fix mailbox message size underflow

Hemant Agrawal (8):
      net/dpaa: fix double close and null deref on remove
      net/dpaa: propagate FMC init errors during probe
      net/dpaa: fix resource leak on probe failure
      net/dpaa: fix free port resources on close
      mempool/dpaa: fix use-after-free during pool cleanup
      dma/dpaa: fix data validation on completion path
      bus/dpaa: accept QDMA device name in devargs
      net/dpaa2: fix integer overflow in CCSR region mapping

Hernan Vargas (5):
      bbdev: remove spurious error log during queue dump
      baseband/acc: fix available descriptor count for dequeue
      baseband/acc: fix FFT window index in VF-to-PF requests
      baseband/acc: fix interrupt ring stall on unknown queue
      baseband/acc: fix LDPC encoding when switching block modes

Huisong Li (2):
      examples/l3fwd-power: fix uncore deinit for non-legacy
      examples/l3fwd-power: fix uncore help and log info

Itai Sharoni (1):
      net/mlx5: reject unsupported GRE and NVGRE flow patterns

Ivan Malov (4):
      net/sfc: set Rx queue type flags from scratch on queue setup
      net/sfc: drop wrong static qualifier from iterator variable
      common/sfc_efx/base: fix reading advertised autoneg ability
      net/sfc: fix shared adapter pointer in secondary process

Jack Bond-Preston (2):
      bitops: clarify power-of-two alignment limits
      crypto/armv8: validate xform auth key length

Janardhanan Arumugam (1):
      net/ice/base: fix out-of-bounds accesses in DDP and NVM code

Jasper Tran O'Leary (1):
      net/gve: fix RSS config memory leak on close

Jay Ding (1):
      net/bnxt/tf_ulp: fix meter stats race with cache thread

Joey Zhong (3):
      net/bnxt/tf_ulp: enforce bounds in bitstream extraction
      net/bnxt/tf_ulp: fix HA timer spinlock leak
      net/bnxt/tf_core: fix out-of-bounds accesses

Joseph Wong (7):
      net/bnxt: fix stack exhaustion in flow stats
      net/bnxt: add VF ID boundary check before usage
      net/bnxt: fix bounds on firmware-reported resource counts
      net/bnxt: fix VF info alloc error path memory leak
      net/bnxt: fix NVRAM directory integer overflow
      net/bnxt/tf_ulp: check bounds for FW-supplied IDs
      net/bnxt/tf_ulp: fix bit allocator out-of-bounds read

Joshua Washington (3):
      net/gve: fix TSO segment offset calculation
      net/gve: introduce Tx packet preparation for DQO format
      net/gve: validate minimum header length for TSO packets

Jun Yang (2):
      mempool/dpaa2: look up ops index locally in secondary
      bus/dpaa: fix hang on FQ shutdown

Junlong Wang (1):
      net/zxdh: fix queue interrupt enabling

Kai Ji (1):
      test/crypto: use standard memcpy for wireless cipher IV

Keegan Freyhof (3):
      net/bnxt: harden sprintf bounds for device memory names
      net/bnxt: prevent out-of-bounds access in AVX2 v2 Rx
      net/bnxt: prevent out-of-bounds access in AVX2 CRx

Kevin Traynor (1):
      crypto/ipsec_mb: limit IPsec MB to versions below 3.0.0

Kiran Kumar K (2):
      app/testpmd: fix flex item config buffer overflow
      app/testpmd: fix error handling in flow API commands

Kishore Padmanabha (9):
      net/bnxt: fix TPA agg Rx descriptor and VNIC query bounds
      net/bnxt: fix memory leak in VF VNIC query error path
      net/bnxt: check RSS queues and context init offset
      net/bnxt/tf_ulp: fix promiscuous mode set
      net/bnxt: validate index in pool manager API
      net/bnxt: validate direction index in TPM table
      net/bnxt/tf_ulp: fix tunnel list memory corruption
      net/bnxt: randomize flow table hash seed
      net/bnxt: fix hot upgrade lock handling

Kobi Kenzi (1):
      doc: fix typo in cnxk guide

Krzysztof Galazka (1):
      net/ice/base: fix integer overflow in RL profile calculation

Luca Boccassi (1):
      maintainers: update email address

Maayan Kashani (11):
      net/mlx5: fix HWS meter ASO SQ leak on multi-port init
      vdpa/mlx5: fix RSS flow leak on steering update failure
      vdpa/mlx5: fix memory leak with no enabled Rx queue
      eal/linux: fix dirty flag for reused hugepages in legacy mem
      drivers: fix ASan ODR violation on mlx glue symbols
      net/mlx5: fix table leak on HWS sample action destruction
      app/testpmd: fix VXLAN-GPE and GENEVE custom port parsing
      net/mlx5: fix external egress flow group translation
      net/mlx5: fix write-after-read in flow modify action
      net/mlx5: fix double free of HWS counter pool name
      net/mlx5: report HWS counter pool allocation failure

Manish Kurup (7):
      net/bnxt/tf_core: fix CPM pool-use list insertion
      net/bnxt/tf_core: fix TCAM alloc-set key copy
      net/bnxt/tf_core: fix SRAM allocation failure handling
      net/bnxt/tf_core: validate TCAM entry get response
      net/bnxt/tf_ulp: check EM key pad result
      net/bnxt/tf_core: fix buffer leaks in RM create DB
      net/bnxt/tf_core: fix TPM pool create error return

Marat Khalili (1):
      bpf/validate: fix mask calculation for 32-bit operations

Marcel Telka (1):
      net/ice: fix missing bytes when getting EEPROM data

Marek Kasiewicz (1):
      net/iavf: fix interrupt callback race on close

Maxime Coquelin (4):
      vhost: fix double-fetch vulnerability in control queue
      vhost: fix out-of-bounds read in control virtqueue handler
      vhost: fix inflight descriptor table overflow
      vhost: fix indirect descriptor table double fetch

Maxime Leroy (3):
      net/tap: fix crash on Tx queue release after reconfigure
      net/tap: support Rx queue interrupt enable/disable
      net/tap: drain queue FD in Rx interrupt mode

Mikhail Mamatov (1):
      net/mlx5: restore fake mbuf guards on Rx replenish failure

Mohammad Shuab Siddique (8):
      net/bnxt: validate TPA aggregation ID from completions
      net/bnxt: fix VNIC filter list walk stopping early
      net/bnxt: fix crash when creating invalid flow
      net/bnxt: fix VF RSS hash mode configuration
      net/bnxt/tf_core: fix race in TFC memory release
      net/bnxt/tf_core: fix message bounds and hot upgrade limit
      net/bnxt: use long descriptors for Tx checksum offload
      net/bnxt: move ULP stats timer thread to dedicated CPU

Morten Brørup (7):
      net: revert IPv6 traffic class and flow label fields
      mempool: fix private data area size alignment
      net/vhost: fix SW checksum when zero
      net/virtio: fix checksum offset check in Rx path
      vhost: fix checksum offset check in Rx path
      gro: fix packet type comparisons
      examples/l3fwd: fix RFC 1812 checks

Omar Munchaev (2):
      net/intel: fix use of offload validation function
      net/ice: fix missing type casts for flex descriptors

Orgad Shaneh (1):
      net/mana: fix Rx interrupt vector beyond device count

Pavan Nikhilesh (4):
      event/cnxk: fix out-of-bounds access
      eventdev: fix vector adapter power-of-2 size check
      event/cnxk: advertise CN20K preschedule capabilities
      event/cnxk: fix new-event burst enqueue with LMTST

Prashant Gupta (2):
      net/dpaa: fix Rx queue shutdown before init
      bus/dpaa: fix channel and work queue decoding on shutdown

Pravin Pathak (1):
      event/dlb2: fix race condition during dynamic linking

Radu Nicolau (2):
      crypto/ipsec_mb: fix segmented out-of-place null cipher
      test/crypto: fix enqueue/dequeue callback case

Raghavendra Ningoji (9):
      raw/ntb: fix peer memory window count check
      raw/ntb: fix memory window bound in address remapping
      raw/ntb: fix memory window leaks
      raw/ntb: fix doorbell interrupts with VFIO MSI-X
      raw/ntb: fix Rx of incomplete packets
      raw/ntb: fix double free of Rx mbufs on stop
      raw/ntb: fix peer device status access
      raw/ntb: fix queue setup checks
      raw/ntb: fix queue leaks on setup

Rahul Bhansali (1):
      common/cnxk: fix NIX QINT count reset

Rakesh Kudurumalla (1):
      net/cnxk: fix custom inbound SA condition check

Randy L Tice (1):
      drivers: fix CN20K mbuf size truncation

Rita Ruvinsky (3):
      net/mana: fix MR length truncation for chunks over 4GB
      net/mana: fix double free of mbuf on Rx WQE post failure
      net/mana: fix Tx stall from queue space check

Robert Sanford (4):
      fib6: fix tbl8 index overflow
      rib: fix undefined behavior in left shifts
      fib: fix full table overwrite on address wraparound
      fib6: fix full table overwrite on address wraparound

Roman Khromenok (4):
      ethdev: fix out-of-bounds read of SFF-8636 thresholds
      ethdev: fix SFF-8472 external Rx power calibration
      ethdev: fix SFF-8472 calibration overflow
      app/procinfo: fix module EEPROM dump of multiple ports

Rongwei Liu (2):
      net/mlx5: fix aggregated affinity template validation
      net/mlx5: fix suffix groups without default FDB rule

Rupesh Chiluka (2):
      common/cpt: use timing-safe digest comparison
      lpm: fix SVE bulk lookup loop bound for small bursts

Ryan Wolfe (2):
      net/gve: advertise Rx scatter in GQI queue format
      net/gve: reject MTU needing Rx scatter when disabled

Samar Yadav (1):
      net/virtio-user: fix eventfd sharing in secondary process

Sandeep Penigalapati (18):
      net/af_xdp: fix shared UMEM refcount corruption
      net/iavf: fix null dereference in eCPRI FDIR pattern
      net/ixgbe: fix spurious MACsec event on E610
      net/ixgbe: fix null dereference on EEPROM write for E610
      net/ixgbe: fix VF link status for E610
      net/ice: fix max number of descriptors for E830
      net/failsafe: fix double release of sub-device port
      net/failsafe: fix queue release without sub-device op
      net/failsafe: fix MAC address pool size and replay
      net/failsafe: ignore unsupported link status update
      net/failsafe: fix Rx/Tx burst after sub-device removal
      net/iavf: fix minimum virtchnl API version log
      net/ice: fix DCF minimum virtchnl API version log
      doc: fix igb NIC speed
      doc: fix ice guide
      doc: fix i40e guide
      doc: fix ixgbe guide
      doc: fix Intel VF guide

Serhii Iliushyk (1):
      net/ntnic: check virt queue hardware setup result

Shahaji Bhosle (1):
      net/bnxt/tf_ulp: fix ICMP L3 protocol match

Shaiq Wani (1):
      net/idpf: propagate PCI NUMA node to vport ethdev

Shrey Khandelwal (2):
      net/netvsc: update link speed when status is unchanged
      net/netvsc: fix link status not updated on host indication

Shuaisong Yang (2):
      net/hns3: fix hard-coded default value of UMV space
      common/mlx5: fix high SMMU TLB miss with mempool alignment

Shuanglin Wang (2):
      net/bnxt/tf_ulp: fix completion metadata type for Thor
      net/bnxt: fix Rx packet stall

Sid Ali Cherrati (2):
      net/i40e: fix close return
      net/ixgbe: fix close return

Soumyadeep Hore (1):
      net/ice: fix read clock to use PHC hardware time

Sriram Yagnaraman (8):
      net/memif: guard against empty Tx burst
      net/memif: close file descriptor zero
      net/memif: do not close EAL-owned memseg FD
      net/memif: fix MAC address leak on probe failure
      net/memif: unwind partial device on create failure
      net/memif: refuse connection on stopped device
      net/memif: disconnect on device close
      net/memif: fix Tx count on invalid interrupt FD

Stephen Hemminger (51):
      eal/linux: filter uevent Netlink in kernel
      eal/linux: increase uevent socket buffer
      eal/linux: report uevent socket overrun
      net/hinic3: fix return value of FDIR enabling
      app/testpmd: remove queue stats mapping leftover
      net/cnxk: fix Tx drops added to Rx queue errors
      net/mvpp2: fix out-of-range Tx queue stats write
      net/ntnic: fix Tx errors reported as Rx queue errors
      net/xsc: fix Tx errors added to Rx queue errors
      common/dpaax: fix unused variable in non-debug build
      bus/dpaa: remove unused variable
      common/zsda: remove unused variable
      net/qede: remove unused variable
      examples/qos_sched: fix unused variables
      examples/vhost: remove unused variables
      bus/fslmc: fix build of QBMan debug code
      bus/fslmc: fix signed comparison in buffer acquire
      crypto/caam_jr: fix descriptor dump build
      crypto/ipsec_mb: fix missing header for debug build
      power/amd_uncore: fix debug log build
      net/rnp: fix register debug log format
      net/txgbe: validate numeric devargs
      test/hash: fix jhash 32-bit key type
      app/testpmd: revert stop forwarding in secondary process
      ipc: notify secondary on primary process exit
      power/amd_pstate: fix frequency matching on init
      drivers/power: check for errors when writing frequency
      test/power: fix nominal frequency check with amd-pstate
      examples/vm_power_manager: fix includes
      examples/vm_power_manager: fix vCPU number parsing
      examples/ethtool: fix exit flag
      net/memif: fix statistics
      net/memif: validate peer descriptors
      net/memif: validate control channel requests
      net/memif: validate descriptor length in zero-copy mode
      bus/vmbus: remove packed attribute from ring buffer
      bus/vmbus: fix ring buffer ordering on weakly ordered CPUs
      bus/vmbus: fix missing acquire on receive ring index
      event/sw: fix unlinks in progress counter races
      bpf/x86: fix JIT encoding of fixed-width immediates
      bpf: mask shift count in interpreter per RFC 9669
      bpf/arm64: mask shift count per RFC 9669
      bpf: avoid uninitialized data warning
      net/mlx5: fix out-of-bounds stride index in vector Rx
      net/bnxt/tf_core: prevent buffer overflow in messages
      net/af_packet: check packet size after VLAN insertion
      net/xsc: fix return value in QP modify
      bpf: fix index register for classic BPF indirect loads
      examples/qos_sched: fix build with LTO
      test: rewrite telemetry script in Python
      sched: fix data race in RED random number generation

Su Sai (2):
      net: fix raw checksum of multi-segments
      test/lpm6: fix delete time measurement

Sucharitha Sarananaga (1):
      crypto/cnxk: fix AE table get on unprobed device

Sun Yuechi (2):
      fib: use scalar lookup for network byte order on RISC-V
      crypto/openssl: fix SM2 encryption output length

Tathagat Priyadarshi (11):
      net/gve: fix DQO descriptor cleaning loop bound
      net/gve: fix DQO completion queue stall on unknown type
      net/gve: fix DQO Tx report event interval
      net/gve: fix stray TSO context descriptor on tag exhaustion
      net/gve: add cacheline overlap margin to DQO Tx ring
      net/gve: fix Tx stall on invalid packets
      net/gve: export Tx drop counters in xstats
      net/gve: reject Tx packets that cannot fit in the ring
      net/gve: enforce DQO Tx packet length limits
      net/gve: enforce DQO TSO header and length limits
      net/mana: fix Tx burst error handling

Tejasree Kondoj (1):
      crypto/cnxk: fix CN20K CPT error recovery

Tengfei Zhang (5):
      net/txgbe: fix FDIR devarg integer width
      net/txgbe: fix use-after-free in flow destroy
      net/txgbe: fix flow creation failure for L2 tunnel
      net/txgbe: fix filter leak on flow creation failure
      net/txgbe: fix FDIR error handling in flow creation

Thomas Monjalon (2):
      doc: fix API comments for Doxygen 1.18.0
      ipc: fix multi-process disabling

Viacheslav Ovsiienko (1):
      common/mlx5: fix overlapping memory ranges

Vladimir Medvedkin (2):
      fib6: fix temporary tbl8 for byte-aligned prefixes
      fib6: fix tbl8 reservation with RCU defer queue

Wei Chen (1):
      cfgfile: fix undefined behavior in whitespace stripping

Wei Yan (1):
      net/mlx5: avoid wildcard drop flow in priority discovery

Weijun Pan (1):
      net/vhost: preserve Tx ownership on VLAN failure

William Bland (1):
      net: fix VLAN insert doc for shared-mbuf error code

Yang Xiaoliang (3):
      doc: fix typo in ipsec_secgw guide
      examples/skeleton: fix typo in initialization comment
      doc: fix typo in l3fwd guide

Yonghao Li (1):
      eal/x86: fix LZCNT CPU flag

Zaiyu Wang (16):
      net/txgbe: fix 10G config on dual-speed DAC
      net/txgbe: use requested speed in E56 AN setup
      net/txgbe: fix E56 PHY configuration
      net/txgbe: fix link state in 10G forced mode
      net/txgbe: do not force reconfig on link retry
      net/txgbe: set I2C SDA hold time
      net/txgbe: fix link speed info for 10G mode
      net/txgbe: remove stale outer UDP checksum flag
      net/txgbe: fix SFP hotplug when auto-negotiation is on
      net/txgbe: fix DAC hotplug on AML40 with auto-negotiation
      net/txgbe: fix 40G FFE tuning applied to first lane only
      net/txgbe: fix CR/KR link training and recovery
      net/txgbe: align link capabilities and DAC classification
      net/txgbe: fix typo in fiber support speed field
      net/txgbe: fix Tx laser on AML40 link down
      net/txgbe: respect manual link-down on Amber-Lite

Zhang Tengfei (7):
      net/ixgbe: fix DCB Rx buffer size on X540 and E610
      net/txgbe: fix Rx packet buffer size with flow director
      net/txgbe: do not enable flow director on flow validate
      net/txgbe: disable flow director when no rule is left
      net/txgbe: keep flow rules per port
      net/ixgbe: fix filter leak on flow creation
      net/ixgbe: fix repeated Rx packet buffer shrink for FDIR

