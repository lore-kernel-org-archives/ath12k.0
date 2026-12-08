Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F2B606A31D
	for <ath12k@archiver.kernel.org>; Tue,  8 Dec 2026 09:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jtLdx6U0;
	dkim=pass (2048-bit key, unprotected) header.d=honcharov.dev header.i=@honcharov.dev header.a=rsa-sha256 header.s=protonmail header.b=Dugdyjrf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pPUloJxm6n2uNi6DVhtVbzOLtnnZ4BS0sBr6tzBcFXk=; b=jtLdx6U02zYSdJ/fvt+d/h4Avb
	rp20FsjYoRmD4qOeM0mccEHMYFDlAwejzp2VZl7UlmQnhze46PDIFZhg3xWRmXf1OJpZVW1Tf2HEm
	lBGBdLu08Rh+uLz6rgxAqz1C4/WvBsOtX46ixapllif9XuCY4VixtiFVfF8esbo6/klDSbFM9YbIt
	kuwbHLAnuaWuFXxjo5jjdmp14X2lX+fBuhu5fy70Q0tawR9L5VawigxkDcSA6HEkbO9dv8VYREb3K
	68jEx5u2cDgdEXRvNCycD8v3hhnQgbWM05TGEqLaWRmBVKZv9DkOvul6HcCcsT8WWQYfxknRbqv/S
	RyCcdHkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarEy-00000008aHm-1Gm2;
	Tue, 08 Dec 2026 09:12:04 +0000
Received: from mail-4323.protonmail.ch ([185.70.43.23])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarEv-00000008aHS-1zkd
	for ath12k@lists.infradead.org;
	Tue, 08 Dec 2026 09:12:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=honcharov.dev;
	s=protonmail; t=1796721114; x=1796980314;
	bh=pPUloJxm6n2uNi6DVhtVbzOLtnnZ4BS0sBr6tzBcFXk=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=DugdyjrfRkyMeXfiCnrpwFK5uQlCjn0Lle15GxG6RG/nrkZPVOKFQPB7PBV/Qqe1I
	 IAwCRForkZWQmCUNiMAKYpAbZTb0ndtf47CdQnrcZj0ux3+8LZRe0yzRBMeVZ/GUGn
	 neIY6Pv/xXb7HobOxBYXSVzSeCCqy/RoDjq84FJS2rdA93XAHDenmtxeT/ipOfi+LY
	 c7GTaTAYAgBZxKdoP5ePRdFOkRoT1GwzZ72rqSciyZc1B4kC7NZmwgZw3dSenLwvac
	 T8Cm8Uy5XV6J9pTsSTt53rrR1pXkBaekapES4z/JeARZR4/wW/H3ttev9GPlw2rQNO
	 kmD5oCTrHJ3MA==
Date: Tue, 08 Dec 2026 09:11:50 +0000
To: "uriah@uriah.dev" <uriah@uriah.dev>
From: Max Honcharov <max@honcharov.dev>
Cc: "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>, "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>, "jjohnson@kernel.org" <jjohnson@kernel.org>, "baochen.qiang@oss.qualcomm.com" <baochen.qiang@oss.qualcomm.com>
Subject: Re: [PATCH v2] wifi: ath12k: restore country code during resume
Message-ID: <lkyW9pbFNIaU1F2vm1NipCoffJCNe6-3XWPsVdAIMpZIOinBpbK4W4kYU31_feNHZyrpPOU7jad1kSy31QXLr8BNkh9pZl9RlAfpFQDRksI=@honcharov.dev>
Feedback-ID: 225888959:user:proton
X-Pm-Message-ID: 6aa0128d73407176094d9e091bb9c625ab5e1f69
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_011202_146876_C845C68E 
X-CRM114-Status: UNSURE (   8.03  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Uriah,

This is a reply to your mail with the scan_priority patch:
https://lore.kernel.org/ath12k/CANZnm+4zJA7WHgkOXF=3Dxgde4PXPvVE5LaEHnt6qNs=
vbiQM6-=3Dg@mail.gmail.com/

I am not the Max from the earlier mail in this thread. I have the same
problem on a different laptop. Thank you for the scan_priority patch.
I tested it on an x86 laptop and it fixes the delay here too.

Hardware: Lenovo ThinkPad T14s Gen 6 (AMD Ryzen AI 7 PRO 360),
WCN7850 hw2.0 PCI (17cb:1107), wpa_supplicant 2.12.1,
NetworkManager 1.58.1.
Kernel: Fedora 7.3.7-300.fc45 and 7.3.8-300.fc45. I rebuilt ath12k from
the v7.3.7 and v7.3.8 sources with only your one-line change.

To separate the driver delay from the full scan of wpa_supplicant, a
small helper aborts the first full scan after resume and requests a scan
of one frequency (5180 MHz) through the wpa_supplicant D-Bus interface.

Duration of that one-frequency scan after s2idle resume:

  stock ath12k:    7.4 s
  patched ath12k:  0.26 s

Time from "PM: suspend exit" to NetworkManager CONNECTED_GLOBAL:

  stock ath12k, full scan:             16.2 s
  stock ath12k, one-frequency scan:     8.1 s
  patched ath12k, one-frequency scan:   1.06 s

With the patch, resume from hibernation takes 0.99 s and a cold boot
takes 1.16 s from "interface available" to CONNECTED_GLOBAL. Each number
is one measurement.

Tested-by: Max Honcharov <max@honcharov.dev>
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SIL=
ICONZ_UPSTREAM-3

The patch is an attachment in a reply to a different thread, so
patchwork and the maintainers probably do not see it. Could you send it
as a separate [PATCH] mail with git send-email to the ath12k list, with
Jeff Johnson in Cc? If you do not have time for that, I can resend it
with your authorship and Signed-off-by, and add mine below.

Best regards,
Max

