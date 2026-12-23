Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8870060A2627
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b1aow5FY;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZVM4xuKh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+gxSss22x+fzGKKPAlN+nSbl+LN58B4fINnfZ2eO+sM=; b=b1aow5FYGf0mVL
	okccqIgjXK4IIAXLbwyFGhaO8TgSacbIaSTQRJXrGgs5oXLM1fkbrEGb1t/MVOjpvxnDOUzDKIFoN
	vJcwN2Q37/dEvAfjMyfVhrgMgG0IMLnOMDTwXsMkd5L6mPIDa82bDe8tiTjgpbJ0J43Pxwn1s8ObY
	jASQcwJkr9eTdIKXgbDK8McDP47ZJ8UIFjuPxFOLI6B5hRdxLqCPcAS3OevZ1ASn6aUnWqqJ7+C4n
	xB/HHhFFCFdITeiYI+CKzh2M8JEsdS8I2TwMx1ItiH2WYACDIRQZtRq+eoHSBbVLPGhT44k/1Jt32
	HMQbQZN0DsOEc8BExJBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMd-0000000DTNf-1I4z;
	Wed, 23 Dec 2026 13:26:43 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMa-0000000DTMI-3oek
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:42 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c598afac7ebso270855166b.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032399; x=1798637199; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+gxSss22x+fzGKKPAlN+nSbl+LN58B4fINnfZ2eO+sM=;
        b=ZVM4xuKh1l1hCJLbNfefCAfTQKmVbNAXZtA5rUhgHTXhAaqoWaFXd+SxJdDqaxfCnI
         ZvDJEafO0eM94CszFdWxTWhvw+XVjzpfAcPM/D64rNVTdWeKc9x2JSad7GXT2I3WOAr/
         7MdJiDoiQK9vaXgQbemIQVu2hMkCuS2bPuMWzaMCh7Q7Qf7d2qFaRIwINrIVlylx92UZ
         5zacfQtliUrKA04YeD+t3rEW+uR1dRLBDgKHkJ3IyGjIyK0tb5xRGfMH7FBLa/Pp/ZfE
         hElOvem71KPOJDGcZ6Y0lBBRHbqyhs7RV184VbCdmhb9BLWuWu/lb/W+ZAH+pn9jq0/5
         LIRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032399; x=1798637199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+gxSss22x+fzGKKPAlN+nSbl+LN58B4fINnfZ2eO+sM=;
        b=NmTAU5IbuTkAzTpaugEB6b9XBSpkVsMisV6FqyjqwiLVHykSdNp8KyVUrLBrSBqMto
         R9F4Q6XqYsQ7G0m1Kt7BHe2p3jShnFiA48cOGap8mZrzEK4B+TR1O1EocNOAxIZTF98Z
         pOF8R4Vk75R2X4tzm8mQ2/YH+A6KV2BoY7t/T7m41CfmVYJL51jPHlo7MlR/4gO0UraX
         P99xXD1tBAut4c5Lpr8+cTnxw3Cg0QL3iciwBozc9QXyEb1dZHcrlGgujLyddwARAato
         tFCgXtOywfe+0N6iq/NJkNjfE2kyZRPumCPWZIWMndF/ARUL9p738edC2ybettyUelE3
         UsYQ==
X-Forwarded-Encrypted: i=1; AL+hErGYVWgrIxBb1h0ALBWV4EJ6ym7EHGCkM12ppNaT2RSahiRp7f9vxMyhaFoOFFLswFv/I7W78vc=@lists.infradead.org
X-Gm-Message-State: AB4q+uHAeWZBl6dhRet7vPwkioeFRCcMbiG3WDWbXSa2Ro72YDAY3ezc
	g+nfskAYfbh6v40pKV1XWOBMARzmdQFwFVZgIUa5YxEYwgU1p9B1Qf+xOu2eY5O6Ig==
X-Gm-Gg: AZFdTZcQ/+o++Qg9R4igYAQY52KgUtMjTUlSCl72OFQdAOBaqMvThd6h7zkPtu9mh8v
	wRuTsr2hx8R/shUoiPPdZ9+bRutm/+SaiWyLsbTwYfnIunFJ6fM7dUDUH789ZMdkNwWu0xYlb10
	wLzw9IUK+voMVQr4+zZeGepS6GJMpXpf3hUgPvnGVXO2VrmP7z6TDDLpIO+Y7vFNaSIORP8LZML
	rhulfQqmGQQIW+WP4c61lTLghD33565jxB/j3bVqiSWUiZdAYEKYLamJiLEMbVe/Hr7GJRpbZvZ
	B7aNTWDcz8RXwnD0fdywP3KCulvaUj5NB+4wAA+58cWL4enIESczo+xBZyIntIK0uZmK24Tjn3M
	e6A8mJoPG28VTMG9gmIil/Bzb60J+8mfkRiYtmVu+tgjxrN/cWGtZala1cyj3Ry01d8g0X5dtUE
	jtAeEiV7pxlP49eKWiqxQa+/h58IvytG/XfS/+KN2hZeM2obysxe0+b5KaAOd4WPSvhd0ph0QR4
	bPJ0Oxl9/HPqNgihUMrvSQyeGsC57vtPRqlVQal0KclXwVyr5fAj+KPNJA02dJFfMHPl8nHzaGG
	6AmzP5pSHrs94oo5gphZVS1ofsFCb1THzLhE/rW53ll9NO1/GV5T8JepP1tjERg81OaDOj3aSDG
	5qotdck8cVkMTRTILyj8QCiTrIpKjDyCktZYj3jdFV0oIgr4rFsC0+9PwCBTd+O77OtyafcO7IA
	I9Qw4vJldkW+lJJdM+hpi3KDB9Byw1ooUI+eM+Vz35wygga6XrtUNl2ujl1XuzOzdufzlVfwg+E
	KaeE/d/JezQmeGwvd+9F7vcqcbt88iZQOrZ1ejEAA9WxkNhfwbajAKOBTpMNwui2upTIZ6qpQ2v
	lcBWCe+A8UZs1lvGwjqG3h66OTX8EK5/qA==
X-Received: by 2002:a17:907:3d15:b0:c59:890d:92bb with SMTP id a640c23a62f3a-c59ea811a9cmr376416766b.27.1798032398944;
        Wed, 23 Dec 2026 05:26:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:38 -0800 (PST)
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
Subject: [PATCH ath-next v2 03/14] wifi: ath11k: skip a TX completion entry the TQM or firmware did not release
Date: Wed, 23 Dec 2026 14:26:22 +0100
Message-ID: <63567bba4ffec7c83378dbac82abf8572093e271.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_052640_971069_988AF528 
X-CRM114-Status: GOOD (  13.20  )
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

ath11k_dp_tx_completion_handler() takes the software cookie of every
entry on a TX completion ring and removes the frame it names from the
TX IDR. Only the TQM and the firmware release TX frames, and
ath11k_dp_tx_status_parse() fills the status for these two only; for an
entry from any other module ath11k_dp_tx_complete_msdu() warns and
returns.

The WBM also reports its internal errors, such as a NULL buffer address
on one of its input rings, on a fixed WBM2SW ring that is also used as a
TX completion ring. It marks such an entry with its internal error bit,
while the release source still names the module that asked for the
release, which can be the TQM or the firmware.

The cookie of either kind of entry was not written by ath11k_dp_tx().
When it matches a frame that is still queued to the hardware, ath11k
takes that frame out of the IDR, unmaps and frees it or leaves it
mapped, and the real completion of the frame then finds no frame.
Qualcomm's open source host driver for this hardware generation (the
WLAN host common tree on CodeLinaro, dp_tx_comp_handler()) skips such
entries before it looks up a descriptor.

Skip them before the cookie is used.

No firmware is known to put such an entry on an ath11k TX completion
ring.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 5d21d57015916..52154939cb056 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -726,6 +726,15 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath11k_dp_tx_status_parse(ab, tx_status, &ts);
 
+		if (unlikely((ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_FW &&
+			      ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM) ||
+			     (tx_status->info0 &
+			      HAL_WBM_RELEASE_INFO0_WBM_INTERNAL_ERROR))) {
+			ath11k_warn(ab, "unexpected tx completion ring entry, info0 0x%x\n",
+				    tx_status->info0);
+			continue;
+		}
+
 		desc_id = FIELD_GET(BUFFER_ADDR_INFO1_SW_COOKIE,
 				    tx_status->buf_addr_info.info1);
 		msdu_id = FIELD_GET(DP_TX_DESC_ID_MSDU_ID, desc_id);
-- 
2.53.0


