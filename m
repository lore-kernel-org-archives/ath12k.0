Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D8860A3814
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DOpx0vI1;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VW7nrCsh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IVI+E4lVvzH0xPK1nGkKBrD6HT0i5I2VokmnzzKBYKc=; b=DOpx0vI1rHRxOa
	PFZji2eR8yM+8xwYu9107NOK0/mwQGr3bkWcI0ZxlPor/zdCP4ykS8LkNF1r6KfVvsfVU8+5qQwhg
	aUXtfM8H1LsKsTECNBup+gdYEH+i05VCnYXEPMushYq3dtjbYEHuEHJA2MMPsXxZ2fCC9GUxjJ+KU
	0KEAJ6SG4sHoou5FwBTYHTZhsOtuCQPgGJjT0e4ursUlBE3uXPy8o286WesnezrZVm9+FIHXOpuU3
	9k1nJYlhogBzMjmnTP+pmahYGGMamSRjLDLHtIgdzkmi6m1A5VQu5d+qP6xUnLaI67pZTJViI6+Rb
	atoCOFkGTAssnZK2LYiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLq-00000003lz4-1lmK;
	Sun, 06 Dec 2026 16:44:38 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLj-00000003ldG-3XNB
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:36 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so3299782a12.2
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575469; x=1797180269; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVI+E4lVvzH0xPK1nGkKBrD6HT0i5I2VokmnzzKBYKc=;
        b=VW7nrCshEPEV5e1yB/JLj/nQhb4M/QWSQ+/i9Jh0xIdZ10PFJJt+dvFu14btJFhvUJ
         78yQ9D2zwqi/AeduizIGQaV4lXZK3FJBpOzpQ6ddFjoqEpbbCmiwoV+x5WpF+iXszH8L
         sGGElVMCZIUF5MUep4NTcsE0R/3XtvLNSP708gcspMY16ORK88TdJI9gzaq5oqXatZ6s
         vGgnYMezWBMxFicMYc2cU5mtW4EwLGX07Vld5ue+QRB052hmgLP58ewcaJFjWwgDiAB7
         vVr8IS8mwLL8uh8TlMxaobbwprEJ3PSba5n3EnjoqP3+D+WW2g5/H2h07bzZQIfuXbzL
         SKZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575469; x=1797180269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVI+E4lVvzH0xPK1nGkKBrD6HT0i5I2VokmnzzKBYKc=;
        b=hHc9BEeyoXkmVXYrTFbXwFa0hIJkdKFbfs5anVobaZm999jClw6BLgGv0kntULhgR6
         x9XZ/41bGrmrReqt2gTdX9RoThPoENMz/XwcO1MxL4hVa5Oe6ARB0Pg0tmleDCR/WdTR
         4z5X28sSDNw7akUpV1ThQk/uVegHQmNUy2uzpEImgh2nLwOlRUZ/b7rNUcmHynC9NsXo
         kfmtpMtFW9DXnVwIeiqn/Ak9g3PjGTRWmvAfQB3IojxHXKmabNS/I4gXS+CFQJXzdivn
         qZhsAEh/aX3pu0Q/B7zLfu2mQGjKWkejIvcdwR7UzjIQ5/SuOI0CHOa+V4ddmVp4gn74
         c3UA==
X-Forwarded-Encrypted: i=1; AL+hErFle67EaCQwgCEUIT9qKk+iIacIGAXP2tIuKwV3fSlVBwTmhtvtdfVfNJIwRYhUu0FbB06fVhk=@lists.infradead.org
X-Gm-Message-State: AB4q+uEqrBXl61FW60czihwJjOCQwCG1Etxo7d2uPe7NJ1Ynu4kj36aB
	Fzjj2eTSSY7k+AC4LRMEYgO4jq9SZnWSdeNXtckOUBd1bm9e6cAEFRl9UrXZHaAahA==
X-Gm-Gg: AZFdTZfjgilNaz3fLRsNesT4//XeJkzvl4mm9RBJ+oLdWgQNGSd0qY2llB2ycYAFRXD
	5oq98RqC2AK4D3nllMfpdQwXQzrsS251e1c7blUVWZEkqjCxGgZv5GyjzPnkhjrbpya9PxEa9y7
	Vy7UmVLx7p2/d0icZO8bp+C/KYHOs5dNjmNAt5fnuL7VNz0iK0OiK9T9shDF1QOS9SZpiRGUwg4
	EbTlUCAZwKnpCUv6O1Y9pKfNu+ZxXkNOGSKWKPKZUKjYRomB6CtCyP2jq58uQMEibStss+WQJ9R
	MOjeW8AEbsncIALtQaYnsAefcDBIgOf8ZK2FQ29efLwYGrdnvg/O/T3TOPFUORnwUYt0hrk+K91
	9C2x6tpKOs4vX3hv1XFBK2sOQ9vmO0QPFMmhTjf9njv6ZIfuXp3MFBTVwzysMlrO8UQTkUFZR0X
	aaK8SBBwlRyhbokMGIkoIE4oSI3FimH9CgJP29aPo2lxwclP/RrR1zoTpZr7VRg/hTdtxhZx1Q+
	vK3hxc3F3TV3/3o7Z8x/pN+HrSDDrNedfHRCCdNPFxOH+Dz7xQb5g5ik/Xq7r0MfFz48Tp116S4
	/gHbLS9xv0MrRiXgJ4Abgq+f8Q9PzLGjpTH1tLPGGBvronfYC7gcm7oLN6pArqi7yWD684E2lb+
	VK5fSWoD9rzxwB5JY1FF/rPCLSSDZT657FkOxlUup8J2Ko0FA1bkbo7Z9a3xkwmd9TuNWra6tVd
	Tt/d0UKsILWl44Wgz5pWAfVWECWWzZzFRI9/3wOmGoVQ9p1Nnd59JjsugFqdaSbISiTCVXjsAHi
	FB7Hlncp2YwZZjymPekfh4NojjcesL6/9zd5+Wj2w9/62pFq6h701ovqwZ87JGjw5r0U3S3tuOK
	QwwkemIY5IMA/mb9FZIJC9q8Td2H2Ca0IF0eA0rvWS8=
X-Received: by 2002:a05:6402:1f02:b0:6ba:9025:53c2 with SMTP id 4fb4d7f45d1cf-6bcc192e4admr4528544a12.20.1796575469359;
        Sun, 06 Dec 2026 08:44:29 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:28 -0800 (PST)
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
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 10/14] wifi: ath11k: fix the DMA direction of a reinjected RX buffer
Date: Sun,  6 Dec 2026 17:44:08 +0100
Message-ID: <20261206164412.2654357-11-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_084432_225775_ACF0091A 
X-CRM114-Status: GOOD (  12.02  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_dp_rx_h_defrag_reo_reinject() maps the defragmented MPDU with
DMA_TO_DEVICE and hands it to the REO in the RX buffer IDR of the refill
ring. When the REO returns it, the reap and teardown paths unmap it with
DMA_FROM_DEVICE like any other RX buffer. The DMA API requires the unmap
direction to match the map direction, and with CONFIG_DMA_API_DEBUG the
unmap is reported.

The host writes the buffer before the REO reads it and reads it back
afterwards, so map it DMA_BIDIRECTIONAL, and unmap every buffer of the
refill ring through one helper that picks DMA_BIDIRECTIONAL for a buffer
with is_frag set, which ath11k_dp_rx_h_defrag() sets on the reinjected
buffer, and DMA_FROM_DEVICE otherwise.

This is the fix Lorenzo Bianconi posted for ath12k, "wifi: ath12k: fix
DMA direction for re-injected Rx buffers" (Link below).

Fixes: 86a03dad0f5a ("ath11k: Change DMA_FROM_DEVICE to DMA_TO_DEVICE when map reinjected packets")
Link: https://lore.kernel.org/all/20261115-ath12k-fix-dma-mapping-for-reinject-packets-v4-1-27efef2890f8@oss.qualcomm.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 49 +++++++++++--------------
 1 file changed, 21 insertions(+), 28 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index dd1197f849f98..066665af6535a 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -433,6 +433,18 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 }
 
+/* A defragmented MPDU is reinjected in the buffer of its first fragment,
+ * which the host writes and the hardware reads, and is reaped like any
+ * other RX buffer. Unmap it in the direction it was mapped.
+ */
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
@@ -445,8 +457,7 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 		/* TODO: Understand where internal driver does this dma_unmap
 		 * of rxdma_buffer.
 		 */
-		dma_unmap_single(ar->ab->dev, ATH11K_SKB_RXCB(skb)->paddr,
-				 skb->len + skb_tailroom(skb), DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ar->ab, skb);
 		dev_kfree_skb_any(skb);
 	}
 
@@ -2832,9 +2843,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		spin_unlock_bh(&rx_ring->idr_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		dma_unmap_single(ab->dev, rxcb->paddr,
-				 msdu->len + skb_tailroom(msdu),
-				 DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ab, msdu);
 
 		num_buffs_reaped[mac_id]++;
 
@@ -3572,7 +3581,7 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 
 	paddr = dma_map_single(ab->dev, defrag_skb->data,
 			       defrag_skb->len + skb_tailroom(defrag_skb),
-			       DMA_TO_DEVICE);
+			       DMA_BIDIRECTIONAL);
 	if (dma_mapping_error(ab->dev, paddr))
 		return -ENOMEM;
 
@@ -3638,7 +3647,7 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 	spin_unlock_bh(&rx_refill_ring->idr_lock);
 err_unmap_dma:
 	dma_unmap_single(ab->dev, paddr, defrag_skb->len + skb_tailroom(defrag_skb),
-			 DMA_TO_DEVICE);
+			 DMA_BIDIRECTIONAL);
 	return ret;
 }
 
@@ -3859,7 +3868,6 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct dp_rxdma_ring *rx_ring = &dp->rx_refill_buf_ring;
 	struct sk_buff *msdu;
-	struct ath11k_skb_rxcb *rxcb;
 	struct hal_rx_desc *rx_desc;
 	u8 *hdr_status;
 	u16 msdu_len;
@@ -3877,10 +3885,7 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	idr_remove(&rx_ring->bufs_idr, buf_id);
 	spin_unlock_bh(&rx_ring->idr_lock);
 
-	rxcb = ATH11K_SKB_RXCB(msdu);
-	dma_unmap_single(ar->ab->dev, rxcb->paddr,
-			 msdu->len + skb_tailroom(msdu),
-			 DMA_FROM_DEVICE);
+	ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 
 	if (drop) {
 		dev_kfree_skb_any(msdu);
@@ -4324,9 +4329,7 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 		spin_unlock_bh(&rx_ring->idr_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		dma_unmap_single(ab->dev, rxcb->paddr,
-				 msdu->len + skb_tailroom(msdu),
-				 DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ab, msdu);
 
 		num_buffs_reaped[mac_id]++;
 		total_num_buffs_reaped++;
@@ -4394,7 +4397,6 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 	u32 msdu_cookies[HAL_NUM_RX_MSDUS_PER_LINK_DESC];
 	enum hal_rx_buf_return_buf_manager rbm;
 	enum hal_reo_entr_rxdma_ecode rxdma_err_code;
-	struct ath11k_skb_rxcb *rxcb;
 	struct sk_buff *skb;
 	struct hal_reo_entrance_ring *entr_ring;
 	void *desc;
@@ -4449,10 +4451,7 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 			idr_remove(&rx_ring->bufs_idr, buf_id);
 			spin_unlock_bh(&rx_ring->idr_lock);
 
-			rxcb = ATH11K_SKB_RXCB(skb);
-			dma_unmap_single(ab->dev, rxcb->paddr,
-					 skb->len + skb_tailroom(skb),
-					 DMA_FROM_DEVICE);
+			ath11k_dp_rx_unmap_buf(ab, skb);
 			dev_kfree_skb_any(skb);
 
 			num_buf_freed++;
@@ -4923,10 +4922,7 @@ u32 ath11k_dp_rx_mon_mpdu_pop(struct ath11k *ar, int mac_id,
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
@@ -5555,10 +5551,7 @@ ath11k_dp_rx_full_mon_mpdu_pop(struct ath11k *ar,
 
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


