Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E8A606A69A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J+8xXIQO;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hM0XF7lk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J3yDehpd/NPqI2aNS6S2Dgkh3bWfys2kOOGcwCaecTc=; b=J+8xXIQOuxdH1i
	5ffHJ5qbYHLnRfHHD210bg4oGp6ouOUjS3p3mHs0FhdOsqguAXebbZA4ZoT6LA06mBlK66X585J1N
	v3vUXZtJbarRalCB6fMD00TfgwWnCuh11yqkGZroNdITVe4N5DSa3ZmPySHReSGFkZuVBIKPhm9RF
	Pi9T2O4+1NI7Pt+XaIZABScOiV3h/D+iqqx+wwosYRRfASlBAWUX8qwsJWKlQQzK2/i6w6nnJ6FZ2
	VidTFPfv4gsIAMBmeK2TuStmO9E685zOYfxwK0yBtsNbPbWp6eb0a6edIA3pmWd4i9tce1gPsNqFc
	UJgW8xbltmUD4PTH73bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbd-0000000C0kP-1gbE;
	Wed, 23 Dec 2026 03:01:33 +0000
Received: from mail-ej1-f44.google.com ([209.85.218.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbV-0000000C0QO-3Bsh
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:31 +0000
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59fa9b695aso63983766b.0
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 19:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994883; x=1798599683; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J3yDehpd/NPqI2aNS6S2Dgkh3bWfys2kOOGcwCaecTc=;
        b=hM0XF7lkGI1GXkJt+Sy2V1o4xtQwu+MqIG10nvxAbriINB2Y550wbFiH+feS/v5wJv
         +ng8W8tPSbIeZVBSaw1r55PCLJnHVgQCCqRuX0lmBkodzjkjYZeyeoJEMCav+btxsPJO
         VzjY4ecTpCKngOHFcnwL+uvWnLkGZPDn6Xaj3snjnvbzxkJU8BFfuldd8SEkMDsnSVdp
         /Q/5Uj7q+qDxKuczPGcry95VYX15xEBjNfMBx5x0ZcrtqOI0v25amNOuZfpLgiaPLtcU
         jgwTbR0Ci//yTwzXVVJeWA7FWDJ7NnBEID/rZMZzlTIVjPASARDu/l0NkMduUqlmoBid
         d+Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994883; x=1798599683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J3yDehpd/NPqI2aNS6S2Dgkh3bWfys2kOOGcwCaecTc=;
        b=J7suEJbZXHPPWIjnYt2AKhzgIgmGVa5aaJ4V3a1NXNRmWS+afCU4oUu99J5kdQaSrZ
         n87afh9wOhEJbTBmX8WWzDFirpnaAxMDtPMp2YJN1C+EOQbC4usgRlIxY/a71cNpUTHh
         TTkv1m1rsdqEPsNsUqwRm3OAc43QaxHJsCgaXz5xnQBqrYv515DjV0epMg2PnckCjp0R
         bCW0gqw7h3BA3274GEezZIcwDs6YXxqxDC8HMXkCKuZlCriz4Rcei/Xk89y1TI+RTmkU
         ZY5e2wUwUEfBtz1JNPfmu1Q27PiqQn+aw/9Azj8YK0j0t1crhmL2/t19UNBkNHs8O2st
         HZGA==
X-Forwarded-Encrypted: i=1; AL+hErHkNhJFLhIzw4K80RUo/1T6JSYwd8rjF0NHls2w3FSIPQWfU2/3L93LX1TwF8sBOLwFRzUcxfk=@lists.infradead.org
X-Gm-Message-State: AB4q+uGfd8mssioVVoByb39sWzutlrOknEPt5WvpXnINIDNcIJ+BWLAJ
	05hgd8J5o016XaU6Wmyex6ooLd6jANuqvBLm8f87YDjlPa3WiRPgzSv47B0omO0zgg==
X-Gm-Gg: AZFdTZfh/A9ILhLssAEkMJhUEbe8P77K46ZLseCXHoMbTcYo18Et++Rj3oRidw6OyCN
	mcjnabraHJOq01Bq8XPF+v2o92x7jMlx8wtMV3lsIFikWw4c/cQaT6yizPhXxxB4aYkZjqSZ6P2
	gaGGD46/biyaAqNr1pQNeCJZ97Cl6lBEo5eSPGEIBooD9inlSmai9qthIUr+ldjBNoAeC9W8iKP
	+jPbHfreW1Ps1XXyOZaQOJjFgcHgyPeOA0uD/z1Tu4tGfO426xFtWvoeExMZh4JcuwKHB11m3Le
	+M8ugdulqkzrgqyl96T6cjycniK5diy6CQx5TXt5Cy7waIiKPM0VasyE1FoLdf/MR0Psl9LBDZR
	H0IWxcyK0Wt9bXpXTU4XSR1An3w5yUK2giKh9EuDm9WlfbZ38Sp9FHR3S7Img+hUSpm7VMCgMAd
	Vt/TMZjRhCyHIKeFFdul2zzaQusv3aFsKEZrqZHTq/EOsmzPRQ2z8f7htejc98swaaii0H61IGx
	kTwSvQzswlD3bAkmQleORcen+YfImKgEMqIRQZ9GC07N8jdugU0E+l7xNHyGoktzubDXmejvhjX
	r7r3jC74jfbBr0cE1Y2Tc+VWE9dOG+XYVoaF7c9KWrZK8BFt8kvjJ+sODHWTcuVbuC//Ed3fIVw
	3jdB3BVlCgh6R0OPFZcUypFcvyOYiT0WrrRlTy/rN0463gAn/VxBP1Dt8J1XquYyLIqta7SGRyb
	jAvmDszQsXfipVCFbUjhC9MHTG0m2mTSWKHcrwVvN0MUsLnDdqQiO4HyEfYiKGpW/rFUwCrqFZU
	pFwdRMYtwnHltMnnI7w9AgEPrytQTW7yvoT3JAj7yTaUwN8ImuqwkFe7hTfVhTLcQGqygCGw4sW
	BP5ygNcRTX9vj1+F45iCrWNoVMfUI2N1M8o=
X-Received: by 2002:a17:907:da8:b0:c29:f5d8:9c82 with SMTP id a640c23a62f3a-c59ea92bb1emr273626866b.49.1797994883362;
        Tue, 22 Dec 2026 19:01:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:22 -0800 (PST)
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
Subject: [PATCH ath-next v5 14/15] wifi: ath11k: copy the peer address for the RX debug message
Date: Wed, 23 Dec 2026 04:00:48 +0100
Message-ID: <74cb7204f32799e7882277767653f71c57bc1a5a.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190126_473094_E3C90221 
X-CRM114-Status: GOOD (  11.65  )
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

ath11k_dp_rx_deliver_msdu() prints peer->addr after it has dropped
base_lock. A peer unmap event frees the peer under that lock, and the debug
message then reads freed memory.

Copy the address while the lock is held, in builds that can print it.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 0dd7fa0d11cf4..c0f83ca786492 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2571,6 +2571,8 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	struct ieee80211_sta *pubsta = NULL;
 	struct ath11k_peer *peer;
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	u8 peer_addr[ETH_ALEN];
+	const u8 *addr = NULL;
 	u8 decap = DP_RX_DECAP_TYPE_RAW;
 	bool is_mcbc = rxcb->is_mcbc;
 	bool is_eapol = rxcb->is_eapol;
@@ -2589,15 +2591,21 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 
 	spin_lock_bh(&ar->ab->base_lock);
 	peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
-	if (peer && peer->sta)
+	if (peer) {
 		pubsta = peer->sta;
+		/* the peer may be freed once base_lock is dropped */
+		if (IS_ENABLED(CONFIG_ATH11K_DEBUG)) {
+			memcpy(peer_addr, peer->addr, ETH_ALEN);
+			addr = peer_addr;
+		}
+	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
 	ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 		   "rx skb %p len %u peer %pM %d %s sn %u %s%s%s%s%s%s%s %srate_idx %u vht_nss %u freq %u band %u flag 0x%x fcs-err %i mic-err %i amsdu-more %i\n",
 		   msdu,
 		   msdu->len,
-		   peer ? peer->addr : NULL,
+		   addr,
 		   rxcb->tid,
 		   is_mcbc ? "mcast" : "ucast",
 		   rxcb->seq_no,
-- 
2.53.0


