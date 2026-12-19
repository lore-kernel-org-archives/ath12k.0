Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF07606A333
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 18:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bG2aF2/3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrv8NLkX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jySYd1983Fh4unuPP6qWAK+EupyBiMmvBD69WeFOBxU=; b=bG2aF2/3+A2LHf
	Q0azj4Tzm+dZj3roD4fbeo6iuOwzD3F85a6mApR+dS58yTwjq2DxTGW9imtJbmmRUQ+CC9szcLmzD
	RxL3n2eiJ9ESwpNXHi/W7DTvrH5VbRTep1fiydL9fmVoCqFNl3kUDsHOQwfQkMNBxHkd6RauZqEJ5
	78/6t2X1FT9GGeUW4uT9eljYtVP0R5r7frHBB22MlLi1MByE8NqBHEdJqnM7IzVymPPnF4JxpuPcL
	P5N2kQo+jmol0ESmwqudiFD1PJbasOHZPco6mjmtVu3Wi6tIVp6kWfgbnuICLNCKk02IPz4xsHd9P
	lzsx7vZnpd+zuMTSo4Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeyzH-00000005Dlh-2Cii;
	Sat, 19 Dec 2026 18:16:55 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeyzG-00000005DlU-2lir;
	Sat, 19 Dec 2026 18:16:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C69FE60D3A;
	Sat, 19 Dec 2026 18:16:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D568D1F000D9;
	Sat, 19 Dec 2026 18:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797704213;
	bh=jySYd1983Fh4unuPP6qWAK+EupyBiMmvBD69WeFOBxU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nrv8NLkXyzjNSuTxwfyoTlzHc9LtuHQG+Z1piuSt4GGn8wWZWemlSbN+er86Z5i0z
	 ezPPU1kg0X4YyJXuXLr0cdx4cRw03Sj4LBHyKabNfZO0hvql4JQURDMqI2ZWM77jjY
	 RxXwfXiSlm0JOQji9nOCZqzwLaPtMDFZvbEwWmmoix6IeVs3TejwcNtntfN7fnSh2J
	 yaENcLRgpx1iOBqTHsOn+xa390Wmvg1bhXydHHzlPkGpIEvhEVkQQXxC6zt1AfPV1d
	 6D+bkNLcgmbiYtBJFq2LDcN6uvHEMCJ90kWbVqqF50WisPqqKNaP+6C/YtaVsjD+dF
	 WEoE2XGw7psFg==
Date: Sat, 19 Dec 2026 10:16:52 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Manivannan Sadhasivam via B4 Relay
 <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Cc: manivannan.sadhasivam@oss.qualcomm.com, Manivannan Sadhasivam
 <mani@kernel.org>, "David S. Miller" <davem@davemloft.net>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jeff Johnson
 <jjohnson@kernel.org>, Eric Dumazet <edumazet@kernel.org>,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath11k@lists.infradead.org, ath12k@lists.infradead.org, Bjorn Andersson
 <andersson@kernel.org>, Chris Lew <christopher.lew@oss.qualcomm.com>,
 Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>, Raj Kumar Bhagat
 <raj.bhagat@oss.qualcomm.com>, Juha-Matti Tilli <juha-matti.tilli@iki.fi>,
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, Jeff Johnson
 <jeff.johnson@oss.qualcomm.com>, Daizhuang Bai
 <daizhuang.bai@oss.qualcomm.com>
Subject: Re: [PATCH net-next v7 0/4] net: qrtr: Add support for using
 identical MHI endpoint devices
Message-ID: <20261219101652.525a28cc@kernel.org>
In-Reply-To: <20261216-qrtr-multi-ep-v7-0-b7634376bfe6@oss.qualcomm.com>
References: <20261216-qrtr-multi-ep-v7-0-b7634376bfe6@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 10:03:05 +0100 Manivannan Sadhasivam via B4 Relay
wrote:
> Merge Strategy
> ==============
> 
> Since both QRTR and ath drivers are falling under the networking tree, the whole
> series can be merged through netdev tree.


Doesn't apply, unfortunately, the ath12k patches need a rebase.

