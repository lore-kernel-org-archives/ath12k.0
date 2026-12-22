Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36395606A6A8
	for <ath12k@archiver.kernel.org>; Tue, 22 Dec 2026 22:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v4x3nTGr;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QTFbYuHT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fx+o5IcMLxhPswIHij1BSN7sGyhUIPrEqCzkMwW5+5U=; b=v4x3nTGrXruLs4
	tzSdvusLobCj0jLckKz6ND5S9oXB7Ehnk+A3CmgNJK5sYS2gdp0N6Zp7SbJ/go5B9i1vGnN97tdYB
	Nr+8YegCK2adlgDFD0SdD5wDHxyLLKVO5f7CIqjn2RTGm6mpVliw/ToKgT25OBjgSPMQUdF7JHeIH
	j7dkgp9VICi3n4gYmy82J2+L10Ts2fulFG2cigREjK0A6wWAA+6AjAATmBmwfoKFceIT2xeBZKeWX
	yYJ+BjUPAWn1XFH5zNWuR4t/0F3Z7zGIDGWBXH4mwGaPNmOD2cPJGt8rRQguKCqmm6CJeC3H6pE6N
	fS4rvQr70alS+yzVxA8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg897-0000000BgxV-3mNe;
	Tue, 22 Dec 2026 22:15:49 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg895-0000000Bgp1-0l26
	for ath12k@lists.infradead.org;
	Tue, 22 Dec 2026 22:15:49 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c59b602888cso198732666b.2
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 14:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977745; x=1798582545; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fx+o5IcMLxhPswIHij1BSN7sGyhUIPrEqCzkMwW5+5U=;
        b=QTFbYuHTKEO/tdxzDwsJEe+MLDyglJ1TQvD4ENP809KfP7Mje06+BGsNhgWpWyKQSl
         Rf373frPOU7bEb1amEOO68ukgK3/SH7OAk+WBkBRxKuO6B+TWwDIcJAlQLSb9tHUuKMd
         k33WdLB6RjI5/OOaczZhwnKONKbI8jAydhOlVFvJGTC0itQZXo/xYGaxfeepQpQkt+F+
         wr1zkEb+6pMLd+NmqrvevQ5Iir/XxDHsXMXQl+xggHsZLDzb+CB96u1tBfB93U2V3lFS
         Qq90c1j6lOrt/HPHOKhSeT3RvqYvUF9SoqLsehzlNe/Xq9gHWxcreol8GxfkTx+xfRGc
         xNvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977745; x=1798582545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fx+o5IcMLxhPswIHij1BSN7sGyhUIPrEqCzkMwW5+5U=;
        b=MwJCF72+VmCAu2MXfbPrhvrGvtfw1OvZOojH9tkwniXdJ/M3+eZ3FplIguM8JsGy/N
         c72kxHaFapDN1A3GTWUrX795I6XWGdrNSfoaQLRnmLHmUmLJ92FVvriWeU+qzTX8vg8K
         xN7A/eKjrq/nuTBPRKBVzgUPbGfyG2dhd+E0XgOg6B+EkaHE6SN56IkobiIWDY9wnsnY
         nLFXhsRp0EWRmS1RbH71jQgHbXL7yk155icNjfNH3s/lKUglijE83WbEaYkt0iHb6bwv
         ZG4NI+TzYLFX2OrN9fsZ0MPaoRjFfPQ3bNDcNYbZa0nMr0dHKNaqeAZPLhDG5w3HjwAG
         7Cug==
X-Forwarded-Encrypted: i=1; AL+hErF9ine4BMR9rX6YC7zERQmJcq9ECVyCOTUNS9/+Rf3CDEnKFFQ7JVdgtiZBSJ6XqOVvravyVGE=@lists.infradead.org
X-Gm-Message-State: AB4q+uGB2tvuMHjf34jFYFGd9kWIJ/1BJei9jyJ17jIJb5tTHPYd8DvI
	SzP/OXnsqJsAc7k1ngoQNfUXCsKqhmJEzYMIxfeUO2fIwQV9a7c2Z7n0Bu40U66zo+fJlIbosIJ
	uRqUuTEya
X-Gm-Gg: AZFdTZdLOCBESdgX1ghODvnuZNjeO+BbjbNzqmtOKXRfoA2vghi8dBY73EjZh2iflK1
	1sW6OQCHJlvQAl7Mdh2aIcohNt9TTsuNsYrqkZea4pBn+iOX9seWtb4At908eWXVLl2tsJjTf87
	0GFs3pgMKIxDq0RjTOF7hdUoi9RlYbXhg3yNuhMwtiIGXRBhCJYnBTO2LXHFQlPOX5t9m3tNbQ6
	BQcxfhJlbO3fZr4C5b533pErp7lBbPhd59rU1KYKZ58IUjkJFsbM8go1pllDSebPD3BaQbvXXKG
	1qIxmASmIr0Q/jv2vg3R9Wi1lw085NVMXzkXROPGI/QFpemu0G8YXnoTsJvlpgN4M825/BTriOt
	JeAv9vehW9g9zbwSZOItOEqciF7csJCay/V3jyzh/DujTMmpfdf0m3yVqyeoG24BoOAWhg4fHCd
	BCFZSQfGq3FNe2kCXmQP6R/QDGjUx838NPTjRzMG2WaeL/B2VWzJJulyDSEHnwkAgVJv0joPMNb
	+tmTcUe4D2CkLjYTaYcq61uTN5N0f90Z5B9bRqtNEH1S6OOF7/MZChZZQTwtKyJE8zDupqPcVFE
	U7liXIl02q/JgVZu4pqRjZ3cSLlGkgYHAMr/dEMSCj1u5WzPu6z8UzwhzlszEs5V7mcOPjHvKWJ
	v942owFcmTeUPfSbF5Qulm2WKPh9YUDNjs0XRgrTosUzjGvuoHxsnzYHoyNMEd4InHh31WtthDc
	Y+E9ItBYn7ooEBBEDd3yoQCAC4CY9f6le93DclkCGFmtoqOr97cbbjNbiCKKDay0RJ2EUkwfDNX
	gIpqGa4/S5+XSSHBZK1aoXRwOMg+65nszEKKhqVIp1gV0WDbad7Vb7a7BaP+6pYl/y/mOw4Phcc
	t5XHGnFwkEi7dKQtKeyhDCF/WThFxvQ=
X-Received: by 2002:a17:907:728b:b0:c59:a638:7749 with SMTP id a640c23a62f3a-c59ea8256camr220672666b.31.1797977745056;
        Tue, 22 Dec 2026 14:15:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:44 -0800 (PST)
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
Subject: [PATCH wireless-next v5 6/6] wifi: ath12k: pass the TID of a received 802.3 frame to mac80211
Date: Tue, 22 Dec 2026 23:15:35 +0100
Message-ID: <20261222221535.3685834-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_141547_261792_47B9482D 
X-CRM114-Status: GOOD (  13.64  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_dp_rx_deliver_msdu() delivers frames with Ethernet decap as
RX_FLAG_8023, and mac80211 counts all of them on TID 0. Set
skb->priority to the TID from the rx descriptor data of the MSDU when
it is 0 to 7, and to 0 otherwise, as ieee80211_parse_qos() does for a
frame in 802.11 format. The stack then sees the same priority for both
formats. A frame without QoS control has no TID, so add the QoS control
valid bit of MPDU_START to struct hal_rx_desc_data and leave such a
frame at 0, whatever the TID field holds.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- Was patch 8. Say in the message what the stack sees.

v4:
- Set skb->priority to a TID of 0 to 7 and to 0 otherwise, instead of a
  field in struct ieee80211_rx_status.

v3:
- No change.

v2:
- Take the TID from rx_info instead of rxcb->tid, which
  *rx_status = *status overwrote before v1 read it. Found by the
  hosted Sashiko review of v1.
- Skip the TID of a frame without QoS control. Found by an LLM review
  (Claude).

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


