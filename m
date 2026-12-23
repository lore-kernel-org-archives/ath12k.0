Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F099606A6A0
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P2ZZarXd;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pILGYSOT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=; b=P2ZZarXdVNiYhe
	O2YYICxfEZEJWyqSOCs8DbouVEKXfWcviOeuzCpg03Qj6ZnPsM661xRM3ydZA5P/y///DRQ/3VdIL
	XYfV5VQHsSTDCeTzJ6sgM49Xg6hBU0wAzoxoiWipUlpKNCRR4IQlRvMsyWPl+V7IQ2u4IVi2Lc69c
	RgHjI8fkssRfLR+fYMUL/24Y5Ck0iCBn6SnXyObWaVrpkOJGrB3zhLqBErGi8+dKhS5wOnxLZ/apf
	FdV5Fd8fLGVfMuKQ8a8dQJcsdIgVy+7quW2NWHs4/JoA2ianfsfordQzk+ygXQB8yMhCnKcky8chp
	jRH82G9alyaY34Pz5wgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLMM-0000000DBA7-1jT3;
	Wed, 23 Dec 2026 12:22:22 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM7-0000000DAJX-49YQ
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:22:19 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c566cf8359cso297100466b.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028526; x=1798633326; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=pILGYSOTsdanxyZ7kLTgonJhlcP1X2o5SLUHOVJF34/GuyaHBtX6pxRIKda/3v2XOm
         8Y9ZOkpUIG2kO8KN/ejwqVz4HkXQ1NWU4xpSLhNF1O0uL2+YNFNL7pQU06JhHQ1wjGvM
         9/XvLHcT0+UA+JnsIskEnh0wsFGDdy9sjwLb29IqgKDWv0qpbghCD33v0wmfMbfMFxa2
         ognjTMPXKPfcC4mywyy00UgnyI/ZGYzoLZgEWlU96OFuDqtcTfvEyurkNsVPCktbf9ZT
         V3KPtTOz3mu4we4SulFxoTZmmz7IbvUU8f0NreZpsNSCIaxgxQW8PVav2F23Nvxdxh+m
         sVDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028526; x=1798633326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=UUt9dZRwpVn7NOcVzNKcNVzA6MDHvM88d4B8P3rUHOU2T2LGH0xMy6ruCAgt8uBp27
         h1YVvbv/4WLd9JvgBSuNjRq9w815YS/iOKlqfjoC0deaeLVdluc6fc5crq/dvOZl8795
         SEiCnqx0hmJEXYn4TkMnjFfbGXZ4xdh1G+han+Jqc/fpFhZdqJG0jd/xnzwyTqRNcVRV
         b/gqKCyAjTL+zCQNR2K91v1/p3xgdV1a+nGAapS0Mf6GX6QPhk6WJT3GMgF2i9TR1B2T
         78kP1+fYyHYstKND+jqhjF8fkiWVklT9kFaaRpBivaNftbsajqy5sA1zjptU1NN6ORdp
         sCmw==
X-Forwarded-Encrypted: i=1; AL+hErFlS52eCAxofLZi/g0m+llc0eujLmmzDN0Zv6ZlV2xpeERIMjAUjWIBBoF5UnFw5GoTVBiDRaM=@lists.infradead.org
X-Gm-Message-State: AB4q+uHETaw+avxMch3LoFM0rj/xJnSYJ7id5hqZrcRfw3JGr7zECfaD
	2zOwfrm5yJOGjm1+EtWPS4ftH48BoQ1qE6h32Q2dsQtZJblkd0tErxz984uJ9k+aTw==
X-Gm-Gg: AZFdTZcffehrT5QRkuv5ON98HNx30C9n0DMHyUsAiAr1hPhinLZaSk83eINGhjtVif9
	yWnc3CjzwSnXjkxRvZ7H6inXGpHkSBOqIKIYsZAVhoZGpzn84ZhcarqkBbVbV+Lfnr7gdLLLbKU
	z7B7wnL5rRluLgepVGiHhwXtGkPxAnYlgvEcux7c1Dp8ozHnzstyMikFCSKHQvQDHrV+mIrYFUI
	mdCWMHsCH8dzL10GKcunQwmHxSr2u0msgU8qHP2C4Ik701gqzJO5/KvidyS/eJyPBHzuZCaQt7b
	QCTARv9u4AAT0U393NAKoRwPtp5goLV0aLGBiWbdb5fOnZ2PHNNQZDUfIeXBSQNHupzn29Wq2Es
	T4sOfZMQWX6Pe1jjn7HVXaB2xDnCnkDgHnCpE0tINydhgvOX9ua1VF00g6mpUoKFvy2h69sXu7H
	h1wAeZZfGhr2yZkw4hMpDv8bXBlGp4CE4kR29ohZDUbF1pSVzvU9lVbkp6t1Vywyv0rnPyHh8rM
	oa32xhMDhRmtXLedNh3m4ygt9tGLN2HmCpkoug3ebGypj8pT243baOkN2wSP6+Wcppupd7cr4ks
	ahJSdCmXyGzWqS+o1moM2M8VFohHkqd26/d96Hgz6HzfUUBpFw0qUn+zjMVMKto6PjtPSwkcZ1z
	V2wja3dJn2HXjRWRmXyy0hCvrKQr7SItpQzMh9EOCdsuc1zWfIrnd4S/Pa8It2sEvGrFd05RBC6
	EbAJTNNE5ry0cAbfcXyoPPCeUr85Da53U9sYE7rJ5p9MUjMap7D8QVIhEN+v5euMZ+XgBhkBjeE
	ZkgLrDAUZ3J6vZb3NepFir0eC/wX0F9XJ4FLUWWiQClzVtSCmT9XVuDg+LKTt5wsKhZ3+u/Ddy7
	llUcyJy0OUJG+3DOi5XWYt9y0UnwVykdcA==
X-Received: by 2002:a17:907:7b9d:b0:c55:fcb3:abd0 with SMTP id a640c23a62f3a-c59ea7f8d0dmr379385966b.27.1798028525944;
        Wed, 23 Dec 2026 04:22:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 09/12] wifi: ath11k: trace the whole packet log message
Date: Wed, 23 Dec 2026 13:21:49 +0100
Message-ID: <8dd298de668210e963e98745e82ca392f865e6fa.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042208_112727_0C5CAC18 
X-CRM114-Status: GOOD (  12.53  )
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

An HTT packet log message is a 4-byte HTT header and then the packet log
header with the log. ath11k_htt_pktlog() looks for the packet log header
at the start of the message. What it takes for the size of the log is
the number of missed entries, so the trace event usually has no data.
When entries were missed it has that many bytes, which can be more than
the message holds.

Trace all that follows the HTT header, as ath10k does.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs.h | 10 ----------
 drivers/net/wireless/ath/ath11k/dp_rx.c   |  6 ++++--
 2 files changed, 4 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs.h b/drivers/net/wireless/ath/ath11k/debugfs.h
index 859071938a655..d0b0b53c28ddb 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.h
+++ b/drivers/net/wireless/ath/ath11k/debugfs.h
@@ -88,16 +88,6 @@ struct debug_htt_stats_req {
 	u8 buf[];
 };
 
-struct ath_pktlog_hdr {
-	u16 flags;
-	u16 missed_cnt;
-	u16 log_type;
-	u16 size;
-	u32 timestamp;
-	u32 type_specific_data;
-	u8 payload[];
-};
-
 #define ATH11K_HTT_PEER_STATS_RESET BIT(16)
 
 #define ATH11K_HTT_STATS_BUF_SIZE (1024 * 512)
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index c361472fd40a3..d3d812408b9cf 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1616,10 +1616,12 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 static void ath11k_htt_pktlog(struct ath11k_base *ab, struct sk_buff *skb)
 {
 	struct htt_pktlog_msg *data = (struct htt_pktlog_msg *)skb->data;
-	struct ath_pktlog_hdr *hdr = (struct ath_pktlog_hdr *)data;
 	struct ath11k *ar;
 	u8 pdev_id;
 
+	if (skb->len < sizeof(*data))
+		return;
+
 	pdev_id = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PDEV_ID, data->hdr);
 
 	rcu_read_lock();
@@ -1630,7 +1632,7 @@ static void ath11k_htt_pktlog(struct ath11k_base *ab, struct sk_buff *skb)
 		goto out;
 	}
 
-	trace_ath11k_htt_pktlog(ar, data->payload, hdr->size,
+	trace_ath11k_htt_pktlog(ar, data->payload, skb->len - sizeof(*data),
 				ar->ab->pktlog_defs_checksum);
 
 out:
-- 
2.53.0


