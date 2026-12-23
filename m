Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818F960A2626
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vTTZC1Ff;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Xr94IQU3;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hO5cGe5u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VYtvi0JRomgOGOCqymsA/q/UP6GickazPw/1g9jN/zI=; b=vTTZC1Ff3qNXwM
	RIf2Yfn0bZY/UTv/ub+CNDI5FsLMuXG2q05fbQVOHNEdHAxw91gY2qf35V49ErgoSKE1PdDc53Wxc
	faHz8i/vt8vHEXTvIJ6O5/foXJgNHjsYOyAAc5QukqV7iv8CosO9V5lWGFCBKCH5iakaL731aIhRh
	1mjcv3VI8PAeSPGVSxnYbvJcRfY10wXOGhLvnBmX8TWgnn2AdzuQRoB9O1hCP0F6gEFYgvL+H5xzp
	n54792vvGyx+SVW9GwG7s4oUBp/ct7C6R/yamgAClUAPdDyVrXtaqfneCWBLaolU5MPQ/DJyOiOoT
	TZBHqZE/IGz7zsaJbdFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMe-0000000DTOs-34cF;
	Wed, 23 Dec 2026 13:26:44 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMd-0000000DTNM-02lt
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=VYtvi0JRomgOGOCqymsA/q/UP6GickazPw/1g9jN/zI=; b=Xr94IQU3H7lqKkwilEEsc7QQja
	dfLRJ6Nm5owL2DZlgTV2C6yQl49BAkmKbveRj8bJvK2quFRR4RNja+OQXAipxbN8lIzBafeyVpO7B
	Yz4U1H6A3X4/jwv3mqBWR4l+zXLERZbCyHzS5d0Q6Q2CC34wM1xubmDnLtJaNtfJwJN9AQKuhNeMl
	NzGhZHIljKzDDQ7kJuMh3/wAEX1LX7nTERSH6el9pjnxPbNFeESy1rUg6nbOZVmSDDjiOhp7EtWuw
	FWVekROl9JKJxW0nJeOTJSYGea4ZthO2AkgtFcoImUPqZ0Gc9mudu+8eOkUS9MFlxGwXeaDrvlhsW
	c4dOPiyg==;
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMX-0000000CHfI-1b0u
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:41 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c59f95a796eso140392866b.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032396; x=1798637196; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VYtvi0JRomgOGOCqymsA/q/UP6GickazPw/1g9jN/zI=;
        b=hO5cGe5u0KtMLiYY60tfVrFKoMAnHNakxC90/FWOlMuXRvnV8/YZWW8ug7oOcwKQJ+
         vtg4xABFdubZdFFLfoyQ8ZgZ6sJnPCnx5qv1Q2PqUsXdFhLhswOGRr4MtptKemwrsO35
         ivQKbavha3JlNMe9wcNbI8k43Zz4cp45epLWmWi/Hv0CzaFsNsO9rNFl7q3w2q3VFb/+
         zs2sYeMnluvbTNVpxenW18yO27zAw56jyzQot3UCVUjaD7VW4uBH31UFVRV59j7XPkns
         PBTjgtiH1imd44uxa2aVFrehOmpoX+q9EQwcxl+gYsRsvN/6WjKi4wXyz5TO1Qh9/Xx6
         MbxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032396; x=1798637196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VYtvi0JRomgOGOCqymsA/q/UP6GickazPw/1g9jN/zI=;
        b=jOVolDcq2f1BRALGMzZlaNKZMgGG66ZTFAHIUIXRnmG2OnoHf7pqTos++ymo1lPxCm
         T1zzYyW2clgELl1/cfPZktclPNi/9a5FcPXxggwUlnVESI6DSPKeg23VAuX/PBukfo1M
         0vdpZBihy6W/MO98jZdPQPvAnNTBN4IzVtVVj1wI6grQ3kke3kKonCV/gB8y6jH3yaFU
         Pet2GOsjRb0iXlm2poyRevR3/TLeEe2GtfOHbcZtZtI4b2Cuy1OoFyDrHla1tKj/EQw/
         0n86C5rHteuFPhCiPSK9mkgWFAkU8Gc18Hks334oom53zg5rGnYXWbmZC08Al8sQftbY
         V38g==
X-Forwarded-Encrypted: i=1; AL+hErFvBLd8IhH1EmFaSRfhtF36tB66gYrqEW0aCSesWZbc2y7CRiR3K3gRA4kBay3kmf0Jats9xDY=@lists.infradead.org
X-Gm-Message-State: AB4q+uEjRa/JIZAAoJCKtGmb1H72O1yALI/ShKW7HrCKqQPrJErQTriW
	3qqBh4FPcWSyz7K2rAM441CHRaQVjlA33EMjeYxBYgXzLqcNlwBMGTz7wOCs6/dkVw==
X-Gm-Gg: AZFdTZfB0jE4eLa5+n1MLzpBbDJfH0x6UgvQTZVtllDT7k7Vbdpam/8GxtnQZ9oLaiK
	vhvDFuRsXVje+yKwVv2JhGoEAwvFmsmojI4zu/YVUsl507tfqjKVCyRm4M/FuX4V32KBEWn+R28
	+9C0y7Vlht6A+Cg3g4u5BJ58eAJPwHJz7HdOgPo7h4bEdMl1W9X146NZs2GuOTSMxCSjt2MfLKY
	dOlssp71NOwhh0M+D1qoviqvr5CdcuQKNPPaWzPQ3otbtTIwnLh9BDCrv06qtOAMjRLwUR9f8Mg
	IJIn+Xnrfsayz4a2nsa4pI1+2ZThi57U5gPBm8By5NhcXuhsDIbMJEQUK4MY1EFGYn1Tas3yUk6
	p7Vh3GCa4WtUekVQiysHMUBYtUXjU/2XO5H56fP+URFvNljPYyDq4v5RyvpV4c/gd+e8QN3ar5n
	0KSiibKiBAd3Gl5YOO3KbAV4dumMDkhtQ/kqwRlVtz0oLYds1oGZQjE3as7qj5UsUDUS+T0XVaZ
	5wiVzp+3W8hhLYkYBXU76HV26f7+/8x0P9RrPoo/+BlpYQknU35jw5hNtyJWz/2HsVwT3zaUSmC
	bzLzmqOIpfn5tKcH/TgDieeHx1dR36EKmpQHlThjw/zA+7YVzO4arlwMrRcBktTfYC/3WhM3pWS
	U4oLWl8Ed6HU0K3pSOKKwucDdjYsGyfpK60Ok7f4UtdrDncFwfgBUr92xGfq83hvGzhybPmCsuE
	fad6XE9QKM8UxpNJsHtRaJCxxn+qOgB+66pvZJNJIPS8NFtqpgi9rhA4l5rMVBmTQsnYrMcR6nG
	qsV8Sj09LhsF22SK3VhWdIt6X+x9IyVsfSR8Iyda2pUJvmB3zmL/ZrhPuFtT/VdwTM/v08TVkKT
	4D9ReMeQl/6eyJDvfQiHeaZHk0kn0ZTqDQ==
X-Received: by 2002:a17:907:b420:b0:c55:46b8:c9d1 with SMTP id a640c23a62f3a-c59ea802039mr372821466b.10.1798032395828;
        Wed, 23 Dec 2026 05:26:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:35 -0800 (PST)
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
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 01/14] wifi: ath11k: set up a TX frame before a completion can find it
Date: Wed, 23 Dec 2026 14:26:20 +0100
Message-ID: <6e0a020dca94a9db0077c6a127f5a14e302bf923.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132639_618300_05C5A9DB 
X-CRM114-Status: GOOD (  16.27  )
X-Spam-Score: -0.2 (/)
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

ath11k_dp_tx() puts a frame into the TX IDR first and encapsulates it,
maps it and fills its control block afterwards. Until then a completion
that names the new msdu_id finds a frame without a DMA address and a
radio in its control block, and frees it while ath11k_dp_tx() is still
working on it. No firmware is known to complete a frame that was not
queued to it.

When a TCL ring is full, the function also starts over for the next ring
and encapsulates the frame a second time: a protected frame in raw mode
grows by a second MIC, and a native Wi-Fi QoS frame, whose QoS control
field the first pass removed, is taken for a non-QoS frame and loses its
TID.

Set the frame up once, before it enters the IDR, and repeat only the
ring selection for the next ring.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: d687275b268b ("ath11k: Add dynamic tcl ring selection logic with retry mechanism")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 82 ++++++++++++-------------
 1 file changed, 40 insertions(+), 42 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..057230da71f61 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -110,36 +110,6 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 	ring_selector = ab->hw_params.hw_ops->get_ring_selector(skb);
 
-tcl_ring_sel:
-	tcl_ring_retry = false;
-
-	ti.ring_id = ring_selector % num_tx_rings;
-	ti.rbm_id = ab->hw_params.hal_params->tcl2wbm_rbm_map[ti.ring_id].rbm_id;
-
-	ring_map |= BIT(ti.ring_id);
-
-	tx_ring = &dp->tx_ring[ti.ring_id];
-
-	spin_lock_bh(&tx_ring->tx_idr_lock);
-	ret = idr_alloc(&tx_ring->txbuf_idr, skb, 0,
-			DP_TX_IDR_SIZE - 1, GFP_ATOMIC);
-	spin_unlock_bh(&tx_ring->tx_idr_lock);
-
-	if (unlikely(ret < 0)) {
-		if (ring_map == (BIT(num_tx_rings) - 1) ||
-		    !ab->hw_params.tcl_ring_retry) {
-			atomic_inc(&ab->soc_stats.tx_err.misc_fail);
-			return -ENOSPC;
-		}
-
-		/* Check if the next ring is available */
-		ring_selector++;
-		goto tcl_ring_sel;
-	}
-
-	ti.desc_id = FIELD_PREP(DP_TX_DESC_ID_MAC_ID, ar->pdev_idx) |
-		     FIELD_PREP(DP_TX_DESC_ID_MSDU_ID, ret) |
-		     FIELD_PREP(DP_TX_DESC_ID_POOL_ID, pool_id);
 	ti.encap_type = ath11k_dp_tx_get_encap_type(arvif, skb);
 
 	if (ieee80211_has_a4(hdr->frame_control) &&
@@ -193,10 +163,8 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		ath11k_dp_tx_encap_nwifi(skb);
 		break;
 	case HAL_TCL_ENCAP_TYPE_RAW:
-		if (!test_bit(ATH11K_FLAG_RAW_MODE, &ab->dev_flags)) {
-			ret = -EINVAL;
-			goto fail_remove_idr;
-		}
+		if (!test_bit(ATH11K_FLAG_RAW_MODE, &ab->dev_flags))
+			return -EINVAL;
 		break;
 	case HAL_TCL_ENCAP_TYPE_ETHERNET:
 		/* no need to encap */
@@ -204,17 +172,15 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	case HAL_TCL_ENCAP_TYPE_802_3:
 	default:
 		/* TODO: Take care of other encap modes as well */
-		ret = -EINVAL;
 		atomic_inc(&ab->soc_stats.tx_err.misc_fail);
-		goto fail_remove_idr;
+		return -EINVAL;
 	}
 
 	ti.paddr = dma_map_single(ab->dev, skb->data, skb->len, DMA_TO_DEVICE);
 	if (unlikely(dma_mapping_error(ab->dev, ti.paddr))) {
 		atomic_inc(&ab->soc_stats.tx_err.misc_fail);
 		ath11k_warn(ab, "failed to DMA map data Tx buffer\n");
-		ret = -ENOMEM;
-		goto fail_remove_idr;
+		return -ENOMEM;
 	}
 
 	ti.data_len = skb->len;
@@ -222,6 +188,38 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	skb_cb->vif = arvif->vif;
 	skb_cb->ar = ar;
 
+tcl_ring_sel:
+	tcl_ring_retry = false;
+
+	ti.ring_id = ring_selector % num_tx_rings;
+	ti.rbm_id = ab->hw_params.hal_params->tcl2wbm_rbm_map[ti.ring_id].rbm_id;
+
+	ring_map |= BIT(ti.ring_id);
+
+	tx_ring = &dp->tx_ring[ti.ring_id];
+
+	spin_lock_bh(&tx_ring->tx_idr_lock);
+	ret = idr_alloc(&tx_ring->txbuf_idr, skb, 0,
+			DP_TX_IDR_SIZE - 1, GFP_ATOMIC);
+	spin_unlock_bh(&tx_ring->tx_idr_lock);
+
+	if (unlikely(ret < 0)) {
+		if (ring_map == (BIT(num_tx_rings) - 1) ||
+		    !ab->hw_params.tcl_ring_retry) {
+			atomic_inc(&ab->soc_stats.tx_err.misc_fail);
+			ret = -ENOSPC;
+			goto fail_unmap_dma;
+		}
+
+		/* Check if the next ring is available */
+		ring_selector++;
+		goto tcl_ring_sel;
+	}
+
+	ti.desc_id = FIELD_PREP(DP_TX_DESC_ID_MAC_ID, ar->pdev_idx) |
+		     FIELD_PREP(DP_TX_DESC_ID_MSDU_ID, ret) |
+		     FIELD_PREP(DP_TX_DESC_ID_POOL_ID, pool_id);
+
 	hal_ring_id = tx_ring->tcl_data_ring.ring_id;
 	tcl_ring = &ab->hal.srng_list[hal_ring_id];
 
@@ -250,7 +248,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 			ring_selector++;
 		}
 
-		goto fail_unmap_dma;
+		goto fail_remove_idr;
 	}
 
 	ath11k_hal_tx_cmd_desc_setup(ab, hal_tcl_desc +
@@ -269,9 +267,6 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 	return 0;
 
-fail_unmap_dma:
-	dma_unmap_single(ab->dev, ti.paddr, ti.data_len, DMA_TO_DEVICE);
-
 fail_remove_idr:
 	spin_lock_bh(&tx_ring->tx_idr_lock);
 	idr_remove(&tx_ring->txbuf_idr,
@@ -281,6 +276,9 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	if (tcl_ring_retry)
 		goto tcl_ring_sel;
 
+fail_unmap_dma:
+	dma_unmap_single(ab->dev, ti.paddr, ti.data_len, DMA_TO_DEVICE);
+
 	return ret;
 }
 
-- 
2.53.0


