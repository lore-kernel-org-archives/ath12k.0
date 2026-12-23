Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6BA60A3819
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rFyD2IsC;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NSuWrZfM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6FEUnLBgcP2gH2MDba80rhOaly4QSogIVOIGpk6ao8s=; b=rFyD2IsCjojSpi
	wrWh+NhA7mVLc8d1t71/iWOvWakZzeGOZfbvmMtlcvEuT9W68SK89+46GYve9RKOvelPPtpxtZTa9
	izwVrvB5co8YM6ySTwJkzNPBodigE+y7OTHhUz2uVLJpXhfAmMm4clsNSJ5R8OALMtUoeptegmgQi
	WpHzVT6aXTtgs7MOmdHSDaWMBqvbyKIHqqSPQsL26xu3c9uSyHnucFC0ADfUOiNpLs90Pe43IcHC4
	ofEsKydj4AhYJBNVPfGXgbI8CxrDKY0LMpUZ4A+zdEc6EMSRTojQd/+yEvmt36zTu9/WRH5rukeaW
	wkZdP56w/VFPOoSx+0Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLj-0000000D9Ep-2XaX;
	Wed, 23 Dec 2026 12:21:43 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLX-0000000D8ks-1ZQl
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:33 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c50aaad19fbso216048466b.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028490; x=1798633290; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6FEUnLBgcP2gH2MDba80rhOaly4QSogIVOIGpk6ao8s=;
        b=NSuWrZfMq7kgm7XcmGhnMSbWq0aPVFjCKWWiEk1Kmq6uN5GEIRCtLgRSuXkflpDCvH
         n+Hxrdnl4JDtIgfK96DRghVPfgy+4sbT1d9YyOJakONXugDELgkKMJnD27RW1bR1+FXV
         KPgSVtCFSgfF/dAVUt7sU7bSEDNkRZeaTOeq/C1yPWEjbccXDYgCecWhwjz5cvS4k8Tz
         HJyOv4RGQ5Owa9mLQbEUMQ6xrHZIzDwR2EB9haWqCEJZWQqnh1eacQ/4ZRGwkHnE5OJr
         kKN1u8cm0s1ECPoMTtE8DJbKgULbGm+JqT2R8/cgWACj7dKwOblkUDcJZIkNB1P+308y
         iLYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028490; x=1798633290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6FEUnLBgcP2gH2MDba80rhOaly4QSogIVOIGpk6ao8s=;
        b=lPcXfBW+jl6/Yn228bXJPkrWkBNsg84+JapIN4YXSxQYV3bZfi4e12iw0HHGIGxm2I
         MUd1PA5L59nI1aDH7ka6DZzsDW+Y25V6IzXQ61v3BufUrvfxCtXS9pe2/9wFl2yxjVRr
         4OUeo+694B2NLPtwCb7hIhO/pzJF9w6KIgSF/Gg/G/G7sHuUN11k85KWJDTVOtFfdOWN
         CfI3Snc+omdOxC8zmh5FJ4+ZtJ8AIIzgWcBhzO1Yybmv/rLeCH18iq1oHernAJZvjk3V
         DlcK9IDnl1Y7r/3zm3tdTbPSjQcLpi7NawE4VcLAIEPR2Fg0JELvWQZLxwmMjkq1ts3X
         ioxg==
X-Forwarded-Encrypted: i=1; AL+hErHKFPQyNqlsCpeWxTCipIU+cOn+FS4MfVMUKAhKl9aDidF9hT4kMnZDqjXziUS21FqEayncrMI=@lists.infradead.org
X-Gm-Message-State: AB4q+uGHfYX6DJXqFsaeUMKmee+81uYlHd1bskH/iREfHTYu5117cGCB
	4msHyEY2YwWrzJ+TljH+2ENRcbGla2MaJLkqppITknG9xM2lEszdCLqxtmHeoXd7bA==
X-Gm-Gg: AZFdTZd1ZXnOCs7Pbf6l6x0kT9Muu/QsFmJzSCaolwWwwW1kCJWqzjI0BOtiysmP6w3
	pZLgobRY0AyaQLi4E/+cZlHaaPuvL2OmHtLecKoSQo7wKGNYvb33jKZRTyKlLVqtToOUbFmE0CN
	aQtCxAzfpGxpIMS1jKXO7FYRGFCgiKjRq2y913wJQCxcW3xtX18B+Af+3ynlrTzsDgAIcLFLr1f
	IpvjIgwac0vUbINAO7HJhHUCHqfOU+kcOb9pC5S9OTIlukUyQrezUsAcEpguAsz62rHbP+fw/L3
	QwdHrcT+e12GYyUX32sUQ8/thIJcqt48C7t1SipgpQ+/X6oGOxR/W9OQGjibeIaioHH38wRQKNG
	zFLnAi+ctJKFoERvv38HHJgZ5bW1bystitrnEos7sNJn/Qeudnw3nXhzTBFhoDu2hc8Xk13vdVJ
	Z/x5W+mjg044wEjNeewfvhmJQfpMXWzmMQnyqKaBPEPnTvIbx/bhdJs+dG9eja0uAmYcmKxTAqh
	+TCClRAxy2shOAcAr9ZC4Z2OFuola2oV1VfEGPVixN+/6/R2KGSyTypFslgZ2akPpNKywV3jpDG
	nZTXA3AilKdtOWTUcvgoejgC8boXA6RIZMccc+Ma4vnbboDwM6FYqjQ2MtDkrTavGS5dBVo2yHW
	QyacBNos0Evb9xUe034kbb7qmtCiE9jFQob0XDFkHwYhEPhFKPidOsE0e47Cl9yEdgzD2D1uftI
	ep8PRgR7VmPixlT7RfYqcCD9n/QUInEjhoS0acuDZu0yjttFmEwUXcAfq7dCVDfNE9wzWIc1cf/
	q60bxifnWdvLBMZfK64K5uBAZhFzSSOs2NKCsffJNEZYB7iVk3/6Hm0ODHafGpfcRETv5cNogzj
	Zai8YUmdlRDA9GonX9koucqcmsuQPu5XLA==
X-Received: by 2002:a17:907:db15:b0:c52:732e:b36d with SMTP id a640c23a62f3a-c59ea94561amr397768266b.41.1798028489554;
        Wed, 23 Dec 2026 04:21:29 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:29 -0800 (PST)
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
Subject: [PATCH ath-next 02/11] wifi: ath11k: tell the firmware the real size of the RX buffers in monitor mode
Date: Wed, 23 Dec 2026 13:21:17 +0100
Message-ID: <29a8b068c10e63208f6368162b6e003fb550f1b7.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042132_125730_612AE05B 
X-CRM114-Status: GOOD (  10.49  )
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

Chips without a separate monitor ring, such as QCA6390 and WCN6855,
receive a monitor's frames through the ring for data. When a monitor
starts, ath11k sends a new filter for this ring and gives 1024 as the
size of a buffer. That is the number of entries in the ring. The buffers
have 2048 bytes, so the hardware uses only half of each and spreads a
longer frame over several, for the monitor as for the traffic of a
station.

Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..d0015ace5db21 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1232,7 +1232,7 @@ int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 			ret = ath11k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id,
 							       dp->mac_id + i,
 							       HAL_RXDMA_BUF,
-							       1024,
+							       DP_RX_BUFFER_SIZE,
 							       &tlv_filter);
 		}
 	}
-- 
2.53.0


