Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F91606A683
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 13:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E6gECySu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=PmrBgHrA;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YUuHJ6EE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fB6vTq3UBknvAsu1Zw2AyfoiCzua8jSasboKPYh6ycc=; b=E6gECySu3FzzXb
	jWY2VErjaUxIU4tymfXAG3mFTf1rDVu0tioS0fuWP+28tCiHdUvowULAwG3P/nYRk3Dc4nb6ijd4b
	pZg650wlww7Anv0tOE83GwhsJ/bYH/msKx7CBWDH8xt/hsP0CdUMQr5pvYFu4OCkN3qQOPGRjHyK1
	xl6x2TO6sZ8CbyVnyhCBVHBCAv9nwQWYjGcVffQeXFl02uUeITqJKQDJqZ5hk7OVbPn9i4MucJq8K
	b82BGL8IoxZATHlvlUKCoFoX8kBQ37hmzaYmM9sSrQQx7lNgThMvKelO+tMM9Ib/OXgOpqYQlJvSB
	bMOiMqk9m9CjGLmRTumA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMN0-0000000DUFT-1hV7;
	Wed, 23 Dec 2026 13:27:06 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMu-0000000DTwN-3Etl
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:27:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=fB6vTq3UBknvAsu1Zw2AyfoiCzua8jSasboKPYh6ycc=; b=PmrBgHrAqPZQ62OGk7JXIdxtmj
	aahMjGUy48QhQJ6VfPDX9CQCGUkhY4nvwUB1uDq68xNp2ITY6V5tlhIXdXZxC8+/g0gt+5Awof//k
	8Mz9nbZOIN1ODFjK071Lyw6nP2JuhMazNDND7eX6uvY2A8ZJYkch1LI/2PlQI0D0oUudNsohZXS7Y
	8Lv9tqqYa3K2X/W0MqLQHtbMBhJ9RV8GonN2kgAMRrNQYlmIFflgtiGvBQC6ha2evLefPWxO30HXS
	5vMYq6aaNSwz5A8N1hyAdA/MmNC+gRl/WwTCX5gnYDIrHnvlzJZ9PU4Nlsm6a0losr0L9yPM/WaIP
	soiL5jRA==;
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMp-00000008LYx-3C78
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:59 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c5690bc00e9so311124066b.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032414; x=1798637214; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fB6vTq3UBknvAsu1Zw2AyfoiCzua8jSasboKPYh6ycc=;
        b=YUuHJ6EEHnbJsEftvmcFBtpk3xLqo3mRYbrw7+6RI2etLH127o3DVBGZLwqtfJppFQ
         gGcF5f9aWywSjUEPqs25N797VW2vNitIuIBiXlh3AD8Ax2Hcz8QLdsBBkcvR7clDau2J
         XYUEgTysm/E9uTpGOIUv8+e6Sbquibkp+JGQhLWP2vklBsqhNKkIc7gGHECDCNqg3v3V
         4qMlpCBS4x51mOxPGjrPmaitpCrf95U2WYERp29Jqf2gaQFER+ZSwgZTAsLri13cSxjE
         OR19cBawytJz8NT/ElCEkLNY/spDGyklKd/RaQCKTnR8LPv6JxEduvh5S8dYaxb0Fd4H
         E/Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032414; x=1798637214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fB6vTq3UBknvAsu1Zw2AyfoiCzua8jSasboKPYh6ycc=;
        b=tTJJqbYmqKmAcKJgk7Guy6QVsV3Ok7mDqlZw53UtWUorUI4nqUvm/ycYPXunD8gFhc
         FOXG3MfqRmbrIuWeyqyUXzyEzy3WwEcYwKxGHA2PvEOofC1qsll5yqu7UkxKBA23GBDL
         9aWFWgSwIa2tds8VuQcF5PxoXjkU4kJIqURl0suJa/Q11Hl8Wm6h/rphJ83HNQ/xhsue
         Fo582cW8YtNn7Dd+uzCQ4c5ZqEw4wfh40Y69HPzbA1F91ps/2t1+Apqoz0OaufjiSVw7
         OK6LP/Gghzcw6dnkX2SyTEye9Fg5ekfVt7qh9qkadwKiIbwqT+03COXF2e0KAw7GW5p9
         g8kQ==
X-Forwarded-Encrypted: i=1; AL+hErGR8WDJg79LvDalP+WDPuhuwaU+flmxnGIXHDTRKMFaTO1kDXTm6NbqFoT3yfv07q7noZr7N7U=@lists.infradead.org
X-Gm-Message-State: AB4q+uFXmo6WHf9kFryJ5NZ31sWp2e9SQuD87uebO5HBp1xZMzIAJrv0
	uhcp+XqpH1kYy75lVB80Q5oE6nU17tZOm0/6vIEYAWJRnLxuRxJwtihlWxGqHghwyg==
X-Gm-Gg: AZFdTZeSlxEwRkXZqQX0K0p73zPX7CCel7BQwznYHBhVqE0TIvP8wOQQlWxRF6MzpQj
	iyaZUDUNfGyJZslJ1jxMFqZKFmRHCtN0lYAi39VbpgLnGYahdeKekJHVH89506qSTdf9mWdaIji
	U1h1vecbCoHKdZ64yTppAnvPgdxTw8B457+E32sTmhbKPb4noNQPKbCcfkwLiAGv+QpabgW2dql
	1tqZ+p1byxAF/JUrq/Sbt0gxR87L3UHuWiTOEL8gaiTR9fi0mJqXNxaVhxC9+CMrvHgK9jGfSTf
	PFbtKRUVZXHhOJ6aLIEcPpcGrsNI9sfi84PKqZXohIW1W5nfQ4P0kWq3Io6ewjgisX8gJoZdt91
	bSFtl8tWzcUmT9ydf4BV7BvQwpAYpc1sFSmU7ogzm86989KXOrWjWEbruXe7oO+gogc8QfM8F/R
	fm5H5Q4+IMd+ppIfeALTN9OdQJ1YMylkBFwwCBT/+oqqz8nykK4UsX0X2rgLVobZlGTP0Kw7JZh
	UeLM13Sn02AgJKbMCPG+euElG7F3SK2pvJ4wc09becnoPDaYUClErkWmLQBBThPh9CxSpPLNPen
	1S6cxxihbmDbYeApd3UmfBs8yC3ThyJPA+f4wGsxhX3MEHnxbcWsvHZwWXqfYjSDeAQnrDeR0sw
	bPaHUvZTQAaaqjyamr9U/5Gr9Nk5Qcnidmi2qJkwqBqP8aiYJ7Z5N8u+lB/Xn3fvWyXdcg0oy/X
	4uw3XNtO6pIAEJEG4fujTC3FyGZFwTKSp72XkT7DJ7yXx2qucSy6wxzQiRp24Wk7PQZc4+y/3OW
	OOv/YA6hfUCqSHRfOA/xJWafbfJOu5y6cc8lua6GvHC4T/mTMbdi/+yxCS+hv9qH0VM9vSHRmj4
	s75zPxzcUo+eaA6b8EVaj5Ll2vyzZudoH5o=
X-Received: by 2002:a17:907:1805:b0:c55:8652:d131 with SMTP id a640c23a62f3a-c59ea7bfd06mr399704866b.10.1798032414282;
        Wed, 23 Dec 2026 05:26:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:53 -0800 (PST)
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
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 14/14] wifi: ath12k: send the queued management frames of a removed interface
Date: Wed, 23 Dec 2026 14:26:33 +0100
Message-ID: <308ac0e6f489868bc754f4724af9e1ca8e2ac6a8.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132655_805592_51CAC033 
X-CRM114-Status: GOOD (  10.21  )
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

The frames of a vif stay on wmi_mgmt_tx_queue when the interface is
removed. When the work runs, the link is gone and it drops them, such as
the deauthentication of an AP that is taken down. To find that out it
reads the ahvif, which is freed with the interface.

mac80211 no longer transmits on the vif at this point. Flush the work
while the vdev still exists.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..d04cf2ab2a8f6 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4420,6 +4420,7 @@ static void ath12k_mac_remove_link_interface(struct ieee80211_hw *hw,
 
 	cancel_delayed_work_sync(&arvif->connection_loss_work);
 	wiphy_work_cancel(ath12k_ar_to_hw(ar)->wiphy, &arvif->bcn_tx_work);
+	wiphy_work_flush(ath12k_ar_to_hw(ar)->wiphy, &ar->wmi_mgmt_tx_work);
 
 	ath12k_dbg(ar->ab, ATH12K_DBG_MAC, "mac remove link interface (vdev %d link id %d)",
 		   arvif->vdev_id, arvif->link_id);
-- 
2.53.0


