Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F2360A382A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ibhe5igx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=qkYginjI;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=V76xm9Wu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=urKdnp/i5H/yec+a8hX+hf9IHIFU9RVD4FqYE1jEyl4=; b=ibhe5igxLrCHjk
	Z0m4Z92Zy8eUiaMUHC7ZrACYzZP5vrLPhoxwilcxpr5gWfWJ8MkHFMf72vfR8DheIsJWQ8jKAHn0A
	ktKJuxBXZnRa+wCBuVmXpKqkrss8aTHZe8m6zAQfSfx/edbgEKJSTmXto9h+D1rjvOauAZc62Dzgv
	IqU4uwNYG0O2uX1CDS4r/z7thKdUarwVlMMOgoV7QFL3l6FmtJ9DsounquB7dVn5IC/U76K15UMlJ
	6XGRfMLyqp1NPuZqkVMzUBcVkEMizFS1jJOwtg9KZ0xo62p7kSSIQ6B5NdqOEhSTwoRP0Jxw6HKFY
	syNLs4pGGcJZ8spHRXWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLv-0000000D9no-1Xhv;
	Wed, 23 Dec 2026 12:21:55 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLq-0000000D9Vt-2M7s
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:21:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=urKdnp/i5H/yec+a8hX+hf9IHIFU9RVD4FqYE1jEyl4=; b=qkYginjI9u7CJFCgJaDLYSn29t
	NrMwaLoy/dn7BZIU5pqSXuTrNO6dt35lIU4vs4ZMFcPWI2PiniFBh87ARwNbzeu6Gh426wQXn9pPK
	THHB3g+ib95np+uRKh9iBvf4Ma+2PZ+RoY4hFAxjB3YDo1UjaM3JrSRfXLGAS98YZsUyNlvkyQAbr
	kvHq6t1sBjqrLqHOOSZVUhCtQpFe8li3VSGAHbzfM/1Z9lJ8oQ/WB3Zb+Aei4nDVvoqrVAemvPcag
	GuLSYdUBHnjTSUPY5ic+5sbO21/sx3sQVC0NLxCQ3lq8klTesb5hgGXtH/mKS1TZNUIvm/F/i7N3l
	jaCTlmog==;
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLg-0000000CB9V-1HCh
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:46 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c5690bc00e9so302783366b.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028498; x=1798633298; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=urKdnp/i5H/yec+a8hX+hf9IHIFU9RVD4FqYE1jEyl4=;
        b=V76xm9WuPS4oIgNt/Jh1cTLm96m8tFsmZ5KpDmA0s4GujfHd9YrVbRE1WJyuG1sVbM
         tV97yrdj0lp4nZWkDjLSB+iHnTC7wqgJsal4iTnPsXNZ+aVhMFnbtPSZoh6njKYIi+cG
         HMryZOd0aiiXR9WzNFk7gDIWg40FqLbNNVRpC1pL8bqBGGyzlPoyxQvdSX3OIMQbnWhS
         YFptvE8LRvAon4yzOvDi252ZU+H13dHVKuK2JKzrjKrXbLbMAGTsV/ZDkJ/djy80/L6s
         AHb1I+dT8lRp9tzIRpKJTlWsq3H/I1Y0bWWfjnUxTAfp7VUrcWRa2LJjUITRtVghI9MU
         aieg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028498; x=1798633298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=urKdnp/i5H/yec+a8hX+hf9IHIFU9RVD4FqYE1jEyl4=;
        b=FdfB/HUEuTbvDygKqL3qyY8IfP1NvXcfcgqmPDVYaPAIvSwhJ4ffE6GIm6pQCQYeLr
         GMXXI6DOtwYH5ERB8xMy7NF8/Tz5Oaa8bVlqupQaKknjHyKEgudrXbQxkhw0Q23OrNrP
         yoMlRquxNB6AsbAGz3fmLAjobcdp7XQz2VfJbvRlThvPJAcrqTZwu8oo5RbaM0HYClVV
         lkljMqLh2E0lc+6RAPRtR/H0+PXmsDwMaQJFMfewT1LV8ylbGaEj002lhv9Vvh3o1KaB
         8nYXOU/XG2RU5uA2mUbfBELPPbhxX+K8bG3FZlr+/tAAyftiZEl8R4FmKvEoV0wA2/QZ
         UDog==
X-Forwarded-Encrypted: i=1; AL+hErFJXEWHfUXjQ108B/F+4x2MFHxxfdF5/eramHz9tWIFiX9YrhJjHw4xAkpDUqjGxKGnVZp7XeE=@lists.infradead.org
X-Gm-Message-State: AB4q+uGgVuJTuuycH9mFq1tsO5b7QEdojhFbgtDOBg7VAXA+ng6BAqq+
	Y8Twx5rce+FTqgEgzF1AOXTMVbPHVXpbGR372CGds/3LXiFIslNsfafIKrwg9VyBwQ==
X-Gm-Gg: AZFdTZfVSdINW4mknsOh5WKm5FBLX+6O5qNxaC2KlMvvHc8ozfRWA61cxd0cD2j5h+K
	9iV/+V3J7KXSjLt1wEQJ3IbTvfW9LYWApCkgaD5qFJIaAzOgeSzo9/0n0GIIykVhpQ1C1nkSX34
	MQeYY/KJL6oOGVhwBM3iFddnp03Z+BqABEQwF/3VCAkaBCTPzfETeJzRU7xQSLn5q7RUT+zygxE
	j40v5X3BJg8XNgCf8EXPdkFcPXsRlDkHO+WK4Rh59AA2Rg+ezAP2SWcfjin8idm/XEV0ecDBDRP
	zKSgYpV/R+82SFd7ZqJofmZVTx+YOmNlHTromuJCA5gyV/f3yyocrBNTHLc+NdcdCUbWNhS+wax
	ebNILKQkz6rHoS09pbisyND2I4DGkmQYxLVXDDmyFjhgUKuiFwTy6TR5y+UX2eX8E7yez1qy0eV
	SY5qvHLN16wNSmCYWxqweSEu+dbRg1C5JGS38YQGWnKfSGoGGztF8+xT+H4ql6P94deMMs6cbqb
	udiWpVUEk0nJAc37xDxxcmue8FZLHOehmFjc5i9dGqH0QcVWJfnB/0hO5PT2rbz2xB584atmY0k
	u04QAzeQFxjgyXfq23ZBh3N0JyRK0gDQfmFlC2aLwd6NpXVgCLClkPZ7/znVYF8xxWlYi0QqX3+
	Ah+Tnua5nqqGdI7MC+SToZ0xHcdLEBahhMmSRhjcxG8Geyi7wIXA5lvbR+7z8rIQlNFbceRzC1U
	XHn39JqoVKfOddA9IcXpeDTJNdap/fTZhzSEhJ1wERg514DIaGXc1o+HOin5cpcpLD6STgLOZdp
	iFk2bwXnEug3CBMF0jSUIAIoVJ9PzAwGSFl6y4Ma5J3rGrv0ptvhxEygI1Edi52cIoovFEEYyjs
	3QUXRSoWK4j9Th+g+zaLbU+CeEwHq6HOMQ==
X-Received: by 2002:a17:907:e1cc:10b0:c59:eebb:e717 with SMTP id a640c23a62f3a-c59eebbe912mr229331566b.0.1798028498402;
        Wed, 23 Dec 2026 04:21:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:37 -0800 (PST)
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
Subject: [PATCH ath-next 11/11] wifi: ath11k: show a monitor the frames of the firmware
Date: Wed, 23 Dec 2026 13:21:26 +0100
Message-ID: <a51355e891b7f68dea800cf909611d04c9b47706.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122140_774669_ADAF03AF 
X-CRM114-Status: GOOD (  23.45  )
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

A monitor on an access point sees the frames that mac80211 sends, but
not those the firmware builds and sends by itself, such as beacons. A
capture taken on the access point has no beacons of its own networks.

The firmware can hand out a copy of such a frame as a TLV of the PPDU
statistics. Ask for it while a monitor is up and report the frame to
mac80211 as sent. The frames that mac80211 sends do not come this way,
so none shows up twice.

The TLV has neither the rate nor the outcome, so the radiotap header has
no rate and no failure flag. Control frames and beacons follow the filter
flags. A monitor with the skip_tx flag gets nothing of this, as for any
other frame that is sent.

The set of TLVs now depends on both the monitor and the packet log.
Compute it in one place.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs.c | 24 +++-----
 drivers/net/wireless/ath/ath11k/dp.h      |  8 +++
 drivers/net/wireless/ath/ath11k/dp_rx.c   | 70 +++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/dp_tx.c   | 16 +++++-
 drivers/net/wireless/ath/ath11k/dp_tx.h   |  2 +-
 drivers/net/wireless/ath/ath11k/mac.c     | 13 ++++-
 6 files changed, 112 insertions(+), 21 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs.c b/drivers/net/wireless/ath/ath11k/debugfs.c
index 78259c0913d60..d0cab2745f103 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs.c
@@ -956,26 +956,16 @@ static ssize_t ath11k_write_pktlog_filter(struct file *file,
 		}
 	}
 
-	if (mode == ATH11K_PKTLOG_MODE_LITE) {
-		ret = ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar,
-							  HTT_PPDU_STATS_TAG_PKTLOG);
-		if (ret) {
-			ath11k_err(ar->ab, "failed to enable pktlog lite: %d\n", ret);
-			goto out;
-		}
-	} else if (mode != ATH11K_PKTLOG_MODE_FULL) {
-		ret = ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar,
-							  HTT_PPDU_STATS_TAG_DEFAULT);
-		if (ret) {
-			ath11k_err(ar->ab, "failed to send htt ppdu stats req: %d\n",
-				   ret);
-			goto out;
-		}
-	}
-
 	old_mode = ar->debug.pktlog_mode;
 	ar->debug.pktlog_mode = mode;
 
+	ret = ath11k_dp_tx_htt_ppdu_stats_update(ar);
+	if (ret) {
+		ath11k_err(ab, "failed to send htt ppdu stats req: %d\n", ret);
+		ar->debug.pktlog_mode = old_mode;
+		goto out;
+	}
+
 	ret = ath11k_dp_tx_htt_mon_status_ring_config(ar, true);
 	if (ret) {
 		ath11k_warn(ab, "failed to set rx filter for monitor status ring\n");
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index aced5ad0f4dd2..b597b20ae0290 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -1351,6 +1351,14 @@ struct htt_ppdu_stats_usr_cmpltn_cmn {
 
 #define HTT_PPDU_STATS_NON_QOS_TID	16
 
+#define HTT_PPDU_STATS_TX_MGMTCTRL_PAYLOAD_INFO_FRAME_LEN	GENMASK(15, 0)
+
+struct htt_ppdu_stats_tx_mgmtctrl_payload {
+	__le32 info; /* %HTT_PPDU_STATS_TX_MGMTCTRL_PAYLOAD_INFO_ */
+	__le32 reserved[2];
+	u8 frame[];
+} __packed;
+
 struct htt_ppdu_stats_usr_cmpltn_ack_ba_status {
 	u32 ppdu_id;
 	u16 sw_peer_id;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 4211b6272fadf..745c167e9cd84 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1556,6 +1556,72 @@ struct htt_ppdu_stats_info *ath11k_dp_htt_get_ppdu_desc(struct ath11k *ar,
 	return ppdu_info;
 }
 
+static bool ath11k_dp_mon_tx_wanted(struct ath11k *ar, __le16 fc)
+{
+	unsigned int flags = READ_ONCE(ar->filter_flags);
+
+	if (ieee80211_is_ctl(fc))
+		return flags & FIF_CONTROL;
+
+	if (ieee80211_is_beacon(fc) || ieee80211_is_probe_resp(fc))
+		return flags & FIF_BCN_PRBRESP_PROMISC;
+
+	return ieee80211_is_mgmt(fc);
+}
+
+/* Give a monitor a frame that the firmware built and sent by itself. */
+static int ath11k_dp_mon_tx_deliver(struct ath11k_base *ab, u16 tag, u16 len,
+				    const void *ptr, void *data)
+{
+	const struct htt_ppdu_stats_tx_mgmtctrl_payload *payload = ptr;
+	const struct ieee80211_hdr *hdr;
+	struct ieee80211_tx_status status = {};
+	struct ath11k *ar = data;
+	struct sk_buff *skb;
+	u32 frame_len;
+
+	if (tag != HTT_PPDU_STATS_TAG_TX_MGMTCTRL_PAYLOAD)
+		return 0;
+
+	if (len < sizeof(*payload))
+		goto err_len;
+
+	frame_len = le32_get_bits(payload->info,
+				  HTT_PPDU_STATS_TX_MGMTCTRL_PAYLOAD_INFO_FRAME_LEN);
+	hdr = (const struct ieee80211_hdr *)payload->frame;
+	if (frame_len > len - sizeof(*payload) ||
+	    frame_len < sizeof(hdr->frame_control) ||
+	    frame_len < ieee80211_hdrlen(hdr->frame_control))
+		goto err_len;
+
+	if (!ath11k_dp_mon_tx_wanted(ar, hdr->frame_control))
+		return 0;
+
+	skb = dev_alloc_skb(IEEE80211_TX_STATUS_HEADROOM + frame_len);
+	if (!skb)
+		return -ENOMEM;
+
+	skb_reserve(skb, IEEE80211_TX_STATUS_HEADROOM);
+	skb_put_data(skb, payload->frame, frame_len);
+
+	status.skb = skb;
+	status.info = IEEE80211_SKB_CB(skb);
+	status.info->status.rates[0].idx = -1;
+
+	/* The outcome is not known. Without the flag mac80211 would report a
+	 * failure.
+	 */
+	status.info->flags = IEEE80211_TX_STAT_ACK;
+
+	ieee80211_tx_status_ext(ar->hw, &status);
+
+	return 0;
+
+err_len:
+	ath11k_warn(ab, "invalid len %u for the tag 0x%x\n", len, tag);
+	return -EINVAL;
+}
+
 static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 				      struct sk_buff *skb)
 {
@@ -1581,6 +1647,10 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 	if (ath11k_debugfs_is_pktlog_lite_mode_enabled(ar))
 		trace_ath11k_htt_ppdu_stats(ar, skb->data, len);
 
+	if (test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags))
+		ath11k_dp_htt_tlv_iter(ab, msg->data, len,
+				       ath11k_dp_mon_tx_deliver, ar);
+
 	spin_lock_bh(&ar->data_lock);
 	ppdu_info = ath11k_dp_htt_get_ppdu_desc(ar, ppdu_id);
 	if (!ppdu_info) {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 13e4c117db680..8c43fe9af689c 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1033,7 +1033,7 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab)
 	return 0;
 }
 
-int ath11k_dp_tx_htt_h2t_ppdu_stats_req(struct ath11k *ar, u32 mask)
+static int ath11k_dp_tx_htt_h2t_ppdu_stats_req(struct ath11k *ar, u32 mask)
 {
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_dp *dp = &ab->dp;
@@ -1068,6 +1068,20 @@ int ath11k_dp_tx_htt_h2t_ppdu_stats_req(struct ath11k *ar, u32 mask)
 	return 0;
 }
 
+int ath11k_dp_tx_htt_ppdu_stats_update(struct ath11k *ar)
+{
+	u32 mask = HTT_PPDU_STATS_TAG_DEFAULT;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (ath11k_debugfs_is_pktlog_lite_mode_enabled(ar))
+		mask = HTT_PPDU_STATS_TAG_PKTLOG;
+	else if (test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags))
+		mask |= BIT(HTT_PPDU_STATS_TAG_TX_MGMTCTRL_PAYLOAD);
+
+	return ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar, mask);
+}
+
 int ath11k_dp_tx_htt_rx_filter_setup(struct ath11k_base *ab, u32 ring_id,
 				     int mac_id, enum hal_ring_type ring_type,
 				     int rx_buf_size,
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 332f2451da288..16691d6ce3625 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -28,7 +28,7 @@ int ath11k_dp_tx_send_reo_cmd(struct ath11k_base *ab, struct dp_rx_tid *rx_tid,
 			      void (*func)(struct ath11k_dp *, void *,
 					   enum hal_reo_cmd_status));
 
-int ath11k_dp_tx_htt_h2t_ppdu_stats_req(struct ath11k *ar, u32 mask);
+int ath11k_dp_tx_htt_ppdu_stats_update(struct ath11k *ar);
 int
 ath11k_dp_tx_htt_h2t_ext_stats_req(struct ath11k *ar, u8 type,
 				   struct htt_ext_stats_cfg_params *cfg_params,
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 22d17114d4c7e..72b4c4686c13e 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -1192,6 +1192,11 @@ static int ath11k_mac_monitor_start(struct ath11k *ar,
 		return ret;
 	}
 
+	ret = ath11k_dp_tx_htt_ppdu_stats_update(ar);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to request the frames of the firmware for the monitor: %d\n",
+			    ret);
+
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "monitor started\n");
 
 	return 0;
@@ -1222,6 +1227,11 @@ static int ath11k_mac_monitor_stop(struct ath11k *ar)
 		return ret;
 	}
 
+	ret = ath11k_dp_tx_htt_ppdu_stats_update(ar);
+	if (ret)
+		ath11k_warn(ar->ab, "failed to stop the frames of the firmware for the monitor: %d\n",
+			    ret);
+
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "monitor stopped ret %d\n", ret);
 
 	return 0;
@@ -6662,8 +6672,7 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 		goto err;
 	}
 
-	ret = ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar,
-						  HTT_PPDU_STATS_TAG_DEFAULT);
+	ret = ath11k_dp_tx_htt_ppdu_stats_update(ar);
 	if (ret) {
 		ath11k_err(ab, "failed to req ppdu stats: %d\n", ret);
 		goto err;
-- 
2.53.0


