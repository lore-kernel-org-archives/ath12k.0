Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1FD606A333
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 16:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kcXC0nZZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQSVT/Si
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hw1esCZUWJXzjka9CaM0Z4Q5Omm2qv2sdK+I5/29NIU=; b=kcXC0nZZtfQkMjL5ReCsHqhWBn
	Woo5bBDpFdo7SrztkgZroXXWEVCJBWpOWJlFYZ5tB+Sn/XkkFHHR4SGrzbT1lK/zdSgYWEDt8E5hD
	qTNKQspv24AAcM7hpy/5Og/pfBAAjf9Wn0ZIwpUkc/FB8XyvCeIlRN+YmG9JvhQnXnuuWs7L3bkCZ
	23E8QJJ/XBINsm+W8/MlGKYmu3s7Yc/lK1+KJnFxBJDXV9ZdTfmtzfhbtzQyuERYanhiHq4Z9oz6I
	iXBWCmDhxxPhZak69y/1Mdsltjy9CgRZ/PW7rBvkikDUVDB5V3LWXj6T19so7DB0kc2Ah+WCepY4R
	vW8pEidw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOvo-0000000Dmfi-2aiZ;
	Wed, 23 Dec 2026 16:11:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOvn-0000000DmfJ-0pfa
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 16:11:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C04B9416D2;
	Wed, 23 Dec 2026 16:11:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798042270;
	b=GJlsjQ9HU65wSvn9k96AkdxywOEJeH0jjlccvyfDCC12+9tal3vT04p3be9LPyMKpTI/
	 P8w6Hn8veZ/8xVewUzKUxjK3wdryurpi3JYd0UFPL8FXked3pVDJNbCn2oOMF89w7qZMe
	 xjpiffsou1868cjO+sIwmnIke3htvnWJFwQ2QEIyj4rGE/fJuZa87/ffSt/tx5EbQk8sw
	 IchbuI8EAyireXFaqZsoNxPsELCifhXnOpvP/89YdOuxjCJXXDlNuzC+4VPYnwBHKJE+K
	 XWsuqeiGoy3TLCyUt5yoe2VeNPVVyKWMcs3e0lIQVveDNlTgr6E2gnyH7Iey5s1HKsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798042270;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hw1esCZUWJXzjka9CaM0Z4Q5Omm2qv2sdK+I5/29NIU=;
	b=wHo8T6/R0ZxAmWxl4vNRDYhpkqTi+KcswRaMu2vAaa7XC22qCi7h2yR0wWmMnhKbxfEX
	 nf9L4zu9Zo3goDS+46yQRdQjpXVWJHF4VA5zNZcfurL065C9THzCBZQm/l3kxPaoqwkp6
	 l8gANdXqdlMtXsnjjEN95BG394bQfXMGVaSP3g/9sBsaV7yGMsD6PSiCVir7XEGMy3UyC
	 z4/DShOPp0z8M2kM5PrqP+a4eOiwsvpsNkQnibm7/YBt56EiI4g0URPOAITriR1WIYciE
	 IoUOMeruH14vnAfk1Jr1NgspkhW712bXYdyObZJp9zhwmCpwMRroSDECJuKyKAYdWXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8D6A1F000DB;
	Wed, 23 Dec 2026 16:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042270;
	bh=hw1esCZUWJXzjka9CaM0Z4Q5Omm2qv2sdK+I5/29NIU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HQSVT/SimUt+S8pOOynKQwWW4sO22JaWPRuu0CZbwBqPmNq7P7NeXZo+ez8iqEK6E
	 6M5XIDfLlQK0xBvzMkImU2RRrBKGY86eBHUWkd6Cqe4wM3mBvQTOCNe12wC/cH8bgy
	 Kk0FEibxBn1Pbvr2neJWStxEVcAJW3I2YEmSC6r8n8qA18ns6q1YOzG08C3c1Z1wyJ
	 jZJ5PbPkX7k0zlZCJonz11jWRG4i+jQndnpVhpiG60sihMk4Xiuv6O8d2NjkBs1kEl
	 fW1OD+paiARjLHeZ7tXO31to2xeu2cU+0uQVFF3wWVFYj/3GYBK9QrMSC7VWSLdPPR
	 lzosqpakQMSaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6019F5705C;
	Wed, 23 Dec 2026 16:11:09 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 10:11:09 -0600
Subject: [PATCH ath-next 1/2] wifi: ath12k: report unacknowledged MPDUs as
 TX retries
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-b4-ath12k-tx-retry-failed-counters-v1-1-62da6b1a6dfe@gmail.com>
References: <20261223-b4-ath12k-tx-retry-failed-counters-v1-0-62da6b1a6dfe@gmail.com>
In-Reply-To: <20261223-b4-ath12k-tx-retry-failed-counters-v1-0-62da6b1a6dfe@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Sarika Sharma <sarika.sharma@oss.qualcomm.com>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798042268; l=6723;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=t1mWjAPYxfk7Zyafuwon5KucYpB3cJCqt1ZpaOOH7Kg=;
 b=wcldecLqwWONe2uoVD6ttssKfUkEZAlkP7wRTrmD3myEb4F3bGCYu8sPNHDGO6uDlZnCSTw/l
 cYbGKpyuz/vB7UYXNT5yD+Lvano6LFn2tAJGvscYtI2+SOoEx2qHGht
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: ath12k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath12k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath12k/>
List-Post: <mailto:ath12k@lists.infradead.org>
List-Help: <mailto:ath12k-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/ath12k>,
 <mailto:ath12k-request@lists.infradead.org?subject=subscribe>
Reply-To: christophergriffin05@gmail.com
Sender: "ath12k" <ath12k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

ath12k reports mpdu_tried - mpdu_success of each PPDU, the MPDUs that
have to be sent again, as "tx failed" of a station. As "tx retries" it
reports the PPDU's long and short retry counters, which stay near zero
on a busy link. So a good link shows many failed frames and no retries.

Since commit 1635ecc61a24 ("wifi: ath12k: account TX stats only when
ACK/BA status is present") a PPDU is only counted when the firmware
gives its ACK or BA status. That stopped a PPDU from being counted
twice, but the firmware gives no such status for a PPDU that the
station did not answer, so those MPDUs are not counted at all.

Report the unacknowledged MPDUs as TX retries. Also count them when the
completion status of the PPDU is a response timeout or mismatch, which
is a final result as well. A report without a result yet is still
skipped. Leave TX failed to mac80211 for now.

On a QCN9274 AP, 12 second downloads to one station, three on each band
with each driver. The firmware's figure is mpdu_requeued in the pdev TX
stats (htt_stats type 1):

          tx retries     tx retries             firmware
          before         after                  (after)
  6 GHz   126, 101, 94   11930, 11228, 10722    11930, 11228, 10722
  5 GHz   6, 4, 2        26816, 26210, 26158    26816, 26210, 26159
  2.4 GHz 44, 39, 38     7259, 6796, 7377       7290, 6796, 7386

The firmware counts for the whole radio. On 2.4 GHz, where another
station was associated, the "after" figures are the sum of both.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: a0b963e1da5b ("wifi: ath12k: fetch tx_retry and tx_failed from htt_ppdu_stats_user_cmpltn_common_tlv")
Fixes: 1635ecc61a24 ("wifi: ath12k: account TX stats only when ACK/BA status is present")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath12k/dp_htt.c  | 39 +++++++++++++++++++++----------
 drivers/net/wireless/ath/ath12k/dp_peer.h |  3 +--
 drivers/net/wireless/ath/ath12k/mac.c     |  8 ++-----
 3 files changed, 30 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_htt.c b/drivers/net/wireless/ath/ath12k/dp_htt.c
index 25c1f915defde..aee743ad81c04 100644
--- a/drivers/net/wireless/ath/ath12k/dp_htt.c
+++ b/drivers/net/wireless/ath/ath12k/dp_htt.c
@@ -183,6 +183,32 @@ int ath12k_dp_htt_tlv_iter(struct ath12k_base *ab, const void *ptr, size_t len,
 	return 0;
 }
 
+/* Number of MPDUs in this PPDU that the station did not acknowledge */
+static u16
+ath12k_htt_ppdu_get_unacked_mpdus(const struct htt_ppdu_user_stats *usr_stats)
+{
+	const struct htt_ppdu_stats_usr_cmpltn_cmn *cmn = &usr_stats->cmpltn_cmn;
+	u16 tried, success;
+
+	if (!(usr_stats->tlv_flags & BIT(HTT_PPDU_STATS_TAG_USR_COMPLTN_COMMON)))
+		return 0;
+
+	/* The firmware can report a PPDU before its ACK or BA is known and
+	 * report it again with the result. Count it once: when the ACK or BA
+	 * status is present, or when the station did not respond.
+	 */
+	if (!(usr_stats->tlv_flags &
+	      BIT(HTT_PPDU_STATS_TAG_USR_COMPLTN_ACK_BA_STATUS)) &&
+	    cmn->status != HTT_PPDU_STATS_USER_STATUS_RESP_TIMEOUT &&
+	    cmn->status != HTT_PPDU_STATS_USER_STATUS_RESP_MISMATCH)
+		return 0;
+
+	tried = le16_to_cpu(cmn->mpdu_tried);
+	success = le16_to_cpu(cmn->mpdu_success);
+
+	return tried > success ? tried - success : 0;
+}
+
 static void
 ath12k_update_per_peer_tx_stats(struct ath12k_pdev_dp *dp_pdev,
 				struct htt_ppdu_stats *ppdu_stats, u8 user)
@@ -200,7 +226,6 @@ ath12k_update_per_peer_tx_stats(struct ath12k_pdev_dp *dp_pdev,
 	u16 tones, rate = 0, succ_pkts = 0;
 	u32 tx_duration = 0;
 	u8 tid = HTT_PPDU_STATS_NON_QOS_TID;
-	u16 tx_retry_failed = 0, tx_retry_count = 0;
 	bool is_ampdu = false, is_ofdma;
 
 	if (!(usr_stats->tlv_flags & BIT(HTT_PPDU_STATS_TAG_USR_RATE)))
@@ -218,15 +243,6 @@ ath12k_update_per_peer_tx_stats(struct ath12k_pdev_dp *dp_pdev,
 		tid = le32_get_bits(usr_stats->ack_ba.info,
 				    HTT_PPDU_STATS_ACK_BA_INFO_TID_NUM);
 
-		if (usr_stats->tlv_flags & BIT(HTT_PPDU_STATS_TAG_USR_COMPLTN_COMMON)) {
-			tx_retry_failed =
-				__le16_to_cpu(usr_stats->cmpltn_cmn.mpdu_tried) -
-				__le16_to_cpu(usr_stats->cmpltn_cmn.mpdu_success);
-			tx_retry_count =
-				HTT_USR_CMPLTN_LONG_RETRY(usr_stats->cmpltn_cmn.flags) +
-				HTT_USR_CMPLTN_SHORT_RETRY(usr_stats->cmpltn_cmn.flags);
-		}
-
 		if (common->fes_duration_us)
 			tx_duration = le32_to_cpu(common->fes_duration_us);
 	}
@@ -332,8 +348,7 @@ ath12k_update_per_peer_tx_stats(struct ath12k_pdev_dp *dp_pdev,
 		break;
 	}
 
-	peer->tx_retry_failed += tx_retry_failed;
-	peer->tx_retry_count += tx_retry_count;
+	peer->tx_retries += ath12k_htt_ppdu_get_unacked_mpdus(usr_stats);
 	peer->txrate.nss = nss;
 	peer->tx_duration += tx_duration;
 	memcpy(&peer->last_txrate, &peer->txrate, sizeof(struct rate_info));
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
index f43c3337aa374..68648304b5dae 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.h
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.h
@@ -114,8 +114,7 @@ struct ath12k_dp_link_peer {
 	u8 rssi_comb;
 	struct ewma_avg_rssi avg_rssi;
 	struct ath12k_dp_peer_stats peer_stats;
-	u32 tx_retry_failed;
-	u32 tx_retry_count;
+	u32 tx_retries;
 };
 
 void ath12k_dp_link_peer_unmap_event(struct ath12k_base *ab, u16 peer_id);
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..c8936507193da 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -14058,10 +14058,8 @@ void ath12k_mac_op_sta_statistics(struct ieee80211_hw *hw,
 		return;
 	}
 
-	sinfo->tx_retries = peer->tx_retry_count;
-	sinfo->tx_failed = peer->tx_retry_failed;
+	sinfo->tx_retries = peer->tx_retries;
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_RETRIES);
-	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_FAILED);
 
 	spin_unlock_bh(&dp->dp_lock);
 }
@@ -14133,10 +14131,8 @@ void ath12k_mac_op_link_sta_statistics(struct ieee80211_hw *hw,
 
 	link_sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL_AVG);
 
-	link_sinfo->tx_retries = peer->tx_retry_count;
-	link_sinfo->tx_failed = peer->tx_retry_failed;
+	link_sinfo->tx_retries = peer->tx_retries;
 	link_sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_RETRIES);
-	link_sinfo->filled |= BIT_ULL(NL80211_STA_INFO_TX_FAILED);
 
 	/* TODO: Use real NF instead of default one. */
 	signal = peer->rssi_comb;

-- 
2.43.0



