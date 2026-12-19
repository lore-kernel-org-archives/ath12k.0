Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD42F606A32F
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 12:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AT2m3sDp;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=ffLD7L7s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VMg8u37uNLhErhwNk12ns3JFcdZEQJ7uH7/XllhkcWY=; b=AT2m3sDptrqq1h
	kuqFLxH63Ssk1j3b89aDhLRlCxcWI6Q37zKHkUs71ApiJMLepv6gY3e6Z8RG2trvMC/b2tlbJy1kI
	uJQhbwjC9wfE9dCD+cWyYKrslGAiUlL8PwpCbC559LfO/xtwVDdkouAO73ZBhVoLMQeli9mH2uXQy
	hO46HUi1Jk3mRrmBxQgiipTQ7nbCxtPy6rSa9LJ1aXRmVJQQaarSjlXZcbima06dRFogaq8KBhjoi
	tqMwVa5+vb3a6aVl5QNbWYwpgeq9EOhJ4rLs+buKQlZM/1MPSr3JgHbLx42EQLU1w2/oinNvD7hXW
	My8w1dzahFUh3fY7EH5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeu0Y-00000004pvH-07oC;
	Sat, 19 Dec 2026 12:57:54 +0000
Received: from mail-106121.protonmail.ch ([79.135.106.121])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeu0V-00000004puF-0uMa
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 12:57:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797685063; x=1797944263;
	bh=VMg8u37uNLhErhwNk12ns3JFcdZEQJ7uH7/XllhkcWY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ffLD7L7sn+w18FQAYg7UrOW4gsSKOzvo1aLj6Nks62ZSCb0Q9J3Gp1VCOec9iqV+X
	 Ce8jADsUmNHNUaBuoKSYcuEV8VkCoFbWgzcCHvcLzfiS3C6YgzhKNgH5j6i5dv9IFe
	 vcN6w+ozWxnNwuaCi80iv4LvefHwPUEk54EdK9Rj5TWeNCIJaEMihNmZPOLvhO4DXI
	 rmK0k8HP3Xw6jrn4ubkWORyc2Y4vRVfkMuJljtb6B0IISxfkNCtoWqX42azFVFEDxR
	 +Obw9QSkO+KONrime8TpU1xnX+InnJDN5R0jISK+TrGZ0nbH2QaRvhE0nm/U7pMV+A
	 qW2jg7fA4CoIQ==
Date: Sat, 19 Dec 2026 12:57:36 +0000
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
From: =?utf-8?Q?Fran=C3=A7ois_Bouchet?= <fbouchet@pm.me>
Cc: "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: Re: ath12k: WCN785x stalls ("time out while waiting for fw stats done") after AP channel switch, blocking rtnl_lock users
Message-ID: <QYRvTW8nZHT9Mh1irW34oy8WITARE1Noo6UxkdheV4j5rkkpaKlM7-sNZv-GcJvkQVMPfC3cIqAC6RiyeBg8CbcqfH5hb4GlriztbZCVx6U=@pm.me>
In-Reply-To: <f4391d71-5b06-46cd-9312-3d475d8134ea@oss.qualcomm.com>
References: <YaMqv8hcdyG7wvXzU0PvKiXimfTGLYy62IQGU9pCD7uQsFpYjTa7IB7IlpCKdxIHQRxxW3rZJxLrqLebsvGElVbjxdolQzxeO4YBq0vBbD4=@pm.me> <f4391d71-5b06-46cd-9312-3d475d8134ea@oss.qualcomm.com>
Feedback-ID: 68165238:user:proton
X-Pm-Message-ID: bfc0d1059bb41de54ed7952590e81624a3cf582e
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_045751_484433_4FB10D58 
X-CRM114-Status: GOOD (  10.19  )
X-Spam-Score: -2.8 (--)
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

Thanks. Filed as bug 222450; testing the suggested patch on 7.0.0-44, waiti=
ng for a natural DFS channel switch to confirm



On Monday, December 14th, 2026 at 07:16, Baochen Qiang <baochen.qiang@oss.q=
ualcomm.com> wrote:

>=20
>=20
> On 12/12/2026 1:52 AM, Fran=C3=A7ois Bouchet wrote:
> > Hi,
> >
> > I'd like to report a reproducible stall with ath12k, triggered when the=
 AP performs a channel switch (CSA). It reproduces with current firmware fr=
om linux-firmware.git.
> >
> > Setup:
> > - Card: Qualcomm WCN785x Wi-Fi 7 320MHz 2x2 [FastConnect 7800] [17cb:11=
07] (rev 01)
> >   chip_id 0x2 chip_family 0x4 board_id 0xff soc_id 0x40170200
> > - Kernel: 7.0.0-44-generic (Ubuntu / Linux Mint distribution kernel)
> > - Firmware: first seen with WLAN.HMT.1.0.c5-00481 (2023-12-06, Ubuntu l=
inux-firmware 20240318); still reproduces with WLAN.HMT.1.1.c7-00108 (fw_ve=
rsion 0x1103006c, 2026-03-06) from linux-firmware.git
> > - AP: Freebox Ultra (Wi-Fi 7), two 5 GHz radios at 160 MHz with DFS ena=
bled (36-64 and 100-128 blocks), MLO disabled
> >
> > What happens:
> > Whenever the AP moves the client to 5660 MHz / 40 MHz (channel 132, pre=
sumably after a radar detection), from either 5 GHz radio, the driver start=
s logging "time out while waiting for fw stats done" every 3 seconds and ne=
ver recovers. NetworkManager ends up in D state and the desktop shell block=
s in rtnl_lock, so the whole GUI becomes nearly unusable. Disconnecting and=
 reconnecting does not help; only reloading ath12k_wifi7 restores normal op=
eration.
> >
> > Four occurrences, each with the first timeout 4-5 s after the CSA:
> >
> > Old firmware (WLAN.HMT.1.0.c5-00481), AP on 5320 MHz / 160 MHz:
> >   Nov 15 17:45:54 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SW=
ITCH freq=3D5660 ht_enabled=3D1 ch_offset=3D1 ch_width=3D40 MHz cf1=3D5670 =
cf2=3D0
> >   Nov 15 17:45:58 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while=
 waiting for fw stats done
> >   Dec 10 23:06:52 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SW=
ITCH freq=3D5660 (same parameters)
> >   Dec 10 23:06:57 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while=
 waiting for fw stats done
> >   Dec 11 11:30:17 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SW=
ITCH freq=3D5660 (same parameters)
> >   Dec 11 11:30:22 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while=
 waiting for fw stats done
> can you please try
>=20
> https://lore.kernel.org/all/20261020213505.31624-1-birk.skyum@pm.me/
> 

