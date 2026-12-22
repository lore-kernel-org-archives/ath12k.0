Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F043F606A6A4
	for <ath12k@archiver.kernel.org>; Tue, 22 Dec 2026 22:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vs1YG/Q4;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tRSLmZeq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Lsiy1108BiJPkhtmL88F7BWORMHoI26AjvnQHKPg4iI=; b=vs1YG/Q40u+qy8
	OTlxYMU7F/Pw28mzpuiA+Nlrxd89KGCtLzziZXByNXPaacxylUup3Q16pEOoqvTZFckcFveqpc+JP
	IcoA3T42odYE/gjpJnlCxpDEZttqk6gKf1JkuoWp7gmxuHFdle3GRVEEhkq1qvbDjuGJWgoqu4MaY
	0nAinJRgruJ+v0O/wsyhxNCFYmKPpW7vqVBAchsRME/fe6XJIJpB+chWw2TDnDnbZd2aEO90sLFhb
	+Krc/Xub3YcT75CXV0Se2sgSFQy37fzaB81Hyae8ml6OFOk7aKo3Qrok5VV6hDoW8rQBlGfJDRxdy
	ZcWID1tLkCZXE4VL1VQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg895-0000000BgtB-2yh6;
	Tue, 22 Dec 2026 22:15:47 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg891-0000000BglN-2Sj4
	for ath12k@lists.infradead.org;
	Tue, 22 Dec 2026 22:15:44 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c598f0c533fso190542366b.0
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 14:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977741; x=1798582541; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lsiy1108BiJPkhtmL88F7BWORMHoI26AjvnQHKPg4iI=;
        b=tRSLmZeqxzWeL0TON1L8O7LciSW4ZNa13hwV3kGr1ZOQ0lCIihrN2wcyz+spbLewB4
         xYPpnC15o7VUJIAE5D3+ltPLPIgK/FDC+RFOKlK6ttnvr0VunyJs22yHJZBZEGTlsrPa
         Bmdo6XD66cXuoT1MMDuuKRNUGipdlUO9t9KPo6dNerqX0ogq8atcnp+ht04Ge01jC+fh
         1UKJmrzIEo3yhfabW0Ykon1iSUicnNDfw0wTqXY7nzrWUREVuyYCM4mL74TWfarFopsG
         5pPlZ4mn3MrFiyerq8J07qPiwVTT7YR4YzYpioFWnogKQqFy6rbA1fUBRCWxit6MyoEm
         n8AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977741; x=1798582541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lsiy1108BiJPkhtmL88F7BWORMHoI26AjvnQHKPg4iI=;
        b=knOtXvbM3wtYOr2ZkXbnuR/OMMsu/YbtcgH5jWKyMjgapyBGYwiXoYmeyGblCSdmp0
         yLu5CHDZ+BY10HuJkJX7ZoA9Auz2JnMbqlnxdyXRjp5NF4hE5F+cPvw/lqYpTiYGKJL6
         mMHIYi7ewOaadoQZm2k9IeGr7WpVm6pX5UWfeURsm5HmEZLWp02ouyq1pgVHmj6SzW+1
         qsFAgaRbd/UhLo4KMeKLC45xnfirSM00tgeYIP+DbdcCejnBZbKaKYXTTu0nlloCMEa8
         vpBO3JZHWYSYx6wkmD+gmhcHXxqJzjlQGvBIoNB9XiG0Qw7F4doTVwhXfok9DjnkjORQ
         UaVA==
X-Forwarded-Encrypted: i=1; AL+hErEfjdDMjGQLIvqMLytlgvemLdHyn2t28LeUJA4jJYw5yK2j6U+uP5v+NYIWhQPOqmdzm+vAQ9k=@lists.infradead.org
X-Gm-Message-State: AB4q+uHv0tiJSKvSXeL0Zfu8rkxCNjJiIft5DKTwKUv5XmUtAEwX/hos
	5AEGchOFUl1ZreH7J/oLDXZ99R2dc8YAq2CWoDIk1PfwfCMgZyeBGfelxOmcX13VNg==
X-Gm-Gg: AZFdTZcy9hcofLDaJSmFrqbV/av3Q2Gwj/WMpX9zqetg1u0oWQuEy+uimhCyR5SKLCz
	5eE0G35haaWcuieDWgKk2PjjQ4+cfY/x5pgYsTYewb0TzPinHGQO928R+cnqADN3HTABSqQSxQ6
	5l5ysmulhoKPhLEUilVjb3FNTGuRGM/K6rzFW0uLURtght+Qkl524zaaYyhEcSw8VlhQ+r+6nLi
	lpX0RzSyUJfeI6GL0KzYaibeDvUvbEhFxNBk37E5ZAMKOzmCBkvOt/vaBp8OTUXq0+NPmc2d4YB
	umBxDLXJQmggifhIJ0XlV1/wAxfNRV/PkavSmHKitHj0gzASqJmJEVx0l3UG+pQ+iqS3oNptyrr
	39YtlsWH6pRAW5bZmvBt5l9em9USjKKJUAmRZRBoXe9K4OcoAfNK+247Zdop3uoQpnFNz4iC+Hr
	2W+tkWU+dSNdKw7BHKk0IFmXasm+3sIY85Y82KSUyGsAxJxzy13Tq2hWkmOTuwRr+TuOhbOC/QS
	n+X9ore6u0yH63e5XrxeCCJ2XRs6XZOZ/Fv/PhktnE6joDOEP9U3z0Ruc22HIIv0UwNRPyN8sg4
	ufnc+10hdMHJIwAU2N/SDLMCWv2IZZojUa8RR1MUXPFIgr14B6iaJS9dfc0c0O9hLM6J1QGBJsq
	gCi9+uEvzWFCvm+ekvajfSotPuzBm8HujB8vwypUy3eVI4dqXCLhUeOf4AKjsnA5mNDlddbSMok
	GKjh1Gzw9SxDyVRgD5/uB9LYCA3oHa2JAR8PpfSdQ9O+eklCAh09rslstNWfTfYEt2dr2nKJGNq
	fekgZ2F3nhFCUpvzSkYhbg2jVIxK4ezFDUaKUA948exhgz9kH2RjXXBddXfU7dmsU99mKCL6fTJ
	csq8St5LLDO9mnd/DIxAXpKMunYZ85w=
X-Received: by 2002:a17:907:a287:b0:c59:9a7b:58e6 with SMTP id a640c23a62f3a-c59ea7fe1fbmr237107166b.9.1797977741540;
        Tue, 22 Dec 2026 14:15:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:41 -0800 (PST)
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
Subject: [PATCH wireless-next v5 3/6] wifi: mac80211: need the band only for a legacy rate in the AQL estimate
Date: Tue, 22 Dec 2026 23:15:32 +0100
Message-ID: <20261222221535.3685834-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_141543_653012_F3065A85 
X-CRM114-Status: GOOD (  17.35  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ieee80211_calc_expected_tx_airtime() takes the band from the channel
context of vif->bss_conf. An MLD vif has none there, and band 0
(2.4 GHz) is used instead. ieee80211_fill_rate_info() then rejects every
rate when the wiphy has no 2.4 GHz sband, although only a legacy rate is
looked up in the bitrate table of the band, and AQL charges each frame
4 us.

mt7996 and mt7925 support AQL and MLO and report the rate as rate_info.
They take their bands from the EEPROM and from the firmware, so a card
without 2.4 GHz is affected.

Check the band only for a legacy rate. Pass NUM_NL80211_BANDS when the
vif has no channel context, and look a legacy bitrate up in each band
then: its duration depends only on the bitrate and on whether it is CCK,
and cfg80211 marks a bitrate as CCK in every band that has it. A legacy
last_rate index means nothing without its band, so that fallback gives
no estimate then.

Fixes: 8ed37e791960 ("mac80211: use rate provided via status->rate on ieee80211_tx_status_ext for AQL")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- Was patch 4. Name the affected drivers in the message, and shorten
  the message and the comments.

v4:
- No change.

v3:
- New.

 net/mac80211/airtime.c | 47 ++++++++++++++++++++++++++++++++----------
 1 file changed, 36 insertions(+), 11 deletions(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index d3b911fb711af..88ebe296d2c83 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -622,15 +622,34 @@ u32 ieee80211_calc_rx_airtime(struct ieee80211_hw *hw,
 }
 EXPORT_SYMBOL_GPL(ieee80211_calc_rx_airtime);
 
-static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
-				     struct ieee80211_rx_status *stat, u8 band,
-				     struct rate_info *ri)
+static bool ieee80211_fill_legacy_rate(struct ieee80211_hw *hw,
+				       struct ieee80211_rx_status *stat,
+				       u8 band, u16 bitrate)
 {
 	struct ieee80211_supported_band *sband = hw->wiphy->bands[band];
 	int i;
 
-	if (!ri || !sband)
-	    return false;
+	if (!sband)
+		return false;
+
+	for (i = 0; i < sband->n_bitrates; i++) {
+		if (bitrate != sband->bitrates[i].bitrate)
+			continue;
+
+		stat->band = band;
+		stat->rate_idx = i;
+		return true;
+	}
+
+	return false;
+}
+
+static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
+				     struct ieee80211_rx_status *stat, u8 band,
+				     struct rate_info *ri)
+{
+	if (!ri)
+		return false;
 
 	/*
 	 * ieee80211_get_rate_duration() only handles these widths. Drivers
@@ -678,13 +697,16 @@ static bool ieee80211_fill_rate_info(struct ieee80211_hw *hw,
 	if (stat->encoding != RX_ENC_LEGACY)
 		return true;
 
-	stat->rate_idx = 0;
-	for (i = 0; i < sband->n_bitrates; i++) {
-		if (ri->legacy != sband->bitrates[i].bitrate)
+	if (band < NUM_NL80211_BANDS)
+		return ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy);
+
+	/* every band that has the bitrate gives the same duration */
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		if (band == NL80211_BAND_60GHZ || band == NL80211_BAND_S1GHZ)
 			continue;
 
-		stat->rate_idx = i;
-		return true;
+		if (ieee80211_fill_legacy_rate(hw, stat, band, ri->legacy))
+			return true;
 	}
 
 	return false;
@@ -727,6 +749,8 @@ static int ieee80211_fill_rx_status(struct ieee80211_rx_status *stat,
 	} else if (rate->flags & IEEE80211_TX_RC_MCS) {
 		stat->encoding = RX_ENC_HT;
 	} else {
+		if (band >= NUM_NL80211_BANDS)
+			return -1;
 		stat->encoding = RX_ENC_LEGACY;
 	}
 
@@ -827,11 +851,12 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 	int rateidx;
 	bool cck, short_pream;
 	u32 basic_rates;
-	u8 band = 0;
+	u8 band = NUM_NL80211_BANDS;
 	u16 rate;
 
 	len += 38; /* Ethernet header length */
 
+	/* NULL for an MLD vif */
 	conf = rcu_dereference(vif->bss_conf.chanctx_conf);
 	if (conf)
 		band = conf->def.chan->band;
-- 
2.53.0


