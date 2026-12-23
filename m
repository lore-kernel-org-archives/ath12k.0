Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE16606A6AC
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 06:37:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wFtpqsTW;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=uiCSs9d5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dEgDcVogZ5Leb0BZwQK0eDXdSfqvnJaCXt/c2hob7E8=; b=wFtpqsTW18djl4
	jgw7eAbGtF1XZTzmv+IJdiS6l5bdxI0GsgEPmqV0V+GfneggvuhBTYo24TnOoCieD/wDukUpkTcEK
	UCi4ULd+GVTnN4LCzqAsGpDEDN0xoVWzlXWdfbUUJRdwHsdlQOlZzfHjSBMAQqqBvSBe+1Q7UEAjZ
	jHiiLWa5fWBNVfaD23O0g8TkfNK25X2HFrkqIH2uJmKOUlFTcnw4UKt4ElbdqRYFF3eG+6lV3uugc
	vWxTnDr+XENgNEsflGwH/H28gIdoX2iOxKu4DyoVzbvieZu0vv78wbheDmfNXtIkj/7kRbP+h+Kk4
	jW2CnGDgtxXd5nLsctkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFyw-0000000CbW0-0lTr;
	Wed, 23 Dec 2026 06:37:50 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFyt-0000000CbTu-0zBh
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 06:37:48 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2566335a12.0
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 22:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007865; x=1798612665; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEgDcVogZ5Leb0BZwQK0eDXdSfqvnJaCXt/c2hob7E8=;
        b=uiCSs9d5hgiamIaQWKD9cHo/H3chErEgxouw2D9TMMapYdDOLRhx5Sfl8GJDEz0wgg
         bbj19LfONmgfoIKukcBu+Pc6zyTPVGPLVQjg1mkrAAB2TdO1XMbDzs6kQrHTKq+rIk8c
         f8H89a6r29YDzRy9TplrktsDKDiTgzAtfFjK9vCDiLRzo1f0RIZlTKiN+xpwB6QZfnaC
         Wy5Nc6x1CXnfL2ePd+uZZU3rDZUOsrEkndUbEGa6Ywx9+ClXtDG2qtd7fb6F0L0fIJ+g
         l+6rGRpiwYoHdEKdjGrckQI3pvxisqxzUus4qHYfiu0grSVZfMlhR/iGFqBngOV1UL7f
         gXJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007865; x=1798612665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEgDcVogZ5Leb0BZwQK0eDXdSfqvnJaCXt/c2hob7E8=;
        b=Sc9FDoBlzhuBbGSGID6MkbGe9/jXHA55qS3QgzY7kdwQqUxQlv630EOzp95dKv1J+c
         M8zOkyHIZVGyLYun3e+tF2l/yHLPPPQSxcu6fwPFeGo24nbNOrM57/vAyRlT6dDrq32q
         XVs/O1rmGxBA801/yEWpBihs8jJ3f2Kf6mn7rKRWLixLmzoyN7VYTLwaJVWeG3Ln3rZx
         x+T2CCTG9FdJS4EpcBVNFIfruae9DCQxho/z8gZ1Nb7mJ9WkAncKzIdMJ9imiwHiM0OQ
         biTklj3VqdYGbaItVL38UfNw18y/i0ncOmSH8Q301RW5ilpM/xzTWovT+gk0sXeBhpN9
         BVNA==
X-Forwarded-Encrypted: i=1; AL+hErGLgEIXlLHxsKO9oCGSug6V9xsrfigI1JffZD0Bkc7jUr5rO5O+w3W/JHExgzw/WSaiVpc9pLs=@lists.infradead.org
X-Gm-Message-State: AB4q+uGlb8GXDSHx6UZm8SN2KVosq+Pb6rxKfbubKehSTV9vAvuDEeWG
	uy88qCzF4zpgr/XiSeV1JlLxhf4aorEpZnkzobAOq+cEoAr8VU53M+QVVtB0wYOvxw==
X-Gm-Gg: AZFdTZf9v+L1svW/oElaoyKmFgQBZJ2pLYLBwUz2kUG7mCuuWFW+NTVYWD2dQHlJ2mo
	2xTjFVFZ6y+6n+NyWUtky/jpec4gUbpKkndhZL2TaOG8Sl9cLgj9S6bWy+hxfKJ3HeYVWkHfu6Y
	2a3ogwJaIe2YXlJ7Epx2zv0/w9H0s3r/V4fNQe0Iw5H5TSvxONuVhO4iEOTMEVfL1NzkR0WEp3I
	Hl9SmlwVffJg+C7adUmLKHCjVnV2bOXA7GkkNAAleF0xAEWsoJXe2IC3hlwVKmMjQpaMoPpN1KM
	IPt0diKV8+sSAlE1HQlb65xPjOUKSJqrP0Oarvd0FMZ+F2q4i2Yl28DX9FRGO47IlVqmF+H+/o8
	SEJCrmusDBuMoVyu6+RkfSi8MNutpgkZjvsURZWZqxthRxPjlw8+Crfah4hiqRnQ8azia6gLcdU
	L89jwsdwMiVBYRyavnDqUYRq7uKPA7ZFlPWQzrRoqFLe/aWk2VH3flja77DLZocC9S5cSMUnEd7
	ajA689wngcXsdwpIIa5cpQFBhMoTsXRvn2g3Si23QarB2aPPvdIDIo9acS7CZ2QRUTvD3fPo6qX
	w0HMsdnrob69KFvnp6SsRAOqRdhT3N5Wq9jlrMbzL7cZru0+ezstHwP01uVDnD6wIqM28AMEt6R
	82UAPCcupPspL0Up6d5GaRF8rDKTtjzUmw37Jcpy2TkEH9rLpHpKayidTvYsNVPPuBZdze7wjty
	sf+Jo6ds0tAOk7hZ7iB1NQ2QNlTqL9YBFKOwtNS2puxiRtRcwlPafBBPx8Ept2kWCH1YpFoMvii
	6i6eSxKdL4RSrsLSOMBPoYOQRJXvpQduTznJFERKTJxWxb4HZ4PDFz9cpw1jMBznUkHZ4lDzutn
	bmA7e3pmpoyyMU+JCJAxoatBMkDWmdZYTw==
X-Received: by 2002:a05:6402:1f0b:b0:6d0:af82:896e with SMTP id 4fb4d7f45d1cf-6d268370da5mr3460462a12.21.1798007865292;
        Tue, 22 Dec 2026 22:37:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:44 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 1/5] wifi: ath11k: find the RX descriptor again after growing the MSDU
Date: Wed, 23 Dec 2026 07:37:35 +0100
Message-ID: <58f58cb2392e0c792bfebe622ac0e085afa5f0e5.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_223747_292303_AE996F13 
X-CRM114-Status: GOOD (  10.44  )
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

When an MSDU spans several RX buffers and does not fit the tailroom of
the first one, ath11k_dp_rx_msdu_coalesce() calls pskb_expand_head(),
which moves the data and frees the old head. The RX descriptor sits in
the headroom of that buffer, but ath11k_dp_rx_process_msdu() and
rxcb->rx_desc keep pointing into the old head, and the rest of the RX
path reads the decap type, the rate, the encryption and the attention
bits from freed memory.

Point both at the copy in the new head.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 9bb86a1a368b4..6008629ffe6a7 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1824,6 +1824,7 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 		ath11k_dp_rx_free_msdu_bufs(msdu_list);
 		return -ENOMEM;
 	}
+	rxcb->rx_desc = (struct hal_rx_desc *)(first->data - buf_first_hdr_len);
 
 	rem_len = msdu_len - buf_first_len;
 	while (rem_len > 0 && (skb = __skb_dequeue(msdu_list)) != NULL) {
@@ -2742,6 +2743,7 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 				    "failed to coalesce msdu rx buffer%d\n", ret);
 			goto free_out;
 		}
+		rx_desc = rxcb->rx_desc;
 	}
 
 	if (unlikely(!ath11k_dp_rx_check_nwifi_hdr_len_valid(ab, rx_desc, msdu))) {
-- 
2.53.0


