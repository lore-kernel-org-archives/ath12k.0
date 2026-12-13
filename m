Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7CD606A681
	for <ath12k@archiver.kernel.org>; Sun, 13 Dec 2026 22:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oJ1eMYoE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXwJGVv/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jw7vd1MGstapXjp84SdewMBYOPWmXck9HsxSAcCCfAc=; b=oJ1eMYoEs4crhHw+/tGBh86MGY
	6W93lkKxak0BuV9bpf0eZHJUbBD5YjsE/Qo05+wyQVxVMdCvjjBaa5U0roXsvkOshSD5UChYqhGrJ
	Bj60RuonRxHGHipmqXE5tQnre+jpRaqhme9aEt+0uqCBc3RN1JqoSvGnH9/DMa+ukA09+OwdOBVRh
	tRU7YG2ynqIbaOgKpdEdSqJYiwv9sKH4JpcepayeJheHaLSGXUDrqRqPISdZYx0WQp35xGUoF8aSF
	VI2qgETsOfVCLqxPISbGS6ArTqYXjGY14qI3Ug5rtt5NPNWMvfheJds3LeGnY5HHoTxyUbw1JF3NV
	wp2gsEnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcs3d-00000005o8s-0pMm;
	Sun, 13 Dec 2026 22:28:41 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcs3a-00000005o8I-1KDc
	for ath12k@lists.infradead.org;
	Sun, 13 Dec 2026 22:28:39 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4a9be758734so1361270f8f.1
        for <ath12k@lists.infradead.org>; Sun, 13 Dec 2026 14:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797200916; x=1797805716; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jw7vd1MGstapXjp84SdewMBYOPWmXck9HsxSAcCCfAc=;
        b=QXwJGVv/cimfy+TOqCINGTKUxhOCXOxPy2bs87cas5Fxcfi6zL5vj7evegDOogSg9W
         s9GShsPJ5HXxoUIK83sVKlJ9dNi5McXVo/xnjcSPb/rT2pUFQhg+AHxM4uSviwxJOcYs
         m5WCAgppp6yHXBf1sWNO485OYGa+mtM/nbTuv+oQWYxurwJZ2AUH/oj1P1KCSdxxcrhX
         PEYir8FIrkTXSK5BJiqf1HuzHsyjixJKTXz8PpznAQP+gav/tYNGbBIZMEN5dg2QfV9U
         WgpZeenDhFDETX6/7cBid+wihXAgYaegTI69Ko6Bxx9ASN00P9VQLTJS+xUHw8wa60NX
         9Mcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200916; x=1797805716;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jw7vd1MGstapXjp84SdewMBYOPWmXck9HsxSAcCCfAc=;
        b=nzeU0nKMwQgljLbnb1bHRQi1QoQxB4jkmYMssXYw+2aiPolY+V3ZdSQ0tWF3fUqRWV
         mLshbhRYglszV6Y8+JTN+K9WSOEuJTWwPiHfZVUrNBf596vpCsxLEs6RxglHfqANfbxw
         sOEbKA4yjhMxmJRpGY33eE8jiKwFVjmF/R3iaZHdXpF86aUuAkS+9nJtx+xZ9iEA9gqi
         gKuza7/CTAuD8Fg7d/goL7MtMMrdxjS5AqvLfNtHFKkDe4IE6Fl6COsBaAw4nnt95viz
         3JI7Arxx9a4ORXiR4UHurXgq5bae4hnJoFcdgLPQGDvWylZerH4zW6cZsYefHkvCb5vv
         SWRw==
X-Forwarded-Encrypted: i=1; AL+hErEGCwCFNrxXuv1YvI8Q0bOSUZbJaPA/lM5FgKelY0Vthi/QJJ4Kt81tPZMWyn24sDN8yrD+BdE=@lists.infradead.org
X-Gm-Message-State: AB4q+uFZejNtVX4iSQllvb3gfjgzu4YOG1MbJvi5Fx5TMTaAvbBzCEmT
	wTgvSmaSzK0/Z4sbRi0hrFgeOmPf2xnmSESpG7n8GCLQ3uG2Vx7rmrmO
X-Gm-Gg: AZFdTZe8KRjSocOyds3hp/cr1vBvPtnFDBk/5kBtTvm7SVp49T0w5QWSRSDF9dnYdgS
	Z0zxRfkoNFeo+40mZe1MBCkfnF2HtB0AC4fhU9sXU7AIDXTBYv50FHiaZ4ZhkHtH8dU6t+Vxl84
	FPUAZNDlsNrqt3eoskDiW5yqZzG7MU9dAyyJqbpFuiaYOOHWCKRT91MYsCktbiycS+TFsvel5TB
	3u6rGCBl63KkpHosj2+cuCJD79Kdus84G005ceeZuO+0iv5DBhDA7Lwsa+5MQv+XKNXKS/fYivO
	pMYlpQnBt2MJoeY/gFVVfRd8aGrxogxSh6/3XPOZwXO/1n7ZtlWM40FMSVfdZ/67VDEzLf/vx5f
	+SraKAaUT78wK+mGomi4Aqs+GK4Ifzwxq6RQiXaz7aHU5HPf+k1dORc8E88IHRbn2XIDWbQ3xeH
	T/wVdv106bRuSMOmJSvc6WUosA4bTslQWI0YubwRkeBAsGnl17ZQTerjQLIGGiBK3bZWWC1BZp5
	/VbvD4FhMBG316J3EtEbLE0IGT0bzNuVtPpENkAmQR2jPu4BY0EjF5qTsX51U0MOlGpkzyAiP59
	D6VUV6IJ1bsldh9+5tDVSMu8nDCHGV/aIPkwOEduaTLOiW8pc9WBx2AelR6Z2wngPUQAiIq9LeP
	a1SoDzFkFu6wXHY1Y
X-Received: by 2002:a5d:5849:0:b0:48d:f95e:6e8 with SMTP id ffacd0b85a97d-4e4e35ef97amr9000996f8f.1.1797200916071;
        Sun, 13 Dec 2026 14:28:36 -0800 (PST)
Received: from ?IPv6:2001:8a0:c4c6:f00:de41:3df6:1bb3:e360? ([2001:8a0:c4c6:f00:de41:3df6:1bb3:e360])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d2612easm6211602f8f.49.2026.12.13.14.28.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:28:34 -0800 (PST)
Message-ID: <873ae2c63f046c46162ac24d91535c88587e0933.camel@gmail.com>
Subject: Re: [PATCH ath-current v2] wifi: ath12k: report TX status for
 broadcast and multicast frames
From: Vitor Soares <ivitro@gmail.com>
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>, Jeff Johnson
	 <jjohnson@kernel.org>
Cc: Vitor Soares <vitor.soares@toradex.com>, linux-wireless@vger.kernel.org,
 	ath12k@lists.infradead.org, Nithyanantham Paramasivam	
 <nithyanantham.paramasivam@oss.qualcomm.com>, Vasanthakumar Thiagarajan	
 <vasanthakumar.thiagarajan@oss.qualcomm.com>, Rameshkumar Sundaram	
 <rameshkumar.sundaram@oss.qualcomm.com>, stable@vger.kernel.org
Date: Sun, 13 Dec 2026 22:28:31 +0000
In-Reply-To: <2ee1c53e-2c67-4010-8c0f-d0cd675001d6@oss.qualcomm.com>
References: <20261126175323.2390231-2-ivitro@gmail.com>
	 <2ee1c53e-2c67-4010-8c0f-d0cd675001d6@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_142838_373476_83F57565 
X-CRM114-Status: GOOD (  19.29  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jeff,

On Fri, 2026-12-11 at 17:29 -0800, Jeff Johnson wrote:
> On 11/26/2026 9:53 AM, Vitor Soares wrote:
> > From: Vitor Soares <vitor.soares@toradex.com>
> >=20
> > In AP mode, once a station is associated, broadcast and multicast frame=
s
> > sent by the AP log:
> >=20
> >   ath12k_wifi7_pci 0003:01:00.0: dp_tx: failed to find the peer with pe=
er_id 2
> >=20
> > These frames complete against the AP's own peer. That peer has no
> > station, and since commit 981050b918fc ("wifi: ath12k: Fix TX status
> > reporting to mac80211 when offload is enabled") a missing station is
> > treated as a missing peer: the frame is dropped and an error is logged.
> > Before that commit, the TX status of these frames was reported without =
a
> > station.
> >=20
> > Report the TX status without a station when the peer has none, and add
> > rate information only when a station is present. Only drop the frame
> > when the peer is not found.
> >=20
> > Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0=
_SILICONZ_UPSTREAM-3
> >=20
> > Fixes: 981050b918fc ("wifi: ath12k: Fix TX status reporting to mac80211=
 when offload is enabled")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
> > ---
> > Changes in v2:
> > - Keep ath12k_err() for the peer-not-found case (Rameshkumar)
> > - Link to v1: https://lore.kernel.org/all/20261116230250.369383-2-ivitr=
o@gmail.com/
> >=20
> > This conflicts with c752394249f8 ("wifi: ath12k: store station pointer
> > only in dp_peer") in ath-next; the resolution uses
> > ath12k_dp_link_peer_get_sta(peer) in place of peer->sta.
>=20
> Since we are late in the 7.4 release cycle (-rc7 coming this weekend) I'm
> taking this through ath-next so it should land in the 7.5 merge window.
>=20
> Please check my conflict resolution:
> https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=3Dp=
ending&id=3D7bad7f258eaae4a5b27f30bff3932941dacf38be
>=20
> The stable team should be able to leverage the original patch when
> backporting.
>=20
>=20

Looks good to me, thanks. It matches the resolution I had in mind.


Best regards,
Vitor Soares

