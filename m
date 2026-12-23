Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10955606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eqxx/WW+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Af8aRmJE;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=N91RrDCC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=; b=Eqxx/WW+r6kaC9
	3/BleK6n57HuZXhDnwd6zmB4tn+Exg3NvvoghVoN8oxydRmBwbUsbatcCV8hfFtEFDgKPY6jCOcTC
	OPg6/8DtqFgNAQ/7uU9AF7PrvbNcmaB1tZ0Y/txwL+ZE47VUF6h0m439MLcA8E9MJ1cJGdjGO/eZ0
	00ZyHQ5jEUqEQCcbMoRZqBIE+gaQF3w+dcxSGUPySKRnz1dl0Un7bOgywlDi2FZuYMWtiVw51DjD3
	PlIsIVoTemG/Pwjr4YpdfweTRDs2zjhn5b2Xb1rpWFt+cRRvLIkQ/TQ/Sw+jiWyA0gea8JYpRkzSi
	ER2HKlA1onpQ5apAnHHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRX-0000000DEPG-1PVJ;
	Wed, 23 Dec 2026 12:27:43 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRF-0000000DDsJ-2sUb
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:27:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=; b=Af8aRmJEBpjs+hRUafkulIEOLx
	U4yc4XhVZld2EpZxlSyzPYAskq3hTV7Fizc3eNRI7n3yM0T3VR+42nQC9rQBlJMjBRHvrZEOR6wpM
	oCswPBXt5ZVxozofdMD1n8ls3fOROehV94BW0lCQQ/77VeTOMiWKWoLhKupl5A/TxpZCCh2ywdEIi
	61vG4vkdj+gTPRoS4sXzO/FnPj8al8rHeATFLtnqzZhA51jC9d0TMVF9c/CEOG8wjWduim9adqCdF
	S7N6PDuKOLtim6xeJxZxZhGMglcTD1FGOHc/iphmBCfPbexU/B+eC9iO8qyoLrfilkjZdzi+LJqE/
	DrhePeXw==;
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR8-0000000CCF8-1OB0
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:23 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c56c8410f28so363602766b.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028836; x=1798633636; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
        b=N91RrDCCZAzFWyGbAbQ5/CWxZnwyFH7kuxRAxiLmig2yRmNX3V6l3buCgQ2UIt5sFR
         3tLUsbmzKEQsvpdvmLQKxj/OLUUVPIVxjp5pOL6/mSGjR4TcveCPdDF9ki94ZBXxEv8z
         i4v4dB6s9X8+I28JufcYS9uRgcjYL5O3gRH+L96a0dMhMdW9gCcTqc/7QdmPcPtk4xIi
         vv+vA8PrO6Q2TN+Z/WwwJu10iRotOGN/hWWF+ITU0O0F4y8EEBw2W/0VzyCyY0+tFiNB
         rc6Uc3eO0E/DW7uvmu4bVgj/FL2PTAugpz9hmiD2Ccpg9JS4kRQPGDtNB8S3dYyinU2+
         baRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028836; x=1798633636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
        b=vYHjOwjatUyUkj3sFwSQyWtuJD/kmAoaUpIZYDvhHpJfjx3L7a0WomIoJY1PVHLTka
         rAN12qfnH1ryd2UHKfhwQUq9rN962Qgcoq9C+u3PCGZeKdGSjU3y8fBT2tpV1emp/Bvm
         yl8QzH/cBtyYHskG5Apq4wStBUSGpoVyG8ukD+o4W5avp9Avo30ESYBPeTvdQaI8QVNJ
         QcAW3G7EFhOHk5bh2SYWBfGAMfk31LeWBNxcH2oIGQ8hUb7kFOvJSqnv6mqOV2XJV7Sw
         7XOd56Jane8pILezk0z7U4e4m+dUD2TxVL2h3Jm0jMrNgnXG+9lqBuUOXifVk0x75lg4
         7XCw==
X-Forwarded-Encrypted: i=1; AL+hErH7cA+orABntIuSuOGyw1T85UGNYfeVJ9dYlwdbpNLdL/Mp9IZvvExkRek/JFJBswj2BsHVEQo=@lists.infradead.org
X-Gm-Message-State: AB4q+uFfoRTmTuvg0IwaxajjIUOVuZkyfj8okbrQ5OAZwIQkxlIzU8Ca
	e6ea3fNQ/NwR+NiGODm10809JxRamo34Trn1I1+ghkTD1w2KSsDOvG+5GjEKAgSLEg==
X-Gm-Gg: AZFdTZcR3ACcf32baSs3c/RqCwzTXhBbWKmxXGRg1G1rwekN2t4mObh717En6MT0lJ/
	iM003AxJmYJvpXY9oMBeh6qazZmA1zPs0as8cQuPOPB0vB7FAYclpryM3u0pn9dntQtdR/R1PP9
	j2vtyoiLjxiE4/44wV2oCkSRi5UAQVTSnuAS/E05Mtf1EAewbbLT3WBJILlw+Wo4N5SxtF1MN2D
	odUIFlJVqGbeXSU3Ojjm7nZDKSypprw4da7D2jljSr/iYucsY9r5BDzXRjywnMYK3FKBsHCVyW/
	9isO6JfkpM9lCUwcEsBJrKsm5Yj5EirEmYBF1tIhIJjItNnBdqkMW/xDAvNw3G60Er49HzJQlO6
	WzGBefJp7MHcEiq6KKR5vkHrmPmM0l/+G1VxPe9JnY3pi9DrRai3JdouvbblEjp76Bsd37LQZND
	/B9cy4xFaunS0UIcBKckIpYCGVwMoNzIv29jwqWKlaup6OGerlxSR+YJedJQbAVkQrrM4RLK95L
	swfoaIOSW4cuCvbGBqNghSWvb6cMR7bZQPXPPdB/kBxR4N4NJT9s93HjEo77mxHKElinymO0Oy+
	aTtHpUK/PgT+zr93SqefBPm4f72vODleLX9Fy+MMcPEd2cuRHAjclxFesdLXOQh7HhIc+zO2vTB
	IT6U+7AVj7Odh7iI8l70iK/Y12Y1iKdm6CnnllA8MOeCeD0kCzCV8T/5Ll5z6OenU2AwyyS7WAO
	5EDOq+FYSH82w6XkGw8dsWgYaX6TBq6DdBDnNOZ4uaREcYtmlwN6AyxDsS4Ca/SGreiFpbwlqOi
	8La6XGX21WMyNBhmllyn+M6NoMH5Bw9noTiQCg0zg88VYAspBQ6LlEHZ2tl1H7zxxD6RvaWKVHO
	/zpFDfcibSSNluZuFsRbUdyJcxvy6FyatQ==
X-Received: by 2002:a17:907:d0b:b0:c56:387:ad01 with SMTP id a640c23a62f3a-c59e12bf5e1mr426539766b.12.1798028836174;
        Wed, 23 Dec 2026 04:27:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:15 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 10/12] wifi: ath11k: trace the whole PPDU statistics message
Date: Wed, 23 Dec 2026 13:27:00 +0100
Message-ID: <310ca37cfd89bd5757f8c8637ed59b5267eac0bd.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122720_912072_8DC974CE 
X-CRM114-Status: GOOD (  11.35  )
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

The ath11k_htt_ppdu_stats event gets the message from its start, but the
length of what follows the 16-byte header. The end of the last TLV is
missing in every trace.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index d3d812408b9cf..e842229cd3e35 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1586,7 +1586,7 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 	}
 
 	if (ath11k_debugfs_is_pktlog_lite_mode_enabled(ar))
-		trace_ath11k_htt_ppdu_stats(ar, skb->data, len);
+		trace_ath11k_htt_ppdu_stats(ar, skb->data, skb->len);
 
 	spin_lock_bh(&ar->data_lock);
 	ppdu_info = ath11k_dp_htt_get_ppdu_desc(ar, ppdu_id);
-- 
2.53.0


