Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1295F60A6F6E
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VaTiExsr;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=X2qyAUFJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R5k8EIvzb6RD+vfVEfvH52+WVV99A4RXtwbLrR9LNiE=; b=VaTiExsrQ6ZfDl
	WPh9CraThj6Bwy4BqqO0Zm+XgRBvgJ1Kb6hqjc4etrZTvHMd/Z63O/ltRY7uNcT5Y4AxhuTP0ULxA
	r7l64fKXcmno1jXWdTverVu6E4ZnT1XpUDBRa+4JubA/o0BjBUNVVFusYyAkwc/tPmmL8VNko4p3I
	Fra1q/zafpGRm6V7H8FWcihX6OEr2H7xIM8yxwhKNFk8xvSnkQvhVUgKaC/gN2GDrRVjerk/QEhAD
	gy5ipgLa7QhBsBL8/PvHCzCm8wXFn7kzsyyvTz1TAjuQpEGqqN71DJVuxYjIhbzlh+s1S/QSNX0LG
	HM14HvLkudwBrnzcCewg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZq-00000002JhT-2zWh;
	Mon, 28 Dec 2026 13:15:50 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZj-00000002JOB-40ez
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:45 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c598e3634b5so902443566b.1
        for <ath12k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463742; x=1799068542; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5k8EIvzb6RD+vfVEfvH52+WVV99A4RXtwbLrR9LNiE=;
        b=X2qyAUFJd5hFUMiOGRJQG3zwbcdKFM36Bmg3qfliLUlAnQxSoBva/XYOLCA1vCM+gk
         QFAB2dhWRpHlI+oj++QthX2waAi+Gaw2yDbKYyJSZ3hE8kPDCf3r4DrMZ4+KF41KWfax
         Vr994Bem9H+u7StnIr5/JNhjqFj6zgGjtosLGn7RvP3OYVDb9rsQEMxKY7dTfsdes/Hj
         UNVBDeSl23v9aOcwLO6kTG8WjL4HiSLcffxDQT19GWCOCuQcoQP/JwslzfC9mjgeVAVj
         khNcDXSR8l2Xi6oPSKZYQocXqXQP92enIQBBCD/Aiz4Hd5+VV1kq8fNS+ZHGeshoicOA
         Q/+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463742; x=1799068542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R5k8EIvzb6RD+vfVEfvH52+WVV99A4RXtwbLrR9LNiE=;
        b=m7IpYLVcVqrHR2/vBab7cZhXUA/Zd2oB7vg2DI/QAUJRcweP8acbTGr0WluR+20mz6
         yNsbZbOI9g0N9CKZKE6Kd1PYBmN7q5Rt4Wyv6uZMJCCy+r2f/R10bBr8DC+qop2blJj3
         qejyv59ohMpkpoA5S/4B+sJP44v0Aa6c/cdOX7y0lFOLoQcX1q5VpMz/JixVZ78uwvw2
         x20N96Tf0AV9JTbBPZgJWnkFwXjsf9sGGO3BNSHHAuIbTebUQkdi5pDeTM07tOGMeVfd
         GwCbE9r0oAIODjisRX0D6tBusW9helYaz2bNbfPbK2VfFYGlNOvV2Lrgq9Y5lXhS4nvv
         oVDQ==
X-Forwarded-Encrypted: i=1; AL+hErHL/IFPatZuvcha2kl84j1CkuuGy1RjksnIXKSxc/CxcTYClVasbUNnjnl/CXPDURqDCu3+bEM=@lists.infradead.org
X-Gm-Message-State: AB4q+uFANk2NaxpehpuJi6Sd9a29QiezAp+8pAE7r0BFtO+CQg/Nc5RZ
	nYWeMscVaDTCFbyD1k4Ewghf6tEtynH+qoUGZX7PKCokpr3YpfDtmAOTNmngQuvE3g==
X-Gm-Gg: AZFdTZegNit2hfG0glmInE7Yqa4WkqR6PfSkSaL5QWr/OenZUkMUOO6QVkNTt/C9HdM
	6Q98L8V2UZwgc2cB0v8MYdsVjAMKKzKhFW4j5czaB94xRZqPxj+izCLOHmQM/kiL2p1gslp8dvo
	5sK/EcySqnQ6YvyfhS5bEotVHaDyUNHYUc5+P8uvvPZYDC6p+O+qtPRzG8MhnmqOwcQYzp3Y4Q1
	egasq4K9B9Ye9eFcrv0vJ+8iVdG5tIysFdYcPtYKeKamZIfzKXF0wZpFGEatnmgkUkYMeSYH9dA
	62eWPKcsHHsWrOEC0iN6n8DPS0eH4IIWAisrDh3u4pnxmKolulgGW+qz1/XZE5uiTJQs5VSCVzl
	viTruaUDhaCesG5aostcaQV5nWDlGwgSVu/diuIwoCh3ROqG8mOPgOJde4o47LoumuPiPSjo/K3
	ExiDOCI1jq9jWs9dapKt/ghXgo4WoBfEppza5WcwrcMlPUe4jELiEGg2ZVDCavpJJBIgbZAylGl
	XK7162C6t87gxv4Fk8PPa06bijF9zKJa7IHV/casBbOhk8fQKEbrXsBe+GWAqpZmq+ISGIYlQ1E
	yH5HomdzxjoK4fhy+JSJdmtQ14PPKhocuiTVES3ZK73EFQVdQSbkY5jw8IVdbk1yNQmDpAprk3K
	BqvxIKwkctU+nzvyk/+xcxWIEQy4+c8cp/Cr7O3rdp3+oSXn8jiiC6ltZBgRbiwsTW6fXJxHzsO
	MeDOGbhPZnJcZF7/9XrQiD4EiSht7OzRoFj5IFdSM2c425I2ByFN7+jb8PEsB8MDTK3U5DpJYZ+
	FLV2sEZ8IQ8zifueZJlpZ4MfUFGsKnqP5zDj5+7y2iP6iDRv4YsE0PAE0FEVt6Ys+ADEliXJWuT
	k79EcaoABnpM815R2E4YZAOcRwOHR/2chfOtJUjZSbniwfNduCbw9COm1nAFCOw14KCyDg0uvIo
	4tFWxI8OO
X-Received: by 2002:a17:907:d405:b0:c55:90dd:4ab9 with SMTP id a640c23a62f3a-c59ea5fc976mr1123005666b.5.1798463741482;
        Mon, 28 Dec 2026 05:15:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 08/12] wifi: ath11k: keep the HE settings of a BSS over a restart
Date: Mon, 28 Dec 2026 14:15:28 +0100
Message-ID: <da74f31a944438a4bfe0cd8f2002fdd2a2903dca.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051544_032269_A49C7E2A 
X-CRM114-Status: GOOD (  11.68  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 passes the BSS color, the OBSS PD thresholds, TWT and FILS
discovery or unsolicited probe responses to the driver when an AP starts
or when they change. ieee80211_reconfig() repeats none of them after
a firmware restart, and the new firmware does not know them. The AP then
sends its HE frames without the BSS color its beacons announce, and it
has lost spatial reuse, TWT and, on 6 GHz, the frames that make it
discoverable. As a client, BSS color collision detection and TWT are
gone.

mac80211 still holds all of them in the BSS configuration. Take them
from there while the interfaces are added again.

Fixes: 6d293d447670 ("ath11k: add TWT support")
Fixes: 3f8be640077a ("ath11k: add spatial reuse support")
Fixes: beb2f77297b0 ("ath11k: add handling for BSS color")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 29 +++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 0dd59651880fc..9d1e15aa6c876 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3554,6 +3554,32 @@ static bool ath11k_mac_supports_station_tpc(struct ath11k *ar,
 		chandef->chan->band == NL80211_BAND_6GHZ;
 }
 
+/*
+ * The settings of a BSS that mac80211 passes when they are made or change, but does
+ * not repeat after a firmware restart.
+ */
+static u64 ath11k_mac_bss_lost_on_restart(struct ieee80211_vif *vif,
+					  struct ieee80211_bss_conf *info)
+{
+	u64 changed = 0;
+
+	/* the setting is one of the radio, leave it alone when this BSS has no TWT */
+	if (info->twt_requester || info->twt_responder)
+		changed |= BSS_CHANGED_TWT;
+
+	if (vif->type == NL80211_IFTYPE_AP && info->he_support)
+		changed |= BSS_CHANGED_HE_OBSS_PD;
+
+	if (info->he_bss_color.enabled)
+		changed |= BSS_CHANGED_HE_BSS_COLOR;
+
+	if (info->fils_discovery.max_interval ||
+	    info->unsol_bcast_probe_resp_interval)
+		changed |= BSS_CHANGED_FILS_DISCOVERY;
+
+	return changed;
+}
+
 static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 					   struct ieee80211_vif *vif,
 					   struct ieee80211_bss_conf *info,
@@ -3576,6 +3602,9 @@ static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 
 	mutex_lock(&ar->conf_mutex);
 
+	if (ar->state == ATH11K_STATE_RESTARTED)
+		changed |= ath11k_mac_bss_lost_on_restart(vif, info);
+
 	if (changed & BSS_CHANGED_BEACON_INT) {
 		arvif->beacon_interval = info->beacon_int;
 
-- 
2.53.0


