Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA668606A31C
	for <dpdk-dev@archiver.kernel.org>; Mon, 30 Nov 2026 09:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=VHXoJzF8
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4D12740288;
	Mon, 30 Nov 2026 10:21:19 +0100 (CET)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012020.outbound.protection.outlook.com [52.101.43.20])
 by mails.dpdk.org (Postfix) with ESMTPS id 635A440279
 for <dev@dpdk.org>; Mon, 30 Nov 2026 10:21:17 +0100 (CET)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TNW22TKBGZqgoihnL9YTg1ZDz7Vb/8gGGGCGTNm+UfrIoso654aXi4V65pBySflb3zP8PqMujgYGHKAVzqOqQt0YuBgf0wYvTy1eUFVCf29/tduziExgVKJ1xBHX1eh0zU5tIl7HlXjNTvsB/7EU7ufr2bAKFmHNrgpHXi16OvF9XdJ59ESpkfzBCfJGFgPLswIuBfoQ8qx57YLV5k4miyL9YWJ8g4yeH+AHInkXjsn/6av15HhI1rg7rLPjt9z4YU7xDSDWGyLhhRWSrhOOx1za8X9ysaRNPsefO29c1qb4W8LeglUIJP/ZlJuPA9tJEWuiD6j0lcr4XJLeBVcqVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pAGVBKKieDpdkghH3EShO0GundVbm+PH5h2CwnSgDA4=;
 b=KYaJ7J+19WcCXZGlvssnyvY7nWwaEiLtjyJoTmc0pMMARrH0t/EZschEZXFb7/xA7vAgBpp69AAAe/d/2ZxuEsY2eTTVNUgvIMe4MLW/5ecCyM60DQtqcn8zr+s4F6ETUJjuBeUbzIO8XLzp4NZ71JBbQKRB0VHvXyEpuYbnAIYI9kGLDjYSmkZa8XNjDof558QP1i+W3gMAF0z8lRH8k+tXQwWJr3lD4PxtrOYy8Lt+jjS/Ep94nj7ABp12RjvBMvSd/tvg2HcXusqMj/BNg+N85m05mTJlP5sB0XBP5UHAnxilqxmDIOITWloSDGh50Etj7u570Q8ZsVjN4WHo2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pAGVBKKieDpdkghH3EShO0GundVbm+PH5h2CwnSgDA4=;
 b=VHXoJzF8D6cidyneVDQVA2o/jRax5/9fs7hPeGFZPiraQrnkH/fjmHnniy9qGESsDCrJXGEcehiUFW8Do8rxbJq/F2KVcs8PVKYKR+9+bTJQquQgssvKKa5n1wXCZcp5V51hWw6mVgyVE3wEK+4A4FFRUKUZYin3cL9IvqXTYHKwnQOgpJaMh8P/LWBr/j4gVAE474Ductld3t7LO6MppQhrHvUqjcAY94LCr0lPCyc1MOm+Ai7xsawsSGdhvIl5HV8mYApzd9EAq9mWSua8hCMyAUatkW0TTwdEG5+r4QO+s0YEy5fl1fZLO3JtBixt1P7uelA4iej2KWopH813ow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from CH3PR03MB7411.namprd03.prod.outlook.com (2603:10b6:610:197::16)
 by DM6PR03MB5003.namprd03.prod.outlook.com (2603:10b6:5:1e7::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:21:12 +0000
Received: from CH3PR03MB7411.namprd03.prod.outlook.com
 ([fe80::66:2169:186c:d088]) by CH3PR03MB7411.namprd03.prod.outlook.com
 ([fe80::66:2169:186c:d088%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:21:11 +0000
Message-ID: <9c12255e-1c08-40b2-9e5f-61f6f54faee8@altera.com>
Date: Mon, 30 Nov 2026 14:51:04 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 0/4] net/mcdma: add Altera MCDMA poll mode driver
From: "Prusty, Subhransu Sekhar" <subhransu.sekhar.prusty@altera.com>
To: Stephen Hemminger <stephen@networkplumber.org>,
 david.marchand@redhat.com, dev@dpdk.org
Cc: rtice@cisco.com, cheryl.bansal@altera.com, nanditha.jayarajan@altera.com
References: <20261109160926.800828-1-subhransu.sekhar.prusty@altera.com>
 <20261109092513.59d8b647@phoenix.local>
 <83697e5f-5142-4aa2-a907-290b1da1603a@altera.com>
Content-Language: en-US
In-Reply-To: <83697e5f-5142-4aa2-a907-290b1da1603a@altera.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MN2PR05CA0060.namprd05.prod.outlook.com
 (2603:10b6:208:236::29) To CH3PR03MB7411.namprd03.prod.outlook.com
 (2603:10b6:610:197::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR03MB7411:EE_|DM6PR03MB5003:EE_
X-MS-Office365-Filtering-Correlation-Id: c51ecf89-a89b-4579-2ace-08df4ec34610
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261021135927099003|261021121427099003|261102123227099003|261009223027099003|18002099003|55112099003|22082099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: dy1F6lBjzkuFX22wk2DlSu7nF5HJX7wGYfyB+H0IUW6DLkazLF2dgsU7BAQxSjF8YQvbczJXEm2Glx4ocprDMZcOan1R59MGZqDRUIJRXi69WbLPVg2OUl1Q5msgZ1exvRaXNqkg8aZP/NRCvrUamap7AH7khnVla/+kz9HD37y+63CGor+Uzb7Ukh9TFlbIBVDclPWcpyWwrjjSxk+bmKyobFyOnyuBhkXyiy38JWphvBxAfPaTvYUJWRBAIbdbMMQWkXclVbTndlvzBiSMiz64Jgzs2Bw/fMvCNRm7TDj1TyWvb2HLgIJWWQjQW2pgZTd0Rr52XN4T35OE73O+Q6tAiVoK+YR2lNjRwCZDXOzCB2vSYaEsLl4+P4VRmNDo90pWZHa2lq8mobC97Z9vKEBVZLUdZfAyndptyE2JUbMsayrS4ZzpwXpR1N1UJAtDW1NivPARajyXyegglHPdFlfnfChdfl2DCjtwuXbBLK357JLyncr4a4c8GkjM03i/8o/0gcMUj79FGFW3CUhalEYOJJ1yHFV3E29VGHsM/sjcVI4nAlC2RrWU77t62t1Fk6xQfRuZ5Zn5xjSetLGSBXs6LGGZJgyCAYLr8re8tZpaE93lBy+OASie9PdbnmZ+
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR03MB7411.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021135927099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(55112099003)(22082099003)(4143699003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eUFWSkh5a0hZcllvd045dUt3ZUI1aTgwYjY1eXkwUTEweDFrckR4cXU0cUtJ?=
 =?utf-8?B?ZWR1cjRmODk4Qzh1SWxQUkh3MGtNbkxDdGEvLy9haERvc09BVmxtSEIzV2RX?=
 =?utf-8?B?YVpkbVZVdnVEMWhRd3UyOUhQSlBSSXZkcVpWdmJnN3dVcVV3eFlpTGhUdmVa?=
 =?utf-8?B?ZUpMMC95SW8wb0NyZTY5TS96bkJ3cTZCWE5xREltdkJFOFJKamdCSXJjM3l5?=
 =?utf-8?B?RGxNYkppbS9uOVFtdWkwSVB6NTRGOWFQNGZGcnJ0NmZwekhnU29EODl2dTRS?=
 =?utf-8?B?eStVdHZ3ck4vQXpoa1k2eGVmc1FxaEozZm9pY3dyb0ZHRWhMNWY0bHBBSXEv?=
 =?utf-8?B?Rlg3UHdpdllhMjJGVmtIWEIrd3BEVzVvRW1qNHRKVXVGVExaV2I5MU1LUDg1?=
 =?utf-8?B?L2h3MFZid2NaOHozMlZSSXdsRURPS2M5MmV4RVRZek9yTFJWczU4TUtBQitB?=
 =?utf-8?B?WEFKNHcvcU0va0hLSkE3TWdhdHE2SDFqNEhoM3hrN2VMT0gzN3padmlDMW1X?=
 =?utf-8?B?VE41S3prYlhweWVOMkNUZ0Rhd0tESm4wSU5qald0Y1hQVjdwUURNR3dBaFcy?=
 =?utf-8?B?dW81WnZidzJ4SzBzbWRIVE9pVGxmdHJRbDR4TDJHQ21yQ0s2V2NJUlVBUUZ4?=
 =?utf-8?B?UDNCTnZQaU53NmNvN1A0SytBMDFvSnNZZUZTOVNTOGljalB4cE9URFhITjFP?=
 =?utf-8?B?ZHRYdzhjaVlZRVVUNkhVV1BpaVpHajZBbHlCSXg1engyZFlaK1Q5VmdmR1RJ?=
 =?utf-8?B?WlcvSjhZNi82TnZqQVhKcy9SblVYQnlKMWVFYWRXWDBhc1B6MFJzQzhKbmxk?=
 =?utf-8?B?N2dNeHp4QzMzaktVRXJsaUJnbHlhL21haFgzUXFheG53WWNXaWw0NUMzQU5M?=
 =?utf-8?B?Qys1aGlxU0VHYS91dVZaSXVMcC9TSWdtZVFlK01MT09sUURGQTVBSG41MlF1?=
 =?utf-8?B?Tk9peklqVWM0YUNYODlwbVNvY2NIZWREV2dMWUVPSWpBODZkTitPVEFJZCsv?=
 =?utf-8?B?MDE4VkdJQ0tJb1haU2hUNFlQSCs3ZmtsVVVMSDdqcjdDRnBqYkJDN05CUERS?=
 =?utf-8?B?WnUwbkdQek9nSnFhWnVCMlY0cGI2WWYwajliSVNqSlFZZVdYajRPZkd2QUdJ?=
 =?utf-8?B?MFFxSFFkaFp6citZNjlkT21IQ3BlSUJLMDF2RXIzaTJIdXNPdCtOWE5Ba2dW?=
 =?utf-8?B?NmUra3BOa3hwT1dKTE42L2UyTUNFeFkyRkZabGZjVmI3QmpnQzRBUU43aWZw?=
 =?utf-8?B?NEk5RWNsQ3FLaUV6anhxMVk5azdCWFNJRHloZTIzZ28xa24xb2lOUnVLUWJh?=
 =?utf-8?B?bGcwNDc0QmtjT09ncHFXTi95bE5CY2grcWJ0Q0daU1VXL1BXOU1WdDQySEI1?=
 =?utf-8?B?QlB0Y2ZTcFNKY2d5YTZNMVJxb2lOakJmeTBsMEtoaXJWaHZTYS9FVjhELzFK?=
 =?utf-8?B?aUtrMmc3dkdxaitWSWUxbTU2K1R1YzhENzRPbnNJY1N2MnV6TGw3ZDNGQzRH?=
 =?utf-8?B?OGIxWEVOMVdMUEpoc1ByZjI0MEtlSmk5bDlsZXM2N1ErbjdtU3hIQmQ1UEd3?=
 =?utf-8?B?ZU5tK2VCaWJoOTRSNWwySnhaU0dJclJsWGRoTGFhUnlNUlBxTktaMFZZS3RO?=
 =?utf-8?B?Ym5LeE1uaytlWTFXaEo5NU5NZHVFY1lscVhzaXB0c1Y1QjhycmNOWVMxcThB?=
 =?utf-8?B?N2trbHhjZjg3M2Nlem1oWUZyajN4OUthUnRCeGhoZ0M1eVowbFEzdW50cm5M?=
 =?utf-8?B?TTFkK2lPb2RIZVNKMkF5M3V2NnV6eUFyamRIOGYyakFydVZCT2orV1YwMkpC?=
 =?utf-8?B?dWtRMDBYMFBMbDdWYnZFZ2V0a1FLeHpwS3k0T0JlckhDalhPZDlFNkhyNkpW?=
 =?utf-8?B?b2JGSjJIKzNEN3JvaDUwVGJuemc1ZmdIb2htczdqVVB1MXg0VGdwQ3RjOWpW?=
 =?utf-8?B?dDNQdnBHOU5Pb2UrSHFoZDNXL1NsTjZzVlF5WHBoc2hPWkhUcFFFU3JKNmR4?=
 =?utf-8?B?a3pRYzlKVFJsNEJWY0xSOU55cmQ5ejlUUWtJTDlkbVFvQzMvS1dQTm0vMTF2?=
 =?utf-8?B?cW1VQnhVWUdQYVBzOTk4TlZ2ZW1LSldScVluditTa0VnWkw2K0JQQU5kVnMy?=
 =?utf-8?B?QzhLS0VlRDlGUTVPSEdYd2M1a1RzR2dUOTRYa21zYWFqZmU1RDlKb3M1OEl4?=
 =?utf-8?B?S3pWYXpERmxWQ2RmUUhtVDB0LzFZZ0k4U2NxOHVFQjl5RFh1TkxuVytGdVBS?=
 =?utf-8?B?cVU0bDJtcy85L2JUZU5weVRKdHQ4WVhCekF5eWlyTkJzOVJYeWlicVNsMEQw?=
 =?utf-8?B?VHZvQnVXUWIrblZaWklpNVZRZ3dTVlFZOTNkWW1vRTduVUhWUmRuang3Yk15?=
 =?utf-8?Q?eGQJXwoRin3lkEBfBqS1WR8yBwPmVFqfBo9RJ?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c51ecf89-a89b-4579-2ace-08df4ec34610
X-MS-Exchange-CrossTenant-AuthSource: CH3PR03MB7411.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:21:11.6593 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h5JrkIGKsWWh0H2YQ9r0SGQwqinR5SGpRXybgps3/k8FFng3RZw6fZBgQpbnPkCN36VKNRryg7fW1uZW6H7tgGkoyfR3poceY+s+AhQyxV78pZ/XdPV/tnkDjsYBnhpc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR03MB5003
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 16-11-2026 19:47, Prusty, Subhransu Sekhar wrote:
> Hi Stephen,
> 
>>
>> PCI ID and PF/VF model (you asked about devargs). The ID table is
>> vendor 0x1172, device 0x0000, i.e. the Altera default IDs. Any
>> Altera design left at default IDs will probe as MCDMA. Whether a
>> function is PF or VF is decided by the presence of pf_index=, and a
>> VF needs parent_pf_idx= to find its channel count. The usual way to
>> do this in DPDK is distinct device IDs for PF and VF (and a real
> 
> Since ours is FPGA drivers this will be tricky as the IP configuration 
> in a design may not always have the device IDs assigned and even though 
> assigned every design can have a different device IDs which may be 
> difficult to add in the enumeration list. This is why we have this 
> approach to distinguish with devargs. Is there any other way we can 
> approach this?

Hi Stephen and all,

Thank you for reviewing the MCDMA RFC. Before preparing the next 
revision, we would appreciate guidance on the PCI device identification 
and PF/VF discovery model.

For context, the original RFC and review discussion are available here:

https://lore-kernel.gnuweeb.org/all/20261109092513.59d8b647@phoenix.local/T/

The accompanying RFC patch shows our latest proposed change to replace
the PF/VF index devargs with topology-based discovery. It is a 
preliminary proposal for discussion and does not change PCI device matching.

There are two separate questions we would like to resolve:

1. How should the PMD safely identify a PCI function as an MCDMA device?
2. After identifying it, how should the PMD determine its PF/VF role and
    the hardware PF index needed to interpret the channel configuration?

Background
----------

MCDMA is an FPGA IP block incorporated into different FPGA designs. PCI
device IDs can vary between those designs, which makes maintaining a
fixed device-ID table less straightforward than for a single NIC product.

The submitted RFC matches the Altera default vendor/device IDs,
0x1172:0x0000. It uses pf_index and parent_pf_idx devargs to supply
information needed during initialization.

We understand the concern that the default IDs do not uniquely identify
MCDMA: another FPGA design using those IDs could match the PMD 
incorrectly. Removing the index devargs does not resolve that matching 
problem.

PCI device identification
-------------------------

Your recommendation is to use an assigned MCDMA device identity, with
distinct device IDs for PFs and VFs.

One option is to require supported FPGA designs to use explicit MCDMA
PF/VF IDs and register those IDs with the PMD. This would establish a
clear identification contract, but would place a requirement on designs
integrating the IP.

For designs using different assigned IDs, we would appreciate guidance
on the expected upstream model:

- Should support require adding each supported PF/VF ID pair to the
   PMD's match table?
- Is there an existing explicit driver-selection mechanism appropriate
   for designs whose IDs are not in that table?
- If additional hardware identification is needed, what information
   should the FPGA expose so the PMD can validate the device safely 
before accessing MCDMA-specific registers?

We are not proposing a vendor-wide match as a substitute for reliable
device identification.

Proposed PF/VF discovery change
-------------------------------

Separately, the accompanying patch (inline below) proposes replacing the 
index devargs with discovery from PCI configuration and Linux sysfs.

The proposed approach identifies PFs through their SR-IOV capability,
uses the physfn relationship to locate a VF's parent PF, and derives the
hardware PF index from the corresponding PF's PCI function number.

This would remove the need for applications to supply the index values
in supported host configurations. It would not change which PCI IDs
match the PMD.

Before adopting this as the upstream interface, we need to establish
the assumptions and limitations:

- Whether every supported MCDMA PF configuration exposes the SR-IOV
   capability needed for this classification.
- Whether the hardware PF index always corresponds to the PCI function
   number, including any supported ARI configuration.
- How a passed-through VF obtains the required information when its
   guest cannot see the parent PF or a usable physfn relationship.

We do not want to make host topology an implicit requirement if it 
cannot reliably support the intended deployment cases. If topology is
insufficient, we would appreciate feedback on whether the role and
PF-index information should instead be exposed through a defined
hardware interface.

Requested feedback
------------------

Would maintainers prefer an explicit supported-PCI-ID contract combined
with hardware-based PF/VF identification, or is the proposed
topology-based discovery approach acceptable with clearly documented
restrictions?

Our immediate goal is agreement on the identification and discovery
contract before revising the enumeration code further. The other review
findings and the requested testpmd validation remain work for the next
revision; this patch is intended to make the discovery proposal concrete
for discussion.

Here is
+static int
  +mcdma_pf_idx_from_function(uint8_t function, uint8_t *idx)
  +{
  +       if (function >= MCDMA_MAX_PF) {
  +               PMD_DRV_LOG(ERR, "PCI function %u is outside the PF 
index range",
  +                           function);
  +               return -EINVAL;
  +       }
  +
  +       *idx = function;
  +       return 0;
  +}
  +
  +/* Parent of a VF is the PCI function behind sysfs physfn. */
  +static int
  +mcdma_parent_pf_idx(const struct rte_pci_device *pci_dev, uint8_t *idx)
  +{
  +       char path[PATH_MAX];
  +       char link[PATH_MAX];
  +       const char *bdf;
  +       struct rte_pci_addr addr;
  +       ssize_t len;
  +       int ret;
  +
  +       ret = snprintf(path, sizeof(path), "%s/" PCI_PRI_FMT "/physfn",
  +                      rte_pci_get_sysfs_path(),
  +                      pci_dev->addr.domain, pci_dev->addr.bus,
  +                      pci_dev->addr.devid, pci_dev->addr.function);
  +       if (ret < 0 || (size_t)ret >= sizeof(path))
  +               return -ENAMETOOLONG;
  +
  +       len = readlink(path, link, sizeof(link) - 1);
  +       if (len < 0) {
  +               PMD_DRV_LOG(ERR, "VF %s has no physfn", pci_dev->name);
  +               return -ENODEV;
  +       }
  +       link[len] = '\0';
  +
  +       bdf = strrchr(link, '/');
  +       bdf = (bdf == NULL) ? link : bdf + 1;
  +       if (rte_pci_addr_parse(bdf, &addr) != 0) {
  +               PMD_DRV_LOG(ERR, "Cannot parse parent PF address %s", 
bdf);
  +               return -EINVAL;
  +       }
  +
  +       if (addr.devid > 0) {
  +               PMD_DRV_LOG(ERR, "Currently supports max 8PFsr, does 
support ARI ", bdf);
  +               return -EIO;
  +       }
  +
  +       return mcdma_pf_idx_from_function(addr.function, idx);
  +}
  +
  +static int
  +mcdma_function_role(struct mcdma_pci_device *priv,
  +                   const struct rte_pci_device *pci_dev)
  +{
  +       off_t pos;
  +
  +       pos = rte_pci_find_ext_capability(pci_dev, 
RTE_PCI_EXT_CAP_ID_SRIOV);
  +       if (pos < 0)
  +               return -EIO;
  +
  +       priv->is_pf = pos > 0;
  +       if (priv->is_pf)
  +               return mcdma_pf_idx_from_function(pci_dev->addr.function,
  +                                                 &priv->pf_idx);
  +
  +       return mcdma_parent_pf_idx(pci_dev, &priv->parent_pf_idx);
  +}
  +
   static int mcdma_eth_dev_init(struct rte_eth_dev *dev)
   {
          struct mcdma_pci_device *priv = dev->data->dev_private;
  @@ -265,6 +279,10 @@ static int mcdma_eth_dev_init(struct rte_eth_dev 
*dev)
          priv->dev = dev;
          priv->bar_base = pci_dev->mem_resource[MCDMA_CONFIG_BAR].addr;

  +       ret = mcdma_function_role(priv, pci_dev);
  +       if (ret != 0)
  +               return ret;
          ret = mcmda_parse_args(priv, pci_dev);
          if (ret) {

> 
> 
> Regards,
> Subhransu

