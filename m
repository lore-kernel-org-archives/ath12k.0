Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C25F606A339
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eZ3aB2hB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=U/8pOWRz;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wPW+FZoN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=; b=eZ3aB2hBkdwK5k
	yrRaoEb4fvwzd24gYPqVa05aoJu1N88qphTf0+u5fzdW3rLvbVtPRP77IbvXLqNXtHmpHg4rhWSvh
	wwhf9L/smCDNlbTZ2FyWKIrxEwGLNlzYeqjJgzHSjEqVHBDf/gjB/vQtWcLm8MSlUzA3c6unNKo4a
	G9BCHHg7+n2W7yLSbJCtqcAFpnNMgxcDKPamXLOMf5nJGbdgBu7pCgbJoeBhg2Oy+s9H9WWpgPXoQ
	C1nMBMvE/OSbDHzwWZJ3NzneL4rTuLqYl0fhcfH8iP6lE1oWAiCCB7HAUHwJcXMMkaypQsVSj59Mv
	kaWwagIRTduYZ7HUJejQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRb-0000000DEVK-07os;
	Wed, 23 Dec 2026 12:27:47 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRE-0000000DDqL-2ORd
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:27:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=; b=U/8pOWRzKeVwrBlJQ22vWycNX4
	WglU+y2QF7lLO8DrtqwQhK13327ubSWCHnUdt1ceW+Fz+GCSIZ5nVpUAJiocfMPz/7ydYoDdtrMmr
	HieZYKfyC9xGehzUFkSt/v7910/gIWR5bVAEoRQ9rPj1dWY4XlOJEP5K23ft+ReYOXi0Agb5FwJTh
	TMEZutkErxDHvwwmIfK9SiVEzMS+eMENx4h9wQzp2Rh3UYy6FgFMCCgxEVgqItBflUPZWMu53DsCj
	n25MH9naXd7hujM6B3O1AIL9cgT/lWTOYMC4et1AOMoL816PrlTn2e7p5LhkoNHDtlNMJNAueZ2um
	czt1FrzA==;
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR7-0000000CCF5-2R5y
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:22 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c59f95a796eso133262766b.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028835; x=1798633635; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=wPW+FZoNnYD6H9XiMVGDEC0VgDi4qUThsJ/AycrkHKme9JaoWIMMkia0+cWvycJVbv
         TIQjY52RVwwZPY9bs3Svh1EHliNL4tUX22e1/CqcEKL70rLvAJQT2O9KLwmhKN2m1ERk
         vXUE36UWK545jvHhY2BTokuVBrqXKwstF+qRXSedg9WrBWqQj4MtgRpfcHT0+ZC1Oz55
         vyG330Th8YOt9UtiRcnmcNzJrfAEh0pZBKH+8f3CeWMDG+7Uhkywhmaq6jDjJX8418r/
         JKiH47wot08aWiv1vc5b677OLO1ybMJX0oUlZJQbuEnAgoL8qyRcNDtHiJtZB7l7hHcX
         C3hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028835; x=1798633635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZK2x54kkO9YJsxptFdcPcGvZHoQOtzGah/DVIjxfymM=;
        b=JlJqL47OIznUkF/LbXSL8jqjWERkuyDH6AlDpm7yT4WAsCP7smjbJBg39UvRY+lJSI
         zs+VTyVyy8brltidTHVn55FYr0ZTRZKt+B/yBVJx11pwWgeYxv5r98FKdc1UmJHLgXF0
         TjndmKpBVGaC215jGVyMOl8e80bh3w/FIjgWjp/9ec9pXwtqrdQ1iKmlTNtokHDuNWaL
         2LZ3+TtnnDQ0v4XaMV4BxfD3RlwzMPVD1hIeCNevVsvvkIAjC0u3bLgYENJ0uzm0X+pg
         3GkQ79se8HFSrxyGod5qnURQn2osPaZJ8ytNX3H6qT6ikwgS9YQnYzEHswkF5YUU3h7v
         BuDw==
X-Forwarded-Encrypted: i=1; AL+hErGNHHKID9HA4esBfJRF1Uq0OIYKTZS/Q+ZL8mYddKHa9GEK/mBAqvtPOYRJiPnUSFsvynusUgk=@lists.infradead.org
X-Gm-Message-State: AB4q+uHwYSeWiUPIjb1ic9rBuJOY1FBSjBeYj6yUIw6lJfzGYx3eOpcl
	LZ1nuKLwFVX7bWTr5qlFpXYESnUeAwtWqUw39g6L1oRYTOas0orqhfLbsPTFawe+kw==
X-Gm-Gg: AZFdTZf5KxlfWh+CdNA4ZYzF8m+6CFah7c91VX7n02jMABIIFP4QX65l/g7NK6up26g
	EQHVdFh+JjX29JUd5V886//U8eKH2xPTlyXLKHnpXi4Uq884vXZthCexuh3IyQ368J8IqkWuoqM
	6nqTzthUqM9Ub/ItWMtJLeQxHh89MZ7DHSboOEaN9OH3KsNSeayf/zKJtAUqk3xDin3GTVqQQAV
	K2RnqJMbDpAAvxp2JRam1rdfTMOn5T7qrOzd7amHyoC1/ERHDRNxTnRcycIBFOcgPg2a8CjGKVv
	+HKXRDoNI31EpWg0Vrp2gOxX+tg2iFdlEmuUGkbu5lKLEvwFlb2eitZ+DZ3edepH4qCK3R35ZdC
	iuxG4HumHG/wi5/3qXYwtk/GG8mvmMGnvQACvJCSEBAbmXICcJd0f9uGjdCogirsVlEkypVzuOA
	zYIWAwQLUz5VHaE2VLgKHFtFC8Qxb8Mw6VxJ512g8Pc9+N3q+H5UFUY+amHVokZ0NnFSg5Yaic5
	I/SvrOuleG6FfVEcK4tPZkDl8zxvuSI3YugJqjd0pAsR0imaCr5hMN+b3bTYhyHIEUHFfunI1lR
	U2HhbTZFyS8dTALyhEWb9fWp+imE9yKmA5LyN888a8YKHD3gKqe+9F5JFbJ59JQqrpd4pWBPYCS
	mpns77P7ukMV30csA/kZB+D4ruVjK6L2M5N/zAZ68Cud7xjGJP57XxRu8eYdXNyesQIo9vLAvSI
	0FK7qU+FlS1BijOv5FUxussxXhywH+8wzB7Ut5UT8sve/UfYO0Wn3AxActVUdchbEzAQpcTvEqO
	Qvs6ZiC1WJq+fohAALSPKQ+KYLPEWhvNID7/wPGnUCsh0K8VJXH6wAIIHOgDVmC5SxEkjaUDcHC
	Sd2WKjy8IQfyr6lDTLoSsFGA7XMmDsDtbg==
X-Received: by 2002:a17:907:94c8:b0:c51:24eb:e5ed with SMTP id a640c23a62f3a-c59ea946c5bmr367565966b.42.1798028835136;
        Wed, 23 Dec 2026 04:27:15 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:14 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 09/12] wifi: ath11k: trace the whole packet log message
Date: Wed, 23 Dec 2026 13:26:59 +0100
Message-ID: <8dd298de668210e963e98745e82ca392f865e6fa.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122720_770414_FA41ECE3 
X-CRM114-Status: GOOD (  13.64  )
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


