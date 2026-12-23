Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37F060A2621
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eSbY1t2L;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hKitShAd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=awExiqftJJ4fpP83X/mdVsVawD9qDJkt45ICAEaPACM=; b=eSbY1t2LKBGddh
	o/n2ThHciPskzX6+F6I+/MvdHzjR+xOLHmOT6rboCrJkgITypzZYytmwUg3buOc21OZn2DPEApBuD
	1qqp4Npyo4F0kaYAT5uXdfchbc/SlzWdxgMXB9+p2fKWAjgok/Mk7X/NvH23haIUe7bLxVAP9qyoA
	gSJo1xPNR5eFIg7aNrP3ZIJCpZJwz+huFIwjBYoSj9bBOmw4FvSvgKSouuQoUAv7Gw7wWEUuFxi0w
	u2pyzctjSs3yghkpEP7BLV6cWUjEq3C0QA+zjPTXCtrPszG6vOlEymQ41ag2/LPRydvbNp80u8Vwi
	hw4SaibuKIe1fhq8r30A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLe-0000000D91B-1T2c;
	Wed, 23 Dec 2026 12:21:38 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLT-0000000D8dx-3Rly
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:31 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c56c646b924so273645066b.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028486; x=1798633286; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awExiqftJJ4fpP83X/mdVsVawD9qDJkt45ICAEaPACM=;
        b=hKitShAdireYIKPMic3YsrvtoDfJk3FB3qe3NESmt2mKNE2CeQEs5ffB6jekyyUQro
         UW/VRz1SyWqj2IQ8vJX7iRteP7SjgOBwmNT+DduFJcZesep4iR24tLNpsF/Ch/6wF6q9
         5YsM0r8pPHrlk1F5gQwnlNJvR2SAZPQ8gzX3d5dQtdUbYhKbAvHVE8M6IAruEBjtEzD4
         3lkd1D+c2s8U0fyvwehifXf2sel8AMMz0Mtn+vzl8mWXM2qu9aqgB09ZaFaZ91FYn5V0
         1CqdwNHv/PmC0FY3ij7LYq8WrFEfSq/iWA+5kcL383Ha0sr/RBvbH15PlKnlLbmJrmX4
         1shA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028486; x=1798633286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=awExiqftJJ4fpP83X/mdVsVawD9qDJkt45ICAEaPACM=;
        b=Gyal8IRr9N3Hyiw949PSJ7FAuLM91gmNlHLWjrXcobbVFaC/j2ZJkY3M+fY33WYBS+
         BUKnN1MHLdzIZtgUDyYpUqeO5SYgGQb+rBPSYF1TQHyAZx/cgPGxGkIMf6ylYF3SZUCp
         +JntBy39bQus/JaRZ/3u0bQtX+7aFdtKqU5+lJk6oWv3dKhKFtBAnikSiZ4ULZ+oNsuC
         LVVSmskjaP+3Qju2BIVaCQaM0/vefnO3SpI+uS/Gh9ZXRyHoHbzLvlFgpBSEaLzpnZPt
         H4u5gC93cy+rrXI4EpXAEmbEdMUKirdW8A2+TvHYF8hxWJBfvjAcTqmzeasd1DH45jbo
         f2Qw==
X-Forwarded-Encrypted: i=1; AL+hErGgcANIVErMvM152/ERhBqnv24LmP2D5WigDyp2lKfG/9Dn/aL906eUxRf5VyAlTGpns4AirUo=@lists.infradead.org
X-Gm-Message-State: AB4q+uHCuLDm6v6pfknUXxY+gN8ppESrMZJOXP9QNFLVgnXp1uykobFR
	Q18LUVdCgQziv0UGG1Ugos5MXTZ9Ik+TmzhC1aYGDulSIJGYOeYbTEx7oE3ah94dIw==
X-Gm-Gg: AZFdTZczeG5YOxYZ5CVl5cvK/2kl1JFvOOUdwPCLNQyJfoZouAhU/2pRBABSa1oI3re
	Do+x0KemVwSBA9r0ns8yUopC+3KQzq2qzAsaq++ApgzxRY7swuZ6rbnCr7bHBb4/JzshPHBlf3E
	myhEU4XF3/IN9N0HBEEk9BZYljRrgE1etd7h1B8vFMELZk9SNKXLMRUP+o7nCveeEzA6966b5M0
	UdSwgDZ99WNAFQKmiOU3SjKwB5vqTgHscVfSsVEG0RjNnxLRDP65ToyG97gz9Oe1gnYTq1PsNcy
	Z3s6o67ZPDNJfnT5PwSW4OGOktjqEtPhAg2MoXdoy5V1sZCowy+UNQCRq2MgMc6vnmQhkzkgumT
	JC4xfaFNl11p5ub9XH1s41o5mf1bVKodLZ3xSGyPqbAV1xbs1Z4c0fljTXal0FCHMf/+Vt5J/4d
	TH8NDvJhqXAozWE7UY58rj2jwfBmF1RWagxWC6lVlG3v7lzuSNTLb6PHwJh22ImLvRocG/wyKGR
	x8M8GrVX0CYIrEFg1KcBDyQ2cOoMJTdRlh3zfckWZReYgzV9tEVbE7/dNIBkkzNutcM5S5gR+rW
	oZwwYf5NjkFsf97+G/7Srv9Bu3IG81MWMWC7zBEestYw4B678Qo/vRbqrIlGqWuko6pnC1kkQZu
	fL7MzEABSW1Za6Alnyxn7Jz38vNOIVpLuYOq64Kgwxmq2GTsqOt8gvi8bFfZpGHIg5xKfGsw/v4
	9YTZJswllCeHLHLITytCsCcQQRfEz/HeqvO9KYAtYpjsM4Flz0damuxOubWshI3wEOeQOtSRwNv
	HriHTW8hOcxD1vIbnQz4/bf6XzRqVuZTeTZKIOboRjNo+tZcJP0ct1OGBdX/LqWuvvOI+Z5vFDP
	kn30Vjot0umcfx8P1GqUPLFrKtehtlbapw==
X-Received: by 2002:a17:907:2d86:b0:c52:1547:76ae with SMTP id a640c23a62f3a-c59ea82a18fmr365411266b.33.1798028486082;
        Wed, 23 Dec 2026 04:21:26 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:25 -0800 (PST)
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
Subject: [PATCH ath-next 7/7] wifi: ath12k: keep the vdev up when the width changes during a CSA
Date: Wed, 23 Dec 2026 13:21:15 +0100
Message-ID: <e1c748643c8dc0b10cebeb3b1910e955ba588be7.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042129_325278_4667EE9B 
X-CRM114-Status: GOOD (  15.55  )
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

ath12k_mac_update_vif_chan() restarts a vdev and leaves it down while a
channel switch is announced, because the beacon for the new channel comes
later. It runs for switch_vif_chanctx(), which ends the countdown, and for
change_chanctx(), which mac80211 also calls when the width of the current
channel context changes, for example for another interface on it.

If that happens during the countdown the vdev is restarted on the old
channel and stays down. The firmware counts down in the beacons, so the
countdown stops and the new beacon that would bring the vdev up again never
comes. The AP is silent until it is started again.

Leave the vdev down only when mac80211 switches the context, or when the
vdev is down for that reason already.

Fixes: 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA finalize to avoid stale beacon")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 8fb5f740271b6..bed0a3df00ce7 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -11883,7 +11883,7 @@ static int ath12k_mac_update_peer_puncturing_width(struct ath12k *ar,
 static void
 ath12k_mac_update_vif_chan(struct ath12k *ar,
 			   struct ieee80211_vif_chanctx_switch *vifs,
-			   int n_vifs)
+			   int n_vifs, bool ctx_switch)
 {
 	struct ath12k_incumbent_signal_interference *incumbent;
 	struct ath12k_wmi_vdev_up_params params = {};
@@ -11968,10 +11968,12 @@ ath12k_mac_update_vif_chan(struct ath12k *ar,
 		 * beacon templates. The beacon content is updated only
 		 * after CSA finalize, so we mark CSA in progress and skip
 		 * VDEV_UP for now. It will be handled later in
-		 * bss_info_changed().
+		 * bss_info_changed(). A change of the current context does
+		 * not end the CSA.
 		 */
-		if (link_conf->csa_active &&
-		    arvif->ahvif->vdev_type == WMI_VDEV_TYPE_AP) {
+		if (arvif->is_csa_in_progress ||
+		    (ctx_switch && link_conf->csa_active &&
+		     arvif->ahvif->vdev_type == WMI_VDEV_TYPE_AP)) {
 			arvif->is_csa_in_progress = true;
 			continue;
 		}
@@ -12066,7 +12068,7 @@ ath12k_mac_update_active_vif_chan(struct ath12k *ar,
 						   ath12k_mac_change_chanctx_fill_iter,
 						   &arg);
 
-	ath12k_mac_update_vif_chan(ar, arg.vifs, arg.n_vifs);
+	ath12k_mac_update_vif_chan(ar, arg.vifs, arg.n_vifs, false);
 
 	kfree(arg.vifs);
 }
@@ -12868,7 +12870,7 @@ ath12k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 
 		group_ar->prev_chandef = group_vifs[0].old_ctx->def;
 
-		ath12k_mac_update_vif_chan(group_ar, group_vifs, count);
+		ath12k_mac_update_vif_chan(group_ar, group_vifs, count, true);
 
 		/* A hit on the old channel is reported before the answer to
 		 * the restart, so none can follow.
-- 
2.53.0


