Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C94606A31F
	for <ath12k@archiver.kernel.org>; Fri,  1 Jan 2027 11:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pAumI0A4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=YqVFETGr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DGjvemDlq/v2zKJ2//y8AqBN8AS9PfFzouY1QTJNF8Y=; b=pAumI0A4wwpRgFa34pcG7LRcHw
	XY179UsatIbvCtZkbtUGkqmipFhaT0tQsfnmVAXea9QbTmVUjwjZVPkxbdnm1kYc6Ty+e77EclLIB
	38PBIidqLlsKXfA88RqZyS7ZnVyGjdjLTTZory6BGwWEui16gsQEAI0UbGPNulRdV1CsFOiEtk130
	vgIETV4UfO5xGfv19PWp5EWmtu2WHm7yOokdJNRbpPx2wFdRvAi74lyidoL/iDqcE4tC4FDz5iTxu
	kxhXugDYC8hZf4nwNGyVrgpZU4O64/n18399ze+thLh42FAsfOZB0AE8c4rVUoucVYm9goyvm2ICg
	a4o88KnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjaRC-000000017ex-1Lk1;
	Fri, 01 Jan 2027 11:04:46 +0000
Received: from s3.sipsolutions.net ([2a01:4f8:242:246e::2] helo=sipsolutions.net)
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjaR9-000000017eJ-2zAs;
	Fri, 01 Jan 2027 11:04:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=DGjvemDlq/v2zKJ2//y8AqBN8AS9PfFzouY1QTJNF8Y=;
	t=1798801483; x=1800011083; b=YqVFETGrftWuy+o9w5y688+v2vzPkEnm82Jli1GJkSS9pqe
	Vzi8/1fPn8LmFAsApGImhRty8ejzvy6Meh97ZVvfUD9tl0mVAV7egBUpU9f2R3CDLZBxt2UZqNvj3
	OevnYGDEXxdycY0jKLo3TSsH+heY7fZwWzDF8B/Hzm1MNlq5Slos0xV33cXMNMLNYCyEGSDfdam+q
	nVem5FxIw4mvZLcAjI1uxS/MxVOIpoBYA9FvrIbtGJPk5s9iJ85ze2aDMTY/n4SzQ6vTo5+7qZxIa
	47evK2K8aDSEn1SZH5yQN1h7OFAdSIJL2qHQm/FqRa2lDYEef4Dc4CAvYISO4qsA==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xjaR2-00000002qzL-3Dgr;
	Fri, 01 Jan 2027 12:04:36 +0100
Message-ID: <a807adc88adbfa6d6833b281a1ba429fa3558aff.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next] wifi: mac80211: restart the RX BA session
 on a repeated ADDBA request
From: Johannes Berg <johannes@sipsolutions.net>
To: Pablo MARTIN-GOMEZ <pmartin-gomez@freebox.fr>, Florian Maurer
	 <fmaurer@disroot.org>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
	ath11k@lists.infradead.org, ath12k@lists.infradead.org, Felix Fietkau	
 <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Remi Pommarel	
 <repk@triplefau.lt>, Manish Dharanenthiran	
 <manish.dharanenthiran@oss.qualcomm.com>, Hari Naraayana Desikan Kannan	
 <hnaraaya@qti.qualcomm.com>, Andreas Ufert <ath11k@domov.de>, Miri
 Korenblit	 <miriam.rachel.korenblit@intel.com>, Ilan Peer
 <ilan.peer@intel.com>
Date: Fri, 01 Jan 2027 12:04:35 +0100
In-Reply-To: <32d4e4ab-5d66-43a3-bae8-95d7e0f09538@freebox.fr> (sfid-20261231_181232_174392_085A4CD6)
References: <20261231115241.1862098-1-fmaurer@disroot.org>
	 <66e28f45523309dbfda4d9e127e250793a7b15b7.camel@sipsolutions.net>
	 <32d4e4ab-5d66-43a3-bae8-95d7e0f09538@freebox.fr>
	 (sfid-20261231_181232_174392_085A4CD6)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-malware-bazaar: not-scanned
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_030443_754806_FF809BD6 
X-CRM114-Status: GOOD (  20.56  )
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-31 at 18:12 +0100, Pablo MARTIN-GOMEZ wrote:
> On 31/12/2026 13:24, Johannes Berg wrote:
> > On Thu, 2026-12-31 at 11:52 +0000, Florian Maurer wrote:
> > > We therefore always stop the
> > > session and start a new one, as for a different token.
> >=20
> > I don't see how this is acceptable to the spec.
> >=20
> > pw-bot: rejected
> I agree that this statement per se is not compliant regarding the spec.
> But I'm not sure we agree on the why.
>=20
> The issue I have with the statement is that it's only compliant in case
> of success. In case of failure, an ADDBA request must be a no-op so the
> previous session must be kept in place; so if you fail to start a new
> session but you already stopped the old one and end up with no session
> at all, you are not compliant. So the way to do it would be create
> successfully the new session, have a infallible switch operation from
> the old session to the new one, and then stop the old one.
> Unfortunately, you will not achieve that by simply removing some lines
> of code.

I'm not sure what you're trying to say, I was referring to the change
here? And no, I don't think the spec says that in case of success you
have a _new_ session, quite the opposite, it's an _updated_ one.

Either way, I think it's entirely wrong to try to work around every peer
misbehaviour. Clearly the peer should disconnect and reconnect if it
can't actually restart cleanly with state intact. That's not even just
this patch.

This all seems similar to 13781efe819f ("ath10: set
'hw_restart_disconnect' for qca6174 hw3.2"). Clearly the right thing to
do is to fix the other side.

johannes

