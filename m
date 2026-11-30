Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA38B606A32C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 11:12:48 +0000 (UTC)
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 7D2DD40698;
	Mon, 30 Nov 2026 12:12:03 +0100 (CET)
Received: from mail1.sandvine.com (mail1.sandvine.com [207.219.248.234])
 by mails.dpdk.org (Postfix) with ESMTPS id 0679B40279;
 Mon, 30 Nov 2026 09:37:22 +0100 (CET)
From: Rohit Rao <rorao@applogicnetworks.com>
To: "dev@dpdk.org" <dev@dpdk.org>
CC: "stable@dpdk.org" <stable@dpdk.org>, "getelson@nvidia.com"
 <getelson@nvidia.com>, "dsosnowski@nvidia.com" <dsosnowski@nvidia.com>,
 "orika@nvidia.com" <orika@nvidia.com>, Manoj Kavithala Mallappa
 <mmallappa@applogicnetworks.com>, Nilanjan Sarkar
 <nsarkar@applogicnetworks.com>
Subject: [BUG] net/mlx5: top-level IP-in-IP flow validation rejected since
 3d80d35b118e (DV, 25.11.3)
Thread-Topic: [BUG] net/mlx5: top-level IP-in-IP flow validation rejected
 since 3d80d35b118e (DV, 25.11.3)
Thread-Index: Ad2AjGa6/yfFtKjtTjeJgHdoglvumg==
Date: Mon, 30 Nov 2026 08:37:12 +0000
Message-ID: <82a7dcb7c7514bf08bf4c28eb8e39984@applogicnetworks.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Content-Type: multipart/alternative;
 boundary="_000_82a7dcb7c7514bf08bf4c28eb8e39984applogicnetworkscom_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Mon, 30 Nov 2026 12:11:55 +0100
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_82a7dcb7c7514bf08bf4c28eb8e39984applogicnetworkscom_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi,

On ConnectX-5 / ConnectX-6 with dv_flow_en=3D1, DPDK 25.11.3 rejects top-le=
vel IP-in-IP patterns in flow_dv_validate().

These include:

*        eth / ipv4 proto is 4 / ipv4,

*        eth / ipv6 proto is 4 / ipv4,

*        eth / ipv6 proto is 4 and

*        eth / ipv6 proto is 41 / ipv6.

DPDK-22.11.2 accepts them.

Problem reproduction -

*        On testpmd, use the below flow rule:

*        flow validate 0 ingress pattern eth / ipv6 proto is 4 / end action=
s queue index 0 / end

Result:

*        This fails with "multiple tunnel not supported", or "multiple L3 l=
ayers not supported" for proto 41.

The cause is commit 3d80d35b118e ("net/mlx5: fix IPIP tunnel verification")=
. It changed the pre-validation check in flow_dv_validate() from l3_tunnel_=
inner to l3_tunnel_outer for IPv4 and IPv6.
Which fixed eth / ipv4 / udp / vxlan / eth / ipv4 proto is 4, but a first-l=
evel proto 4/41 item is l3_tunnel_outer by definition.

gdb does show item_flags =3D 0x800001 on entry to the first IPv6 item, and =
the validator then returns "multiple tunnel". The translate path still uses=
 inner before translation and outer after.

The testpmd console logs are copied to this email below, DPDK-22.11.2 and D=
PDK-25.11.3.

Regards,
-Rohit.


# testpmd -v -l 2-3,6-7,12-47,50-51,54-55,60-95  \
  --proc-type=3Dprimary \
  --file-prefix=3Ddpdk_numa0 \
  --socket-mem=3D32768,32768 \
  -a 0000:3b:00.0,mr_mempool_reg_en=3D0 \
  --log-level=3Dpmd.net.mlx5:debug  \
  -- \
  -i --numa --burst=3D64 --cmdline-file=3D/tmp/flow.txt \
  --rxd=3D4096 --txd=3D4096 \
  --rxq=3D4 --txq=3D4 \
  --nb-cores=3D4 \
  --forward-mode=3Dio \
  --auto-start
EAL: Detected CPU lcores: 96
EAL: Detected NUMA nodes: 2
EAL: RTE Version: 'DPDK 22.11.2'
EAL: Detected static linkage of DPDK
EAL: Multi-process socket /var/run/dpdk/dpdk_numa0/mp_socket
EAL: Forcing IOVA as 'PA' because KNI module is loaded
EAL: Selected IOVA mode 'PA'
EAL: VFIO support initialized
EAL: Probe PCI driver: mlx5_pci (15b3:1017) device: 0000:3b:00.0 (socket 0)
mlx5_net: cannot bind mlx5 socket: No such file or directory
mlx5_net: Cannot initialize socket: No such file or directory
mlx5_net: Checking device "mlx5_6"
mlx5_net: Checking device "mlx5_1"
mlx5_net: Checking device "mlx5_3"
mlx5_net: Checking device "mlx5_5"
mlx5_net: Checking device "mlx5_7"
mlx5_net: Checking device "mlx5_0"
mlx5_net: PCI information matches for device "mlx5_0"
mlx5_net: Checking device "mlx5_2"
mlx5_net: Checking device "mlx5_4"
mlx5_net: naming Ethernet device "0000:3b:00.0"
mlx5_net: DV flow is supported.
mlx5_net: Enhanced MPW is supported.
mlx5_net: MPLS over GRE/UDP tunnel offloading is not supported.
mlx5_net: Checksum offloading is supported.
mlx5_net: VLAN stripping is supported.
mlx5_net: Maximum Rx indirection table size is 2048
mlx5_net: SWP support: 7
mlx5_net:       min_single_stride_log_num_of_bytes: 6
mlx5_net:       max_single_stride_log_num_of_bytes: 13
mlx5_net:       min_single_wqe_log_num_of_strides: 3
mlx5_net:       max_single_wqe_log_num_of_strides: 16
mlx5_net:       min_stride_wqe_log_size: 14
mlx5_net:       supported_qpts: 256
mlx5_net: Device supports Multi-Packet RQ.
mlx5_net: Tunnel offloading is supported for [VXLAN][GRE][GENEVE]
mlx5_net: Timestamp counter frequency 78125 kHz.
mlx5_net: Packet pacing is supported.
mlx5_net: Cross channel ops are supported.
mlx5_net: WQE index ignore is supported.
mlx5_net: Non-wire SQ feature is supported.
mlx5_net: Static WQE SQ feature is supported (24)
mlx5_net: WQE rate PP mode is not supported.
mlx5_net: WQE rate mode is required for packet pacing.
mlx5_net: E-Switch DV flow is not supported.
mlx5_net: LRO is allowed.
mlx5_net: LRO minimal size of TCP segment required for coalescing is 1348 b=
ytes.
mlx5_net: FCS stripping configuration is supported
mlx5_net: "tx_pp" is 0.
mlx5_net: "tx_skew" is 0.
mlx5_net: "reclaim_mode" is 0.
mlx5_net: "dv_esw_en" is 0.
mlx5_net: "dv_flow_en" is 1.
mlx5_net: "dv_xmeta_en" is 0.
mlx5_net: "dv_miss_info" is 0.
mlx5_net: "l3_vxlan_en" is 0.
mlx5_net: "vf_nl_en" is 1.
mlx5_net: "lacp_by_user" is 0.
mlx5_net: "decap_en" is 1.
mlx5_net: "allow_duplicate_pattern" is 1.
mlx5_net: "fdb_def_rule_en" is 1.
mlx5_net: "repr_matching_en" is 1.
mlx5_net: dev_port=3D1 bus=3Dpci pci=3D0000:3b:00.0 master=3D0 representor=
=3D0 pf_bond=3D-1

mlx5_net: dev_port-1 new domain_id=3D0

mlx5_net: The REG_C meter uses is 6
mlx5_net: Sampler enabled!
mlx5_net: enhanced MPS is enabled
mlx5_net: LRO session timeout set to 8 usec.
mlx5_net: Rx CQE compression is supported.
mlx5_net: Tx VLAN insertion is supported
mlx5_net: min tx inline configured: 0
mlx5_net: VLAN insertion in WQE is not supported.
mlx5_net: "rxq_pkt_pad_en" is 0.
mlx5_net: "rxq_cqe_comp_en" is 1.
mlx5_net: "cqe_comp_fmt" is 0.
mlx5_net: "rx_vec_en" is 1.
mlx5_net: Standard "delay_drop" is 0.
mlx5_net: Hairpin "delay_drop" is 0.
mlx5_net: "max_dump_files_num" is 128.
mlx5_net: "log_hp_size" is 4294967295.
mlx5_net: "mprq_en" is 0.
mlx5_net: "mprq_log_stride_num" is 6.
mlx5_net: "mprq_log_stride_size" is 0.
mlx5_net: "mprq_max_memcpy_len" is 128.
mlx5_net: "rxqs_min_mprq" is 12.
mlx5_net: "lro_timeout_usec" is 8.
mlx5_net: "txq_mpw_en" is 2.
mlx5_net: "txqs_min_inline" is -1.
mlx5_net: "txq_inline_min" is 0.
mlx5_net: "txq_inline_max" is -1.
mlx5_net: "txq_inline_mpw" is -1.
mlx5_net: "tx_wqe_field_ntstore" is 0.
mlx5_net: "vec_rx_wqe_field_ntstore" is 0.
mlx5_net: port 0 MAC address is 98:03:9B:97:4F:C6
mlx5_net: port 0 MTU is 5102
mlx5_net: port 0 forcing Ethernet interface up
mlx5_net: Port 0 Rx CQE compression is enabled, format 0.
:
:
testpmd>
testpmd>
testpmd>
testpmd> flow validate 0 ingress pattern eth / ipv4 proto is 4 / ipv4 / end=
 actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
Flow rule validated
testpmd> flow validate 0 ingress pattern eth / ipv6 proto is 4 / ipv4 / end=
 actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
Flow rule validated
testpmd> flow validate 0 ingress pattern eth / ipv6 proto is 4 / end action=
s queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
Flow rule validated
testpmd> flow validate 0 ingress pattern eth / ipv6 proto is 41 / ipv6 / en=
d actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
Flow rule validated
testpmd> flow validate 0 ingress pattern eth / ipv4 proto is 41 / ipv6 / en=
d actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
Flow rule validated
testpmd> flow validate 0 ingress pattern eth / ipv4 / udp / vxlan / eth / i=
pv4 proto is 4 / end actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
Flow rule validated
testpmd> flow validate 0 ingress pattern eth / ipv4 / udp / vxlan / eth / i=
pv4 proto is 41 / end actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
Flow rule validated
testpmd> flow validate 0 ingress pattern eth / ipv4 / udp / vxlan / eth / i=
pv6 proto is 4 / end actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
Flow rule validated
testpmd>
testpmd>
testpmd> flow validate 0 ingress pattern eth / ipv4 proto is 4 / ipv4 proto=
 is 4 / ipv4 / end actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
port_flow_complain(): Caught PMD error type 13 (specific pattern item): cau=
se: 0x7ffd782c9cd0, multiple tunnel not supported: Invalid argument
testpmd> flow validate 0 ingress pattern eth / ipv6 proto is 4 / ipv4 proto=
 is 4 / ipv4 / end actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
port_flow_complain(): Caught PMD error type 13 (specific pattern item): cau=
se: 0x7ffd782c9cd0, multiple tunnel not supported: Invalid argument
testpmd>
testpmd>
testpmd> flow validate 0 ingress pattern eth / ipv6 / ipv4 / end actions qu=
eue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
port_flow_complain(): Caught PMD error type 13 (specific pattern item): cau=
se: 0x7ffd782c9cd0, multiple L3 layers not supported: Operation not support=
ed
testpmd>


# testpmd -v -l 16-123,140-247  \
  --proc-type=3Dprimary \
  --file-prefix=3Ddpdk_numa0 \
  --socket-mem=3D32768,32768,32768,32768 \
  -a 0000:41:00.0,mr_mempool_reg_en=3D0 \
  --log-level=3Dpmd.net.mlx5:debug  \
  -- \
  -i --numa --burst=3D64 \
  --rxd=3D4096 --txd=3D4096 \
  --rxq=3D4 --txq=3D4 \
  --nb-cores=3D4 \
  --forward-mode=3Dio \
  --auto-start
EAL: Detected CPU lcores: 248
EAL: Detected NUMA nodes: 4
EAL: RTE Version: 'DPDK 25.11.3'
EAL: Detected static linkage of DPDK
EAL: Multi-process socket /var/run/dpdk/dpdk_numa0/mp_socket
EAL: Selected IOVA mode 'PA'
EAL: VFIO support initialized
mlx5_net: cannot bind mlx5 socket: No such file or directory
mlx5_net: Cannot initialize socket: No such file or directory
mlx5_net: Checking device "mlx5_6"
mlx5_net: Checking device "mlx5_1"
mlx5_net: Checking device "mlx5_3"
mlx5_net: Checking device "mlx5_5"
mlx5_net: Checking device "mlx5_7"
mlx5_net: Checking device "mlx5_0"
mlx5_net: Checking device "mlx5_2"
mlx5_net: Unable to get Multiport E-Switch state by Netlink.
mlx5_net: PCI information matches for device "mlx5_2"
mlx5_net: Checking device "mlx5_4"
mlx5_net: IB device mlx5_2 has 1 uplinks, 0 host PFs
mlx5_net: naming Ethernet device "0000:41:00.0"
mlx5_net: DV flow is supported.
mlx5_net: Enhanced MPW is supported.
mlx5_net: MPLS over GRE/UDP tunnel offloading is not supported.
mlx5_net: Checksum offloading is supported.
mlx5_net: VLAN stripping is supported.
mlx5_net: Maximum Rx indirection table size is 2048
mlx5_net: SWP support: 7
mlx5_net:       min_single_stride_log_num_of_bytes: 6
mlx5_net:       max_single_stride_log_num_of_bytes: 13
mlx5_net:       min_single_wqe_log_num_of_strides: 3
mlx5_net:       max_single_wqe_log_num_of_strides: 16
mlx5_net:       min_stride_wqe_log_size: 14
mlx5_net:       supported_qpts: 256
mlx5_net: Device supports Multi-Packet RQ.
mlx5_net: Tunnel offloading is supported for [VXLAN][GRE][GENEVE]
mlx5_net: Timestamp counter frequency 1000000 kHz.
mlx5_net: Packet pacing is supported.
mlx5_net: Cross channel ops are supported.
mlx5_net: WQE index ignore is supported.
mlx5_net: Non-wire SQ feature is supported.
mlx5_net: Static WQE SQ feature is supported (24)
mlx5_net: WQE rate PP mode is not supported.
mlx5_net: WQE rate mode is required for packet pacing.
mlx5_net: E-Switch DV flow is not supported.
mlx5_net: LRO is allowed.
mlx5_net: LRO minimal size of TCP segment required for coalescing is 1348 b=
ytes.
mlx5_net: FCS stripping configuration is not supported
mlx5_net: "tx_pp" is 0.
mlx5_net: "tx_skew" is 0.
mlx5_net: "reclaim_mode" is 0.
mlx5_net: "dv_esw_en" is 0.
mlx5_net: "dv_flow_en" is 1.
mlx5_net: "dv_xmeta_en" is 0.
mlx5_net: "dv_miss_info" is 0.
mlx5_net: "l3_vxlan_en" is 0.
mlx5_net: "vf_nl_en" is 1.
mlx5_net: "lacp_by_user" is 0.
mlx5_net: "decap_en" is 1.
mlx5_net: "allow_duplicate_pattern" is 1.
mlx5_net: "fdb_def_rule_en" is 1.
mlx5_net: "txq_mem_algn" is 12.
mlx5_net: Physical device is created, guid=3D10128940821501244160.
mlx5_net: ASO register: REG_C3
mlx5_net: dev_port=3D1 bus=3Dpci pci=3D0000:41:00.0 master=3D0 representor=
=3D0 pf_bond=3D-1 mpesw_port=3D-1 mpesw_uplink=3D0
mlx5_net: dev_port-1 new domain_id=3D0

mlx5_net: Flow Hit ASO is supported.
mlx5_net: CT ASO is supported.
mlx5_net: Sampler enabled!
mlx5_net: LAG Rx Port Affinity enabled
mlx5_net: The number of lag ports is 0
mlx5_net: enhanced MPS is enabled
mlx5_net: LRO session timeout set to 8 usec.
mlx5_net: Rx CQE compression is supported.
mlx5_net: Tx VLAN insertion is supported
mlx5_net: min tx inline configured: 0
mlx5_net: VLAN insertion in WQE is not supported.
mlx5_net: "rxq_pkt_pad_en" is 0.
mlx5_net: "rxq_cqe_comp_en" is 1.
mlx5_net: "cqe_comp_fmt" is 0.
mlx5_net: "enh_cqe_comp" is 0.
mlx5_net: "rx_vec_en" is 1.
mlx5_net: Standard "delay_drop" is 0.
mlx5_net: Hairpin "delay_drop" is 0.
mlx5_net: "max_dump_files_num" is 128.
mlx5_net: "log_hp_size" is 4294967295.
mlx5_net: "mprq_en" is 0.
mlx5_net: "mprq_log_stride_num" is 6.
mlx5_net: "mprq_log_stride_size" is 4294967295.
mlx5_net: "mprq_max_memcpy_len" is 128.
mlx5_net: "rxqs_min_mprq" is 12.
mlx5_net: "lro_timeout_usec" is 8.
mlx5_net: "txq_mpw_en" is 2.
mlx5_net: "txqs_min_inline" is -1.
mlx5_net: "txq_inline_min" is 0.
mlx5_net: "txq_inline_max" is -1.
mlx5_net: "txq_inline_mpw" is -1.
mlx5_net: "tx_wqe_field_ntstore" is 0.
mlx5_net: "vec_rx_wqe_field_ntstore" is 0.
mlx5_net: port 0 minimum MTU is 68
mlx5_net: port 0 maximum MTU is 9978
mlx5_net: port 0 MAC address is 8C:91:3A:88:F3:00
mlx5_net: port 0 MTU is 1500
mlx5_net: port 0 forcing Ethernet interface up
mlx5_net: Port 0 Rx CQE compression is enabled, format 0.
mlx5_net: metadata mode 0
:
:
testpmd>
testpmd>
testpmd>
testpmd> flow validate 0 ingress pattern eth / ipv4 proto is 4 / ipv4 / end=
 actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
port_flow_complain(): Caught PMD error type 13 (specific pattern item): cau=
se: 0x7fff788f3e08, multiple tunnel not supported: Invalid argument
testpmd> flow validate 0 ingress pattern eth / ipv6 proto is 4 / ipv4 / end=
 actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
port_flow_complain(): Caught PMD error type 13 (specific pattern item): cau=
se: 0x7fff788f3e08, multiple tunnel not supported: Invalid argument
testpmd> flow validate 0 ingress pattern eth / ipv6 proto is 4 / end action=
s queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
port_flow_complain(): Caught PMD error type 13 (specific pattern item): cau=
se: 0x7fff788f3e08, multiple tunnel not supported: Invalid argument
testpmd> flow validate 0 ingress pattern eth / ipv6 proto is 41 / ipv6 / en=
d actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
port_flow_complain(): Caught PMD error type 13 (specific pattern item): cau=
se: 0x7fff788f3e28, multiple L3 layers not supported: Operation not support=
ed
testpmd> flow validate 0 ingress pattern eth / ipv4 proto is 41 / ipv6 / en=
d actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
port_flow_complain(): Caught PMD error type 13 (specific pattern item): cau=
se: 0x7fff788f3e28, multiple L3 layers not supported: Operation not support=
ed
testpmd>
testpmd>
testpmd>
testpmd> flow validate 0 ingress pattern eth / ipv4 / udp / vxlan / eth / i=
pv4 proto is 4 / end actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
Flow rule validated
testpmd> flow validate 0 ingress pattern eth / ipv4 / udp / vxlan / eth / i=
pv4 proto is 41 / end actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
Flow rule validated
testpmd> flow validate 0 ingress pattern eth / ipv4 / udp / vxlan / eth / i=
pv6 proto is 4 / end actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
Flow rule validated
testpmd>
testpmd>
testpmd> flow validate 0 ingress pattern eth / ipv4 proto is 4 / ipv4 proto=
 is 4 / ipv4 / end actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
port_flow_complain(): Caught PMD error type 13 (specific pattern item): cau=
se: 0x7fff788f3e08, multiple tunnel not supported: Invalid argument
testpmd> flow validate 0 ingress pattern eth / ipv6 proto is 4 / ipv4 proto=
 is 4 / ipv4 / end actions queue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
port_flow_complain(): Caught PMD error type 13 (specific pattern item): cau=
se: 0x7fff788f3e08, multiple tunnel not supported: Invalid argument
testpmd>
testpmd>
testpmd> flow validate 0 ingress pattern eth / ipv6 / ipv4 / end actions qu=
eue index 0 / end
mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_def_rule=3D0 trans=
late=3DSTANDARD
mlx5_net: port 0 group=3D0 table=3D0
port_flow_complain(): Caught PMD error type 13 (specific pattern item): cau=
se: 0x7fff788f3e28, multiple L3 layers not supported: Operation not support=
ed
testpmd>

Disclaimer:
This communication (including any attachments) is intended for the use of t=
he intended recipient(s) only and may contain information that is considere=
d confidential, proprietary, sensitive and/or otherwise legally protected. =
Any unauthorized use or dissemination of this communication is strictly pro=
hibited. If you have received this communication in error, please immediate=
ly notify the sender by return e-mail message and delete all copies of the =
original communication. Thank you for your cooperation. Please note that if=
 the recipient of this communication is counterparty under a contract (or a=
ny other business relationship) with Sandvine Corporation or Procera Networ=
ks, Inc. (or any of their affiliates) (each, a "Sandvine Entity"), this com=
munication is made by AppLogic Networks OpCo I LLC (or any of its applicabl=
e affiliates) (collectively, a "AppLogic Entities") solely on behalf of the=
 applicable Sandvine Entity pursuant to the terms of the Transition Service=
s Agreement executed between the Sandvine Entities and AppLogic Entities.

'

--_000_82a7dcb7c7514bf08bf4c28eb8e39984applogicnetworkscom_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<style><!--
/* Font Definitions */
@font-face
	{font-family:Wingdings;
	panose-1:5 0 0 0 0 0 0 0 0 0;}
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri",sans-serif;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:#0563C1;
	text-decoration:underline;}
a:visited, span.MsoHyperlinkFollowed
	{mso-style-priority:99;
	color:#954F72;
	text-decoration:underline;}
p
	{mso-style-priority:99;
	mso-margin-top-alt:auto;
	margin-right:0in;
	mso-margin-bottom-alt:auto;
	margin-left:0in;
	font-size:12.0pt;
	font-family:"Times New Roman",serif;}
code
	{mso-style-priority:99;
	font-family:"Courier New";}
p.MsoListParagraph, li.MsoListParagraph, div.MsoListParagraph
	{mso-style-priority:34;
	margin-top:0in;
	margin-right:0in;
	margin-bottom:0in;
	margin-left:.5in;
	margin-bottom:.0001pt;
	font-size:11.0pt;
	font-family:"Calibri",sans-serif;}
span.EmailStyle17
	{mso-style-type:personal-compose;
	font-family:"Calibri",sans-serif;
	color:windowtext;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-family:"Calibri",sans-serif;}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
/* List Definitions */
@list l0
	{mso-list-id:128479950;
	mso-list-type:hybrid;
	mso-list-template-ids:993303738 67698689 67698691 67698693 67698689 676986=
91 67698693 67698689 67698691 67698693;}
@list l0:level1
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Symbol;}
@list l0:level2
	{mso-level-number-format:bullet;
	mso-level-text:o;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:"Courier New";}
@list l0:level3
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Wingdings;}
@list l0:level4
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Symbol;}
@list l0:level5
	{mso-level-number-format:bullet;
	mso-level-text:o;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:"Courier New";}
@list l0:level6
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Wingdings;}
@list l0:level7
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Symbol;}
@list l0:level8
	{mso-level-number-format:bullet;
	mso-level-text:o;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:"Courier New";}
@list l0:level9
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Wingdings;}
@list l1
	{mso-list-id:1260336167;
	mso-list-type:hybrid;
	mso-list-template-ids:383391472 67698689 67698691 67698693 67698689 676986=
91 67698693 67698689 67698691 67698693;}
@list l1:level1
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Symbol;}
@list l1:level2
	{mso-level-number-format:bullet;
	mso-level-text:o;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:"Courier New";}
@list l1:level3
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Wingdings;}
@list l1:level4
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Symbol;}
@list l1:level5
	{mso-level-number-format:bullet;
	mso-level-text:o;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:"Courier New";}
@list l1:level6
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Wingdings;}
@list l1:level7
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Symbol;}
@list l1:level8
	{mso-level-number-format:bullet;
	mso-level-text:o;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:"Courier New";}
@list l1:level9
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Wingdings;}
@list l2
	{mso-list-id:1687053459;
	mso-list-type:hybrid;
	mso-list-template-ids:980817838 67698689 67698691 67698693 67698689 676986=
91 67698693 67698689 67698691 67698693;}
@list l2:level1
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Symbol;}
@list l2:level2
	{mso-level-number-format:bullet;
	mso-level-text:o;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:"Courier New";}
@list l2:level3
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Wingdings;}
@list l2:level4
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Symbol;}
@list l2:level5
	{mso-level-number-format:bullet;
	mso-level-text:o;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:"Courier New";}
@list l2:level6
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Wingdings;}
@list l2:level7
	{mso-level-number-format:bullet;
	mso-level-text:\F0B7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Symbol;}
@list l2:level8
	{mso-level-number-format:bullet;
	mso-level-text:o;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:"Courier New";}
@list l2:level9
	{mso-level-number-format:bullet;
	mso-level-text:\F0A7;
	mso-level-tab-stop:none;
	mso-level-number-position:left;
	text-indent:-.25in;
	font-family:Wingdings;}
ol
	{margin-bottom:0in;}
ul
	{margin-bottom:0in;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"#0563C1" vlink=3D"#954F72">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">Hi,<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">On ConnectX-5 / ConnectX-6 with dv_flow_en=3D1, DPDK=
 25.11.3 rejects top-level IP-in-IP patterns in flow_dv_validate().<o:p></o=
:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">These include:<o:p></o:p></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-.25in;mso-list:l0 level=
1 lfo2"><![if !supportLists]><span style=3D"font-family:Symbol"><span style=
=3D"mso-list:Ignore">&middot;<span style=3D"font:7.0pt &quot;Times New Roma=
n&quot;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
</span></span></span><![endif]>eth / ipv4 proto is 4 / ipv4,<o:p></o:p></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-.25in;mso-list:l0 level=
1 lfo2"><![if !supportLists]><span style=3D"font-family:Symbol"><span style=
=3D"mso-list:Ignore">&middot;<span style=3D"font:7.0pt &quot;Times New Roma=
n&quot;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
</span></span></span><![endif]>eth / ipv6 proto is 4 / ipv4,<o:p></o:p></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-.25in;mso-list:l0 level=
1 lfo2"><![if !supportLists]><span style=3D"font-family:Symbol"><span style=
=3D"mso-list:Ignore">&middot;<span style=3D"font:7.0pt &quot;Times New Roma=
n&quot;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
</span></span></span><![endif]>eth / ipv6 proto is 4 and<o:p></o:p></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-.25in;mso-list:l0 level=
1 lfo2"><![if !supportLists]><span style=3D"font-family:Symbol"><span style=
=3D"mso-list:Ignore">&middot;<span style=3D"font:7.0pt &quot;Times New Roma=
n&quot;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
</span></span></span><![endif]>eth / ipv6 proto is 41 / ipv6. <o:p></o:p></=
p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">DPDK-22.11.2 accepts them.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><b>Problem reproduction &#8211; <o:p></o:p></b></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-.25in;mso-list:l2 level=
1 lfo1"><![if !supportLists]><span style=3D"font-family:Symbol"><span style=
=3D"mso-list:Ignore">&middot;<span style=3D"font:7.0pt &quot;Times New Roma=
n&quot;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
</span></span></span><![endif]>On testpmd, use the below flow rule:<b><o:p>=
</o:p></b></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-.25in;mso-list:l2 level=
1 lfo1"><![if !supportLists]><span style=3D"font-family:Symbol"><span style=
=3D"mso-list:Ignore">&middot;<span style=3D"font:7.0pt &quot;Times New Roma=
n&quot;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
</span></span></span><![endif]><i>flow validate 0 ingress pattern eth / ipv=
6 proto is 4 / end actions queue index 0 / end<o:p></o:p></i></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><b>Result:<o:p></o:p></b></p>
<p class=3D"MsoListParagraph" style=3D"text-indent:-.25in;mso-list:l1 level=
1 lfo3"><![if !supportLists]><span style=3D"font-family:Symbol"><span style=
=3D"mso-list:Ignore">&middot;<span style=3D"font:7.0pt &quot;Times New Roma=
n&quot;">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
</span></span></span><![endif]>This fails with &quot;multiple tunnel not su=
pported&quot;, or &quot;multiple L3 layers not supported&quot; for proto 41=
.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">The cause is commit 3d80d35b118e (&quot;net/mlx5: fi=
x IPIP tunnel verification&quot;). It changed the pre-validation check in f=
low_dv_validate() from l3_tunnel_inner to l3_tunnel_outer for IPv4 and IPv6=
.<o:p></o:p></p>
<p class=3D"MsoNormal">Which fixed eth / ipv4 / udp / vxlan / eth / ipv4 pr=
oto is 4, but a first-level proto 4/41 item is l3_tunnel_outer by definitio=
n.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">gdb does show item_flags =3D 0x800001 on entry to th=
e first IPv6 item, and the validator then returns &quot;multiple tunnel&quo=
t;. The translate path still uses inner before translation and outer after.=
<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">The testpmd console logs are copied to this email be=
low, DPDK-22.11.2 and DPDK-25.11.3.<o:p></o:p></p>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal">Regards,<o:p></o:p></p>
<div style=3D"mso-element:para-border-div;border:none;border-bottom:double =
windowtext 2.25pt;padding:0in 0in 1.0pt 0in">
<p class=3D"MsoNormal" style=3D"border:none;padding:0in">-Rohit.<o:p></o:p>=
</p>
<p class=3D"MsoNormal" style=3D"border:none;padding:0in"><o:p>&nbsp;</o:p><=
/p>
</div>
<p class=3D"MsoNormal"><o:p>&nbsp;</o:p></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;"># testpmd -v -l 2-3,6-7,12-47,50-51,54-55,60-95&nbsp; \<o:p=
></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --proc-type=3Dprimary \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --file-prefix=3Ddpdk_numa0 \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --socket-mem=3D32768,32768 \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; -a 0000:3b:00.0,mr_mempool_reg_en=3D0 \<o:p></o:p></=
span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --log-level=3Dpmd.net.mlx5:debug&nbsp; \<o:p></o:p><=
/span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; -- \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; -i --numa --burst=3D64 --cmdline-file=3D/tmp/flow.tx=
t \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --rxd=3D4096 --txd=3D4096 \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --rxq=3D4 --txq=3D4 \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --nb-cores=3D4 \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --forward-mode=3Dio \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --auto-start<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">EAL: Detected CPU lcores: 96<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">EAL: Detected NUMA nodes: 2<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;;background:yellow;mso-highlight:yellow">EAL: RTE Version: 'D=
PDK 22.11.2'</span><span style=3D"font-size:9.0pt;font-family:&quot;Courier=
 New&quot;"><o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">EAL: Detected static linkage of DPDK<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">EAL: Multi-process socket /var/run/dpdk/dpdk_numa0/mp_socke=
t<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">EAL: Forcing IOVA as 'PA' because KNI module is loaded<o:p>=
</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">EAL: Selected IOVA mode 'PA'<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">EAL: VFIO support initialized<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">EAL: Probe PCI driver: mlx5_pci (15b3:1017) device: 0000:3b=
:00.0 (socket 0)<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: cannot bind mlx5 socket: No such file or director=
y<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Cannot initialize socket: No such file or directo=
ry<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_6&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_1&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_3&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_5&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_7&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_0&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: PCI information matches for device &quot;mlx5_0&q=
uot;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_2&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_4&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: naming Ethernet device &quot;0000:3b:00.0&quot;<o=
:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: DV flow is supported.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Enhanced MPW is supported.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: MPLS over GRE/UDP tunnel offloading is not suppor=
ted.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checksum offloading is supported.<o:p></o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: VLAN stripping is supported.<o:p></o:p></span></p=
>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Maximum Rx indirection table size is 2048<o:p></o=
:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: SWP support: 7<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; min_single_st=
ride_log_num_of_bytes: 6<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; max_single_st=
ride_log_num_of_bytes: 13<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; min_single_wq=
e_log_num_of_strides: 3<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; max_single_wq=
e_log_num_of_strides: 16<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; min_stride_wq=
e_log_size: 14<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; supported_qpt=
s: 256<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Device supports Multi-Packet RQ.<o:p></o:p></span=
></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Tunnel offloading is supported for [VXLAN][GRE][G=
ENEVE]<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Timestamp counter frequency 78125 kHz.<o:p></o:p>=
</span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Packet pacing is supported.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Cross channel ops are supported.<o:p></o:p></span=
></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: WQE index ignore is supported.<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Non-wire SQ feature is supported.<o:p></o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Static WQE SQ feature is supported (24)<o:p></o:p=
></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: WQE rate PP mode is not supported.<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: WQE rate mode is required for packet pacing.<o:p>=
</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: E-Switch DV flow is not supported.<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: LRO is allowed.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: LRO minimal size of TCP segment required for coal=
escing is 1348 bytes.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: FCS stripping configuration is supported<o:p></o:=
p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;tx_pp&quot; is 0.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;tx_skew&quot; is 0.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;reclaim_mode&quot; is 0.<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;dv_esw_en&quot; is 0.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;dv_flow_en&quot; is 1.<o:p></o:p></span></p=
>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;dv_xmeta_en&quot; is 0.<o:p></o:p></span></=
p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;dv_miss_info&quot; is 0.<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;l3_vxlan_en&quot; is 0.<o:p></o:p></span></=
p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;vf_nl_en&quot; is 1.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;lacp_by_user&quot; is 0.<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;decap_en&quot; is 1.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;allow_duplicate_pattern&quot; is 1.<o:p></o=
:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;fdb_def_rule_en&quot; is 1.<o:p></o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;repr_matching_en&quot; is 1.<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: dev_port=3D1 bus=3Dpci pci=3D0000:3b:00.0 master=
=3D0 representor=3D0 pf_bond=3D-1<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: dev_port-1 new domain_id=3D0<o:p></o:p></span></p=
>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: The REG_C meter uses is 6<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Sampler enabled!<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: enhanced MPS is enabled<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: LRO session timeout set to 8 usec.<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Rx CQE compression is supported.<o:p></o:p></span=
></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Tx VLAN insertion is supported<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: min tx inline configured: 0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: VLAN insertion in WQE is not supported.<o:p></o:p=
></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;rxq_pkt_pad_en&quot; is 0.<o:p></o:p></span=
></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;rxq_cqe_comp_en&quot; is 1.<o:p></o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;cqe_comp_fmt&quot; is 0.<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;rx_vec_en&quot; is 1.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Standard &quot;delay_drop&quot; is 0.<o:p></o:p><=
/span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Hairpin &quot;delay_drop&quot; is 0.<o:p></o:p></=
span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;max_dump_files_num&quot; is 128.<o:p></o:p>=
</span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;log_hp_size&quot; is 4294967295.<o:p></o:p>=
</span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;mprq_en&quot; is 0.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;mprq_log_stride_num&quot; is 6.<o:p></o:p><=
/span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;mprq_log_stride_size&quot; is 0.<o:p></o:p>=
</span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;mprq_max_memcpy_len&quot; is 128.<o:p></o:p=
></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;rxqs_min_mprq&quot; is 12.<o:p></o:p></span=
></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;lro_timeout_usec&quot; is 8.<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;txq_mpw_en&quot; is 2.<o:p></o:p></span></p=
>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;txqs_min_inline&quot; is -1.<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;txq_inline_min&quot; is 0.<o:p></o:p></span=
></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;txq_inline_max&quot; is -1.<o:p></o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;txq_inline_mpw&quot; is -1.<o:p></o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;tx_wqe_field_ntstore&quot; is 0.<o:p></o:p>=
</span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;vec_rx_wqe_field_ntstore&quot; is 0.<o:p></=
o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 MAC address is 98:03:9B:97:4F:C6<o:p></o:p=
></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 MTU is 5102<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 forcing Ethernet interface up<o:p></o:p></=
span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Port 0 Rx CQE compression is enabled, format 0.<o=
:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">:<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">:<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv4 prot=
o is 4 / ipv4 / end actions queue index 0 / end<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">Flow rule validated<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv6 prot=
o is 4 / ipv4 / end actions queue index 0 / end<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">Flow rule validated<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv6 prot=
o is 4 / end actions queue index 0 / end<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">Flow rule validated<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv6 prot=
o is 41 / ipv6 / end actions queue index 0 / end<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">Flow rule validated<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv4 prot=
o is 41 / ipv6 / end actions queue index 0 / end<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">Flow rule validated<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv4 / ud=
p / vxlan / eth / ipv4 proto is 4 / end actions queue index 0 / end<o:p></o=
:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">Flow rule validated<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv4 / ud=
p / vxlan / eth / ipv4 proto is 41 / end actions queue index 0 / end<o:p></=
o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">Flow rule validated<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv4 / ud=
p / vxlan / eth / ipv6 proto is 4 / end actions queue index 0 / end<o:p></o=
:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">Flow rule validated<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv4 prot=
o is 4 / ipv4 proto is 4 / ipv4 / end actions queue index 0 / end<o:p></o:p=
></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">port_flow_complain(): Caught PMD error type 13 (specific pa=
ttern item): cause: 0x7ffd782c9cd0, multiple tunnel not supported: Invalid =
argument<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv6 prot=
o is 4 / ipv4 proto is 4 / ipv4 / end actions queue index 0 / end<o:p></o:p=
></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">port_flow_complain(): Caught PMD error type 13 (specific pa=
ttern item): cause: 0x7ffd782c9cd0, multiple tunnel not supported: Invalid =
argument<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv6 / ip=
v4 / end actions queue index 0 / end<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">port_flow_complain(): Caught PMD error type 13 (specific pa=
ttern item): cause: 0x7ffd782c9cd0, multiple L3 layers not supported: Opera=
tion not supported<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<div style=3D"mso-element:para-border-div;border:none;border-bottom:double =
windowtext 2.25pt;padding:0in 0in 1.0pt 0in">
<p class=3D"MsoNormal" style=3D"border:none;padding:0in"><span style=3D"fon=
t-size:9.0pt;font-family:&quot;Courier New&quot;"><o:p>&nbsp;</o:p></span><=
/p>
</div>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;"># testpmd -v -l 16-123,140-247&nbsp; \<o:p></o:p></span></p=
>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --proc-type=3Dprimary \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --file-prefix=3Ddpdk_numa0 \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --socket-mem=3D32768,32768,32768,32768 \<o:p></o:p><=
/span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; -a 0000:41:00.0,mr_mempool_reg_en=3D0 \<o:p></o:p></=
span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --log-level=3Dpmd.net.mlx5:debug&nbsp; \<o:p></o:p><=
/span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; -- \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; -i --numa --burst=3D64 \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --rxd=3D4096 --txd=3D4096 \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --rxq=3D4 --txq=3D4 \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --nb-cores=3D4 \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --forward-mode=3Dio \<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">&nbsp; --auto-start<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">EAL: Detected CPU lcores: 248<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">EAL: Detected NUMA nodes: 4<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;;background:yellow;mso-highlight:yellow">EAL: RTE Version: 'D=
PDK 25.11.3'</span><span style=3D"font-size:9.0pt;font-family:&quot;Courier=
 New&quot;"><o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">EAL: Detected static linkage of DPDK<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">EAL: Multi-process socket /var/run/dpdk/dpdk_numa0/mp_socke=
t<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">EAL: Selected IOVA mode 'PA'<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">EAL: VFIO support initialized<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: cannot bind mlx5 socket: No such file or director=
y<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Cannot initialize socket: No such file or directo=
ry<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_6&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_1&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_3&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_5&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_7&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_0&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_2&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Unable to get Multiport E-Switch state by Netlink=
.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: PCI information matches for device &quot;mlx5_2&q=
uot;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checking device &quot;mlx5_4&quot;<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: IB device mlx5_2 has 1 uplinks, 0 host PFs<o:p></=
o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: naming Ethernet device &quot;0000:41:00.0&quot;<o=
:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: DV flow is supported.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Enhanced MPW is supported.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: MPLS over GRE/UDP tunnel offloading is not suppor=
ted.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Checksum offloading is supported.<o:p></o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: VLAN stripping is supported.<o:p></o:p></span></p=
>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Maximum Rx indirection table size is 2048<o:p></o=
:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: SWP support: 7<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; min_single_st=
ride_log_num_of_bytes: 6<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; max_single_st=
ride_log_num_of_bytes: 13<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; min_single_wq=
e_log_num_of_strides: 3<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; max_single_wq=
e_log_num_of_strides: 16<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;min_stride_wq=
e_log_size: 14<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net:&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; supported_qpt=
s: 256<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Device supports Multi-Packet RQ.<o:p></o:p></span=
></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Tunnel offloading is supported for [VXLAN][GRE][G=
ENEVE]<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Timestamp counter frequency 1000000 kHz.<o:p></o:=
p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Packet pacing is supported.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Cross channel ops are supported.<o:p></o:p></span=
></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: WQE index ignore is supported.<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Non-wire SQ feature is supported.<o:p></o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Static WQE SQ feature is supported (24)<o:p></o:p=
></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: WQE rate PP mode is not supported.<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: WQE rate mode is required for packet pacing.<o:p>=
</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: E-Switch DV flow is not supported.<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: LRO is allowed.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: LRO minimal size of TCP segment required for coal=
escing is 1348 bytes.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: FCS stripping configuration is not supported<o:p>=
</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;tx_pp&quot; is 0.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;tx_skew&quot; is 0.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;reclaim_mode&quot; is 0.<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;dv_esw_en&quot; is 0.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;dv_flow_en&quot; is 1.<o:p></o:p></span></p=
>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;dv_xmeta_en&quot; is 0.<o:p></o:p></span></=
p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;dv_miss_info&quot; is 0.<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;l3_vxlan_en&quot; is 0.<o:p></o:p></span></=
p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;vf_nl_en&quot; is 1.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;lacp_by_user&quot; is 0.<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;decap_en&quot; is 1.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;allow_duplicate_pattern&quot; is 1.<o:p></o=
:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;fdb_def_rule_en&quot; is 1.<o:p></o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;txq_mem_algn&quot; is 12.<o:p></o:p></span>=
</p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Physical device is created, guid=3D10128940821501=
244160.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: ASO register: REG_C3<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: dev_port=3D1 bus=3Dpci pci=3D0000:41:00.0 master=
=3D0 representor=3D0 pf_bond=3D-1 mpesw_port=3D-1 mpesw_uplink=3D0<o:p></o:=
p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: dev_port-1 new domain_id=3D0<o:p></o:p></span></p=
>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;"><o:p>&nbsp;</o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Flow Hit ASO is supported.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: CT ASO is supported.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Sampler enabled!<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: LAG Rx Port Affinity enabled<o:p></o:p></span></p=
>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: The number of lag ports is 0<o:p></o:p></span></p=
>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: enhanced MPS is enabled<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: LRO session timeout set to 8 usec.<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Rx CQE compression is supported.<o:p></o:p></span=
></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Tx VLAN insertion is supported<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: min tx inline configured: 0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: VLAN insertion in WQE is not supported.<o:p></o:p=
></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;rxq_pkt_pad_en&quot; is 0.<o:p></o:p></span=
></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;rxq_cqe_comp_en&quot; is 1.<o:p></o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;cqe_comp_fmt&quot; is 0.<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;enh_cqe_comp&quot; is 0.<o:p></o:p></span><=
/p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;rx_vec_en&quot; is 1.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Standard &quot;delay_drop&quot; is 0.<o:p></o:p><=
/span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Hairpin &quot;delay_drop&quot; is 0.<o:p></o:p></=
span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;max_dump_files_num&quot; is 128.<o:p></o:p>=
</span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;log_hp_size&quot; is 4294967295.<o:p></o:p>=
</span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;mprq_en&quot; is 0.<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;mprq_log_stride_num&quot; is 6.<o:p></o:p><=
/span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;mprq_log_stride_size&quot; is 4294967295.<o=
:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;mprq_max_memcpy_len&quot; is 128.<o:p></o:p=
></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;rxqs_min_mprq&quot; is 12.<o:p></o:p></span=
></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;lro_timeout_usec&quot; is 8.<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;txq_mpw_en&quot; is 2.<o:p></o:p></span></p=
>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;txqs_min_inline&quot; is -1.<o:p></o:p></sp=
an></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;txq_inline_min&quot; is 0.<o:p></o:p></span=
></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;txq_inline_max&quot; is -1.<o:p></o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;txq_inline_mpw&quot; is -1.<o:p></o:p></spa=
n></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;tx_wqe_field_ntstore&quot; is 0.<o:p></o:p>=
</span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: &quot;vec_rx_wqe_field_ntstore&quot; is 0.<o:p></=
o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 minimum MTU is 68<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 maximum MTU is 9978<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 MAC address is 8C:91:3A:88:F3:00<o:p></o:p=
></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 MTU is 1500<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 forcing Ethernet interface up<o:p></o:p></=
span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: Port 0 Rx CQE compression is enabled, format 0.<o=
:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: metadata mode 0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">:<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">:<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv4 prot=
o is 4 / ipv4 / end actions queue index 0 / end<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">port_flow_complain(): Caught PMD error type 13 (specific pa=
ttern item): cause: 0x7fff788f3e08, multiple tunnel not supported: Invalid =
argument<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv6 prot=
o is 4 / ipv4 / end actions queue index 0 / end<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">port_flow_complain(): Caught PMD error type 13 (specific pa=
ttern item): cause: 0x7fff788f3e08, multiple tunnel not supported: Invalid =
argument<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv6 prot=
o is 4 / end actions queue index 0 / end<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">port_flow_complain(): Caught PMD error type 13 (specific pa=
ttern item): cause: 0x7fff788f3e08, multiple tunnel not supported: Invalid =
argument<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv6 prot=
o is 41 / ipv6 / end actions queue index 0 / end<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">port_flow_complain(): Caught PMD error type 13 (specific pa=
ttern item): cause: 0x7fff788f3e28, multiple L3 layers not supported: Opera=
tion not supported<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv4 prot=
o is 41 / ipv6 / end actions queue index 0 / end<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">port_flow_complain(): Caught PMD error type 13 (specific pa=
ttern item): cause: 0x7fff788f3e28, multiple L3 layers not supported: Opera=
tion not supported<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv4 / ud=
p / vxlan / eth / ipv4 proto is 4 / end actions queue index 0 / end<o:p></o=
:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">Flow rule validated<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv4 / ud=
p / vxlan / eth / ipv4 proto is 41 / end actions queue index 0 / end<o:p></=
o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">Flow rule validated<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv4 / ud=
p / vxlan / eth / ipv6 proto is 4 / end actions queue index 0 / end<o:p></o=
:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">Flow rule validated<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv4 prot=
o is 4 / ipv4 proto is 4 / ipv4 / end actions queue index 0 / end<o:p></o:p=
></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">port_flow_complain(): Caught PMD error type 13 (specific pa=
ttern item): cause: 0x7fff788f3e08, multiple tunnel not supported: Invalid =
argument<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv6 prot=
o is 4 / ipv4 proto is 4 / ipv4 / end actions queue index 0 / end<o:p></o:p=
></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">port_flow_complain(): Caught PMD error type 13 (specific pa=
ttern item): cause: 0x7fff788f3e08, multiple tunnel not supported: Invalid =
argument<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt; flow validate 0 ingress pattern eth / ipv6 / ip=
v4 / end actions queue index 0 / end<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 transfer=3D0 external=3D1 fdb_de=
f_rule=3D0 translate=3DSTANDARD<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">mlx5_net: port 0 group=3D0 table=3D0<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">port_flow_complain(): Caught PMD error type 13 (specific pa=
ttern item): cause: 0x7fff788f3e28, multiple L3 layers not supported: Opera=
tion not supported<o:p></o:p></span></p>
<p class=3D"MsoNormal"><span style=3D"font-size:9.0pt;font-family:&quot;Cou=
rier New&quot;">testpmd&gt;<o:p></o:p></span></p>
</div>
<div>
<p><span style=3D"font-size:11pt;font-family:Arial,sans-serif;color:=0A=
#212121"><b>Disclaimer:</b><br>
This communication (including any attachments) is intended for the use of t=
he intended recipient(s) only and may contain information that is considere=
d confidential, proprietary, sensitive and/or otherwise legally protected. =
Any unauthorized use or dissemination
 of this communication is strictly prohibited. If you have received this co=
mmunication in error, please immediately notify the sender by return e-mail=
 message and delete all copies of the original communication. Thank you for=
 your cooperation. Please note that
 if the recipient of this communication is counterparty under a contract (o=
r any other business relationship) with Sandvine Corporation or Procera Net=
works, Inc. (or any of their affiliates) (each, a &#8220;Sandvine Entity&#8=
221;), this communication is made by AppLogic
 Networks OpCo I LLC (or any of its applicable affiliates) (collectively, a=
 &#8220;AppLogic Entities&#8221;) solely on behalf of the applicable Sandvi=
ne Entity pursuant to the terms of the Transition Services Agreement execut=
ed between the Sandvine Entities and AppLogic
 Entities. </p>
' </span>
<p></p>
</div>
</body>
</html>

--_000_82a7dcb7c7514bf08bf4c28eb8e39984applogicnetworkscom_--
