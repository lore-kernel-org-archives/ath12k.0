Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14198606A692
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 21:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oz1zNoRw;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Gllzang8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZiCzUqDDrYAvRSBO+Oc90RQsB/tSbI8EnuSUc2w9vT8=; b=oz1zNoRw/UvrZ6
	HFdaQIOsEMqfiZKvfIaTE7OQSOzLW3cVBDPSGeTGixrQX3ynmhJD/jVS5FNcsUC8myBxRBAaAf06F
	xu/36ntGEIuDVpdPSyjmXZnf8lGrTJ7AYHZoI3ZbTtv0HY00OsQ9Mfks+/Tb24tQjJAZq07yUjPuU
	/+GWmTPiX6PttzLQoUvcrWhxc85iJ4D81Lqf07rTpSgPS7BITZ79SH5Zd1oWmaXShDj+d89iHYiyF
	gIqC9Tl0oVW6IT8af7Vxer/Rk/bvpC6pebrfffOUWZIGk5zgoI9MjD/Ew7XKaNFjn3nQulDXtP07l
	L7bX0HsqdZEDEguncjJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsY-000000045Zw-0Z3H;
	Sun, 06 Dec 2026 21:34:42 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsU-000000045Wh-1OIF
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 21:34:41 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so3807986a12.1
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 13:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592876; x=1797197676; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiCzUqDDrYAvRSBO+Oc90RQsB/tSbI8EnuSUc2w9vT8=;
        b=Gllzang8uyeu6mwmR6bR/wjuv9ITrp2FqN7R3kY6xUV+Y3JTaYMhq3axMog33xlKd6
         7TKwFdp0bwOybpEX1tEDLPYlmaFpU4l7zcKn0MTfqM1VI57HLHsrpCFIImkMhsOcCKnR
         Uk6igaE08CXiYqYPLdUe1EcRygSqEtqycT+BYnpr87gx4eVsdKN8lfKXDK12Dx+4RtEW
         84pvWxj5rMajITIZztBtCwo28FxtdBXXrmk0NTHroMr3yUFtZgANcjoEjMh4QPvoqmBf
         xP8Dj4W4wKsDxzhFF7cc50JuMHgT2CgiXDhdBnuQOi4CQOnFhgh/51vzpD2rTsye8Uyf
         JNwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592876; x=1797197676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiCzUqDDrYAvRSBO+Oc90RQsB/tSbI8EnuSUc2w9vT8=;
        b=QroQbwhnIs26cB2UJuN5U41GdTOh4LQqda0ovtaoMID8haqyLANcwgv81YGJzYmKLO
         3j2/jvmSFLyHlfdBIE04RywDBjKYhfnhIhBwt7RmYzh7epT6avQnI/1JXkRbo9ToFvzu
         GHEjyos6EpCIr/4/jgf+GJhZJdQgMYm7F9t3Ysy5vTwp8b8jBFoHugwpAsOYm1sc/2TD
         76Lp2P1WFndTLUjsgwjogBXIiT42mE+L6r15c8zGxw4Kmx7sk8wqFiTByTy0zLNDzkD2
         QFYCK1dA5u+H9X+ktXxLS7bFRrBDv869/6cb41MBgSKzzrndifOZFak9aZO5R9S/zRSf
         1Mvg==
X-Forwarded-Encrypted: i=1; AL+hErES+ujVlaO0aHaHMf7wtF0ga+lqraR4+fk7QIHwATn31ul4n/LRe2+t27neiJll/n9hDO84oqw=@lists.infradead.org
X-Gm-Message-State: AB4q+uH5hkBmb64PjasCOkNmyrDcO/zYs3EE8NGsM8iqyBz7vMxsbGC1
	9brVsL5o7KnksH0tRe7tKNsFEfP0E4dS6gX33uiVHwJOxkKZdkQTlJvNbjKW+wVRjw==
X-Gm-Gg: AZFdTZdpBsCnWWeeuK7hZ8zkL1gkW5FVyh5V5LItkMMnspUO6Rh9pr0wT4HStHnu3UC
	7qAFpp/FveFiojmUuK7u9nQNvLUZkXhjdOLBT8BkmYLCuiHHMmGzC19wtd5pvC9Fny6Uz5SUZQl
	FJ2LpBJklGTgG8LVq01CXGX36cslLQcFwGGxJvsqCkwMUMz3nUuoxwFCoz3a0xZHZf2N3YJJYzX
	vx9wtxdD8Fp4kUCmYhZv4Mx6g7le5V8m606xic5qd4REo3fY4D3xlM5pOOMQVk4Avf6dCP8B4dA
	AqbSCvYgpxGurjIKwgcm8HQ+r6hMnsfmTGEI0za2+d5R/Ws9pAGjQQHRUFVDtabmOomiItATPmf
	aU6AIndWjmJjT5Cq26PMoOlSKhnPgu/dHilDvZO1Anae33xNSIE98otx6irox4LujGXfnXkwGSz
	aNM/2jWZR0dmbo2BHfIq3WMEyevKrBjL4Zn7xrxvgg2yd3mOhvX4wPPVOpzVQbCkmrXoq9NY/q6
	2oYvd5RgsDIljzP24AvqVHBzBESyKbi0y3XsLyA1IVPkIl2D3Fl4e2z61wE5bsNoxczP3w4vztl
	aNLnme0dt0jfEaoE24gNbDG9b+XVRgMX280NcBdHgmjqeKt9+WuYH793qPVlKDasi2qWBzZLPuE
	CBXlmzYkTl+bfzDci+AEIhLZnhB6o5NVi4Z9HmPFRvPAHhjlXE49zxTABSHrPIUNG7gpvoYtl7C
	ll0Cwf4X/oj2l/roiyi4L6VN36U3Rtl3CFGG0iPSglcudy0SGIJuEo7QBMNryGeT3IdJkpWFU+t
	rpHWuiJcFzNfxWMZSH8gkXCSKBK2/VkXvYH53pSyQuuFXL0kFDn6gBlaCdprkqEics2YpaIR0ro
	LXtR/l4Si7ywy2LF6Y+nxHdq2/IaBT9tTLdAI0e4pI0=
X-Received: by 2002:aa7:d7ca:0:b0:6a9:8863:ada4 with SMTP id 4fb4d7f45d1cf-6bc9c465f10mr5163807a12.3.1796592876245;
        Sun, 06 Dec 2026 13:34:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:35 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 1/8] wifi: mac80211: compute the airtime estimate in 64 bits
Date: Sun,  6 Dec 2026 22:34:26 +0100
Message-ID: <20261206213433.2093409-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_133439_569347_8818620D 
X-CRM114-Status: UNSURE (   8.54  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


