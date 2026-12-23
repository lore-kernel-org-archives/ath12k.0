Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47CA606A337
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 16:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DsnvQVds;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzIkNs+C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YLLof8VpsodC/KgE7xHeLlj/QkymFyAYgPP+sNO2GkE=; b=DsnvQVdsIfy97P8Lxia8WAl1lj
	U6ncCqKi1DHBdut7v5PMZI5uudcvP3UUnhOz5qP/B7tW+YWVMLS7dBgyx4Wa3OzKmY2dHaPGWb0XA
	AF2N/xWdbhg4gFJ++WYZZHlMaJmWBhcTeQNVCr9doK8VAZEMCE1iHaemMItEAOId4/jVEvnl3/81v
	EUuGKAbOx25sph102vZYAGtmHkbnzi8FRR0TTyhFPuLoDS1ddALORoHwrlFe/HXgz9xdi09Juv3fw
	GgMhrjY0C6muftV6/bwV3EqefdTEw7jVz2dxoqyeLpX2Tict8VZCTrj3WRvOlqVGDG3G3Dn5q19c0
	2hZmQPmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOvq-0000000Dmh0-2ctX;
	Wed, 23 Dec 2026 16:11:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOvn-0000000DmfL-1S1f
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 16:11:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1CF92405F0;
	Wed, 23 Dec 2026 16:11:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798042271;
	b=SHQNAL0soGwqBg4vOptnSIM5i/k0f7KunFcOrhlWKq6NnElBhf03OFYM0mFJAgglnuga
	 G4OBUp+B9bxvGwD+3qVX8L8ASpWH3qnw2oNmZ19XI3ULk87of1v13EGzmWE0d5f3xwXHv
	 BX0jJ0WGutqTnHu1HbmEeIxvma8UH3GvZexQlYgUY9sU2i86wQo8QsK795VUKQznocwRH
	 lI/u/CUQmihUtS7Uh2JZcoe2shJOJhfs9x9EuVashn1QEbLfRxtve2MLsa/TuU75Rc6I0
	 izgff2bSMCsrA5YmnigfY9YrSa5Kkd5W+c8e9DrtXVTS0XVzlR9k/oDYOvdNWTrsz8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798042271;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YLLof8VpsodC/KgE7xHeLlj/QkymFyAYgPP+sNO2GkE=;
	b=lpnRfUYcHoGSwBJYXOAtGQAWaPvqKuiU6pwY9bCANoAHn2IxVzIaQvxIMRNyVKvkOmyK
	 uKuEK67JpGUr/g6RfvzeMPQmMmjPnYGmf8ENBPGHfcWRezif2TAszX836cAL3YRmrWQir
	 ypwx5jrnaglR7vUFYl4BUrVEvBfO29ro2417Q0yv+qUGiVU8BhGhpNg+fNK4jGEhATC2R
	 kGziveXT0HS72kUz84qjz0H8PVlK6w/I9woZmza0WzrTBwF32JzErdxQzfik8RniavAex
	 lUOA6gqIHzIoLKeZpm5ul82FomKN1g38FKUIpd1cnalJ1suW3rw0ddRIDQd6YCH9sHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 230341F000DC;
	Wed, 23 Dec 2026 16:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042270;
	bh=YLLof8VpsodC/KgE7xHeLlj/QkymFyAYgPP+sNO2GkE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HzIkNs+CJx4q0GZGrPAvaoO4PoAiZ4gtmSkux94Fxo9vTzeocilrWTtXno38D8p2S
	 8cW8Zac3dQP/ixR13K+B/aJMGVeQ9i1r/fqpeveXU/o3MvWdCZNBT/M/B3/iHJ31Bw
	 8yU06+HuGLusnhEsqUZ2kmTm2tw+T3DI1AT157FqSai+mlPDJDGS5Jv2D0zNCMGcFO
	 tp/expc6lBaF6KtKcXFdUAGXzo+z8b5ggXSpO1+i2euirogOWEjNl9I5UXEVwuKVJl
	 fl+v6bTP8LXCUO/RYgF8BJpP1atcOi9QHTrXip5QQsbloJcQEozWpnoObgw1lRel2C
	 sqsEntTcDHYwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9FD025705F;
	Wed, 23 Dec 2026 16:11:09 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 10:11:10 -0600
Subject: [PATCH ath-next 2/2] wifi: ath12k: count frames that were given up
 as TX failed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-b4-ath12k-tx-retry-failed-counters-v1-2-62da6b1a6dfe@gmail.com>
References: <20261223-b4-ath12k-tx-retry-failed-counters-v1-0-62da6b1a6dfe@gmail.com>
In-Reply-To: <20261223-b4-ath12k-tx-retry-failed-counters-v1-0-62da6b1a6dfe@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Sarika Sharma <sarika.sharma@oss.qualcomm.com>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798042268; l=4267;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=+yEcinPz0bWKMFQgTEtOHhHmCYiweuZY8p0ndVqHM1I=;
 b=6rTsbvbLVPJHvt7W5nKLYGvlhhnFTglzL9SHi+3fkt1Yjhu1rbCxvEi3q/yNxgAE5cDwmlAww
 bQsh+bPU0fvBSiELERnL7mkCAlw8AfsuDv/VQMghUwKAjgjoSks4Mhv
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: ath12k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath12k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath12k/>
List-Post: <mailto:ath12k@lists.infradead.org>
List-Help: <mailto:ath12k-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/ath12k>,
 <mailto:ath12k-request@lists.infradead.org?subject=subscribe>
Reply-To: christophergriffin05@gmail.com
Sender: "ath12k" <ath12k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

mac80211 counts a frame as failed when the driver reports its TX status
without an ACK. ath12k does not report the status of frames that the
hardware or firmware removed from the queue, it only frees them. When a
station has left, those are nearly all of its frames, so its "tx failed"
stays near zero.

Count the frames that were released without an ACK in the driver, for
each link peer, and report that as TX failed. Frames sent with the no
ACK policy are left out.

A station left a QCN9274 AP without a deauthentication, and the AP kept
sending it pings. Before this series "tx failed" rose by 8 while about
130 frames were queued to it. Now it rose by 149 while about 120 were
queued, the rest being queued already. In downloads to a station in
range it stayed at zero.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: a0b963e1da5b ("wifi: ath12k: fetch tx_retry and tx_failed from htt_ppdu_stats_user_cmpltn_common_tlv")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath12k/dp_peer.h     |  1 +
 drivers/net/wireless/ath/ath12k/mac.c         |  4 ++++
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 17 +++++++++++++++++
 3 files changed, 22 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
index 68648304b5dae..09115734996f7 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.h
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.h
@@ -115,6 +115,7 @@ struct ath12k_dp_link_peer {
 	struct ewma_avg_rssi avg_rssi;
 	struct ath12k_dp_peer_stats peer_stats;
 	u32 tx_retries;
+	u32 tx_failed;
 };
 
 void ath12k_dp_link_peer_unmap_event(struct ath12k_base *ab, u16 peer_id);
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index c8936507193da..f754dc9232e46 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -14059,7 +14059,9 @@ void ath12k_mac_op_sta_statistics(struct ieee80211_hw *hw,
 	}
 
 	sinfo->tx_retries = peer->tx_retries;
+	sinfo->tx_failed = peer->tx_failed;
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_RETRIES);
+	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_FAILED);
 
 	spin_unlock_bh(&dp->dp_lock);
 }
@@ -14132,7 +14134,9 @@ void ath12k_mac_op_link_sta_statistics(struct ieee80211_hw *hw,
 	link_sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL_AVG);
 
 	link_sinfo->tx_retries = peer->tx_retries;
+	link_sinfo->tx_failed = peer->tx_failed;
 	link_sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_RETRIES);
+	link_sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_FAILED);
 
 	/* TODO: Use real NF instead of default one. */
 	signal = peer->rssi_comb;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 26435d7afd397..32c65997381b8 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -743,6 +743,19 @@ static void ath12k_wifi7_dp_tx_update_txcompl(struct ath12k_pdev_dp *dp_pdev,
 	spin_unlock_bh(&dp->dp_lock);
 }
 
+static void ath12k_wifi7_dp_tx_count_failed(struct ath12k_pdev_dp *dp_pdev,
+					    u16 peer_id)
+{
+	struct ath12k_dp *dp = dp_pdev->dp;
+	struct ath12k_dp_link_peer *peer;
+
+	spin_lock_bh(&dp->dp_lock);
+	peer = ath12k_dp_link_peer_find_by_peerid(dp_pdev, peer_id);
+	if (peer)
+		peer->tx_failed++;
+	spin_unlock_bh(&dp->dp_lock);
+}
+
 static void ath12k_wifi7_dp_tx_complete_msdu(struct ath12k_pdev_dp *dp_pdev,
 					     struct ath12k_tx_desc_params *desc_params,
 					     struct hal_tx_status *ts,
@@ -807,6 +820,10 @@ static void ath12k_wifi7_dp_tx_complete_msdu(struct ath12k_pdev_dp *dp_pdev,
 	/* skip tx rate update from ieee80211_status*/
 	info->status.rates[0].idx = -1;
 
+	if (ts->status != HAL_WBM_TQM_REL_REASON_FRAME_ACKED &&
+	    !(info->flags & IEEE80211_TX_CTL_NO_ACK))
+		ath12k_wifi7_dp_tx_count_failed(dp_pdev, ts->peer_id);
+
 	switch (ts->status) {
 	case HAL_WBM_TQM_REL_REASON_FRAME_ACKED:
 		if (!(info->flags & IEEE80211_TX_CTL_NO_ACK)) {

-- 
2.43.0



