Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3D4606A6B9
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z7Nb7l5u;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wkzKj/jO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QvHhJG9c7TR8Kp1DxtWuH6am8OX0B5VbIUyGAICjApk=; b=z7Nb7l5uSMrEb8
	oV5RuYEUa48yO5/SJQ1znwldS3w/redHeWKzjyV97xctNiLdb0ZUKbiD5Cyfbgyc7bKufeFro/4wJ
	MJKSYC7dcRVdaGSzxMglCYhv0wCv5G9D33SxdDgqBzGhINqU+LPyhXJXhyUoWmkldt2hqp7SVQu6b
	bmoA31pDuNT4AI7NZrTQbbgJsFRcomblJTKBlCiGBDtwvkVEAeCFy1DXwR5GQ+BqHrUzwqUkGb4EI
	mp0fshkrkrpkF2QKuW3bjCWmYvBP14b7zMOs2we8rU2hd47+e2i5g6OCVToH8rivbGaZYnmzUJY5d
	kXFRBchyef+aFSrMPO8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCb9-0000000C00I-1Ryv;
	Wed, 23 Dec 2026 03:01:03 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCb5-0000000BzvE-2wNN
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:01 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c5235be7be9so183169866b.2
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 19:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994858; x=1798599658; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QvHhJG9c7TR8Kp1DxtWuH6am8OX0B5VbIUyGAICjApk=;
        b=wkzKj/jOlvIYnPNc0M9P6mHcesozCieRl0hR/auqE+gokbn+g1h0Ch0mdsSHDGko9W
         a5lg4u6epm1IToAwQ/HCqZNWsVIVA6pydZ0k0WZF76f7GJQzocIOdjS4GU4qA7k/ZXjV
         Un8j6ESJOmIb+oFrWUmg3aKkOtUX1mwJ/Ws0Kwasw6vUfZ3wX79XjrgdfOUiE2WSA4yJ
         chWRVB+9tEV5a71uEHUzbry631GwclaYaWaxhCboLsOcJwssrifSFo7jlyzByyYO6I11
         gas0tUAiwL1xVKBCRNFk9l9HX+ThRTUMl2JHgtJzuxAV8rkDOvnGoXF2WsESAn/ldpTL
         rHbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994858; x=1798599658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QvHhJG9c7TR8Kp1DxtWuH6am8OX0B5VbIUyGAICjApk=;
        b=IlD4e2HC4nAcO/vhbcL52HOMPW+ILQHV1oN+7BqBSv3pa68/RyhtGl+sQl6f5I0awk
         XOLhzUDRjuO8OBiuxGxFQbhoxWh2j43/2dYl9ue3TGvhEhR4gDoIDKGWlKKiy4bzeAvQ
         N8qVDiuKhF6gdRNSZS/1gf0uHKZCYK21fUQud+1EOnW67r0WUZag+dncsie9YJfAJHwZ
         4YZmu308h8ML6d+DXhqCIM3J+SCTVaT2Xn1DK5hXf7wBmKPmb6SMG+wwwWiMkS3qOQgD
         BjLUsOTiMWCLLw4pcESGru+ScLQFFQekEDUGSbApy/FKpES0/xa1N0bNC9RFYrup/K6X
         yh+g==
X-Forwarded-Encrypted: i=1; AL+hErFUeVvy1qpxgidd1pQ29Rg/u63MVuDA++ySPsg7ldXzF9BD/snWRbrmqSLaYDFrp0SWFpOucQI=@lists.infradead.org
X-Gm-Message-State: AB4q+uGM71dPJaeuNVskRbfEpd/frLpQCcNMlnhmxgJQckafalh+RJEQ
	ZYsjbLdC/XkpvoWsaOfWp2j7AZSIPSQk/u+2KgC14hBbiJoIp/zom3UW12FH5PMPbA==
X-Gm-Gg: AZFdTZcz9QSxJiBnGAnE62sg1lfhVfE2KqbwFlu3QzxsZPY3yxC9AmwVrIP6FmKhiyt
	O+9/wjaIgU0/P7nNtfF5x/jjNLhWXpnPnwrwgd4hlo1qsVHW/9Rroh3mWnhDYBAlUu41X3VR2PY
	p00hTHi1o3+muWHazDfbuiolZE0frnHl8YStHlWPrMCVJx8WfJiKK79On6w7K8SBhPs5UhVIoSV
	3QvR7SjH8Z4yjjzmKiZy1o5W9ASGxVi6InVpzu91dQ2dsasCTbV2lVeGihNXM3ee+8H1FoDrlF2
	BDu53+S+4ginV0IzKqieSLISbcigcyO+WWwn2jm3T71uizmvcFSrKMrr9mGrppSGpvG44C3SEvz
	kfJCiUVwOOt2WebS4gX4fSRg0gx14+zpfR0RUr/z9IZrefaUc82hfUq3NFmMMYBU2cqYi3RFLjx
	3q9jg72O4tyDvYVwyQn3uLHMAVa1NSsVs34i/i2ELHRC8Zw4WUgfTdRUEZNLu1x2GFctC+IwLiw
	MQTelPqc47oa4/Q683hf9wuUUElCPAtnznbFi3t6lmQ9LjE10RP7124ZV2hxaMuV4uVovOsBTZH
	UMpHB+fsSqemymEO5aVGwUe06g1uS4iQTPgEq/WKkfJqi5TEBG61gR1/gyFzdj2kAiIUIjcnUnj
	IqtkMVN9x3K7voNhgyD3jzJQLXVubj9hYAQWv1SZfGbg4+jL4iXoSFBm8o1pvYqT3wF4WQ5DXum
	76UhBJEOJw2nJF2etDAMKu6y7SUs5soExR6ZYe3C5KdJecLB9vlxwytpc6iBzqps1dud6qAKZYv
	AUmkva2tYxOphcrCVm9/19CMxpKCPSnRNcq+aHNYilWJa8h51S/PkXus6pSwlud/rb3niKT1+zR
	UaTBbfStEedLAfFFaS60WxGHL0QRysxxO3NibDBIhJpPJ/SwE0DBBUg=
X-Received: by 2002:a17:907:948e:b0:c56:8583:6322 with SMTP id a640c23a62f3a-c59ea943240mr312991166b.39.1797994857599;
        Tue, 22 Dec 2026 19:00:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:00:56 -0800 (PST)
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
Subject: [PATCH ath-next v5 02/15] wifi: ath12k: only trust the RX checksum of a frame the hardware checked
Date: Wed, 23 Dec 2026 04:00:36 +0100
Message-ID: <42478acc2b02fe29e8193fbdf2f396fdf15c4109.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190059_784432_BCCC6028 
X-CRM114-Status: GOOD (  13.00  )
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

ath12k sets CHECKSUM_UNNECESSARY unless the MSDU end TLV reports a checksum
error. As in ath11k, the error bits are also clear when the hardware
computed no transport checksum: for protocols other than TCP and UDP, for
IP fragments, and for headers it did not parse. The flags of a frame
reassembled from 802.11 fragments are those of its first fragment. The
stack skips its own check in all these cases.

Set CHECKSUM_UNNECESSARY only for TCP and UDP whose headers the hardware
parsed, and never for an IP fragment or a reassembled frame.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/hal.h               |  1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c       |  4 +++-
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c | 11 +++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c | 12 ++++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c | 12 ++++++++++++
 5 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 89742b2e8fb57..77ed4d2b98cf6 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -741,6 +741,7 @@ struct hal_rx_desc_data {
 	    is_decrypted:1,
 	    ip_csum_fail:1,
 	    l4_csum_fail:1,
+	    l4_csum_checked:1,
 	    is_first_msdu:1,
 	    is_last_msdu:1,
 	    mesh_ctrl_present:1,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 473887ed4bb1c..e6590fddacc98 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -344,7 +344,9 @@ int ath12k_wifi7_dp_rx_tid_delete_handler(struct ath12k_base *ab,
 static void ath12k_wifi7_dp_rx_h_csum_offload(struct sk_buff *msdu,
 					      struct hal_rx_desc_data *rx_info)
 {
-	msdu->ip_summed = (rx_info->ip_csum_fail || rx_info->l4_csum_fail) ?
+	msdu->ip_summed = (ATH12K_SKB_RXCB(msdu)->is_frag ||
+			   rx_info->ip_csum_fail || rx_info->l4_csum_fail ||
+			   !rx_info->l4_csum_checked) ?
 			   CHECKSUM_NONE : CHECKSUM_UNNECESSARY;
 }
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
index bad2b60409d91..10a8e3e78fdf3 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
@@ -347,6 +347,16 @@ static bool ath12k_hal_rx_h_l4_cksum_fail_qcc2072(struct hal_rx_desc *desc)
 			       RX_MSDU_END_INFO13_TCP_UDP_CKSUM_FAIL);
 }
 
+static bool ath12k_hal_rx_h_l4_csum_checked_qcc2072(struct hal_rx_desc *desc)
+{
+	u32 info11 = __le32_to_cpu(desc->u.qcc2072.msdu_end.info11);
+
+	return (info11 & (RX_MSDU_END_INFO11_TCP | RX_MSDU_END_INFO11_UDP)) &&
+	       !(info11 & RX_MSDU_END_INFO11_IP_FRAG) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_FIXED_HDR_VALID) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_TCP_UDP_HDR_VALID);
+}
+
 static bool ath12k_hal_rx_h_ip_cksum_fail_qcc2072(struct hal_rx_desc *desc)
 {
 	return !!le32_get_bits(desc->u.qcc2072.msdu_end.info13,
@@ -421,6 +431,7 @@ static void ath12k_hal_extract_rx_desc_data_qcc2072(struct hal_rx_desc_data *rx_
 	rx_desc_data->msdu_done = ath12k_hal_rx_h_msdu_done_qcc2072(ldesc);
 	rx_desc_data->l4_csum_fail = ath12k_hal_rx_h_l4_cksum_fail_qcc2072(ldesc);
 	rx_desc_data->ip_csum_fail = ath12k_hal_rx_h_ip_cksum_fail_qcc2072(ldesc);
+	rx_desc_data->l4_csum_checked = ath12k_hal_rx_h_l4_csum_checked_qcc2072(ldesc);
 	rx_desc_data->is_decrypted = ath12k_hal_rx_h_is_decrypted_qcc2072(ldesc);
 	rx_desc_data->err_bitmap = ath12k_hal_rx_h_mpdu_err_qcc2072(ldesc);
 }
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 0f85ae69b5e0c..659d74a857648 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -872,6 +872,17 @@ bool ath12k_hal_rx_h_l4_cksum_fail_qcn9274(struct hal_rx_desc *desc)
 			       RX_MSDU_END_INFO13_TCP_UDP_CKSUM_FAIL);
 }
 
+static inline
+bool ath12k_hal_rx_h_l4_csum_checked_qcn9274(struct hal_rx_desc *desc)
+{
+	u32 info11 = __le32_to_cpu(desc->u.qcn9274_compact.msdu_end.info11);
+
+	return (info11 & (RX_MSDU_END_INFO11_TCP | RX_MSDU_END_INFO11_UDP)) &&
+	       !(info11 & RX_MSDU_END_INFO11_IP_FRAG) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_FIXED_HDR_VALID) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_TCP_UDP_HDR_VALID);
+}
+
 static inline
 bool ath12k_hal_rx_h_ip_cksum_fail_qcn9274(struct hal_rx_desc *desc)
 {
@@ -1042,6 +1053,7 @@ void ath12k_hal_extract_rx_desc_data_qcn9274(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->msdu_done = ath12k_hal_rx_h_msdu_done_qcn9274(ldesc);
 	rx_desc_data->l4_csum_fail = ath12k_hal_rx_h_l4_cksum_fail_qcn9274(ldesc);
 	rx_desc_data->ip_csum_fail = ath12k_hal_rx_h_ip_cksum_fail_qcn9274(ldesc);
+	rx_desc_data->l4_csum_checked = ath12k_hal_rx_h_l4_csum_checked_qcn9274(ldesc);
 	rx_desc_data->is_decrypted = ath12k_hal_rx_h_is_decrypted_qcn9274(ldesc);
 	rx_desc_data->err_bitmap = ath12k_hal_rx_h_mpdu_err_qcn9274(ldesc);
 }
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 2d66d71d1b9b3..6e103f49bb9f3 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -485,6 +485,17 @@ bool ath12k_hal_rx_h_l4_cksum_fail_wcn7850(struct hal_rx_desc *desc)
 			       RX_MSDU_END_INFO13_TCP_UDP_CKSUM_FAIL);
 }
 
+static inline
+bool ath12k_hal_rx_h_l4_csum_checked_wcn7850(struct hal_rx_desc *desc)
+{
+	u32 info11 = __le32_to_cpu(desc->u.wcn7850.msdu_end.info11);
+
+	return (info11 & (RX_MSDU_END_INFO11_TCP | RX_MSDU_END_INFO11_UDP)) &&
+	       !(info11 & RX_MSDU_END_INFO11_IP_FRAG) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_FIXED_HDR_VALID) &&
+	       (info11 & RX_MSDU_END_INFO11_IP_TCP_UDP_HDR_VALID);
+}
+
 static inline
 bool ath12k_hal_rx_h_ip_cksum_fail_wcn7850(struct hal_rx_desc *desc)
 {
@@ -638,6 +649,7 @@ void ath12k_hal_extract_rx_desc_data_wcn7850(struct hal_rx_desc_data *rx_desc_da
 	rx_desc_data->msdu_done = ath12k_hal_rx_h_msdu_done_wcn7850(ldesc);
 	rx_desc_data->l4_csum_fail = ath12k_hal_rx_h_l4_cksum_fail_wcn7850(ldesc);
 	rx_desc_data->ip_csum_fail = ath12k_hal_rx_h_ip_cksum_fail_wcn7850(ldesc);
+	rx_desc_data->l4_csum_checked = ath12k_hal_rx_h_l4_csum_checked_wcn7850(ldesc);
 	rx_desc_data->is_decrypted = ath12k_hal_rx_h_is_decrypted_wcn7850(ldesc);
 	rx_desc_data->err_bitmap = ath12k_hal_rx_h_mpdu_err_wcn7850(ldesc);
 }
-- 
2.53.0


