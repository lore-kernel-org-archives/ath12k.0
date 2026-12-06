Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB5C606A690
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 21:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TOxHshc2;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bz/VUFpI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/ozcFWqzmTq3J68JTh6Jde+q3LZLYahiii2bRKO3a3o=; b=TOxHshc2AsAtuT
	VqjZutREroukQEBaH+8qNLtggviIczBK5GrRd0kx49Oo0yjJ4puV7OemBW/aOZNfL9BXMF7rFN8Ze
	juHuu74uQjOM09DN95T/APBBHBwMnWK5XllDNbNWYtr/eX5VGLT46/h4h/LExHfdP0NsoeDMVvsKL
	2gaZfofAm9H3FUVRgXEe9YPK+V8gwxzdXYl9DroLcBsSHXFBcaJAIfQNJz21sNtgrdbqJMlAK1DD5
	hYvOtGywFTLkLlK6HN1d433ClmQ9rRMvoNwsRF+qsObhn34rqHGYVDzneOmo4tZ2JJ4wNPhtjeUBD
	ZvUCGDBAn+pmkL2c93CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsY-000000045aS-1CrC;
	Sun, 06 Dec 2026 21:34:42 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsU-000000045Wl-2V7r
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 21:34:41 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso3132973a12.1
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 13:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592877; x=1797197677; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ozcFWqzmTq3J68JTh6Jde+q3LZLYahiii2bRKO3a3o=;
        b=Bz/VUFpILGrFik6x17Vu4wcb8P05aN/jaQyBv9iUp6SEZZ+gs4+RlKU0TjXxbDIyIz
         ABQiEmO8Iw0FfppHkDAPqiIcY/Dqfvpqk5G+0B0F70wSJRG1KyKX4cIoUCtKxXLhCKGe
         uMWl7I5z19EZ/vW2T2w0bi5TfEq+wlJXu6KyuV066/V3qFSvvc9B4/aqmmc2DYYIsnJj
         t1PN3YfRbHj5EfTdLUB0fqRtjRIa6EvIJDh97XdaDOKQoocAIPP4xiTfxSrWgTuBXqry
         3WPcVSIhUGZ3ZH53uznQR16CblobpIkzVTGKeSEMgGJNQSZw31LZetcyRMM/57u1U+MB
         ryHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592877; x=1797197677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ozcFWqzmTq3J68JTh6Jde+q3LZLYahiii2bRKO3a3o=;
        b=fp6DlAFfsFDu6Wc9BEDRnEzJ2tI+IsTc2WcX2SQa/MZSSqKfgrNp2I3XlwnuAzWgeW
         7q8qcpqe+m1ykWQlZw3bPDViQ3do6zVgPE2YlbPnPD5mbRmDeQ6r2P1TUe+cyOoLqVOv
         CCnCqTBVi5eBVYagUa+8pSaejfHJ8yZvBZ9hECQqJWIwpXYDEIIcz0T+z8Wd6uG11+Gw
         3GoD4VAb/Ni+36eN7Q5Q0Dr6OoyS04APe9Zm7jCcV2AK0TV/fR2upxU3FAhR5/CLr+Gb
         kgxZn0I/B70GnKjq2mQrn0pZZUct2ZMiuE39oIoKh21XewytV7RkFpk9W+hQJlhBLNQD
         lkPg==
X-Forwarded-Encrypted: i=1; AL+hErGhh02aJfzo/iJkeqA04UhXFRh0XhTzayEyIPXullpmYT09+xCSpKIuCr90jUL0doLrQJ8U534=@lists.infradead.org
X-Gm-Message-State: AB4q+uGBjoD2GLK4tGt2cg6vJtV90MVPCU2MvZb+loZ5bYdfwhGfa+6t
	D4a0fiFpbAEmzZWgQKVKDsKQbov3OIBi/E5RxaAg5x2wUG0BfznqQHoCnfTJPpJohg==
X-Gm-Gg: AZFdTZc+llxOrM5Pk9NmX91R3CiC4t/ju5GPNJYliDWqAQ+cL/otofRS0/PwiKaxysS
	eO6FAfrg5YrhwnlGtiIQRGxndNg0zgSC4KaAE5QZWv9dDViLc5CsT8rcW7oI4Yn878H2n+elUyG
	Wl5mY5IhXyykJ4QKq0oh1Me2E1khs3dbkT6bT9kE3d6RxJNwNXvRYOWacRTj8ZGYhV4/+hsTxqA
	bguCD61rnLksSZm6y0urJ5G1qbWbXx+yoYjvDyLvqbPR7iA7AKhhQUFDmB/L+dP5aeUES6ASnKI
	Zl5j9GQqcAChvchy4Vj6ji6Xunu8tz3KxRcteWcO9MJ6WmuJgEU4JT7QAP+DETz750DXxEcAz+s
	KNT4YK+70Z/aL7QUX/WAJE3D7USiaHum0prPBSzKwSPpxNB4JXZfGiPLZ59F61laCeel3NaqUMk
	Q39QKOyedQhnrHeqf3P1ojEjFPqSHU9FqqcfURC8v7boSDGZrUJQXjxF0bafenCUiNckuRtoHa4
	mCVB9QUu+P4JZFHKEBPFPgPSuNZnSkNe6flTBNw1tUalhxTGhoiH9J4m5IRRGQJrtHDFOa+Q1qD
	KtfNjLeDnz1ZxckmF+z3u6M7nzR4mk7EeW3ZQ+JzsI6CMeE7KdCka/OCxqM26ahXHdWOVDW+1HD
	Ig0hpAgPV8gXQIHbW/VU1wedfUauA23NG4CzvEy9k1Qeh16Pm9Yf0j6hFEI7y4zYJuiXG2fXI3l
	vZ/swG055tsk/A+k4FZZAfKfawHX1JdNZN1GO5iefimXNS8Xyb+AezkkcKRfrNx7/8ypawhoKye
	TdkZyu5VqEmYuaOy/gGwR1Y8tP2mhuh2X3g6GrLW1Jcw/d50z/uFL/f7sQk7bXfDsx1XgO8oKwE
	DA+N3iWiSqYNPaF9QIhB/ItSt1AfJUABYuHiD4Rhspo=
X-Received: by 2002:a05:6402:e06:b0:6ba:4ca9:86b7 with SMTP id 4fb4d7f45d1cf-6bcc0c4ff83mr4954613a12.21.1796592876877;
        Sun, 06 Dec 2026 13:34:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:36 -0800 (PST)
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
Subject: [PATCH wireless-next v3 2/8] wifi: mac80211: use the ampdu argument of ieee80211_calc_expected_tx_airtime()
Date: Sun,  6 Dec 2026 22:34:27 +0100
Message-ID: <20261206213433.2093409-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_133439_569979_67E228EC 
X-CRM114-Status: UNSURE (   8.52  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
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


