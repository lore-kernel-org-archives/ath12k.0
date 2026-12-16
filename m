Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6741F606A320
	for <ath12k@archiver.kernel.org>; Wed, 16 Dec 2026 08:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JeaHbVTW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+Xr8WvR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AmXARmeoYlMOPFsg9D7zm0yqpSiurAbD8FYyDiGZJDA=; b=JeaHbVTWZK4Oz6uIH82lwZWzTJ
	fbqx/872PhSsqGAw7AmmZgjjLt05+o3fCGdIrZDLuAlu9rhrZNCmcrdqeYt/TBFFPD3I3j7N3/n2D
	Yn5i258Gfdbm6u4fwnjq3EaFOLMXrjLYYcdfq8KNW/8DpwrjzpKAde77iy5fga6nHGq0NDmhCBbTf
	XVv93KOaah4KqqVrhK9MkisT+MY0yV0+U7UNbKTDtsqAPMc/VXs42rUOZc13d+DkiIoD00OAF/S3f
	EGySBKuvc8FBV2puzPzk6DIf43SuhfdT5Ai/uNB5Fsk7R/hSHM0h6NYRZCF2jxug1KhQR0zJMGedb
	7TrKW0lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkrD-0000000D2Jw-1MZ5;
	Wed, 16 Dec 2026 08:59:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkrB-0000000D2J1-0g3Y;
	Wed, 16 Dec 2026 08:59:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9D3F043B3F;
	Wed, 16 Dec 2026 08:59:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D10141F00936;
	Wed, 16 Dec 2026 08:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411568;
	bh=AmXARmeoYlMOPFsg9D7zm0yqpSiurAbD8FYyDiGZJDA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h+Xr8WvRBcAdxS+KbimjswfrRUI/6E79xEok97avUl4cp89+NciMcSDhNwP3Plwq/
	 jip5HTIC22oMIYSh/YGYpFgXtVHYXh+ZxC94BBEnj6r0WkY65hmG905uj7FB3jvZb6
	 u1/x4Pz+SA8jX9ApI7ZpwHblQqNPJ8OHjdUREIFgsnjqE8FcX790AKwM8wwYPR+QXw
	 dIBSG4QkOSZ3b0DFprAp22PXJzgUvmgumaXx0ioCpUPa5Rs49Jno/vBTb/f10lgrNc
	 bRLrgbNpHiwQ9gsoxZi28mZklY65kXCAAFzZaVRA+NIES+kvUG6Cxk1eZZs9shn5QX
	 y2dhLHNJXEfLQ==
Date: Wed, 16 Dec 2026 09:59:18 +0100
From: Manivannan Sadhasivam <mani@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, jjohnson@kernel.org, edumazet@kernel.org, 
	linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, 
	andersson@kernel.org, christopher.lew@oss.qualcomm.com, deepak.singh@oss.qualcomm.com, 
	raj.bhagat@oss.qualcomm.com, juha-matti.tilli@iki.fi, jeff.hugo@oss.qualcomm.com, 
	daizhuang.bai@oss.qualcomm.com, jeff.johnson@oss.qualcomm.com
Subject: Re: [PATCH net-next v6 1/4] net: qrtr: Allow the host QRTR to assign
 a unique node id
Message-ID: <q5gas4iq4sr6s7poprng7iidfsm7c6jofbfwhng5cm2prq4gvb@rbim3t7hfhxg>
References: <20261114-qrtr-multi-ep-v6-1-2eb9885659e2@oss.qualcomm.com>
 <179478985187.3136.15328141866524028119@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179478985187.3136.15328141866524028119@kernel.org>
X-BeenThere: ath12k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath12k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath12k/>
List-Post: <mailto:ath12k@lists.infradead.org>
List-Help: <mailto:ath12k-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/ath12k>,
 <mailto:ath12k-request@lists.infradead.org?subject=subscribe>
Sender: "ath12k" <ath12k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 12:44:11AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 3
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] A failed node-id insert now drops the packet, where the old
>   code still delivered it, and a dropped HELLO is never recovered.

Node id insertion can genuinely fail when there is a conflict. And when that
conflict happens, dropping the packet and further is the way to go until the
conflict gets resolved at the remote end. Continuing is not preferred.

> - [Medium] In AUTO mode, nid and ep_nid can end up different, which the
>   commit message says cannot happen, and the rewrite logic then…

Fixed in v7.

> - [Low] The TX path now uses node->ep_nid as the destination, but the
>   readiness guard still checks node->nid, so packets can go out…

Fixed in v7.

> - [Low] The new control-packet handling is keyed on the QRTR header type
>   (cb->type), but the consumer acts on the payload cmd field.

The driver was using 'cb->type' as a check in multiple places before this
series. So this concern is not new and can be fixed separately.

> - [Low] The struct qrtr_node kernel-doc describes @ep_nid as the
>   "endpoint's own node id as received", but qrtr_endpoint_post() latches…
> 

Fixed.

pw-bot: cr

- Mani

-- 
மணிவண்ணன் சதாசிவம்

