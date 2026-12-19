Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DEAC606A6AF
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 00:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gqzOZ1fD;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=H9Ho3Ls/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hbgP1KQeNWpME5GYhG3A1c5NeueIBI9ZdaqaalXfA4M=; b=gqzOZ1fDXf6Pup
	A1HwLerIUvJ8QLt8tI+DBIxrPjmvoBZ7gZs6PpSPqcWdpkEbyhV25Zg2L6lc7PqYJNP/HAhm/a071
	4zW7tbDJKiEGLBUQ61G+vPDJbgJSKahX5reMUm36JLZK4VgMqDgwCwk4KazfopZCk/v3CqjdPXinO
	/6jJtmLs1GrOs8fx7t+ONH2PPt3tK1jBUW1HwevVydEM/aEWXGXO+UVo/JyUeE/GFKk+zlyyUXcOF
	EllGNqjgWstQkuQE7QXG5Bik65IvD9U5LKSa6m5LZ8C8/5S6zYZPMXIAwhCaeHoShqZTR2PD61M2e
	JkcmX92YfXpsoIJS+12Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAe-00000003ocQ-011i;
	Sat, 19 Dec 2026 00:19:32 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAb-00000003oRl-001o
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 00:19:30 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2695447a12.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 16:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639567; x=1798244367; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hbgP1KQeNWpME5GYhG3A1c5NeueIBI9ZdaqaalXfA4M=;
        b=H9Ho3Ls/lm3dG9Rwx0h3bM5I1Ug1rRVtIkZciNM5mctN+pMHUAzIw1TtichGPKlSY8
         lODySByf2xCbc6k0R14ciI+5d9aEbEwZCKS7FT2Pq5v2qKAv/O7faajHEW0Ex50crfVq
         Ms3PQmYsy69nzYCR6Iyo78tvwcY0vfsea7LLE77FQpxRvC/f6EWOnDSgby3ii870JvrP
         yvzP/2OeuGwhdsIlV78YYTlDDFxNGoRU7NrNiRWtIUKL86g+t/uVX034o0rA59lP1uOJ
         8c3Yro+8U5rwjviShYXaBZsxoOUFxLG03Hpos/R4W3I3Ts+BPvxzM3xEKbY3ASYmHbGk
         jH6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639567; x=1798244367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hbgP1KQeNWpME5GYhG3A1c5NeueIBI9ZdaqaalXfA4M=;
        b=2JKAxDt2R67hVUByXthEtBQqGUF7xNSlz0P1lPO/rIicKubrN2EUeUJXhKbIQwaQOQ
         JFHTiib7pErN1BBx1g+wo2meDTSXytmlYxMTJHEoILl31e9+NFP+e78AOGLZYhLGbGp9
         CPRISSKf64a5gtM1h2vTegYAIvZ3mm2perN0dHvKZU8bHzBfDL9HzNWhbbH41k1fW9Gu
         o6KMwoQOfZSkbXAZNV2GQ3/byjp2jphjpwvmXsU93DCPNWUQMY4r163LM0VArMOfTMT3
         U9La0smFw5tDYCcucUMLwdAadIWOUowRzkpekbblqu/pgIsey2prEp5zHXq62F6XK/Fu
         8h7Q==
X-Forwarded-Encrypted: i=1; AL+hErEvvbUtLp7LQPHOE37LRIaDUH6W7UvkiFmTxrA7tpceOGt6wZeduMIsM13itujgcVNKWZPFCEU=@lists.infradead.org
X-Gm-Message-State: AB4q+uEAd0QVmKkTh1KsfoJE9l9oP5UgLC/yES9SufWSxM6ijqbWmakT
	RJs9zn4QMHhUgpr0M0rzwGyXs93DwjkIxDPmUUqEhd3JSGGRsyEsNlFo3ixkhwgJdQ==
X-Gm-Gg: AZFdTZf2138NqyyoAV656lsC3aKX+JOZM/jvkFtPFI53gsOCuvI6RfqDshkPl2r5bdr
	LYpKPKQLkER/bCoT8srh+hQWz5x3HGjAVUJTnTkKsMQ1k+cVmI/15sYhGdn9tURdYPb2VIU/Cwx
	6iga2mA7YPCVLBFOKnRvfw6YO94KCfMJ4840efrv8a82XgWHEVq/lNIqeKz6+H4kf8urOcn7N7f
	Uhrxvb6bVNJkyH7VkfTLCySo/UfwM6VSbVVaK0hmMKh99DkfFkbYQUMBauJ64xwifP+8jz8EBA9
	OLgXhi2W+PF81Wk7qik6+yv6YeDuUyxLgK4l5qb8mfazRHvVgc3Y8EeeVS0UIFgVoDGX8TVGkpM
	iSQ8o2p3d1IsqrUyqlmp0mhv8Jx4Fyy9N8MWy1RTu5tOrLz/BZTr56WAj4K/vGKaydMT1Fn6X7U
	MWVAwUkyb+xYkKz5LdqAwnZT3vkHrtNe0DXQV5IEEnDEPsHEfgLG4SI2gAGVOEOdjgCjceYcOTu
	GWhTe3SZrJHB2rz/Fqk29XHJLXpQSXn7d3G6NBNoy05fCKTNvM5Hnpyu4OLjlfLAzufVfH2vjDe
	sAFT3bSLg5/PapvjnAJquxXtJpxklSwxcUp1pMs5JzVItnslOIakyNK6mawORxnIeegowzUB8Qt
	f795b4wCe2uj1fHhSkortB8WlbkQdHgiM1ffPn324Imz1r8Gg8f4emXoUfo35zSYf7zckTrLNQU
	lRMsK58A+2QFklvBfgZA0sHykwoO8RFpHho9ABaPtSSmx8RgAIQMbhqp09C/eoWeIOa5lvTC7iX
	j6TByBg54wpJnDNxa9v7yjM9AE4UJG/rNKSon0zKqJAsiXf0/ifxJJndIsNvCqpwxEq+UdvIl2B
	Uu4Hp5fJ44PND5sF3nZWo7g03Fj4cwv74EyNof7wKFG7emO62Nnptkk=
X-Received: by 2002:a05:6402:354f:b0:6bc:6c5c:c785 with SMTP id 4fb4d7f45d1cf-6ce545c2ac3mr14354a12.7.1797639567422;
        Fri, 18 Dec 2026 16:19:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:26 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v4 8/8] wifi: ath12k: pass the TID of a received 802.3 frame to mac80211
Date: Sat, 19 Dec 2026 01:19:11 +0100
Message-ID: <20261219001911.4120896-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_161929_159138_8267D07B 
X-CRM114-Status: GOOD (  12.70  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_dp_rx_deliver_msdu() delivers frames with Ethernet decap as
RX_FLAG_8023, and mac80211 counted all of them on TID 0. Set
skb->priority to the TID from the rx descriptor data of the MSDU when
it is 0 to 7, and to 0 otherwise, as ieee80211_parse_qos() does for a
frame in 802.11 format. A frame without QoS control has no TID, so add
the QoS control valid bit of MPDU_START to struct hal_rx_desc_data and
leave such a frame at 0, whatever the TID field holds.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- Set skb->priority to a TID of 0 to 7 and to 0 otherwise, instead of
  the ieee80211_rx_status field that patch 6 no longer adds.

v3:
- No change.

v2:
- Take the TID from rx_info instead of rxcb->tid, which
  *rx_status = *status overwrote before v1 read it. Found by the
  hosted Sashiko review of v1.
- Pass IEEE80211_NUM_TIDS for a frame without QoS control. Found by an
  LLM review (Claude).

 drivers/net/wireless/ath/ath12k/dp_rx.c             | 4 ++++
 drivers/net/wireless/ath/ath12k/hal.h               | 1 +
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c | 8 ++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c | 9 +++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c | 9 +++++++++
 5 files changed, 31 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 52838ade1b1d5..3fe708be94e9a 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -1407,6 +1407,10 @@ void ath12k_dp_rx_deliver_msdu(struct ath12k_pdev_dp *dp_pdev, struct napi_struc
 	ath12k_dbg_dump(dp->ab, ATH12K_DBG_DP_RX, NULL, "dp rx msdu: ",
 			msdu->data, msdu->len);
 
+	/* the TID of a QoS Data frame, as ieee80211_parse_qos() sets it */
+	msdu->priority = rx_info->qos_ctrl_valid &&
+			 rx_info->tid < IEEE80211_NUM_UPS ? rx_info->tid : 0;
+
 	rx_status = IEEE80211_SKB_RXCB(msdu);
 	*rx_status = *status;
 
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 89742b2e8fb57..2926b960e3674 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -748,6 +748,7 @@ struct hal_rx_desc_data {
 	    is_mcbc:1,
 	    seq_ctl_valid:1,
 	    fc_valid:1,
+	    qos_ctrl_valid:1,
 	    is_to_ds:1,
 	    is_from_ds:1;
 	u16 msdu_len;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
index bad2b60409d91..3f0dfeedcb31d 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
@@ -260,6 +260,12 @@ static bool ath12k_hal_rx_desc_get_mpdu_fc_valid_qcc2072(struct hal_rx_desc *des
 			       RX_MPDU_START_INFO4_MPDU_FCTRL_VALID);
 }
 
+static bool ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcc2072(struct hal_rx_desc *desc)
+{
+	return !!le32_get_bits(desc->u.qcc2072.mpdu_start.info4,
+			       RX_MPDU_START_INFO4_MPDU_QOS_CTRL_VALID);
+}
+
 static u16 ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcc2072(struct hal_rx_desc *desc)
 {
 	return le32_get_bits(desc->u.qcc2072.mpdu_start.info4,
@@ -403,6 +409,8 @@ static void ath12k_hal_extract_rx_desc_data_qcc2072(struct hal_rx_desc_data *rx_
 	rx_desc_data->seq_ctl_valid =
 				ath12k_hal_rx_desc_get_mpdu_seq_ctl_vld_qcc2072(rx_desc);
 	rx_desc_data->fc_valid = ath12k_hal_rx_desc_get_mpdu_fc_valid_qcc2072(rx_desc);
+	rx_desc_data->qos_ctrl_valid =
+		ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcc2072(rx_desc);
 	rx_desc_data->seq_no = ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcc2072(rx_desc);
 	rx_desc_data->msdu_len = ath12k_hal_rx_desc_get_msdu_len_qcc2072(ldesc);
 	rx_desc_data->sgi = ath12k_hal_rx_desc_get_msdu_sgi_qcc2072(ldesc);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 0f85ae69b5e0c..060e5ea1f7fdf 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -722,6 +722,13 @@ bool ath12k_hal_rx_desc_get_mpdu_fc_valid_qcn9274(struct hal_rx_desc *desc)
 			       RX_MPDU_START_INFO4_MPDU_FCTRL_VALID);
 }
 
+static inline
+bool ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcn9274(struct hal_rx_desc *desc)
+{
+	return !!le32_get_bits(desc->u.qcn9274_compact.mpdu_start.info4,
+			       RX_MPDU_START_INFO4_MPDU_QOS_CTRL_VALID);
+}
+
 static inline
 u16 ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcn9274(struct hal_rx_desc *desc)
 {
@@ -1024,6 +1031,8 @@ void ath12k_hal_extract_rx_desc_data_qcn9274(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->seq_ctl_valid =
 		ath12k_hal_rx_desc_get_mpdu_seq_ctl_vld_qcn9274(rx_desc);
 	rx_desc_data->fc_valid = ath12k_hal_rx_desc_get_mpdu_fc_valid_qcn9274(rx_desc);
+	rx_desc_data->qos_ctrl_valid =
+		ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_qcn9274(rx_desc);
 	rx_desc_data->is_from_ds = ath12k_wifi7_hal_rx_h_from_ds_qcn9274(ldesc);
 	rx_desc_data->is_to_ds = ath12k_wifi7_hal_rx_h_to_ds_qcn9274(ldesc);
 	rx_desc_data->seq_no = ath12k_hal_rx_desc_get_mpdu_start_seq_no_qcn9274(rx_desc);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 2d66d71d1b9b3..3751bf8589bac 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -340,6 +340,13 @@ bool ath12k_hal_rx_desc_get_mpdu_fc_valid_wcn7850(struct hal_rx_desc *desc)
 			       RX_MPDU_START_INFO4_MPDU_FCTRL_VALID);
 }
 
+static inline
+bool ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_wcn7850(struct hal_rx_desc *desc)
+{
+	return !!le32_get_bits(desc->u.wcn7850.mpdu_start.info4,
+			       RX_MPDU_START_INFO4_MPDU_QOS_CTRL_VALID);
+}
+
 static inline
 u16 ath12k_hal_rx_desc_get_mpdu_start_seq_no_wcn7850(struct hal_rx_desc *desc)
 {
@@ -620,6 +627,8 @@ void ath12k_hal_extract_rx_desc_data_wcn7850(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->seq_ctl_valid =
 		ath12k_hal_rx_desc_get_mpdu_seq_ctl_vld_wcn7850(rx_desc);
 	rx_desc_data->fc_valid = ath12k_hal_rx_desc_get_mpdu_fc_valid_wcn7850(rx_desc);
+	rx_desc_data->qos_ctrl_valid =
+		ath12k_hal_rx_desc_get_mpdu_qos_ctrl_valid_wcn7850(rx_desc);
 	rx_desc_data->seq_no = ath12k_hal_rx_desc_get_mpdu_start_seq_no_wcn7850(rx_desc);
 	rx_desc_data->msdu_len = ath12k_hal_rx_desc_get_msdu_len_wcn7850(ldesc);
 	rx_desc_data->sgi = ath12k_hal_rx_desc_get_msdu_sgi_wcn7850(ldesc);
-- 
2.53.0


