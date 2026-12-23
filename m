Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984DD606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GqJ1Gqnz;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tQzoacQx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=; b=GqJ1GqnzlKOJ9B
	9Vk6fKMFmKmdIuxalb4VyrAQNaYhdxIhS1gfCVzfllsZDDkX42+qaSKHLO1JrhQRP7qnhQ4aTTCjF
	jtjBcy5eQrbHBZrfR6afjxA0Fp3V3f3uGu8Snwkm7PM1Q3rj2ToibWgMpO16hMdrUA5POYqh8DEiK
	tdRFc0ibZf9GMQmpVEVe2pDWQ6fa5Ztah/g/Tft6igbhPLwrFSN/c3qeohtvS1GBapV1yCspgDrlO
	I8NbnWmZLhXXKO6wj0RtkkTOWADHry1cAsJNq6MZGNFUo7/0rWH2fRwf+pQdIKt2kQfmqHJj3V4aZ
	cj3V0RI+8y1hykJyRfGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRR-0000000DEA1-06Zh;
	Wed, 23 Dec 2026 12:27:37 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR7-0000000DDga-1Iyq
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:22 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c530a7692bcso218794966b.2
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028835; x=1798633635; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
        b=tQzoacQxxAD5rkH87D7oVPiUBAzdoUFrOF+TNtqQtYvRcNtUhUtIs6IJ7BDx6A8KWF
         OkoLu1f7Vjh/iz2gKjjLXAU7gpkFBVmexuHWPugkSTADK+p/8xM7rebiigKg3A3gchz8
         iqbdTZkxfhRspw6stfynnSv3wbsImoPaEZZwjmXT1UZoewzvVQXWxoedliggLd5AK5us
         T7WTLmQas3I/Q2C5Q0iYQInsOxsCplnTb4syirzZ79LcxCOTfxty0okIbWpMmcwXFv5h
         tmrpSRIkuDNZVkpzLLePoAfs1ZjrpiLk70XXJG0F9P8nMBroKIliKJ6R9mjUBsJtvYXL
         jiUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028835; x=1798633635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTsVgv7HLOxR1gMeCEzrNGXcqkqmmo9TpmKcomtBVVE=;
        b=2LgBVEfyIKNvyOkwmOKCaBOEASBulmIgy/hifQh1fWqFnrw0bll86aszZj3zqkOOuA
         XVvoE5khzbg9i2mGtPARXhqJBVdibLMMJklmY+kkj8nI6rNHMV1FnZHSxdo6nxPpqYfH
         8eVWroeMLaOTmNCfH8i0xwVcXY7B09t6JnEU7ealJgaLeCyMWwp4I+pgp+4wEPgK2G4L
         /RA0/kHKZu07YyGNXqnifkIjULuwxeK1kC7jAd+Y/F3YVGxQVjtcnOabtUP/IwZT1bYj
         8n7VQ28Oc0r+GDvzrtiwajxj4T9l04coZOiQ7jhLZUPF9O81YRYBR3sTRMzJmOlP8uLD
         wyfA==
X-Forwarded-Encrypted: i=1; AL+hErFUAjhtH3ehEt2A6iCP0N3BZsQiAONCbcfnbtAl3K7COoU3HgI8vXNt/ftRZVlCpP1BtCY4m0E=@lists.infradead.org
X-Gm-Message-State: AB4q+uEQAKdeiZf4s8hejI0XhHlbTsT8brp3yvbA6yKmeREK4ONv0F+1
	m5Y6PUgftXQkgFIaWwHZlNnvSzJTjeoykvH24WPTyK5p2jjCK614DqKpqNZYu1wAY6iajKbO+wd
	tVLlt4gK0
X-Gm-Gg: AZFdTZch0n9Pb2gdqunHPGOEv1j7dJ+Yu9ogkJxFZHYK7DByoBQ3xgjeSSIWegLlbyj
	EhqxySuktOaSQdYdleONB64RvdtiTrCcOfvETgcfHCsgaRP6C/aFSKI/iaL7OkjI5VMtzcdRo8Y
	Vn7mK3iwW68iQBz7c+OGN/j/gsH8bsVu8va53cJ9sEFNugX87YeLuOSJcvd+8YjYiEkw0h/n2Dq
	qpGykHpOl9ncMu9j0NHoJkkotjr+yyMK/bhyEk4UQT3T4RY9VqfivYhtkPOAZSzEsqh0GEQOAD4
	2ErHEyXZuBaRR86VbCvJy4Y8yAzV4TMWknweUpTBS4jnoOzlDkk9M8O/vtPmv4E4RG9PrGUTwvI
	HdWi1bWn4UA9odIM4aJ3R7BsqpCfpjSku+zK3+j3yNlzO32CAK7BfZcOIK6YsjtY7HjdsiM2dws
	n6tgvLF+tqxVJ3TVxcrUJ1i04QgokcbaWKxXT0bQx8GcqbFKo04Ea7Usk1FFb5Lu+AZf5Lknq6t
	mKbcdKy/YbB4p4THh6Jtz5KXiw+b/yJWCpWvBjroXQZ0p8BOF35YynQtFKsmw2BK6m+CxbETjXw
	MbJfUTXm0tMUJADoHUCHkLV8N++w6qArSU13xB5HbSBEB1a4NZW/zfc9YDIZHk3q0FnCrShAoKK
	JwNsCjbvLfSNR12FmS6W7E1eYr9l41o+5tveUy0A0eoRpuALK8832k/xV3V46BqeMLzPLfRH5cz
	56BpKAu9fljwx94MUTsywwAHxb4HapJPt1V0qTStmMfivczblcKqBoBas96xgoMgtoMscsVjCW/
	44vbvDxJVZ1Ru7gFeO2vqRaCbU8Ny7TRSR/FjfvPfIYagahfbomFZA1/RnqWwgEfCskqq/5afS8
	R6Lm4vIXZBBwWmqbdLD2rI84/XswljWAcwWlPybXDOIqSxGyRpl2T80=
X-Received: by 2002:a17:907:ea6:b0:c55:5609:405d with SMTP id a640c23a62f3a-c59ea9401ecmr318880366b.40.1798028521431;
        Wed, 23 Dec 2026 04:22:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:01 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 05/12] wifi: ath11k: count the last user of a full MU PPDU
Date: Wed, 23 Dec 2026 13:21:45 +0100
Message-ID: <5f32f76f729395140f73956c616b1fd1d13ef057.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042717_370580_A750F7B4 
X-CRM114-Status: GOOD (  11.76  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_get_ppdu_user_index() and ath11k_htt_update_ppdu_stats() loop up
to HTT_PPDU_STATS_MAX_USERS - 1 and leave the last of the eight entries
of user_stats[] unused. In a PPDU to eight stations the eighth one gets
no entry: its PPDU statistics are thrown away, and its TX rate and TX
duration miss the PPDU.

Use all entries.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 17623496d968e..c361472fd40a3 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1231,7 +1231,7 @@ static inline int ath11k_get_ppdu_user_index(struct htt_ppdu_stats *ppdu_stats,
 {
 	int i;
 
-	for (i = 0; i < HTT_PPDU_STATS_MAX_USERS - 1; i++) {
+	for (i = 0; i < HTT_PPDU_STATS_MAX_USERS; i++) {
 		if (ppdu_stats->user_stats[i].is_valid_peer_id) {
 			if (peer_id == ppdu_stats->user_stats[i].peer_id)
 				return i;
@@ -1518,7 +1518,7 @@ static void ath11k_htt_update_ppdu_stats(struct ath11k *ar,
 {
 	u8 user;
 
-	for (user = 0; user < HTT_PPDU_STATS_MAX_USERS - 1; user++)
+	for (user = 0; user < HTT_PPDU_STATS_MAX_USERS; user++)
 		ath11k_update_per_peer_tx_stats(ar, ppdu_stats, user);
 }
 
-- 
2.53.0


