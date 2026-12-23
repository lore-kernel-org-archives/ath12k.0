Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1849606A685
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZU4ZT4Dk;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QwF+//8q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CxFM+BlQHH88t6seQSvU+n3DirNodHcJnXAWkczJwIE=; b=ZU4ZT4DkeaCYed
	UIiU9IOuSYUOT16/JrLyW4CE0MxhwQybQ/ZmiSePrhliO767tqv+ItCIKutfTeiuTaPy6XWFC0/VI
	/7y5NgWCdcCl10x13XNDqnK2op5XLkD9HbGZ5J4ENRYQXuISd0ANUstN4JXKx7Rdt/yD10BuiZlOZ
	Drb0F8a2Qie9OCfK6RP2f01io9OEYyn5yCr2JI9X4GDHVFbXSsv5VySOFnwTzYSz3koM/OFgGsWKB
	fUbPE1U/JduF1A4qYMZRP9yyXeuaYn5g1USuPQ2HamKgc2ocYG5ZP1FXWT3Ex+HU0NU2ssPa70s1J
	0PtYdV4/3xFAEZtCqMqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLo-0000000D9Pw-0rz6;
	Wed, 23 Dec 2026 12:21:48 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLY-0000000D8mo-1BrA
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:40 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c59a3761303so290946566b.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028490; x=1798633290; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CxFM+BlQHH88t6seQSvU+n3DirNodHcJnXAWkczJwIE=;
        b=QwF+//8qaqDgrAW0CmrZCi4ROYYkzgVaTEuBIoAKqNRMvC5sxdthrmgDch7JPt4olT
         ADbpHaYQxLd8bRbx9+wBUNAA7MNvb+HFPcxtSleFBLPJtvQzqH056EvIC1cXGlIqoKLU
         SwhHNqvXFsPpz+6629nKSAx5ButJ+9X6i9VJtTZzFX/cC6Z9pXVhde0N3Jbv+9qnSEYI
         S/lOvuf7PR74xXMa7TXOs7jyvln/trwpu95hiKOEKdLJU1y71LvCzXrPfaqrRoF5Przy
         48uQS0sOKybkbGHXdeVwh764WRxO1+eKaawfX//7PF/Gyh5CC6kLdj0Gm49fJh2lueis
         zLDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028490; x=1798633290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CxFM+BlQHH88t6seQSvU+n3DirNodHcJnXAWkczJwIE=;
        b=T+QE8uZzNETGY0+fBWihnK6GHsxd9+Go8WMNo5O1SCQaBa94/1zGaM6URAhXZ7MGU7
         ydIboH/kH88MqFPRg/AoDXYdXpWf3vjgntvZMAjjRPYOtIL+Sr0HBZJtNM+BqnlKEvCv
         ddiuDRV2khjQYiyBe9KuOQ5xoERXcE4AHbmh6cislStkvxz4f1l8e3+2FNoj5jTEKqUl
         7O4Yck2LxK8pApGHkpXQheuj6kc2HYX3eLcl0ikbfositJiA8HFHKfvZuBk7XsW/EThd
         cBbNAD2c9QBxW6CXSF5ijn3wt/zzkd/lMch5SA4ZMHk/mhZHyM2VsUSzAt/9HCam1c+C
         EnpA==
X-Forwarded-Encrypted: i=1; AL+hErGGLBGFQSNdpHDvecKIFNAfxaPc4RhrzLCH46+N+R+imkqBCov4jbNYHVcyxkRKkQkKcGGyCkY=@lists.infradead.org
X-Gm-Message-State: AB4q+uFwp38xNckzDoUaZbQzUuTnAVR3JYzYVKhkUTvvGNPHwnMezts+
	8YLnPjwJ5lrGWXBOTy50f2kj6UFq5Y3ZzMlrdyh24kEo8RlFvueKKhqCrSNsZn+5rA==
X-Gm-Gg: AZFdTZdW54mpiziKmBCtHVMNMn/NyNfT3QW9AJ9dAUBc1uMbuDQBZ8hZC84flHOUauh
	p7A4vwoiQo7GNmEJmBJEt0aCj7/iaUiDHzuZ1QUnKLgLwG+DfXQUNqQmSLK9zXQLhf2e8SuXQfo
	cX5pDtonIF3sYjpNL8xPRWnwXERgZmeky8qizEaVKaVMp4m+dBqeSqNcgoglvQ4eH6zX8y9Z3Ql
	Kn/cRLhw0eWrMjRxbs5I3xxWyoGlelVuPyRCcq0Ed3icS107Q5ggbDcGPF8eX5xrq+e9cNXsRa2
	Gpk4lXo1QfXJGHy+g0HSx5oiZ4k8s+H/akX1tpHP6aRi56MHW1KqCb4xzvnAj3J//jWtz8S504b
	sOmel5R4ARGzcycO1nREVpk+Q5AuONnmrKU9DpbaR1OE61XwQXqNr7ZOeCnN705wx3dr6tmsSkA
	eKekAzTZfo2QIA6naWm2+ehRCuy2K8KzlbXMrM1BC0ojisDYJp/wRtExnL8OSZ95TKJVkW4p1C1
	wE/4EwirwjOM9L9u+Hf1H/qd82pF1fatmJIJyYu2ujSI2k2Tq3K8fI7oF6OLLp7ps7vByxWMOpU
	uT/nGAnG2n+YnH2X5manWNybAskPikJzDW3qXQlQsS0J3TKVGha5AvQoto/f2DdrC3s5gtsEO31
	FdeR/YNJxGMceFRG3OkpPLNDLMK78VWSc60nv1wdFVeMoOF9iLTQrZMGvWVwU/EIVFJPxBpsMNH
	J8WEVvaSy0JHRaEiRlmb3Ohfca5FcaNden2nuGKw6MF3EivXnoXm8TK+yF+C4yxQFvkzADQFwSg
	QMlP7hq3mcCmo6qjS7z6EzIImE8zb6wRsVhdRgJIcEWPKxtV1EvFcncjIBkS4B45Mg6yRm2Ye26
	rrCPzXiSLvWjEeYFpou78n+aDCSlAGvNLg==
X-Received: by 2002:a17:906:7311:b0:c59:8939:43d9 with SMTP id a640c23a62f3a-c59ea82d961mr385677166b.41.1798028490560;
        Wed, 23 Dec 2026 04:21:30 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:30 -0800 (PST)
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
Subject: [PATCH ath-next 03/11] wifi: ath11k: restore the filter of the data ring after monitor mode
Date: Wed, 23 Dec 2026 13:21:18 +0100
Message-ID: <1863cca0c22af93efa7686af7e897e0744cf5efd.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042132_485093_ECF61818 
X-CRM114-Status: GOOD (  13.05  )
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

Chips without a separate monitor ring, such as QCA6390 and WCN6855,
receive a monitor's frames through the ring for data. When a monitor
starts, ath11k opens the filter of this ring for all frames of all
networks. Nothing closes it again when the monitor stops, so a station
goes on with the filter of the monitor until the firmware is restarted.

Send the filter for data then: unicast, multicast and null data frames
for this device and block ack requests, as ath12k sets it for WCN7850.

Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp.h    |  9 +++++++++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 11 +++++++++--
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 84f66839f0c6d..aced5ad0f4dd2 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -975,6 +975,15 @@ enum htt_rx_data_pkt_filter_tlv_flasg3 {
 		HTT_RX_FILTER_TLV_FLAGS_PER_MSDU_HEADER | \
 		HTT_RX_FILTER_TLV_FLAGS_ATTENTION)
 
+#define HTT_RX_FILTER_TLV_FLAGS_DATA_BUF_RING \
+		(HTT_RX_FILTER_TLV_FLAGS_MPDU_START | \
+		HTT_RX_FILTER_TLV_FLAGS_MSDU_START | \
+		HTT_RX_FILTER_TLV_FLAGS_RX_PACKET | \
+		HTT_RX_FILTER_TLV_FLAGS_MSDU_END | \
+		HTT_RX_FILTER_TLV_FLAGS_MPDU_END | \
+		HTT_RX_FILTER_TLV_FLAGS_PACKET_HEADER | \
+		HTT_RX_FILTER_TLV_FLAGS_ATTENTION)
+
 struct htt_rx_ring_selection_cfg_cmd {
 	u32 info0;
 	u32 info1;
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index d0015ace5db21..f0fbef4e335bd 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1225,8 +1225,15 @@ int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 						       HAL_RXDMA_MONITOR_BUF,
 						       DP_RXDMA_REFILL_RING_SIZE,
 						       &tlv_filter);
-	} else if (!reset) {
-		/* set in monitor mode only */
+	} else {
+		if (reset) {
+			/* Back to what a station or an AP receives */
+			tlv_filter.rx_filter = HTT_RX_FILTER_TLV_FLAGS_DATA_BUF_RING;
+			tlv_filter.pkt_filter_flags2 =
+				HTT_RX_FP_CTRL_PKT_FILTER_TLV_FLAGS2_BAR;
+			tlv_filter.pkt_filter_flags3 = HTT_RX_FP_DATA_FILTER_FLASG3;
+		}
+
 		for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
 			ring_id = dp->rx_mac_buf_ring[i].ring_id;
 			ret = ath11k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id,
-- 
2.53.0


