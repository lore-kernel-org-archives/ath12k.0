Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47ACC606A682
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 00:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hx4dBOFF;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pANc6V/8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pabX7IbaxS09xBF9saIaqhNpVNgVJykR9E06xoxOv40=; b=hx4dBOFF1qSCSD
	61YlV71v6+p335GjNsG35wwxgaydrrdh5m8HbAFFXW9mkxOnf+J1YUcRrffFpXUF2324XfFrBAXmc
	+S4ysihjdaxtTlMss54LVQKzA5vn0TRZnDw0tSeZt8KQFfJ6pmEfeY/zyRm/Zy5Hn0MIzS9AA9Tnx
	dVUaQ0ON08+3gtEXFSeSJtI1VDNJlQtF5yNjSwpK1y8S6rCUt4yQgyYmvnO11Pi3KE6woAbgeEcOK
	UHqQDWTLuWrmtM+qExhiE8Et3NNrKtgiH6rEbOfCT3jezXTAF/gpK2b8eTpdI/TC4H80fZ6XKwEom
	vTGLdpqoL+Xdz0fld8dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAT-00000003oE9-3dbM;
	Sat, 19 Dec 2026 00:19:21 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAQ-00000003oAT-2rAi
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 00:19:20 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso2921331a12.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 16:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639557; x=1798244357; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pabX7IbaxS09xBF9saIaqhNpVNgVJykR9E06xoxOv40=;
        b=pANc6V/8Sv2Zt2rKobI+Qe137I/ALPGxo0bb5vK+DazPLjD56j5D2JXK2aSHtG5uSH
         X2pmYSbl3mSg6D+cQDADyxVWG6Kutemq5Ug01lA8RRY+PtqTp2LKw6dtU7vLUaKYSfxT
         KsgtH2XMg1KRejHiejSJL7tPJzGhLukmbxNudXIMskkD6SFdpIETN2UgLqYlxg65Ry1x
         VTJ+t92CJtvNXNnC/JxJ/FWsN+kddpYgfKgEKSrdKaJPJOng+33kBWPZGbC621+aip7Y
         OcBingCodxnyujpQfUJQYdLBlgCqchfOl/ncS4WKIwFbabE6PdxJSF+ZbdcaUMhcR+46
         A6Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639557; x=1798244357;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pabX7IbaxS09xBF9saIaqhNpVNgVJykR9E06xoxOv40=;
        b=f10PPKCiO7FrAsMLedhHFVgpzzv+pgwV/ACcPfoWY5/e7TTRZNn19x/Ysrj3Hg5Lh+
         o5RmqnahUmws1z7Y3sVsFNyOTQfbIoxPcL2H4vYqOp83beOcCtB6jrIa59OB+agT47/q
         GZLAiw4rKPhv209A+RHgdAMe2QEenY44xKvLWpiy73Z/2N98COXhuSUJCTA09Had9IFD
         CuA+7eFHvWAY/P7v4rLP6zRxHV4pzHKYq4R8xVNuv/p71Jj2dV7ozrXZiWk8Ejr1AOEn
         bnqXcc6+gYSycIpNZJ4/7t0c1bTgHbkuxJLJhc8uwj2zJASyBTqmjjsv3a0bLt77oRem
         MclA==
X-Forwarded-Encrypted: i=1; AL+hErF4+ZYw4eFy/MDV4v2U0TuYXGCks/aRv2mJGBO9QXgKTawJBmK+vf+ENLamkC1q2PKivSAOSKU=@lists.infradead.org
X-Gm-Message-State: AB4q+uFOsgDAUI31EA1axMidDTSroX7SipNv8pJoaqXgZt3PTAk0gcd/
	F5hNZpQE8hKddCYeqPkf/hvkGQMdwHoqdkaa753uRFcoLkf+FIRccg/8a88MOY0Ckg==
X-Gm-Gg: AZFdTZcOLm9V3iLTgLlDuz7MBr6he0brheR3dwcOlaIJ/GtIfK4oZe/IU8q3oPTXO99
	Is0LcDLPOCAcQ497lF6BXW25g4MIZQrMr/YNVdzo8scJGins7pi00wDVFhAPL9TR4QT71IPW8RS
	+etIGaKEVJSxZE//JrpSpgnSEeDleuprle5aevcGR2/S+OrO1qUgUb2R1Xo4tpI13rNtX0/fhc+
	adHfbd8BpidcIARJIgHse+iYn0NYOCasCwsAOig7XaX4rz+g1+BqZ1+KXBcEV39e62q251VDRKC
	ELVnoNoXlWvONtdfgtEwTaRiSoD4XcusYvBSlXdlVdZPw5GqPnp8R00IdRAv1U+k0nLMMjuN1eT
	oHtnlnn1I4C3sLvVBbg7PWllXCy7tPMUO7hbCD3+62fXpzAKz4ItOeFlhRcjEyOuoPIedzNoE0T
	VIim7C1urDCxp5UA88szNffGUal52ChU9tBKbx5i+BRakdam6Qt1qEU5kCB8VmBbxwO3oCsLWWc
	/HNbJ6OQy4vB8SbhSEDYeyeTfXyqfay7WkTIfzp/4Ta/Sy7RpSiQaYKPoeWl3aNVmEpm04pfDyc
	Z5Rr86OCy3ml1QHKX7Un+Dmhg1Updn2LIXoOlKK0HiXQqRLjmTpJARJ88qXoxz5oqJxZOTvA6Jt
	waVxk7cFDmyXZpufV9PG2Z5Yq7N3y3bm/VDwGfowUGn8MzHHx13VdlDcJetcUBIE4s/8/YFkp4T
	UMpSm05kLDKrYsgbtA0f1NzNJTKX3EyKaewrU1r9aLGR1nvOiIpSK5lMC54RsiGbG5mC+QVbXsE
	idh4PXqC5X2tc37pCQT4Q8xTKUeQb+6NOw5x9adH371c/pFUC3inXsvJ1DyGX5yRgQNlpV0DckE
	Lw4vCzXoG7m72OyREp84CCCFImRy/c3OAA==
X-Received: by 2002:a05:6402:1954:b0:6bb:bf76:37a0 with SMTP id 4fb4d7f45d1cf-6cb3634b328mr4187557a12.32.1797639556852;
        Fri, 18 Dec 2026 16:19:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:15 -0800 (PST)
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
Subject: [PATCH wireless-next v4 2/8] wifi: mac80211: use the ampdu argument of ieee80211_calc_expected_tx_airtime()
Date: Sat, 19 Dec 2026 01:19:05 +0100
Message-ID: <20261219001911.4120896-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_161919_121653_DBD480EC 
X-CRM114-Status: UNSURE (   9.27  )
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

Since ieee80211_rate_expected_tx_airtime() was split out,
ieee80211_calc_expected_tx_airtime() passes true to it and ignores its
own ampdu argument. ieee80211_tx_dequeue() passes false for a frame on
the VO queue, which AQL is then charged as part of an A-MPDU: its PHY
overhead is divided by 2 to 64 instead of charged in full.

Pass ampdu on.

Found by an LLM review (Claude) of the airtime code.

Fixes: 094dc1619cb0 ("wifi: mac80211: factor out part of ieee80211_calc_expected_tx_airtime")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- No change.

v3:
- No change.

v2:
- New.

 net/mac80211/airtime.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index 55bc451d4a9de..d3b911fb711af 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -843,7 +843,7 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 		u32 duration;
 
 		duration = ieee80211_rate_expected_tx_airtime(hw, tx_rate, ri,
-							      band, true, len);
+							      band, ampdu, len);
 		duration /= 1024;
 
 		return max_t(u32, duration, 4);
-- 
2.53.0


