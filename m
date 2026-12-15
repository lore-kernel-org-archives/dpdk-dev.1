Received: from mails.dpdk.org (mails.dpdk.org [217.70.189.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92EB1606A321
	for <dpdk-dev@archiver.kernel.org>; Tue, 15 Dec 2026 12:04:28 +0000 (UTC)
Received: from mails.dpdk.org (localhost [IPv6:::1])
	by mails.dpdk.org (Postfix) with ESMTP id EFA5740169;
	Tue, 15 Dec 2026 13:04:26 +0100 (CET)
Received: from dkmailrelay1.smartsharesystems.com
 (smartserver.smartsharesystems.com [77.243.40.215])
 by mails.dpdk.org (Postfix) with ESMTPS id 73A8C400FE
 for <dev@dpdk.org>; Tue, 15 Dec 2026 13:04:26 +0100 (CET)
Received: from smartserver.smartsharesystems.com
 (smartserver.smartsharesys.local [192.168.4.10])
 by dkmailrelay1.smartsharesystems.com (Postfix) with ESMTP id 0D5D020CAB;
 Tue, 15 Dec 2026 13:04:25 +0100 (CET)
Subject: RE: [PATCH dpdk v2 1/4] graph: enqueue runs of objects in bulk to
 next nodes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 13:04:24 +0100
Content-class: urn:content-classes:message
Message-ID: <98CBD80474FA8B44BF855DF32C47DC35F65BA3@smartserver.smartshare.dk>
In-Reply-To: <20261215104338.1057683-7-rjarry@redhat.com>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH dpdk v2 1/4] graph: enqueue runs of objects in bulk to
 next nodes
X-MimeOLE: Produced By Microsoft Exchange V6.5
Thread-Index: Ad2MgTubR0UorGXGTzy6EwHfUrKVxQABy0bw
References: <20260205092630.100488-6-rjarry@redhat.com>
 <20261215104338.1057683-6-rjarry@redhat.com>
 <20261215104338.1057683-7-rjarry@redhat.com>
From: =?iso-8859-1?Q?Morten_Br=F8rup?= <mb@smartsharesystems.com>
To: "Robin Jarry" <rjarry@redhat.com>, <dev@dpdk.org>,
 "Jerin Jacob" <jerinj@marvell.com>,
 "Kiran Kumar K" <kirankumark@marvell.com>,
 "Nithin Dabilpuram" <ndabilpuram@marvell.com>,
 "Zhirun Yan" <yanzhirun_163@163.com>
X-BeenThere: dev@dpdk.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: DPDK patches and discussions <dev.dpdk.org>
List-Archive: <http://mails.dpdk.org/archives/dev/>
List-Post: <mailto:dev@dpdk.org>
List-Help: <mailto:dev-request@dpdk.org?subject=help>
List-Subscribe: <https://mails.dpdk.org/listinfo/dev>,
 <mailto:dev-request@dpdk.org?subject=subscribe>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Robin Jarry [mailto:rjarry@redhat.com]
> Sent: Tuesday, 15 December 2026 11.44
>=20
> rte_node_enqueue_next() enqueues objects one by one with
> rte_node_enqueue_x1(), which touches the next node for every object.
> Track runs of consecutive objects going to the same edge and enqueue
> each run with rte_node_enqueue() instead.
>=20
> When all objects go to the same edge and form the node's whole stream
> (objs =3D=3D node->objs and nb_objs =3D=3D node->idx), move the stream =
with
> rte_node_next_stream_move(), which swaps pointers instead of copying.
> Any other input, including part of the stream, is copied.
>=20
> Signed-off-by: Robin Jarry <rjarry@redhat.com>
> ---


> @@ -503,10 +503,25 @@ static inline void
>  rte_node_enqueue_next(struct rte_graph *graph, struct rte_node *node,
>  		      rte_edge_t *nexts, void **objs, uint16_t nb_objs)
>  {
> +	uint16_t run_start =3D 0;
> +	rte_edge_t last;
>  	uint16_t i;
>=20
> -	for (i =3D 0; i < nb_objs; i++)
> -		rte_node_enqueue_x1(graph, node, nexts[i], objs[i]);
> +	if (nb_objs =3D=3D 0)
> +		return;
> +
> +	last =3D nexts[0];
> +	for (i =3D 1; i < nb_objs; i++) {
> +		if (nexts[i] !=3D last) {
> +			rte_node_enqueue(graph, node, last, &objs[run_start],
> i - run_start);
> +			run_start =3D i;
> +			last =3D nexts[i];
> +		}
> +	}
> +	if (run_start =3D=3D 0 && objs =3D=3D node->objs && nb_objs =3D=3D =
node->idx)
> +		rte_node_next_stream_move(graph, node, last);
> +	else
> +		rte_node_enqueue(graph, node, last, &objs[run_start],
> nb_objs - run_start);
>  }
>=20
>  /**
> --
> 2.56.1

I had thought about optimizing this function too.
This approach is great when consecutive runs of objects go to the same =
next node.

I also considered a different approach, where all objects destined to =
the same next node are processed in one burst.
This approach is designed for mixed traffic.

Conceptually like this:

rte_node_enqueue_next(struct rte_graph *graph, struct rte_node *node,
		rte_edge_t *nexts, void **objs, uint16_t nb_objs)
{
for (pos =3D 0; pos < nb_objs;) {
	edge =3D nexts[pos];
	dst =3D rte_node_next_stream_get(graph, node, edge, nb_objs - pos);
	dst_start =3D dst;
	*dst++ =3D objs[pos++];
	for (i =3D pos; i < nb_objs; i++) {
		if (nexts[i] =3D=3D edge) {
			*dst++ =3D objs[i];
			nexts[i] =3D EDGE_INVALID;
		}
	}
	rte_node_next_stream_put(graph, node, edge, dst - dst_start);
	while (pos < nb_objs && nexts[pos] =3D=3D EDGE_INVALID)
		pos++;
}
}

-Morten

