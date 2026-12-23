Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 105E9606A333
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WTjxbvqd;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=f2NWr6XI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=; b=WTjxbvqdaAknLb
	PT5n9hlbCzEVD8FJiFnLEAnWvtf9n9A1pZifk1IQd+3Q2Pu5RZ/JbCQ+gJDNCiMdj4cojYJ+XIXkd
	k/E+neQ6dfLvWC1uXAFX4PQWRWgK1H9RQAAut+JNd/BWPtyIS3ndBMtR7SQ6pkcD9b1vYzgKJ5lmZ
	55/dNNUhWZ1yB5ta4nQ1Xmj/CMGYDak/wI3laKrfM/WC1shsjnP6KkZslOF2eqLDBZeZ6MvyMiJs1
	cMMwI/ui6u3OFpYvmMJRl/JJ12UzRrHLovns3A/9l6EEvlErpoVdEQUYWvu+MHLmLPMaeEYtL57xw
	k0NkKPINZHWY2x1kD5iQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRL-0000000DE0v-1O5i;
	Wed, 23 Dec 2026 12:27:31 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR3-0000000DDZs-0plt
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:20 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c55e785b41fso286873166b.2
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028831; x=1798633631; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=f2NWr6XIxWw6kW7pEmYIMKen4f0ivrSCCJsTUQ0ppE3lCBspqfvOjbilxsZrqBkIpZ
         3ly/ThxGPVvv3PMYxFP2fYLEkIRnC5FN8CcOrw4jroQNRN5GWU67w3khdbH4YVK5Kzqj
         G0bnCZKSREcg6DojYw594OvTVkLYvZnXlqWcE100e172DcniyOPvkEMzEu+T5TjfZA3S
         ZtfrjgBNDL/ppMEEq3en5CclZnENv0A9acWmuc5rHDlrcvpgUnV3+Eq1GEGuokOq5e00
         CKoLEB4D+QSdfg5wUdnH7HDVkg0AD1eCNno6aK4NXWvA9EZ3WKXR+MzoxMD8MFCxoxcr
         /kAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028831; x=1798633631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=vcEPVYiMeE9haM9zTKXzuXioXCDK4DXoahCZurJmDHagBM4H8qsOTsfgih9Y8Ufiwu
         xFQnwz7zaqabvezVp2jbRHhQCAlpQJDk0aw2jXMyCtmxn9C2NxGPk8s8J5n0K1+2KXe2
         uFtENQ3ogO4iSR+lSz2H0qSY3fgxRb+24Ub3xSLOa+nT8qZMV96Zfb+j5t5xAK1OGkk/
         KliaNfWYpFb9NEzMmJXRA/ki6CIYAN6lGPS/Lbz8T5A1lOqfhmnAVmo/ORH5cli4pSQf
         2WLE961wl8w7P0SzCrl53ex7AH/GkBc1xUvZ9O+rPar2vRklIm15SQVYNm29K6RBQfhs
         qd5g==
X-Forwarded-Encrypted: i=1; AL+hErGjDyNoi+G8E1Ee1BvDbqlqYrR/j23mDwZ452augC1akvlD3DxTYxYy0dHCmV/gkUEz78N2m00=@lists.infradead.org
X-Gm-Message-State: AB4q+uHr5W/sAfjMIz0UO1qIgzBAeUs3vCbIKQ0SWASN6b2tFBeCiVK4
	5SpU2g0YedLDR4kg30QnzuyC3Wievy+Se9wOWuEVVW4Ft8vekkACehCybAlNj7PZ1A==
X-Gm-Gg: AZFdTZdYkEqulxykD6G3NsTgRNoL/x5DykYkotFFL5/Wu3Dg08CyULHFBw+t6L9wlO+
	5s3bXLMEdFohe4t0pID4f2OYM5t6SVAEd0kmgIKfseY+gzOAJn5xcEI4iiB3I4KSutkEpA7DNXk
	FQKb2dtIEY7y6nM74DXbKaZRayZ+wuA4M6JTFlNkQWbEn9cQgnp0jJbMiZIjnYH85zf1tpCc/Vw
	EsT5lQZPwuWT9LZC+khGyAUtznPNXlBJiY7uHZuJ1klfJnaKAHYKpgvNVDal57ZBI+lX358Ahjd
	eWYyyzOwKnI1qOnSUD3g46yFrlJDyQNAPg4IxSvZZfGbkC+Bgfa0ABnEyql12UvY46yNle6YMYB
	pRSKtlc1Cs/uLT4gtpB63zuaGYhwEvSOw6Q4X73KBZb9JgD3HVhADb54XxZDOKmJKYNIqJNlQqr
	JpElXAtn6AkzfI81FewGECdZc2z8wmjxZ5vq2g2Nw7jlQglZYN7aofm8youKNrTzDxPl4/2kziw
	FGdSUEoo2manNzQP0ntoLpXqJjxRPPXo7JlPQDmbYrXti6vY6E8B5UPD/MC1DVkah2lb3EFHG9l
	NJ9kd+lnnMrXU0i0IzzaOpYZ5ZRQc0ovMHy4rt3Ede9GxfbbDAS+kToef+Y1nleA3vOxd7a/2hL
	g5R/UnnZBTIcd8APSRuf8bmG86JiZnfgeEta52n4btZVfC9yvxJU3IdF4BdkeC6LcCONSX2i4ym
	gCba0rPNTGm/8AvordUE9PjQ/UtgSwoni8PqxGPsrlGCBOtRfreW1ALFT4aqzv03jxnGmUakVal
	7kDzBpEVhTyQS4ebgZEi3iBmd/s+uiaSZW67Wx/GeDUnP2fNN7Ltk1n1aUFJEPtpZcOlFGSiq4R
	FGJmzcATYNL8DwBG+BL452sOlTZKVpEpWg==
X-Received: by 2002:a17:907:9281:b0:c55:677c:aa17 with SMTP id a640c23a62f3a-c59ea80ccddmr366203766b.32.1798028831276;
        Wed, 23 Dec 2026 04:27:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:10 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 06/12] wifi: ath11k: reset the HTT stats types above 31
Date: Wed, 23 Dec 2026 13:26:56 +0100
Message-ID: <6c3ef0bdaf20ef3867353067cec9298b64463e77.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042713_285159_7F577EAC 
X-CRM114-Status: GOOD (  10.26  )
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

htt_stats_reset accepts types 32 and 37, but shifts a 32-bit one by the
type. On arm64 the shift count wraps, so a reset of the PHY counters
(37) clears the pdev error counters (5) instead.

The firmware takes the types from 32 on in the second mask, set it
there. WLAN.HK.2.12-01460 for IPQ8074 keeps the PHY counters even then.

Fixes: ac83b6034cfa ("ath11k: add HTT stats support for new stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 018902d7cafcc..1c1a98763537a 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4867,7 +4867,11 @@ static ssize_t ath11k_write_htt_stats_reset(struct file *file,
 
 	mutex_lock(&ar->conf_mutex);
 	cfg_params.cfg0 = HTT_STAT_DEFAULT_RESET_START_OFFSET;
-	cfg_params.cfg1 = 1 << (cfg_params.cfg0 + type);
+	/* cfg1 selects types 0 to 31, cfg2 types 32 to 63 */
+	if (type < 32)
+		cfg_params.cfg1 = BIT(type);
+	else
+		cfg_params.cfg2 = BIT(type - 32);
 	ret = ath11k_dp_tx_htt_h2t_ext_stats_req(ar,
 						 ATH11K_DBG_HTT_EXT_STATS_RESET,
 						 &cfg_params,
-- 
2.53.0


