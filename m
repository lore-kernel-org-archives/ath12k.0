Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57CA7606A31A
	for <ath12k@archiver.kernel.org>; Sat, 12 Dec 2026 21:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lduJsFpM;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=gjUp5py1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DyBR6pM83+MOhqJkzUdJLvB02sxW7G0UDc+a4vtpXPQ=; b=lduJsFpMzqTcsk3stR6mvO2wtC
	CmFDPEJilXC3mZQ1bkU7vdvFdv/EyBzwYlr6MOiTRtDoAIh9Fr5bN6DaCCPbPxDpLuNNOYvyxZk0h
	qI0pCbIzXRFatpWtd1zcpWjbIuIF/fPLswlviWhomkg74j9blM8ptYgoIPkSFpV9ioLlkLzQWKPJf
	gUNfInQL8eJ+fBZQpnEPSC/hS8YqBBzKflQMulq88dNSiIS0p19Eqeje7ihW4P0gCGZkjPO3o3zTb
	guI2/UsUji/UTzjW1emM0G6/OQ1GmbAeTc/z7KMuLYMvGJUzLIodFTrav+VS0CevrTeE09fVOPbUB
	JOUi4xOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcUCO-00000003dyP-3YaF;
	Sat, 12 Dec 2026 21:00:08 +0000
Received: from mail-106119.protonmail.ch ([79.135.106.119])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcUCM-00000003dxx-2FfD
	for ath12k@lists.infradead.org;
	Sat, 12 Dec 2026 21:00:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797109199; x=1797368399;
	bh=DyBR6pM83+MOhqJkzUdJLvB02sxW7G0UDc+a4vtpXPQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=gjUp5py1CVE11y9pAkHZ5RypFvS9oDbJybLpmKaVRa+Ntd82BfrYAOuqAHhrBQXfa
	 byp46JiApLpnkK42QSTqOi3FWi3Uo/ppcGF2fqHgTkzvIJnhLRlr86zCnCFngHLFs3
	 Oc7JapubRriV1FEB1Spe55hl497AJoA+vnHwMmZiqOvua2Gqrb9edglyoHaN82TQef
	 4opJn6qooGt0nrjfkX+xMjDzwjzpzvU28f6SouaKjgseo/ZzreU3V1hXr6Qb3Yz2HI
	 F/M+hYmiKc3yVzRuyInQhb/L3vAo9o0AF/EMSgWqLvdQBTHHu1bqH2tzqADuhBi6un
	 bpint3Z2ylIHA==
Date: Sat, 12 Dec 2026 20:59:55 +0000
To: ath12k@lists.infradead.org
From: Birk Skyum <birk.skyum@pm.me>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Subject: [BUG] wifi: ath12k: WCN7850 uplink stalls with MLO despite EHT-MCS15 masking
Message-ID: <179710919348.14285.14055689815248648869@pm.me>
Feedback-ID: 21326998:user:proton
X-Pm-Message-ID: 45f2d4c092a046391881ed5030a5c72ee044f924
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_130006_745616_4FF52ABD 
X-CRM114-Status: UNSURE (   3.90  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On an HP OmniBook Ultra 14 (arm64), simultaneous LAN transfers
reproduced a temporary uplink stall with WCN7850 hw2.0 PCI.
The AP was a Zyxel EE5301-00, SAE, 2457 MHz / 20 MHz plus
5180 MHz / 80 MHz. Station power saving was off.

Kernel 7.3.8-8-omarchy carries distribution patches, including
ath12k and cfg80211 changes. The driver source contains the EHT
MCS15 intersection from bug 222136. The AP advertises MCS15 on
both links and the local managed capabilities have those bits clear.
I have not verified the actual peer association command on the wire.

Firmware 0x1103006c
WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

The sequence was four concurrent 32 MiB downloads, then four 8 MiB
uploads, then two 256 MiB downloads alongside two 128 MiB uploads.
Both final downloads completed. Both final uploads timed out while
the station remained associated. No driver reset was needed.

In the ath12k_wmi_diag trace, please look around 19913.580 to
19918.615 seconds (monotonic). Ring 2 completions were stationary
for at least 4.834 seconds while another 126 packets were submitted.
Other rings completed nine packets. At 19918.615 the TQM aged
release counter rose by 231. The firmware status counters did not
change in that sample. We recorded 329 diagnostic events during
the stationary interval, with no reported trace buffer loss.

Can you check the selected uplink rate and PHY aborts, the selected
MLO link, and per-TID scheduler and block acknowledgement state in
this interval? In particular, is there evidence of MCS15 selection
despite capability masking, or is another condition blocking TX?

I have the binary trace.dat and synchronized host counters. Please
let me know how best to provide the trace privately for decoding.

Best regards,
Birk Skyum


