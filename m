Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C92606A335
	for <dpdk-dev@archiver.kernel.org>; Wed,  9 Dec 2026 17:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BYfRqPkT
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 460DE402DF;
	Wed,  9 Dec 2026 18:27:45 +0100 (CET)
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com
 [209.85.210.169])
 by mails.dpdk.org (Postfix) with ESMTPS id CB4774028E
 for <dev@dpdk.org>; Wed,  9 Dec 2026 18:27:43 +0100 (CET)
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso559350b3a.2
 for <dev@dpdk.org>; Wed, 09 Dec 2026 09:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796837262;
 x=1797442062; darn=dpdk.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bzSfW3ZSfCCFXoaofqXOd4rP6Axq+4GKSBM583Z1Tqk=;
 b=BYfRqPkTlRj8YiDtxMTINxjoS3l92QXGp85A+3vKFN6PYM7cJBWRP0T7nIywUoMDdh
 MXhRAU3JhASRGmV1904qTUcfAiStOrzt8IxatNQHwPqLWX/7vX3WiNZWETFoENAZ10Sc
 miLZlR5+egfVD349kdAQc/CpmRmdJJ/jZYTprCd0Am8aQEO5itLb5OacVVsKDUiHFHSm
 t2Tsj5OXiFhOZ7o8PJPVP261D2vihPC4ullEZV0rQ7uMBt41lCA/NPoI4BE0r7wg15He
 gPFZShWXgZagwlv+MV741okRWSWpjOq8ugynACGNxQOyCzFGLedJRaFj66yHuQj4bvB+
 JQwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796837262; x=1797442062;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bzSfW3ZSfCCFXoaofqXOd4rP6Axq+4GKSBM583Z1Tqk=;
 b=wrVFoJNsu7qCdTtropP2PWF4sK+oLtqugsE+UtoUvngRL6T4zEj05FdfGgy6kPTNbE
 AqfwEgrs4JTt9/Jx4aPx0F9zNWwiLrxIsVOkJhPE/kYPfRFSvFC0r1xMT3ErmBii8OKC
 8yVlBPSxf5mtYwSXzibUwx0GMEzFYOaKeWlwnxdOykcv68OC00+lqv5kWIQNwdiSiHjo
 k393pGFfgf/e90edhD2dXwEeCnUhURXtplMjtHkEmj8cxYhIXh+0alJ91d2SRxoBpzYR
 BPGwPUi0xldOrvwsuK/TuaDwPPuChDiTL9p2eSVL9YGnb4ZXK5Jscjz/hw9S6wQxD1h4
 gvAw==
X-Gm-Message-State: AB4q+uGFqU3Z1tMsFWbzZqKhCrxgg65jP68Jq0fFMFSIDqOsV5P2d+cr
 fRMEV6obR8pgRhw+wpvoCtF+qYV4sSL0MoOeuPfuFE42D4jzc5gO1S+xIjtWTvASqxs=
X-Gm-Gg: AZFdTZe+31VUSxO3o971L3vYx7j2QOh3jKTGYUBGAVivsJWcydF3M+yl6lxakJSzUtA
 hxSjtlldSRflbRQ6SZoqQKsMm1DxbBy1Om2N/cfJDKsbX/FsIfGl7AIxkOa5+hvaLL41FB/wsOO
 ejeiyqjnGkKTmoAczSq2HHk63ouSku4Q2FWe6EvJctmSpUCSI61XdQaM959vhH1eqSbMlQp3bYn
 T75SSwKx9TqTTEtkw55GUhNvYM4mAZJBMr04OhW3N8rDD6dM8mDEw2V3PAHlADpG3PYmbobJd3B
 u6IEywH03HRhXSumOh+Q/aVl05Gy6jDsfMLmmX+Hj9mMbqLouOBYm+k1An1d3bf6IBufunXXPMG
 8UqBZL6MJnXamd7pBK3M7gXV9euiiJH4KLovm5WtjD/p0hGA0PRL8PgMEUirntoV1gvDmv65plZ
 x45MexLYPG0g9iVB+ZtyNHWYoz1VpsN/BtX1Ypx9zCQMm24BuJci1M+tB+cB2SDMArnwbnnFO5b
 7CCHKKVarXZXWdSYDujVteepFP1a2DX8xiPJOAv4b8JkWzqFWTPEx3mIAeiclh9Ho7grg7gmD4q
 iKi+zWV5huLTTdDGu6PF/5QRqDOsrsF70Ig5VmasR6OopyXUABEBvV8Ixx5TrmUDmEc/7Q==
X-Received: by 2002:a05:6a00:b41:b0:8e0:467b:9b2a with SMTP id
 d2e1a72fcca58-8e4ff9cf2c3mr3780705b3a.25.1796837261666; 
 Wed, 09 Dec 2026 09:27:41 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fc17c45bsm2210094b3a.35.2026.12.09.09.27.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 09:27:41 -0800 (PST)
Date: Wed, 9 Dec 2026 09:27:39 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: Hua Yang <yang.hua17@zte.com.cn>
Cc: dev@dpdk.org, wang.junlong1@zte.com.cn
Subject: Re: [PATCH v2 0/5] net/zxdh: add device self-healing support
Message-ID: <20261209092739.5eaa7235@phoenix.local>
In-Reply-To: <20261209094835.236791-1-yang.hua17@zte.com.cn>
References: <20261209094835.236791-1-yang.hua17@zte.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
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

On Wed,  9 Dec 2026 17:48:30 +0800
Hua Yang <yang.hua17@zte.com.cn> wrote:

> This series adds device self-healing support to the zxdh PMD. When the
> NIC firmware hits a fatal error, the hardware is reset and all the
> software state configured by the driver is lost. The driver now monitors
> the device health, detects the fatal error, waits for the hardware to
> come back, reloads its resources and restores the port configuration, so
> that the application does not need to be restarted.
>=20
> The device health is polled every second from an EAL alarm armed in
> dev_start() and cancelled in dev_stop(). The poll compares the RISC-V and
> M7 heartbeat counters, checks the exception flags in the firmware health
> buffers and the PCIe link status. The firmware black box and the RISC-V
> and M7 logs are dumped to /var/log for troubleshooting.
>=20
> On detection of a fatal error the port is switched to a stub burst
> function, DTB table access is disabled and the application is notified
> with RTE_ETH_EVENT_ERR_RECOVERING. Once the firmware reports that the
> device is powered on again the driver unloads and reloads its software
> resources, reapplies the port configuration and reports
> RTE_ETH_EVENT_RECOVERY_SUCCESS or RTE_ETH_EVENT_RECOVERY_FAILED.

Overall I am concerned that the recovery process here and logging are
done in a manner different from other drivers.

It may well be that overall DPDK device model needs additional api's
or documentation on how to do this cleanly.

The AI review covers more detail about this.

Subject: Re: [PATCH v2 0/5] net/zxdh: driver self-healing

Applied to main (27.03-rc0); each commit builds with
-Dwerror=3Dtrue -Denable_drivers=3Dnet/zxdh.

v2 only fixes the two build breaks (fread result, __rte_packed) and
two cosmetic items. None of the v1 review comments were addressed
and there is no changelog. Please answer or fix each item below
before sending v3, and add a changelog under the --- line.

Patch 2 commit message still says the logs are dumped to /var/log.

Series-level:

The recovery design runs the whole unload/reload from the EAL alarm
thread and calls public ethdev API (rte_eth_dev_configure,
rte_eth_dev_start, rte_eth_dev_set_mtu, rte_eth_promiscuous_enable,
...) from inside the PMD. It also writes dev->state directly, using
RTE_ETH_DEV_REMOVED, which is the hot-unplug state, not a recovery
state. A PMD should not drive its own port through the ethdev API;
reload should call the internal zxdh_dev_configure/zxdh_dev_start
and the hw-level helpers directly, and leave dev->state alone.

The driver never sets dev_info->err_handle_mode =3D
RTE_ETH_ERROR_HANDLE_MODE_PROACTIVE, so applications have no way to
know these events will be sent or that they must stop control path
calls on ERR_RECOVERING.

health_state_lock is a plain uint8_t written by the alarm thread
and read by control threads with no atomics. Use RTE_ATOMIC() with
acquire/release, or rename it to what it is (a flag).

Secondary processes keep their own rte_eth_fp_ops with the real
burst functions; only the primary is switched to the dummy burst.

Patch 1/5 net/zxdh: add driver self-healing framework

Error: zxdh_healing_msg_send() sends an uninitialized struct
zxdh_msg_info. rsv[] and the unused payload bytes are stack garbage
going to firmware, and the default case sends payload_len 0 with an
uninitialized opcode. Zero it and reject unknown opcodes:

	struct zxdh_msg_info msg =3D {0};
	...
	default:
		return -EINVAL;

Error: payload length and checksum do not match the wire format.
healing_act is an enum (4 bytes) but zxdh_ifc_healing_msg_bits says
8 bits; sizeof(msg.data.healing_msg.healing_act) sends 4. For
RESET_INITIATE sum_check is set to act instead of the checksum. For
RESET_IRQ_REGISTER the checksum covers 3 bytes of a 4 byte struct.
Use uint8_t healing_act and sizeof() for the checksum length.

Info: struct zxdh_healing_msg_head has a stray __rte_packed_end
with no __rte_packed_begin. The struct is naturally aligned with no
holes (8 bytes), so drop __rte_packed_end.

Warning: return values of zxdh_healing_msg_send() are ignored at
every call site, and it returns -1/-2 instead of errno values.

Warning: zxdh_eth_dev_init() sends RESET_INITIATE/PCIE_RESET to
firmware on every probe when switchoffload is set. That is a
hardware reset on probe and is not explained in the commit message.

Warning: zxdh_schedule_fw_health_check() stores the int result of
rte_eal_alarm_set() in uint8_t ret.

Warning: health buffers in BAR0 are read through a plain struct
pointer. The compiler may cache or merge these reads; use volatile
or rte_read8()/rte_read32().

Warning: unrelated NP changes not in the commit message: the
addr =3D=3D 0 checks in zxdh_np_dtb_item_*() and zxdh_dtb_info_print()
test base + offset, which can never be 0 (dead code); vport set to
0xFFFFFFFF on queue free; init_flag moved; new float "delete"
counter in ZXDH_HASH_TABLE_STAT (used only in patch 3). Move these
to the patch that needs them or drop them.

Info: leftover definitions never used in the series: the
ZXDH_RESET_IRQ_REGISTER message is never sent; ZXDH_HEALING_RESET_ACK;
all synd bits except ZXDH_FW_EXCEPTION; ZXDH_M7_EXCEPTION_* masks;
IDLE/DONE; zxdh_ifc_reset_irq_msg_bits, zxdh_ifc_healing_msg_bits;
core_health.live_cnt; ZXDH_HASH_ALG_XOR/TOIZ_* (patch 3). Remove
them.

Patch 2/5 net/zxdh: add fatal error detection

Error: heap overflow in zxdh_dump_bbox_info() on EP4. M7 dump_size
is ZXDH_M7_LOG_SIZE (0x4010) but the loop copies
ZXDH_EP4_DUMP_SIZE_MAX (0x10000) per iteration into a 0x4010 byte
buffer. Copy RTE_MIN(ZXDH_EP4_DUMP_SIZE_MAX, dump_size - done).

Error: writing to /var/log is not correct. A PMD is a library
inside someone else's application; it must not create files at
fixed system paths. The process may not run as root, /var/log may
not be writable or may not exist (containers, embedded), and the
file names collide between processes and overwrite earlier dumps.
Log placement and retention belong to the application and the
system. Drop the file writing and expose the black box through
the existing eth_dev_priv_dump dev_op (rte_eth_dev_priv_dump()),
so the application decides where the data goes.

Error: the dump also runs in the EAL interrupt thread: up to
1.1 MB memcpy from MMIO plus fwrite() per dump, blocking all
interrupt and alarm processing. memcpy() from BAR space is not a
valid MMIO access pattern.

Error: zxdh_detect_m7_not_working() uses >=3D M7_HC_MISSES, so it
dumps the M7 log on every poll from miss 6 to 19, not once at 6 as
the commit message says. Use =3D=3D.

Error: the "3 consecutive polls" PCIe check never resets
zxdh_health->count when fw_version reads valid again, so any three
non-consecutive bad reads trigger -ZXDH_FATAL_PCIE. Reset count on a
good read.

Error: zxdh_read_pci_config_by_bdf() reads PCIe cap + 0x12, which is
Link Status, not Slot Status (+0x1a). The "& 0xff =3D=3D 1" test in the
caller then compares link speed/width bits against 1, which is not a
hot-plug indication. It also reads the first BDF in the sysfs path
(the root port), not the device. cap_ptr is used uninitialized when
the first read fails, and the function returns -1 as uint16_t.

Warning: zxdh_read_pci_config() ignores the fseek() result and
opens sysfs directly; use
rte_pci_read_config() (as patch 3 already does). strtok() is not
thread safe; use strtok_r(). ZXDH_MAC_ADDR_STR_LEN (12) is used as
the BDF string length; name it for what it is.

Warning: zxdh_detect_fw_exception() M7 branch logs riscv_hb fields
instead of m7_hb.

Warning: zxdh_detect_rfr_error() logs at ERR every second while the
firmware is HANDLING/PENDING. Log once on state change. Typo
"handing". synd is uint32_t, print with %#x.

Patch 3/5 net/zxdh: recover the device after a fatal error

Error: zxdh_pcie_config_reload_check() reads RTE_PCI_BASE_ADDRESS_0
twice; the high dword is at RTE_PCI_BASE_ADDRESS_0 + 4. Return
values of rte_pci_read_config() are ignored.

Error: when recovery is not supported (switchoffload or
recover_supported =3D=3D 0) the poll reports RECOVERY_SUCCESS without
reloading anything. The hardware was reset, burst functions stay
dummy, dev->state stays REMOVED and health_state_lock stays 1. Per
rte_ethdev.h, SUCCESS means the port is reconfigured as after a
restart. Report RECOVERY_FAILED here.

Error: the non-fatal path restores rx/tx burst in fp_ops but not
fp_ops->tx_pkt_prepare, so rte_eth_tx_prepare() keeps returning 0
after recovery.

Error: zxdh_dev_recovery() returns 1 on dev_data_bak allocation
failure; the caller only checks ret < 0 and returns without
re-arming the alarm or reporting RECOVERY_FAILED. Same silent stop
when chnlctx_bak allocation fails. Report FAILED on every error.

Error: zxdh_eth_dev_init() on reload reallocates
eth_dev->data->mac_addrs without freeing the old array; leaked on
every recovery.

Warning: zxdh_sensor_pf_reset_finshed() indexes pf_status[5] with
vport.epid, a 3 bit field (0-7). Bound check it. Typo "finshed".

Warning: zxdh_vf_port_reload() logs ZXDH_MAC_ADD as the failed
message type; zxdh_tables_init() logs "zxdh_port_attr_init failed"
for the reload path too.

Warning: zxdh_dev_unload() duplicates the teardown in
zxdh_np_uninit() (dtb_used_num, soft_res_uninstall). Reuse it.

Warning: rte_delay_ms(20) in the alarm callback.

Patch 4/5 net/zxdh: restore port configuration on recovery

Error: hw->rss_conf is added but never written anywhere, so
recovery calls rte_eth_dev_rss_hash_update() with an all zero
config, clearing RSS. Same for hw->otpid: never set by
zxdh_vlan_tpid_set(), so recovery programs TPID 0. Use
dev->data->dev_conf.rx_adv_conf.rss_conf and store otpid in the
tpid_set op.

Error: promiscuous/allmulticast are never reprogrammed. reload sets
hw->promisc_status/allmulti_status back to the old values before
zxdh_dev_config_recovery(), and the enable ops only act when
hw->promisc_status =3D=3D 0. Flipping dev->data->promiscuous to force
ethdev to call the op does not help. Leave hw->*_status at the reset
value and call the internal table setters directly.

Error: zxdh_dev_meter_recovery() walks zxdh_shared_data->mtr_list,
which holds meters of all ports, and offloads every one onto this
port. Filter on entry->port_id. It also calls zxdh_set_mtr_enable()
for entries with enable =3D=3D 0.

Error: flows that fail to re-apply stay on flow_list_bak, which is
then freed with rte_free(); the rte_flow and driver_flow objects
leak. Same on every goto out after the list was moved.

Warning: queue interrupt binding change (nb_*_queues to
hw->rx_qnum/tx_qnum) is described as fixing an out-of-bounds access
in existing code. If that can happen on a normal reconfigure, send
it as a separate fix with Fixes: and Cc: stable@dpdk.org.

Warning: zxdh_dev_config_recovery() always returns 0; the caller's
error check is dead. Partial restore failure is still reported as
RECOVERY_SUCCESS.

Warning: the driver replays flow rules but does not advertise
RTE_ETH_DEV_CAPA_FLOW_RULE_KEEP.

Info: rte_flow_error_set(NULL, ...) in zxdh_dev_flow_recovery() only
sets rte_errno; log instead. Use RTE_DIM(vlan_filter_conf.ids) and
RTE_BIT64() instead of hard coded 64.

Patch 5/5 net/zxdh: block dev ops called during NIC fatal error

Warning: two error codes for the same condition. -ENOTBLK ("block
device required") is wrong; use -EBUSY everywhere and one helper.

Warning: zxdh_flow_ops_get() and zxdh_meter_ops_get() now use dev
but keep the __rte_unused annotation.

Warning: the checks are unsynchronized against the alarm thread
(see series-level comment); an op can pass the check and run while
unload frees the resources it uses.

I also asked AI if this feature could use existing DPDK hotplug
infrastructure to do this:

Yes, partly, and it would be cleaner than what the series does. The removal=
 half maps directly onto existing pieces. The reattach half has nothing in =
DPDK for a driver to trigger itself.

What already exists

    ethdev: RTE_ETH_EVENT_INTR_RMV tells the application the device is gone=
. The application (or failsafe, bonding or netvsc) then stops, closes and d=
etaches the port. mlx4, mlx5, bnxt and mana already raise it.
    EAL: rte_dev_hotplug_handle_enable() and rte_dev_event_monitor_start() =
turn kernel uevents into RTE_DEV_EVENT_REMOVE/ADD. The PCI bus hot_unplug_h=
andler and sigbus_handler remap the BAR to dummy memory on surprise removal=
, so a dead device doesn=E2=80=99t crash the process.
    Attach and detach: rte_dev_probe()/rte_dev_remove() are the tested tear=
down and probe paths, and they already sync secondary processes through the=
 hotplug IPC.

How zxdh would fit
On a fatal error, switch to the dummy burst functions and raise INTR_RMV in=
stead of ERR_RECOVERING. Teardown then goes through the normal close path, =
not the hand-written zxdh_dev_unload(). When firmware reports power on, the=
 device is probed again and the application sets it up again, as it already=
 has to after a hot unplug.

That removes most of what is wrong with the series:

    no ethdev API called from the PMD,
    no writes to dev->state,
    no partial config replay in the alarm thread,
    no fixing up fp_ops by hand,
    secondary processes are handled.

The sysfs slot-status polling also goes away. Real surprise removal already=
 comes through uevent and SIGBUS, so the driver should not guess at hot plu=
g from link status.

What is missing
Nothing in DPDK lets a driver say =E2=80=9Cthis device is back, probe it ag=
ain.=E2=80=9D EAL only raises ADD from a kernel uevent. An FLR or a firmwar=
e reset under vfio-pci doesn=E2=80=99t produce one, because the device neve=
r leaves the bus. That gap is probably the additional API your note refers =
to.

The kernel=E2=80=99s model is pci_error_handlers (error_detected, slot_rese=
t, resume) plus reset_prepare/reset_done. A matching set of callbacks in rt=
e_pci_driver, with a bus-level way to replug a device, would give every PMD=
 one recovery path:

    a driver that can recover in place keeps the PROACTIVE events,
    anything else degrades to remove then re-probe.

Trade-off
After a re-probe the port id may not be the same, and all configuration is =
lost. That is the hotplug contract, and applications that handle INTR_RMV a=
lready cope with it. PROACTIVE mode exists so the PMD can keep the configur=
ation. bnxt and hns3 implement it by restoring state inside the driver, not=
 by reattaching through ethdev, so zxdh should follow them if it stays with=
 PROACTIVE.

I can add a short paragraph on this to the series-level section of the v2 r=
eview if you want it there.

