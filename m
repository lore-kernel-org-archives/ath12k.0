Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABA7606A684
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qUnFWj2q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=i+8qV5xW;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tTFbrcf5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=63H8oz9+whhnedfO8qUoW5Cfk9VF3FtTg18TQ+Ke1WI=; b=qUnFWj2qxD87kt
	TIP9Q8WGwWqZofiKT5F/PvrEahfGQB5zUzOfAUFN1bqSQjmtW/UcjxVcvT0HFpYb0PVTHRgKtckcu
	s8FofQIn10PbklofdIarMRYrLRudanzKt/MOGLTzSAXU1k7Uf/u8cVefXHwoeXOn/2Og9zSUGuB0/
	cUkFlTWpUAwudW+Fhp1U6VV8QSQd3HWP+D7/PTM/SBsOekeJ6oKQCe78ratxP6gugvOlu2T30wzDr
	TDCSjHNpHGH5DDD2IsUcYU3/3fKjiZyJG2QVhH7WeX506puDe7AMqBpNhz0sT9FVS7XraaCMn3CqN
	fdpZacoF2yRj6YVLT4BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbU-0000000C0QX-1ca8;
	Wed, 23 Dec 2026 03:01:24 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbR-0000000C0L0-2HUS
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:01:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=63H8oz9+whhnedfO8qUoW5Cfk9VF3FtTg18TQ+Ke1WI=; b=i+8qV5xWyMQIbIi336LjOLMzrz
	te+/BXTC1c2V2F4c1sllbq1li7qoiwmY+BhABQJJRsxp6eZHEMeIOASJwC4TVBiHwYreHRnF1BoOf
	ZREzN4deAXMwqFoRDNiBn/fjrr5rbBte/Cr+eULPZ28gH4Zf3jkSaQGPd7M3p4HOr8fJtJeN5IA5E
	/mCvfVv1+hO7pk0eTjDT+VRRerWhPhq/UavwLxGROuzMZRcI9vHDeI7eEeWfix12STChG96PHnWwD
	bXQJpq9/zF+i4UITVVArzR32Mo2kPh31amGH9s+qPzeLKxw/5xeW20T3edTNSEVwO+3+5b/YwjDN4
	IDj5KoqA==;
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbM-00000006zy7-1glS
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:19 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c59b602888cso222559566b.2
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 19:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994873; x=1798599673; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=63H8oz9+whhnedfO8qUoW5Cfk9VF3FtTg18TQ+Ke1WI=;
        b=tTFbrcf5UVRvVttTcmSEJOG87s/LTV3qNKl3X26jncApJipMeQDUS5AqlH34GKufm8
         Jr6NHbd6FAXkc10p73xmB2qx7t84as3yflNEzp6m6Q5V6LcQDKVhSUgDfc4RRW8lPVIk
         5DlUwkd/rrP65skJ84tJqFndo2b45ptFFlTQxCBpCvJ81XE/VT3UlNs0vTrOLGsDgXIk
         2xzygOxu8PZdTA2oJcdHyknwa12Rvd7PjYcc32PnW0Zk3CTn5hM4KKg0upE3CLwQdYB2
         msUzVy9APm/7c77JBMT9mSeqnqry+DeR33RcA22LrrX/17zqlhkHAPKNU+XVmKr56IK/
         fSXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994873; x=1798599673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=63H8oz9+whhnedfO8qUoW5Cfk9VF3FtTg18TQ+Ke1WI=;
        b=pZcPv5g5HthzN2oTQphcxMMovtVkMGOcF1azTFS3xpP6BZUf9U24SvK6ktXGq0yskU
         52wmuWUNvS9C1DHCv/RQtRyDE6oO7o05l+k3CpN8NEcdS3bbrh/5XbjH23M8yCNvM022
         hxQQCtzwBweljY7RS2IMt9g9Xfpk0A2zKf63Kc1/uJfWBJ87ELN/FALA/V+RqriBGDdO
         fCkQa5OIWNWglyNqTE6UyN+KejS/GpeNgiw410WgoBz1M8cH56mf3+x4HVwsJXqe7rnk
         5KQyvzYTznXUHa6jYJy2oc7uFb/iq6aNBMtNkk0/8FTVqMnsBi/W7t0fa2+UqxveMc68
         DtsQ==
X-Forwarded-Encrypted: i=1; AL+hErGJ9T8LZdiIH6G0zc86YeEO958tgiUTJdNlvIDY0ryj1ZmavPf+j3ylc/JjbA9z0m8E1k56JBw=@lists.infradead.org
X-Gm-Message-State: AB4q+uG0cA57UflCR37aSBCo6BIyYYhaGfPpX8qVxtvKC1u+Bncotud+
	xzY7xBukiB4LUSNN5CMn0Uu9YR3hhhmnRHvkftw1sH2h6ybkLzsGBCGKtEwM0SrVvQ==
X-Gm-Gg: AZFdTZdHMO5cTSLIbg3cO75eXleWd5asBGGPtnCRfW0ne1gO4QzZQlDeGHhewiV7mLV
	pJc1e7Y71WuZf8qUAuHaiVYdeoo0/JaaQdCk7OxPd/SIJTpLlGrjfu/kKbpsTkoIj59HsM2SrbI
	edHIO3Fs9Ru0Xho/8Ze5CC+HtaFP/zQvohlm9IXEy/TJVVyEFMCPRV/neVyPWyPoZpSgws79KMm
	oAr5Tao/YB/9OvJB62B2NVgpbfR63fILhX90IUffd8xQ7C3y3wjBuMbvV2xAPDUOTrrpvw1u143
	7XfxgzfNgKoIziS2RQzUNu1Tcl1gj7XXmK3Yc62P7ndWYl6KuUOK0G3maTfP4Po5HvXElO/gYga
	KK/GDEsgyICJHFUO0uUGCm5YJi9xpXTlM/xCba/6Uy3Kt5c6Yw4oCZJz5dKw6WnLW7OAxya9Cj0
	uMt2bjsxV2pg7CvwZuvCM8mn4OY7EHlse567ZHxe2+L9HBhnx3FLR7rBeW8QJFYfONSUJXqw6TV
	KWoTvE2DQ8KuTsv4fpfk1BUulxT/YtC0PET9aBNIl2YdfGDO23M8Deudno7VYj093OL/BC9y71p
	YEas5SsP0BjZ1bLFOxBmaB50BdmLLD8oO02xvqclOivofNZU3WlLJC50L+S+mG0gdLBEBHzk0v6
	KJCa4926ZbHuhegh/C6rF33YVbH4N/iRoguoUmFjvapFO/hzTInaJ43f/tzhSnsQjBGIQR6oUny
	rjSUy92EsWeARH5Pbqn9bvq6kLosQAdzkDgOJpd6TlZpfdR2tJkL9jYn6voWVvNg/vXekSre3oY
	Gxr/z1RK1DeVarJ9W3UZG89kf+fUYdktGpFEEOENikLLn4uBsTM2MCC7l4CVp4Mt6eCVkcJohjx
	aLRb0NkbrcSIs9teA0eEVUHapODopBJp0Q==
X-Received: by 2002:a17:907:94c1:b0:c46:6a50:40c2 with SMTP id a640c23a62f3a-c59ea92f744mr274556266b.39.1797994872556;
        Tue, 22 Dec 2026 19:01:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:11 -0800 (PST)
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
Subject: [PATCH ath-next v5 09/15] wifi: ath11k: return the link descriptor of a dropped RX fragment
Date: Wed, 23 Dec 2026 04:00:43 +0100
Message-ID: <18e027c0196aab8c2e89f4871288b4a5c6e088a4.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_030116_459053_10F77CF6 
X-CRM114-Status: GOOD (  12.19  )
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

ath11k_dp_process_rx_err() returns the link descriptor of an entry it
drops, and leaves that of a single fragment to
ath11k_dp_process_rx_err_buf(). That returns it only when
ath11k_dp_rx_frag_h_mpdu() fails. When the buffer id is unknown, the
radio is down or in CAC, or the MSDU length does not fit the buffer, it
drops the fragment and keeps the descriptor, which is then missing from
the WBM idle list until the rings are set up again.

Return the descriptor wherever a fragment is dropped. A fragment entry
whose link descriptor names no buffer does not get that far; drop it
like one that names several.

Fixes: 243874c64c81 ("ath11k: handle RX fragments")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 32 ++++++++++++-------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 77576cbfeadfb..9040f0d5577a4 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -3860,6 +3860,9 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 		ath11k_warn(ar->ab, "rx err buf with invalid buf_id %d\n",
 			    buf_id);
 		spin_unlock_bh(&rx_ring->idr_lock);
+		if (!drop)
+			ath11k_dp_rx_link_desc_return(ar->ab, ring_desc,
+						      HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
 		return -EINVAL;
 	}
 
@@ -3877,15 +3880,11 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	}
 
 	rcu_read_lock();
-	if (!rcu_dereference(ar->ab->pdevs_active[ar->pdev_idx])) {
-		dev_kfree_skb_any(msdu);
-		goto exit;
-	}
+	if (!rcu_dereference(ar->ab->pdevs_active[ar->pdev_idx]))
+		goto drop_frag;
 
-	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)) {
-		dev_kfree_skb_any(msdu);
-		goto exit;
-	}
+	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags))
+		goto drop_frag;
 
 	rx_desc = (struct hal_rx_desc *)msdu->data;
 	msdu_len = ath11k_dp_rx_h_msdu_start_msdu_len(ar->ab, rx_desc);
@@ -3896,17 +3895,18 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 				sizeof(struct ieee80211_hdr));
 		ath11k_dbg_dump(ar->ab, ATH11K_DBG_DATA, NULL, "", rx_desc,
 				sizeof(struct hal_rx_desc));
-		dev_kfree_skb_any(msdu);
-		goto exit;
+		goto drop_frag;
 	}
 
 	skb_put(msdu, hal_rx_desc_sz + msdu_len);
 
-	if (ath11k_dp_rx_frag_h_mpdu(ar, msdu, ring_desc)) {
-		dev_kfree_skb_any(msdu);
-		ath11k_dp_rx_link_desc_return(ar->ab, ring_desc,
-					      HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
-	}
+	if (!ath11k_dp_rx_frag_h_mpdu(ar, msdu, ring_desc))
+		goto exit;
+
+drop_frag:
+	dev_kfree_skb_any(msdu);
+	ath11k_dp_rx_link_desc_return(ar->ab, ring_desc,
+				      HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
 exit:
 	rcu_read_unlock();
 	return 0;
@@ -3977,7 +3977,7 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 		/* Process only rx fragments with one msdu per link desc below, and drop
 		 * msdu's indicated due to error reasons.
 		 */
-		drop = !is_frag || num_msdus > 1;
+		drop = !is_frag || num_msdus != 1;
 		if (drop) {
 			/* Return the link desc back to wbm idle list */
 			ath11k_dp_rx_link_desc_return(ab, desc,
-- 
2.53.0


