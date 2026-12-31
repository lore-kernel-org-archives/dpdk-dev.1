Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B13606A31F
	for <dpdk-dev@archiver.kernel.org>; Thu, 31 Dec 2026 13:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=HPuW+Pp7
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id 6D0DD40203;
	Thu, 31 Dec 2026 14:10:04 +0100 (CET)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010014.outbound.protection.outlook.com [52.101.46.14])
 by mails.dpdk.org (Postfix) with ESMTPS id 007A8401F4
 for <dev@dpdk.org>; Thu, 31 Dec 2026 14:10:02 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kliK1/DoWqU51R5qGGkll6zkGRzAR31y0ONXMFvdUyfoLR8+eNzQo9VVen4qJNbPA1pideGVhkA95J2uVZW+esck8oulBaocsp8KHSa6p/pE+K1tL9xVZTBSuVgugsULK3bd+BwVpt4v5a6dq5lVVtKvjUCmAtuoU0xvS+1qeBiCNXTIHWbA0Z3JVawv6uQITyp0aezIjRNkjhF3SGIZlI9WapnfBVmGKl5Nve6otEv2wgt2Ai0M4BSkZD40fWPv9KwakcPSi0ywf0+tjlg55fmUZt7TGY02u7C9ybP18Zxv2dxXZZnGFHFKW9bFGNpgje+hJ4OvoY2iKS4aKxg42A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F2ASZK3FEZ7gWHntx9iVGvyO+CnpqC3+Sh2cVEj4das=;
 b=b1KPUv/Yit+lkCIOtaQcdOAtKhmS0HYsW/r7OzkHahKFP2C0iWVGraibwWhlF1I+qG/GG7drC7K+Y8Bmg9JZHDHkdcLKFqGiLJLupje7e7FtAlncRX9PHejelV2hR2TfgVPygFSmTpBMcrx4GmunXCNz5u7Vt7rJyfKBNUHr4zOPLMAOz97M5EKeMPgQsjBPITGIi6ByW1LPoHuj+cwhRpY1TlrQhYuzLAn7Etn+dELeaNd4gNXJ9JMlyVKFwBUdskKY1gNcBb1aD0d5TJmEZ9jFccAJTpTiGFVjWILlk1BauTxq1uuikanVrRvUXFNjkwMsn87rULAAGNKmQZiejw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F2ASZK3FEZ7gWHntx9iVGvyO+CnpqC3+Sh2cVEj4das=;
 b=HPuW+Pp7HZ9nnOkqauZ1fF3MkYb9F/svf0htEmRYHXX33+UnCmq9p20PLx8fRohgMX6xqGRM3ZU6avi0zJjNhh8xWDD/hb/3fn+YnhUWCBrzipfArelXCBqE4FoifUof8Dm/+PCo6ZKYpKNF44ajTnUc57lZxfT9AwzUEitl/kEc+vcL8vRBCqWWEk+TXmrw+bsE4K9ICOwIoYmwpgERWFMNmz40w1qgOdFRVs6ziV0+vSTWsaUbh5h99NlqjUEKfb4Vz35AFqDyeQH79fMBK8zBnC/rUboiljvQvQNuiUo0ir7TGBBaLdXEP9lPQTorl4vcD2c7A/wWSScdNz1FMg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from DS4PR03MB8131.namprd03.prod.outlook.com (2603:10b6:8:280::9) by
 DM6PR03MB5337.namprd03.prod.outlook.com (2603:10b6:5:229::17) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Thu, 31 Dec 2026 13:09:58 +0000
Received: from DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71]) by DS4PR03MB8131.namprd03.prod.outlook.com
 ([fe80::5759:ab24:f49c:ac71%4]) with mapi id 15.21.0755.012; Thu, 31 Dec 2026
 13:09:57 +0000
From: Cheryl Bansal <cheryl.bansal@altera.com>
To: David Marchand <david.marchand@redhat.com>
Cc: Cheryl Bansal <cheryl.bansal@altera.com>, dev@dpdk.org,
 Chenbo Xia <chenbox@nvidia.com>, Nipun Gupta <nipun.gupta@amd.com>,
 Anatoly Burakov <anatoly.burakov@intel.com>
Subject: Re: [PATCH] bus/pci: factor kernel-driver dispatch into ops table
Date: Thu, 31 Dec 2026 18:39:47 +0530
Message-Id: <20261231130947.1117944-1-cheryl.bansal@altera.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207103301.859340-1-david.marchand@redhat.com>
References: <20261207103301.859340-1-david.marchand@redhat.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SIAPR03CA0028.apcprd03.prod.outlook.com
 (2603:1096:4:289::16) To DS4PR03MB8131.namprd03.prod.outlook.com
 (2603:10b6:8:280::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR03MB8131:EE_|DM6PR03MB5337:EE_
X-MS-Office365-Filtering-Correlation-Id: 437cbd7c-11e6-4126-62e1-08df673f5e35
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|261223233116899003|23010399003|18002099003|55112099003|22082099003|261026121527099003|10067099003|261026140227099003|261028144727099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: lOIhLjE370oFi6nqhOGBUi59soG0EYz63462Ozo0SFWZkcTAJ5NrZQpTV74o1SXhJYySE9GuCfFd3E1UueBH+L/JHV89kNox3UHb/7bzMhFDPKD3LdqAcJBarX5TnLPkLkkUmslQOqq4Lk1OVNbsjHHsrWrvVD3EaodWQ4wNjvUWYFLAweM1sz71B6PkKVFKQAKL4oSeJk4M//fk7LWwUIwaYyHJfKbQyDZzoQpkjIlWfGoa3/uL9qOEK7PXygIAIy/4cQe2O5/kRoeKvvsAndOktBEoI4VrSdu+IkRiOS9t20D/YBLR/awgQ9YxY18tEjebGquWCJJmpr8g8fPTYVsfvkuazaSu8Wc+V2RRMTyJ6fMvkzThodk2kVpnlCd9ogM3m2oBHKx8xeZtDaSQ5gc87v0A1aeHw/7KdiPhafnDPWCw6R4SKrE0ba8yeG757Pgnpld/qcUGlncRF7bo4XipFVklhlSoiBB9QDu2MdIZCs3sI4N000+7FLlL3CIMFDtMPDhf6b+wUADS+IUWz99osKFFtJTvNyKQUPGWoK8+M6FL0zDWqRDrdeREKkoF6ChHcVDe7lHGc7y7wtldmVY901gED/Xdo34AG1CkC4Y9+XJMm80B2BRTPNXkj2FHSZeP+nCG4CN2vHyWGmJNpaOV8jVOdsTEb0K94nf/eoI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR03MB8131.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(261223233116899003)(23010399003)(18002099003)(55112099003)(22082099003)(261026121527099003)(10067099003)(261026140227099003)(261028144727099003)(261022105027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bq2GPaEv2H8YvX1h6yK1AJ0Q95jMPn0cRVAAH79hv3PyUwc8ScaHfg32QXlW?=
 =?us-ascii?Q?UW9nnew2jzfJ077f+Sdd+vlI9PdhYyVNhNVtswdey+2AWnq27TcZviiMyf2k?=
 =?us-ascii?Q?VCOCV3zsWkuJq1bsikdmzV8s094OIWJdiI+Vlru9rEYxJAkrKCsuPG+G2ZaT?=
 =?us-ascii?Q?iAJV4uFz0vJqnuHOUANyApcZpIeT+s1/qDUosRdTbTder69+TCphAYwkLBVE?=
 =?us-ascii?Q?YaQHx75Eh9Yu54ho/+L+2UP194yjUGqEaWJPvEE269tjHAjI1jUE3evDMtD+?=
 =?us-ascii?Q?9/Mfvz/veEd45Z3zxmD1iinqwNNS6fsz31wMhAZKmbRGetp35eovWKjbX3m3?=
 =?us-ascii?Q?U0a2kemNb3cO1aw5TYUEYl8ilRxIA60RN0LckbcT4UwOJJyKWmuAKqVEumbI?=
 =?us-ascii?Q?JdA4+mMHfS77vQq2yeIMk520QdCYqZ69aQvNkCtsqBXseK/+4UjBjxZjRtuu?=
 =?us-ascii?Q?5MG0dSkPPPTyznWmSyktEUOTF0Ugu6z/jhyG9TCuIgZNZswCZt5X/fc46NSM?=
 =?us-ascii?Q?nbpaHHV+wu3qalurTokuSWooCVSPJaFUbHhIzFfkutI1OmIJI5986uwmTWuK?=
 =?us-ascii?Q?tg6/SMvBuoqnFTNeS5ecJ0XLv23DpOJVM6tiB8oV5XFtMQZvOVcuE3NSg3n7?=
 =?us-ascii?Q?KT2/gDIQYvOAbALhRf4SAeHb0OEcq7nyc7ws6Khe299hSPxpMgro+FSL78wG?=
 =?us-ascii?Q?Lr0ONc9vezzRfjiIU9Xr6DH1lKActQzydnaQXjxWWlw1z2YQn07j+xpQBW67?=
 =?us-ascii?Q?CD8efD9tk56Zcb13Ae+05JQNE8vNtQO+06g2Iy0QEsFHKLAdeJ+tkyPlOI/3?=
 =?us-ascii?Q?0VDTeaR7a8m5waiF0vyz3E9i4DllPj9kSJZJfrvGYXWLtW/PGWfMb1ibTF9X?=
 =?us-ascii?Q?SzWHIQ34pSJBSx3JpP8gl4T0UFctldxX0gQ5PmqsDvM/JUMYocQ4DINu7Ewn?=
 =?us-ascii?Q?/GriGYza/bpNfcBeKP4IIGI8c5GkXqkFbBkPMtL6fA10oI2oPeOgBDcANA5r?=
 =?us-ascii?Q?ImiQjxa49KG7NMBkps5FppFx3o7FqnxrCj027AHnQ/nHxY9ney86iMnrDwQx?=
 =?us-ascii?Q?jwS8WqOXlINDwtTTrJrMEuOMqV/nNHxI9OTLICtsXYT27H5NxIqa/DT+UEfJ?=
 =?us-ascii?Q?sRqk5yCokONbjuKoUxyosCVAVncthu9BxnY7Rvwy1ndkocxPmjuHJgERpc/m?=
 =?us-ascii?Q?d6jMZ1Nh3GUuRK2fhRr72u3iG6/FtBDkZdxLe3DkhIZYguv7D1fY0HxEdQip?=
 =?us-ascii?Q?LHG+JPrhg6X6vusQw1PAlZHpS1O2wdCS2MTDp6m5txL8LyDAXUJhFr7r1KRp?=
 =?us-ascii?Q?Bmncsp8NBMks8ODZMjxOuSs5um2bpprq5Znrqh0wbq+38EwXFF56gsP4nROK?=
 =?us-ascii?Q?W6owk0YoeceLa2F1DMRzBlWnjH9swNWdgZDWfZ/ksFq3//6fgeZgucAg1d0Y?=
 =?us-ascii?Q?vrS4ncs9Yj3jqNegM3Sstq46yUA3JNht4RB5CYBugBbiAMAE+fdlaBVxGZXZ?=
 =?us-ascii?Q?Qm1u6EyBxRI7Gw7++ZUFMx6Ek+5KRIXc7ZodnieygNv+VlufzOyEl1lbYvkM?=
 =?us-ascii?Q?2JMXaGd7pni0WaVG+ZsMP277cXwu6bIH+vrgm1zUncZnTrBW9qkoRqRHr12l?=
 =?us-ascii?Q?JvVdJ89/aFVrPaWWeUWdZPfydxA7Kpz2UslgpCgcS0ATGWgAlIIenp77sqW0?=
 =?us-ascii?Q?OzjYHjTJrEc4zzpSCfR9DLONkDcOqaG2pcavq0bnx+/6LD28PuM2zHNQMpNF?=
 =?us-ascii?Q?oJz9WZPNRg=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 437cbd7c-11e6-4126-62e1-08df673f5e35
X-MS-Exchange-CrossTenant-AuthSource: DS4PR03MB8131.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 13:09:57.8489 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZKhrdyjs9I6DSjSgp3Sxh7nBC2vvhsKQlMHcKrLxuoi1Dg9NgvAkFq8zZxmgmuXqR9aMjRWloTqk9xT578gRmgvOTpx9M1DBntyfRERh2BE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR03MB5337
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

I tested this patch on main (8aac630670) with an Altera MCDMA FPGA PF
bound to vfio-pci (x86_64, Linux 6.6.63, IOVA as VA), using testpmd
and the MCDMA PMD from our RFC series.

The two BARs were mapped at probe and unmapped at exit, and the testpmd
logs with and without the patch were identical. This only covers
map/unmap: traffic does not complete with our RFC driver, with or
without your patch.

Not tested: secondary processes, hotplug, FreeBSD and Windows.

Tested-by: Cheryl Bansal <cheryl.bansal@altera.com>
