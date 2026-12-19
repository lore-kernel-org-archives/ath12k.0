Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CC0606A68A
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 00:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4KKcKDgp;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YErveC8v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hsqLlqoj4ezwIfUfMPmOIzX4mUu71RsbjQpJtqORZ38=; b=4KKcKDgpT4N+Bt
	1OD3PT8IDkgjm9sLatl8qsqz98m+Xp+2cyf1qfQpuGyvEX7VGBdo49lbwApEdK3nOrZn1YtsqbTbL
	Dfqi4Bz4RAbIBcMtAimVnqo9UiqaWIyIGY0BylLA154nkM/GTi1QaVBZg/dGQzJWjzD5e/wBU3ShF
	KypwW6RKC14pM0Bz8RFaKhiQGazJJirrYoTK4AIzmmv87pUMuaY88OtFU/Wnaw2l3zdAEvVGc3ZWV
	WEAtZOft39LTJ1E2Y21h2sJO1sufGRJbhF/ulpSWAl3qPFMlLRzzUwtocq8d8Y5ZfSRTsKa4Ou8lS
	6oMHLTpvMrREG0XdhFGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAV-00000003oHO-1Ql3;
	Sat, 19 Dec 2026 00:19:23 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAS-00000003oBI-2YVI
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 00:19:21 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so3507717a12.3
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 16:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639559; x=1798244359; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsqLlqoj4ezwIfUfMPmOIzX4mUu71RsbjQpJtqORZ38=;
        b=YErveC8v/q8Sc2v/uSkX9J+Rg+Z8DSzZBTEXqp6CCUcUVWg53xY5f657xvjtZGSM1J
         lNkTm2h2SFsy4n078yTmi2EqhVB//XusV/dBZk+1l0Efkhx3xfTUpy87w+fqDzfv3Qwj
         yHDDc2d1ciwzDRFRlDeTSPES6x+NOy1hYp3R4N+SFiFRqpkUqhuM1vx+J3TfrInWiJse
         sQIQCkniQMksr74HodMxJRpCg7TVPh/KloNey8RND3V7ZLq8Ic9dC7uAm9xRHkBLmo1M
         fvE0+PDyodEVlLdbe5Tmvk999OFVho3eKYzcoeb7NEjfnAXXhTTdLyfAd+ym62xH0Mfc
         xkzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639559; x=1798244359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hsqLlqoj4ezwIfUfMPmOIzX4mUu71RsbjQpJtqORZ38=;
        b=GkllpoDYsHGeW/9hUioNMQyDWE6/xjNZ02PjAIpv43gRO+kcz/maDCcD/HDTATVoUC
         vQZQBcfwwZaqajNF3Yq14Gaxq652mcYb0TH8EouXxRfk2z8n6D4FoCpkRdg6N46LjLzi
         sIvdvc1pwJnyL2f2NtSVuk1Wp94AoiLKLPUMWk5IiviQDPU3C9t8MZ2utY7gDSrPRH5C
         OVxo+uoxKZl6CooaH8teXhBZ23CVsFmmJZfQWE2U+3MJ+o6p7S1Tve9KhBgT+PnORY3Q
         GBMod0TtsE7twc2oKkniHBQvDys5xn/VYXPHeflPlFiIU9XUrqF9qTrAQWm0kIVP11Bq
         DNtg==
X-Forwarded-Encrypted: i=1; AL+hErH79nSolaZJi8EznUVQj1P7Ap0xHxE572NL7ZhWEjwISKtwfShUn+xDLu3D2eV6qB/he1RTLaA=@lists.infradead.org
X-Gm-Message-State: AB4q+uGs7OXuYpGIUZizqSofLgbACnMR9DsoHFqbCS94GKq3H/Yy6t2l
	52hTFtzzSuXwqiex1BIoEiGPh/SYL2gyjPjf5sGlr/u8/+KUDEf28/2yLirDWNue/w==
X-Gm-Gg: AZFdTZdnZbmPZluQ5R4QzjbS7mRLjn8fgiIwIurZFGTdoEiWP+DYy+oxWsPpvocU96L
	/AuxSx8+8So192j44HV/JXczV02WyXo3WgQF/JEpvVI5VXPThvksOdbN3iUdK0mc3Z6+cJRpqdb
	iZVAR4rufTgbiXlicYHaRl7TPg/q91DLKOLzIh10mn0t0+NT5kmU60CCQshyCTavYQqKvnf1r3T
	RnyY0KJr4aPEV/HMp3n6GX9QbonbqqK9VgE4qKYsfFjgR6QszCeEsrxg1ZD2+HQKZZTIeGQWrnv
	jV8FBRXD2hIyu1GkRNuVsJFcvq88BDXhV9Xb3mxtWLmD6NwfjHjVTBe83ITh1HK6vnPlTcKpyIa
	QtvZO0tR5dvokbnQ19ia/hTHUSN68D82ZeU4aqmwWjpYeCOGCS++2DNzo1l798UUQheLWRWWn6X
	+ht1wz21Zjij7QDN4d49+HlljrdHwvHWrF3FumL9Ak95YPabfx1rIgZpSV11aBxsnD9x5yo8Ym4
	2Qz1IxVT3GkaarM+9DXMLmF5VbG1bXiIEICRAoP3EDkA1lzd9ab868Cv0QJqQjCvjTM4yCrIMyF
	YHMbhejaMU5GQ5sWwJhx+KZJ44EXmbP5u0VvKbrfdUG/qgpsb2IHe4k+coTC8z6dprELubdeC8n
	ji6c1I4QIdfJUBJHvd27r7SCm3ESXpRAEhB1fPSI5PCIBB1gy1rEfLjSOjyQk+/kJID5bprTCus
	fzjUT2mV7LCV/7LbPW4mF9vjB0U9FwAqURsCcKpKsRiv0cn4vKbGPgycRrI/ftzD7pcLWrFJO8g
	bi1Y7stevDqtbEBFRyVPTOChuV4y86jl3QpSdUZwh9uh/v1+eGY2OkPkQJaw+wTdvPzMgEcm5XJ
	IGyZvIRbXwI3K7IIb7DdD13U9sjTj6WgAg==
X-Received: by 2002:a05:6402:234e:b0:6ba:728e:2d1f with SMTP id 4fb4d7f45d1cf-6ce54a9d7dfmr15018a12.19.1797639559020;
        Fri, 18 Dec 2026 16:19:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:17 -0800 (PST)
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
Subject: [PATCH wireless-next v4 3/8] wifi: mac80211: clamp the AQL airtime estimate before narrowing it
Date: Sat, 19 Dec 2026 01:19:06 +0100
Message-ID: <20261219001911.4120896-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_161920_676887_02F580C0 
X-CRM114-Status: UNSURE (   9.55  )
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

ieee80211_info_set_tx_time_est() takes the estimate as u16 and clamps it
to 4095 us, but ieee80211_tx_dequeue() passes a u32. An estimate of
65536 us or more loses its upper bits before the clamp: 65540 us is
charged as 4 us.

Take the estimate as u32.

Found by an LLM review (Claude) of the airtime code.

Fixes: 7a89233ac504 ("mac80211: Use Airtime-based Queue Limits (AQL) on packet dequeue")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- No change.

v3:
- No change.

v2:
- New.

 include/net/mac80211.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50e..241fa53a75ce5 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -1425,12 +1425,12 @@ struct ieee80211_tx_info {
 };
 
 static inline u16
-ieee80211_info_set_tx_time_est(struct ieee80211_tx_info *info, u16 tx_time_est)
+ieee80211_info_set_tx_time_est(struct ieee80211_tx_info *info, u32 tx_time_est)
 {
 	/* We only have 10 bits in tx_time_est, so store airtime
 	 * in increments of 4us and clamp the maximum to 2**12-1
 	 */
-	info->tx_time_est = min_t(u16, tx_time_est, 4095) >> 2;
+	info->tx_time_est = min_t(u32, tx_time_est, 4095) >> 2;
 	return info->tx_time_est << 2;
 }
 
-- 
2.53.0


