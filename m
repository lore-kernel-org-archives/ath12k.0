Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD40E60A6F43
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q5rIxmq+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=pAY7TBdr;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tYoAkf8T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MbAFObf9iNnGf0Gk1moETwK4Oz9jHUFsrGt+kRNOFVw=; b=q5rIxmq+Pt6TgC
	ukOa+SCBqBN/GHJJa2ij6j8N2MyLKMj2abyBZdJa6QeJzvQywbfuZfwUHz8sQoxljt0KWbg/pVGGz
	7onNGsWvLpIhM6YejptQ48Kv5Isz5qRR/QXjlY2uK8pfHdK0ZEuUvYlffOPrHHkW97MPGHnm07QrY
	4/r7cz02P/CgefnC6lndp5kuxCz4aQ84wi006mtjA9Y83taOg1T7Pe+Tn4nltM8kHbQmPO1ZcCReT
	zQ8C703pvV8Zw8aVCJbykJ/IORHZsgZgpnocltx2z+GZxLclrP5be6wQ5Ad+8aYGyM/0aJ5FODGit
	fPK0Ym568Cv+YXaeUHCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM0-0000000D9zZ-1G0v;
	Wed, 23 Dec 2026 12:22:00 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLw-0000000D9pZ-1ZUk
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:21:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=MbAFObf9iNnGf0Gk1moETwK4Oz9jHUFsrGt+kRNOFVw=; b=pAY7TBdrNt7YHF+3GbtjTc3Ysb
	FTW4h06Uqq3i94byG4/sPLd4QWyZ6pli7QuffEk4zjgWlHpaS4tFQdB2dMlnzo3RM/vgaC2BBlJmx
	zevchdiI4Xqte8UsZnndoDOZOl7SPMHfGB19OPuvGLYsRwjN8Xy3WnAbjsMzzIFLiclkKQlcGS35B
	TLzLT/GxaNbr9FwHVeCcDfoxFTyq6HB1ivgWDtVIX9eMfqj7Fx2xqKfFWLRYpZsHLsUHDOhuXVNCE
	l+C3zmW/DkGUZS9Fk0W2ynkF73dXz0hnMvTVVzZ7l77YHPpROQEiyAFx0/Bz8uuK4C0B40Pzbvje9
	m6ezmp7g==;
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLf-000000088GX-3M31
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:55 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c521de65d01so268752366b.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028497; x=1798633297; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MbAFObf9iNnGf0Gk1moETwK4Oz9jHUFsrGt+kRNOFVw=;
        b=tYoAkf8TkQM45TR7QspKtJgQ4jQjXDlAr/9ThOwO8VvgSD8fWkN3WXpSrtTGrts0mY
         r6zijlJ2vTN9xq33XlE1XJOPib3FNLY98QzYac3XwinmmgH0tdt7kbX8P+i7w5ehYvmz
         v164X6mv/Ojlu5PZ9Aidj+5YWrwbRMN6/YL6lxrVKdTLKbKasr29mdb0716RoYr6arKi
         0ADrKm5zCIXBaeVwSB8IF0fnf9pl90ucDnAe7Ekgoo8KdZgfDBy57bU4B4/rUcqcPu3W
         VAy3Q0qUJJ8iKWQMGRAhuoKxI8ucL69GUiFzJe/u+Iaan84LGRQ5ZTKskdd89Jkab/Z6
         KzXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028497; x=1798633297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MbAFObf9iNnGf0Gk1moETwK4Oz9jHUFsrGt+kRNOFVw=;
        b=BblLhYmvE4a3wi2nZPvgu4rBtUEctYlO7UWRZu3SFXM9wJpPhbDturXm0JkJup+gPx
         7lAwBFfwEAyMgq5I4CtPdP130v77YrhkK9uY385ZkYlNL9x/j2Ped7oR4UrAzTtzqz/N
         O0JIFKwLyKH2fvdVZ5JrfHS92xxoUVZLTFRSNEBv5Imdwft2MKHyw2crvnKrKsCGDhQm
         r1e7aG/DX9SOaFnghr4P2OBc28vmOmKGdK1OxCv21wB4HLvQgO0qZ+xgn2ynBC2evrhU
         7D5BPlqrJO4DUZ7I6LbP76BWekuPAy3LwqGWblkI940vvmwoMR63PcGdSUQg31sduCDE
         587Q==
X-Forwarded-Encrypted: i=1; AL+hErFB9HeWHImZbB6jJt6Z6ppFIuvM7tf2QkR3s+dt0R3eb8RGy079KH4+XOyaf5fzQS/bA3TNDu0=@lists.infradead.org
X-Gm-Message-State: AB4q+uH7hFuV8O+1WwLlfS6ZMZWA8GbZ5D3H7COcCOVnflkqsFiltFWo
	0ubiiGTaBg8QUARKep8zldDK5zdwh3DyNAOBrxvYRKFeS6K0XZnhWE/X0Gu38YpKGg==
X-Gm-Gg: AZFdTZc22ZVJg3ze1ZjCsk1SF8aTTahuaVyWxZUh8l3OXlCCBRq9iFSBR+aJ3Q8NaHW
	XcyHc0CHGEZvTYQ1HBvS9lbTrjSHA5t56Efap4wWFQYSn5M2QuOV6m8XUn40JJlQYCevj5jiDED
	PBpVsXeJutD6dYFtliRLOHxjhZqT0FwAgp3vu6VdPiV6O+DuJXd15KOFOVJ6McbV8VTjSq/4RZ7
	D5ZXNc0nCvTsZxfW0FP0iLI7pcDMZ02EJtMxgGJPlUGIglw2/fMeXGPpVh4xlfc/MbXu5AW9DbH
	R4TRm6VnHryrljm4dV6acpUsgp0oWTu5FVLs9wgj8G+gaJ0U9xWxIh3U5snrIpWQw9r0mCOxsVM
	cnBkGt0L8EJBtP6A4K0vRIZW3jM34MRxLnREfZlu+vcZNS9yrV9z3cy6DnsMRz3zZMLwJBFLvqB
	7dK/QcoWHoUr9FLqU+AHpMhj6bl1djPbKnQQLHdyL30ynNBnv6P5CQTTEF/MCxkSqHlBf9mx6xt
	bfK/Er/+iB/pxaRotvTX+dVH2HhQWaHcmgpMAZoKuGc8YOWFstgDqYsB7LF8/CESEiSRNoItbmM
	M5N7b7Nqp9lDmF1hw5/IoO9Qd62UgIIPxmTs4o4dtTzlL2AA8Ic8Q1LVxGesPGkEJoYzverpdsm
	i6T+Odnd2qok3dIkXJNE1S8cibUhBarKabikmI6k7HP0QOtXBL+6MChqxAO82ZMc18+YMY1KxXL
	T1L+CYR/ZbjQGcslWdtPqPaFKQ4b/V4IeJQKRcsmGJn8ssqbHG6r5hu+K/rw9cqlJF/K7xJRDga
	G8uQ6jQop5uJ8JM06e9j5hRhNsrUOg3l/RGKQIUWU4FF8VbDsG3ScrMcpyTvbIDzSdMROWSjPq5
	YnuPyha0izQMG1ngNI90ckqdAzG9W2w+rA==
X-Received: by 2002:a17:907:6591:b0:c59:dc8a:c7ba with SMTP id a640c23a62f3a-c59ea94961fmr407140566b.42.1798028497388;
        Wed, 23 Dec 2026 04:21:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:36 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 10/11] wifi: ath12k: give a monitor only the frames it asked for
Date: Wed, 23 Dec 2026 13:21:25 +0100
Message-ID: <af559873d80ac0f0c7088c647103ce6018224190.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122139_904691_621C4142 
X-CRM114-Status: GOOD (  14.40  )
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

A monitor interface can leave out control frames and the frames of other
networks, for example with "iw dev mon0 set monitor none". ath12k stores
the flags for the first radio and does nothing with them, so every frame
on the channel goes to memory and to the user.

The filter of the monitor ring has separate bits for frames that are
sent to this device and for all others, by frame type. Set those of the
others from the flags on every radio, and set them again when the flags
change.

Frames for this device stay enabled in the hardware, because the
statistics of the stations come from them. Drop control frames later
instead when no monitor wants them.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/dp_htt.c      | 49 +++++++++++++------
 drivers/net/wireless/ath/ath12k/mac.c         | 19 +++++--
 .../net/wireless/ath/ath12k/wifi7/dp_mon.c    |  7 +++
 3 files changed, 58 insertions(+), 17 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_htt.c b/drivers/net/wireless/ath/ath12k/dp_htt.c
index acccc929a8697..894bc06b17c3f 100644
--- a/drivers/net/wireless/ath/ath12k/dp_htt.c
+++ b/drivers/net/wireless/ath/ath12k/dp_htt.c
@@ -1206,6 +1206,40 @@ int ath12k_dp_tx_htt_monitor_mode_ring_config(struct ath12k *ar, bool reset)
 	return 0;
 }
 
+static void ath12k_dp_tx_monitor_pkt_filter(struct ath12k *ar,
+					    struct htt_rx_ring_tlv_filter *filter)
+{
+	/* The statistics of the stations need all frames sent to this device.
+	 * Those that no monitor asked for are dropped on delivery.
+	 */
+	filter->pkt_filter_flags0 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS0;
+	filter->pkt_filter_flags1 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS1;
+	filter->pkt_filter_flags2 = HTT_RX_MON_FP_CTRL_FILTER_FLASG2;
+	filter->pkt_filter_flags3 = HTT_RX_MON_FP_CTRL_FILTER_FLASG3 |
+				    HTT_RX_MON_FP_DATA_FILTER_FLASG3;
+
+	if (ar->filter_flags & FIF_BCN_PRBRESP_PROMISC)
+		filter->pkt_filter_flags0 |=
+			HTT_RX_MO_MGMT_PKT_FILTER_TLV_FLAGS0_BEACON |
+			HTT_RX_MO_MGMT_PKT_FILTER_TLV_FLAGS0_PROBE_RESP;
+
+	if (ar->filter_flags & FIF_PROBE_REQ)
+		filter->pkt_filter_flags0 |=
+			HTT_RX_MO_MGMT_PKT_FILTER_TLV_FLAGS0_PROBE_REQ;
+
+	if (!(ar->filter_flags & FIF_OTHER_BSS))
+		return;
+
+	filter->pkt_filter_flags0 |= HTT_RX_MON_MO_MGMT_FILTER_FLAGS0;
+	filter->pkt_filter_flags1 |= HTT_RX_MON_MO_MGMT_FILTER_FLAGS1;
+	filter->pkt_filter_flags3 |= HTT_RX_MON_MO_DATA_FILTER_FLASG3;
+
+	if (ar->filter_flags & FIF_CONTROL) {
+		filter->pkt_filter_flags2 |= HTT_RX_MON_MO_CTRL_FILTER_FLASG2;
+		filter->pkt_filter_flags3 |= HTT_RX_MON_MO_CTRL_FILTER_FLASG3;
+	}
+}
+
 int ath12k_dp_tx_htt_rx_monitor_mode_ring_config(struct ath12k *ar, bool reset)
 {
 	struct ath12k_base *ab = ar->ab;
@@ -1232,20 +1266,7 @@ int ath12k_dp_tx_htt_rx_monitor_mode_ring_config(struct ath12k *ar, bool reset)
 		tlv_filter.enable_rx_tlv_offset = true;
 		tlv_filter.rx_tlv_offset = HTT_RX_RING_PKT_TLV_OFFSET;
 
-		tlv_filter.pkt_filter_flags0 =
-					HTT_RX_MON_FP_MGMT_FILTER_FLAGS0 |
-					HTT_RX_MON_MO_MGMT_FILTER_FLAGS0;
-		tlv_filter.pkt_filter_flags1 =
-					HTT_RX_MON_FP_MGMT_FILTER_FLAGS1 |
-					HTT_RX_MON_MO_MGMT_FILTER_FLAGS1;
-		tlv_filter.pkt_filter_flags2 =
-					HTT_RX_MON_FP_CTRL_FILTER_FLASG2 |
-					HTT_RX_MON_MO_CTRL_FILTER_FLASG2;
-		tlv_filter.pkt_filter_flags3 =
-					HTT_RX_MON_FP_CTRL_FILTER_FLASG3 |
-					HTT_RX_MON_MO_CTRL_FILTER_FLASG3 |
-					HTT_RX_MON_FP_DATA_FILTER_FLASG3 |
-					HTT_RX_MON_MO_DATA_FILTER_FLASG3;
+		ath12k_dp_tx_monitor_pkt_filter(ar, &tlv_filter);
 	} else {
 		tlv_filter = ath12k_mac_mon_status_filter_default;
 
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 92f54e5078dc0..6686298bf7c6b 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -11288,13 +11288,26 @@ void ath12k_mac_op_configure_filter(struct ieee80211_hw *hw,
 {
 	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
 	struct ath12k *ar;
+	int i, ret;
 
 	lockdep_assert_wiphy(hw->wiphy);
 
-	ar = ath12k_ah_to_ar(ah, 0);
-
 	*total_flags &= SUPPORTED_FILTERS;
-	ar->filter_flags = *total_flags;
+
+	for_each_ar(ah, ar, i) {
+		if (ar->filter_flags == *total_flags)
+			continue;
+
+		WRITE_ONCE(ar->filter_flags, *total_flags);
+
+		if (!ar->monitor_started)
+			continue;
+
+		ret = ath12k_dp_tx_htt_monitor_mode_ring_config(ar, false);
+		if (ret)
+			ath12k_warn(ar->ab, "failed to set monitor filter: %d\n",
+				    ret);
+	}
 }
 EXPORT_SYMBOL(ath12k_mac_op_configure_filter);
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
index 1c4fa29626a13..bde0eaf3a5d77 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
@@ -2479,13 +2479,20 @@ ath12k_wifi7_dp_mon_rx_deliver(struct ath12k_pdev_dp *dp_pdev,
 			       struct hal_rx_mon_ppdu_info *ppduinfo,
 			       struct napi_struct *napi)
 {
+	struct ath12k *ar = ath12k_pdev_dp_to_ar(dp_pdev);
 	struct sk_buff *mon_skb, *skb_next, *header;
 	struct ieee80211_rx_status *rxs = &dp_pdev->rx_status;
+	struct ieee80211_hdr *hdr;
 
 	mon_skb = ath12k_dp_mon_rx_merg_msdus(dp_pdev, mon_mpdu, ppduinfo, rxs);
 	if (!mon_skb)
 		goto mon_deliver_fail;
 
+	hdr = (struct ieee80211_hdr *)mon_skb->data;
+	if (ieee80211_is_ctl(hdr->frame_control) &&
+	    !(READ_ONCE(ar->filter_flags) & FIF_CONTROL))
+		goto mon_deliver_fail;
+
 	header = mon_skb;
 	rxs->flag = 0;
 
-- 
2.53.0


