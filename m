Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE9D60A2610
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4G0aiEse;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JAR9ssTz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YU7XlUPONYSVhJpJDWLk0d0+pasLgEbIJ4Sid47+dww=; b=4G0aiEseNYoKEB
	4eICKa/hO+yN6/fJPxyV0UbmzG7PnYF2yiCp81bOZCPGu/8OmDWv5DIL8IdDyLm56GfznMBSCdTdG
	HnWjTb2Rnq+vswPkjH+MjV425eihLzQ3l9vqZIpRexc9+hgOgNmHKHRSmEU32/H9NWx0/f/WASwNi
	CWNRX0AQhBUUekoTXqDpKd9cKn4oQJpWsBU0M0cniAUtEENbgZOizdGcfH32TwAUEeb09YtfvxotF
	WBBe0jkAkJQobvry6d6wjGO+Y1lrLxUHu93DDGhZhnLKdgCLzhlrz0g8iRKDtLPIRoFEbrgJgWSs5
	cuaha/6fBo3YhLilweYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLr-0000000D9aW-1I8x;
	Wed, 23 Dec 2026 12:21:51 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLa-0000000D8ra-33xA
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:43 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c56ac34384bso301007966b.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028493; x=1798633293; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YU7XlUPONYSVhJpJDWLk0d0+pasLgEbIJ4Sid47+dww=;
        b=JAR9ssTzk9sSRwYcwyhu6STsikAw7WHA8hdLalq2PqlRfU6VD3toObhvtaWaCQA+mV
         WbPk+OK/fglgPWPueMd28q9pmE6g3ngv9q4qs1QOzaG2GY3OLA9nCEiEpXFv0ia8867i
         AAy9XnWB3Z0k0dFtkn++6vBdT8/L6EvQGlJc8DkbDWklv2Chpbgm3rTurBRguVEAhlHw
         MpwqjM0x6LKsrwXuPHi805XteLc4wZsFaewsdCcP5mlklbBMBcWchSmGtgKAXk1wv1Dn
         uBtbYL6CZShh05TnOX6QnlxphFNL0fCrPxrZf5l/6fdDDCuIOiHq0nozeJBMdqZP77OM
         GBTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028493; x=1798633293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YU7XlUPONYSVhJpJDWLk0d0+pasLgEbIJ4Sid47+dww=;
        b=taaB7wQHL6VouGgfwEO+SvLCT6g75CixT0DqE+SjW7Y9KVMKjITBCf6ojLLmPlST/5
         s7PkLml0wwgrnvLT2fli8b6QfkJYB2Gf6HLR0e3GAKg2vdfpu2eZCwiSAvqysmdpmZWs
         IDZcVjgLc3QWXXPR/KGv2oXQnYMITcAQIu/TXDEIcZRDo2HWNM/uugU2tAzCXILpdtSJ
         5svRIr/MjonrMPuTfYUeKufZbb4iWt14E+8rkTuCwhhxbnBhM+3QW3aoRXCDFI3xwXmr
         2HfAv88wJJPN8L7m2XJXwRousq6hAPKHMHs6SkADyvp2E2YaGTL45F9gcC/8sLD61vK0
         4A3Q==
X-Forwarded-Encrypted: i=1; AL+hErFqrQE/ITYQqH9/Y6lrV1ygIz49BRnMaLQjsCcXDw7YFbQMTVmnkVyEPFyGEDYpX3Qt0+VH7H0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGvZjZWwWH8b+VGA3cdWohTR6DD3sNvjQ42rSzo/i3DaABpJTSx
	QZkACyKfy4Z0ZgVMmosLl9Gt6egW/m39A9tLP+LZmRc5UZAl6ZD7qjCtlwidCtOwfbOHcNZDSRZ
	RXSzohLHT
X-Gm-Gg: AZFdTZcXQd/gbahsQ8p+xb6b5/FWXWaPp45bOyIO1xwZEBDA+F0AZXwzoMBEN0wjPFs
	D+ZcczHIgG7xrXwUdK/J4TCubXRg8SRIJhy+absUcd2iMEUHAuGeNk44sWrQKEuSiINl1YResWA
	Kxxk3eTIL9sfyON+x7qTDkLG7l55DpSGxx+ZMTdsEinCZ9P6p/QmWHWEXf3TimRxNmfa2c1HJjb
	76I6/6cGTbTBdUNk1gTg+dehZVsow/7p9QXsAgqC1tkXOPGuX9Fbh59LvGIY8oZ6R1V1Z36agwT
	JTUMiSM2kHbPy6u7Yw/tHZpGcGJTwaJi9FDE//vz48o1LvfyJ86SSqQLlj9S3HI6hDAs47kVDKy
	eLyVE92rgxYmXobaHrLCpJ8+xL5peOPNAiGbUmiY+784wGH/wEnhqPAiwUyyk7cBJssELFV53Nh
	gWVgGzEoEbDijFy/muWV+L5QFSS3zVYp0Hfm9zfwAWtVB0Ypn9PTxM1n4DSYgj15Pa6o7iFveNR
	JpQNjpN8ZM4gqH2cwFMG502am3+i6AO4Mg4piScKQtrZfG7O/8fOHhb8P71GoHddUwFifr2ang0
	ZefdWtVQL86A799MxdlLsIdQxmLBGBjEV+OxO/T7yMRoigeYPivFuGf/8o9feHLZ99yTwrYqXGk
	iejeXVqQMcbvpypm8Zawk89YpOqAQzqBCXjAl9LR3DYwOU6v1CXm39SAj8SeoH0De3B2rs2Nzcf
	NM4apLqfxo0bPD3BczxzQnWybwoiRIVyAzAsdfws6M/Pij1hQm29taiP8ZTt4Snqyw7o6vm/f4C
	acrcgkgUXgJxxwJadO8d6OMMrZrukRrU57dvyPcib9nizB/G23AAI8CKKh0D4saBDg7cw9xVTSm
	MXEdA5YtPmBZR7xPFIrm3Ce6HDNU5hz09Q==
X-Received: by 2002:a17:906:99c2:b0:c56:9055:25c9 with SMTP id a640c23a62f3a-c59ea826159mr356580666b.33.1798028492584;
        Wed, 23 Dec 2026 04:21:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:32 -0800 (PST)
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
Subject: [PATCH ath-next 05/11] wifi: ath11k: set the filter of the status ring for all its users together
Date: Wed, 23 Dec 2026 13:21:20 +0100
Message-ID: <7d3be1682aec5485c7a543f43befde238870d31d.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042135_033813_561B9844 
X-CRM114-Status: GOOD (  19.84  )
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

The monitor status ring serves the signal strength of the stations, the
extended RX statistics, the packet log and a monitor interface. Each of
them sends the firmware a filter with only what it needs itself, and the
last one wins:

- Writing pktlog_filter while a monitor runs takes the frames of other
  networks from it.
- When a monitor stops, the packet log loses the TLVs that the default
  filter does not have, such as the start of a PPDU.
- Turning ext_rx_stats on while the packet log runs in full mode takes
  the MSDU TLVs from it, and turning it off takes the PPDU TLVs too.
- Turning ext_rx_stats on while a monitor runs has no effect once the
  monitor stops, because the filter to go back to is not updated.
- ext_rx_stats configures only the first ring of QCA6390 and WCN6855,
  which have two.

Compute the filter in one place from what is in use, and send that every
time.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: 67a9d399fcb0 ("ath11k: enable RX PPDU stats in monitor co-exist mode")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h    |   1 -
 drivers/net/wireless/ath/ath11k/debugfs.c | 117 ++++------------------
 drivers/net/wireless/ath/ath11k/debugfs.h |  18 ++--
 drivers/net/wireless/ath/ath11k/dp_tx.c   | 108 +++++++++++++-------
 drivers/net/wireless/ath/ath11k/dp_tx.h   |   1 +
 drivers/net/wireless/ath/ath11k/mac.c     |  33 +-----
 6 files changed, 100 insertions(+), 178 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..e280470dcb126 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -638,7 +638,6 @@ struct ath11k_debug {
 	u32 pktlog_mode;
 	u32 pktlog_peer_valid;
 	u8 pktlog_peer_addr[ETH_ALEN];
-	u32 rx_filter;
 	u32 mem_offset;
 	u32 module_id_bitmap[MAX_MODULE_ID_BITMAP_WORDS];
 	struct ath11k_debug_dbr *dbr_debug[WMI_DIRECT_BUF_MAX];
diff --git a/drivers/net/wireless/ath/ath11k/debugfs.c b/drivers/net/wireless/ath/ath11k/debugfs.c
index 70922612d3fb9..78259c0913d60 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs.c
@@ -495,10 +495,7 @@ static ssize_t ath11k_write_extd_rx_stats(struct file *file,
 					  size_t count, loff_t *ppos)
 {
 	struct ath11k *ar = file->private_data;
-	struct ath11k_base *ab = ar->ab;
-	struct htt_rx_ring_tlv_filter tlv_filter = {};
-	u32 enable, rx_filter = 0, ring_id;
-	int i;
+	u32 enable;
 	int ret;
 
 	if (kstrtouint_from_user(ubuf, count, 0, &enable))
@@ -521,45 +518,15 @@ static ssize_t ath11k_write_extd_rx_stats(struct file *file,
 		goto exit;
 	}
 
-	if (test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags)) {
-		ar->debug.extd_rx_stats = enable;
-		ret = count;
-		goto exit;
-	}
-
-	if (enable) {
-		rx_filter =  HTT_RX_FILTER_TLV_FLAGS_MPDU_START;
-		rx_filter |= HTT_RX_FILTER_TLV_FLAGS_PPDU_START;
-		rx_filter |= HTT_RX_FILTER_TLV_FLAGS_PPDU_END;
-		rx_filter |= HTT_RX_FILTER_TLV_FLAGS_PPDU_END_USER_STATS;
-		rx_filter |= HTT_RX_FILTER_TLV_FLAGS_PPDU_END_USER_STATS_EXT;
-		rx_filter |= HTT_RX_FILTER_TLV_FLAGS_PPDU_END_STATUS_DONE;
-
-		tlv_filter.rx_filter = rx_filter;
-		tlv_filter.pkt_filter_flags0 = HTT_RX_FP_MGMT_FILTER_FLAGS0;
-		tlv_filter.pkt_filter_flags1 = HTT_RX_FP_MGMT_FILTER_FLAGS1;
-		tlv_filter.pkt_filter_flags2 = HTT_RX_FP_CTRL_FILTER_FLASG2;
-		tlv_filter.pkt_filter_flags3 = HTT_RX_FP_CTRL_FILTER_FLASG3 |
-			HTT_RX_FP_DATA_FILTER_FLASG3;
-	} else {
-		tlv_filter = ath11k_mac_mon_status_filter_default;
-	}
-
-	ar->debug.rx_filter = tlv_filter.rx_filter;
-
-	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
-		ring_id = ar->dp.rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
-		ret = ath11k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id, ar->dp.mac_id,
-						       HAL_RXDMA_MONITOR_STATUS,
-						       DP_RX_BUFFER_SIZE, &tlv_filter);
+	ar->debug.extd_rx_stats = enable;
 
-		if (ret) {
-			ath11k_warn(ar->ab, "failed to set rx filter for monitor status ring\n");
-			goto exit;
-		}
+	ret = ath11k_dp_tx_htt_mon_status_ring_config(ar, true);
+	if (ret) {
+		ath11k_warn(ar->ab, "failed to set rx filter for monitor status ring\n");
+		ar->debug.extd_rx_stats = !enable;
+		goto exit;
 	}
 
-	ar->debug.extd_rx_stats = enable;
 	ret = count;
 exit:
 	mutex_unlock(&ar->conf_mutex);
@@ -949,11 +916,10 @@ static ssize_t ath11k_write_pktlog_filter(struct file *file,
 {
 	struct ath11k *ar = file->private_data;
 	struct ath11k_base *ab = ar->ab;
-	struct htt_rx_ring_tlv_filter tlv_filter = {};
-	u32 rx_filter = 0, ring_id, filter, mode;
+	u32 filter, mode, old_mode;
 	u8 buf[128] = {};
-	int i, ret, rx_buf_sz = 0;
 	ssize_t rc;
+	int ret;
 
 	mutex_lock(&ar->conf_mutex);
 	if (ar->state != ATH11K_STATE_ON) {
@@ -990,48 +956,14 @@ static ssize_t ath11k_write_pktlog_filter(struct file *file,
 		}
 	}
 
-	/* Clear rx filter set for monitor mode and rx status */
-	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
-		ring_id = ar->dp.rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
-		ret = ath11k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id, ar->dp.mac_id,
-						       HAL_RXDMA_MONITOR_STATUS,
-						       rx_buf_sz, &tlv_filter);
-		if (ret) {
-			ath11k_warn(ar->ab, "failed to set rx filter for monitor status ring\n");
-			goto out;
-		}
-	}
-#define HTT_RX_FILTER_TLV_LITE_MODE \
-			(HTT_RX_FILTER_TLV_FLAGS_PPDU_START | \
-			HTT_RX_FILTER_TLV_FLAGS_PPDU_END | \
-			HTT_RX_FILTER_TLV_FLAGS_PPDU_END_USER_STATS | \
-			HTT_RX_FILTER_TLV_FLAGS_PPDU_END_USER_STATS_EXT | \
-			HTT_RX_FILTER_TLV_FLAGS_PPDU_END_STATUS_DONE | \
-			HTT_RX_FILTER_TLV_FLAGS_MPDU_START)
-
-	if (mode == ATH11K_PKTLOG_MODE_FULL) {
-		rx_filter = HTT_RX_FILTER_TLV_LITE_MODE |
-			    HTT_RX_FILTER_TLV_FLAGS_MSDU_START |
-			    HTT_RX_FILTER_TLV_FLAGS_MSDU_END |
-			    HTT_RX_FILTER_TLV_FLAGS_MPDU_END |
-			    HTT_RX_FILTER_TLV_FLAGS_PACKET_HEADER |
-			    HTT_RX_FILTER_TLV_FLAGS_ATTENTION;
-		rx_buf_sz = DP_RX_BUFFER_SIZE;
-	} else if (mode == ATH11K_PKTLOG_MODE_LITE) {
+	if (mode == ATH11K_PKTLOG_MODE_LITE) {
 		ret = ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar,
 							  HTT_PPDU_STATS_TAG_PKTLOG);
 		if (ret) {
 			ath11k_err(ar->ab, "failed to enable pktlog lite: %d\n", ret);
 			goto out;
 		}
-
-		rx_filter = HTT_RX_FILTER_TLV_LITE_MODE;
-		rx_buf_sz = DP_RX_BUFFER_SIZE_LITE;
-	} else {
-		rx_buf_sz = DP_RX_BUFFER_SIZE;
-		tlv_filter = ath11k_mac_mon_status_filter_default;
-		rx_filter = tlv_filter.rx_filter;
-
+	} else if (mode != ATH11K_PKTLOG_MODE_FULL) {
 		ret = ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar,
 							  HTT_PPDU_STATS_TAG_DEFAULT);
 		if (ret) {
@@ -1041,33 +973,20 @@ static ssize_t ath11k_write_pktlog_filter(struct file *file,
 		}
 	}
 
-	tlv_filter.rx_filter = rx_filter;
-	if (rx_filter) {
-		tlv_filter.pkt_filter_flags0 = HTT_RX_FP_MGMT_FILTER_FLAGS0;
-		tlv_filter.pkt_filter_flags1 = HTT_RX_FP_MGMT_FILTER_FLAGS1;
-		tlv_filter.pkt_filter_flags2 = HTT_RX_FP_CTRL_FILTER_FLASG2;
-		tlv_filter.pkt_filter_flags3 = HTT_RX_FP_CTRL_FILTER_FLASG3 |
-					       HTT_RX_FP_DATA_FILTER_FLASG3;
-	}
-
-	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
-		ring_id = ar->dp.rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
-		ret = ath11k_dp_tx_htt_rx_filter_setup(ab, ring_id,
-						       ar->dp.mac_id + i,
-						       HAL_RXDMA_MONITOR_STATUS,
-						       rx_buf_sz, &tlv_filter);
+	old_mode = ar->debug.pktlog_mode;
+	ar->debug.pktlog_mode = mode;
 
-		if (ret) {
-			ath11k_warn(ab, "failed to set rx filter for monitor status ring\n");
-			goto out;
-		}
+	ret = ath11k_dp_tx_htt_mon_status_ring_config(ar, true);
+	if (ret) {
+		ath11k_warn(ab, "failed to set rx filter for monitor status ring\n");
+		ar->debug.pktlog_mode = old_mode;
+		goto out;
 	}
 
 	ath11k_info(ab, "pktlog mode %s\n",
 		    ((mode == ATH11K_PKTLOG_MODE_FULL) ? "full" : "lite"));
 
 	ar->debug.pktlog_filter = filter;
-	ar->debug.pktlog_mode = mode;
 	ret = count;
 
 out:
diff --git a/drivers/net/wireless/ath/ath11k/debugfs.h b/drivers/net/wireless/ath/ath11k/debugfs.h
index 859071938a655..117022bf624e9 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.h
+++ b/drivers/net/wireless/ath/ath11k/debugfs.h
@@ -279,6 +279,11 @@ static inline bool ath11k_debugfs_is_pktlog_lite_mode_enabled(struct ath11k *ar)
 	return (ar->debug.pktlog_mode == ATH11K_PKTLOG_MODE_LITE);
 }
 
+static inline bool ath11k_debugfs_is_pktlog_full_mode_enabled(struct ath11k *ar)
+{
+	return (ar->debug.pktlog_mode == ATH11K_PKTLOG_MODE_FULL);
+}
+
 static inline bool ath11k_debugfs_is_pktlog_rx_stats_enabled(struct ath11k *ar)
 {
 	return (!ar->debug.pktlog_peer_valid && ar->debug.pktlog_mode);
@@ -300,11 +305,6 @@ static inline int ath11k_debugfs_is_extd_rx_stats_enabled(struct ath11k *ar)
 	return ar->debug.extd_rx_stats;
 }
 
-static inline int ath11k_debugfs_rx_filter(struct ath11k *ar)
-{
-	return ar->debug.rx_filter;
-}
-
 void ath11k_debugfs_op_vif_add(struct ieee80211_hw *hw,
 			       struct ieee80211_vif *vif);
 void ath11k_debugfs_add_dbring_entry(struct ath11k *ar,
@@ -364,19 +364,19 @@ static inline bool ath11k_debugfs_is_pktlog_lite_mode_enabled(struct ath11k *ar)
 	return false;
 }
 
-static inline bool ath11k_debugfs_is_pktlog_rx_stats_enabled(struct ath11k *ar)
+static inline bool ath11k_debugfs_is_pktlog_full_mode_enabled(struct ath11k *ar)
 {
 	return false;
 }
 
-static inline bool ath11k_debugfs_is_pktlog_peer_valid(struct ath11k *ar, u8 *addr)
+static inline bool ath11k_debugfs_is_pktlog_rx_stats_enabled(struct ath11k *ar)
 {
 	return false;
 }
 
-static inline int ath11k_debugfs_rx_filter(struct ath11k *ar)
+static inline bool ath11k_debugfs_is_pktlog_peer_valid(struct ath11k *ar, u8 *addr)
 {
-	return 0;
+	return false;
 }
 
 static inline void
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index f0fbef4e335bd..c82168c9597bf 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1184,6 +1184,74 @@ ath11k_dp_tx_htt_h2t_ext_stats_req(struct ath11k *ar, u8 type,
 	return 0;
 }
 
+static void ath11k_dp_tx_monitor_pkt_filter(struct htt_rx_ring_tlv_filter *filter)
+{
+	filter->pkt_filter_flags0 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS0 |
+				    HTT_RX_MON_MO_MGMT_FILTER_FLAGS0;
+	filter->pkt_filter_flags1 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS1 |
+				    HTT_RX_MON_MO_MGMT_FILTER_FLAGS1;
+	filter->pkt_filter_flags2 = HTT_RX_MON_FP_CTRL_FILTER_FLASG2 |
+				    HTT_RX_MON_MO_CTRL_FILTER_FLASG2;
+	filter->pkt_filter_flags3 = HTT_RX_MON_FP_CTRL_FILTER_FLASG3 |
+				    HTT_RX_MON_MO_CTRL_FILTER_FLASG3 |
+				    HTT_RX_MON_FP_DATA_FILTER_FLASG3 |
+				    HTT_RX_MON_MO_DATA_FILTER_FLASG3;
+}
+
+/* The status ring serves the statistics of the stations, the packet log and
+ * a monitor. Ask for what those in use need together.
+ */
+int ath11k_dp_tx_htt_mon_status_ring_config(struct ath11k *ar, bool enable)
+{
+	bool monitor = test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags);
+	bool lite = ath11k_debugfs_is_pktlog_lite_mode_enabled(ar);
+	bool full = ath11k_debugfs_is_pktlog_full_mode_enabled(ar);
+	struct htt_rx_ring_tlv_filter tlv_filter = {};
+	struct ath11k_pdev_dp *dp = &ar->dp;
+	struct ath11k_base *ab = ar->ab;
+	u32 ring_id;
+	int i, ret;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (enable) {
+		tlv_filter = ath11k_mac_mon_status_filter_default;
+
+		if (monitor || lite || full ||
+		    ath11k_debugfs_is_extd_rx_stats_enabled(ar))
+			tlv_filter.rx_filter |=
+				HTT_RX_MON_FILTER_TLV_FLAGS_MON_STATUS_RING;
+
+		if (full)
+			tlv_filter.rx_filter |=
+				HTT_RX_FILTER_TLV_FLAGS_MSDU_START |
+				HTT_RX_FILTER_TLV_FLAGS_MSDU_END |
+				HTT_RX_FILTER_TLV_FLAGS_MPDU_END |
+				HTT_RX_FILTER_TLV_FLAGS_PACKET_HEADER |
+				HTT_RX_FILTER_TLV_FLAGS_ATTENTION;
+
+		if (monitor)
+			ath11k_dp_tx_monitor_pkt_filter(&tlv_filter);
+	}
+
+	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
+		ring_id = dp->rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
+		ret = ath11k_dp_tx_htt_rx_filter_setup(ab, ring_id, dp->mac_id + i,
+						       HAL_RXDMA_MONITOR_STATUS,
+						       lite ? DP_RX_BUFFER_SIZE_LITE :
+							      DP_RX_BUFFER_SIZE,
+						       &tlv_filter);
+		if (ret)
+			return ret;
+	}
+
+	if (enable && !ab->hw_params.rxdma1_enable)
+		mod_timer(&ab->mon_reap_timer, jiffies +
+			  msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
+
+	return 0;
+}
+
 int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 {
 	struct ath11k_pdev_dp *dp = &ar->dp;
@@ -1204,20 +1272,7 @@ int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 
 	if (!reset) {
 		tlv_filter.rx_filter = HTT_RX_MON_FILTER_TLV_FLAGS_MON_BUF_RING;
-		tlv_filter.pkt_filter_flags0 =
-					HTT_RX_MON_FP_MGMT_FILTER_FLAGS0 |
-					HTT_RX_MON_MO_MGMT_FILTER_FLAGS0;
-		tlv_filter.pkt_filter_flags1 =
-					HTT_RX_MON_FP_MGMT_FILTER_FLAGS1 |
-					HTT_RX_MON_MO_MGMT_FILTER_FLAGS1;
-		tlv_filter.pkt_filter_flags2 =
-					HTT_RX_MON_FP_CTRL_FILTER_FLASG2 |
-					HTT_RX_MON_MO_CTRL_FILTER_FLASG2;
-		tlv_filter.pkt_filter_flags3 =
-					HTT_RX_MON_FP_CTRL_FILTER_FLASG3 |
-					HTT_RX_MON_MO_CTRL_FILTER_FLASG3 |
-					HTT_RX_MON_FP_DATA_FILTER_FLASG3 |
-					HTT_RX_MON_MO_DATA_FILTER_FLASG3;
+		ath11k_dp_tx_monitor_pkt_filter(&tlv_filter);
 	}
 
 	if (ab->hw_params.rxdma1_enable) {
@@ -1247,30 +1302,7 @@ int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 	if (ret)
 		return ret;
 
-	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
-		ring_id = dp->rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
-		if (!reset) {
-			tlv_filter.rx_filter =
-					HTT_RX_MON_FILTER_TLV_FLAGS_MON_STATUS_RING;
-		} else {
-			tlv_filter = ath11k_mac_mon_status_filter_default;
-
-			if (ath11k_debugfs_is_extd_rx_stats_enabled(ar))
-				tlv_filter.rx_filter = ath11k_debugfs_rx_filter(ar);
-		}
-
-		ret = ath11k_dp_tx_htt_rx_filter_setup(ab, ring_id,
-						       dp->mac_id + i,
-						       HAL_RXDMA_MONITOR_STATUS,
-						       DP_RXDMA_REFILL_RING_SIZE,
-						       &tlv_filter);
-	}
-
-	if (!ar->ab->hw_params.rxdma1_enable)
-		mod_timer(&ar->ab->mon_reap_timer, jiffies +
-			  msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
-
-	return ret;
+	return ath11k_dp_tx_htt_mon_status_ring_config(ar, true);
 }
 
 int ath11k_dp_tx_htt_rx_full_mon_setup(struct ath11k_base *ab, int mac_id,
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 9303b5ba6e012..8f0732472e3a5 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -34,6 +34,7 @@ ath11k_dp_tx_htt_h2t_ext_stats_req(struct ath11k *ar, u8 type,
 				   struct htt_ext_stats_cfg_params *cfg_params,
 				   u64 cookie);
 int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset);
+int ath11k_dp_tx_htt_mon_status_ring_config(struct ath11k *ar, bool enable);
 
 int ath11k_dp_tx_htt_rx_filter_setup(struct ath11k_base *ab, u32 ring_id,
 				     int mac_id, enum hal_ring_type ring_type,
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 7ce85b0198824..e9b4d58cfffd1 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6570,35 +6570,6 @@ void ath11k_mac_drain_tx(struct ath11k *ar)
 	ath11k_mgmt_over_wmi_tx_purge(ar);
 }
 
-static int ath11k_mac_config_mon_status_default(struct ath11k *ar, bool enable)
-{
-	struct htt_rx_ring_tlv_filter tlv_filter = {};
-	struct ath11k_base *ab = ar->ab;
-	int i, ret = 0;
-	u32 ring_id;
-
-	if (enable) {
-		tlv_filter = ath11k_mac_mon_status_filter_default;
-		if (ath11k_debugfs_rx_filter(ar))
-			tlv_filter.rx_filter = ath11k_debugfs_rx_filter(ar);
-	}
-
-	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
-		ring_id = ar->dp.rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
-		ret = ath11k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id,
-						       ar->dp.mac_id + i,
-						       HAL_RXDMA_MONITOR_STATUS,
-						       DP_RX_BUFFER_SIZE,
-						       &tlv_filter);
-	}
-
-	if (enable && !ar->ab->hw_params.rxdma1_enable)
-		mod_timer(&ar->ab->mon_reap_timer, jiffies +
-			  msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
-
-	return ret;
-}
-
 static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 {
 	int recovery_start_count;
@@ -6720,7 +6691,7 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	/* Configure monitor status ring with default rx_filter to get rx status
 	 * such as rssi, rx_duration.
 	 */
-	ret = ath11k_mac_config_mon_status_default(ar, true);
+	ret = ath11k_dp_tx_htt_mon_status_ring_config(ar, true);
 	if (ret) {
 		ath11k_err(ab, "failed to configure monitor status ring with default rx_filter: (%d)\n",
 			   ret);
@@ -6764,7 +6735,7 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 	ath11k_mac_drain_tx(ar);
 
 	mutex_lock(&ar->conf_mutex);
-	ret = ath11k_mac_config_mon_status_default(ar, false);
+	ret = ath11k_dp_tx_htt_mon_status_ring_config(ar, false);
 	if (ret)
 		ath11k_err(ar->ab, "failed to clear rx_filter for monitor status ring: (%d)\n",
 			   ret);
-- 
2.53.0


