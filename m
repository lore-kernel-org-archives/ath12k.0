Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C35606A33D
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yq6TZdOX;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GbTBlAXL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z15cRfyTH9t/DWXROPcJXDHjDDDNcs1J9XvMBp5VCyk=; b=yq6TZdOXBqnECy
	yfdqf2Ms0qAyihJtnJe/bvnDd1z9n+BjgdrtB+IJqK2TnP2z9itik4caRjaZvTDbAEMIY2YHe2MaB
	MNzQ4GhQMPBtMFbjvBpJRSeIynroJokHoA6ZGXIOqIHt9v1GKMcUT+WEIFa0G4B4I0dTwvKP2L8sD
	KvTgRDzJP8yslQbBcce85VHtwT2lPCQg+u0aM33xjOBsWvo9TAAo41VtQKeuRP8tUaSsJA0YDcQTm
	CgWohp3qtba1ctqeV4z9xHeIUkULtxjDKgSMog4BcF3VeauI+9otrQfbn3cJE6zwQDihaieSxCPo9
	chbYkRQzHgGYANgJmDoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLf-00000003lUs-0PgM;
	Sun, 06 Dec 2026 16:44:27 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLZ-00000003lL8-4BZN
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:24 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so2491810a12.0
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575460; x=1797180260; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z15cRfyTH9t/DWXROPcJXDHjDDDNcs1J9XvMBp5VCyk=;
        b=GbTBlAXLWPkRkngRUi3x+zT81dcYR/dOADqHukjBLzYuhNHcqTlGKj7O/KgSS0uWgP
         tegymPMFzSs2xUVGrdIGDms2IWPuUCWCzXsF0WRf25ygTjdSmRYh3haIj2gjOHBfhscm
         xB+Svq28VFBpleI/HeJtNXpePh83b+HaTmg62Vdj7FjYlisKcVw2csObCvJPVCS3e8lR
         BS2QPWQOILjy2aDWAp2kQ+XN+2OaEC56G5cx6Etr+aLVPQpLntoCroEwbqr+UuRN+l4O
         jVe+RvnOY0VC1hPuN75Vm2BY63s7Cn8iPPkEOPcnzSzGf879h3rwO0HLYUtUrsDwQFRX
         VurA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575460; x=1797180260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z15cRfyTH9t/DWXROPcJXDHjDDDNcs1J9XvMBp5VCyk=;
        b=Q/i5do4f2actgaTi6FueWqGSoRI1ff9nogbAogiLCwm8HoN/Xh4GdjJXdww/gVNv3+
         np3hsXh8BBPqeAU7mQLUDyiYe487qO0IdrgFA3KAKWJwjcutI8ubjdROoegzu505wH7X
         2eclzE4ErJDQjKMqD49G0LibheW2LFZhLn5ZJIpteUaEARW9H6pUUfeWVjYZ1UnQ0spY
         9TRlsU8J9NL1CM8ZoENXF2EedgZxUs4TyFKzDIZw5tX1BoO9sscNTMNbLrMWTznDjVSk
         mBsPQMSp63VuaWfR5sva1mNeYr0lXR0ZAf7V79RrKx/sWZg5Qlczsb3z/gJo+WFlNkKb
         x6Eg==
X-Forwarded-Encrypted: i=1; AL+hErHdQr2B4vLZroaVxnizreBgPCo9d6xSMCZQYASedUbTDQdA6rHC0UiLdxFjzNIt7BMOKOHSqsg=@lists.infradead.org
X-Gm-Message-State: AB4q+uFQs6kx1/QOx+mHkBgDPyEtwQzv/bivoqL0WbfejvH5nJOEkZIS
	FEcqEDrGBVeD9uWlxvCrEDQC9uYW3zEySHCqdkuJjNdGETQ/t65J7N8w4hyd6ZuEZw==
X-Gm-Gg: AZFdTZdwDC0m1zmJR61ekkPSJHwa9Wi1F7SgzczzTupkaoFwoKvXNAicEUldHuxzUBk
	f8BDnAr2s65ZIKaRNRUTzm+jUa7wKlKYvgFkufDDHnZKwgSKSlP53erS1SRDUwx+ANjv/Xwjuox
	pLvLHmLsUJ+T9O4GJkYLLiTOrn3UvGCSTHslT+oY93IhR9FO3Xt9MWVR+5+HMdHlGoDMPkprjnm
	Mhh/rQPZjwj97qhvRcQRADb+8kdcKthlFaldXDRBERJSXIlI/Ls61V4BFuxXhs/Kt3IdMO+1NNp
	coyDePvmSJ7Av+r9y/WmkmX2UldQBa8vyWW05PT0hYA6xxgTR3iUGVgkM7q7jUJKWXlUcKgHvmE
	vd8oCc0/z0fCK3OGCx681nZjsdIKSbQnmTVI4XctEWaX752X+2dLNpNdC7FHgWix9DlHvgL2Zx4
	z0DYTwbr3FnqQc0aumAw64cs83QfsbIZQLsNkolc6r9h/Xiz7tne2dEjjYNW0BBIO3tQpzmIFRf
	VxH5reozdOeHVFgip3IcPydVxwQe1S6UtnNQINzX2nszHaz22FVOee2TgeDFKN3jJ6XPlNL9mKb
	xNXS3QLowEPcobsy6EhoCcIi+zC1hoa/K+L7/UrGZF/DVSWE8/lu1bky7xWNbGllKjo3Rr7Y8ht
	raYKvRYV61fsf3KKB1/D8dMhq58ZgY8jifKl4BJA9oNMj/ZrlU2TniXCkUQ+yclwhu7wtXiWw2m
	zFKS0Bh2OCKBpYTcXh5iHCQLWjE13+CSfu7SF7oCk6jUcwphnkCvjQmjtxebe09xFfUfAXFBsn3
	RSXm5/jGKccMTu6/ELEjEg9S7vta7UBNlSpmi4POrQcGhMuksDOKbGzLFN7JjGf8w+H6sLvhPCg
	1y7bdeKIkqIGyvgiCV3vQ/3VVaJ2Rx7UwtpPflhZmj8=
X-Received: by 2002:a05:6402:4517:b0:6b1:da03:d01d with SMTP id 4fb4d7f45d1cf-6bcc1d20301mr4894233a12.34.1796575459393;
        Sun, 06 Dec 2026 08:44:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:18 -0800 (PST)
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
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 03/14] wifi: ath11k: drop decapped frames with a source other than the station
Date: Sun,  6 Dec 2026 17:44:01 +0100
Message-ID: <20261206164412.2654357-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_084422_166816_9CC14E3A 
X-CRM114-Status: GOOD (  18.09  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With Ethernet decap (frame_mode=2), ath11k hands mac80211 the Ethernet
source address of a decapped MSDU without comparing it with the address
of the station that sent it. ieee80211_rx_8023() delivers the frame
under that source, and for EAPOL and decrypted group frames
ath11k_dp_rx_h_undecap_eth() writes it into the 802.11 header it
rebuilds. mac80211 compares the source with the station only for the
A-MSDU subframes it deaggregates itself (check_sa in
__ieee80211_rx_h_amsdu()).

On IPQ8074 hw2.0 with firmware WLAN.HK.2.12-01460, the firmware passes
the fourth address of a 4-address data frame through as the Ethernet
source, also from a station the AP has not set up for 4-address use. A
station associated to the AP can therefore turn on 4-address mode on
its own side and send frames under any source address, and a bridge on
the AP learns that address on the Wi-Fi port. An ath10k station sent
200 broadcasts with a forged source this way, and all 200 reached the
AP's bridge.

On an AP vdev, drop an Ethernet II frame from a peer that does not use
four addresses when its source is not the peer's address. Frames of a
4-address station keep their path, as do frames on a station vdev,
whose sources are the hosts behind the access point.
ath11k_dp_rx_h_mpdu() looks the peer up under base_lock already; it now
returns an error for such a frame and both callers free it. ath12k
already hands such 4-address frames to mac80211 as 802.11 frames
(ath12k_dp_rx_h_undecap()), and mac80211 drops them on an AP interface.

Found by an LLM review (Claude) of the code; the trigger above was
then reproduced on hardware.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 58 ++++++++++++++++++++++---
 1 file changed, 51 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index a2c359cc8e927..516856c531a98 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2291,13 +2291,47 @@ ath11k_dp_rx_h_find_peer(struct ath11k_base *ab, struct sk_buff *msdu)
 	return peer;
 }
 
-static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
-				struct sk_buff *msdu,
-				struct hal_rx_desc *rx_desc,
-				struct ieee80211_rx_status *rx_status)
+/*
+ * With Ethernet decap the hardware takes the source address from the frame,
+ * for a four-address frame from address 4, which a station can send although
+ * the access point did not set it up for four addresses, and mac80211's 802.3
+ * path and ath11k_dp_rx_h_undecap_eth() take it as the address of the station.
+ * An access point takes no other source from a station that does not use four
+ * addresses.
+ */
+static bool ath11k_dp_rx_h_eth_sa_valid(struct ath11k_base *ab,
+					struct ath11k_peer *peer,
+					struct hal_rx_desc *rx_desc,
+					struct sk_buff *msdu)
+{
+	struct ath11k_sta *arsta;
+	struct ethhdr *eth;
+
+	lockdep_assert_held(&ab->base_lock);
+
+	if (ath11k_dp_rx_h_msdu_start_decap_type(ab, rx_desc) !=
+	    DP_RX_DECAP_TYPE_ETHERNET2_DIX || !peer->sta)
+		return true;
+
+	arsta = ath11k_sta_to_arsta(peer->sta);
+	if (arsta->arvif->vdev_type != WMI_VDEV_TYPE_AP || arsta->use_4addr_set)
+		return true;
+
+	if (msdu->len < ETH_HLEN)
+		return false;
+
+	eth = (struct ethhdr *)msdu->data;
+	return ether_addr_equal(eth->h_source, peer->addr);
+}
+
+static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
+			       struct sk_buff *msdu,
+			       struct hal_rx_desc *rx_desc,
+			       struct ieee80211_rx_status *rx_status)
 {
 	bool  fill_crypto_hdr;
 	enum hal_encrypt_type enctype;
+	bool sa_valid = true;
 	bool is_decrypted = false;
 	struct ath11k_skb_rxcb *rxcb;
 	struct ieee80211_hdr *hdr;
@@ -2322,11 +2356,16 @@ static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			enctype = peer->sec_type_grp;
 		else
 			enctype = peer->sec_type;
+		sa_valid = ath11k_dp_rx_h_eth_sa_valid(ar->ab, peer, rx_desc,
+						       msdu);
 	} else {
 		enctype = ath11k_dp_rx_h_mpdu_start_enctype(ar->ab, rx_desc);
 	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
+	if (!sa_valid)
+		return -EINVAL;
+
 	rx_attention = ath11k_dp_rx_get_attention(ar->ab, rx_desc);
 	err_bitmap = ath11k_dp_rx_h_attn_mpdu_err(rx_attention);
 	if (enctype != HAL_ENCRYPT_TYPE_OPEN && !err_bitmap)
@@ -2360,13 +2399,15 @@ static void ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			       enctype, rx_status, is_decrypted);
 
 	if (!is_decrypted || fill_crypto_hdr)
-		return;
+		return 0;
 
 	if (ath11k_dp_rx_h_msdu_start_decap_type(ar->ab, rx_desc) !=
 	    DP_RX_DECAP_TYPE_ETHERNET2_DIX) {
 		hdr = (void *)msdu->data;
 		hdr->frame_control &= ~__cpu_to_le16(IEEE80211_FCTL_PROTECTED);
 	}
+
+	return 0;
 }
 
 static void ath11k_dp_rx_h_rate(struct ath11k *ar, struct hal_rx_desc *rx_desc,
@@ -2664,7 +2705,9 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 	}
 
 	ath11k_dp_rx_h_ppdu(ar, rx_desc, rx_status);
-	ath11k_dp_rx_h_mpdu(ar, msdu, rx_desc, rx_status);
+	ret = ath11k_dp_rx_h_mpdu(ar, msdu, rx_desc, rx_status);
+	if (ret)
+		goto free_out;
 
 	rx_status->flag |= RX_FLAG_SKIP_MONITOR | RX_FLAG_DUP_VALIDATED;
 
@@ -4056,7 +4099,8 @@ static int ath11k_dp_rx_h_null_q_desc(struct ath11k *ar, struct sk_buff *msdu,
 
 	ath11k_dp_rx_h_ppdu(ar, desc, status);
 
-	ath11k_dp_rx_h_mpdu(ar, msdu, desc, status);
+	if (ath11k_dp_rx_h_mpdu(ar, msdu, desc, status))
+		return -EINVAL;
 
 	rxcb->tid = ath11k_dp_rx_h_mpdu_start_tid(ar->ab, desc);
 
-- 
2.53.0


