Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAC1606A333
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lmsztUeh;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aFtMZMkj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YOBsXMxtaKxO1cnjHLCAKy8P8mZaJOpO5iONEc+joSY=; b=lmsztUeh+cxzlf
	uhgG7LB2Z6HdqWVPJ7M9TcvEnn4e4tBLJzJ2lv2BXUK9BS1Fa+7wrbfk1VpERy0GviEuV700MTnPT
	9Q+JGhJ6BCpXpeD3Qs9bgDM+aDKeylJlgZ0Ju/AZ/i4kSNBlFmKkoZZVkWgPU3f9ZfZTOv8CVNa3M
	si5n+jFJFQeG/EwUrKHLLVcqvHpFpkM9TcDTWmvzWV0l/YHpkVW2e48D6/odgmT6gdEX2Ds0PdAfr
	RmTPfznAshKvZPZp31p8oxy1r+vsIAPnEVK+lmw7+Za7F/wTh6RHAEh2M9WDu0xJurHon42GLa8Xr
	drdVOW0IX3pITDsB1R8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLkB-0000000DMa4-22pF;
	Wed, 23 Dec 2026 12:46:59 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLk7-0000000DMZK-47r3
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:46:58 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c59b602888cso286295466b.2
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798030014; x=1798634814; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YOBsXMxtaKxO1cnjHLCAKy8P8mZaJOpO5iONEc+joSY=;
        b=aFtMZMkj+xSvMxlsrHuxKUB62gFz6PZ/A3fowjgE7dzavRacn1D0T6u4Qmv42wEzTz
         9J6AzbeS7TRF6Z+pruPLJlzBu1fhLQtgrh42adt8irFFRVknC82yHEzfhEU1+hYf+qfG
         cZqQPJJ+bLVgaXq44bNLr8GPCuxWJriK+U2YpzlgGWKt9V8QGI9jhPjh97pVUS8uvKP/
         d82/EqcDJhabuvMS12oL9GQZSauzkD4sPwN0MjyR2NXtMF6VvDyJqjEKFvad1mUugkW7
         G8aXKlbTG+brF2lgXxA+10L+Eg39liBaEXa9Sp2mIJ+F6Xjo6IB5fdfQg888ZaLaU/W9
         ZS4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030014; x=1798634814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YOBsXMxtaKxO1cnjHLCAKy8P8mZaJOpO5iONEc+joSY=;
        b=vv10LxGrdpFpNPG+5jKR0MJ/BVLJ1QpSJ2rjOkuXBPv7BpFrYR4VodS3+xHUk8mJHO
         8nbs2UEUUoPawQQ0CzYWASz2TJKcJ5IjjJatIRi+BbLgHdnc4MqCw9QuxeuIi1bcZyOB
         9SQMaylHJlDgZKB5mvxV8Q6MExxpFsuo+92RRBLOWJbJwIKNVUmw0AlVwAfCHGiMvWbr
         JH0S9hjFbHH4eSaogjM2gUHl4jUBb2hvzCn22JrkYHY5QooyYlripwVOnFZ/+eHnDcnU
         pmhMAqQemn4O/RmtexqyvjvdMQqSWZ+n0N3Za092UUv36Qppk3ZHW18QVpQpSaYYR9gn
         P8gg==
X-Forwarded-Encrypted: i=1; AL+hErGnnwITpNxAHUwTe1rMmUEuO4ngS4ORCyFj+OhoXM4+geucXemtigTMOvXELGgZgQUSXLnsMAg=@lists.infradead.org
X-Gm-Message-State: AB4q+uE2PUn2C8xbjLKXPccdHPKR7wOeoF+zAH8+NiysX2EIafUY9+bB
	J0gMMwgaU5oOTKsxjOMJ0AM2dig4LFQPzKW8EDICTXof4UY831tPXnuEf8wWCXmPn/xrBvORoGl
	lxCrwDAGe
X-Gm-Gg: AZFdTZdQdyOYHbb6x8SfV34qIsStAzg0NOy+kUKh4Icl6QnH8Z5m1+WdsGNkVX3+Nhl
	iej5unHakqUP6g26U4GeNc0xoDATJddmEjZEM3E8ajFUw4jMYF5HtqHOuZzxxQCShLA4yeSpgqC
	ZcfQTVGI5t/Ftxw6rgv9vdzMmUBQtHRyHPUFFr4qQBNBxV8yvCNSeehFMKEcMkEQqn7F1P0M0bk
	hkU9ghDKJwaqBqa+phGs9qi/5Iw1fR7bFSdnTR6pnMlJPv1ouqmqQ6vKkYscGMm2uBv3ZiVDw+4
	24p3HUcYgs8amdmHoRJHNdoMh43FvTZnEKq09hgKoZXfAuIug1MSqwn2CcTRKjKHiwnK8tOg8KT
	FF0P9qixepcWsYL1Kt7BkdhgQsFzL5KCP4wHU78AukdDnHQC1oWcyC523RE02eb5bNAKI4i/c4q
	VtIo7sFNVB1z5aXbMpepJtHD87X/LE/xQztimRSgrSJJHz/6/Cf3ZrRIKEBPRx4raSJuMuFuUk8
	6NTTziJLmCTrHF9P5nzCDZy21eB50GS4HWaXsyG7Uc3las0IjzStJkon52tt0TezP8rZx42L6db
	mpQUMnBV21c8I5g5Mz4swSzy2IxhiBVOhhRttpcvk7ERr95Q3pIhk6Wg85tidXKJ2X1BOED9VOG
	DUGZRi40gMtRKyNnnY2Ol5KrhI555yRWxN5jeNvCF3IsOQ2uz8YMJliXck1Bxufcx4qe7zXSug1
	KYtFx5weujvjiFedItUeh98lXHOu4MlxwjCZ1lYPmPkgIuf9pC9YK+MS84gFW+a1Q4/eD9lT2vp
	VF/UuN4HSXlLO/ZBaXJCPHJ8kpncVQjLlR7UGqqiBgavUJPDIm+Mm9QhFHQYnhcJX0ij5AEJioE
	J2fZhKpe1XECSmkoeob/QTPZUX1VL1Bq6w==
X-Received: by 2002:a05:6402:450c:b0:6ba:7bee:e0b0 with SMTP id 4fb4d7f45d1cf-6d2ff4f0375mr3428542a12.8.1798028501039;
        Wed, 23 Dec 2026 04:21:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:40 -0800 (PST)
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
Subject: [PATCH ath-next 1/6] wifi: ath11k: shift the receive chain mask by its own offset
Date: Wed, 23 Dec 2026 13:21:33 +0100
Message-ID: <481cac2a4af720f2fa47824c4b9876c9aa28ee8c.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_044657_341491_31CA570F 
X-CRM114-Status: UNSURE (   9.81  )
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

The HE receive MCS map takes the mask of the receive chains, but shifts it
by the position of the first transmit chain. The two are reported apart by
the firmware. If they differ, the map has the wrong number of spatial
streams.

Fixes: ebf82988f844 ("wifi: ath11k: generate rx and tx mcs maps for supported HE mcs")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..3ce0dcf90543b 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -5953,7 +5953,7 @@ static void ath11k_mac_set_hemcsmap(struct ath11k *ar,
 			txmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
 
 		if (i < ar->num_rx_chains &&
-		    (ar->cfg_rx_chainmask >> cap->tx_chain_mask_shift) & BIT(i))
+		    (ar->cfg_rx_chainmask >> cap->rx_chain_mask_shift) & BIT(i))
 			rxmcs_map |= IEEE80211_HE_MCS_SUPPORT_0_11 << (i * 2);
 		else
 			rxmcs_map |= IEEE80211_HE_MCS_NOT_SUPPORTED << (i * 2);
-- 
2.53.0


