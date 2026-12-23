Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783F8606A6AA
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 06:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CEcsokaD;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vpOwB5o8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6w5DUpqoSV8w/TU9KNP8eU0Kw01s9/TjBDcdXM62xPY=; b=CEcsokaDGv2rkF
	DTJYEO5fFR8jqshElA9N9agX4P+3xS+opF+m7QNLiBWHSCwZg3Ert8Bnbt1Avfxd/jO1nSz5OOwHY
	TlQej+8/0igHxSkBVJ0dkgdmt0HwGd9oDYHJgOFhruLEa434PPw7f2rHLBYDw+mXxRpeuV9lp1yDs
	u09tneZylUorConbj/J1/oOHzsvjOS4YCp7qmcORlCmQzYrWhuZiPuUsQ1pv+AU34g818WZEWCJXG
	EWC1gCD7gPcqbfhHNBaAcMDZ1TaZ+Lsq/KAogu+NJQuN0LsgR3Z/pXs9+GSVu9F1gdURzs+p8fVnf
	qxpG+fjyHwVq+sncXeGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFz3-0000000CbdL-0UVx;
	Wed, 23 Dec 2026 06:37:57 +0000
Received: from mail-ej1-f42.google.com ([209.85.218.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFz0-0000000Cba3-2MyI
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 06:37:55 +0000
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552e47aa3so214737566b.3
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 22:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007872; x=1798612672; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6w5DUpqoSV8w/TU9KNP8eU0Kw01s9/TjBDcdXM62xPY=;
        b=vpOwB5o8FCXBsiaSwuu/S+gOrEljf64sXCWogLuOqm2xvqg2xyjQ3hq/GsEdIyvcot
         ndmeNn9wSiAQkyLKGouGomyUgAuXvfxQ6jhY5wIBW9gmqx6QppkU0v555xLe5vpESQIV
         WWJ+5yWRZ81C0HrFrXSCstJcma3jew9aWBF2r0eQOEpIOPbB2Sz/BjPQA0dC366luepj
         jA26uTJtxN6IcfT+cF4Gce4hU+lcxZ91wlDhbshw8RMBs2YdYzly+S/SmmnCc2c8NmD6
         d+EaUUjvnF7U3VmfEPupd36eZZtTT/maKpOVVLGBaH/JbfWc1XNtNu1INVrZ5PFWCetF
         EIGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007872; x=1798612672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6w5DUpqoSV8w/TU9KNP8eU0Kw01s9/TjBDcdXM62xPY=;
        b=XoEzxZV3UIN8mNnWRojDNZQphw45KxeFTweGulO1H8ROvUe9rmqLvnrcGzlYnS29qB
         yfZykh1W5qvUxs+o6l1oV1BAkRhkoFMqq5MbzGcJkaw1rPSj6usvZIdSH5C8rOkd5/Zy
         w2EpUcY2zw6iBo1lK5zzU9q9szcHK9R1TAOXb54G+NPdBhQDeEkb5P9aIUr5F/Yaac06
         iMJ3Z/0L18KgCa4yewpxlxNblBDM68IdLzzgN3b/ok5wG23Cp29+bJIwusU/C/o3UFKo
         JfL5L21PIp1g0zIAjR9I7+AaORvaV8WHZSHqKWxmKWiS5AP8LknOkFFJGrBynpUlXLXS
         y9Qw==
X-Forwarded-Encrypted: i=1; AL+hErG3DYozi3pIrd4FGX/xD9IOpKeR/5gLAJ3Hr4hqu8O8dzGIQlH6kERxqjK+iu5lb0BjL0X+D4Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uFlBnZJPlOdEai9zFSPbe+4G3/JvNPIakbBDOV6KFOCgJj29Ao6
	4lRJ9I3GCgnZYueGceP+rK/VWqdjpKkyzga92LqpgdMu9toyqt7VctH82Y6xu5UVNA==
X-Gm-Gg: AZFdTZcXVMh36YMvvhZgRNCHdb2II333/TPlkI0VakhkI9m/xdykGQhPMpUCuD0lSRK
	u/LQlRkq1jOwO5JEXJBGedObnJF02OLecJjL/seAd9lYbcNZIpwub6vU2jVUxo95DqVZuCeO2EI
	HeUk6iKvv87bclCP7yTT2vruW7vA6fgBFDJmI+I4Ip0VKLb1QUDPMUEAL8TmTNDTpuC8Z3M2VsA
	xGgoMPVBsVISt2D5v7o+J3PUXNlFghSJNcPNJWGSKgwWje23z/CDtD0MZQ8vkCl47BajRbkh6qn
	N3Ay+jNGvri8qdxasrxP+e5n9GLjQ5CIT/EGnjzUYJwmSV6t4VoxSmjQh89r208anu3Q4lCSzPa
	jEuTUwchP6dxO/kDaHkXjLnffs3WhEKlso9YEmxLYqAgkYWLCtPsxdnDUlq0kRXB6LpO4gmja2q
	/1FmAgVJpcM86jqLByj24nyrR9bUiEvdJAdtdVlC1QQg41xckXrONxFzRfDlbP0wg3+WkzHV/vP
	BeIA5mp3Ah4dyaGoGEqgCw+TIOtXwgEZCDsAkCt3ziYMjQ09ai6iKUumhiCLRJCjD0lRe5b6mes
	X+/VzqXhxMRqDWqw9+XMrVBGu8UR6UmzDz2h0nZh5T7iZm/JOfjacg1rl4bYZWee/8HdO2jI3Sw
	EJLMydapErvlaNrOuw5dQA7WqdjcDQ//GkfD6r0lf8/xg8AvZ4f+Js5y9XkcKnLI3Gh3OZCiOAV
	VVr5WCk3NDQFBEEYondQmrShKgK+NCVN043VM2Ez64Qwew28EpbStJ1DigX1Ta+NCi1Yb6woKCX
	wibLQq+Tt4+9zEjiNPOAa0pqw341SyWjo4u+WxIPhYk9Y/68q9/I9XyWxBbxHLb40yDaX7TMdzo
	KTnNFS8yJ253LrbrSaGJ3NhCuKE6wX6cKg==
X-Received: by 2002:a17:907:9408:b0:c55:bfd9:921a with SMTP id a640c23a62f3a-c59ea801dbcmr318256066b.9.1798007872244;
        Tue, 22 Dec 2026 22:37:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:51 -0800 (PST)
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
Subject: [PATCH ath-next 4/5] wifi: ath11k: give mac80211 802.11 frames of a station without decap offload
Date: Wed, 23 Dec 2026 07:37:38 +0100
Message-ID: <f16199175cf5d22ef3e8dee82d9475e5bd2e2e03.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_223754_643969_697FF0C6 
X-CRM114-Status: GOOD (  14.16  )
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

With frame_mode=2 ath11k hands the received data frames to mac80211 as
802.3 frames. mac80211 takes those only from a station that can use its
fast RX path, which excludes TKIP, and drops the others. A TKIP station
can connect, but none of its data frames arrive, and a frame with a wrong
MIC is not reported either.

mac80211 tells the driver with sta_set_decap_offload() which stations may
use the offload. Implement it, and give the frames of the others, and
those with a wrong MIC, their 802.11 header back.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h  |  1 +
 drivers/net/wireless/ath/ath11k/dp_rx.c |  6 ++++++
 drivers/net/wireless/ath/ath11k/mac.c   | 13 +++++++++++++
 3 files changed, 20 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 23ac48920c442..20ae0683a19a3 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -571,6 +571,7 @@ struct ath11k_sta {
 #endif
 
 	bool use_4addr_set;
+	bool decap_offload;
 	u16 tcl_metadata;
 
 	/* Protected with ar->data_lock */
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 429a3deda054c..2ed46c7c30cf8 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2390,6 +2390,10 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			ether_addr_copy(peer_addr, peer->addr);
 			check_sa = true;
 		}
+		if (decap == DP_RX_DECAP_TYPE_ETHERNET2_DIX && peer->sta &&
+		    rxcb->is_first_msdu &&
+		    !READ_ONCE(ath11k_sta_to_arsta(peer->sta)->decap_offload))
+			rxcb->eth_native = true;
 	} else {
 		enctype = ath11k_dp_rx_h_mpdu_start_enctype(ar->ab, rx_desc);
 	}
@@ -4238,6 +4242,8 @@ static bool ath11k_dp_rx_h_tkip_mic_err(struct ath11k *ar, struct sk_buff *msdu,
 	status->flag |= (RX_FLAG_MMIC_STRIPPED | RX_FLAG_MMIC_ERROR |
 			 RX_FLAG_DECRYPTED);
 
+	/* mac80211 reports the error only for an 802.11 frame */
+	rxcb->eth_native = rxcb->is_first_msdu;
 	if (ath11k_dp_rx_h_undecap(ar, msdu, desc,
 				   HAL_ENCRYPT_TYPE_TKIP_MIC, status, false))
 		return true;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 558c2cf6646e3..7aad00d3ff179 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5323,6 +5323,14 @@ static void ath11k_mac_op_sta_set_4addr(struct ieee80211_hw *hw,
 	}
 }
 
+static void ath11k_mac_op_sta_set_decap_offload(struct ieee80211_hw *hw,
+						struct ieee80211_vif *vif,
+						struct ieee80211_sta *sta,
+						bool enabled)
+{
+	WRITE_ONCE(ath11k_sta_to_arsta(sta)->decap_offload, enabled);
+}
+
 static void ath11k_mac_op_sta_rc_update(struct ieee80211_hw *hw,
 					struct ieee80211_vif *vif,
 					struct ieee80211_link_sta *link_sta,
@@ -9960,6 +9968,7 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 	enum ieee80211_ap_reg_power power_type;
 	struct cur_regulatory_info *reg_info;
 	struct ath11k_peer *peer;
+	bool decap_offload;
 	int ret = 0;
 
 	/* cancel must be done outside the mutex to avoid deadlock */
@@ -9973,7 +9982,10 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 
 	if (old_state == IEEE80211_STA_NOTEXIST &&
 	    new_state == IEEE80211_STA_NONE) {
+		/* Not repeated when mac80211 adds the station after a recovery */
+		decap_offload = arsta->decap_offload;
 		memset(arsta, 0, sizeof(*arsta));
+		arsta->decap_offload = decap_offload;
 		arsta->arvif = arvif;
 		arsta->peer_ps_state = WMI_PEER_PS_STATE_DISABLED;
 		INIT_WORK(&arsta->update_wk, ath11k_sta_rc_update_wk);
@@ -10105,6 +10117,7 @@ static const struct ieee80211_ops ath11k_ops = {
 	.set_rekey_data	                = ath11k_mac_op_set_rekey_data,
 	.sta_state                      = ath11k_mac_op_sta_state,
 	.sta_set_4addr                  = ath11k_mac_op_sta_set_4addr,
+	.sta_set_decap_offload		= ath11k_mac_op_sta_set_decap_offload,
 	.sta_set_txpwr			= ath11k_mac_op_sta_set_txpwr,
 	.link_sta_rc_update		= ath11k_mac_op_sta_rc_update,
 	.conf_tx                        = ath11k_mac_op_conf_tx,
-- 
2.53.0


