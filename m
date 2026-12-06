Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D758860A2601
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kQsHhEgz;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=MRLRS/br
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XfU8dFic2DJ9EnNcg8hzqIEtVU2BeGmroElxin3iNiA=; b=kQsHhEgzxOL9Xk
	9MF5n5GInCirOL5S7s+dt+cnffn+rIU84bvWSh6tFJkQdaik4PXDxNI2AkkgsAVxrQaX6Q2jiK2wB
	hfym03I/AJr2MrydR7/NDEeRWUmIjZ7ZFkmHTYphYAoFwNEYRdXqnNdGQXA5f0IhJOOI5ipKwDiJF
	4ftnOFmdbJQXAoPG56eJmN4Y/g27EvXaxYe4PBTPbs1Afhn8qflWO9hriUTNlv/Kh5CEfHTkcojfi
	IR3Xn55G2VHJQFqXP172Wc9vHYN/zbfy5gbztqB7iS3ldaHzv7MZxqvbRzalEbHvPtpcg0JHZXrqp
	+NujQO46dXyqS60O/+aA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLw-00000003mEj-1Z3i;
	Sun, 06 Dec 2026 16:44:44 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLn-00000003lmQ-0Fwa
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:38 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2780697a12.3
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575473; x=1797180273; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfU8dFic2DJ9EnNcg8hzqIEtVU2BeGmroElxin3iNiA=;
        b=MRLRS/brI8j1DaoIKIE77Z/jSEy391ukhrY2RgCpIbMRjLhewY+Ixk2ZqQX148Vs1/
         PL2ZVhc6KZJJORybkTgXe5xwU5PEbxC6KMwOKw5IeB6iRVYYF2qQRde7nn3WQIkRP5Bb
         gs5HmzlMACbt4saaduAJXl5aXeFLV59qOpWu5nayAkmqSytYfBZ/be534j3YyXMsDlpv
         aSyAv2zgqIynIjIBTwUJlPSomiMOGQlSLpnwT9lDrM3KNWOb0FI8buRQGnVMxPgMTFj1
         gyAe/6GHHeYNfaMVand8wiT/QOWXZUM/wgZNz2q1R5dG8+kEodJvJVAnlVfGInu0OcQR
         lZ3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575473; x=1797180273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfU8dFic2DJ9EnNcg8hzqIEtVU2BeGmroElxin3iNiA=;
        b=HJrf1HqPhHk0LzgE/kzbPnk9pXEW9feBLaHu9NlcwcoLaq2wnpLWl9x8QU06Uc2Z20
         R4YFpsIFM5B3ecR1kWNq1JboK+UbDnWg04F5jDl99tkqnlfizDvnbpRK3Jt/BQeIvxFR
         E6CsISB86FGHJw8/wuiiisDVUyS9Yujb6xMJ/uT4RKzYTXB7m8bgcUn5jP6bywr3yikU
         RS5U6Q3o4d0jT3d/SS1XBWM6syvkm5ADYsjOXKwzqyKXuUT+KterYfkRXaGQCXzTroDd
         VpvlbTdEdLSyMMZXG47Yor/8unbywGt0ttXn1sgucBy5Vaptc9cNxp7IMNs5SLsCiqFu
         LIxA==
X-Forwarded-Encrypted: i=1; AL+hErHeGT0wXnkeHEXBVnihCvcaA30ugbbOJ/n7xZMvdWVzb/YxKLispZJUSfNPyE08VoJRsS9yels=@lists.infradead.org
X-Gm-Message-State: AB4q+uEsY5HuQqV0wDt2B39NAgBrSqh+mHFCJfYjWJ0Vzgy/08gOox2k
	mtMiIaYjHPRSA2PYdM7M2JgQnT+l9df8NoXVcUb8NVkZZPh7lun96CFLJHJEyO4t/A==
X-Gm-Gg: AZFdTZcdemzNuU6cJrOnY+dIqSKJpHRGUFach0vPexHRG5F3gBTdulKSmz5pMFxqzhk
	sU9Xrk/A9KGEO+x0pS6VyF+cUb8wKdgQ4dKM2LxUDOLOzisysozzb17hTi3RyQWxzVQjYmKD/mm
	ADrwK198NZpvuWv5dfZfTnsNJrH+qOmhVKNN59Yz2CLl9mtZaNqQeCG3Z2uNcjlQ+vWYybOJbQT
	7hWEywQ8sd4ip8dpFe7qOI+E2OfiRkFL0ojj78sWRxBHCtuLqUxQRt88n43uSpLj3LgEnVB4dQ+
	9Sem3pmdqXxGbUXS3jXdPM81WbMvHRUmf5b0UmvxaliI+b2qhAJjGq0SLTFZ5xLEYRm2cpnDRMC
	ssG38kTy9bG80kib7GkMKmuRasCL5YEVY7zCMnfL791stBUHlHc2qFeLsFlSnZvZIH5RhnO4S6+
	RF87GdHax1lZVFIiAu/nLCIPyVwUUaGkQ4yNas+2AfM7jSTG3UArDHecW4neN0lcM6FHtjyeVNz
	RgRsVaS5QCkB1hjBZXaFZTrsAN3agVaPR/Di922BM3ahG2mrL5k1nWggnWYR3ihhh4tIw5obBOq
	16MGsAxalXTJdNkhm07F9BXmCjki+Z1nONfwpYmsks9kkoPuxryhkjIZzCQZPXApp9CJP0bGRXt
	RK31R3Co3TgK7W+HNA/WR2m0tSwVe3oo29w30zPdVhZbGuSBXkwCHtyTl8TK95yB1DmzjCxjd7r
	D1/HKzkDzUPeBMYCXuDiZKqxum1wGep10R2kgxehIDUHpr6eALFriqQAo3/repFs6IOvcgIE6kT
	ZrOVr4ZRHI73LyLeXclg4AEWGyAK/Uzv7xrHUi6/9dJNBWizoPZXJVtIAZ2DSakIj9kY7mc4NCR
	GAfsZ3ZnW4RZ/i4irKYxMw836Y8oxdpG3SQJDd82vAA=
X-Received: by 2002:a05:6402:234b:b0:6bc:df72:a575 with SMTP id 4fb4d7f45d1cf-6bcdf72b008mr2337438a12.12.1796575472934;
        Sun, 06 Dec 2026 08:44:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:32 -0800 (PST)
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
Subject: [PATCH ath-next v4 12/14] wifi: ath11k: copy the peer address for the RX debug message
Date: Sun,  6 Dec 2026 17:44:10 +0100
Message-ID: <20261206164412.2654357-13-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_084435_253790_09CC3CFE 
X-CRM114-Status: GOOD (  11.06  )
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

ath11k_dp_rx_deliver_msdu() looks up the peer of a frame under
base_lock, drops the lock and then prints peer->addr with ath11k_dbg().
ath11k_peer_unmap_event() frees the peer under base_lock, so on a peer
unmap at the same time the message reads freed memory. That takes
CONFIG_ATH11K_DEBUG and the DATA debug mask or the ath11k_log_dbg
tracepoint.

Copy the address while the lock is held, in builds that can print it.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index bf10f94d17f97..a593b52cf8643 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2568,6 +2568,8 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 	struct ieee80211_sta *pubsta = NULL;
 	struct ath11k_peer *peer;
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	u8 peer_addr[ETH_ALEN];
+	const u8 *addr = NULL;
 	u8 decap = DP_RX_DECAP_TYPE_RAW;
 	bool is_mcbc = rxcb->is_mcbc;
 	bool is_eapol = rxcb->is_eapol;
@@ -2585,15 +2587,21 @@ static void ath11k_dp_rx_deliver_msdu(struct ath11k *ar, struct napi_struct *nap
 
 	spin_lock_bh(&ar->ab->base_lock);
 	peer = ath11k_dp_rx_h_find_peer(ar->ab, msdu);
-	if (peer && peer->sta)
+	if (peer) {
 		pubsta = peer->sta;
+		/* the peer may be freed once base_lock is dropped */
+		if (IS_ENABLED(CONFIG_ATH11K_DEBUG)) {
+			memcpy(peer_addr, peer->addr, ETH_ALEN);
+			addr = peer_addr;
+		}
+	}
 	spin_unlock_bh(&ar->ab->base_lock);
 
 	ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 		   "rx skb %p len %u peer %pM %d %s sn %u %s%s%s%s%s%s%s %srate_idx %u vht_nss %u freq %u band %u flag 0x%x fcs-err %i mic-err %i amsdu-more %i\n",
 		   msdu,
 		   msdu->len,
-		   peer ? peer->addr : NULL,
+		   addr,
 		   rxcb->tid,
 		   is_mcbc ? "mcast" : "ucast",
 		   rxcb->seq_no,
-- 
2.53.0


