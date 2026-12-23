Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DA6606CC04
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cSgmCtLv;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bIWMjkFz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HqxDRckE0Zb8JTVl1Q4G9LR3PvB+dWeNuPqHkupAymM=; b=cSgmCtLvmcBUPY
	ekOM7ZbDVp9KmzEy8FANPi9TBNZXoran2JKG7ZBacvJcmEZ/OCMiXHo79Feqol+NwGRaie1QZ7AIN
	CKqfz7jMSn7lLb4ZEDnsbaHHoJQ9DV1RDkRP1yMV+O9spgJ1X4/gjBfQuqufw9NLQJy27VnsaLtH8
	y8JacbAsf4e7qtxAsV6v4Fy/apaTsiWHubm6njzWw0Ua54gm/fLCM8CPt3/tDnSKkyBnU3aydh3HX
	tlx2462DkkxJIrsDMZYVrEXcQFLl7vrUnc6URT46xAUEQYZX88gNd1JaKN7bO4EPN+Oov4wxV6n7X
	dGvAl7G7/59qtjeK3THg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM5-0000000DAGN-4Asy;
	Wed, 23 Dec 2026 12:22:06 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLk-0000000D9EP-3SoM
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:22:01 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso1923794a12.2
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028503; x=1798633303; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HqxDRckE0Zb8JTVl1Q4G9LR3PvB+dWeNuPqHkupAymM=;
        b=bIWMjkFzlC48dDlROKWgoiKktja8a55wEMvfFfEgih3khJnDaoySQoZqQI6XB/xAvl
         dUt5lNd8eWk9o5edT/NkqRCX/pNS+5lYT9p4dI2qsRDFcQbsKpb64LYozEKjwhKbVFeF
         SX8+zx2IyJldYxCyQ7Zmkrk006DyhOlQwzKYBKnfhKYRwYT8XMAqVhNH9a039w6RsX9i
         eGdQSYvBK+6ReS9xrfMuEZUt7E6s/A29+xF0sg9oUO4GujLCg/0aoX+zLcxdn+6tUJ9B
         xFo/gweGuD3dM2OsqihXHBYs39cyo1FlkWK79VAszvssINzP26MWTFKgHvf9WjkLcTjp
         nVbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028503; x=1798633303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HqxDRckE0Zb8JTVl1Q4G9LR3PvB+dWeNuPqHkupAymM=;
        b=OSRgCQpoe9pTDIJvL4RzPIqBlQu4LZlg221Vo1YxusjKaXiRfoJUDzLmVMKvcEtoDJ
         mckm6nEbCdMiv50zIult+6JGGmqByr8GbwOyO+3s+GIl0URB/X6U0HCwtf7b66e9487N
         a0pO+NtZTrmN6Eb+47l2v58BdRlxbAi/1sRKLWKEFWnSQ8w6nL4HrnkOfsHBdDSz2lym
         8aaVrT9I9TXUqCE59Z2VVJ8usTShwRu6ZkXnLHYVl59+4wTGbQXZ5mctJXSpaageQE1L
         Z4lLmdof9/XcvYwh6mmvb41R/pqp+6W9QxmxhGSfJzbDUwzFdpHAwD6nWyHBGKNYcMgl
         gw3g==
X-Forwarded-Encrypted: i=1; AL+hErFMrdbnMEE6YOAL2r2FlBkKpbLTXwQGihO1KIGPuQqOG9fuSYzcowmwIHW6pRZqJRcIV9d11Fc=@lists.infradead.org
X-Gm-Message-State: AB4q+uHgeunUIFXm7VYJIrWwnWnAxQ3+It0K58PRrNCZTHRQO9JokDFV
	K+3q8dPXdTlXnhyv5Gfv4sGwO27VS+fwaNACVHXcNXQdCrngWAQkhexsDspOx3pCrdFyAZFJyno
	U2ZmXeKMw
X-Gm-Gg: AZFdTZf6WGEH2y8OyJPL/J6y0YAibrYwjmri9FIS6+QA7431pSCJFVFJWQFNmkRDjM7
	SoZw5RtMtcwm9ei58qcVAstC9xpc/pDMHa0uw0gh//zPqX2yDZAjbs8mZRcRVq9J3CxfB6wNKRt
	zHpqK6Uct0OlAXMZLALU+9l22D7BW6ryjjYEZ8DW6UGmX+cWe7dFQOQYaefV+5oOShQHPC1Qh/A
	FBPG6gF487DkZDMp8+/sbq6KzJARK6htfHA6gptre6TzdXNI5UzmoLAUkdaPQ3gGeJIQ4XveT4n
	jovBmG3ulJ+IY+HiRRdE6g2qxbAB6NR9IvebM7LR+NzzkKke02goJkjvj4KHxUbnnUADDUWBulk
	bgUd7IeilNd4uYnfRfa55/rRvJenMfw7JYW5kkp3wq/oBSuhnkmCLL/6Wlb17EhgkqrLqlFfm9L
	XArXLxMcygnUukBbUF2wQLf42YE0beypnRUAIoniJmHQMd1JVj/543cFZkbiZiXEolaqDsoCk98
	gk1RDqPUkAvZHrihUwmPiBKDL5HcGNcaLEmht1Ug9s4fJbPd3BepG8jLC1dUTHT4kPV7oraoLWr
	oJlxE+ZF8G9N58WjlWrl/w25i6NIKMHGFTdhBsGCnb0k/VEJmBc+Z3IhrWU/srRh4XqVLDLSO8+
	xMKDFefBGQmBm4X3HY+kAteFV8FRkvLXcx23gg/7NQjrU5QXSXWwYM5n6rbC8U1KCTAcgm+d81y
	q3N8CFmwf0TNaKyoI0+8ikitkiE0u4E0nQLaYJzgSOKAHrgyg5owTlmTfLg3mXOvUgj+AvgKZID
	kLZDsWpqOjUw1t82oRK/yz9U2+Yu/1DIWo296zh6K2TYxUElm7EQaireb9I/qEASeE4QfPMIAOs
	y5P1y93opKlgTXM+2eUFfhzooxdx7g5qFw==
X-Received: by 2002:a05:6402:1955:b0:6d3:f4b6:ad6b with SMTP id 4fb4d7f45d1cf-6d3f4b6b0f7mr1963340a12.31.1798028502662;
        Wed, 23 Dec 2026 04:21:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 2/6] wifi: ath12k: use the receive chains for the HE receive MCS maps
Date: Wed, 23 Dec 2026 13:21:34 +0100
Message-ID: <27cc25a9611b8d909c8a649fc1f46f5ec1cb4b73.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042145_026583_7842E087 
X-CRM114-Status: GOOD (  10.10  )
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

The HE receive MCS map for 160 MHz is made from the mask of the transmit
chains. After "iw phy phy0 set antenna 1 3", a radio that can use all its
chains at 160 MHz announces that it receives one spatial stream there,
although two chains listen.

The map for 80 MHz has the right mask but shifts it by the position of
the first transmit chain.

Fixes: 5ab7479a063d ("wifi: ath12k: generate rx and tx mcs maps for supported HE mcs")
Fixes: a82ce08775bc ("wifi: ath12k: add extended NSS bandwidth support for 160 MHz")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..ccc5e2d5e24a1 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8991,7 +8991,7 @@ static void ath12k_mac_set_hemcsmap(struct ath12k *ar,
 			txmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
 
 		if (i < ar->num_rx_chains &&
-		    (ar->cfg_rx_chainmask >> cap->tx_chain_mask_shift) & BIT(i))
+		    (ar->cfg_rx_chainmask >> cap->rx_chain_mask_shift) & BIT(i))
 			rxmcs_map |= IEEE80211_HE_MCS_SUPPORT_0_11 << (i * 2);
 		else
 			rxmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
@@ -9003,7 +9003,7 @@ static void ath12k_mac_set_hemcsmap(struct ath12k *ar,
 			txmcs_map_160 |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
 
 		if (i < maxrxnss_160 &&
-		    (ar->cfg_tx_chainmask >> cap->tx_chain_mask_shift) & BIT(i))
+		    (ar->cfg_rx_chainmask >> cap->rx_chain_mask_shift) & BIT(i))
 			rxmcs_map_160 |= IEEE80211_HE_MCS_SUPPORT_0_11 << (i * 2);
 		else
 			rxmcs_map_160 |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
-- 
2.53.0


