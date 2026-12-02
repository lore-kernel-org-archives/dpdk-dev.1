Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35EE606A338
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 20:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PD0DEOyX
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id 4C087402D5;
	Wed,  2 Dec 2026 21:44:58 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by mails.dpdk.org (Postfix) with ESMTPS id 054FF402D1
 for <dev@dpdk.org>; Wed,  2 Dec 2026 21:44:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796244295;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=j5yQYeW7w52NoTYIC7g809FLNhp9nVusAdhuxTmP8cM=;
 b=PD0DEOyXKLOYxchcjXzmX1/sgvmQ5E6XAvEPnpRTQEwWQ61PF7fhlBUsJa8ecYzNQ6mTug
 +G7L47yoTABME9wNZvEDF66eK/m9tQKK90IWM/d/INDf4nDjNpbM8E5n6TbfHEIgvHKUY0
 /Sy7cfki0uOGkZpbqHLFbpf4Kp7Gx/8=
X-MC-Rep: binary re single
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com
 [74.125.82.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-317-wpXTPMbDM6yAssgN-794MA-1; Wed, 2 Dec 2026 20:44:53 +0000
X-MC-Unique: wpXTPMbDM6yAssgN-794MA-1
X-Mimecast-MFC-AGG-ID: wpXTPMbDM6yAssgN-794MA_1796244292
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-1b588e4bd7fso9570687c88.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 12:44:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244292; x=1796849092;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=j5yQYeW7w52NoTYIC7g809FLNhp9nVusAdhuxTmP8cM=;
 b=Ipp5qF7XxmuK+epqF+dYhmMO4kRoAXQ9XgabQ1Fe8WiORCtvv9TstYs5oGWFh06Xf8
 HWYrui2aTZgq25dhlWKlWyEaM9HgyR/MdFafg6QnWHvKIyztf80ll7VMqiViH5A8b2DM
 55ZL5jzMHpY9mKeQ0BLmLszInbk0KNfWYe79hFzPlZbuAbcmq8I4XVyZVGZn8pL2uXxP
 TLe3kJo0B3t8uH9QjpmRVivJM6eYSxnW216E2QcE7zt8X+rY6oLCR2d9MKjyh56srsfs
 kxXFfG+THo6JOpSkfby6D+WSlcv3BawVCKfa4Uvw9ACxwJ2kr+TR9OZjs3cdEPgr594/
 WYpA==
X-Forwarded-Encrypted: i=1;
 AL+hErFJjCGhv7NPcprdq43BAt1lF/NKB5mejp2wnTHDNx5AN/Yrad6AY3UC9NrQSwifAVXMuWk=@dpdk.org
X-Gm-Message-State: APuU4Z+qQPhsvxarDhVii24X7myd4R6wFcmCYklCLBfcXBzq1RzvNpyV
 2USiqIIkVVSTlypmcDxwHbUTrvWGLuHHQdBpJFpYPa/wxV7y5IWqshlzuU/+4Ysel+dyFm95u+g
 C72b6Z9KNv8FVz4WWUhfYcBXecPCYccxqrKMrUt9i3OGj/71DJGLzNhifLYQ9VN0JqDdSWpIRit
 4i6PiGj5uBtyshoMfjwe0=
X-Gm-Gg: AZFdTZcwa8DwLjAoXmZfEQzuZxTPkqbl/uRsP59zhG6IizbCdteqLPmdE8bBz090PW1
 YvGck2VchCeft+ZnOv4ZiLWnSrcOwPkxZ+caH6L6Q7yVp+hWcR4qF7VNocYACGhWd6n6lWS8DO4
 GjJgG+izLvcQE7OQktTo5/sZ5wvXf7pZGeu+CrBmsBFFoB48v77XUgiZPYfTPNxAsMPi+V1uD/K
 ShW03Ta9thy3YJHhmKKgWgMfGOuRuDwy5AWbMYdo8Wr7lMath5AZSDmnjIUxvc++ywYlZQzpiVI
 Sp04qWZYNS70rf1K88zQuyaYte1OajUUuY5nsb/BCrM=
X-Received: by 2002:a05:701a:ccc8:10b0:1b5:87a1:b3f with SMTP id
 a92af1059eb24-1b587a110f5mr24103024c88.30.1796244291876; 
 Wed, 02 Dec 2026 12:44:51 -0800 (PST)
X-Received: by 2002:a05:701a:ccc8:10b0:1b5:87a1:b3f with SMTP id
 a92af1059eb24-1b587a110f5mr24103009c88.30.1796244291321; Wed, 02 Dec 2026
 12:44:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <98CBD80474FA8B44BF855DF32C47DC35F65B61@smartserver.smartshare.dk>
 <20261202122213.645b3d3b@phoenix.local>
 <98CBD80474FA8B44BF855DF32C47DC35F65B62@smartserver.smartshare.dk>
In-Reply-To: <98CBD80474FA8B44BF855DF32C47DC35F65B62@smartserver.smartshare.dk>
From: Maxime Coquelin <maxime.coquelin@redhat.com>
Date: Wed, 2 Dec 2026 21:44:39 +0100
X-Gm-Features: Aa3M54qWsvfBDk6TNjC8Jvj4DVzHT_kLeaYc0bh-GWjfppeJW08Q5pPh6Ot5WBc
Message-ID: <CAO55csxtpTbc4uXr1ZPpJ6DrXchTMiW=pQ6-f+ZkWzF0O6v8+A@mail.gmail.com>
Subject: Re: [RFC] virtio: VirtualBox GSO workaround
To: =?UTF-8?Q?Morten_Br=C3=B8rup?= <mb@smartsharesystems.com>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chenbo Xia <chenbox@nvidia.com>, dev@dpdk.org, 
 Robin Jarry <rjarry@redhat.com>, David Marchand <david.marchand@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: _SqETHf3CYY8s3En-LB73WlHngNrx1IfY8irk0440Mg_1796244292
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 9:32=E2=80=AFPM Morten Br=C3=B8rup <mb@smartsharesys=
tems.com> wrote:
>
> > From: Stephen Hemminger [mailto:stephen@networkplumber.org]
> > Sent: Wednesday, 2 December 2026 21.22
> >
> > On Wed, 2 Dec 2026 21:10:42 +0100
> > Morten Br=C3=B8rup <mb@smartsharesystems.com> wrote:
> >
> > > VirtIO PMD maintainers,
> > >
> > > VirtualBox has a well known issue:
> > > When a packet is received in a VirtualBox host by a physical
> > interface using GSO, VirtualBox bridges that packet as-is (i.e. with
> > VIRTIO_NET_HDR_F_NEEDS_CSUM and invalid TCP checksum field value) into
> > the guest, even when the guest's virtio port is configured without any
> > RX offload.
> > > When the application has configured the port without RX offload, the
> > application doesn't consider RTE_MBUF_F_RX_L4_CKSUM_NONE (because it
> > expects the hardware/driver has not checked the TCP checksum), and when
> > it checks the TCP checksum, it discards the packet as being invalid.
> > (Or if the application forwards the packet with an incremental TCP
> > checksum update, the packet will remain invalid, and will be discarded
> > by an on-path router with TCP checksum validation or when reaching its
> > ultimate destination.)
> > > The virtio driver doesn't do any RX offload if RX offload is
> > disabled.
> > >
> > > As a workaround, I propose that the virtio driver calculates the TCP
> > checksum and sets the TCP checksum field for GSO packets when RX
> > offload is disabled. The host should have done that, but VirtualBox
> > doesn't.
> > > What do you think about such a workaround?
> > >
> > > Note: The workaround has only been applied to
> > virtio_recv_mergeable_pkts(), which is used for VirtualBox virtio.
> > >
> > > Diff for DPDK 25.11.2 below. Work in progress, code not yet tested.
> >
> >
> > Seems to me that virtio already supports negotiation with host about
> > offloads.
> > Maybe add a check in the negotiation and mask off those bits if
> > virtualbox is detected.
> > It is a case of host lying about support then.
>
> This workaround is for guest applications NOT requesting any RX offloads =
from the virtio ports.
>
> The VirtualBox host passes "incomplete" packets to the guest, expecting t=
he guest's virtio driver to do the RX offloads, which the virtio driver doe=
sn't when RX offload is disabled.
>

Ok, but it's going to have a performance impact for other hosts than
VirtualBox properly implementing the feature they advertise, right?
