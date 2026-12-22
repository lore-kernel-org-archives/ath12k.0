Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23C560A2618
	for <ath12k@archiver.kernel.org>; Tue, 22 Dec 2026 22:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AlxbVSqW;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=KmiBq0Xu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E+JVnhs+Gol2yOXIqmk/vkobim1M9F1pDY9OouoETzE=; b=AlxbVSqWJ1Tehne2GYvN7BUrpT
	WeMTqv+hE+XZptMPM3tjBUbuGoB+xi/w4h6EjENKBPzbfYNYdWjMc4MuGJ+flX83v49FpElDu+9db
	2ar/RPLFirKHYHmSrbGnmFV8d+OIpVVzyymhIBYYh/6KN1YauW6p3RKRecLxqZBw+H0XlRyYG3f2D
	y6miCclGK87q/+4bWLICK9fF11yBt6TeImdoJ6mDVJeT38dATYWv51Wq/yYuZiq3hT/52RE8DR1ua
	VqOZJlf3QQXLFqa4vKVZKOuTGzfu1w6N4TBxezds6qWztCrURWH8yriEf3tkEb2ukKU9y8pfsEHlS
	apcOR0gg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg890-0000000Bgm0-474r;
	Tue, 22 Dec 2026 22:15:42 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg88y-0000000BgkO-47pU
	for ath12k@lists.infradead.org;
	Tue, 22 Dec 2026 22:15:42 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c59fa9b695aso36668266b.0
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 14:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977739; x=1798582539; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E+JVnhs+Gol2yOXIqmk/vkobim1M9F1pDY9OouoETzE=;
        b=KmiBq0XuBWsmkPn8RodXC00UD6IUgX/a8QBkcIUjNzXKvjMl7ddChACiNof4pfTnjf
         4/jSdsfJtAqVNC7H4KiC+QaIucTL0Cw/Gea4n0UQHXCL3ZAzsmPi2/btnRG/bPoa+6oQ
         KckC70cLNEGv+uOl3MimdgEylpc/BMfzk7JpkoFsyR3doFIko28q/x0X5ukca/jMMRc2
         TbkQorcZkS14a69OMWPGxVF6yV/Ysxdl7pf/qCIIZpDrIMuhRBoO8BUv8fBl9D4gB7CQ
         s9EF4Ap/d68bnG8hWbe1RP/avAGs6dTq4jTGckBWYrN631412rrQoAtcDk9cJxMpAuSW
         F+Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977739; x=1798582539;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+JVnhs+Gol2yOXIqmk/vkobim1M9F1pDY9OouoETzE=;
        b=r8abyDZBBtycltad6ALZl8LrMq6zigTUYyd7JyoTbaa5IuRVOjNrsx9vOwTOgzns1W
         rcHHVG/8LTMM+6gUlcMae2ofmn+a4U51uPuVQ3e2Uj8l382NfGTf4iwofjLUS7XiybwB
         OSDAwSNB30vfTp7gwEHvbAywVFa3mWBAyja1UxbApfUO/HM//P4uJBnmENCMp5ajYX8F
         1Ehu1fDNyEMNP4Zz8WHjXZh8fvFcQqGjbFo2emMWdGQeTEKRsAvzBSSCNYvtu7bD+FAy
         j2LII0oLp0wDAFR8imH4iGfKbwdGx3kUJvVqsfe+7fZpO6nIgGJJWLvqxIEDTq61LrOe
         b1Sg==
X-Forwarded-Encrypted: i=1; AL+hErE/ZrIQ67Rd+1S8ceSfsEyINQcQZvCunHbXixREV9rO4r3zPJAVITVU5+L49pltwMN9Nn8nqPk=@lists.infradead.org
X-Gm-Message-State: AB4q+uE6zLE6gNRF7ZO8oTsHJZbvuDIwQ23A7SVWaC/WRdkzUpK1j/CC
	2oR+G+Qti5i8OXQvp2zqS0NkfFC1R2RtHxNzqdsj4oxuULCZeU04MGOpAC3Hc/tVZQ==
X-Gm-Gg: AZFdTZfGCmutBBqQpQV9QXYNnQMgmVaQeTosM4CP0//zgbSxlNveFIIfhMFYEwMao06
	h3NEOyUIS5fFQSUBVIDAaEXgPsxpB+hSBhZDzClAZheiw/Xhu7CUeajQhVd258N01OOInkzlL5X
	o7IfwnMgXc09K4iZUNPTd6rdexBlfVGPsaa9NAS2+8YPz0qx3Go1WpEzS/3djfJNg1r1MBher1H
	OeBIfSTqHiLp8BUUI61ryRf4ZpBqliEjrj5KKO2eNcBtn8H3fiPy7njMZRiyXae6TbRYadCgLpw
	/gvdG9PxGz8Co/9M1SOw1L7JN2QirGYCoRH4JEnmEC5Sz8fQVHb5EF5gUT/D2zZ1UlgVEZwQu+C
	oTjG6byvIwF85e6jpGLymj/WCPVxKf8rUbPqDQqWS6myZq8Btz2jORLK8ar9HQF6aKb4PJxueKj
	DpuMoGhcVOrLPkb0mUv638xleFTCAhhj//Nt+1Jy5R4ODlq2oXq+uJdLwtDJLGi1VFqmMdktAHM
	HP6oCPSVZux440TdlGYWp6xYkQ7JfVfFHVlIJ1zqkZlSR13NID5Z5+wA4l629HKY1Hjpd9/JV3a
	5Gub+nXOoxAU9EB5YZDpO3MRoyYwO4vOC8egNbvl/maqgH7Cq5XOMgjEKAtOel2xXGqYuJpTxUd
	iiA1UrxJdPj+q9ZMdC0vQJli9ySZno3FEE2XKoEq/iv9MX5QGOUS7kdX0Jo21bK7r2m6Q49I6Tb
	WTHMp+0ln5Pm6diki4LIUGFnq6jmAXyDRBUaN1p99vVeiB+KZt/+tJeZEhcEsVw9Uw6FHF6pIFF
	6mE7afXtmnncccNP2e3FOqBdUKmWl31dI3eMCL6ogV3QhRGrEwEmHUTTduiqgf8KtX0lGhlZCnS
	F09W+caDW5KDuVXHOFUC9bV/z4oDrJTzr4Xft8v4R3vdckILPR5G
X-Received: by 2002:a17:907:f496:b0:c52:4eb6:3a76 with SMTP id a640c23a62f3a-c59ea7f8751mr241297766b.24.1797977739045;
        Tue, 22 Dec 2026 14:15:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v5 0/6] wifi: mac80211: airtime estimate fixes, and the TID of 802.3 RX frames
Date: Tue, 22 Dec 2026 23:15:29 +0100
Message-ID: <20261222221535.3685834-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_141541_066854_0DB921D9 
X-CRM114-Status: GOOD (  13.58  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patches 1 to 3 fix the airtime estimate that airtime fairness and AQL use:

- Patch 1: mt76x0, mt76x2 and mt7603 count the RX airtime of an A-MPDU
  longer than 4 ms modulo 4096 us, so the station gets more than its
  share of the airtime.
- Patch 2: a VO frame that mt76 or ath10k sends at an HT or later rate
  is charged at most half of its PHY overhead.
- Patch 3: on an MLD vif of an mt7996 or mt7925 card without 2.4 GHz,
  every frame is charged 4 us.

Patches 4 to 6 count frames received in 802.3 format on their TID in the
RX MSDU counters of the station. Until now all of them count on TID 0.
Patch 4 takes the TID from skb->priority, which mt76 already sets;
patches 5 and 6 set it in ath11k and ath12k.

The hosted Sashiko reviews of v1 and v2 found the bugs of patches 1 and
3, an LLM review (Claude) the one of patch 2. The one of patch 4 was
found reading the 802.3 receive path.

A KUnit test of the airtime and 802.3 RX code (not part of this series)
fails 9 of its 12 cases on wireless-next and passes all of them with the
series, in 3 runs each. It also passes, in one run, with the series on
top of "wifi: mac80211: unify frame queueing" v3, where the patches
apply as they are.

Changes in v5:
- Drop v4 patch 5, TSO and SG for encap offload. The hosted Sashiko
  review of v4 found bugs in it, and it has no user in this series.
  It belongs with the ath11k patches that use it, on top of "unify
  frame queueing".
- Drop v4 patch 3, which clamps the AQL estimate before narrowing it to
  16 bits. Without TSO no regular data frame has an estimate that long.
  It goes with the TSO patch.
- Rebased onto wireless-next 73726e7bf8e6.

v4: https://lore.kernel.org/all/20261219001911.4120896-1-julius@bairaktaris.de/
v3: https://lore.kernel.org/all/20261206213433.2093409-1-julius@bairaktaris.de/
v2: https://lore.kernel.org/all/20261128160335.1815537-1-julius@bairaktaris.de/
v1: https://lore.kernel.org/all/20261122134228.956044-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (6):
  wifi: mac80211: compute the airtime estimate in 64 bits
  wifi: mac80211: use the ampdu argument of
    ieee80211_calc_expected_tx_airtime()
  wifi: mac80211: need the band only for a legacy rate in the AQL
    estimate
  wifi: mac80211: take the TID of an 802.3 frame from the driver
  wifi: ath11k: pass the TID of a received 802.3 frame to mac80211
  wifi: ath12k: pass the TID of a received 802.3 frame to mac80211

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 14 ++++-
 drivers/net/wireless/ath/ath11k/hw.c          | 25 +++++++++
 drivers/net/wireless/ath/ath11k/hw.h          |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c       |  4 ++
 drivers/net/wireless/ath/ath12k/hal.h         |  1 +
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  8 +++
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  9 +++
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  9 +++
 include/net/mac80211.h                        |  4 +-
 net/mac80211/airtime.c                        | 56 +++++++++++++------
 net/mac80211/rx.c                             |  2 +
 11 files changed, 114 insertions(+), 19 deletions(-)


base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0


