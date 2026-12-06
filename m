Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22301606A326
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 21:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uD1nPzP/;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ypex9Zhx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Pw86/vdno8z3VQMSnW/wrEiLMl2o6hJO//CsuKIuRW8=; b=uD1nPzP/LhYnyd
	xLS44dfzOx9q3k9DYR6rOuQpR8TbrTbJ75XJ4PAqxF8aaOHa0QBfBiJwKVeg0sWetLFrLq2zKNrQ9
	4mJUmztpaRXWQb0VO1i+2UV4kzhAJPaXVxlxQAkSegH8hg6dixVZdTr8xS+fmYsZ5gZoRvJLYhX0C
	zAmBhpOWwjX/vdjMm41Zz/BvpSVBFwmB3dHOeJba+9ckJIJYXVGBSkWy9Ti2BZXTw/kNnszsP7EzG
	t71QGt/5EhQYfaepa8iyvA+1TLNEa7nC2xSqNW/QMsCPfl/bNkDsSOjG2lQZOwyeUo8vwCttHHBc+
	k1YLiAyUm7CrDdzt/QeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsi-000000045up-11QH;
	Sun, 06 Dec 2026 21:34:52 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsa-000000045cJ-2Kb5
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 21:34:46 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3206414a12.1
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 13:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592883; x=1797197683; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pw86/vdno8z3VQMSnW/wrEiLMl2o6hJO//CsuKIuRW8=;
        b=Ypex9ZhxCcbYe9jCYca7RLUCHpW6jC1uJlq9H/8m9QmmW1HNVXW9xJJgMVcE6ClyX5
         imv1QCL2zhMvFGYAlrR02xcTEGx3eRZbO1sQW9LTI7BTMG8RwknvcD82CwNyOK1D4vu5
         dWL/CJX7MMFEAHZO1x4jg+H2vH2dDMQtEylILteNUdenFQehM1BZbZoHjJPRz6kzjQyP
         SbSo61C4Yy4YasYkvVficWYoowy0uFYVw++RsCBBCo7GDV5lbJUCLyjztSmwWxKWtlU4
         VIIsSYcgEUr7CIWFZ0cnQpAu7dphYOSol82UMEKaaCU+dSfPcipkbQJZhJeCPr9qD+4s
         bXww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592883; x=1797197683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pw86/vdno8z3VQMSnW/wrEiLMl2o6hJO//CsuKIuRW8=;
        b=qco0UbOJmEe24QJTGlJHye2jak99JiMoliAbR19qlqAXZyhIm3MlRUH94o/yXRDM/x
         Hgj+e7TPUrgogiDK+ug0++bYEYAlS0MD+DSuaN8JhuFDgkIQF9DDHF6Fvsd+ySAiN+3F
         qnKysG5Y1lBhEEsYbpo+o8c+iHyZ/xXML1FayfQj+siIgUdezaCOfJ/SiR6f3uoqy7CW
         psDE9u/9Le5yJlbO84S4Bv4LpOa71zSlO2ulT1oQuVTRTTdUTmXC64ZBkpC2fZUjPx6K
         rbytAvkur037DMu0WoZztCVbkRnGELLOBhVQFl6Irp3ZaTRm3Da9wnGKWMbmeISfdcH5
         z9fw==
X-Forwarded-Encrypted: i=1; AL+hErFt/1HHZPHZsJJlqPFvbunajFsyEG25g/cAojKVsnnLFTuLk3lYPCQ+8v3IDIty7S6KqebPybI=@lists.infradead.org
X-Gm-Message-State: AB4q+uGqRfppCKg8oQHGyIyvLTXdwZVv2F6zXa+ZPnSE6AdUIDsx1XFc
	KIgOhu494esjUb1qAdtc5QMQiCwpXeHKLjzWY0HoA868rZ/pfFw47Qqm7HcpVpHC5Q==
X-Gm-Gg: AZFdTZfprbOq8HrsL8z7qBhNpbuHQTkyQ81Ycbh8IL+kPyochE2G7sRUaFp9vhHNRj4
	VRTqWCNzzdkFUtGZ9KmWfZCo36exujiIS0GdeBAYiuIiwHZeFHm0DSP2I/a3RGJTRFWcCHmEQK7
	kgaSthKvogKhbrv3PASg7txAkaxdBEbH8dYwhJqtvkexRpSMuwnVwcoLKAlTy6jQUZuCGtga4LB
	4wtV1+q1wvHdzmlYi4u9ABHVgW5j3ObuWuO7z34AjoIS7sbo+odhuV273EgbuGwZ4CQvp0EKclA
	okYZX+jY4c0PjZ2Ori2slSEX5RPEaN/qgzi0hnaE1PtOorzKXh4SAsM5VFcOKbI+Dh/gMpeAHKc
	6iABc+6VbMAJ4u2mlB/vJUFNA+7YmXqXDk/kBcfsfWDx1BXYi9DchRCQCoFWYMDiylVQ4IAlmRf
	3C9vTNAtqfKuZFAUz4CA6cdGAFwWwSV/u5BX2D8oRbnGO2C451XhL5vmQXzfC7V3GNBdyOFiCsD
	Ioia/Q8vu04Nq3mCwBic8KIUR2NqEv8VDUt/uENvtXys1xmZmpexjz3ai8k0ZBDXUzWVI2qqS/F
	ufnzu7Rd1fvVjuCIsez0uJEdg5bMSrncZkess0ykjUS1+pqPCH7s2ANJLpzG9T9NNKQwvw660SV
	M6Tqkb5LxTAUPqRz5yr6zdMjx3/C95CETl7HFptUVzrCLeqaT5PJ3AWBK04Tf8PCps5tfbNvipZ
	iKqjUfG+ytB9WZZeP/kSMbm9GOP3cw4udYLbYExdd+ewnZHD+bPA7Ovw53DTlX4yv7W/Pt0Ma0n
	5+V1LXv0RAGserk+FPQpyf2oyRtvGC+tX5CApMDSCNExks0DNwwIWjKPFpPk19Gg5FO6+pNHEHq
	ef+GyZJFX8KEzBbSdUmqRFSyAcrKyPzsi5UH8mN2C/5w
X-Received: by 2002:a05:6402:1d4d:b0:6bb:7b26:d01a with SMTP id 4fb4d7f45d1cf-6bcc0c58c2emr4498484a12.11.1796592882793;
        Sun, 06 Dec 2026 13:34:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:42 -0800 (PST)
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
Subject: [PATCH wireless-next v3 6/8] wifi: mac80211: take the TID of an 802.3 frame from the driver
Date: Sun,  6 Dec 2026 22:34:31 +0100
Message-ID: <20261206213433.2093409-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_133444_641832_99804776 
X-CRM114-Status: GOOD (  13.83  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__ieee80211_rx_handle_8023() clears struct ieee80211_rx_data and never
sets seqno_idx, so ieee80211_rx_8023() counts every frame received with
RX_FLAG_8023 in rx_stats.msdu[0], whatever its TID. The native path
takes the TID from the QoS header, which an 802.3 frame no longer has.

Add a tid field to struct ieee80211_rx_status for the driver to fill,
and use it as seqno_idx on the 802.3 path. A driver that does not set it
leaves it 0, which counts the frame on TID 0 as before.

Fixes: 80a915ec4427 ("mac80211: add rx decapsulation offload support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- No change.

 include/net/mac80211.h | 4 ++++
 net/mac80211/rx.c      | 3 +++
 2 files changed, 7 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index 32c1e68e33d7d..969d96d0bbef9 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -1770,6 +1770,9 @@ enum mac80211_rx_encoding {
  * @ampdu_reference: A-MPDU reference number, must be a different value for
  *	each A-MPDU but the same for each subframe within one A-MPDU
  * @zero_length_psdu_type: radiotap type of the 0-length PSDU
+ * @tid: the TID of a frame received in 802.3 format (%RX_FLAG_8023), or
+ *	%IEEE80211_NUM_TIDS if it has none; counts the frame in the per-TID
+ *	statistics of its station. Not read for other frames.
  * @link_id: id of the link used to receive the packet. Set and used by
  *	mac80211 internally, it uses @freq set by the driver to identify the
  *	correct link per vif. Set to %IEEE80211_LINK_UNSPECIFIED for non-MLD
@@ -1813,6 +1816,7 @@ struct ieee80211_rx_status {
 	u8 chains;
 	s8 chain_signal[IEEE80211_MAX_CHAINS];
 	u8 zero_length_psdu_type;
+	u8 tid;
 	u8 link_id:4;
 };
 
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index a2356cd176914..9fabc9b5a9769 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5303,6 +5303,7 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 				       struct sk_buff *skb,
 				       struct list_head *list)
 {
+	struct ieee80211_rx_status *status = IEEE80211_SKB_RXCB(skb);
 	struct ieee80211_local *local = hw_to_local(hw);
 	struct ieee80211_fast_rx *fast_rx;
 	struct ieee80211_rx_data rx;
@@ -5313,6 +5314,8 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 	rx.skb = skb;
 	rx.local = local;
 	rx.list = list;
+	/* the MSDU count of the station is kept per TID */
+	rx.seqno_idx = min_t(u8, status->tid, IEEE80211_NUM_TIDS);
 
 	I802_DEBUG_INC(local->dot11ReceivedFragmentCount);
 
-- 
2.53.0


