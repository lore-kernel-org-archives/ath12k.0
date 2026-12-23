Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7C3606A336
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 05:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B7/O7Tph;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=di/RciW2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1FvwEAoRhvtHMElUHZkckWuq8tWsLwcoHSaZifaRQcc=; b=B7/O7TphSEP4CFt3Upw4NvWs2z
	yTEbDi4CiWeDQt+1Ml+Vej5x7b2wxVjv0gpExgiXkGo5UbGNisDiYFgDRb309T7NwK3mJZ0vsNA0i
	1/RZQM5s6HXb4HiVgmMZWRcyfbC5k6HnuW7t26+4VPSsfdYLf2fkPAgmcsRcFpO+stBDMfshpnxmx
	AYLYfjTrmMsrXEJ6ZY4QtjVYBIbEDrpvybFNX9aSlKkke2g/sOoMHznvUrkwiTGmFLEIbDREsMa6Q
	gP1HWbGmGvNF8YX8vs6lspIEcADFhyBDr5AHB1p6aFlMkdlmck0ZyJGZHimbbwwfoLt3MQGJHykZl
	W8gkulew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEgE-0000000CQsC-1rjQ;
	Wed, 23 Dec 2026 05:14:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEgC-0000000CQrz-2ISf;
	Wed, 23 Dec 2026 05:14:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C9D45600E7;
	Wed, 23 Dec 2026 05:14:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2A21F000D9;
	Wed, 23 Dec 2026 05:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798002862;
	bh=1FvwEAoRhvtHMElUHZkckWuq8tWsLwcoHSaZifaRQcc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=di/RciW2V7fYvNcFweNgp3UA0Rm7Zoj3DSl0CaKbJBdJ6qbNoXjnIZHH+JmUlnWaT
	 GgwqihlI8qCQ3q3+evyQ6wwhsCrXELaauv0TMm91QFCT3HN0Ulg/GmUc8nCUFJLglT
	 vpuNHl1ZhC2LVkGbUvqBWWETPOY3lyHiv5IpGemmT5BA73/EI0ZP8Su9aTJmbDX5Y5
	 CPBPw45f48hgvXvQAwlmGM8dUSFcNo35zueWht/s8eVW53Kbyts/W4CKP7Xexs0HuV
	 OLC5RyLqlVHxH8m/zVJmn7K2wPnOQC//7qaodQMWiRpdKnEjNW5VZJvHOONqdZScYa
	 TXkgTKUn56Ymw==
Date: Wed, 23 Dec 2026 10:44:12 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Jeff Johnson <jjohnson@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
	linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, 
	Bjorn Andersson <andersson@kernel.org>, Chris Lew <christopher.lew@oss.qualcomm.com>, 
	Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>, Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>, 
	Juha-Matti Tilli <juha-matti.tilli@iki.fi>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>, Daizhuang Bai <daizhuang.bai@oss.qualcomm.com>
Subject: Re: [PATCH net-next v7 0/4] net: qrtr: Add support for using
 identical MHI endpoint devices
Message-ID: <aytYjt6_Xne9roLL@debian>
References: <20261216-qrtr-multi-ep-v7-0-b7634376bfe6@oss.qualcomm.com>
 <20261219101652.525a28cc@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261219101652.525a28cc@kernel.org>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 10:16:52AM -0800, Jakub Kicinski wrote:
> On Wed, 16 Dec 2026 10:03:05 +0100 Manivannan Sadhasivam via B4 Relay
> wrote:
> > Merge Strategy
> > ==============
> > 
> > Since both QRTR and ath drivers are falling under the networking tree, the whole
> > series can be merged through netdev tree.
> 
> 
> Doesn't apply, unfortunately, the ath12k patches need a rebase.

Okay. I'll send the next version once -rc1 is released.

- Mani

-- 
மணிவண்ணன் சதாசிவம்

