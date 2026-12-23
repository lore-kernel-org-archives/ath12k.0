Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04C9606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BGXSKPTy;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jsxG1VMJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tnbV5qoe9+GEZgB/wgtL5UsZ5QCcZeMUJ7RBe0ZEpRU=; b=BGXSKPTyywyjFi
	kdcPcXkdVjj2RRtYZBVLMPVCxzU5H8F3+XoBCIH9V4vWcI/iDv40P53rP6EOJqLA3X6oz36eryofk
	3ZI2doWL/PmHPj44fEY5OOKpRC7R2ood3wqDdXg4CB+LAy+LWBt87VVcH3JiIMaR7a2MZ32DxAxxG
	36iq/Cb8GpCdtsMAW9hapYE1RxfhyaZW3zpehSmTDqdfmykYKw+TBfXJYmgIIX0g5GHXzXyd6W4nu
	tXXoStHc5hpXYI/5ap2RECMUzK29sb14kTV75hTLmcqMaTycaCLdPvvIP9FTCFeQeLS4+2wxAWeus
	12RrdlQEr5EjDXiYxVsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLhJ-0000000DLxt-4C4I;
	Wed, 23 Dec 2026 12:44:02 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLhH-0000000DLxZ-3zjG
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:44:01 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so1316853f8f.2
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:43:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798029838; x=1798634638; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tnbV5qoe9+GEZgB/wgtL5UsZ5QCcZeMUJ7RBe0ZEpRU=;
        b=jsxG1VMJ8OyCKTrcKTTuxWI2+ppSFAAGhtWAfZjinHmgGU5CBOzAmeWutS6O1br5bn
         tQg9K7auI81fYrxmrlt0NusR2kKR/DXAPW+P7eT5zw+V4vIVOZSe7vnKzFNndjBxXKky
         3xqXeJuCDMI8r8eKROX6qHXZbJTAV44TjfTq8Z2u2n0rfGSzXQC3hJiGy02KfSUJwdXp
         79Q2zLv7Ge1DIwsWYvGJTKF27rFxChY3k2kh+O6yYscgnDwKf64ci0rOR2Wm29Uk3KLK
         IoWyYzpz4H1Z0Vup3ex+aZH6qCXSKrsgbQWQ+k74kKvdswRHxlccLc+HrlSaOCFgDoNZ
         lgyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029838; x=1798634638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tnbV5qoe9+GEZgB/wgtL5UsZ5QCcZeMUJ7RBe0ZEpRU=;
        b=Sx1EvvMy6Bg6x4Iq63hI3enrMegObuUPltCFOLAuvEBRB9lCQckj4c7PeDbWFPb6lA
         Q60SYwkVvPKL0+yJXTU+KQ2MtPrYO15eBxJ55w2zoW4oQb0Lm2bEyvAuvUs+ONVD9RbE
         STKyJmjePQC+iZFJZlj7ebYM/1FxR/rEscsKtlOnr2OTTiRgOoE/8PrAOwYo8dNUtelu
         WH5jDS4IR0yv25RAVTSO9yexzdHbm4akZ6oPOMzFgZngY37VJXFJk1YItpaPE9veFPV3
         t39gLh5qYL/k/Ynzryfcu7XOed73FyQue7qUfyLXEtJsWcm+Wm5SqHm9ZY4NlHdXh6qP
         XB/w==
X-Forwarded-Encrypted: i=1; AL+hErGUn5iEDB0OnLunO28oQ62V2IEs/po2tHc9rA8/y6gUExYX/LsmhqxfYNMwswX6TM7hP4qZjY8=@lists.infradead.org
X-Gm-Message-State: AB4q+uGFrePC0lloPWnZS8n3NdFTO+WF0/4/ays9+LVLLVlTxNuzCaAQ
	XIml3wR8tFCvSvXQwURz+LgTnIeRPuj3JQgM5YCiFV5Dax26PXWj9hZpXxCHuJ74AR6XCWRqFTF
	mnmYpOMtl
X-Gm-Gg: AZFdTZcHWlATun+QbYadHm4sJDByE/LTsCMGa5cecPoVZ8JgUV4WCnIuC8cvpmAmLpl
	m/IZbtS8L9j2Q2eN7b2TzxXOKtcLITyWGPnXrQHS7Sh/2S58W4lvSJ6qmD2HCg6O0QXrIb3ThfW
	nXI3N5oOcBySw+uWN95eFV2QxVysI7+jGqUcmQvEJ5btTixcU0Pt035g3shAKz+OKw6mPy5XikW
	6DReFVn/KD6jWvuWPO/ZLzavB7Km+RzJ8CpjouG1kY0Q7X+kwrVJWkhoML0vdM1aoZKuwoSM1MU
	oK7Es9K+jnLcCtQ8t8K8BHfZhC+HYssNNNqP4Y5fbvrV4I511m6o/wz/LCAYsqdEFKnV5JHy3n7
	NhbnBsl+n8VTgeed6BF81iSrwm1lVJ+7WwPZG5ARAPIhC7jfhgpZuUbVDdSzOZs+loZX1vID1pA
	jYRnhEddp3o/42op/phENJnIQYSUYtL0b3zUu/8PZ87goMMXzUIQ1SsLKxOIXdjT1N8m8vhaRKT
	65FXGxDlJqhy9OPyccUCvRbXLNVv/eTzagUHgjWjSB8dHJQgwgP0neMCH8ROE4FBgx4SFkWpq1K
	HidEUXzQhmYO5SIX+oKQicjLEQcickoUw12tBN7LwAU9DFa1y+iQ28eLZiBBi3dfvrzNvBao42K
	mj/U2rQcCm4cHI9XQ9yeHZ3TGb5gptJnCrLSoTsgCaGHxhB9CvPxquSm6A8TYOJAjSKvOul+XbY
	t1NKv0D9Oi+UXiKoJkPuG0Le1XSg042mJfNVs949Yp0qiOnAfjJIj6BMI1G2AxAN/QumL5lghMs
	lBec7MQxRJSap2RLTRAxg1Wa+Y4tx9yhUY/yOgnW9kzpF1TVk3/eo5eRK+EZzaBesr0hszoxdY9
	mNtSmIaWX7a5ZJOQLX00IpFsd2t/MRx2og==
X-Received: by 2002:a05:6402:42d5:b0:6b8:7e86:3eb0 with SMTP id 4fb4d7f45d1cf-6d30083c55amr3158988a12.40.1798028508398;
        Wed, 23 Dec 2026 04:21:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:48 -0800 (PST)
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
Subject: [PATCH ath-next 5/6] wifi: ath11k: check the length of the extended service bitmap
Date: Wed, 23 Dec 2026 13:21:37 +0100
Message-ID: <eddc0bf9bb4602fe83643ca33eb1a3faaf058da1.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_044400_105108_C1224556 
X-CRM114-Status: UNSURE (   9.71  )
X-CRM114-Notice: Please train this message.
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

ath11k_wmi_tlv_services_parser() reads four words from the array TLV of
the service available event. ath11k_wmi_tlv_iter() only ensures that the
TLV lies within the event, and there is no minimum length for this tag.
If the firmware sends fewer words, the driver reads past the TLV and
takes services from whatever follows in the buffer.

Read only the words that the TLV holds.

Fixes: e2e23a791745 ("ath11k: add support for extended wmi service bit")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..7c39f712083e8 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -8159,7 +8159,7 @@ static int  ath11k_wmi_tlv_services_parser(struct ath11k_base *ab,
 {
 	const struct wmi_service_available_event *ev;
 	u32 *wmi_ext2_service_bitmap;
-	int i, j;
+	int i, j, words;
 
 	switch (tag) {
 	case WMI_TAG_SERVICE_AVAILABLE_EVENT:
@@ -8183,20 +8183,19 @@ static int  ath11k_wmi_tlv_services_parser(struct ath11k_base *ab,
 		break;
 	case WMI_TAG_ARRAY_UINT32:
 		wmi_ext2_service_bitmap = (u32 *)ptr;
+		words = len / sizeof(u32);
 		for (i = 0, j = WMI_MAX_EXT_SERVICE;
-			i < WMI_SERVICE_SEGMENT_BM_SIZE32 && j < WMI_MAX_EXT2_SERVICE;
-			i++) {
+		     i < words && j < WMI_MAX_EXT2_SERVICE; i++) {
 			do {
 				if (wmi_ext2_service_bitmap[i] &
 				    BIT(j % WMI_AVAIL_SERVICE_BITS_IN_SIZE32))
 					set_bit(j, ab->wmi_ab.svc_map);
 			} while (++j % WMI_AVAIL_SERVICE_BITS_IN_SIZE32);
-		}
 
-		ath11k_dbg(ab, ATH11K_DBG_WMI,
-			   "wmi_ext2_service__bitmap  0:0x%04x, 1:0x%04x, 2:0x%04x, 3:0x%04x",
-			   wmi_ext2_service_bitmap[0], wmi_ext2_service_bitmap[1],
-			   wmi_ext2_service_bitmap[2], wmi_ext2_service_bitmap[3]);
+			ath11k_dbg(ab, ATH11K_DBG_WMI,
+				   "wmi_ext2_service_bitmap %d: 0x%08x\n",
+				   i, wmi_ext2_service_bitmap[i]);
+		}
 		break;
 	}
 	return 0;
-- 
2.53.0


