Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74FB606A322
	for <dpdk-dev@archiver.kernel.org>; Wed,  2 Dec 2026 20:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EXQ6Yg9P
Received: from mails.dpdk.org (localhost [127.0.0.1])
	by mails.dpdk.org (Postfix) with ESMTP id A172C402D5;
	Wed,  2 Dec 2026 21:51:26 +0100 (CET)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by mails.dpdk.org (Postfix) with ESMTPS id 107FA402D1
 for <dev@dpdk.org>; Wed,  2 Dec 2026 21:51:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796244683;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=s30Y1nTXovNfaT3BkdeMf84l4a7lGatS9EmWsuEk9GA=;
 b=EXQ6Yg9P97TMHO7LT0Z4O50jYVlm4YkE4A+s9kZoQGk2rRC7yJK1Syf1/9/E4d+/aP5ona
 Qxpq0sJzKaOIWopVBTnx340H7QB5SNA9x8pNmmrIY8FpujOKpsC712VFhFk6ek+ZwVW0/q
 k6n34VrrZAbvvZrp3OVk4XQWAODS5Fo=
X-MC-Rep: binary re single
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com
 [74.125.82.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-159-OxObyWDJM2mzgzeBY-kLRQ-1; Wed, 2 Dec 2026 20:51:21 +0000
X-MC-Unique: OxObyWDJM2mzgzeBY-kLRQ-1
X-Mimecast-MFC-AGG-ID: OxObyWDJM2mzgzeBY-kLRQ_1796244681
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b53bfc9534so6456685c88.0
 for <dev@dpdk.org>; Wed, 02 Dec 2026 12:51:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244681; x=1796849481;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=s30Y1nTXovNfaT3BkdeMf84l4a7lGatS9EmWsuEk9GA=;
 b=fT4nWZjq0hg3KhQolXtidRuVwJMzf8DTwIy7m4akGjgwDB9MaNh980PV666tC+alGc
 OF1pnkOE0tO+8OEbtaL+2M3YnQ2y6MU3zDtOnHbuOvHKnJquIkXt3iri0GxRqTGp4AYp
 u1yzLGKtIu+ASK2axLTYMBMJfA3n8zekih4FGJF6TWnzEbp6aWcFMVYPs3BP3ZrZTc50
 KO/q8g+bPz0HTfwPldWscMb4YJJefI9T4FUjhV4GjWlx6OKl+oEQ4LnuaV/JZTdAAMHS
 LzP6IGHBgTdJqzna9vPCVysENHaco6vPQV3QjB0AmL/xSU7AoattfgPO/M1Av4zPOzdp
 o/qg==
X-Forwarded-Encrypted: i=1;
 AL+hErGpfElb0WKcGXkU+ZCI312Xoyv4PWIecOcrEnSWm8acGAhtuDzFYPi3U+nc1DNxUQwuRvg=@dpdk.org
X-Gm-Message-State: APuU4Z83Q2i/ywTBtnRfXL3YUUScxPSEfdPhhd+vnHsDnzRSFsdQSKbO
 i0mn+EkzTWfvvNWS4cVJy+QvC6ejo4ucUbItDuvDvFAPP9dJ7BkhTqhOtB3APoLG3Qc0pnBLna3
 za6oZ1XMmk7YZO2173g92ou5XWXkrxGD1NtQBXoojxBT9117cFGAryvQkdSiRFZ3qRZREovMkKC
 SC4VP+gwSF2gh5hqLI/mU=
X-Gm-Gg: AZFdTZeqoA76lFhaatJIkdbP8H5HINE4M2lI8o1QVug7HAqnejpNPl2zOh9YBtsVJC0
 FGjaoANgzuuffBulb5SZ1lXfz9ZOfqwSbOMFsIiE4Hkgus3KuYpWaRFJk1aHWzjo8CH/CdYeypA
 1n2PvGag4aqXX5CQFs9UcoZsgxatc6pSNfXFtkXiJBpq7pwa5WmLD/MwuBm7dOjOLjz3tQJ0ura
 N9JZGxmWaRVw/rQir6+c7jyYSSxYtT+qFzyVEH1SPUtvUF9iA/KsHK8n0WPiqqMVHkp6R0IvaCV
 rku/GgoErFIZIaCZCqYOolQvNjJzFXwEjeLPa7JIB9E=
X-Received: by 2002:a05:7022:1583:b0:1b4:fa58:9d3 with SMTP id
 a92af1059eb24-1b5568ac1e3mr41917499c88.24.1796244680503; 
 Wed, 02 Dec 2026 12:51:20 -0800 (PST)
X-Received: by 2002:a05:7022:1583:b0:1b4:fa58:9d3 with SMTP id
 a92af1059eb24-1b5568ac1e3mr41917462c88.24.1796244679828; Wed, 02 Dec 2026
 12:51:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <98CBD80474FA8B44BF855DF32C47DC35F65B61@smartserver.smartshare.dk>
 <20261202122213.645b3d3b@phoenix.local>
 <98CBD80474FA8B44BF855DF32C47DC35F65B62@smartserver.smartshare.dk>
 <CAO55csxtpTbc4uXr1ZPpJ6DrXchTMiW=pQ6-f+ZkWzF0O6v8+A@mail.gmail.com>
In-Reply-To: <CAO55csxtpTbc4uXr1ZPpJ6DrXchTMiW=pQ6-f+ZkWzF0O6v8+A@mail.gmail.com>
From: Maxime Coquelin <maxime.coquelin@redhat.com>
Date: Wed, 2 Dec 2026 21:51:08 +0100
X-Gm-Features: Aa3M54pX5tAtxujMvMqRQb-rTaIu5GTDIh4maXwbIsAZCoeyD_qfcJHJXhanVFc
Message-ID: <CAO55cszrrDx=HsnyH1CDQUp5jBiXAX+ixAvQE4+wNnqfgjdg=g@mail.gmail.com>
Subject: Re: [RFC] virtio: VirtualBox GSO workaround
To: =?UTF-8?Q?Morten_Br=C3=B8rup?= <mb@smartsharesystems.com>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Chenbo Xia <chenbox@nvidia.com>, dev@dpdk.org, 
 Robin Jarry <rjarry@redhat.com>, David Marchand <david.marchand@redhat.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: yW5r3kuK7q8x8Qsxa-MJEzcsI7m7zB77iL1ps4GNyB4_1796244681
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 9:44=E2=80=AFPM Maxime Coquelin
<maxime.coquelin@redhat.com> wrote:
>
> On Wed, Dec 2, 2026 at 9:32=E2=80=AFPM Morten Br=C3=B8rup <mb@smartshares=
ystems.com> wrote:
> >
> > > From: Stephen Hemminger [mailto:stephen@networkplumber.org]
> > > Sent: Wednesday, 2 December 2026 21.22
> > >
> > > On Wed, 2 Dec 2026 21:10:42 +0100
> > > Morten Br=C3=B8rup <mb@smartsharesystems.com> wrote:
> > >
> > > > VirtIO PMD maintainers,
> > > >
> > > > VirtualBox has a well known issue:
> > > > When a packet is received in a VirtualBox host by a physical
> > > interface using GSO, VirtualBox bridges that packet as-is (i.e. with
> > > VIRTIO_NET_HDR_F_NEEDS_CSUM and invalid TCP checksum field value) int=
o
> > > the guest, even when the guest's virtio port is configured without an=
y
> > > RX offload.
> > > > When the application has configured the port without RX offload, th=
e
> > > application doesn't consider RTE_MBUF_F_RX_L4_CKSUM_NONE (because it
> > > expects the hardware/driver has not checked the TCP checksum), and wh=
en
> > > it checks the TCP checksum, it discards the packet as being invalid.
> > > (Or if the application forwards the packet with an incremental TCP
> > > checksum update, the packet will remain invalid, and will be discarde=
d
> > > by an on-path router with TCP checksum validation or when reaching it=
s
> > > ultimate destination.)
> > > > The virtio driver doesn't do any RX offload if RX offload is
> > > disabled.
> > > >
> > > > As a workaround, I propose that the virtio driver calculates the TC=
P
> > > checksum and sets the TCP checksum field for GSO packets when RX
> > > offload is disabled. The host should have done that, but VirtualBox
> > > doesn't.
> > > > What do you think about such a workaround?
> > > >
> > > > Note: The workaround has only been applied to
> > > virtio_recv_mergeable_pkts(), which is used for VirtualBox virtio.
> > > >
> > > > Diff for DPDK 25.11.2 below. Work in progress, code not yet tested.
> > >
> > >
> > > Seems to me that virtio already supports negotiation with host about
> > > offloads.
> > > Maybe add a check in the negotiation and mask off those bits if
> > > virtualbox is detected.
> > > It is a case of host lying about support then.
> >
> > This workaround is for guest applications NOT requesting any RX offload=
s from the virtio ports.
> >
> > The VirtualBox host passes "incomplete" packets to the guest, expecting=
 the guest's virtio driver to do the RX offloads, which the virtio driver d=
oesn't when RX offload is disabled.
> >
>
> Ok, but it's going to have a performance impact for other hosts than
> VirtualBox properly implementing the feature they advertise, right?

By the way, it seems VirtualBox is opensource, maybe better to fix the
issue there?
https://github.com/VirtualBox/virtualbox/blob/main/src/VBox/Devices/Network=
/DevVirtioNet.cpp
