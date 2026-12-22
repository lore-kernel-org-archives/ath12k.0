Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56B360A2619
	for <ath12k@archiver.kernel.org>; Tue, 22 Dec 2026 22:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e5ZK42f6;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bMTBRFI4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6d69JRHFqgxgfccCzXaoT1Wd1En0H96yB9/yFuVi6EI=; b=e5ZK42f6bY3+7D
	9LRTou1Q5YWKQOjUAU8UvQ0LNO+sNa+GcfFCHKT5BbQXS2tlucXm4ccvf+PKkESWnltKoIFU5hucm
	0heE6KSMFm5Mjl1MFBPpMcVOKFs5v3Xzu3oY20hhV+NbGkduB9N/SYn+zOpoF7vIDlz9uf7bw5olh
	70QN+A6dTAe0o/QiQ6p8rRFF6L8XgszSBaIr1fm1FuHrOw8kb6x/+b9gr/uedFE/+ClX6L5BwZUsj
	a/REmagie4ufILrwYYfdZcYgqyxM6YIRU+QRpRzImH+2X1579VsPeUVDDvEMqNqi5k1bbpSSz1vKj
	lETov8PUojnNU7jHQnnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg892-0000000Bgmv-0lWR;
	Tue, 22 Dec 2026 22:15:44 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg88z-0000000BgkP-297l
	for ath12k@lists.infradead.org;
	Tue, 22 Dec 2026 22:15:43 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c530a7692bcso157865066b.2
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 14:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977740; x=1798582540; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6d69JRHFqgxgfccCzXaoT1Wd1En0H96yB9/yFuVi6EI=;
        b=bMTBRFI421lSUbS1vGQaYe5y561h+iJeYRe26Koew3U9NFGHAp9WD8BasBfO45QQoi
         xYSP4q1wv9tmh8tNN0wgMPCGdG3lpmr0prDWI6qoXXURw4mZLbEtNl62rjXYOFEWN573
         6Em8XPf0+DXWXnE3heqQITtEPvgUkt51643nSYGbVLBLOOPOnbwNBIlL//dnSZE6Qfbr
         5I0VbjC9EnYmdhWrSBif4AL6Smy2vknmcF9uIhm51N2tn9hrrinaUs2+SaUNLZs7WB1b
         tVfq+uOtwJ2mLsaIa2t7RmK0AhZChYnJxmxeblP5r4ar6m/G5C63vJwzKUQQ8hteZGCr
         KiQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977740; x=1798582540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6d69JRHFqgxgfccCzXaoT1Wd1En0H96yB9/yFuVi6EI=;
        b=0U9xtCvix8C+mAjcNP1c3PEUlelCawayZ9qFtCGfDEsQYwdlO7GmzCEmCiKOZ8Z67f
         TT9JdPDDbv637q+1O/n6qkWoUT5uIxmHViSdOf8fQtaEBjhpcuf86mgFu7wFHYeOMCwS
         snMiXy9Bn3YV1bt7A7SNepeGWdI0d8ihIwIaMy6d68C2J79Vags6f/rfLe4NFY5u3Hs+
         Ci9g1jiEjIB4y+iTFImQl1/eR8WO02w8j/yaMquHH1OTl7iJycPhTHMf9W8/3/joEUFC
         jJuooQLwI6UUvndcUqyjbMzwSPRw0ZWcJ5tDqMnwXtTGSqNYxc5rVNfYoBOxIPc+Ukf3
         hcBw==
X-Forwarded-Encrypted: i=1; AL+hErH9HELIx8WY/eTH6LGQsPB7Tgnysk3U/c0RBeq/sxHT/f/fMZcSGD8H/+1YUh6mx6uFdWz5gUc=@lists.infradead.org
X-Gm-Message-State: AB4q+uFgaNYjt+gW2j4hPqnRNfTD2/nvJlce7fdUAsAHx3IlYwSvQrm1
	0VKTu8DIkRoKLeaF+lR31S9RbqpmvNJjUrASmJPN3y+RPQj9Ia/d6SJcLW+B7lKvug==
X-Gm-Gg: AZFdTZe8X6dpZwdvaTHIPlsYmYQJAWI9r7lds1uxr9XZoZGhqOiO2501pepZBDanns7
	oGRzkDaHz21Zeil8Pdgz+zxDBd/pL1xeCWbKJ1O2yMs+T3HGFTOQJ/tQH3SZnRakNDVjuVHJz9v
	h73EMgPbUJHuQTXfXqIUpsewV/redEXpjkheCx+BgU+ygM3fmZw8fQv0xNOLK1wuHQS9fbQ4oTW
	1SiWxANXqp9d6FXOPtz7Sy1/Ei1SFTBqpZEpy0wnyJTRTIkOP4YYry629Hz3KpB1jToYD4v/KXe
	YVsqZbObdFR7oXp7rgAP17vdGUzKvBNUGkil7R8aGtoqmeOs6jj3ej/MMG2UBLjr3cdenCoPNhA
	zYLc63kN+EWQ2pwOKfzJjrKYymDwZhvjVXaDp6A2EBFDyW6pjxch8xmyKBbt1FWM+pnqpNHRU5j
	pKLUU07VsKtdagDs64+1gUeQ/dyXEhbGF13EOkFTZDA5aOOQ3F0Z25nKWVsp/ahGOpIPqp9JjLD
	1ZwT/2pu4O7F4I8FrrOJk3Km68YOHCfScZUaAS9hc2AW0YmK1xwVvf9ciX+IaKjTekugrwlZthh
	7aP9No2MOeiPaGZNOGrywb6cP/PPiUXNrAr45dqSnjR3KH88J9eTKm3NoSU/CtHePEBzIoalaXQ
	9otMjGKy/8BmZj7QLMvZwzMjxvROuMQb2QjGzMfxsWlt54K36DY9UjWs5m9L20/UNYfuiNzT+uq
	0YNfLlg3f1KfQPYq5VdkR6VV6t7/6AKNrvZW98ts/GECunU3RlRkgvzgWvalV4VwwWpUtJpNFQL
	ssqHkoipQ7BrcvvGjkgp2p6kGSKTipBW17EOeMyUP4iKyeEUDSrLr7ANK6SJiaa/l/8PMvTomHL
	jL5G5pV6LxJYajK//45dP3liYNI5xaE=
X-Received: by 2002:a17:907:ea6:b0:c55:5609:405d with SMTP id a640c23a62f3a-c59ea9401ecmr203277166b.40.1797977739858;
        Tue, 22 Dec 2026 14:15:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:39 -0800 (PST)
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
Subject: [PATCH wireless-next v5 1/6] wifi: mac80211: compute the airtime estimate in 64 bits
Date: Tue, 22 Dec 2026 23:15:30 +0100
Message-ID: <20261222221535.3685834-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_141541_564897_A3122F6B 
X-CRM114-Status: GOOD (  10.34  )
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

ieee80211_calc_rx_airtime() and ieee80211_rate_expected_tx_airtime()
multiply the duration of an AVG_PKT_SIZE frame, in 1/1024 us, by the
frame length in a u32. The product is the airtime in us times 2^20, so
it wraps once the airtime reaches 4096 us. At HT MCS0 a 4096 byte
A-MPDU comes out as 945 us instead of 5041 us.

mt76x0, mt76x2 and mt7603 compute RX airtime in software and pass the
length of a whole A-MPDU to ieee80211_calc_rx_airtime(), so a station
that sends A-MPDUs longer than 4 ms is charged a fraction of their
airtime. The TX estimate wraps for an A-MSDU of more than about 3300
bytes at HT MCS0.

Do the multiplication in 64 bits. Where it did not wrap, the result is
the same.

Fixes: db3e1c40cf2f ("mac80211: Import airtime calculation code from mt76")
Fixes: f01cfbaf9b29 ("mac80211: improve AQL aggregation estimation for low data rates")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- Describe the A-MPDU length that wraps, and the TX case, in the message.

v4:
- No change.

v3:
- No change.

v2:
- New.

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


