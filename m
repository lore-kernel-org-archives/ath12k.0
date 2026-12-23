Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7E260A6F52
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c8XmCN9+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Am5dtvg0;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vBqmSrgh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G7Zvw5enmBUBr4HUwDFXhxNzJGNLLG0k4GTJ0QZkkA8=; b=c8XmCN9+oBuENr
	A89UWlRUnx3Wo0C/cm+yPO/4PoRFpw4GIzVy089yQv413HC2KOLjWfj1XDEHHpegr2sZ1SXt9s8JZ
	gYaMORYGD3LerONmZbVKMEsMOAHamR2ivL2GsiFsEFJw77sXZmhcSyXKoRwaykoc/JWrFVMb+YLVd
	g3Rz3o8mCS4wzt5BYcxZwrdBjmSGxMVeBWkGkTFjN6xkrzSwyRbSco2x06ED23yIknTBkzR6nhMmz
	GzLDqBZkRmPykB7Pz+FxkK244FpADkBj4G//QAV32GXoZ6tM1+9BBH5SlsFoxWyuLolsInyKhEQ57
	6LueZjomWaQoAdOvIY3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM1-0000000DA1n-0h3j;
	Wed, 23 Dec 2026 12:22:01 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLx-0000000D9rT-27Yn
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:21:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=G7Zvw5enmBUBr4HUwDFXhxNzJGNLLG0k4GTJ0QZkkA8=; b=Am5dtvg0CZhW1GgNnvtJ00YWLT
	qTf+/FVuoOqGqcC8cSgSx/aQxy2y7WhirGzZqayAw5xmyBHOfLIVn8J50tjmEXmzERvf8xMul7iDa
	vftcdwWeX3exyAIozrYOeCyOU8Z3U5F2JMBMMLr7pWHfoNjtkUBO3bSpeM7Fp/iAJHMzm5T4kKuQq
	yr6mwXxIMshxQQYFcoY1bV3ZGsKFsmHmoZ0D1TL0YGE9AMLxx0dsxonyuSpWKGwG3CwsTrSj4WdTB
	sysk65+HyKy8uhbMT8S4vFGcU6BGSBF4sv/JXGayHF1iOKapEgdgK/7cQjN3d2M4fmf0oSv4Qq9az
	tLY/shMQ==;
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLf-000000088GT-3MBh
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:56 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c5690bc00e9so302779166b.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028496; x=1798633296; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7Zvw5enmBUBr4HUwDFXhxNzJGNLLG0k4GTJ0QZkkA8=;
        b=vBqmSrghzravjLl+iOZ1Bsc6XMg8UG0LO14kBKx7gEc/WEzTZqev7kCCfGiJom7R5A
         cHN58GiXHOyUBTXISR6wN8lldUu9MOi7ngFGp4bKLcJRztMmIU07YnHToF/lnS+c2rq2
         cArbe2mSinoxbvAvt4FS1sgS3xzGnpHlGKyMjyLhJL1x9jNMH9HekNwHlw5yxPjdedIV
         IF4IrPm+ogQ1aju8Pbg6eT5Wm89BxnZPJh1EDXWtt8M4z2KrK7sISuux32L6qMJUFSm/
         El019pLkLYLyS8r8Kv84Chzi1VM4SeiO7SI16Un+Absi/uSrocI317VmJFi6mPG10K2a
         9f1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028496; x=1798633296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G7Zvw5enmBUBr4HUwDFXhxNzJGNLLG0k4GTJ0QZkkA8=;
        b=cINT1jYhRR1lKBy/bLLsqHyjLRVhw1E/h5/Rpedpm0gn3Dogqt9Wy36/g27GvJDMDX
         hr+mrFA5BSfnJUB3hJFYP9I0dlj9IlCo2qmWQEQNJcCQKuVu9p9TQF/4z0K26xce7NNF
         HrhwomuG4+p1EeSxilPN+hXDrXz00BC6vnezmEFZRV5guqNPufE7/wV9M7MJZAoVNvf7
         7xyEbJz1lVf8rohT06FbG7c4vfifOULsn45rxXJBBeO6MIyy42HnWh8bsxCTsl04zJ8w
         y3MaehXvvH6bLdFVyA4ByJjr+XsK0Q4ZexhhEdrDrr81s62oQX31D7cZf37CM6XbuxoY
         V3+g==
X-Forwarded-Encrypted: i=1; AL+hErFNnSLt4rnrY7UJPcNrR3cZt9EtS9WIXP8Qf58JVu87CVgprqPMQfqJ9JOjkIlv0zmYlEe4Xag=@lists.infradead.org
X-Gm-Message-State: AB4q+uFSzl1DpiFwKlmz0lsdgEsCwoa22ZYRa9Y3c1t8ygOUt5vAMOHr
	cIPm9y6dFJNoUNo1cqnrsZY6HiGoagP6fcFMLDHFZJJ9NyO5PYbIyBZikUOnSKOZ/w==
X-Gm-Gg: AZFdTZdIwZB5ZGI/lbrWK+4+XTuT1bC+oDfOn6PtombB0cdGLJ/y0avyUSJGVzS46E4
	WE9EE/NeC3Cl3CGHYXHyljOMP41CwxyCk81tq1XJvfMxLxnhC6OO7I1hz+QggosH4D+65ENSPq/
	gbn0H05ivjF1gp60937G3o+7mbrIaMUMDAtvUKAG+sD9oo8Wuo11dWjgudcXMjoBKjVsGuZ3ZMD
	SoQrq0BfZMQqynPtyWbdoKa9wDF5UpEj8J07B0QysMF+lDIOAtesvqqp3JV/ZT+GTCaZsAyyiAw
	o4OS0bKJegRyeAZ9uHr04gjNbYNKcOkOeRGOUg/+bd3JBYBZDhtT21juJqFGe5KYB4j/rroFRrX
	om3z0BkvbznaVNe6HHVoXCAgMsIig8/KmnYD6l+V7Xjbg6Urd5Rqtt3/mfeAg7zzH4e1TQ/ilJM
	cCODc102B5wgvOwE6+pvAWjCXc1ZfCK05CfAZMacCopoueaIojAAyLHlxQmtyCQhkLvSIG8qeV5
	brid2P652/P/F5SXZZ+YfHriv9Y8WHEuF+gUG3SQ7hgEgVVeI2TTBYFeqBOCWp70WDwOQ996cYu
	Qj094cT6XE9oyFeJmgJATwGHxEnz/7pmLZKSxhbidB5Sd3lnJeKiHMvEw4TETFfs5MMmXYNpYFf
	enVXHnVZp7ml+kyNB2dzKgJo9C0UrO/nT09R11CQcS1cZQQxla6iCAdsHnsaf1wz++pwMT/Y2Fj
	jLHupDGuQyOQGjrWQb0YxG5wIEwyImwokRP5LFn5J5DEPSGIhwaXZlCaioVNsuo9qSWISFPtkxU
	9p1ocFw/B9k8LuecXUgVkZVijpRaIroMqd1Furd2UzOMHNH5CeNcp2SixFKGKPjyVetb+GUQ++W
	vtb1KEaZpC8s6Puv/ztc7is/4kW7YCxfI7JIixbB1/hL8eNs89mjweE=
X-Received: by 2002:a17:907:3d0d:b0:c55:8b99:e616 with SMTP id a640c23a62f3a-c59ea80f10cmr359039466b.37.1798028496369;
        Wed, 23 Dec 2026 04:21:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 09/11] wifi: ath11k: give a monitor only the frames it asked for
Date: Wed, 23 Dec 2026 13:21:24 +0100
Message-ID: <b13ade29e60ad35e73d83ece8201fd3cb1ea2bf7.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122139_921157_04F964B9 
X-CRM114-Status: GOOD (  18.29  )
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

A monitor interface can leave out control frames and the frames of other
networks, for example with "iw dev mon0 set monitor none". ath11k takes
note of the flags and does nothing with them. The hardware copies every
frame on the channel to memory, the CPU processes it, and the user gets
it. On a busy channel most of that is acknowledgments and the traffic
of the neighbours.

The filter of the monitor rings has separate bits for frames that are
sent to this device and for all others, by frame type. Set those of the
others from the flags, and set them again when the flags change.

Frames for this device stay enabled in the hardware. The signal
strength of a station that only receives comes from its block acks.
Drop control frames later instead when no monitor wants them.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c |  6 +++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 64 ++++++++++++++++++-------
 drivers/net/wireless/ath/ath11k/dp_tx.h |  1 +
 drivers/net/wireless/ath/ath11k/mac.c   | 12 ++++-
 4 files changed, 65 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..4211b6272fadf 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -5091,6 +5091,7 @@ static int ath11k_dp_rx_mon_deliver(struct ath11k *ar, u32 mac_id,
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct sk_buff *mon_skb, *skb_next, *header;
 	struct ieee80211_rx_status *rxs = &dp->rx_status;
+	struct ieee80211_hdr *hdr;
 	bool fcs_err = false;
 
 	mon_skb = ath11k_dp_rx_mon_merg_msdus(ar, mac_id, head_msdu,
@@ -5099,6 +5100,11 @@ static int ath11k_dp_rx_mon_deliver(struct ath11k *ar, u32 mac_id,
 	if (!mon_skb)
 		goto mon_deliver_fail;
 
+	hdr = (struct ieee80211_hdr *)mon_skb->data;
+	if (ieee80211_is_ctl(hdr->frame_control) &&
+	    !(READ_ONCE(ar->filter_flags) & FIF_CONTROL))
+		goto mon_deliver_fail;
+
 	header = mon_skb;
 
 	rxs->flag = 0;
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index c82168c9597bf..13e4c117db680 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1184,18 +1184,38 @@ ath11k_dp_tx_htt_h2t_ext_stats_req(struct ath11k *ar, u8 type,
 	return 0;
 }
 
-static void ath11k_dp_tx_monitor_pkt_filter(struct htt_rx_ring_tlv_filter *filter)
+static void ath11k_dp_tx_monitor_pkt_filter(struct ath11k *ar,
+					    struct htt_rx_ring_tlv_filter *filter)
 {
-	filter->pkt_filter_flags0 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS0 |
-				    HTT_RX_MON_MO_MGMT_FILTER_FLAGS0;
-	filter->pkt_filter_flags1 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS1 |
-				    HTT_RX_MON_MO_MGMT_FILTER_FLAGS1;
-	filter->pkt_filter_flags2 = HTT_RX_MON_FP_CTRL_FILTER_FLASG2 |
-				    HTT_RX_MON_MO_CTRL_FILTER_FLASG2;
+	/* The statistics of the stations need all frames sent to this device.
+	 * Those that no monitor asked for are dropped on delivery.
+	 */
+	filter->pkt_filter_flags0 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS0;
+	filter->pkt_filter_flags1 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS1;
+	filter->pkt_filter_flags2 = HTT_RX_MON_FP_CTRL_FILTER_FLASG2;
 	filter->pkt_filter_flags3 = HTT_RX_MON_FP_CTRL_FILTER_FLASG3 |
-				    HTT_RX_MON_MO_CTRL_FILTER_FLASG3 |
-				    HTT_RX_MON_FP_DATA_FILTER_FLASG3 |
-				    HTT_RX_MON_MO_DATA_FILTER_FLASG3;
+				    HTT_RX_MON_FP_DATA_FILTER_FLASG3;
+
+	if (ar->filter_flags & FIF_BCN_PRBRESP_PROMISC)
+		filter->pkt_filter_flags0 |=
+			HTT_RX_MO_MGMT_PKT_FILTER_TLV_FLAGS0_BEACON |
+			HTT_RX_MO_MGMT_PKT_FILTER_TLV_FLAGS0_PROBE_RESP;
+
+	if (ar->filter_flags & FIF_PROBE_REQ)
+		filter->pkt_filter_flags0 |=
+			HTT_RX_MO_MGMT_PKT_FILTER_TLV_FLAGS0_PROBE_REQ;
+
+	if (!(ar->filter_flags & FIF_OTHER_BSS))
+		return;
+
+	filter->pkt_filter_flags0 |= HTT_RX_MON_MO_MGMT_FILTER_FLAGS0;
+	filter->pkt_filter_flags1 |= HTT_RX_MON_MO_MGMT_FILTER_FLAGS1;
+	filter->pkt_filter_flags3 |= HTT_RX_MON_MO_DATA_FILTER_FLASG3;
+
+	if (ar->filter_flags & FIF_CONTROL) {
+		filter->pkt_filter_flags2 |= HTT_RX_MON_MO_CTRL_FILTER_FLASG2;
+		filter->pkt_filter_flags3 |= HTT_RX_MON_MO_CTRL_FILTER_FLASG3;
+	}
 }
 
 /* The status ring serves the statistics of the stations, the packet log and
@@ -1231,7 +1251,7 @@ int ath11k_dp_tx_htt_mon_status_ring_config(struct ath11k *ar, bool enable)
 				HTT_RX_FILTER_TLV_FLAGS_ATTENTION;
 
 		if (monitor)
-			ath11k_dp_tx_monitor_pkt_filter(&tlv_filter);
+			ath11k_dp_tx_monitor_pkt_filter(ar, &tlv_filter);
 	}
 
 	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
@@ -1254,25 +1274,35 @@ int ath11k_dp_tx_htt_mon_status_ring_config(struct ath11k *ar, bool enable)
 
 int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 {
-	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct ath11k_base *ab = ar->ab;
-	struct htt_rx_ring_tlv_filter tlv_filter = {};
-	int ret = 0, ring_id = 0, i;
+	int ret;
 
 	if (ab->hw_params.full_monitor_mode) {
-		ret = ath11k_dp_tx_htt_rx_full_mon_setup(ab,
-							 dp->mac_id, !reset);
+		ret = ath11k_dp_tx_htt_rx_full_mon_setup(ab, ar->dp.mac_id,
+							 !reset);
 		if (ret < 0) {
 			ath11k_err(ab, "failed to setup full monitor %d\n", ret);
 			return ret;
 		}
 	}
 
+	return ath11k_dp_tx_htt_monitor_filter_config(ar, reset);
+}
+
+int ath11k_dp_tx_htt_monitor_filter_config(struct ath11k *ar, bool reset)
+{
+	struct ath11k_pdev_dp *dp = &ar->dp;
+	struct ath11k_base *ab = ar->ab;
+	struct htt_rx_ring_tlv_filter tlv_filter = {};
+	int ret = 0, ring_id = 0, i;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
 	ring_id = dp->rxdma_mon_buf_ring.refill_buf_ring.ring_id;
 
 	if (!reset) {
 		tlv_filter.rx_filter = HTT_RX_MON_FILTER_TLV_FLAGS_MON_BUF_RING;
-		ath11k_dp_tx_monitor_pkt_filter(&tlv_filter);
+		ath11k_dp_tx_monitor_pkt_filter(ar, &tlv_filter);
 	}
 
 	if (ab->hw_params.rxdma1_enable) {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 8f0732472e3a5..332f2451da288 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -34,6 +34,7 @@ ath11k_dp_tx_htt_h2t_ext_stats_req(struct ath11k *ar, u8 type,
 				   struct htt_ext_stats_cfg_params *cfg_params,
 				   u64 cookie);
 int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset);
+int ath11k_dp_tx_htt_monitor_filter_config(struct ath11k *ar, bool reset);
 int ath11k_dp_tx_htt_mon_status_ring_config(struct ath11k *ar, bool enable);
 
 int ath11k_dp_tx_htt_rx_filter_setup(struct ath11k_base *ab, u32 ring_id,
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 77d4c62dc10b1..22d17114d4c7e 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -7420,11 +7420,21 @@ static void ath11k_mac_op_configure_filter(struct ieee80211_hw *hw,
 					   u64 multicast)
 {
 	struct ath11k *ar = hw->priv;
+	bool changed;
+	int ret;
 
 	mutex_lock(&ar->conf_mutex);
 
 	*total_flags &= SUPPORTED_FILTERS;
-	ar->filter_flags = *total_flags;
+	changed = ar->filter_flags != *total_flags;
+	WRITE_ONCE(ar->filter_flags, *total_flags);
+
+	if (changed && test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags)) {
+		ret = ath11k_dp_tx_htt_monitor_filter_config(ar, false);
+		if (ret)
+			ath11k_warn(ar->ab, "failed to set monitor filter: %d\n",
+				    ret);
+	}
 
 	mutex_unlock(&ar->conf_mutex);
 }
-- 
2.53.0


