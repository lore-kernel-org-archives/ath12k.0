Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E50606A6AA
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 21:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4UxtHWwR;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XQwHilis
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+6ADfC50tyTyYnZ7pNdjA4HD5Ok5s+tF/NCo42vN7HA=; b=4UxtHWwRoUKPnq
	1aQvGey5rR3LtuZSINEBiQxCXRrngbQ9TvDbx0U9HsIxTqnTrqITjDWZ6CXesw5Z56s7jZZ8GK2SO
	M5fgGQKdI5TlMASMcPnPO3xqpxw+bgTvAtj5h6pUROe2SOwQUhbBTmWkVUwiwvIUnmzv42+Zeby5O
	GtcawF870PAYj7XMVDExuMLF22OzrgapDvMwQrpfRjZOTgl3tP1M3+Qhhp8FXdgXZKgR8J7BEeQd0
	nypgfKdL5HIqG08y+a/Dp+M8pQH174mY1SY3ZvMtas5fmQr3hogh0zkfDAnBBx1Mk2ExQesQkrUb0
	t1xrlwxPyD46JmcpdQtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsZ-000000045ct-354K;
	Sun, 06 Dec 2026 21:34:43 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsW-000000045XK-0siO
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 21:34:41 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so3204874a12.2
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 13:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592878; x=1797197678; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+6ADfC50tyTyYnZ7pNdjA4HD5Ok5s+tF/NCo42vN7HA=;
        b=XQwHilis6fV8qhgLh9fp+9ztstkfbneXDb++Hk+FQOZYtPauz8ONh5sRdTSa+N1BXm
         9LEjVR3gvlsVPK6pIUhu/ksDVGGD/9tb/tFjgPJjhEjnoijWlY7QOjKnE9Nojz71pN6n
         L1YqmyfWOoZ6gNdxc9ssWtR4phlcRoWFDQTJQqA8UTNd1vpwdZNpePxM2McDyj0mNxZP
         AH0u+/dfK/ncd4oLlAPIL13uD1Xqzt3OQUjIy+9QzTwWahHmgkpwskNK5L/B/M4tTD4A
         7XYHy8Jhs2oe5pHEMa/QGj4/APvCOCp6j6FT+2ecak1KH+uYj+ZjvqA80/mV7i7nzeHF
         pJfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592878; x=1797197678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+6ADfC50tyTyYnZ7pNdjA4HD5Ok5s+tF/NCo42vN7HA=;
        b=WiHKq/rlvRNokSUkpNog8YDb5kXtzZLn1WQjvLGOts1hCNZioZlKhcq0sMODoAYXR+
         uDWh4udGga/dDOa8JSOSMzSFyacG5Qe7ngo+Nlh/m6efxza1BEKF2uPYI/eg3M2dSyhe
         ss9NiN5s5RUyXO7oAxZkiz/AHuUNWfk0ChuKcZMpupdvZ3I7+Yxm1UmwRzcW7XEkPZef
         Rr9pIQWk+Smr5X2ZOQqWbEKTgUzRMUUUUv3VAFr4aIt8J6RxrS9rw2fFJ6tq2tuckY6c
         a3HQvekzKgSPnC2W0hHAmim5tKAAzVp3ugx3d3ubAZ7oXIGQ/cmSY2UAG3dZgQuIHtx2
         EAcQ==
X-Forwarded-Encrypted: i=1; AL+hErFdbntWUAEPGp82eEUHz1gAe22oZgUeXv1oVZqLXJZEIQwuSs8sNrjkjLwS33m4MrNycj4Eu1s=@lists.infradead.org
X-Gm-Message-State: AB4q+uF2vl1lXvAkMyB0RB1YSBMX+nFB95thI9ISvOFEfym+AXAlT+5L
	iFQ61FKWwmDTxaTKAdnLG+3I164ULlkPqrKN1U5KEzp2UNBWMCI1sbELVFcFnXo0Cw==
X-Gm-Gg: AZFdTZcPCKUMKqcqlOBk2AAFrwI8oGl77suJWjzh4E97gIEHsXy+pCCnCOQrIe13mEx
	yhlAt6JJitH24VZp2sIKnj1cD+TbncQZ0i76CJKxdFg86H/U2VFtNaTgVADO7nrZxp66dovXoAq
	PvHrwuuau72T8NMiNAeRM6tzlgzObNxq7DxMyh9z18N4m+lw8/sJ82R2AVU3I/OiTrnkgdF+s37
	JFLZbJwPllFjCwEhy7z35oBzK29c32zu1DTCiEiiMtLeWtyCQoLZnFeJp9lj66OTWiT6e2qv8F4
	r5OcgvhZjKKfDGJDLQlHK9+LhmRnzhjIXiPga5WSwU04MZmCiiYYZLy+fBdWctdB2gSBRV1Y0rq
	dFKusiajAr9eoLeWUX+GAvK8WbYe4VUHT/6fJfj+AF5fzquJg6T+4YhrFU7zqY6a5d0I7KF1YeC
	yp0wfoTHsMI9tJzxubauklbytMLxPqkBXnrQdzHgccWof+ZEBdPhhF8BFgvyFLEgyyL2ciDa8X4
	rEaGG4t+V6iDIOT5hBDuTeozqwAdhrRLOSv8yZCMcSXRD1iAkYY9Od5+MCeJ6bQgeGDqOwTbs3j
	4U2MpzGjgahZ90FkS2SOop8BMoGk7jevU5wPPt3rT2EsiMyUScB41YCxFJQMhqaYDDZA3Lb7BQi
	CDwpQasC72FBLX9PdlBIBreMhNVJG3L8fRBITSOWuuaNQ72PrfPakAJ2ZJKulcieCnBvoxnTp79
	IKCD8EdCIYUJLn7C0I5t6kC+MEzM9NHd5iLm6C2j6PJ7eV59/hTHrLQotJEw9mhl5pHO7gcSL2A
	WZdafVCXm/s/8ZmvsiordVvdigHpr2R/skbxgj4F/hSmgG7ZbV40r1k8+LMymnLHzqf3gCTunvS
	N2ZxXMT8lpswSJRb6dBDN3l2GdnFoT45S8kQD14PsHAn2BKSDTQnjp6FH8u+euNx
X-Received: by 2002:a05:6402:e02:b0:6b5:646b:2c39 with SMTP id 4fb4d7f45d1cf-6bcc2142432mr4099455a12.30.1796592878270;
        Sun, 06 Dec 2026 13:34:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:37 -0800 (PST)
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
Subject: [PATCH wireless-next v3 3/8] wifi: mac80211: clamp the AQL airtime estimate before narrowing it
Date: Sun,  6 Dec 2026 22:34:28 +0100
Message-ID: <20261206213433.2093409-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_133440_285050_0C6EACDC 
X-CRM114-Status: UNSURE (   8.80  )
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

ieee80211_info_set_tx_time_est() takes the estimate as u16 and clamps it
to 4095 us, but ieee80211_tx_dequeue() passes a u32. An estimate of
65536 us or more loses its upper bits before the clamp: 65540 us is
charged as 4 us.

Take the estimate as u32.

Found by an LLM review (Claude) of the airtime code.

Fixes: 7a89233ac504 ("mac80211: Use Airtime-based Queue Limits (AQL) on packet dequeue")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- New.

 include/net/mac80211.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index f768ef9184eba..ba16096fea3a6 100644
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


