Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 693FC60A260F
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G6J1PXPc;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XdKPnjp1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gbf0dA6DLwqmtVclNib3091xv1bn4RIzBB/xcH9mCKQ=; b=G6J1PXPcBOQ6jA
	DsHLTK3rcQbTxs3vFEvjHlFyc3rx2g0YIDm0BxxuAD2JCH/4V2WcsmXLcHt76mvgN7w8x+ldshibC
	rDTqDgcO/TNxw08SavxrCVJPs7MvK9+eMF+i2cVt9DFnGwIOcUXWy0lwE3bUDsZKtIJyo6tg8BcPa
	ghm/rJIP+8qf/AkYxZg21nSdsp+SpzYWrkal+7IwZtvSKrIRv+2gMm5RDQbW890qMnKPVK1ypvUcN
	h/JRgEUsYt60M34PyOjH2oitnvZlbO+6Zq9mkkUsWFuY1suAQNo+h4KG2DWIMFXzoEk7YLtMrfH04
	8caTAxuT1yjkFNz07xxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLR-0000000D8cc-02Tx;
	Wed, 23 Dec 2026 12:21:25 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLN-0000000D8Y6-3JVx
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:23 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c525b413cceso309388166b.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028480; x=1798633280; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gbf0dA6DLwqmtVclNib3091xv1bn4RIzBB/xcH9mCKQ=;
        b=XdKPnjp1QINhxHGw4tfWZWxlTNQeR9627IaKMdWg8rQgHpksoTTI7tGGtfIDcftRfY
         m9xw1Mu5/khUFJtqoYtzbZW3Ums2Wes1fN1WcG+GAkFF4UaqTNw5dQs8B1U7Ny9RK9qM
         CSZT2OFMgH1A6RUju2NDSrgbU+W783ikXa+mxJdS9xXFMc2MqoZyyixWeRT2ea7/88hl
         1qXLPfj6VElNhIzUi1DGx4DVjEL3rgQ4kVOxh6I9UUpk5xqEgobmzV3YXmz51EVw0Yq0
         a8Ibd6HPk2W2RJSOt2IhlTVKhZdxNcF/34VMHKthaSRal9IkVhhZcHcW8DmH2LFsCIJ/
         AhXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028480; x=1798633280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gbf0dA6DLwqmtVclNib3091xv1bn4RIzBB/xcH9mCKQ=;
        b=D5c5Ui4SbxO6J2BXrQRaHLp3lEkmD/qHYv2lp/LRNx2By0Q16q32u9Y4/TFU0l5iKg
         u215Li6gUOqzyDAOyUFZfkMssHfjnsJWlthOZiziL9SGMEqza9jOsZQuOlZA4crN/0V+
         IkyBAW3qiJMlGimtoFeP6qZyuIhJ41doPHB2pr0FqmpcwY+/97zqINEkT8kQFH7w9x1P
         HIyClebhz6xTrtnWzOEmyjB12cJRlik6LgB89oT7JJ5Yf8yBYVlSgpE7sE8+8H13DzC8
         KovAIVB5e/7GGz1yxM4VvAFCdP+jqhwwtOEdlYRWRZU7djpNVC9FmD72bXKzPKdgMNB7
         0gWg==
X-Forwarded-Encrypted: i=1; AL+hErFhNLS5XUdYNEf7+MPoWOwkIwfdfkxU3K2vKqOKnHpRXEIreAxu0B5S+/uEOQM3jrkufZ6BbQE=@lists.infradead.org
X-Gm-Message-State: AB4q+uEAVeb+B3lqgJcezWPJgIcVYSkRI3J33KxqdKrMCHmSAy0S/gLS
	QDjMJvlLSRnboJUHgdDlCSy8vvqcE7DDdYsVNv3tufshlVnfYJRBY4YtroTwTHe0Ag==
X-Gm-Gg: AZFdTZedc58CqBH4QYGgomKUJ8ZbimfqQjSZ4ZZjAzbKHqTKKv3559VjnqJcHjEAO2k
	bQP4wwCPv2KdxVRu4DitXLZLyDQGVQisGx7KBWd1/Gmzfs7ot9TMx/liZ/O3650zNAuz13zBJQb
	SNXRcAkBp8pktzHPH18bluIMmlbiDeXDq3MH18eZxYnkkLPpV3/tVE4sIIyXnLsuKeQ1jdxQzrt
	ucHZzKdzYIDU3VEt1+BA6b2poQ/gI6LRToHtGsk45Blay4Ok/XMFaHf4lgJpyL1jOL23xFLSpSI
	vCeI2yJb/D+xI8WnXWzMY7UvSeLPeg0gd++C2DofkXbLak8uIUGY/QjV998bZYbn5VEf1LaUGYK
	35wqvKVls7TyMpw8ahDi1Gw1Qz7xRqsVnsfqqqUuHkhSLVuB6XMIgN+dRXcxp+8vEpANWkWSnYi
	+ZauVZe7SN3qnwUp27hY3Kh9HBTwiVE8hfD6nOhn9HwZSnauyCct4NBNxSsoHXZT9oo+WV6Fs+e
	jRmi9RQ1LKFbhxsHmIjjJ7EQM9jD5K2Dtzg9i7JAY4hxc4+he8U1kAn63Q51ttlXSdSKFGYG7KN
	tpTWGveGCWBoOUYn4cVsgo5kW5WQMUEfkBnt/ipQFesdBRKPGqnqMFdFfjcluSyhvx4mT/ZE4bl
	aW/vWVghSrFMOLyvkeprqiE5+juqm+ktNWmiUGDpwmQK12KuQKBhUriax2Eond0bCjf62mqlTdC
	REBD4sVT9EWII51aer9sf4mw0TwPuD/WiqfeY4rjDQiKwIZZpAb6DXfQoYyBOj0/OR9kX/ucOba
	9aIAI4aCLqBEHsj5buM28WxeImlBeGIkUaeOvuEyxv86zzwOZYejNKEyBcrniJ8n3qGcwDfEG1s
	0H25l2c6iCxmlKru9jpomcB4C1Bb8wfRiw==
X-Received: by 2002:a17:907:da5:b0:c56:5dfa:d22b with SMTP id a640c23a62f3a-c59ea80cc66mr381538466b.31.1798028479774;
        Wed, 23 Dec 2026 04:21:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:18 -0800 (PST)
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
Subject: [PATCH ath-next 2/7] wifi: ath12k: report radar hits during a channel switch
Date: Wed, 23 Dec 2026 13:21:10 +0100
Message-ID: <79d2e4d71def8fb8c5f0097230a9138903966cea.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042121_903336_ACE92622 
X-CRM114-Status: GOOD (  22.16  )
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

The firmware can report radar while mac80211 switches the channel context
of an AP: on the old channel until the vdev is restarted, on the new one
from then on. ath12k reports the hit for the context of the radio that the
driver knows at that moment. During the switch this is the old context. It
is freed before the work that handles the report gets the wiphy mutex.

A hit on the new channel is then lost, and the AP keeps transmitting on a
channel with radar. A hit on the old channel is lost as well, and the
channel stays available although it has to be left alone for 30 minutes.

Handle the event in a wiphy work, which runs after the switch. Find the
context by the frequency in the event and report the hit for this context
only. If the frequency belongs to the channel that was left, mark that
channel unavailable. If the channel is not known, report every context of
the radio.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.h | 13 ++++
 drivers/net/wireless/ath/ath12k/mac.c  | 96 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/mac.h  |  1 +
 drivers/net/wireless/ath/ath12k/wmi.c  | 12 +---
 4 files changed, 111 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..4a2503202de55 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -766,6 +766,19 @@ struct ath12k {
 #endif
 
 	bool dfs_block_radar_events;
+
+	/* Radar hits wait here for the wiphy mutex, so that a channel switch
+	 * in progress is over when they are reported.
+	 */
+	struct wiphy_work radar_work;
+	/* protected by data_lock, 0 when the channel is not known */
+	u32 radar_freq;
+	bool radar_pending;
+	/* The channel that a switch left while a radar hit was waiting,
+	 * protected by the wiphy mutex.
+	 */
+	struct cfg80211_chan_def prev_chandef;
+
 	bool monitor_vdev_created;
 	bool monitor_started;
 	int monitor_vdev_id;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..b5604fa08355c 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -10248,6 +10248,9 @@ static void ath12k_mac_stop(struct ath12k *ar)
 
 	synchronize_rcu();
 
+	wiphy_work_cancel(ath12k_ar_to_hw(ar)->wiphy, &ar->radar_work);
+	ar->radar_pending = false;
+
 	atomic_set(&ar->num_pending_mgmt_tx, 0);
 
 	spin_lock_bh(&ar->data_lock);
@@ -12691,6 +12694,87 @@ ath12k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 }
 EXPORT_SYMBOL(ath12k_mac_op_unassign_vif_chanctx);
 
+static bool ath12k_mac_chandef_has_freq(const struct cfg80211_chan_def *def,
+					u32 freq)
+{
+	int half_width = cfg80211_chandef_get_width(def) / 2;
+
+	if (def->width == NL80211_CHAN_WIDTH_80P80)
+		half_width = 40;
+
+	return abs((int)freq - (int)def->center_freq1) < half_width ||
+	       (def->center_freq2 &&
+		abs((int)freq - (int)def->center_freq2) < half_width);
+}
+
+struct ath12k_mac_radar_arg {
+	struct ath12k *ar;
+	/* 0 for each channel of the radio */
+	u32 freq;
+	bool reported;
+};
+
+static void ath12k_mac_radar_iter(struct ieee80211_hw *hw,
+				  struct ieee80211_chanctx_conf *ctx,
+				  void *data)
+{
+	struct ath12k_mac_radar_arg *arg = data;
+
+	if (ath12k_get_ar_by_ctx(hw, ctx) != arg->ar ||
+	    (arg->freq && !ath12k_mac_chandef_has_freq(&ctx->def, arg->freq)))
+		return;
+
+	ieee80211_radar_detected(hw, ctx);
+	arg->reported = true;
+}
+
+static void ath12k_mac_radar_work(struct wiphy *wiphy, struct wiphy_work *work)
+{
+	struct ath12k *ar = container_of(work, struct ath12k, radar_work);
+	struct ieee80211_hw *hw = ath12k_ar_to_hw(ar);
+	struct ath12k_mac_radar_arg arg = { .ar = ar };
+	struct cfg80211_chan_def prev;
+
+	spin_lock_bh(&ar->data_lock);
+	arg.freq = ar->radar_freq;
+	ar->radar_pending = false;
+	spin_unlock_bh(&ar->data_lock);
+
+	prev = ar->prev_chandef;
+	ar->prev_chandef.chan = NULL;
+
+	if (arg.freq) {
+		ieee80211_iter_chan_contexts_mtx(hw, ath12k_mac_radar_iter, &arg);
+		if (arg.reported)
+			return;
+	}
+
+	if (prev.chan &&
+	    (!arg.freq || ath12k_mac_chandef_has_freq(&prev, arg.freq))) {
+		cfg80211_radar_event(wiphy, &prev, GFP_KERNEL);
+		if (arg.freq)
+			return;
+	}
+
+	arg.freq = 0;
+	ieee80211_iter_chan_contexts_mtx(hw, ath12k_mac_radar_iter, &arg);
+	if (!arg.reported)
+		ath12k_warn(ar->ab, "failed to find valid chanctx_conf in radar detected event\n");
+}
+
+void ath12k_mac_radar_detected(struct ath12k *ar, u32 freq)
+{
+	spin_lock_bh(&ar->data_lock);
+	/* The work reports one channel. After hits on two, report all. */
+	if (ar->radar_pending && ar->radar_freq != freq)
+		freq = 0;
+	ar->radar_freq = freq;
+	ar->radar_pending = true;
+	spin_unlock_bh(&ar->data_lock);
+
+	wiphy_work_queue(ath12k_ar_to_hw(ar)->wiphy, &ar->radar_work);
+}
+
 int
 ath12k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 				 struct ieee80211_vif_chanctx_switch *vifs,
@@ -12774,7 +12858,18 @@ ath12k_mac_op_switch_vif_chanctx(struct ieee80211_hw *hw,
 		ath12k_dbg(group_ar->ab, ATH12K_DBG_MAC,
 			   "mac chanctx switch n_vifs %d mode %d\n",
 			   count, mode);
+
+		group_ar->prev_chandef = group_vifs[0].old_ctx->def;
+
 		ath12k_mac_update_vif_chan(group_ar, group_vifs, count);
+
+		/* A hit on the old channel is reported before the answer to
+		 * the restart, so none can follow.
+		 */
+		spin_lock_bh(&group_ar->data_lock);
+		if (!group_ar->radar_pending)
+			group_ar->prev_chandef.chan = NULL;
+		spin_unlock_bh(&group_ar->data_lock);
 	}
 	return 0;
 }
@@ -15471,6 +15566,7 @@ static int ath12k_mac_setup(struct ath12k *ar)
 
 	INIT_DELAYED_WORK(&ar->scan.timeout, ath12k_scan_timeout_work);
 	wiphy_work_init(&ar->scan.vdev_clean_wk, ath12k_scan_vdev_clean_work);
+	wiphy_work_init(&ar->radar_work, ath12k_mac_radar_work);
 	INIT_WORK(&ar->regd_channel_update_work, ath12k_regd_update_chan_list_work);
 	INIT_LIST_HEAD(&ar->regd_channel_update_queue);
 	INIT_WORK(&ar->regd_update_work, ath12k_regd_update_work);
diff --git a/drivers/net/wireless/ath/ath12k/mac.h b/drivers/net/wireless/ath/ath12k/mac.h
index 61c2ec8865a39..c93ef21222c3f 100644
--- a/drivers/net/wireless/ath/ath12k/mac.h
+++ b/drivers/net/wireless/ath/ath12k/mac.h
@@ -191,6 +191,7 @@ int ath12k_mac_mlo_setup(struct ath12k_hw_group *ag);
 int ath12k_mac_mlo_ready(struct ath12k_hw_group *ag);
 void ath12k_mac_mlo_teardown(struct ath12k_hw_group *ag);
 int ath12k_mac_vdev_stop(struct ath12k_link_vif *arvif);
+void ath12k_mac_radar_detected(struct ath12k *ar, u32 freq);
 void ath12k_mac_get_any_chanctx_conf_iter(struct ieee80211_hw *hw,
 					  struct ieee80211_chanctx_conf *conf,
 					  void *data);
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index d082d043837f9..6414230ceb572 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -9594,7 +9594,6 @@ static void
 ath12k_wmi_pdev_dfs_radar_detected_event(struct ath12k_base *ab, struct sk_buff *skb)
 {
 	const void **tb;
-	struct ath12k_mac_get_any_chanctx_conf_arg arg;
 	const struct ath12k_wmi_pdev_radar_event *ev;
 	struct ath12k *ar;
 	int ret;
@@ -9629,22 +9628,13 @@ ath12k_wmi_pdev_dfs_radar_detected_event(struct ath12k_base *ab, struct sk_buff
 		goto exit;
 	}
 
-	arg.ar = ar;
-	arg.chanctx_conf = NULL;
-	ieee80211_iter_chan_contexts_atomic(ath12k_ar_to_hw(ar),
-					    ath12k_mac_get_any_chanctx_conf_iter, &arg);
-	if (!arg.chanctx_conf) {
-		ath12k_warn(ab, "failed to find valid chanctx_conf in radar detected event\n");
-		goto exit;
-	}
-
 	ath12k_dbg(ar->ab, ATH12K_DBG_REG, "DFS Radar Detected in pdev %d\n",
 		   ev->pdev_id);
 
 	if (ar->dfs_block_radar_events)
 		ath12k_info(ab, "DFS Radar detected, but ignored as requested\n");
 	else
-		ieee80211_radar_detected(ath12k_ar_to_hw(ar), arg.chanctx_conf);
+		ath12k_mac_radar_detected(ar, le32_to_cpu(ev->chan_freq));
 
 exit:
 	rcu_read_unlock();
-- 
2.53.0


