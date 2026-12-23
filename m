Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFA660A2610
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qU/atf53;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QjJahnXj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iTcwLGJ6Y7o9uW/pNi2rn3IZAbSTl7ED8SFUHEL4EQQ=; b=qU/atf53wQo7zhrR+FAn6l6Zud
	DtVzeE2HwuzVHGvJ/0ImXKSmPIRCsgXRI5MVhiNLav6xG0l01SJwRJQIEuCvSz3BW97XK7DkZeqhb
	aboMeVy0JsA3IgkurCYSiTQX57AjFeVXeM3lpUUvgMC+I8CqC6S9TdutdKHzBgXxBNmqBFvcxzdRU
	Nf1MOH2hm7F2QZfPe4VoZD6SspiKT4ewyq+i5FgUXK0kTikq31vMKFmiOxnlNhFOqCBZ6eU742S+u
	oTFX0/lZ42vtPYPtL4z5Lj6qbX3+7dgLSdtR6PaGV82QNjEoCvCIsk4EFQn61d3rElGRzudQgxstJ
	S6B3wccQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLO-0000000D8ZB-2nd1;
	Wed, 23 Dec 2026 12:21:22 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLK-0000000D8WV-3QXH
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:21 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c55abbe80d3so279273266b.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028477; x=1798633277; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTcwLGJ6Y7o9uW/pNi2rn3IZAbSTl7ED8SFUHEL4EQQ=;
        b=QjJahnXjuzIHNtib9aP0mmwLhD+IY37IDTd1ZRkaBKZYR25Vn6NbVmwEFbuGmrkLFD
         x/cSOxlyWjGnOhDeQQ87O7N18SDoz8Pc4jJ7AXPBN9nTWTyeSS0hO5KUoLTWnkJ9e3zd
         i9uPsDQxMSJJEOwWhwLba0ll/aRfEK2RKvz/j7UyCqSkmHwDiwv5Trb7FdH2pvIN/JUC
         raRxYbiinflex1WGTRMfLPs0OCDKUkXcYyvOM2CB6g2KZprZgMIKU3cNqSrTq4XhUMFB
         0iadQbOnsAHcVV4/LnBAeW6pLpwOH3oKnZ5NrVd34Qp1AufrF4kOpVrOxUzr8xBPMTDh
         LuHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028477; x=1798633277;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTcwLGJ6Y7o9uW/pNi2rn3IZAbSTl7ED8SFUHEL4EQQ=;
        b=WBsvKTjmqNHma40VgDC46a45I3QVp4drkby6ciP2CyPnP+4igjiITxFehv1ZdQ2L74
         NpuZpV6o0yobMCDcvtw2u/AZk7rGHygaJFf3T/j9qz1phBlQr45MWEH17Ook/oy/oXQG
         AAjVQAzdC3ZJq0PmRJlFIc+xIk8GUlnm1NFxU3dbvdYUsuxwbYv/wuCjInXXQd51m2Gb
         BkgKRWVgt8+XEOx2a9RZ9DAdOCDqKZZMIyYA5uSsZgqcKGqs/TdMwpbGt9pzpfSPYfPp
         fGIpN2Z9nAf/OajSEH9ACbIyYrZ8H9ThaG0rf4xESpkI32624mmZCe4OQJltR6jFSvl5
         rlyQ==
X-Forwarded-Encrypted: i=1; AL+hErGDlcgqv0vJxuultizbkOJJRgCdEaph89e5uBpQTofML1wBHlxDQv8fPSJopctbxz0qzNGxyiE=@lists.infradead.org
X-Gm-Message-State: AB4q+uF/ehr32WPyMrKe0ZvR43gC93nL2QRWA3G5XQD3HUlGWYYoc9Yt
	gFdNdLzs9aCMg393DFT51smgtuaEn3Lkz/xxqmFZ9Nz7wJ8VOtAAh31MpvqkmWpulQ==
X-Gm-Gg: AZFdTZc52Fmy26NKfqYA1+OW6rKnmQYfl7TasKlmK4hX3xI21e7ZyYtJUgONCrZurby
	0csJjBkQXzFQYL1GYOmPwA4ckPTLwcZ7Py/7rfdZf5jRA3esppMW/c192rDzTT+WEYnM5TYVa96
	ZFsgLxnJyJ8AUqx/uVgBcy/xNrvjdB/RYC7NxnIi08kU/PoC895lTgPwpbh8vtNJYa1/XYUpm+q
	kD+NsRmBHnHcSjiTKbG8HytUeN/efCfx3aKa4/ghMYZjj2P7YBbAtwE1TzRfeEJ1rLQsrP3Uzst
	NVpPHwXuX+Evg+9H8dpEZx6oQltz8hUPQZ7de5S9HDdsM4Nq62A7zD74HWTS4c9HUV4vZXaJTS2
	yH/XD0pjfkkYXiYJjbXcnNAOoqM+ElwEoabakP+X4zCKsI49rb2xg98v0Rav0Nn4rRNJnz0EIvR
	791vXheGOuZsrQAI0kGhJl2mb07wYhpomDcc9KiX3a88ym1NaYeVUZzp3EEQli5QecLavxSkDRe
	kTgT3KCPr4uBRd1ohoA4XL4Fz8KeILVITax0A66gpWe+TucCpSs8JBeMeGLPMOg2koFokO5LbjU
	ZxkkYXLatHtTGlnld4Zbi69IoEf1IbaBlP5GJongNnOVdqDc6089Vae35fW/PIxMyGuJsrDXKQZ
	9sH35mhh9Pe5vmK8+fFCbT8mUJDDxVJXuCb4c7SdKbrhf8aOmTHsKe6O0s+UnzgnF9DeqUYefNv
	94W4xXRITJe8u8KNX8D+N1xOGdHyf/apP6Bfxvjm7YIN19aJprVoHz8UbACm0SAiNkjwqplSgsp
	+cbh5EyqhbxFePhIUu87gfVXKZ4IE0diCR3V0bwTIV9MaqdzFi32wLhGcers+wEnCibVwBfhd8V
	F3xvMvqBxk0H6K8x0a0Aq3aOYkhvA6VcXQ==
X-Received: by 2002:a17:907:dab:b0:c55:e789:18a8 with SMTP id a640c23a62f3a-c59ea819a46mr369996166b.26.1798028476677;
        Wed, 23 Dec 2026 04:21:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 0/7] wifi: ath11k, ath12k: channel switch, radar and cooling device fixes
Date: Wed, 23 Dec 2026 13:21:08 +0100
Message-ID: <cover.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042118_875183_B2998416 
X-CRM114-Status: UNSURE (   9.86  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

1/7 and 2/7: a radar hit that the firmware reports during a channel switch
is lost, and the AP can stay on a channel with radar.

3/7 and 4/7: without hwmon only the first radio gets a cooling device in
ath11k, and none in ath12k.

5/7: after a channel switch ath11k sends the beacon of the countdown on the
new channel. 6/7 and 7/7 fix two cases in which ath12k, which already waits
for the new beacon, leaves a vdev down.

I found these bugs in a code review with an LLM (Claude).

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, an access point that goes from
channel 36 to 44 sends five beacons with the countdown on 36, and none of
the beacons on 44 has it.

Two posted series touch the same code. Hangtian Zhu's 4/7 [1] gives the
radar event to one channel context, 1/7 does so by its frequency and after
the switch. Christopher Griffin's patch [2] sets the group keys after the
vdev is up, which 5/7 moves to ath11k_mac_vdev_up_after_switch().

[1] https://lore.kernel.org/r/20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com
[2] https://lore.kernel.org/r/20261129-b4-ath11k-csa-group-keys-v1-1-63fbdb792656@gmail.com

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (7):
  wifi: ath11k: report radar hits during a channel switch
  wifi: ath12k: report radar hits during a channel switch
  wifi: ath11k: register the cooling device of every radio without hwmon
  wifi: ath12k: register the cooling devices without hwmon
  wifi: ath11k: do not send the old beacon on the new channel after a
    CSA
  wifi: ath12k: bring up the non-transmitting vdevs after a CSA
  wifi: ath12k: keep the vdev up when the width changes during a CSA

 drivers/net/wireless/ath/ath11k/core.h    |  15 ++
 drivers/net/wireless/ath/ath11k/mac.c     | 161 ++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/mac.h     |   1 +
 drivers/net/wireless/ath/ath11k/thermal.c |   2 +-
 drivers/net/wireless/ath/ath11k/wmi.c     |   2 +-
 drivers/net/wireless/ath/ath12k/core.h    |  13 ++
 drivers/net/wireless/ath/ath12k/mac.c     | 121 ++++++++++++++--
 drivers/net/wireless/ath/ath12k/mac.h     |   1 +
 drivers/net/wireless/ath/ath12k/thermal.c |  15 +-
 drivers/net/wireless/ath/ath12k/wmi.c     |  12 +-
 10 files changed, 302 insertions(+), 41 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


