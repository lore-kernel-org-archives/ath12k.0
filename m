Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D223360A3831
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mj/sbZr2;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jy/y3XuO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VFAjaxq8Ped1bRDqMko264HqZsn45Cn36rnCZShTkcg=; b=mj/sbZr2opL4DH
	iR64B2VCU00SJzlEXuV5t/qcSyFzYxFqfwTwgUsM7OLGPbvJSqSDqQGpNHDshySfwSDwxvHwtl54p
	qybgM8zVm264ImYUIDATO6Rk8yTVXJVZCYNSNVJl948GUW16WUL7u32umTPOi0eemiYHpxxa9MDL1
	jC87sN4NWQEa9kQ9rxm0HpMsv+RFO2b3i5P7lnTTd4tI2TzTHFSPB2BWNE6zDeV3MWu2KcahsAJ/W
	R1/VE38pOgRZsrd2etm2h3lORr5h+OYF9GoCuB27en/MUJu9qTQMSXNX7GiHFiZnHAy1YcS9Zf3He
	WF0Zk8HqQPPnN1wq0NeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRA-0000000DDlO-21nu;
	Wed, 23 Dec 2026 12:27:20 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR1-0000000DDWM-0iFd
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:18 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso267543766b.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028829; x=1798633629; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFAjaxq8Ped1bRDqMko264HqZsn45Cn36rnCZShTkcg=;
        b=jy/y3XuOWS8Q06pQxU4ASGx+wLeaB+f+XppaAvgl6lNIxDbC8PRYRHOJpI5O5G32aC
         +v/4HAjaTrLNW+SsbmfBpRQiNy/BwWzF9HTgDJOdUaue3Pi9DlAbodvvjFiFg1wmvRT0
         WPUB/Ibj7GDBDAGfy/y2HnW2HWcBBmmFVVWfK9+9DNU3e7ETr3XbsCo/rakanp1vIgo0
         I+OckkrMcytNjI2TT6S+Nlm8266uV+ENO/dW7bUW8JpWpuHmbIvoWoGF3rAWgSkAqH3L
         k9zZ/MYwgBq6MWqPwZg4+yQLO91ANZ2usOaZq+uBtzj0x5xllvshn8rwZVIPvDVadv9h
         djIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028829; x=1798633629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFAjaxq8Ped1bRDqMko264HqZsn45Cn36rnCZShTkcg=;
        b=1w+vvM90mlOl6clVJFND5ptZGs2CcfHJJY4oVupSh75LD3cS/6OEvQzTwOJuyoaaP+
         LKIanfi+DxgL3PKwjlruKDF5GzynuNl4E1cHaTy3UFwfxXjUjwERLBbf8BwP5w72jEFp
         R1S0/z9SXZEbDmuQBMDytoKT9hgEheoKLr8d/WDvhGA+DqcZHBZZfNP+DZUg5WrTnp8S
         Hf9AZOmUb2JunUJFs+DIwZAn9lbOydWnmsSkkPts3qfuC7h8aYmQuFBZjxTUx3Dm6jvY
         5zevIiPOIr/ldRswPTf3N7vBdGR2q2tJZO6a1T7JNwWju3cfja7LwC9XvTWKVGJY+THO
         dT3g==
X-Forwarded-Encrypted: i=1; AL+hErGnnBJvjvRdcw3stGoHB09cRdxv/kSCeZvBu4Z4o0gs7cyPdNlB7ORj6E3tm0/RB751jMVMpJQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHcAeqy4GCy7rfU/1a2o2bfres8QR7HmVpN7ymDdoCuSM2WKmYZ
	ru5vUxo0LOn3lWLYXHeeTb/iVtRuLRaaJBIIyKThzSuIdX7yFiEYirWfUjq+xM0Lbw==
X-Gm-Gg: AZFdTZd8KDagr2Wz6eiJORRFaRkHljBkHkNpBxJbF151a+XQaodA5kAmixXr9hXmzZO
	D2VXhBgpaJ6k/gmWTDVlNLunfzQZXJGoXNDPyxzpuBk9243lbVQmoesdDIa/yB/iRx9LCISDmNb
	+joqcdYWcryizNqJ/A9f9EVq3u9RqbfsuVkIfKDqGfvOSbEHK+uvP+5HwgK5HReJ6yLSaryumev
	TRyczIOJMy5YYz+hQ5B6Gw3Lary4TxWIl8KjQ42z4m+MkYDg91xl7yFjwkhuiT4JpL3qNsUWfZb
	K1AokNLfEExlS/z0ayX/Y4uw59QoSfDJVDtlZRsq4uYGhYmyDuYtW0/BpA8TXo0A05uTRkTxpmj
	uJeXTfnOE/vRp+FCdfVk5j5LptlUMhi9UnzUJKqNosFVlYH64pqo1PDOMAh4zYz4oQraTiHjKCu
	VfZmUfPbPJFGcxMxnq+UGReFs1yFaeR8HL4Z6pHkMzh3q/UXzCeIdnXEJX7tjeUqZL+oW+C9XlE
	hI7lgmKqnA7EX44m6bqRPalBKKS5zThewnRPvv/99ZjZRbym85kG6fTLKPzqoSIwVrqo5s7tggz
	vFxUrzZUvDFue/484iSML93wJrO8IOcH0UgXwA0xeQ8VoCIa5aErELCeZp+5jZ71YZX0DLFSOTL
	RMS0OhJ+1l1ZG+EPm379Fpd5FwUN81Jxfm2HaIzc3G2pYyUfYa+QAKF1JgwVzvu1KZMBAqAB2TD
	1FS/Uc95Jlu0qv4OD6KicXQruQI+jfeiqLtMN2+dVvQUsJFD6R7ZEHwy4NeJxFkIrGI+OsDk/Fn
	4qdXPh21UnQ6XllZiiGzwAfDPzSkZ5MsmNKCEUFXEWSZx6Y8Tf/jbH5FovtLIDR6oMcDxLtEA7g
	l9L92+6QYMEf8cOTVrgT4Olp9AHcf38gxmo=
X-Received: by 2002:a17:907:7b91:b0:c52:58d6:d69d with SMTP id a640c23a62f3a-c59ea937367mr367274566b.39.1798028827981;
        Wed, 23 Dec 2026 04:27:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:07 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 03/12] wifi: ath11k: fix use-after-free of the HTT stats request
Date: Wed, 23 Dec 2026 13:26:53 +0100
Message-ID: <1083d6fcf68b066938b6e20f9b5bc89dbdc6919c.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042711_346734_BD177EB6 
X-CRM114-Status: GOOD (  18.34  )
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

ath11k_debugfs_htt_ext_stats_handler() loads debug.htt_stats.stats_req
and writes the statistics to it without a lock. When the firmware
answers just as ath11k_debugfs_htt_stats_req() gives up after three
seconds, the reader of htt_stats or htt_peer_stats frees the request on
another CPU while the handler still writes to it.

Hold htt_stats.lock from the lookup of the request until its last use,
and publish the request only while its answer is awaited. An open file
no longer owns the pointer, so reading the statistics twice at the same
time does not fail with -EAGAIN any more.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../wireless/ath/ath11k/debugfs_htt_stats.c   | 70 +++++++++----------
 .../wireless/ath/ath11k/debugfs_htt_stats.h   |  6 +-
 drivers/net/wireless/ath/ath11k/debugfs_sta.c | 11 +--
 3 files changed, 38 insertions(+), 49 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 26a7fde8da8d0..018902d7cafcc 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4558,7 +4558,6 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 	u32 len;
 	u64 cookie;
 	int ret;
-	bool send_completion = false;
 	u8 pdev_id;
 
 	msg = (struct ath11k_htt_extd_stats_msg *)skb->data;
@@ -4585,17 +4584,11 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 		return;
 	}
 
-	stats_req = ar->debug.htt_stats.stats_req;
-	if (!stats_req)
-		return;
-
 	spin_lock_bh(&ar->debug.htt_stats.lock);
 
-	stats_req->done = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_DONE, msg->info1);
-	if (stats_req->done)
-		send_completion = true;
-
-	spin_unlock_bh(&ar->debug.htt_stats.lock);
+	stats_req = ar->debug.htt_stats.stats_req;
+	if (!stats_req)
+		goto unlock;
 
 	ret = ath11k_dp_htt_tlv_iter(ab, msg->data, len,
 				     ath11k_dbg_htt_ext_stats_parse,
@@ -4603,8 +4596,13 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 	if (ret)
 		ath11k_warn(ab, "Failed to parse tlv %d\n", ret);
 
-	if (send_completion)
+	if (FIELD_GET(HTT_T2H_EXT_STATS_INFO1_DONE, msg->info1)) {
+		stats_req->done = true;
 		complete(&stats_req->cmpln);
+	}
+
+unlock:
+	spin_unlock_bh(&ar->debug.htt_stats.lock);
 }
 
 static ssize_t ath11k_read_htt_stats_type(struct file *file,
@@ -4712,13 +4710,16 @@ static int ath11k_prep_htt_stats_cfg_params(struct ath11k *ar, u8 type,
 	return 0;
 }
 
-int ath11k_debugfs_htt_stats_req(struct ath11k *ar)
+int ath11k_debugfs_htt_stats_req(struct ath11k *ar,
+				 struct debug_htt_stats_req *stats_req)
 {
-	struct debug_htt_stats_req *stats_req = ar->debug.htt_stats.stats_req;
 	u8 type = stats_req->type;
 	u64 cookie = 0;
 	int ret, pdev_id = ar->pdev->pdev_id;
 	struct htt_ext_stats_cfg_params cfg_params = {};
+	bool done;
+
+	lockdep_assert_held(&ar->conf_mutex);
 
 	init_completion(&stats_req->cmpln);
 
@@ -4735,21 +4736,28 @@ int ath11k_debugfs_htt_stats_req(struct ath11k *ar)
 		return ret;
 	}
 
+	spin_lock_bh(&ar->debug.htt_stats.lock);
+	ar->debug.htt_stats.stats_req = stats_req;
+	spin_unlock_bh(&ar->debug.htt_stats.lock);
+
 	ret = ath11k_dp_tx_htt_h2t_ext_stats_req(ar, type, &cfg_params, cookie);
-	if (ret) {
+	if (ret)
 		ath11k_warn(ar->ab, "failed to send htt stats request: %d\n", ret);
+	else
+		wait_for_completion_timeout(&stats_req->cmpln, 3 * HZ);
+
+	/* The caller frees the request, it must not be found any more */
+	spin_lock_bh(&ar->debug.htt_stats.lock);
+	ar->debug.htt_stats.stats_req = NULL;
+	done = stats_req->done;
+	spin_unlock_bh(&ar->debug.htt_stats.lock);
+
+	if (ret)
 		return ret;
-	}
 
-	while (!wait_for_completion_timeout(&stats_req->cmpln, 3 * HZ)) {
-		spin_lock_bh(&ar->debug.htt_stats.lock);
-		if (!stats_req->done) {
-			stats_req->done = true;
-			spin_unlock_bh(&ar->debug.htt_stats.lock);
-			ath11k_warn(ar->ab, "stats request timed out\n");
-			return -ETIMEDOUT;
-		}
-		spin_unlock_bh(&ar->debug.htt_stats.lock);
+	if (!done) {
+		ath11k_warn(ar->ab, "stats request timed out\n");
+		return -ETIMEDOUT;
 	}
 
 	return 0;
@@ -4774,21 +4782,15 @@ static int ath11k_open_htt_stats(struct inode *inode, struct file *file)
 		goto err_unlock;
 	}
 
-	if (ar->debug.htt_stats.stats_req) {
-		ret = -EAGAIN;
-		goto err_unlock;
-	}
-
 	stats_req = vzalloc(sizeof(*stats_req) + ATH11K_HTT_STATS_BUF_SIZE);
 	if (!stats_req) {
 		ret = -ENOMEM;
 		goto err_unlock;
 	}
 
-	ar->debug.htt_stats.stats_req = stats_req;
 	stats_req->type = type;
 
-	ret = ath11k_debugfs_htt_stats_req(ar);
+	ret = ath11k_debugfs_htt_stats_req(ar, stats_req);
 	if (ret < 0)
 		goto out;
 
@@ -4799,7 +4801,6 @@ static int ath11k_open_htt_stats(struct inode *inode, struct file *file)
 	return 0;
 out:
 	vfree(stats_req);
-	ar->debug.htt_stats.stats_req = NULL;
 err_unlock:
 	mutex_unlock(&ar->conf_mutex);
 
@@ -4808,12 +4809,7 @@ static int ath11k_open_htt_stats(struct inode *inode, struct file *file)
 
 static int ath11k_release_htt_stats(struct inode *inode, struct file *file)
 {
-	struct ath11k *ar = inode->i_private;
-
-	mutex_lock(&ar->conf_mutex);
 	vfree(file->private_data);
-	ar->debug.htt_stats.stats_req = NULL;
-	mutex_unlock(&ar->conf_mutex);
 
 	return 0;
 }
diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.h b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.h
index 856aa74ba3658..ee507b66262d7 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.h
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.h
@@ -2022,7 +2022,8 @@ struct htt_peer_ctrl_path_txrx_stats_tlv {
 void ath11k_debugfs_htt_stats_init(struct ath11k *ar);
 void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 					  struct sk_buff *skb);
-int ath11k_debugfs_htt_stats_req(struct ath11k *ar);
+int ath11k_debugfs_htt_stats_req(struct ath11k *ar,
+				 struct debug_htt_stats_req *stats_req);
 
 #else /* CONFIG_ATH11K_DEBUGFS */
 
@@ -2035,7 +2036,8 @@ static inline void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 {
 }
 
-static inline int ath11k_debugfs_htt_stats_req(struct ath11k *ar)
+static inline int ath11k_debugfs_htt_stats_req(struct ath11k *ar,
+					       struct debug_htt_stats_req *stats_req)
 {
 	return 0;
 }
diff --git a/drivers/net/wireless/ath/ath11k/debugfs_sta.c b/drivers/net/wireless/ath/ath11k/debugfs_sta.c
index 621a8a8df4b86..603f690cfc561 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_sta.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_sta.c
@@ -491,10 +491,9 @@ ath11k_dbg_sta_open_htt_peer_stats(struct inode *inode, struct file *file)
 		return -ENOMEM;
 
 	mutex_lock(&ar->conf_mutex);
-	ar->debug.htt_stats.stats_req = stats_req;
 	stats_req->type = type;
 	memcpy(stats_req->peer_addr, sta->addr, ETH_ALEN);
-	ret = ath11k_debugfs_htt_stats_req(ar);
+	ret = ath11k_debugfs_htt_stats_req(ar, stats_req);
 	mutex_unlock(&ar->conf_mutex);
 	if (ret < 0)
 		goto out;
@@ -503,21 +502,13 @@ ath11k_dbg_sta_open_htt_peer_stats(struct inode *inode, struct file *file)
 	return 0;
 out:
 	vfree(stats_req);
-	ar->debug.htt_stats.stats_req = NULL;
 	return ret;
 }
 
 static int
 ath11k_dbg_sta_release_htt_peer_stats(struct inode *inode, struct file *file)
 {
-	struct ieee80211_sta *sta = inode->i_private;
-	struct ath11k_sta *arsta = ath11k_sta_to_arsta(sta);
-	struct ath11k *ar = arsta->arvif->ar;
-
-	mutex_lock(&ar->conf_mutex);
 	vfree(file->private_data);
-	ar->debug.htt_stats.stats_req = NULL;
-	mutex_unlock(&ar->conf_mutex);
 
 	return 0;
 }
-- 
2.53.0


