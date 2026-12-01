Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FAE606A327
	for <ath12k@archiver.kernel.org>; Tue,  1 Dec 2026 02:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y2mQzaro;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFp8scBr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gt8gePihxxoHwY3Juc/PLrUs6XaJbZBdiaGF0mu83dc=; b=y2mQzarojG1YjJ0ExbpLvLAu+1
	WKUY5NL0As2xh0+wTr1WXAQWTgK/6awnP6w55WXcnXG/hJ1ozHyvKE+mIr5GGUDU1zsxdkAdrshyz
	WAaAD5x5KTnjWnSvW0EJ+JXZhpd4SPyVTmaJ5YQXKdGKlniz08fO5UIobLAZswyvvH/igk6IcUKen
	XtuiPNPlzLY0UrC/MLcjajhciZXxiJd8Zbr8r2pk4nRmRqjUFASRvWNIA5k40LOZFw7KkTijXIITU
	ilkEonX2LwKMg21fqy1fhPsZU6mS7f4U7uRyMjdDhhZEQVQr1q1HNC7q37tnVc+LSiK/0iNhQH0/r
	vnMx7+kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDz1-00000006N3L-2lwZ;
	Tue, 01 Dec 2026 02:52:43 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDyy-00000006N30-231U
	for ath12k@lists.infradead.org;
	Tue, 01 Dec 2026 02:52:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E515061D0B;
	Tue,  1 Dec 2026 02:52:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8311F00897;
	Tue,  1 Dec 2026 02:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796093559;
	bh=gt8gePihxxoHwY3Juc/PLrUs6XaJbZBdiaGF0mu83dc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NFp8scBrNJG7HbbgF5hYi5MLg6OKW90tdinCWauqqhDU7QhENZyJWNFTFx0f5Z5P3
	 5Wy+jujyHz5wl5798dyHQ5QFacbTJ9TB2g5RUuTqbZwxHeaYGVyLITDGxfPOB+FU1S
	 qCsaz/940O/NNbKLbq2H71DQD94RLF90gyv1FBDBVFHSUK6i37QKfF2nfYA5We1DNR
	 WtfLLKdBx27hf2efNtCSrNoYVNAw+qeN5Q2Jwh2Y/7RDN9I5SzkHP5mHFCKiZLHHuS
	 gHnQ41ydJH40W+eJ1GgNtXVewkxw32KHNMiQrTW1VXHhYg98SQ4LwicSSDb5rw6cGE
	 W+/qSeiDu24KA==
Date: Mon, 30 Nov 2026 20:52:37 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Vitor Soares <ivitro@gmail.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, ath12k@lists.infradead.org,
	Jeff Johnson <jjohnson@kernel.org>, linux-kernel@vger.kernel.org,
	Vitor Soares <vitor.soares@toradex.com>,
	linux-wireless@vger.kernel.org, devicetree@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Subject: Re: [PATCH 1/2] dt-bindings: wireless: ath12k: Make WCN7850 supplies
 optional
Message-ID: <179609355655.4014732.1808063728783682256.robh@kernel.org>
References: <20261117174154.549590-4-ivitro@gmail.com>
 <20261117174154.549590-5-ivitro@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117174154.549590-5-ivitro@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 17 Nov 2026 17:41:55 +0000, Vitor Soares wrote:
> From: Vitor Soares <vitor.soares@toradex.com>
> 
> The binding requires all nine WCN7850 power inputs. This matches designs
> where the chip is placed on the board and its rails come from the
> WCN7850 PMU described in DT.
> 
> WCN7850 is also used in modules, such as the Silex SX-PCEBE, where the
> PMU and its rails are on the module and powered from the slot. None of
> these supplies are connected to the host, so there is nothing to
> describe. The DT node is still needed to set qcom,calibration-variant.
> 
> When the binding was introduced, it was agreed that the supplies can
> be made optional for cases such as M.2 boards once the need arises [1].
> 
> Make the supplies optional. Keep requiring all of them once any is
> present, so designs using the PMU are validated as before.
> 
> Link: https://lore.kernel.org/all/87ikyenx5c.fsf@kernel.org/ [1]
> Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
> ---
>  .../bindings/net/wireless/qcom,ath12k.yaml    | 33 ++++++++++++++-----
>  1 file changed, 24 insertions(+), 9 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


