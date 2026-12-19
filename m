Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2733606A32D
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 06:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XXvZd5vE;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=y6skK0jY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hnCigvfPftdlFVcRpJy8citUniI7N8QUG8qaibPaVPc=; b=XXvZd5vEIssNYN
	2IKSpE5BTkAs8CsAmSpeNgJ6oIet3kT+W60oTh3hBZuiRBwJVIMqwuf+EpiyqgrYV3q3CbdCmN4H6
	+w6zsICxbvXDyAt+nwoGnnwR66uwx5k4ZrYKYPI5AYBMWKNCqOEvzKbgRiRwOo1kj5bhn7WkcqG4t
	oKchfT2tE1WlzPTwxzPd3YrFxTayAZ5BcMQLjwROuKV+MzXGX+MT3L+3M49z5osD3bUvVR0iP+uwC
	5XYMUsKjl3sv2qxo3Qf5HwqJR0X8iE624Xt8g5YmA0o+bmvrzAopt/RbxLHOqtkzUBBfEHykjsfgT
	fVOFThKkgQLf/HB3tZmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenVY-000000049Ln-18d9;
	Sat, 19 Dec 2026 06:01:28 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUR-000000048LF-1dlg
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:26 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso99342366b.3
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660017; x=1798264817; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnCigvfPftdlFVcRpJy8citUniI7N8QUG8qaibPaVPc=;
        b=y6skK0jYSGxb5xzSS/kdDiiGCpRl9L4cc6uGJdi84VNJsw3fOe+HFLHlDLJWvjwDOK
         bAncmG88/WN6G7NmzBn/z907go1UeEj3cbh6sS5NVxgLtHmomCaFbyXUcTvBWPwK1OGY
         96z1FfjvrcMjQZJTYE+Z9z9w9QO+XNbn3xQkpagM3J4xgy/QFVSULiUYC38tj24nmxkX
         LZU0WjrixHjm/P8aksKJEx2l08wcAyf2RhxK11i1xczGQgCMfzVaTkwLUr8GBZWbx4V/
         5Tm8ai4U7BexP9QtqO9yj59mEdf1sVxd0JhYM0ahQ+r6U30ojw6HDQ4M1gSALJMFw/WS
         nbOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660017; x=1798264817;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnCigvfPftdlFVcRpJy8citUniI7N8QUG8qaibPaVPc=;
        b=KzCwG3yEDuFE6Jy45p0cnyHXzxiNiRRjwLLP9dqHef0wotBd0C1hXSmObZOR9F/hn1
         IwULX6KWPl9yYP53T7IixJfZiku2HqwyDregrAv56mLoxUFK6LGHgKNh0znyq3Tw9apN
         vNMGjCqbe9S/ozq/AECRrU9tbOZ7wO4UwznRj5KiA5SUHPWyXdWpfueXnqv1uIXE5rhR
         Dw/mmh4Y215pQutB8QwKM/sx7sgGJ2+1V60NF9EEcSRKYyxDY5j1xZmpwabRecZVo0Qs
         2p+SRCcPZ7kWrn4q6SPVr79uJmalxVA2oAK+3rTeAf/VEGDFD2J/XiDybN9sIHqTPyBM
         i1nA==
X-Forwarded-Encrypted: i=1; AL+hErF40ZOExIrufODT9f7kZ3O65PLajqqAZalGNqlr7b1ndxrWbxOeLEkR0Qcs37fwgcHiA4muhIQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uH8Ai/V05BMrGBntMS900WzAA62k3fjmONVaTIdZ3qwUeazYnYN
	RnAXiMKVZm2jNIHksCamq8mQrrYIHCQljlCLV/ICFVxo3F4sMDCR2G1A8ts6lHMkSg==
X-Gm-Gg: AZFdTZfHPvAKTIXhcfKzrV1+896VNg0JwMvf8SMrHq8r3+rMsZnnaUFPM22cPQZp8j9
	QNlCeJbpzMyiP8YYc82EaWjCmXdSSNG3w7qeuWa4n6ko9WC8qGVT44/OSBlju8UhLboK7tp8taO
	SUbo2f25Upjj4rU+jY1070fZDUkthSAVfmvKpJIavDWqIc2zfx9/H4E3muX7U1xA/NZUrioph2+
	DYVSKQePUPXQy5bklc4aG+JePjduhRp77iZ9o/huT/RqyCQE2iwDWaGm7HrU73AR2J4JMNWzABF
	0dfESRSG28dY0p2p24QJ/hUw8kChwh7dir+GmtRxEVV7bLOWWpshQsE0i5romSLEkAqwbp8mqgG
	XP1FJz/pDKznlmbr7qPeP0Hz3iS4IgFuVHmWztE5Sk1NjswkBSmQETz9VNYH8y4fzjTdX44EfCT
	UubMBbQ9imjRDZyAFkP/+1AOPkeiA65VWa2TDYAV5y7NYYs/SReOcY0FfIcwmgR1Wi6yulbOHwH
	2jqjBH1L4zhvqro74AMjulJv7kUg8CbDNBXYuiZsTq++xKtlOnn57vFVd+UEwEbQ9wUj+dJIASC
	SnXejWBVcESLBlyRo+NTKIczzoeacUPERmuIwT7A3FoDfjVkpaBwu8VxX77kF3cxTf+st1OuQNO
	13yenl0pL9rxZyLZcCCGbGjMJBt1UzeABPRYPvDPT1iLFWXr/4OmNdEUaQsKWBJ3fhGDEmSaEMQ
	Y7B/Ghdjrf/VPljUnz9os0MIBKa9xOwf26zRU4kHKkGuKsFbIhZa1SfsEDPP+j9O5bdu2WCoe/m
	lzSy8y3YnC1a202jP35uBKEhUVuoPx4ES65XlLwoxMSkrj1YXVUjC2RwUwmu7oNg0tyAivB+gwU
	7tAM3WRvcytBKkIHgGQeACEY145F/+mKzuo=
X-Received: by 2002:a17:907:9686:b0:c55:8609:1d33 with SMTP id a640c23a62f3a-c599c693f6fmr28263166b.24.1797660017255;
        Fri, 18 Dec 2026 22:00:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:16 -0800 (PST)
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
Subject: [PATCH ath-next v2 09/15] wifi: ath11k: clear a station's peer before mac80211's grace period
Date: Sat, 19 Dec 2026 06:59:50 +0100
Message-ID: <20261219055956.3803827-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220020_090566_939F5486 
X-CRM114-Status: GOOD (  18.43  )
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

The RX and TX completion paths and the WMI peer power save event look up
the peer under base_lock, take peer->sta and use it after dropping the
lock, in softirq context or under rcu_read_lock(). mac80211 waits for a
grace period after it unhashes a station, but calls drv_sta_state() for
NONE -> NOTEXIST only after that, and frees the station as soon as the
call returns. ath11k deletes the peer inside that call, so a CPU that
read peer->sta just before the peer went away can still pass the station
to mac80211 after it has been freed.

Clear peer->sta under base_lock in the sta_pre_rcu_remove callback,
which mac80211 calls before that grace period, as ath10k does. A reader
that took the station before is in a section the grace period waits for,
and a reader after finds none, which each of them handles. The fallback
in sta_state that frees a host peer entry left by a failed delete now
finds it by vdev and address alone, skipping the peer kept for the
delete after the vdev stop.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new in v2.

 drivers/net/wireless/ath/ath11k/mac.c | 41 ++++++++++++++++++++-------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 4e630a19f3ff9..a201243684ddc 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9958,7 +9958,6 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 {
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
-	struct ath11k_peer *peer;
 	int ret = 0;
 
 	if (ab->hw_params.vdev_start_delay &&
@@ -9975,18 +9974,12 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 	 * The firmware needs the BSS peer to handle a vdev stop. If the early
 	 * stop failed while the firmware is up, the peer is deleted after the
 	 * stop in ath11k_mac_op_unassign_vif_chanctx(). Until then it stays
-	 * without the station, which mac80211 frees once this returns. A
+	 * without the station, see ath11k_mac_op_sta_pre_rcu_remove(). A
 	 * firmware that is down has no peers left to delete.
 	 */
 	if (ret && ret != -ESHUTDOWN) {
 		ether_addr_copy(arvif->deferred_peer_addr, sta->addr);
 		arvif->deferred_peer_delete = true;
-
-		spin_lock_bh(&ab->base_lock);
-		peer = ath11k_peer_find(ab, arvif->vdev_id, sta->addr);
-		if (peer && peer->sta == sta)
-			peer->sta = NULL;
-		spin_unlock_bh(&ab->base_lock);
 	} else {
 		ret = ath11k_peer_delete(ar, arvif->vdev_id, sta->addr);
 		if (ret)
@@ -10003,6 +9996,28 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 	return ret;
 }
 
+/*
+ * The RX and TX completion paths and the WMI peer power save event take
+ * peer->sta under base_lock and use it after dropping the lock, in softirq
+ * context or under rcu_read_lock(). Clear it before the grace period that
+ * mac80211 waits for between this call and freeing the station.
+ */
+static void ath11k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
+					     struct ieee80211_vif *vif,
+					     struct ieee80211_sta *sta)
+{
+	struct ath11k *ar = hw->priv;
+	struct ath11k_base *ab = ar->ab;
+	struct ath11k_peer *peer;
+
+	spin_lock_bh(&ab->base_lock);
+	list_for_each_entry(peer, &ab->peers, list) {
+		if (peer->sta == sta)
+			peer->sta = NULL;
+	}
+	spin_unlock_bh(&ab->base_lock);
+}
+
 static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 				   struct ieee80211_vif *vif,
 				   struct ieee80211_sta *sta,
@@ -10047,12 +10062,17 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 
 		mutex_lock(&ar->ab->tbl_mtx_lock);
 		spin_lock_bh(&ar->ab->base_lock);
+		/*
+		 * peer->sta is cleared already; the peer left for the delete
+		 * after the vdev stop is not one that failed to go.
+		 */
 		peer = ath11k_peer_find(ar->ab, arvif->vdev_id, sta->addr);
-		if (peer && peer->sta == sta) {
+		if (peer && !(arvif->deferred_peer_delete &&
+			      ether_addr_equal(arvif->deferred_peer_addr,
+					       sta->addr))) {
 			ath11k_warn(ar->ab, "Found peer entry %pM n vdev %i after it was supposedly removed\n",
 				    vif->addr, arvif->vdev_id);
 			ath11k_peer_rhash_delete(ar->ab, peer);
-			peer->sta = NULL;
 			list_del(&peer->list);
 			kfree(peer);
 			ar->num_peers--;
@@ -10167,6 +10187,7 @@ static const struct ieee80211_ops ath11k_ops = {
 	.set_key                        = ath11k_mac_op_set_key,
 	.set_rekey_data	                = ath11k_mac_op_set_rekey_data,
 	.sta_state                      = ath11k_mac_op_sta_state,
+	.sta_pre_rcu_remove		= ath11k_mac_op_sta_pre_rcu_remove,
 	.sta_set_4addr                  = ath11k_mac_op_sta_set_4addr,
 	.sta_set_txpwr			= ath11k_mac_op_sta_set_txpwr,
 	.link_sta_rc_update		= ath11k_mac_op_sta_rc_update,
-- 
2.53.0


