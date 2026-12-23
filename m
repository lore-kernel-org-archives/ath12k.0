Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA25D60A5BD2
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WyhxTA8h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=j5UHRQg3;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Wn3MggMy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6roNM74xJ0R3JfEsgdPNivJ0nihAjlFcmjj/kBaa0JE=; b=WyhxTA8hfrtMQw
	rtZolLytY8mbMXkpPO8petQW8rFkw+zL1D3t+AY7TlDigybba8icUumKg/vsM4Yw3GtRaYCdMGz9H
	ZdlwHA2vWxb1aCQuidAlLi8s/sH6OgA2WQWOb608CTvd8+aTNIzmXmmupjB3/QKx4pHqFgsyV2g12
	SM/QBmjHUwaLgWDCYx4CPTwmtHeJPF7cz+Ip1IfDTo65rnqUfakHHO+/bvIl7D2TRK8aDN18uojsx
	JHKX4eU8P4IKVXKfaFCiFh4dPX3cdNxJH3MvJYLoWRQoiHJGBmrb8zaQfY2fpboXQ6Enedj0ZCF9/
	H09ES1Ha1cQwPbxCOtXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMn-0000000DThk-11q9;
	Wed, 23 Dec 2026 13:26:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMj-0000000DTVh-48q4
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=6roNM74xJ0R3JfEsgdPNivJ0nihAjlFcmjj/kBaa0JE=; b=j5UHRQg3Aeaod848jKaBD24+Q+
	hrzPF7YzXyj4qGpyLipmYhUnj8GpxbcOAsj9+Aqnav2iu3lS4DG1vRsKSwGJeeFbHyfHhfXb5OF5Y
	i4kXWj+Dj28R3qv5Mjtzcd+CUrcT3dQxFjq0eTqDtdgJVWTtermoyA7/G99H0TCf2dYL7ZpGcUSaQ
	ntQCPi8fMV7EZwEBgz9SLlj1qbYo8VjtKvrPx05bu5HJnr8pxyfkoJudoua6F6/CGoTPpuiZ3Godm
	rU8wWoyfPnxwK1JUt3pa0ZHo/8hPJVQzQgctQhakfMH1SKdfGvFJ3vxIZ9w3bbI4tp3UhntfYmZM/
	EavfW0+A==;
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMf-0000000CHi0-4A54
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:48 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c599d98db65so246883266b.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032404; x=1798637204; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6roNM74xJ0R3JfEsgdPNivJ0nihAjlFcmjj/kBaa0JE=;
        b=Wn3MggMy/Xz80jrXivxUaJpObL6gGDekwYkxgRr+ru6RqKc4U4yf364dadcGkspDqB
         ZE/hXJr9ENw4XCs4wUvVYpDqeO5uv6h8gzkAy38v4hUUhHZsz7kvjg5QXQxKpS1mMMhS
         b899PcFPeb/UrDkBDn3HgwWll/ixQ3hhVkz2DeA1dOe3lN18UwcV35jxd5+l9tMPQ7WB
         LQsspdTo+Yjroqpr2MOfREIGmluskIHDxf1J1Xc3qBWvxrW1a5RFauNWx+EP0IQKRZWx
         ZiKPAdZHWfuZEqxWy73O50jCsk8KBKzcWYrVKqF/v5MDC21IoLTg/DDDbv9ZmXVS80N8
         /Byg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032404; x=1798637204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6roNM74xJ0R3JfEsgdPNivJ0nihAjlFcmjj/kBaa0JE=;
        b=0uYkr+nxeD+ApzMXMfpywYgX0bC45HAtl7o/NYvCatqsp1x7Rw3czPtUEa3HpNxqOm
         wZTNmh+VxXKWecYbhILbH0q8h5UsYHxgblxOhyo8sIgJZ/8rfWPBt2I6W9RNEHsP6hdQ
         vYMgLzTFkjvwLuLA4pMb9IbsRK8KO3oK7TrA1YSb9MRtY5bWF6GGI8BaqF6uZv40ErGN
         7unY5cbBnivg6j50TzLVKDpYlA/e8/5QasQVknEVincdKOUOSn5TjVnq7FedZT063jb4
         uOWu601jt2pYVliQODlQP21Qw67MqHVguHDtzdBBrAQEniW3ZbtsCd4GqmLZlO/L4+qP
         W+Ow==
X-Forwarded-Encrypted: i=1; AL+hErFcKwCZV71RTICdS75za/bhiJw+w7vrG2LYvfYqwATb0gfWNy7NK+ifCIMAmz2dLM8BjMr/PEM=@lists.infradead.org
X-Gm-Message-State: AB4q+uGuAo9CtedPbHss7ZUuO3w8Pcq74G3qnTbWFxWwFLAjW73FWtvd
	OCE0O/mtpe9mOlgEykoj2EvBlCtuSkJYvSdKy8ez2hRZ36USVbzRPg3utV9rZktlCg==
X-Gm-Gg: AZFdTZdpYNw2SnBpBVdxyowM879WTaAmawslYku8tI2soKP4v9RJGgVh5GplZm/9WaA
	DddAFHcuv226D4bigMd5VozRskX5wKILnGIPRb7u3MiR4nruuJFWsNbT349hGXlkPhCf2Dmbx7E
	d0aL0Z1k8PLJjDUhnpbSfOmhNAluo3mHz8XQPSBoFGYKe9f0NL1LxT8HhgXhf3jryXjlBQuqTmF
	IxSTOuq3eXT6GCjLPbmEO0772PGFBuQUqIBWKOXByooQlil+ViZJqspxFdmoJCG9y+Zdz0TOrp9
	tilUs1Mjkrz9/kBdbhhyxvLyxL6bugBdSTxjI1Z+bmxLwTSfDVXJgcp8Qoe0Top+gWrE6xV1jF6
	vwlDSVsQ+US3EtAFxruJhK7Wa4+L+jaKcL0VElmVXLi/oUh3fQ812af+2UZf81Yqd1Q0Nvkw0CD
	1RZiBkGRGVjpzqgX9O5vaToz+UWwOGrUU3rn9Sh9/5vhBi6GL9PJ1rrqClEYBVoSTFN7zPYxeCx
	KFCP/mpbSnxwB7Ku/A4VzFXacHQvV+CNH5sP2O5BmzGjtGpV51Mb6Wk4uwD4PMqTXCCILqaUZqc
	mTwASefHAvCVHiTkwljU6MSLiH+Ur6NaoY6WBpRQHk7rY8413KR0r2DxfZ3HtyQVTs1DpINoN0I
	OPeQBGXRNuM2x28DAb3UCZURbzD/vAHMMOOecO1sjIbpsprsgS81/ulVTfcU/wqa4x+sPV4XnTf
	95pZkJLqsjPFGcMIr3eOCrhrhYqloKes5/mQO9NdYCTdjkqVu9bSPsQ3gy82KhbLon3DBlYhmaU
	+2wehaYqqQWjdb3nfX3KLCDgNHTmaBA6YHPF5bzjVdaCcOAoJcQQbvFTd0uQ+B+slkJOhgguuPK
	X3h6XjbU6ImdLK5ObNanqDJfNDsZQDmSuA==
X-Received: by 2002:a17:907:94cd:b0:c59:9e88:5d93 with SMTP id a640c23a62f3a-c59ea961fbfmr398572266b.48.1798032404290;
        Wed, 23 Dec 2026 05:26:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:43 -0800 (PST)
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
Subject: [PATCH ath-next v2 07/14] wifi: ath11k: clear a station's peer before mac80211's grace period
Date: Wed, 23 Dec 2026 14:26:26 +0100
Message-ID: <4b32e646f1cb7c2c8b402ec456552f1ffa6e5aeb.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132646_983654_4972384C 
X-CRM114-Status: GOOD (  14.67  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RX and TX completion paths and the WMI peer power save event look up
the peer under base_lock, take peer->sta and use it after dropping the
lock, in softirq context or under rcu_read_lock(). mac80211 waits for a
grace period after it unhashes a station, but calls drv_sta_state() for
NONE -> NOTEXIST only after that, and frees the station as soon as the
call returns. ath11k deletes the peer inside that call, so a CPU that
read peer->sta just before the peer went away can still pass the station
to mac80211 after it has been freed.

Clear peer->sta under base_lock in the sta_pre_rcu_remove callback,
which mac80211 calls before that grace period. A reader that took the
station before is in a section the grace period waits for, and a reader
after finds none, which each of them handles. Look the peer up by vdev
and address: a band change takes it out of the hash tables while the
station still uses it.

The fallback in sta_state that frees a host peer entry left by a failed
delete can no longer compare peer->sta and goes by vdev and address
alone, which only one peer can have.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..87c9c596a1673 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9948,6 +9948,22 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 	return ret;
 }
 
+static void ath11k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
+					     struct ieee80211_vif *vif,
+					     struct ieee80211_sta *sta)
+{
+	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
+	struct ath11k *ar = hw->priv;
+	struct ath11k_base *ab = ar->ab;
+	struct ath11k_peer *peer;
+
+	spin_lock_bh(&ab->base_lock);
+	peer = ath11k_peer_find(ab, arvif->vdev_id, sta->addr);
+	if (peer)
+		peer->sta = NULL;
+	spin_unlock_bh(&ab->base_lock);
+}
+
 static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 				   struct ieee80211_vif *vif,
 				   struct ieee80211_sta *sta,
@@ -9993,11 +10009,10 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 		mutex_lock(&ar->ab->tbl_mtx_lock);
 		spin_lock_bh(&ar->ab->base_lock);
 		peer = ath11k_peer_find(ar->ab, arvif->vdev_id, sta->addr);
-		if (peer && peer->sta == sta) {
+		if (peer) {
 			ath11k_warn(ar->ab, "Found peer entry %pM n vdev %i after it was supposedly removed\n",
 				    vif->addr, arvif->vdev_id);
 			ath11k_peer_rhash_delete(ar->ab, peer);
-			peer->sta = NULL;
 			list_del(&peer->list);
 			kfree(peer);
 			ar->num_peers--;
@@ -10104,6 +10119,7 @@ static const struct ieee80211_ops ath11k_ops = {
 	.set_key                        = ath11k_mac_op_set_key,
 	.set_rekey_data	                = ath11k_mac_op_set_rekey_data,
 	.sta_state                      = ath11k_mac_op_sta_state,
+	.sta_pre_rcu_remove		= ath11k_mac_op_sta_pre_rcu_remove,
 	.sta_set_4addr                  = ath11k_mac_op_sta_set_4addr,
 	.sta_set_txpwr			= ath11k_mac_op_sta_set_txpwr,
 	.link_sta_rc_update		= ath11k_mac_op_sta_rc_update,
-- 
2.53.0


