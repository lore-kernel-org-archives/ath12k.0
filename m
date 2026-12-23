Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B63B606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pa+4NJpE;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=b26rVTEt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SHY1UW5KdaFWwma2Kwk8LhNlYc/MdwVemhj3UGaGF7E=; b=Pa+4NJpEwZCcFQ
	324FRKcqeOv0eEk2PdqAhAgSzKvqueg92TGipKB/l+443gdBrR6D6Q5pBM/k3/hwJ/hevDToHkV+y
	xIAuMTYov/HWgf4zbngYMz5QR3qKDBs95Zx/pBG9GOgbna/wSuyeZ8ULJ3swb9YNPEMMKGMAydw5U
	Z/1aLeeiGimfAoUoBY/KGfU+IQvMQ35nw8MiPTZE9fuPI9lQB+TkV4W9XVCpksiiYHv2NMrfEJqQA
	vuvjuXirslHm8h1pKzg9w6QLdFeS734B1Gw1+YuU88Kg3evz35i8NrJ4jvef8RHQ44VM8/ghwmeXD
	/XRUR2tMVKuhVpDro14g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLSt-0000000DGKe-3iRV;
	Wed, 23 Dec 2026 12:29:07 +0000
Received: from mail-lj1-x22e.google.com ([2a00:1450:4864:20::22e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLSk-0000000DGDO-2YcJ
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:29:06 +0000
Received: by mail-lj1-x22e.google.com with SMTP id 38308e7fff4ca-3b049886bb1so11631731fa.2
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028936; x=1798633736; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SHY1UW5KdaFWwma2Kwk8LhNlYc/MdwVemhj3UGaGF7E=;
        b=b26rVTEtXCT6bXPiGX2SkWNAnF+/y5aXplALN4H0tQLUItZeggGXv6OftntRGRWlIv
         bdEOjjjKx8b36FdE+VRK5JE1e7aWT5EjgFtz0hev7OgKwMZJZ8ncpxtOMxV69aCf3c+X
         uMXPw5c4TIOT8O5IEVjOzkd1o35ivL/4bQO/Op4oUUOchRQdjISvgufXGXbSu/imILGo
         +0vD3rPWziYyDn3Y8gtZdnUmhBXE6MjmVk2rjI7IeuBE8ykeJpNflruLOrGgFtHCVjIr
         CL7X2GdVXuTC3oFK39e3/bqrU7GciGPe4dcWcGa+bs+sb7j9XWxEMNTm8+jxeLKGuM8h
         llFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028936; x=1798633736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SHY1UW5KdaFWwma2Kwk8LhNlYc/MdwVemhj3UGaGF7E=;
        b=XlPJoYnG8xBfeM3U3/AXSL2xLBeUE7oxJD473IaKA32Fjel3y2jF0eamjDOmwnyMhp
         ECOmh1K5/su3nuUttgO+2SG1goRU3XNucao1fGFM8ZuI49Ksfm1to9h6ZdNo050Gatxa
         rCDCX7Zylspa3iu/gTdBpWVFKYRpw+8Gu8zulIKnTsJWeuNIMbLhZeU0sw8/5uU/EjLl
         07SjMbgdDAJI+vPmpthV1lo/o227s2TJbVcn4MakLJ7O13kNIGmv9K6icU1mW7TsJXD1
         2VBSCRDDsnYMcd0hGyUNn9GNLipXcRu6eMKNmod3SN2HW0CFwYLNPEtV9ghWcq+8zZG/
         vxeQ==
X-Forwarded-Encrypted: i=1; AL+hErH3IykVrG6iMQ0sEHtX7f+sjSSinEwBindZR103mAfq5Z0voqnSqVsRS6yVF13ef9PTbM0ESVU=@lists.infradead.org
X-Gm-Message-State: AB4q+uHQQs3kGivQOnFq7lbTq19VeNcT1G1rvXpfk6yOTT4ycTwC5pOi
	PTSaSnY4IZZUSYwWE71OKTrzkkkRZpQjw1jIN8hNntxIT1Gk5nX8phGDDbDaP/L9LZ1fLZe7BbR
	KhdUsfKib
X-Gm-Gg: AZFdTZdTDUdZxTh1KUL2ychuqc6m5P5ZZAuh4VNBboCZr5S+lfWJS6A8/oUnlfgYPg3
	EJbYE1dcpoObiKM/Jpb1rrqleiAVCAN12C6qlN9vgNrQk5CpeP4JqQy44N4IkwCby2Uey6CbSm4
	zhtO6QCwO0f6vt+JzxMVOq5npU4+TWbYrldDt6yw01j/dwoMuF83Hec5Cn4NBlVba1UbY/a9D18
	B++nshpGVfBeWl2UkIVJGd6oq7B6auLYMulh7P9yzyTcd2y+aQXpgbRHob1zq8GGZRdZVvCFIgG
	/tORMj2bvCIeOpyp28qm+0TgJB+YaLIDzpFvDSbpIRPodKSds1HCRDA0QvWvmZC2aKeaf4Zjxk6
	wFmsLPy3JxXM17km5ObXadSVY5uTsalL6I8eHtWO6dugmAsmxXgMBu+YxR2vT9z+jQ8/mhIS8jy
	gSEWsn+g+5hgdHaCrxY0x/1XSKiPantHLV1B7QyBohNLXFVv6ObRoXJQeFL2ICyksxL3P7pbYTR
	ZImGSy9AHTa55Metz/wCXXGyn9yFHolAkeKUBmxHiDjmrS9qPXei87M1nfTUjJZRRN0MVTRU8I6
	x4oLYU30bIuIPjZ0RGmL4YMnyCww8JTNi3nEo56FaCPWRoCBQXQX4ar7PVNe0GawyaRDjLC9hBH
	eaulmjQNnvHHsADeljgNN8AZP2GDAuoanJmTugsWgUCvJt4M4REuKEEZClCaOne5WqKjuzyWVhh
	iQ0IeFQr8aUilO/BTbUiEb035K1VNW6UzDkvr8PgASRwEhLH3QAqHCMoKaYoBdJlOM1QRVMwveO
	2xfS1AYaFmpIxosvLM2IH8SINRZoTKk0iMbnv7NYH8zPanixqvgtvYdNaoOjKMrkERXoeu/WHhp
	O/1JqF5ADhy5IAtab6WS3UEf2NhfBhMVIjuixmV+B6zvGhKUXL9JVjw=
X-Received: by 2002:a05:6402:3511:b0:6d4:6896:c6cf with SMTP id 4fb4d7f45d1cf-6d46896c99fmr1270470a12.18.1798028506719;
        Wed, 23 Dec 2026 04:21:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:45 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 4/6] wifi: ath12k: keep the maximum A-MPDU length of mesh interfaces
Date: Wed, 23 Dec 2026 13:21:36 +0100
Message-ID: <34904990e8140560388f10ec662bd025da08ff1a.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042858_685753_83EF2190 
X-CRM114-Status: UNSURE (   8.44  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_mac_filter_he_cap_mesh() clears two capabilities of the third HE
MAC capabilities octet in the fourth octet as well. There 0x10,
Broadcast TWT Support, is the upper bit of the Maximum A-MPDU Length
Exponent Extension. A radio that supports an extension of 3 announces 1
on a mesh interface, and the peers limit their A-MPDUs to a quarter of
the length.

Clear only the capability of the fourth octet. 0x40, MU Cascading in the
third octet, is Flexible TWT Schedule Support in the fourth, which stays
cleared.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index ccc5e2d5e24a1..2a007f47b01d4 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8885,9 +8885,7 @@ ath12k_mac_filter_he_cap_mesh(struct ieee80211_he_cap_elem *he_cap_elem)
 	    IEEE80211_HE_MAC_CAP2_MU_CASCADING;
 	he_cap_elem->mac_cap_info[2] &= ~m;
 
-	m = IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED |
-	    IEEE80211_HE_MAC_CAP2_BCAST_TWT |
-	    IEEE80211_HE_MAC_CAP2_MU_CASCADING;
+	m = IEEE80211_HE_MAC_CAP3_FLEX_TWT_SCHED;
 	he_cap_elem->mac_cap_info[3] &= ~m;
 
 	m = IEEE80211_HE_MAC_CAP4_BSRP_BQRP_A_MPDU_AGG |
-- 
2.53.0


