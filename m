Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE9D606A69E
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zdlF7WUc;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wBqFbVQ+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VJ/DJUWGdn0PHQY/GDFdDEt3hJG/SBwJc/vesI7KDIY=; b=zdlF7WUcPWpOBW
	VAVaKdwes4UubHs2cN1Xf7asO4bjPAxVfDx7qtbSbevUuuGLXqx9JYYcWV4T5miEn5dFYD9KIF1Ot
	3cA/STdmda3r5gberb0e+b6Q2I16tvc6qFam5glz/B8RRVEtRN5v3Vd4eM/D9TSpRuqYUnsW9u3Uy
	fWIYV7zEdp9MKzA8R68/OCv+i9z2Ixr7vIYcNLBJ13W4se9JAdqA4eePO7S6cFs6uax6r7zNNFIxi
	mSeTCcy6i+n61DtsGLC+STLkR+1jl/A+mbDgYPmLgTmSPviaeGYF4GNGtgvb9mNmjokKpZHUH8CdO
	AgjapkmY2fF0eN9qkHRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZi-00000002JOJ-1bIC;
	Mon, 28 Dec 2026 13:15:42 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZe-00000002JJ5-1Z0b
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:40 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c5678b92ac1so638910066b.0
        for <ath12k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463737; x=1799068537; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJ/DJUWGdn0PHQY/GDFdDEt3hJG/SBwJc/vesI7KDIY=;
        b=wBqFbVQ+MpPhiqiP+7HDX+OK6yUnUR/7eXte3Lc49zouejw7Y04ON8nkGR2amapAa+
         CpOHu5UGraC6/n2UETpqDkAKCrvtZC0uixFxgsvSM9TLcBZCgq2aLEvLrqsdkrFmcxND
         Bl1xfHGQol5DFcDb+0GlW+h1AZBaKAk0mHl0trBF9XE/KSUBFZryIQgOk4rQoMFEiKOM
         MTCP0V3tvnkroNff2xHkEb3gOvs/4KaQ314GIhXXdLSHW0iNzf+RIlFfwF1sXayyDS2f
         8OrZXWL31Gt0LilxWEuMI9NX2AWNEEusXRJ0aS/QKNYLr4RUH55g1MxltrPgZXWzl2JV
         mBAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463737; x=1799068537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJ/DJUWGdn0PHQY/GDFdDEt3hJG/SBwJc/vesI7KDIY=;
        b=zwZ4cZOLNBmk1aqjqIY6+qPNbYpgxxryQxiNooxGxNSDzQeVEY+NTkaExKClY6mSRi
         kTT2lYCeLQxNZozyTSy7HLI0EkK1J2fBY/03qRhKgPk6SFWfr8I59jH20cmTG9T5HVbF
         tlRQE57Yne6WLP+KCadGvF/fZFUGXo6IhMAFh0ob/YLvvyhv66IyVnXLTB04XSSfBDW2
         TAtuSawhv0b+LagY+QHZT0mFgKuUc32qqEPfhl+Gi6h/bMU5zWJKEpn1MBXKQrbi1umi
         ufs+cSic2Yfvby4jw8Ja7AWwDS9U5NWnXDQvxxJmhdmucFYZ7qV9bByI3FrrdUD5vWMr
         SAXA==
X-Forwarded-Encrypted: i=1; AL+hErGsx63MAWoxr5vUIqgFmu26/xEHK41UUYSXIK6fUcHjNNqvlPrjj3Rvjvpupz/SPBznMDMUmgI=@lists.infradead.org
X-Gm-Message-State: AB4q+uHq2ZuAnndgIwRaRUAHNz4O+WQ6UWxgsstGgcpAItVPzYFtFivN
	DH7ifRL41asCSaWFCHmWnsc3Zk6Ergeq9NMTAZaqF3ze1uW/x/xwc5E+0gTa1CFERA==
X-Gm-Gg: AZFdTZczwZsGHHvkDDLRZqB5PfkdvsENnOlK57m98ZMiT/F273PHEbfiedGlKF6nXDL
	yVfM20LU7tnEv2PGa2CrOo4DWFHVKac/NuZVIhClySTR9GnhV3kEzMi3kMQVZH5jFx3Osiw9UXY
	DFCuJxj+/fpsMdzTOzbVOjBAbgBt07lUWqGy3yF16c5PUOFFlhaIs1cZyOVQ1JQmz0rEmyiRirr
	JqsroNLaZePwQZjjzKzp/EVkDu+4AE4iktAatIl+2bb7gt2ExVTvCA+xh8I50a/5akYWsSQaNoL
	xh53f5dJT0cO8Icl7zh/CxVsmS27BEDG1/rAZ0GuA6Ch/BcVBn1vyzp25ZpH1agDyJ9CHKMlgb8
	P4qLqTbQKO1ojM6PZknUKif+vc1anRIAFwVuzwweC4pPXxq+gjHAy8b1mScskonHK61zx2s6m9W
	U6YAq+PH/BwOkzTPIdXlHFb6t1buQpcGNcCkToFCzbrVC/z4KUQ8+w3NQh9DHcArw2ivuAZ39A5
	uhENAGyAwJspsVwoxlzSRQ3ZcqEynlz+eBxokCdtJsbzn9G+1PCjRpsg5sYHPrXCL3cHuf2KgHa
	P1ppMdvyiEq/dRMTh4XULaZe809tQuOXj8gsNwjVLA6aEBLp2QJ2ZKD//xdnJj9oS7tUxyAFvip
	/II4G6SenAo+934Gtog5Edi3ML1r2fvhH+8GhDOG3halxUX1WB11KxWcXZmKvXDjHKwnDuyHNSD
	wA0xPqKcCESKPOAXmk9QCVTHBOipqhMtBv2fttrbDb9KPWOKzAeHFaHD0zP+D2LbfUHdt8i3qHt
	YNU+xu9gnuxhcHVs7DHNs7HB7eL9gawzIf5siWULCpCfE4dJCEarKO8VcvI8VnhBebptDWpbLNs
	sWD7v1Fc5JbOSIYTfWB1lI2pYYeCbYD69itWMz1LQTp/GvHFVMSM3jJZRwqDGnsfDLm1YtF8prL
	HonR4QLjd
X-Received: by 2002:a17:907:859c:b0:c56:9465:ea0d with SMTP id a640c23a62f3a-c59ea5fd6f6mr1101504466b.4.1798463736757;
        Mon, 28 Dec 2026 05:15:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:36 -0800 (PST)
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
Subject: [PATCH ath-next 03/12] wifi: ath11k: keep the TX power limit of a station over a restart
Date: Mon, 28 Dec 2026 14:15:23 +0100
Message-ID: <c24d5ac8418c977f32ea08de5c751b61ed827555.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051538_432374_81E2A7DB 
X-CRM114-Status: GOOD (  15.54  )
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

User space can limit the TX power towards a station ("iw dev <dev> station
set <mac> txpwr limit <dBm>"). mac80211 passes the limit on once, when it
is set, and ath11k sends it to the firmware as a parameter of the peer.
After a firmware restart mac80211 adds the station again, but does not
repeat the limit. The new peer is served without it.

The limit is still in the station data of mac80211. Send it again when the
station associates.

Fixes: 64f1d7e94daa ("ath11k: add support for controlling tx power to a station")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 60 +++++++++++++++++----------
 1 file changed, 37 insertions(+), 23 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index e2948463cd595..013647eb41cde 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3105,6 +3105,32 @@ static bool ath11k_mac_vif_recalc_sta_he_txbf(struct ath11k *ar,
 	return true;
 }
 
+static int ath11k_mac_set_sta_txpwr(struct ath11k *ar, struct ath11k_vif *arvif,
+				    struct ieee80211_sta *sta)
+{
+	s16 txpwr = 0;
+	int ret;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (sta->deflink.txpwr.type != NL80211_TX_POWER_AUTOMATIC) {
+		txpwr = sta->deflink.txpwr.power;
+		if (!txpwr)
+			return -EINVAL;
+	}
+
+	if (txpwr > ATH11K_TX_POWER_MAX_VAL || txpwr < ATH11K_TX_POWER_MIN_VAL)
+		return -EINVAL;
+
+	ret = ath11k_wmi_set_peer_param(ar, sta->addr, arvif->vdev_id,
+					WMI_PEER_USE_FIXED_PWR, txpwr);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to set tx power for station ret: %d\n",
+			    ret);
+
+	return ret;
+}
+
 static void ath11k_bss_assoc(struct ieee80211_hw *hw,
 			     struct ieee80211_vif *vif,
 			     struct ieee80211_bss_conf *bss_conf)
@@ -3161,6 +3187,10 @@ static void ath11k_bss_assoc(struct ieee80211_hw *hw,
 		return;
 	}
 
+	/* mac80211 does not repeat the limit after a firmware restart */
+	if (ap_sta->deflink.txpwr.type != NL80211_TX_POWER_AUTOMATIC)
+		ath11k_mac_set_sta_txpwr(ar, arvif, ap_sta);
+
 	ret = ath11k_setup_peer_smps(ar, arvif, bss_conf->bssid,
 				     &ap_sta->deflink.ht_cap,
 				     le16_to_cpu(ap_sta->deflink.he_6ghz_capa.capa));
@@ -4938,6 +4968,10 @@ static int ath11k_station_assoc(struct ath11k *ar,
 	if (reassoc)
 		return 0;
 
+	/* mac80211 does not repeat the limit after a firmware restart */
+	if (sta->deflink.txpwr.type != NL80211_TX_POWER_AUTOMATIC)
+		ath11k_mac_set_sta_txpwr(ar, arvif, sta);
+
 	ret = ath11k_setup_peer_smps(ar, arvif, sta->addr,
 				     &sta->deflink.ht_cap,
 				     le16_to_cpu(sta->deflink.he_6ghz_capa.capa));
@@ -5279,32 +5313,12 @@ static int ath11k_mac_op_sta_set_txpwr(struct ieee80211_hw *hw,
 {
 	struct ath11k *ar = hw->priv;
 	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
-	int ret = 0;
-	s16 txpwr;
-
-	if (sta->deflink.txpwr.type == NL80211_TX_POWER_AUTOMATIC) {
-		txpwr = 0;
-	} else {
-		txpwr = sta->deflink.txpwr.power;
-		if (!txpwr)
-			return -EINVAL;
-	}
-
-	if (txpwr > ATH11K_TX_POWER_MAX_VAL || txpwr < ATH11K_TX_POWER_MIN_VAL)
-		return -EINVAL;
+	int ret;
 
 	mutex_lock(&ar->conf_mutex);
-
-	ret = ath11k_wmi_set_peer_param(ar, sta->addr, arvif->vdev_id,
-					WMI_PEER_USE_FIXED_PWR, txpwr);
-	if (ret) {
-		ath11k_warn(ar->ab, "failed to set tx power for station ret: %d\n",
-			    ret);
-		goto out;
-	}
-
-out:
+	ret = ath11k_mac_set_sta_txpwr(ar, arvif, sta);
 	mutex_unlock(&ar->conf_mutex);
+
 	return ret;
 }
 
-- 
2.53.0


