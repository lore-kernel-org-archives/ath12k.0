Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BA8606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 03:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IFSI4Is0;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NdsJg+wS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KMHJjpy193zsgHMS9rUk8QZq1G6UJYjuxBsKwuGgg4g=; b=IFSI4Is0ytnGle
	Rxxy510e4Mo5oIqPtoZTSCk1XHcP7RqNCL9OK/fW0O8Asu0CFs3swPTAreMj4lN65VCJFsPt3S0wB
	iuE9OtAz71pP2rvADT2huJ5h2NH1KrUbNnI/VKLLE1a8nocsMbJlns7QjQgDVxm3o3GQGO44sFtrH
	BLByRyzFiJut3PErw2KobwGQHcGhmvQzO4ND6dFYSbtU9rTvLspUoinOhG+82es/cV8yn3SMWqQEe
	uF1Lt0btvm/yrqhkil3i5m1e9bcBS1U7W9jo4Gw6rGfnREb6S+8IxJqfwyK/kcQ5kEgvuWOEGNx3f
	92xSi3mnggOqmV7fzivA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCjX-0000000C37K-1MYk;
	Wed, 23 Dec 2026 03:09:43 +0000
Received: from mail-lj1-x232.google.com ([2a00:1450:4864:20::232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCjT-0000000C36q-1mx6
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 03:09:41 +0000
Received: by mail-lj1-x232.google.com with SMTP id 38308e7fff4ca-3c3506ec257so4998191fa.2
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 19:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797995377; x=1798600177; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMHJjpy193zsgHMS9rUk8QZq1G6UJYjuxBsKwuGgg4g=;
        b=NdsJg+wSS563nMJcKB95DFYPmQhTvT+wQZIZT86+EQ46/Rz6aksMYyR5w8W8SsdBB/
         ZzyDUsJNVu+UwsS8k0IQ6SUmQDFBljOVCq7t0hxA3KxWqBMbRfZC6t0y4zIgNR56gaHP
         o+gR42sf/s5lMI1m5+F0RNjTxlcQ/M4471f5JvekjwQAIdg7FBYWZiccm6m+1UXGSLjb
         kceMQEQFY6iFlD50p/2MZwGBI3UBC4T2npeB6ylaUYy7XpoPnMtdAPWtk717qoevDYLj
         Ib4+TFNmJOjoJDSb+BajUFKVxowcZyNs9FkRVJjDLs6rQtBJ3OcUNJNuOu6FNELjmiLS
         3Rkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797995377; x=1798600177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KMHJjpy193zsgHMS9rUk8QZq1G6UJYjuxBsKwuGgg4g=;
        b=gv/e5vX+OrjHFxbhwNFPkEvw7QHjVEE7mk4wmbY+x0mZWcGINCKaf0JGbhOAgtKQ6p
         iA6ebXKI2WEvBM4KfKrJ66leAVBSwEv+QA8NRSvfamktDvibC1j0XycVBfJ0DvNyu5H6
         Ib+lb8zmjpdLRS9AJ6tzdF805eB8cKJ41zk54xXUhGye+iTda03O52YAhklipXShf6s+
         MqVVI4mFxqVfXncpcHOKYW26prNAi24KauMsRsfg8P7h2h+c1lkEy1vXNxdMpW+0SY7F
         arDhIaCP72QFOjC3zbvHx/8YJYy2QCB/qBefAverHdaQjvRqMtxo8giyqRImlAJOZXVy
         v1vQ==
X-Forwarded-Encrypted: i=1; AL+hErEf7TMUUOqlJQAGdVq6hMDAkfCXAYeQkYTJrzE4vxgPeJIUwKcIURHlWvFkhUg+9rvIMsk3i+c=@lists.infradead.org
X-Gm-Message-State: AB4q+uEEf//0PEi2VThZbeAtfC4saiJsiaSF7X0DKhfGXAr3TTE5YTrF
	EHnAgoed+4RBjK09TEdFAi8agy41Yw0vDUoAvNyEGop6tflemAPmvBp0Z9QlF+5RW8AM1SPIoYI
	aggc7xbNe
X-Gm-Gg: AZFdTZduHUF6N0Wpl3GpVZNfz6QQtq5+n7jT20SHbQ8SDg4BlEnGyNVyAB6e/WnEB7d
	RfRKtv4D62xM5N03SSwtB+VSlbMZP5m2s9XofDJsyqQsDuuS+wv7NctHjUs+gX9aUkQWaeWIDAS
	j5MpeOXCS1bx/Q6obsTJBzm982PRWRFLeeawexm76d/mQeoiAjjJYgrwibDOoPTrpT3SmfjY9k0
	7dkNF5L/srmU1RhqLnSWL/3MugzWR5SzcSxaqQLigD4h5RLMqbw22xGs17h9pfF+LBMoYzABF5b
	dKlTzzN5fwp0Ci8xa7SQGj6gpm/jiT0WRVBobCYLFUlncu49ivDZo7m+hpx83JLVO9My+6TMqNs
	0vlvT2yyxr9FdyWvABbNtYCkIDhbjJxa/GX0j7FCvvd0A42yhnaSXV0SWfLSqNKhB6pCY2RMzIA
	h8fsKturoVY9QKgxCKX5vPbShTjGBiX3ycC/dWNBOXus27GglZr5HM0f3qx82VixkN6IxgE208t
	SO1OQSEIfQ1fifE6BFuLSPDTmJz/OYbRrk/hpMCYf2niS1CSxLjRfgqShTsEQSo4QrPiKPkHfQo
	bbIy9vnEvdCdnWgh+6UQAg3PtZS+0jJVBayIM3EaaEvkAmdSQAnhDbeBLlC5zos2IVimBb5chVE
	c+Jju/2ZwEzAy8PrdLFV4C3WUADIuBwiW1PCOXahfjVbjVxz6yL9ci5iqfxoMvCdXK7opHXFNFj
	8U0UHpR9lMG6wl51ozbqJ1b5fUZ0ZBTW0kA8RV24fdAP9zgLQzr5WPwArR+kSSZ5/8t6xtgk0pX
	qdLCrf+VLTIe6TubbgMgRYixw8qNWQsmdVWxB9PMfugjNBV3K3JSAUvaRRoArZW11ycoHZ3Rc5d
	DqvfMuOhaTF61aVbKs4rA04W1/DTn1LI27By3OXCktTDRKa87EmYbWw=
X-Received: by 2002:a17:907:3da3:b0:c52:750d:881c with SMTP id a640c23a62f3a-c59ea945d0dmr260371566b.42.1797994881362;
        Tue, 22 Dec 2026 19:01:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:20 -0800 (PST)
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
Subject: [PATCH ath-next v5 13/15] wifi: ath11k: check the RX error codes before counting them
Date: Wed, 23 Dec 2026 04:00:47 +0100
Message-ID: <22c1a2b966d24ad2ed896b75aafd09162b568802.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190940_559425_3DD095E7 
X-CRM114-Status: GOOD (  11.49  )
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

The error codes in the REO and RXDMA descriptors are 5-bit fields, but
soc_stats.reo_error[] has 15 entries and soc_stats.rxdma_error[] 14. A code
above the last one the driver knows increments a counter behind the array.

Count only the codes the arrays have room for. What happens to the frame
does not change.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c  | 9 ++++++---
 drivers/net/wireless/ath/ath11k/hal_rx.c | 3 ++-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 426ba22c6de93..0dd7fa0d11cf4 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -4155,7 +4155,8 @@ static bool ath11k_dp_rx_h_reo_err(struct ath11k *ar, struct sk_buff *msdu,
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	bool drop = false;
 
-	ar->ab->soc_stats.reo_error[rxcb->err_code]++;
+	if (likely(rxcb->err_code < HAL_REO_DEST_RING_ERROR_CODE_MAX))
+		ar->ab->soc_stats.reo_error[rxcb->err_code]++;
 
 	switch (rxcb->err_code) {
 	case HAL_REO_DEST_RING_ERROR_CODE_DESC_ADDR_ZERO:
@@ -4226,7 +4227,8 @@ static bool ath11k_dp_rx_h_rxdma_err(struct ath11k *ar,  struct sk_buff *msdu,
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	bool drop;
 
-	ar->ab->soc_stats.rxdma_error[rxcb->err_code]++;
+	if (likely(rxcb->err_code < HAL_REO_ENTR_RING_RXDMA_ECODE_MAX))
+		ar->ab->soc_stats.rxdma_error[rxcb->err_code]++;
 
 	switch (rxcb->err_code) {
 	case HAL_REO_ENTR_RING_RXDMA_ECODE_TKIP_MIC_ERR:
@@ -4435,7 +4437,8 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 		rxdma_err_code =
 			FIELD_GET(HAL_REO_ENTR_RING_INFO1_RXDMA_ERROR_CODE,
 				  entr_ring->info1);
-		ab->soc_stats.rxdma_error[rxdma_err_code]++;
+		if (likely(rxdma_err_code < HAL_REO_ENTR_RING_RXDMA_ECODE_MAX))
+			ab->soc_stats.rxdma_error[rxdma_err_code]++;
 
 		link_desc_va = link_desc_banks[desc_bank].vaddr +
 			       (paddr - link_desc_banks[desc_bank].paddr);
diff --git a/drivers/net/wireless/ath/ath11k/hal_rx.c b/drivers/net/wireless/ath/ath11k/hal_rx.c
index 75f7b8d8a0d79..e60a0d73a4d72 100644
--- a/drivers/net/wireless/ath/ath11k/hal_rx.c
+++ b/drivers/net/wireless/ath/ath11k/hal_rx.c
@@ -328,7 +328,8 @@ int ath11k_hal_desc_reo_parse_err(struct ath11k_base *ab, u32 *rx_desc,
 				desc->info0);
 	err_code = FIELD_GET(HAL_REO_DEST_RING_INFO0_ERROR_CODE,
 			     desc->info0);
-	ab->soc_stats.reo_error[err_code]++;
+	if (likely(err_code < HAL_REO_DEST_RING_ERROR_CODE_MAX))
+		ab->soc_stats.reo_error[err_code]++;
 
 	if (push_reason != HAL_REO_DEST_RING_PUSH_REASON_ERR_DETECTED &&
 	    push_reason != HAL_REO_DEST_RING_PUSH_REASON_ROUTING_INSTRUCTION) {
-- 
2.53.0


