Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF81E606A6B4
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nScdO7H1;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=K8sh+BSC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Rn0GSMzTTpzCv5RvfQt1w9ESWDvK6kC9CM5++Be9lZw=; b=nScdO7H1KnQbgg
	UBONgarfnznLVQEOkarZRpsqsQisKlx5v5+yP3YXWcHDxKxoYBXiYXbCFI3/oF3BwR6QG5m+WxMYt
	gRA2ngUDga/XPvmD0vm9BlYecQt89edusXlUvpnaOb0piHQgp794Jn9wWA66doMLzGbGnpZSJJbLX
	ef1Yjyypal5IuF6dmOpxxLkEP1+PHMmGujwZAHCXcHJPInUIhvRywpUhLBcfbrneCn4LtyjwkB19F
	4zCjfFB+sEXU7OWNCOggqbsyijkTAOOWNBWpVhLYo1F22RaJYS1Zilq1GiBbpPI95WOjKG+Ek33am
	sFP+H4SWlOc742A5rYSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbG-0000000C0Dr-1uxs;
	Wed, 23 Dec 2026 03:01:10 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbE-0000000C06a-0ERL
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:09 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c59a3761303so230323466b.3
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 19:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994866; x=1798599666; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rn0GSMzTTpzCv5RvfQt1w9ESWDvK6kC9CM5++Be9lZw=;
        b=K8sh+BSCP31NcZ3hR0805xiqjl30EnEJqcP7bHgEckOE8DDd53D60ukC0/YHPngCAg
         CYMEIUadquB2MA9E+7IGkhCHUrqEDw9lJUePFc8bM+/C1+kY4dry52f8smDuD66m+tKg
         Z00C7B2R8TYM8BXTKLSxJtErk/rsfz1UtRViB0XTvkEB8YVbi2EaFmOHp+J0/o74XcuD
         ATHlY0CHekXMUyI744hfj8uNGicvCJmXp5P+vc01+aISX7wmkEmHtcCt70lqlDN4cJ5F
         /BNj+HxUAG446+tLJlIdoxT+qQw2dD8Q6XLHX+vGlnjedsU34GLigGnIvQTeFiYcGAIT
         Y1iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994866; x=1798599666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rn0GSMzTTpzCv5RvfQt1w9ESWDvK6kC9CM5++Be9lZw=;
        b=yPOhgaF3BKNhElHwtfUSLRm0zMi4lqehq40FpZnQBQdROyRd0svVO4EtOKck6/Pj4B
         7Xo5FSzNE4nZBZFgLmLqEAS8hAmiiTM7nwvkrvInse0h2vNJIIPsSP724HxF7la1HmzV
         MxmdRu1mQyrVo+ddGfHeVkO57KvvNQW4M4GNeDCfP23CkctpuJZ83fSMf9S9Trc7VbNQ
         PvA0iQ/qQhbMi71OIiPb0kqIPACmmafU4YASG34zuVk75aAmoNx68cwFpoWAY08pZRhC
         po5kW1dju7/djrI9itAKUzuQ6gjovbxrPJ66YOBB5GuPM0xb3K2WU+8nZim4cCUZrx17
         ueYQ==
X-Forwarded-Encrypted: i=1; AL+hErF2SB1RKOkFGGLv/IS8tEoHMiGcmCnFMk68QU6ZY6ZEdAhUZdV39tnd6RDNGi7yMF1oeXL9ZIM=@lists.infradead.org
X-Gm-Message-State: AB4q+uFWlOTa0UQttxqGMnP7JcigfePnK7/XocKCI4ZgNRfTxb6ERAXT
	sp/4LGzIOhRP233XHvB4UlMJj0SfC9oq0bAcYYePwQdokxEPKV46OhyxcAvV2ZwGiA==
X-Gm-Gg: AZFdTZdte66whW4nj0l7u+3TXJFdxNuDzst515WVJ10u94XU63K7kS8OVnQzFrqC111
	K2+iX37VFIln0UXD6Cc7xgZSEgCuXRrLdO2QiKnxpk0EaDPRx6sVYyMbAgtYT/tc6NiPcC7Z1m9
	4QtxyUO5vFxlQx1Ae3duG1GTEZ3dViV0d26X/SgGCcjGYwIT8XpZBMs4KwqmI67/BsCb/SvnWeR
	GMs/etFrsCvIaRVqQvKBy3OdRivwUmOcJI7qWIkNXqOxC5z8crIp767a5G07Hb8xG+tI9Oej+Gp
	UrtXN3RQ++Ez+xuLSHUigJbiN1+Ey2JAwInkR9TyNYRHCAwgqSsl0AnT2IDoHJOK02OadTUju41
	J8QO3bBNY6ks/YaoJ3C+h7Xa8TG4ajZls1vx2EXiimDAeQCltDSw5TllsQ/cegc5nkuhbMhofw0
	vRWFrKug+jb6XrWX2YLcXv5GNDYW0+6Kxgvgwa7BKvIZ4oWARwOY15n4PJxZ5fMv/GM94KeXdLB
	mY+L6nO50TawL5+2UZZ6vLFKCfpacY6Kceur3lchCUdLynx8D0qx5/vPGPAzU4w/DGQXbihpUG2
	3e+8WkDLmKZ4kZodQLMu5V/HNudohvlc13WVqPQbnh48clQ5+5WrO+ioOv79pAhSNeajAyzM1K1
	/QE7C+H7DRwX7qI31BDLuQZmm8d2ZOuDp6HtHc0tKFOgEILlXbzE/KAicMu6S7djl2btGNZkvIT
	Vh0ow6xyO1xvIvM0puBdvbkVvL6IZqwcmFNP1DBkSt5DRCK/4Feo7DpGP12PiiXsWgDVwxEScNM
	64M4DwTnB3U5noWIwqMK6Oq1sRHBgGxMU/TNnkYmzzLjKilXrbloPHfwe79dIE8lTFwzvPe8cvL
	m3ZDI3suM1U29xYYxkqkIPrQ88aBgT/qlQ==
X-Received: by 2002:a17:907:94cd:b0:c55:699d:1b19 with SMTP id a640c23a62f3a-c59ea80529emr310947966b.21.1797994866381;
        Tue, 22 Dec 2026 19:01:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 06/15] wifi: ath12k: clear RX_FLAG_8023 of the receive status for each MSDU
Date: Wed, 23 Dec 2026 04:00:40 +0100
Message-ID: <ffefb370c82a217a2ca3f128b3acb88cc2d4c68a.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190108_124377_307D6514 
X-CRM114-Status: UNSURE (   9.68  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_dp_rx_h_undecap() sets RX_FLAG_8023 in the receive status that all
MSDUs of a REO reap share, and nothing clears it. Every MSDU after the
first 802.3 one reaches mac80211 with the flag, also one that carries an
802.11 header, such as an EAPOL or a decrypted group-addressed frame.
mac80211 then reads the 802.11 header as an Ethernet header, and the frame
is lost.

Clear the flag for each MSDU.

Fixes: c4aa897fe234 ("wifi: ath12k: Handle DP_RX_DECAP_TYPE_8023 type in Rx path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index a7d27f28caa85..c9b4ca62190e6 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -410,7 +410,8 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 			     RX_FLAG_MMIC_STRIPPED |
 			     RX_FLAG_MIC_STRIPPED |
 			     RX_FLAG_ICV_STRIPPED |
-			     RX_FLAG_PN_VALIDATED);
+			     RX_FLAG_PN_VALIDATED |
+			     RX_FLAG_8023);
 
 	if (err_bitmap & HAL_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0


