Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8CEB606A336
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 00:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M9DTWs6X;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fWWuBLOj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7MsCo1+DCwCcuzhhztJsd/pNnFPXupIPKI45uQWkpXE=; b=M9DTWs6XhaTvaH
	0cTiUhGwX2bhkS8Dp6ND39tjo6XdLdVN9u6iQYnSzaW1h1JGNSXOszvwQ1ZukGWkyq8KJPe1q3tnK
	jYhuaM9I3bRoFqK4xBVccFIvWEdBk1E5Kqs9mCZKORwPKWRHEuEE6t9ZvYFMMgjGeN8lU/v1plYsY
	Xcn65WW/s+IPdeWW/gnREt2Y8b+hM/+f4shvzTlFX7yrgg21EDP+S/lRkbZRVWBdeQDaEwkPShVeH
	mNTUCT2Pq1FhI2e1R2Z5NEbZUF16pJuY9YGmS8DLVrcl/ME/27plfZUjhq8a4kkv9xzPz0b8FETHp
	1+tzR483l/B053UxYKWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAS-00000003oBp-2OjC;
	Sat, 19 Dec 2026 00:19:20 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAO-00000003o9S-0zHQ
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 00:19:17 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso1782904a12.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 16:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639555; x=1798244355; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7MsCo1+DCwCcuzhhztJsd/pNnFPXupIPKI45uQWkpXE=;
        b=fWWuBLOjSgFlR3VJX7npf+48bP6ayDo4NPZvAMkw4Jelp3E1vIrHPFCqYO1j5KwBFP
         czSeJEqSspNRgiK8TGzPWLb6MG1xP47Mmxo0OgRZFHDP/AqrJR+sivFpbtQkXfUzXDqJ
         DHDUoQdczHom7bQTLnb08aEkH3L3rjPO0cvusdh+0Wxw2rktyoJOEiyoO9CLf8qVW/MS
         tC77GGuJkCp1onBHEqtDGn84DFJ0omDUPTZaEV1i5rSn2ExgZJwHD7DtKNFlOaHusDIY
         qmKEqqYA6ng9SAPGbG+U4nB0NGg+DlYMt4AJOnVl3dW9O+553TU3SNQjv9Sws8W5Pl/A
         Pyjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639555; x=1798244355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7MsCo1+DCwCcuzhhztJsd/pNnFPXupIPKI45uQWkpXE=;
        b=YLsArUo7zl7vNOmomAvtaP/rUOiXhJuypqKzL0sd6UKsZx/1OMHGqtyXItMSA2JLDN
         +e+k73NhiwgJ/+ZrbxbC1ubGHZvPqxyYeBP8MTllNTlCQoyxdbUGqCMnuUa7/bA2tvuN
         68ZjTcmdw8EWPD4WWvBQK1GUr9N4Zi6X00aIjnpln5mS7rByFanjlzo8jD8E8JrlzFUB
         xzjIlvfIssWlchJwe+cJjv/tzriQTq2FXYTTLVouTNMrnIJVV9fGgG99Yk2UBg4yOlOS
         2udoh/K/8PK1SA9d77MhIrZYMFg2zxOj4tmGwQd3sN0TuEbTCKStvjsL6ZTceaBl3nRp
         3mDg==
X-Forwarded-Encrypted: i=1; AL+hErEelb5ES3G9JiGOAqi9GFEypPmi1MnUqusTpwleAV67kAdgZlFJVTUoJwOBQinihHg8JLrhDMI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEogNjz3hJioC9SOe/dloc13vTmnQQH2uEavmPxbGFFRgiBGGcQ
	MxtdEICQEGX00Y1yaQVvNY5lMZzmMXASfV6z+1Sslbjac+2t/2gBSSZxIviXm+xhaw==
X-Gm-Gg: AZFdTZdMJAjuLxXBFQh0yOL0MIA1RjLIuizadZyh//SCCBCNPVrbnUNPhPdWNpCFFY1
	bfAnEbs7o1SjYAxoZTCIo/dlubaoJXWxpVsTr2qg4YcqfNg3cdZDSOiQq3vkpcAyXI1c7te+fIo
	7yzOAyE2vEclugSTO8kLCx5ST4ml4eTU/FTdjI51LZoglIAzynuQPLKiF4FohRye/mBKjo8XHVR
	haGIn5Vjurc4UGNJ61iI34Y5nsg06QSwfbdC07A9KYQ2R2Fr3BNrfQz9r+DoHVw27a86NH32xbF
	wdcWV9AHlytpmeMU4g5RFhpUKjCOKYaFqNsCIMLTUPIL/m2BoxO/jD23HX5H7+uHrPEx97wJdr0
	oxl2cbrGMHAZSGTtME9yoqH8TL1MV/U8dcjFNaQ7yxfP6epx5NJBInTVKhmboEMdbPUkXs2rlXw
	qqZwNhR6PW354NJz84kHimpZQG5VAdFeykwH63gSoC/dcUJhnF+KJ0OV/Sx65o7MvYQxz00fYzl
	TBBz6x3BYHY0FvPxhLJ/pUGyVx5AHArlElhtUJMN5rtv1lKyIoxp4cJFCIBJWYf0NnQ4RtUPN5t
	EkRpzKHLqHxud7GW8/uZchoxoR2qOV135jl+f+ULjY/mUxayk6IWnfF1Cf4npylKGQQAr8APU2p
	GGINjVwiZT9kGjt0BiF0nq7YFapYJ+NgN3CQB2IWnQiO251INr2GEVI0Fq1cir6WAeHFkjd2z5l
	UJSzRDNCFg4TAvrIHwrmCS1MZoRe7eDlx9urexGHD64f47M4lHTysSVAH9w/Q9Wz+PCNqA/NMGk
	CIvF+ANRszFn2rtGQ7z93pBlB8kD0CvqxpUnSUKatEx4YMgwOMKmpcWnmheOyVbjO+8qziCxX/6
	PYE5txWLuhtQrHoMZ1UEx8ZDcKRHNDEfzw==
X-Received: by 2002:a05:6402:ce4b:b0:6bd:73e8:e040 with SMTP id 4fb4d7f45d1cf-6cdb8a5a66dmr634457a12.20.1797639554674;
        Fri, 18 Dec 2026 16:19:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:13 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v4 1/8] wifi: mac80211: compute the airtime estimate in 64 bits
Date: Sat, 19 Dec 2026 01:19:04 +0100
Message-ID: <20261219001911.4120896-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_161916_308089_AABC3197 
X-CRM114-Status: UNSURE (   9.39  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ieee80211_calc_rx_airtime() and ieee80211_rate_expected_tx_airtime()
multiply the duration of an AVG_PKT_SIZE frame, in 1/1024 us, by the
frame length in a u32. The product is the airtime in us times 2^20, so
it wraps once the airtime reaches 4096 us. At HT MCS0 a 4096 byte
A-MPDU comes out as 945 us instead of 5041 us.

mt76x0, mt76x2 and mt7603 compute RX airtime in software and pass the
length of a whole A-MPDU to ieee80211_calc_rx_airtime(), so a station
that sends at a low rate is charged a fraction of its airtime.

Do the multiplication in 64 bits. Where it did not wrap, the result is
the same.

Found by the hosted Sashiko review of v1.

Fixes: db3e1c40cf2f ("mac80211: Import airtime calculation code from mt76")
Fixes: f01cfbaf9b29 ("mac80211: improve AQL aggregation estimation for low data rates")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- No change.

v3:
- No change.

v2:
- New. The GSO estimate of v1 1/4 wrapped here.

 net/mac80211/airtime.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index ee5dc524347ce..55bc451d4a9de 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -616,9 +616,7 @@ u32 ieee80211_calc_rx_airtime(struct ieee80211_hw *hw,
 	if (!duration)
 		return 0;
 
-	duration *= len;
-	duration /= AVG_PKT_SIZE;
-	duration /= 1024;
+	duration = div_u64(mul_u32_u32(duration, len), AVG_PKT_SIZE * 1024);
 
 	return duration + overhead;
 }
@@ -813,8 +811,7 @@ u32 ieee80211_rate_expected_tx_airtime(struct ieee80211_hw *hw,
 	else
 		agg_shift = 6;
 
-	duration *= len;
-	duration /= AVG_PKT_SIZE;
+	duration = div_u64(mul_u32_u32(duration, len), AVG_PKT_SIZE);
 	duration += (overhead * 1024 >> agg_shift);
 
 	return duration;
-- 
2.53.0


