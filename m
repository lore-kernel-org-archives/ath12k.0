Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52238606A31A
	for <ath12k@archiver.kernel.org>; Fri, 11 Dec 2026 17:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nSPtzmo0;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=l8Y+HPEn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Dr31f+ESU78r4L+KSWBHKJEU0krc/9u/Z37o4ZHFkzg=; b=nSPtzmo0pYfIiMKinWnlX/GMRF
	2Ygy0tBy1KDMebnQn5hQbxGlQJ4/+7AzyIyzm672ThlNovUErpYBVF8xkyuXSitIgJmATWbqHjPJH
	RtM/8ZDcPCL/R5OZIZWiG67lHx0UrBJqQWQCEhOXUrz5k6iJg9RPqqPKMGfj2+L9dxQEFqPE0Apan
	S1haTm8/xThVslq7pbA1G0SpGT2GUnhENAwP+kznA5f8uX6gEJfYKDF+9s6L8AFqwlJKrC8q81bYd
	zr2STS8Lxnsww540VPo5/nc8LIIQL65wTgecFP2Mrv6hbtL7DrAPm/0fNgdgXOMmTMsl/QHeFtHTM
	6J28J35w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4nt-00000001Yxu-489z;
	Fri, 11 Dec 2026 17:53:09 +0000
Received: from mail-106119.protonmail.ch ([79.135.106.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4nq-00000001Ywq-2sts
	for ath12k@lists.infradead.org;
	Fri, 11 Dec 2026 17:53:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797011573; x=1797270773;
	bh=Dr31f+ESU78r4L+KSWBHKJEU0krc/9u/Z37o4ZHFkzg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=l8Y+HPEnA8XP4xK3UVX6NcW3G44qnZn+LdIeWQwCLL5k5iYRuSjFENqG48rB3W6Ue
	 MgSDC3HGsTpGK9J0wg0ABHBNxyyfosGy2D4uj/NFAfhyOUbRf4pQ55EKb+qz0fTnJu
	 qPNpCsLMLOr1PfnI4946K5l1xF53POh4rwSJDOUXMZY47VfMJQa53a19bdSZid8zz1
	 y3t/tTOzGVkcqxH5QDTUzDwxdCWFsubmLOePRz4MdURT9fq6blewtDHTYiBl18+6Sf
	 mb0x+6XE5AZ0r34+915bZ4d4BNZxhmyXDSV34wFoIVA94NzjAR+Wg/bxHsJpWKME4x
	 lj2Ob8vHsiULA==
Date: Fri, 11 Dec 2026 17:52:49 +0000
To: "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>
From: =?utf-8?Q?Fran=C3=A7ois_Bouchet?= <fbouchet@pm.me>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
Subject: ath12k: WCN785x stalls ("time out while waiting for fw stats done") after AP channel switch, blocking rtnl_lock users
Message-ID: <YaMqv8hcdyG7wvXzU0PvKiXimfTGLYy62IQGU9pCD7uQsFpYjTa7IB7IlpCKdxIHQRxxW3rZJxLrqLebsvGElVbjxdolQzxeO4YBq0vBbD4=@pm.me>
Feedback-ID: 68165238:user:proton
X-Pm-Message-ID: 1beb9583fdc878bd983239d77188caf8c9d79a2f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_095306_882926_386F519D 
X-CRM114-Status: UNSURE (   5.13  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.7 (-)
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,LOCALPART_IN_SUBJECT,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I'd like to report a reproducible stall with ath12k, triggered when the AP =
performs a channel switch (CSA). It reproduces with current firmware from l=
inux-firmware.git.

Setup:
- Card: Qualcomm WCN785x Wi-Fi 7 320MHz 2x2 [FastConnect 7800] [17cb:1107] =
(rev 01)
  chip_id 0x2 chip_family 0x4 board_id 0xff soc_id 0x40170200
- Kernel: 7.0.0-44-generic (Ubuntu / Linux Mint distribution kernel)
- Firmware: first seen with WLAN.HMT.1.0.c5-00481 (2023-12-06, Ubuntu linux=
-firmware 20240318); still reproduces with WLAN.HMT.1.1.c7-00108 (fw_versio=
n 0x1103006c, 2026-03-06) from linux-firmware.git
- AP: Freebox Ultra (Wi-Fi 7), two 5 GHz radios at 160 MHz with DFS enabled=
 (36-64 and 100-128 blocks), MLO disabled

What happens:
Whenever the AP moves the client to 5660 MHz / 40 MHz (channel 132, presuma=
bly after a radar detection), from either 5 GHz radio, the driver starts lo=
gging "time out while waiting for fw stats done" every 3 seconds and never =
recovers. NetworkManager ends up in D state and the desktop shell blocks in=
 rtnl_lock, so the whole GUI becomes nearly unusable. Disconnecting and rec=
onnecting does not help; only reloading ath12k_wifi7 restores normal operat=
ion.

Four occurrences, each with the first timeout 4-5 s after the CSA:

Old firmware (WLAN.HMT.1.0.c5-00481), AP on 5320 MHz / 160 MHz:
  Nov 15 17:45:54 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH=
 freq=3D5660 ht_enabled=3D1 ch_offset=3D1 ch_width=3D40 MHz cf1=3D5670 cf2=
=3D0
  Nov 15 17:45:58 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while wai=
ting for fw stats done
  Dec 10 23:06:52 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH=
 freq=3D5660 (same parameters)
  Dec 10 23:06:57 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while wai=
ting for fw stats done
  Dec 11 11:30:17 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH=
 freq=3D5660 (same parameters)
  Dec 11 11:30:22 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while wai=
ting for fw stats done

New firmware (WLAN.HMT.1.1.c7-00108), AP on 5640 MHz:
  Dec 11 17:45:11 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH=
 freq=3D5660 ht_enabled=3D1 ch_offset=3D1 ch_width=3D40 MHz cf1=3D5670 cf2=
=3D0
  Dec 11 17:45:15 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while wai=
ting for fw stats done

Tasks in D state while stalled (ps -eLo stat,pid,tid,wchan:32,comm):

  Dsl   1409   1409  -          NetworkManager
  Dl    2622   2622  rtnl_lock  cinnamon
  D    44413  44413  -          kworker/u64:5+events_unbound

This may be related to the series "wifi: ath12k: harden stats/rate handling=
 for WCN785x stability" (Feb 2026), which shortens the VDEV_STAT wait. In m=
y case, though, the firmware seems to stop answering stats requests entirel=
y after the CSA, so a shorter timeout would reduce the impact rather than a=
ddress the cause.

Workaround currently in use: staying on 6 GHz (no DFS).

I'm happy to test patches or collect more logs (e.g. with an ath12k debug_m=
ask).

Thanks,
Fran=C3=A7ois Bouchet

