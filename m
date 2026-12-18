Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AED0606A698
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d/QkZ/Sy;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bYHs0b6g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=65eUjb8gLPMx68UrjN9hN9J9XsIqSKU3U56zQA+7r1w=; b=d/QkZ/SyzlSQ65
	RYiqXRmjzRdXIxYg7PqVpYVydgEy7KYpdz6rgz/BHeNX93RmScX3JRGvt63WWhIUvHdKxuujGqCJt
	Nklkom2MMEJ7hpOqE7/uo9QXK6VLx4a5cC8KviCsoIrKqc9Ek2dwHLsyCc/s1YVidhI6+ZJ5ZyFzK
	hswHYF5efxcz1ey76FFT4uBuR9DsbMi8u7+lU8eWkD3gGtNqQXu9L/4fjS6h/goLEBpPhj8mh6ky2
	6XnDzrartV4wP4cRmTLHaOONsgxe43psrhE85xqCZeprIouId2runCcoaKw2rsno0C6MW0nrWqpK8
	LD558xcZs9/oHNkq1cxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWB-00000002GpQ-337w;
	Fri, 18 Dec 2026 11:52:59 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWW7-00000002Ghn-1fnr
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:52:56 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c55ca0025c1so324220166b.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594774; x=1798199574; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=65eUjb8gLPMx68UrjN9hN9J9XsIqSKU3U56zQA+7r1w=;
        b=bYHs0b6gjuJ6uk/7hXwT9NTcriuUBQCNKb8aKRx/8VeVr8zYy7hGRX74TG+U7ylO9s
         jy8widUZYE44nWZ7G7prmSk83VaeCiABjjIxvFYmsTBOA+0hleo+AttVs/ZOqWP8BInV
         jME781A3tWCni6EQrAZGM/7Acli6dkFUtrbS3lcECVIfHz80zufv4MnxL5DrGMfSvqgF
         /a6BfNqRvnQ0jqCuH6WGHbD8HLruKiDRKAsrzFm4lCxCVEDbKqPc49kEw6OawGS3R08a
         J+JDXcuuik0f6aRWZ/JZSjNo0gsn+ZeUFebvwVbSC5nJ0d4lMNuYoYgcAD/WIpmyhtPn
         D1rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594774; x=1798199574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=65eUjb8gLPMx68UrjN9hN9J9XsIqSKU3U56zQA+7r1w=;
        b=0KKnyWMWrPxcCjeuo0/4EgLjIWV8mIvRpgyMX9nHnpAlPC3N1hGL3pP9Ix/iAwCcLX
         tLdpUgevcj1SK/TXiX3GJtTteETyZtbIX4MqzWw+AyDi9RmfbnfjKMY2NJHVfgqrZCAx
         F6uF+WY92V13VEBIos4Y0PmZWK+2Mwe/BH0i32o4gV3SC9poatPE5mzHT2O5fkvjgV+D
         QFJVROyXWbJLXxzGfnm24nwIlNxihYQfnX2XGcHyVpcrCEeaCPrNFUHPGyW8rZZv/50Z
         +lZ7nlCQ+neFvTJmB40Un7Yle02aCsamG51/SO+If0MRueCEDmPJF8+H4aNGzHwEDPzu
         J/IQ==
X-Forwarded-Encrypted: i=1; AL+hErEMnTlqJXOnXSfd/lwt97xMtbVVnSouTdDVB9gAvihsyE1a655p91cMoXwkFRqhICWtAVOHbu4=@lists.infradead.org
X-Gm-Message-State: AB4q+uFllYqGgOS0EvlFes9D1lJptDaz9OqSJZ7SFOan+MRIWeyqzawd
	dUf/8ZlVCDinDapmWO9K+ZLQmIu3aiWTDt4lxH+f/8NCLtMN7JiQDZhZySEjk8NwEQ==
X-Gm-Gg: AZFdTZcr64sTZBhUFsPADKAcIMMRGvm3trysCMDD6DTMqTnYvPt4wQNKv0C2Vw8GePB
	HDO4dyqjmw5AiaoKnUIy1u3206hjPAHRUaFdMdXR+YHE5iplQghlhW+Kikw5rPhPNrj9cVrUa5s
	IBANvBOuS1RVYXgxdFItTokNr06Ht5/tZLWS5y0PS3Qyocy8uB+ppRiK8H7YQ+q8iMcaV9DCI5p
	TOpzbKXkLE0QThE9fnBwehjjbQEwpBfkjYpfV7G3JV002qe1eFu4n7w2O8GkYxb5gQoLLBpXxdB
	HB6Zu0vrQ/sNoKgq/hBRw2y/ZeBxysQRHHzixIUTjvHYSEUeBef/cIeHZDSUEFplLJ7FElEwwem
	SwN8AFfIXZfh9rhRfa6tLj7SVhK4UKk+rf6Ju6UegR3gHxuZjydxN3R6kb0rCWect65+EfQsRS6
	k8jWrhx5hHf7V/4Z1U02GWSCupD+/56Zv1eCz7xT8Ud0qDR+7V/7TI9w4blfi/nKMSF6VkuQ2iR
	bF2621MK3TF2C0qeJ6vu3qZWfKs8nPJeUEycvS/GpvxL2l2876Vcj0xw1znXw9N63TljZx5S2zq
	dHbi+kNTXuxYBKLwn84s2Xoie7rBTrtHUha2L2adBJwtfMYC5bgweP6dnKjSCtVNAkJ7expooqJ
	/IcYYcQpk7sB6HZwP744ZxLxD2IMZnAb/bqrZEI1U3AJR7jDVGrdUays7bDjjNBrRS8ZzAW1Ql5
	SjLsXcMaQqOciULZHSGc+lpfviQl6nPlPrbxwbcdXbM3RX168jJxWVYOyjvdNZf2k+aigVtYIMo
	uuVMaUrFnsGbzZA+EMJ0Avql02VSZiMcc6qbQm8mFQRqoSTjYQIAiJ1XRkSajlnidrvNvdYqomY
	YziN/0YNt6fUEhuAe7TfX5mFazM4uqpcmYI=
X-Received: by 2002:a17:907:7291:b0:c51:5589:355f with SMTP id a640c23a62f3a-c56a32730c1mr336480166b.5.1797594773714;
        Fri, 18 Dec 2026 03:52:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:53 -0800 (PST)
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
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 2/8] wifi: ath11k: skip a TX completion entry the TQM or firmware did not release
Date: Fri, 18 Dec 2026 12:52:45 +0100
Message-ID: <20261218115251.1475297-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035255_481119_EE6CF03E 
X-CRM114-Status: GOOD (  11.72  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_dp_tx_completion_handler() takes the software cookie of every
entry on a TX completion ring and removes the frame it names from the
TX IDR. Only the TQM and the firmware release TX frames, and
ath11k_dp_tx_status_parse() fills the status for these two only; for an
entry from any other module ath11k_dp_tx_complete_msdu() warns and
returns.

Such an entry is not the completion of a TX frame, and its cookie was
not written by ath11k_dp_tx(). Qualcomm's open source host driver for
this hardware generation (the WLAN host common tree on CodeLinaro,
dp_tx_comp_handler()) skips it before it looks up a descriptor: the WBM
reports internal errors, such as a NULL buffer address on one of its
input rings, on a fixed WBM2SW ring that is also used as a TX
completion ring. When the cookie of such an entry matches a frame that
is still queued to the hardware, ath11k takes that frame out of the
IDR, leaves it mapped and never frees it, and the real completion of
the frame then finds no frame.

Skip such an entry before its cookie is used.

No firmware is known to put such an entry on an ath11k TX completion
ring.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 5b357a7f1d1f5..75330b6c5725f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -728,6 +728,13 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath11k_dp_tx_status_parse(ab, tx_status, &ts);
 
+		if (unlikely(ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_FW &&
+			     ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM)) {
+			ath11k_warn(ab, "tx completion from unexpected release source %u\n",
+				    ts.buf_rel_source);
+			continue;
+		}
+
 		desc_id = FIELD_GET(BUFFER_ADDR_INFO1_SW_COOKIE,
 				    tx_status->buf_addr_info.info1);
 		msdu_id = FIELD_GET(DP_TX_DESC_ID_MSDU_ID, desc_id);
-- 
2.53.0


