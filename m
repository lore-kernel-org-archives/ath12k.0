Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BDC606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fc4iMjrL;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RoSt5ssw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=; b=Fc4iMjrL4sijWT
	/IjxlSQ8b2jSBkGvDZczoqytmx6X1JQKoQMVNpeOkkKz95cBP+Wtpo3q1uc84MkcPytleG/NHMGMV
	+OL3zSkLwl6n54wAmb9lkTmozFRbnus5T8qG/VFMfM68HwUS9joHj54Jk1qnSb1wJua64qVHhKGap
	YuUvRO6RqsZl5iPdOiaovxtNrz4PtgMsorCgb2wY3ZqXJ7ghe5KCZacKzX3+g5Rqpg/nrb20re2zu
	Weo6wWfdO/dm1YVYby1CnTgCmooMutWZXgoSc/x6SEXbeMr9OLmxj15O5F733FRgo3lz61F3n2AQ9
	lDCN4YiZxjIs22ziXjqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLSr-0000000DGJm-3OJ0;
	Wed, 23 Dec 2026 12:29:05 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLSc-0000000DG9o-2225
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:29:04 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso2291439a12.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028928; x=1798633728; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=RoSt5sswPberwJsQp1X/x1yTdSw+iaKCOdWJjwXJxw6nImdD0b0pjbwuXLFBKuW6/F
         F77UVQnUFCdlavJeIvXFEmlJd5WErLjoa8UZ5dTuZ4Hi/ZYJmYUyVCZ10AxRFsbi0ahB
         oD1yJQM564yfQlRE/vZ0fdjo7/jfStfJtasc2mdzkziuM/zWnfTlY/WAcwmLR5Q0DXon
         kOwBKSuJWZcjgQ4E3Jl7OEZ+56IruJMG0FEFMvUtdyDIA6IkXrVuZ/1uukCxYs3p+Nkc
         q+WW3E3p0PzMHuGeDWu5eeT3ruHHSBOkiFmr6LfqD1T5pxyR3p29VGpvzejtsLnw2oiG
         vXyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028928; x=1798633728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=LTJtTl5k3oaj0pehiEF2asXNhJcvSFL5JGyduRpqiBCkbqrzgsvx5tA9HVWLYiGx3L
         Bi/t7hLygeJ16x84vZll+PL/Ju+LbCWSuCzJ5RXOXdzcNbGe+w5sLTgf5dfWzsVlMr+g
         uYx3utsSJXlRKWaI6rWdUKQlidh2XZLyx4y3QpKz1oBNj9nZrqMUjwIXFSIQ3K4mnBQP
         sPqymXocKrL61FAieYv8BFi6luhDak5LUotLpyWU5m381A6eYhk2S42P7Se8mq5FHSol
         ut4cdaljl3cuCB10gYTS35RjEGrgTOhsmwCANu/jsc5o1dXIDQq7db0NVk75biM50DH8
         7Z8Q==
X-Forwarded-Encrypted: i=1; AL+hErFaGqnriYRJJNnrOq14YWXsyrtkZsRGsEjrLH+4+dYFDON8wepNntCEm+m9bE5seLZvc9ldewQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHRwcoa+eXyZQxnQpOY0KwwDG4yluYFhVIxmAaNvW29oK+ltS01
	YYY5lSzPCWujaDmskHd64aplO8sZN2D4TzSpCzsDGhgboFg7416Rg1BjXW5aCSZFgYafzgbglwc
	9G9EXJHuy
X-Gm-Gg: AZFdTZdB4AN78eiJjmcDi0BTbtjDNSPHO7rX7OvD4xhuovy84tGL97W7gdlUe+eMiS3
	M3zIZZNVjZIFM8oMEHTBlGK71pkSKc4Tr8lUU3llqzezOct8KAUU4hVhzTC39KPRu03KClMfNk0
	UNpzml6v6R965YJ3M4ERHLSN5qM8+KykceGEes+KM0eO5OVY6e+0L1gnXKPYmGqIwb5ohTc6Ue/
	/cPtfbNr17E6tsg4umWp5dDX2mDSmpHhlcXekGqyb6txYzVi1iUpdGQjhgXIa/3UvY3IpPd0/D4
	Iks8d6fZ6XiTKA5gRUR6FyJD+TZsCOBE1cqeUDvMy1au8+kS8HTXR8TJG+sJZ6rzDILOsodNnIV
	eRhEXDU3Y3Q+NNC/oNIVGQEboFDPCZxg6AVJDBvHWZuGzAxOM4FMSAfsrLn/F1BA6Ekb2asUWFh
	0qm2/ycTpaBvfuHDBXEsqEqRqTIk9F9BiqR9WZ30aS75nYCgLvghOO9r3P+hVLy2fUtYRT9jR0T
	z1dZ1I4JK2TjEoSqTUtPrfZvdT30+DpPjmKvFFp7OORpaYptsGaBFsOIB7j3PubG0GXOQdoUt3l
	ZInkpUHvR0to3hKJgN/SJMcwl4uiDSxbAvLvLXrv92zddyVUYwhunYiei2IK1+iKDswBg8k33Wm
	GnScR3OSgcTlgmp1/QznZ81c8jaWV5AAV98MOPfBRGr0DorTg0tN7be/seePbh2qjsWY8+xrIp2
	gKzLaFK5fpZvTB+EiwKdYZK56DNBP7BZMrSjyce/ruVnWKwP5PA/Pb+b0w+p0Wg32hzt8KZkWgp
	RrMkAyro4qrHdHscU4msnvFFrWATV4xaQJd1z5njxG6CMKBvFWAo3kcT7oL8c4c3ihcN8fwOWUy
	BB3d6COZNxkVCR0vAA/pt/AEyKWnd3FMqg==
X-Received: by 2002:a17:907:9624:b0:c55:731f:c5ff with SMTP id a640c23a62f3a-c59ea5ff396mr371278666b.1.1798028518055;
        Wed, 23 Dec 2026 04:21:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:57 -0800 (PST)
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
Subject: [PATCH ath-next 02/12] wifi: ath12k: count the header in the length check of the HTT stats
Date: Wed, 23 Dec 2026 13:21:42 +0100
Message-ID: <7facf4843871bc3e66a658f98b8ded8887ab55d6.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042852_063360_C299237B 
X-CRM114-Status: GOOD (  11.46  )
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

ath12k_debugfs_htt_ext_stats_handler() compares the length of the TLVs
with the length of the whole message. The TLVs start behind the header,
so a length between the two is accepted and the parser reads up to
sizeof(struct ath12k_htt_extd_stats_msg) bytes past the end of the skb.

Fixes: ad201b35d3ec ("wifi: ath12k: Add htt_stats_dump file ops support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index f84f1828275af..727f43f7614bf 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -6145,7 +6145,7 @@ void ath12k_debugfs_htt_ext_stats_handler(struct ath12k_base *ab,
 	spin_unlock_bh(&ar->data_lock);
 
 	len = u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_LENGTH);
-	if (len > skb->len) {
+	if (struct_size(msg, data, len) > skb->len) {
 		ath12k_warn(ab, "invalid length %d for HTT stats", len);
 		goto exit;
 	}
-- 
2.53.0


