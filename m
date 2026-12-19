Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5007E606A33C
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 06:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R/zeklSq;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nQAJBOg3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YDn67L4A8qlyld0tWrC+ekMK+LsbKOpW8pHvO1QOM2E=; b=R/zeklSqqtvvEm
	ldGQefpiqgQ8zhSSEyu08i8InIppM57071HgtAGU2um+D5AUa588gfXTJq1BvPiHTnMeL8TuINQOa
	cwgkY9tADTZD/KgaqSuslKHEO2Ef30rxXyRGmfVjoDJiBO2z5Jj5VqTIPSpuKF4JSeyfrmIvb4Zfx
	xZ5H3CSmvLmVh6uS8WfVWW1hhE+Xb8q6KfVo9yfE1dajCIpTjGZI+DA+qUrJfVQ37Ihj2+FEJ/JmX
	OhcT+q9UIn9XlnvL837IFkPKCaJUYlcvUorqO6Ds5wqXDygm8Yg5sro8LrdIPnn46dTVXZ+a/Hswf
	QtV3l1KwuIKpCjrbOPZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenVK-0000000494M-15Th;
	Sat, 19 Dec 2026 06:01:14 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUO-000000048L2-1VIV
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:22 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c526cd606f0so406396666b.3
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660015; x=1798264815; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YDn67L4A8qlyld0tWrC+ekMK+LsbKOpW8pHvO1QOM2E=;
        b=nQAJBOg31A+bP6dMyWNs0nB+gJHk/+Nhip4T3SK5rcKHlblasOYn0UIGghxfQ3NR9g
         j0nZ4dFIeYBy6YFMJws6C4IotqP8Bg1gHDzKzbRgWuHKb1K8G/ZZX7lAuAWmobntgMwx
         sq1NoqlDHt9wU6U6sJsy23wJ2Z805rmxCy5RGdgzQ2bX1a9tKdXAo3+EBL/18G4wbyc+
         B/3Fje0xY2Fmwu2mac9/mavWswDplQ6FolnOJkrr+fEoeV8fTwKNLvuzhJEbOU2m6Fja
         pwg2Xv5sJpbqj7IUt14bVIBknL3OVqpEUxnlT5LqJJTkbb26eAqOd2ZiOMUq1V2aSwpg
         EsPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660015; x=1798264815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YDn67L4A8qlyld0tWrC+ekMK+LsbKOpW8pHvO1QOM2E=;
        b=GjWRbMIFZWfg7oVQ8MpCNY3K252tBFjjDl1XQ0T79fWhbva5BMSKRENh2ZeHX4lRGa
         MtiorwMttx7m1nR0cbGjQnI7DnC9B8bxdHGHH7OKEPqiPQFZw6+tWYsYWB2lUzXDLMkB
         EPh94ut8ud/HqnUB9IMTU7RvfKKmR2o1WwEfdy3nm8+0g9pHKMwPHdP5D53BWdTygXKt
         RMbcTrIzWzm9n09kM0iAU6n7Ft9/rNkytQrGLt63l7PUdV3G3Ihrs47sMOP+1Rl2L1PA
         2CIqgMqzEaIvhOEatvJd8Vu26RmpwXL7NfBcDioj3bFro36Phg19d8jl5+91niiKzev2
         r9Zg==
X-Forwarded-Encrypted: i=1; AL+hErGvJmSTk1B1z7dLqqk88KsorHYJoRNPbwAgMl/tAWyjHXjyOHgYKhCmVgYnv0ox1b0QqIWuGZs=@lists.infradead.org
X-Gm-Message-State: AB4q+uGrlFuETRIlH0o5I5To/JCudUetS+akB5BSKtAMsTe01xvaAGgQ
	BySlfV8kAd+8OoNNMWchKhi9KcIp+Y6JStALgS3qg2MhIKLNINhQGerAST5mu0guCA==
X-Gm-Gg: AZFdTZfn695nYJh/E4NVAnxLAGiVmWeTjBqKMGIJZC/M23OEJEMRnuE28FMB+GvPxIB
	Frfnaew/kXGsAtRW7VCKGkZC16r+ktv4aIIT7huTOA35YSvvQMQGA7NlmerwRk6fHZxN9/Peo7K
	AhJ7HuUz1U5U/JTbrXiTt+dGQRqrY3N4lSWnzcgkJPuICX7qVqk9/Xb1wo79Fj0u4Mh1Snj7Kc5
	nCR/Lu3V6pDb/Wes+9jI0AFEGkL4C822GQ49qEbIfOZwIMQz3km3y28HZfagp5iL8c7vkSW5OFY
	0Fc/9wm8PS+6VP7crm+3mqzWeBZ8cMPiZ/FareW1MEHeNtNcoxB0tAPMg1byBtgQn46Wga/9cj2
	fijEtbkvRwdq8+zwHYCMKxWO8eEFfmqGxROXidbwIUw+eJLkybJl98gngyLxl7IlwU+6zd0I0Y0
	GFRdB2E7VEKARBvSm6U1C1IyRQErrZ2NqgU/91VauKlD/S2aqV/YScTbiFxwVATiP5wa7te4aA7
	ERPFEfvE3I22HF18pUZYP0Jmeru5RGOuxwXEfiU6bAcTk0HrNAEhrN80aleun2rWwrthZVXne4J
	nXMHNW1Yn1dqVLtxRU7YPf+9MVKrDq7FyRkcyKobUf1BwptUWMW/PMGqDjIMR70vjCcDkK+0qXf
	JrpktS1nRbVykiAzo3Am9sfEqP1GIGto1f4IqensHLSo0Xv/0t/Nlj447k8M68b5lkDGB6tzdwU
	cTCQjurT1S1C/1XEweAEGYfwNn7Dp4cujnKgSI4rowoWbP0Tf5mS4fIOrL0FSn0/3SKTAGXS3CI
	ezMZz/gMnyTKKa63e/WZdPD3p+YLuly02i3O22nfwg0XnkkWwo+/8re1CBkepvGvpKafGfvR3Mz
	U/Zy7G7drkfkpKRjaisGAu1KnkTLYFAORA==
X-Received: by 2002:a17:907:9443:b0:c55:8652:d13b with SMTP id a640c23a62f3a-c599c655826mr30041866b.16.1797660014629;
        Fri, 18 Dec 2026 22:00:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:14 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 08/15] wifi: ath11k: do not fail a station state change down the list
Date: Sat, 19 Dec 2026 06:59:49 +0100
Message-ID: <20261219055956.3803827-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220018_988936_CF2B968D 
X-CRM114-Status: GOOD (  25.45  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 moves a station down its states whatever the driver returns,
and it warns when the driver fails such a change ("Driver is not allowed
to fail if the sta_state is transitioning down the list", and
WARN_ON_ONCE() in __sta_info_destroy_part2()). ath11k_mac_op_sta_state()
returns the error of the peer delete for NONE to NOTEXIST and of the
disassociation for ASSOC to AUTH. These fail whenever the firmware does
not answer, for example with -ESHUTDOWN from the WMI layer while the
firmware is down for a recovery, or after the WMI timeouts of a crashed
firmware that is not being recovered, so a station that leaves then
triggers the warnings.

Both branches tear down the host's state for the station whatever the
firmware returns, except for two early returns. On a vdev_start_delay
device, ath11k_mac_station_remove() returns before it frees the rx tid
queues, deletes the peer and frees the station's stats when the early
vdev stop fails; mac80211 frees the station all the same, so these leak.
ath11k_station_disassoc() returns before it clears the peer's keys when
the RTS/CTS protection update fails. Log both failures and go on, and
return 0 for a change down the list; the warnings still say what the
firmware failed.

The firmware needs the BSS peer to handle a vdev stop, as found in
commit b4a0f54156ac ("ath11k: move peer delete after vdev stop of
station for QCA6390 and WCN6855"). When the early vdev stop fails while
the firmware is up, keep that order: delete the peer after the vdev stop
that ath11k_mac_op_unassign_vif_chanctx() sends, through
ath11k_peer_delete(), and keep it until then without the station that
mac80211 frees. If that vdev stop or the delete fails, drop the host's
entry for the peer as ath11k_mac_op_sta_state() does for a peer that
failed to go.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: with the firmware up, delete the peer after the vdev stop when the
    early stop failed; drop the duplicate warning (Sashiko). A failed
    deferred delete drops the host's peer entry.

 drivers/net/wireless/ath/ath11k/core.h |   3 +
 drivers/net/wireless/ath/ath11k/mac.c  | 103 +++++++++++++++++++++----
 2 files changed, 92 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 2f7fd664346e5..6fdffaaea95a4 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -416,6 +416,9 @@ struct ath11k_vif {
 	struct ath11k_rekey_data rekey_data;
 	u32 num_stations;
 	bool reinstall_group_keys;
+	/* BSS peer whose firmware delete waits for the next vdev stop */
+	u8 deferred_peer_addr[ETH_ALEN];
+	bool deferred_peer_delete;
 
 	struct ath11k_reg_tpc_power_info reg_tpc_info;
 
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 4b19d6b0a24f2..4e630a19f3ff9 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -4979,9 +4979,8 @@ static int ath11k_station_disassoc(struct ath11k *ar,
 
 	if (!sta->wme) {
 		arvif->num_legacy_stations--;
-		ret = ath11k_recalc_rtscts_prot(arvif);
-		if (ret)
-			return ret;
+		/* warns on failure; the keys are cleared in any case */
+		ath11k_recalc_rtscts_prot(arvif);
 	}
 
 	ret = ath11k_clear_peer_keys(arvif, sta->addr);
@@ -7984,6 +7983,54 @@ static int ath11k_mac_start_vdev_delay(struct ieee80211_hw *hw,
 	return 0;
 }
 
+/* Delete the BSS peer that ath11k_mac_station_remove() left for after the
+ * vdev stop, if the vdev did stop.
+ */
+static void ath11k_mac_deferred_peer_delete(struct ath11k_vif *arvif,
+					    bool vdev_stopped)
+{
+	u8 *addr = arvif->deferred_peer_addr;
+	struct ath11k *ar = arvif->ar;
+	struct ath11k_base *ab = ar->ab;
+	struct ath11k_peer *peer;
+	int ret;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (!arvif->deferred_peer_delete)
+		return;
+
+	arvif->deferred_peer_delete = false;
+
+	if (!vdev_stopped) {
+		ath11k_warn(ab, "vdev %i not stopped, peer %pM not deleted\n",
+			    arvif->vdev_id, addr);
+	} else {
+		ret = ath11k_peer_delete(ar, arvif->vdev_id, addr);
+		if (!ret)
+			return;
+
+		ath11k_warn(ab, "failed to delete peer %pM after vdev %i stop: %d\n",
+			    addr, arvif->vdev_id, ret);
+	}
+
+	/*
+	 * The station is gone: drop what the host keeps of its peer, as
+	 * ath11k_mac_op_sta_state() does for a peer that failed to go.
+	 */
+	mutex_lock(&ab->tbl_mtx_lock);
+	spin_lock_bh(&ab->base_lock);
+	peer = ath11k_peer_find(ab, arvif->vdev_id, addr);
+	if (peer) {
+		ath11k_peer_rhash_delete(ab, peer);
+		list_del(&peer->list);
+		kfree(peer);
+		ar->num_peers--;
+	}
+	spin_unlock_bh(&ab->base_lock);
+	mutex_unlock(&ab->tbl_mtx_lock);
+}
+
 static int ath11k_mac_stop_vdev_early(struct ieee80211_hw *hw,
 				      struct ieee80211_vif *vif)
 {
@@ -8530,6 +8577,7 @@ ath11k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		return;
 	}
 
+	ret = 0;
 	if (arvif->is_started) {
 		ret = ath11k_mac_vdev_stop(arvif);
 		if (ret)
@@ -8539,6 +8587,8 @@ ath11k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		arvif->is_started = false;
 	}
 
+	ath11k_mac_deferred_peer_delete(arvif, !ret);
+
 	if (ab->hw_params.vdev_start_delay &&
 	    arvif->vdev_type == WMI_VDEV_TYPE_MONITOR)
 		ath11k_wmi_vdev_down(ar, arvif->vdev_id);
@@ -9908,27 +9958,44 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 {
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
-	int ret;
+	struct ath11k_peer *peer;
+	int ret = 0;
 
 	if (ab->hw_params.vdev_start_delay &&
 	    arvif->is_started &&
 	    arvif->vdev_type != WMI_VDEV_TYPE_AP) {
 		ret = ath11k_mac_stop_vdev_early(ar->hw, vif);
-		if (ret) {
+		if (ret)
 			ath11k_warn(ab, "failed to do early vdev stop: %d\n", ret);
-			return ret;
-		}
 	}
 
 	ath11k_dp_peer_cleanup(ar, arvif->vdev_id, sta->addr);
 
-	ret = ath11k_peer_delete(ar, arvif->vdev_id, sta->addr);
-	if (ret)
-		ath11k_warn(ab, "Failed to delete peer: %pM for VDEV: %d\n",
-			    sta->addr, arvif->vdev_id);
-	else
-		ath11k_dbg(ab, ATH11K_DBG_MAC, "Removed peer: %pM for VDEV: %d\n",
-			   sta->addr, arvif->vdev_id);
+	/*
+	 * The firmware needs the BSS peer to handle a vdev stop. If the early
+	 * stop failed while the firmware is up, the peer is deleted after the
+	 * stop in ath11k_mac_op_unassign_vif_chanctx(). Until then it stays
+	 * without the station, which mac80211 frees once this returns. A
+	 * firmware that is down has no peers left to delete.
+	 */
+	if (ret && ret != -ESHUTDOWN) {
+		ether_addr_copy(arvif->deferred_peer_addr, sta->addr);
+		arvif->deferred_peer_delete = true;
+
+		spin_lock_bh(&ab->base_lock);
+		peer = ath11k_peer_find(ab, arvif->vdev_id, sta->addr);
+		if (peer && peer->sta == sta)
+			peer->sta = NULL;
+		spin_unlock_bh(&ab->base_lock);
+	} else {
+		ret = ath11k_peer_delete(ar, arvif->vdev_id, sta->addr);
+		if (ret)
+			ath11k_warn(ab, "Failed to delete peer: %pM for VDEV: %d\n",
+				    sta->addr, arvif->vdev_id);
+		else
+			ath11k_dbg(ab, ATH11K_DBG_MAC, "Removed peer: %pM for VDEV: %d\n",
+				   sta->addr, arvif->vdev_id);
+	}
 
 	ath11k_mac_dec_num_stations(arvif, sta);
 	ath11k_mac_station_cleanup(sta);
@@ -10071,6 +10138,14 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 				    sta->addr);
 	}
 
+	/*
+	 * mac80211 moves the station down whatever is returned, and warns
+	 * if the driver fails such a change. The host side is torn down above
+	 * in any case, and the warning says what the firmware failed.
+	 */
+	if (new_state < old_state)
+		ret = 0;
+
 	mutex_unlock(&ar->conf_mutex);
 	return ret;
 }
-- 
2.53.0


