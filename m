Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82957606A31F
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C0u/vKhB;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DDrJ6OvN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fjPP9nDKt0jb/71TahXQDaOxXYV9fTbSyUqw6alZly0=; b=C0u/vKhBimlEaG
	8na/Tqfhcgl+5dYumVPecM0wjPWGwi5xspx+I401vsdzpuVVN/uh3VU4xCicd0ZY4HlMraWB/nAzl
	kwpW9cKBuSHI/K/tONPkSB8ITrCVu9bDJHxuibjNZYsEFtXl58fpIHs7o600kQgSuabdV2tc9JAt1
	jlFWn5FEE2S8n1HLE10wymM/mysYI9AOh4XiHaJaguXLihJTX22NxBr7CpJSw5QyrG0J+DYM9y8xa
	ydvHwGdTOyjvaYVSJRD+I68PqdmxPX9lOVTPTSiPugh49AkwsGPGJlZmxtuWjJDNUjol5ifHwyh6A
	ridItSIzgm8PjlDkYTnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTx-0000000DH2A-3SVE;
	Wed, 23 Dec 2026 12:30:13 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTo-0000000DGs4-0fXv
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:30:12 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c566eb60272so297193666b.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798029002; x=1798633802; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjPP9nDKt0jb/71TahXQDaOxXYV9fTbSyUqw6alZly0=;
        b=DDrJ6OvNLoZNgY2pXs63rPuluTbX0j2/6qun7o8diSYeNlP6+FXAGFGsV4N0MM8PSL
         Yq1+Chok3D4o/rkj7BjxSLh9x4vS0Fzx1iN5nhObcmWf88aF9czlB+ofmx6fmSbUvLcz
         /b0iG/nXr9HU0lw3SUPbtbFGQcrATC2whsdhH5dkTqoejcqgvzaXRzkSnVt9y7B6AL1N
         KaHto92Jfc1fDdxbMcHj6PyGLpBOOpvFqcJU1BP/KM4ywTBNhSWH9zHB1w8w9TzG77FR
         9o3zeA2NyA6jwEY4mcHLKKKxFTY9Ch75/yKLG5quYxUe3qcfXI5M4XGlGvZVJIzuGuAi
         DmVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029002; x=1798633802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fjPP9nDKt0jb/71TahXQDaOxXYV9fTbSyUqw6alZly0=;
        b=D+YA/4Bh3rKfXTMj83IowWaY5QIMu7jM72cxzOw6c6/NJTSlDheRwkQ2yRTIQOtpSi
         MQDK+f3xQYsOBdST+LHbTAY1ADV5/ct1l+bpCiBe+w7Cyhzgo7XNTBSUuOHtxreO15en
         PRLEwQ6PqAziY11sbfzS037nseWMIgKbofFqas/kbNTn1pXIaP41pKht/UYqJA0iEjCe
         JUi8FOln6kfF/FkmXLCAve5g6x3it2SzoTC6cxD7upC7FvcJ8dJUeUxF/EUC3yAA9wsH
         0wgqOXdXOO7ybnmk/3XMOelvVpsLL1lpA5EA1J6Q0hxFDItsYUOCZp1kUJmuQgOY4Sjl
         RzbQ==
X-Forwarded-Encrypted: i=1; AL+hErEABarApzS7oZeoWbcj8WP8Ym94fLkoSuvh/LCnvT6z9p6Pz88cNdLulj92mvt3ZMlJ0XqSbeU=@lists.infradead.org
X-Gm-Message-State: AB4q+uFouLSSYA5V+Qqj4mLNhJ4ydqwpDJsxvH5PT5EG8ivZtjdyAUWN
	w3fKFeeO6vjXAV522JxXEDzKzBxAHDmbISv7D5u17LWutfpu1UIGAufELsG1EcE78qNPzwHhE1p
	B2fwT1hms
X-Gm-Gg: AZFdTZdMRJlE0fCsWwOHrenPnSU1x/CpynfE9kNgR+akFieSW7D8WMjSl2MN5aCx/Rn
	2VKynj5g2ngU4tXrcz0ZHfCCCSlzuEQ0H01wQ0TRazqzmRcQ7LVrXUE0zHsJrr/Bhiz8e1ElAZF
	6Kc0mAoq49rZpBPVXsepoGFCiwX3Bncc+5cgSn3lLJCcMs72TREv+ASEOJnHFqGQYGRsj4yZiEt
	mtU1XXBl9BjW+G2ePhcLB07Z2jeSSZpRdE/Glsq/zt3CiTw3bGwr2R5W0WHEYi/MtrstvgKoopT
	yyIlor8qN4MRpZ2qYTMtXyEq2FbTYBRHcvsI+cBvLq2KW8FQfhk+RLF37bgsZxCXe3J+UZA7E0w
	VWQsCsKBQeMen0fO5meq3bggdzuotF+K6F8nufkDCUxUyQ2AgM+5kqO6Ib1jKzOHYdAZxT6cR09
	gE5Rf2kFKQp9IsezNdaBd3/Jy4ApgRxwnQdtQAdj8++88qw1rZ2KOvwbC794DkeA1d9lqvc6ehD
	aEDviK0q+iVUstjjoox03UsmxyAFaRj/W5ADqimdZ2sT26GH9bHi5OqecW71rE9rrnh163Ep+4C
	UuaAxv2dmi+/fylT8XlSIL1IIHGpw9L3Sct/oztV4EHF0MH8DcUd8G1LfnxouL7PZHtZ5EVwm67
	8B8qmId20i6/EFyd7z3Uy2EX30rwlOkqqHy+WwTnaYfZgXfLE34ElRLsIUq0/D8nlUOVRqXm6Yr
	PnBeUMfHFMD7EwV9gck0sgYWXMyfwEODeAfy5wFQgPzZm/ndG4PSLtnPT0i6IKmSA9g2iUchoGz
	Qq+MFze72jpnpA40En/4E463ASA/5jrynyYdvMCx8QD0s12sY94/JlSRpLoQLZnWRstKuzUpgwJ
	3SCrKUA3SsOzNsDWUQCbZ82pyNknli8I8w==
X-Received: by 2002:a05:6402:5111:b0:6c4:998c:5281 with SMTP id 4fb4d7f45d1cf-6d2fed38241mr3501928a12.7.1798028505054;
        Wed, 23 Dec 2026 04:21:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 3/6] wifi: ath11k: keep the maximum A-MPDU length of mesh interfaces
Date: Wed, 23 Dec 2026 13:21:35 +0100
Message-ID: <c0ac504ff3f204965fafc1b7ea5ccb21d0011312.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_043004_307510_DBBF2732 
X-CRM114-Status: UNSURE (   8.33  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_mac_filter_he_cap_mesh() clears two capabilities of the third HE
MAC capabilities octet in the fourth octet as well. There 0x10,
Broadcast TWT Support, is the upper bit of the Maximum A-MPDU Length
Exponent Extension. A radio that supports an extension of 3 announces 1
on a mesh interface, and the peers limit their A-MPDUs to a quarter of
the length.

Clear only the capability of the fourth octet. 0x40, MU Cascading in the
third octet, is Flexible TWT Schedule Support in the fourth, which stays
cleared.

Fixes: 13591a1c3899 ("ath11k: register HE mesh capabilities")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 3ce0dcf90543b..f254b9b3086cf 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5849,9 +5849,7 @@ ath11k_mac_filter_he_cap_mesh(struct ieee80211_he_cap_elem *he_cap_elem)
 	    IEEE80211_HE_MAC_CAP2_MU_CASCADING;
 	he_cap_elem->mac_cap_info[2] &= ~m;
 
-	m = IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED |
-	    IEEE80211_HE_MAC_CAP2_BCAST_TWT |
-	    IEEE80211_HE_MAC_CAP2_MU_CASCADING;
+	m = IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED;
 	he_cap_elem->mac_cap_info[3] &= ~m;
 
 	m = IEEE80211_HE_MAC_CAP4_BSRP_BQRP_A_MPDU_AGG |
-- 
2.53.0


