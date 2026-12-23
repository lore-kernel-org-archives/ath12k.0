Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB8F606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 03:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZGM4bQqm;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JAFW0vEV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JZ0wt3xYWT/WBKP1oQxQ/VBjdbsIk2c5/wao1QaKCXw=; b=ZGM4bQqms9+WWT
	zkK7VkIa/thoRwBBbZDHn7wROjH5kkbyfdaHOZDUpu93exjpyb1E/IfeEt/pNl+nP0tarExZkM4iV
	qoyPifcXT4mMyG7BKr7jl6FJPabfKKeR97NQkcHLGOzElfh43t657Lp0iz5Xzfg4AOhjrxKzn8g1S
	xXSvTJErMEb3E6PlsrH3vrvu5Iw392GuIsSHZGRjoodLs5lTT0T/c4GGKRHlEVhVISfd+MiYxJLsN
	BNlKLpyOVCR+eXSXYYfZkThzXIgwGqgDg1HHaWC5DBv8WZdevyGAQPFiOkoxOPkwN04unN7juntiI
	18ecqF2HcE4sLSFYDvVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgChj-0000000C2kT-2S3q;
	Wed, 23 Dec 2026 03:07:51 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCha-0000000C2en-0x2h
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 03:07:49 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c5552e47aa3so197634666b.3
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 19:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797995260; x=1798600060; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZ0wt3xYWT/WBKP1oQxQ/VBjdbsIk2c5/wao1QaKCXw=;
        b=JAFW0vEVtDKJd0kdmWEfqqcTB0QMacapB/72Yh0KgUuA7v5TzGhj3EepHgsauGbofG
         oUUkXxJurzUS+9Sxx3PK727ny08zcYR9mZIbjyMJMzLQCblRG1tZNatwMEeWKcKNOfmN
         e3Paaw/96HLogJmLSztsFtSFZndvIpcqgRixRwNXRpHX9Ir1TpBmil2i0zrzk6liIQr7
         Xve9OlRvonRSnYxgF2jAC0TWubYPGdfVz+mzbJtvKBTh+BBitJmWz22DNz3KcbdPs4KZ
         A509/EvBd3PCjmzRnMYF4ouidDoSNCtEQClSdywIPPCYEhd9a8dy0W3Q0DchyWoodUfZ
         zERQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797995260; x=1798600060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JZ0wt3xYWT/WBKP1oQxQ/VBjdbsIk2c5/wao1QaKCXw=;
        b=yPRq5HxHktAxfmttdshou6sqVSe+MCaCIgx94pukmIniGSbtaVc23nyIcMgG09aR+A
         rjsWdQYYqB1Noo5M1FDaiECiH0I8CNX83OhO0WcqEXPNcCoj/3qecdsVrtgik8EH/myn
         8HKoNPjDPgkl7H+LomFJwoRFGkOKzvJCKcnu24jknrrgeaH/GbEFRwNwlq9y4V5SRJqT
         q+FlXWXY4oUlRpIpnpNq/9YJCIDuNm0/p/W6C4Q9G+r5Lb4Curzh49hXDCv1un9r3CZ0
         5vC81EaLloj9qPXD2bBUh4w7PW6ilZyYWOecslQLYg8/GDTQATpdHXQ18FzVcZhRCC4t
         zrVA==
X-Forwarded-Encrypted: i=1; AL+hErGOoRWXGaNg6aIxQRJD4gWsKfosh6MfcfpUOuCVaprP3dxN3r+8vrJVT5M7kZdvxjHRqPXq1Qo=@lists.infradead.org
X-Gm-Message-State: AB4q+uEB8MN9YIOvdhUklI5sWzEeRJCSKzbt4ryvQWr66OC/qK0Ys/KT
	vvRy/FbqnUfoNcGlXpZ4EKZ3wjJslbg74YqHe8UClxzQ4Zc1QO5Du5H4IaB5muujOg==
X-Gm-Gg: AZFdTZeWzVs26iu+1D4dveZ+on+DVsHbjQK5/u/VaT0bPcclSQdUNKNIOEHukWyOhEx
	zsz8yP+aTXaRg7PyXYTzVqNPQCFhetcpcD8VOoeApSpHak/n1G1oeCzKE0VeKlyMQUTvQm+Lrab
	O31QN5OYjN5Z+eQf7Ek/4Em4X5RyF1lqgV++DD+Cvw36dhH7fc4x+QUnHtTN2PW6sIr4LXA1xde
	XI1BusgNJzDdz3gXiIEjZuMp7gUbl+/mIbYRqUo1+X/8Wm6ztDYjYGOnM7ojg9XwIfe4iK5MqxO
	/L/c8AvdiGnm/8JpI34HiCNiuf1Y5VA7/RMrinE600KlQfgIqmJ43H3pYE1N7J4r+mMoE7VzMwg
	r7iho2s8juB35JOelYZ+w/XWfoHX4+LjZymWFT8/YAzQlZbBGRfcMtiiGI5Yq2d3atER9YX/drp
	2tTn4cq4pGXRWE0Ajp8TzOM+DLtMzuPWO+BPnf2CLgRYp8LaHfOrzpW8lxjg+sfOnFipPPvKY6u
	9Eez5iueXa4SUKQ2ncieeW2PYB+gk/r+6xdH5Jlu8U/9vkcWRw9B+AH92k+vdy3BO1S4ytPspIE
	AHXfHTBwzgYxbazBa9YQNquJfIm9m5WrgIsxKlIkgAk4n0yAAB5BglBXArlPYO0AZUZ09XDQaDb
	AIA6Gbrs62GmcMqsZS+jnY6LNp/y41hNvFe75ktaziyHnuUxDyATa13DGnC+1PkHFx9W2J87p0Z
	lAnVFKwjzADE6Ll5rd74h9xugKLIOnC36mHF1B+TlN2fQ6dbirfom1gcjA2K3YPRo2qU83nTyDh
	5Hoi+FFW2P5QhTEzpTV9LgXDyvsNYfqoBQUVpUIAf5Y7Td6nYTH67tteDvFl9h74Dx5DULE2xCX
	VJXkAqhF8dWY9Fy4zGMHGlSdbP4IxbiWpQ==
X-Received: by 2002:a17:907:a089:b0:c52:50e2:2028 with SMTP id a640c23a62f3a-c59ea946bb6mr282704866b.44.1797994877155;
        Tue, 22 Dec 2026 19:01:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:16 -0800 (PST)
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
Subject: [PATCH ath-next v5 11/15] wifi: ath11k: free the rest of an MSDU whose length ends early
Date: Wed, 23 Dec 2026 04:00:45 +0100
Message-ID: <415521edae1cc18bb0a938996fab670d8a1858ba.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190742_304409_36D1B76C 
X-CRM114-Status: GOOD (  17.58  )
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

ath11k_dp_rx_msdu_coalesce() takes the next buffer off the list before it
tests the remaining length. When the length is used up but the continuation
bit is still set, it takes one more buffer and leaks it, and the buffers
behind that one are handled as MSDUs of their own. The early return for an
MSDU that fits the first buffer leaves the buffers behind it on the list
too.

Test the length first. When length and continuation bit disagree, free the
buffers up to the last one of the MSDU and drop it, as the
pskb_expand_head() failure path does.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 40 ++++++++++++++++---------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 7036e37c1090a..7188aad8d958b 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1755,6 +1755,19 @@ void ath11k_dp_htt_htc_t2h_msg_handler(struct ath11k_base *ab,
 	dev_kfree_skb_any(skb);
 }
 
+static void ath11k_dp_rx_free_msdu_bufs(struct sk_buff_head *msdu_list)
+{
+	struct sk_buff *skb;
+
+	while ((skb = __skb_dequeue(msdu_list)) != NULL) {
+		bool is_continuation = ATH11K_SKB_RXCB(skb)->is_continuation;
+
+		dev_kfree_skb_any(skb);
+		if (!is_continuation)
+			break;
+	}
+}
+
 static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 				      struct sk_buff_head *msdu_list,
 				      struct sk_buff *first, struct sk_buff *last,
@@ -1766,7 +1779,7 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	int buf_first_hdr_len, buf_first_len;
 	struct hal_rx_desc *ldesc;
 	int space_extra, rem_len, buf_len;
-	bool is_continuation;
+	bool is_continuation = true;
 	u32 hal_rx_desc_sz = ar->ab->hw_params.hal_desc_sz;
 
 	/* As the msdu is spread across multiple rx buffers,
@@ -1777,9 +1790,8 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	buf_first_len = DP_RX_BUFFER_SIZE - buf_first_hdr_len;
 
 	if (WARN_ON_ONCE(msdu_len <= buf_first_len)) {
-		skb_put(first, buf_first_hdr_len + msdu_len);
-		skb_pull(first, buf_first_hdr_len);
-		return 0;
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
+		return -EINVAL;
 	}
 
 	ldesc = (struct hal_rx_desc *)last->data;
@@ -1801,20 +1813,12 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	space_extra = msdu_len - (buf_first_len + skb_tailroom(first));
 	if (space_extra > 0 &&
 	    (pskb_expand_head(first, 0, space_extra, GFP_ATOMIC) < 0)) {
-		/* Free up all buffers of the MSDU */
-		while ((skb = __skb_dequeue(msdu_list)) != NULL) {
-			rxcb = ATH11K_SKB_RXCB(skb);
-			if (!rxcb->is_continuation) {
-				dev_kfree_skb_any(skb);
-				break;
-			}
-			dev_kfree_skb_any(skb);
-		}
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
 		return -ENOMEM;
 	}
 
 	rem_len = msdu_len - buf_first_len;
-	while ((skb = __skb_dequeue(msdu_list)) != NULL && rem_len > 0) {
+	while (rem_len > 0 && (skb = __skb_dequeue(msdu_list)) != NULL) {
 		rxcb = ATH11K_SKB_RXCB(skb);
 		is_continuation = rxcb->is_continuation;
 		if (is_continuation)
@@ -1839,6 +1843,14 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 			break;
 	}
 
+	/* The MSDU length ended before the buffer that ends the MSDU, or
+	 * the list before the MSDU length.
+	 */
+	if (unlikely(is_continuation)) {
+		ath11k_dp_rx_free_msdu_bufs(msdu_list);
+		return -EINVAL;
+	}
+
 	return 0;
 }
 
-- 
2.53.0


