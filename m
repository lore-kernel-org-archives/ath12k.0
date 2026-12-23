Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 341D1606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 03:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wSlgsn4X;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=LEua0J/8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mjTsN2Jzns+nbbjIBVbMarfmUIQGYI/8aEvFnKfOsQI=; b=wSlgsn4XO/wTx6
	Je4xv5m6Ywi52tE0Ph6yRszicXNrLKq3RDsPBfn2TOCo6v/ep4yrsxzoFr4hb8cH+80g1ZQInjI+0
	SO5RicQisZaI8hXV++gu3EmjS1i04UZAXekK5nfCrRHUjUzxsgye/NWJHQG8SXKGQxdjR+Ap+bXMv
	uWGWG8YL97/k4Pcf6IpFFkSzhVxALjXplM+ewdcUHVSMSUGiXegqvZjhVJvUWnQFdBsRJpLj+B8UD
	vr8pvqV2lVQ/XBG3BcY2uqm4mJEbkntG5hm6nkgTxm+l7oOGyHqhUNDKj23/tZnW9Bl16bE63Z+bM
	bBdEr3i+r4WMMOodGvQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCgy-0000000C2Tn-0x5o;
	Wed, 23 Dec 2026 03:07:04 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCgv-0000000C2TT-1KwP
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 03:07:02 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so12736625e9.1
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 19:07:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797995219; x=1798600019; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjTsN2Jzns+nbbjIBVbMarfmUIQGYI/8aEvFnKfOsQI=;
        b=LEua0J/8WlO6lXsGTpjChlIW2hryM+SAAXJHY6B5X5Pk+qByZtrdIId4U4h/9zmoy4
         QWLspV8zJ8W4G7HjWOUMLx3ZfnpxBHLfOThPfel2WgMFNU1GeWFY8g22Nim41sXpROfs
         A/fFspZsGREdnaKagYeiEZYDcPoLGcljj2qlqxB5aAJQFtPb0lzd4igV9jlVpw6Ymj0a
         3nAZGTttl/nZClMK71B6E8vW1Z5hQyxvp+64a2f1Q83PVoh/hKuYQQ5M9ivsn6zKcHFc
         0gR5dWZEOTULFTjnezOpCz3eC2WXT50zExBPkJUQNoXdZHA7I7JLNiZbEmy+8xG8ZhSF
         +mJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797995219; x=1798600019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mjTsN2Jzns+nbbjIBVbMarfmUIQGYI/8aEvFnKfOsQI=;
        b=sunZ3iEKCzpBcYT6Q+n5FUEziHnwFW6JAgVy4fVkAlR9+ANJAzD0h+Ke+YB8ZM3847
         v2rJGqfm2YF/DhR/5jbDVU1FxIFBoHyhFFIRsus9i6g4M0GPabDCndaDZ/NYpwy6UKsv
         LHRqrQUPAfk8Q9uNjnJ1TV9tkIZ/2fz40FsF8Fe764IjYsGrH5RLcMKwqBMxKsD4r2dL
         tiGUc7k3rJgJI5XDpxjzi/kqQDta833vFb7pBZo2OaugDDyqFl2CFt/BfZKwNrNa/Y52
         GJrAmrC53err5aLigEao9t7AgVcwzCWUvQNmwRpVIynYNU1bY2xtYGqP3//I9DkSg3oQ
         /00Q==
X-Forwarded-Encrypted: i=1; AL+hErH9Lj3xt/9OlMmAS7/nIMbv4nxq8MrR2EQ89yBepsiy+wmSeRaKE0WmvQoQcpjrIUe3DNUVG2o=@lists.infradead.org
X-Gm-Message-State: AB4q+uEbE5fMaCFVwb6PsjQOZQDAM1m55jAlgi/wvn5fRALBITenb9H4
	Pt/UBFoHuI/2hVMwrOJT9ZawiVVuuIX9gKgi0oFML3jK64S9QaBnTu5mYCNUrmusTA0ROguazDf
	4gIT8Dr2v
X-Gm-Gg: AZFdTZfkk6r32SMT5daIdFMSzq/LM8QA7mdPSshiUlvlJnJuCa0tqwRO/6WJBlx8bqV
	pPwMIQgHhb1jdvkRbIwiL1Ev2/Mzm1p0zNFlMJtVSE8aSN01stTyvi9D7Qc/bi6ZRGJDqGgSrjl
	Oo5mH9TLbkiGE3iRcQgW0PpvtXUAX3QGl+9elFibWvBBCW3BMBEPLk2fJbqlYrNkY4om7uO/sB9
	H19l/3T1rIWZWPHPhfZUCDx0MQ8J/0PwsvlgZb74RO2Vu2k6oWy/beUaVNcM13vX/luEb8BX+ts
	/YkFXU4ubcEw/pHQXEzCxBkUxdN5dtPb56i6UisqPvz3gbT5JhWFx35ErptthKqSCYJ1owVlNda
	WO1N9/w9v6dh9ha7qZJfKbJvJEf6GZA5r7beKcKc3mK4QXapGqONaSk7kPg5kv3ZuuvHI2ArK6n
	XoPN6gSfs/p+OpX3+oJznNJHchTa3vghbbngbcM1qFBr28VmUO4Th7XWkk8qKox5zwpov0aNJCw
	s+K+9r32uF5EWUbU7SzFx1Il4pJb48Q3IfhCFOMU/vQdLAfrbGkRM7U39OdMmmlLBA9OEF44EtE
	yYoF9Lvzxr+gNMwUaFKSSbwXTNxL0Nl3g99ItaPyBLuAIDf1YHMhbbs2pzeoFy++E9d5YV0ewmb
	1td9609idZ61tp3EMNLDYjDroF6H6rqs9nacszEYNyeSOsP8rkdabMigVrPukPEBeXCSdBHHs3S
	Yu8l4/xFVGdZw4nzvyCZHXDMowFNogmp+AyOazmyRqHOhHdXteJHv5qo3761jhWB2CDE/s760OB
	3zDi0BarakcO66cALoTnVvpV/4kUz9rjUGwpJQOqL62L7yDL2WdjJuBMv9JOrhDKYlabEZaouO/
	4FCi3paoDNWUkP2l8Y95x3gBNWjYV25iNQ==
X-Received: by 2002:a17:907:9410:b0:c55:6192:70f4 with SMTP id a640c23a62f3a-c59ea941641mr290735566b.38.1797994878421;
        Tue, 22 Dec 2026 19:01:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:18 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 12/15] wifi: ath11k: fix the DMA direction of a reinjected RX buffer
Date: Wed, 23 Dec 2026 04:00:46 +0100
Message-ID: <66bccf201d1d1d98ad18719868f60848dfe96513.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190701_398369_1C9FB885 
X-CRM114-Status: GOOD (  11.62  )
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

A defragmented MPDU is mapped DMA_TO_DEVICE when it is handed back to the
REO, and unmapped DMA_FROM_DEVICE like any other RX buffer. The DMA API
requires the same direction for both, and CONFIG_DMA_API_DEBUG reports the
unmap.

The host writes the buffer before the REO reads it, and reads it again
afterwards. Map and unmap it DMA_BIDIRECTIONAL; is_frag marks it.

Lorenzo Bianconi posted the same fix for ath12k (Link below).

Fixes: 86a03dad0f5a ("ath11k: Change DMA_FROM_DEVICE to DMA_TO_DEVICE when map reinjected packets")
Link: https://lore.kernel.org/all/20261115-ath12k-fix-dma-mapping-for-reinject-packets-v4-1-27efef2890f8@oss.qualcomm.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 46 ++++++++++---------------
 1 file changed, 18 insertions(+), 28 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 7188aad8d958b..426ba22c6de93 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -433,6 +433,15 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 }
 
+/* is_frag: mapped by ath11k_dp_rx_h_defrag_reo_reinject() */
+static void ath11k_dp_rx_unmap_buf(struct ath11k_base *ab, struct sk_buff *skb)
+{
+	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(skb);
+
+	dma_unmap_single(ab->dev, rxcb->paddr, skb->len + skb_tailroom(skb),
+			 rxcb->is_frag ? DMA_BIDIRECTIONAL : DMA_FROM_DEVICE);
+}
+
 static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 					 struct dp_rxdma_ring *rx_ring)
 {
@@ -445,8 +454,7 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 		/* TODO: Understand where internal driver does this dma_unmap
 		 * of rxdma_buffer.
 		 */
-		dma_unmap_single(ar->ab->dev, ATH11K_SKB_RXCB(skb)->paddr,
-				 skb->len + skb_tailroom(skb), DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ar->ab, skb);
 		dev_kfree_skb_any(skb);
 	}
 
@@ -2839,9 +2847,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		spin_unlock_bh(&rx_ring->idr_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		dma_unmap_single(ab->dev, rxcb->paddr,
-				 msdu->len + skb_tailroom(msdu),
-				 DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ab, msdu);
 
 		num_buffs_reaped[mac_id]++;
 
@@ -3579,7 +3585,7 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 
 	paddr = dma_map_single(ab->dev, defrag_skb->data,
 			       defrag_skb->len + skb_tailroom(defrag_skb),
-			       DMA_TO_DEVICE);
+			       DMA_BIDIRECTIONAL);
 	if (dma_mapping_error(ab->dev, paddr))
 		return -ENOMEM;
 
@@ -3645,7 +3651,7 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 	spin_unlock_bh(&rx_refill_ring->idr_lock);
 err_unmap_dma:
 	dma_unmap_single(ab->dev, paddr, defrag_skb->len + skb_tailroom(defrag_skb),
-			 DMA_TO_DEVICE);
+			 DMA_BIDIRECTIONAL);
 	return ret;
 }
 
@@ -3866,7 +3872,6 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct dp_rxdma_ring *rx_ring = &dp->rx_refill_buf_ring;
 	struct sk_buff *msdu;
-	struct ath11k_skb_rxcb *rxcb;
 	struct hal_rx_desc *rx_desc;
 	u8 *hdr_status;
 	u16 msdu_len;
@@ -3887,10 +3892,7 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	idr_remove(&rx_ring->bufs_idr, buf_id);
 	spin_unlock_bh(&rx_ring->idr_lock);
 
-	rxcb = ATH11K_SKB_RXCB(msdu);
-	dma_unmap_single(ar->ab->dev, rxcb->paddr,
-			 msdu->len + skb_tailroom(msdu),
-			 DMA_FROM_DEVICE);
+	ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 
 	if (drop) {
 		dev_kfree_skb_any(msdu);
@@ -4334,9 +4336,7 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 		spin_unlock_bh(&rx_ring->idr_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		dma_unmap_single(ab->dev, rxcb->paddr,
-				 msdu->len + skb_tailroom(msdu),
-				 DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ab, msdu);
 
 		num_buffs_reaped[mac_id]++;
 		total_num_buffs_reaped++;
@@ -4404,7 +4404,6 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 	u32 msdu_cookies[HAL_NUM_RX_MSDUS_PER_LINK_DESC];
 	enum hal_rx_buf_return_buf_manager rbm;
 	enum hal_reo_entr_rxdma_ecode rxdma_err_code;
-	struct ath11k_skb_rxcb *rxcb;
 	struct sk_buff *skb;
 	struct hal_reo_entrance_ring *entr_ring;
 	void *desc;
@@ -4459,10 +4458,7 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 			idr_remove(&rx_ring->bufs_idr, buf_id);
 			spin_unlock_bh(&rx_ring->idr_lock);
 
-			rxcb = ATH11K_SKB_RXCB(skb);
-			dma_unmap_single(ab->dev, rxcb->paddr,
-					 skb->len + skb_tailroom(skb),
-					 DMA_FROM_DEVICE);
+			ath11k_dp_rx_unmap_buf(ab, skb);
 			dev_kfree_skb_any(skb);
 
 			num_buf_freed++;
@@ -4933,10 +4929,7 @@ u32 ath11k_dp_rx_mon_mpdu_pop(struct ath11k *ar, int mac_id,
 			}
 			rxcb = ATH11K_SKB_RXCB(msdu);
 			if (!rxcb->unmapped) {
-				dma_unmap_single(ar->ab->dev, rxcb->paddr,
-						 msdu->len +
-						 skb_tailroom(msdu),
-						 DMA_FROM_DEVICE);
+				ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 				rxcb->unmapped = 1;
 			}
 			if (drop_mpdu) {
@@ -5565,10 +5558,7 @@ ath11k_dp_rx_full_mon_mpdu_pop(struct ath11k *ar,
 
 			rxcb = ATH11K_SKB_RXCB(msdu);
 			if (!rxcb->unmapped) {
-				dma_unmap_single(ar->ab->dev, rxcb->paddr,
-						 msdu->len +
-						 skb_tailroom(msdu),
-						 DMA_FROM_DEVICE);
+				ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 				rxcb->unmapped = 1;
 			}
 			if (drop_mpdu) {
-- 
2.53.0


