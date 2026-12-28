Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE349606A682
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 21:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gtamg/NY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=u+OVZjy2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gp1+prwHkeqyVIuXsw7jPxCuu0pp5tZeGR69cBouINU=; b=Gtamg/NYNRnbkeEuPrUxdpkkFF
	hSWoeHyx1Sx/mzhVyrOryz7FNVvKMPX3K9f8KoEISsRrVObFpfG6NMYt5hilGV59H1gbc0ciEGdj8
	2xIGghKJMaH/l7TDdiZiiWNTyR9xeDwAr4kAC1wAFRDUWqnG0axJHdDUAWJAR6/LyILukLsWZDMzi
	tHZlu4m00zm/NaLyFX1Kha8Fct43MDQ+2ehEqUsaKAKd9CmWJLSgDyzB4I7bX5p0ky8/EGLuZTs2p
	XJWKXmqfiSSGBmhAOh9ttsrHhujXP6+VUuP6KUN0fcd+2a/Y7lYSalZ7HcZ+fnkUQIRKBt7CIsUcX
	DbHnBOEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIEm-00000002uGA-2mzX;
	Mon, 28 Dec 2026 21:26:36 +0000
Received: from s3.sipsolutions.net ([2a01:4f8:242:246e::2] helo=sipsolutions.net)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiIEj-00000002uFW-2Eox;
	Mon, 28 Dec 2026 21:26:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=Gp1+prwHkeqyVIuXsw7jPxCuu0pp5tZeGR69cBouINU=;
	t=1798493193; x=1799702793; b=u+OVZjy2EMzBzwfmutB3ifpsHz+RF35TuD0Ia50aqY7eTXN
	adgBFhVP+A5aU1s3K8TqydP/JVBLNF6V1Y45I5aklz1h5Fs1bBDmi2aNmDRwJ4iOrqGLyR8zKkdnO
	IfpeAm+F7mrMyeK3txTdnINzB+joAkoChyQjnDKZPEUbp0N9+/1iNKdqAMMjT3iLsZkXAWh2pMC3L
	7+gXFp7tYL5Vv36CDr6AV/c/hPl8E1olbK5QON7AU+GO1mtJ8UJhRN+7Srv9Fm+ovCyn7+XYiky/R
	+sCptKXcqYRe9a26zn/B0H9dukdLQ4iw6ItDXapBYGkg4g1AdAYTLY4XWxN88V6A==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiIEd-0000000F8Le-0mV0;
	Mon, 28 Dec 2026 22:26:27 +0100
Message-ID: <4dcf1337457cf17a3327213e320bad5bc3b0f628.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 3/6] wifi: mac80211: need the band only
 for a legacy rate in the AQL estimate
From: Johannes Berg <johannes@sipsolutions.net>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: linux-wireless@vger.kernel.org, Jeff Johnson <jjohnson@kernel.org>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, Lorenzo Bianconi
 <lorenzo.bianconi@oss.qualcomm.com>,  Felix Fietkau	 <nbd@nbd.name>, Toke
 =?ISO-8859-1?Q?H=F8iland-J=F8rgensen?= <toke@toke.dk>,  Toke
 =?ISO-8859-1?Q?H=F8iland-J=F8rgensen?=	 <toke@redhat.com>,
 ath11k@lists.infradead.org, ath12k@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 22:26:26 +0100
In-Reply-To: <20261222221535.3685834-4-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
	 <20261222221535.3685834-4-julius@bairaktaris.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-malware-bazaar: not-scanned
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_132633_570150_0F6E7CEF 
X-CRM114-Status: GOOD (  13.18  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-22 at 23:15 +0100, Julius Bairaktaris wrote:
>=20
> +static bool ieee80211_fill_legacy_rate(struct ieee80211_hw *hw,
> +				       struct ieee80211_rx_status *stat,
> +				       u8 band, u16 bitrate)
>  {
>  	struct ieee80211_supported_band *sband =3D hw->wiphy->bands[band];
>  	int i;
> =20
> -	if (!ri || !sband)
> -	    return false;
> +	if (!sband)
> +		return false;
> +
> +	for (i =3D 0; i < sband->n_bitrates; i++) {
> +		if (bitrate !=3D sband->bitrates[i].bitrate)
> +			continue;
> +
> +		stat->band =3D band;
> +		stat->rate_idx =3D i;
> +		return true;
> +	}
> +
> +	return false;
> +}
> +
> +static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
> +				     struct ieee80211_rx_status *stat, u8 band,
> +				     struct rate_info *ri)
> +{
> +	if (!ri)
> +		return false;
> =20
>  	/*
>  	 * ieee80211_get_rate_duration() only handles these widths. Drivers
> @@ -678,13 +697,16 @@ static bool ieee80211_fill_rate_info(struct ieee802=
11_hw *hw,
>  	if (stat->encoding !=3D RX_ENC_LEGACY)
>  		return true;
> =20
> -	stat->rate_idx =3D 0;
> -	for (i =3D 0; i < sband->n_bitrates; i++) {
> -		if (ri->legacy !=3D sband->bitrates[i].bitrate)
> +	if (band < NUM_NL80211_BANDS)
> +		return ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy);
> +
> +	/* every band that has the bitrate gives the same duration */
> +	for (band =3D 0; band < NUM_NL80211_BANDS; band++) {
> +		if (band =3D=3D NL80211_BAND_60GHZ || band =3D=3D NL80211_BAND_S1GHZ)
>  			continue;
> =20
> -		stat->rate_idx =3D i;
> -		return true;
> +		if (ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy))
> +			return true;
>  	}

That now fills stat->band with a random band that happens to match the
rate?!

This isn't even the first patch I see that tries to look up things this
way, I think that whole story needs some thinking, not just throwing an
LLM at generating code.

pw-bot: cr


