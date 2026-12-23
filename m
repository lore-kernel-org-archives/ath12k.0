Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAD4606A6A7
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 06:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3dz2jWPx;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vfuiqswb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EBgY8V/Pnbj7TicE/BBjmqLr6K4v4ljyDq3bYFV8msQ=; b=3dz2jWPxSLwaBuPe8lHpD/CWQu
	g11MqhuAGpY+rEPa7aDXnPzfndncX+bo0YabM931WPsU0IZPvCkckmCcSjNGrC0X1zKb/Dh5T29TR
	B9byjUOwGL8xH9lEgF0Dne6hGuFpmAO1c/14f18WfXG/2MbncS59jwwxrcBFAfpE6hxuTZIhEl3FJ
	cfzkuWoumKzXuepP4mv9z7OYxt0xIQW/rfJ9+ndTUeRaiMY1tAlmBs7P8wHuE9kKcc3Ur1oG7KmJ/
	9iUmxXGHx+pWsF/cKNJU8/MmXRFYrsjeSRF/Y9hvRuGcU03v/5E/8ZgLC/3Rw/SnDe6XBH/y1rZ9e
	GZy1iPAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFyu-0000000CbUd-0Qe4;
	Wed, 23 Dec 2026 06:37:48 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFyr-0000000CbTS-08xG
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 06:37:46 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1969959a12.1
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 22:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007863; x=1798612663; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EBgY8V/Pnbj7TicE/BBjmqLr6K4v4ljyDq3bYFV8msQ=;
        b=vfuiqswblzG6vPZi2+NP6iyVjN9WrOYlWs7wGQtNWlyjO5M1kzi/4ckweK+/0etCRK
         E+rUy86AcK1TKSTbjpMWk16XNR1QxwP9AHdQW49Yidc7UzcrKyPAcR/pNnsIgebL42CM
         54AwzzUtAg+JX60C/nE3PLqnddnVikkeQ1T2BaGqy5h7/wbivu75aHmdLBPX80ZL29np
         KXVm8zjMCpZscu1Db1w4MDqCkq3eNO+2Vp+o7ihcnVSqFygc8kpnQR5MaVzhcIox8GcS
         OGmxQGMOyb2tgN2cr9LuA1HDaxh69zhcKJLzz4eda6AL5zlG+rrB/zm9EklnTQfh96Lk
         5cRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007863; x=1798612663;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EBgY8V/Pnbj7TicE/BBjmqLr6K4v4ljyDq3bYFV8msQ=;
        b=dH+0GwsLl9Q6NgJ/zGbLeNDX+/hM1r2hT1qUzZq4pC/jyPgKNpCU5E+21uhNQHWgdf
         2zDSEqS8sGMaou5MIuuznCqdgL+8v26AYP+Uit6lWm5ofv6fkG9q3IiR7Oxp+CHby8q6
         eog3zvW0Kc15aLS+RZ54WU9luYjiO3TzvxBoB/b/fOUcmmaNOp6D5NZKONkeTvHCZQS+
         Kujulga1RK+ODADmTnnWR+k0G0hvUSBj/ifuD7VDwQpjo6iZSG19+P2F2vm4ILZtlaoK
         C23kzieKyIOblJ2uYd23I/gBhd6AGwVSU+O4u/x+ZTS9R0RstuTdMYjOroXHImZbQpGb
         G11A==
X-Forwarded-Encrypted: i=1; AL+hErGpsZKAXZC0gmlnCDJ8oDgzVBz2o9ya0+ffFBdmQprkWcCPMVKhtlAynjETBwBau7xI2yH98QE=@lists.infradead.org
X-Gm-Message-State: AB4q+uHUjw9O8oJ1z7IiqnEfX2z1nNeWmMrlCLSbd630Hl1pXtgDxThc
	zZiFtTraEPiw/6wqU9r0l0w2wgVl9KFgbxmc9DJo7kgtwm5XATJsWaswN+bpeQ6hlg==
X-Gm-Gg: AZFdTZeICkNQlXPfOPx/w7OwIBh/2aY33Z6errdlbt4jdxqAIcK3v5TmGmmmx90bfHe
	99Jsng67wzgJ6bAul85qUSABHiS1h/IMjy3EKGQtTBK4J6I6ctdzsBdKI6eBfCMVia8nXEq59ES
	9ldJnbxKGOI2PC4LBiFjgU46ObgcNYBVydfatn/4ENeOv4u+Ukg1Z2403Z9DT75yCGpUF8+mrto
	I0+5mwPWdUnm/BBTsk4r397gOAmNZFEMIFyBXESGHOszKZ3BoF2mjyJYMcqQGeEwAT/4P+doDry
	44g4sfYWU6HU6f0zWDlI8bYX621zBcH2A3ntTX462nrvxrumcVOQRll/5gOwMBQlcpmlU4ns5Y4
	XTvPzx1JCA/i+HVE8VyECjj7aOUHFb2XKutxNe/jqNqSbYjjvzyT2hjidELSaMdhJD+gt0KI3RW
	fR8rpuiOTGsTF2hxkF2Y06ixQL4V/bpiu4pTTIR/MMECvR3N3UbyhPe/SM+h3aH/j9aTpP6M5Xr
	NvJ1Db/CLqFA2yEXSJoMW0b5gaGGzSL6BxpBvHtNRjOcMdWmgomieEVaBs62M0CdqGORwyI/Kt7
	o2P8xO2WBejcom6QAncs+NI9oelLFbnbUuOxOk42cHO3TpFm6gZLdTTQFfPYumglMTS3cM1vrBo
	PabmIEJQvHUepZAnjHoG9JcEn3T4S0AwlNcIC2RfVvAlu0Yu/27LBGtbUI1bFgGotsUJiwnZmWA
	wylk4O+X2BMEGUNB4eDoZg00Da1mARe9p0dgXFPjjfHU4EyFUI+UhqlRHALIfM8Lje/HI3967/Q
	21zPtaw9xQtB6uRqirrhRFHOdfFaZidTeNajn5F4ssKTghr856IIPUDBdhir+fiDqbOnO9L+/Zv
	sgli7qXtWHNUYHP5SlRAtMg73sX/a9OExA==
X-Received: by 2002:a05:6402:c193:b0:6d4:f0cb:68fe with SMTP id 4fb4d7f45d1cf-6d4f0dab6ddmr195004a12.15.1798007862974;
        Tue, 22 Dec 2026 22:37:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 0/5] wifi: ath11k, ath12k: RX fixes, part 2
Date: Wed, 23 Dec 2026 07:37:34 +0100
Message-ID: <cover.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_223745_126084_D10F7847 
X-CRM114-Status: UNSURE (   9.34  )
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are RX fixes for ath11k and ath12k on top of "wifi: ath11k,
ath12k: RX fixes" v5 [1]. I found 1/5 to 3/5 in a code review with an LLM
(Claude), and the TKIP bug while testing AP_VLAN interfaces.

1/5: ath11k reads the RX descriptor from freed memory when an MSDU
does not fit its first buffer.

2/5: ath12k does not return the link descriptor of a fragment it drops,
the ath12k side of 9/15 in [1].

3/5: an EAPOL frame inside an A-MSDU reaches mac80211 with an 802.11
header the sender wrote.

4/5 and 5/5: with frame_mode=2 a TKIP station connects, but none of its
data frames arrive. With 4/5 they do on IPQ8074: 10 of 10 pings from the
station get through, before none did. The frames to such a station have a
bug of their own in this mode, which "wifi: ath11k: give an Ethernet mode
vdev Ethernet frames" fixes in the AP_VLAN series I send next.

[1] https://lore.kernel.org/r/cover.1797994596.git.julius@bairaktaris.de

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (5):
  wifi: ath11k: find the RX descriptor again after growing the MSDU
  wifi: ath12k: return the link descriptor of a dropped RX fragment
  wifi: ath11k: drop an EAPOL frame behind the first MSDU of an A-MSDU
  wifi: ath11k: give mac80211 802.11 frames of a station without decap
    offload
  wifi: ath12k: give mac80211 802.11 frames of a station without decap
    offload

 drivers/net/wireless/ath/ath11k/core.h        |  1 +
 drivers/net/wireless/ath/ath11k/dp_rx.c       | 12 +++++++
 drivers/net/wireless/ath/ath11k/mac.c         | 13 +++++++
 drivers/net/wireless/ath/ath12k/core.h        |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c       | 25 ++++++++++++-
 drivers/net/wireless/ath/ath12k/mac.c         | 12 +++++++
 drivers/net/wireless/ath/ath12k/mac.h         |  3 ++
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 35 ++++++++++---------
 drivers/net/wireless/ath/ath12k/wifi7/hw.c    |  1 +
 9 files changed, 86 insertions(+), 17 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
prerequisite-message-id: <cover.1797994596.git.julius@bairaktaris.de>
-- 
2.53.0


