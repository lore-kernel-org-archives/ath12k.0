Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29C7606A6B1
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YxTearx/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=kFzAdqYd;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=x7pdVIZk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GV4dv9OyrHSaya7uIYTnyGdzGnTMu5BWff9FMgRPnbc=; b=YxTearx/2edz1t
	sBDsiJMZ4j00HG8NVQQyVeUGjmU6rjV8SeaoxHL5OEUqm3Z6+X8N9FPro7DleRk87+nrkJfRCkV1z
	EujY9h0IpqSq8/FoNWKaU77A4JbAhaWYjnQCJwApbylCP77gDWy4pZJd8YCisRKlE1W9OxsVVK9eD
	CJSMWCqBi8DBh3FKwfZBTOLMUQ99IvnQrotUc/c5D64qNnJAvE5LoJM2sjf1JxeGWqRcWV1DqiQUO
	CF718N5lnhOrh8sQ9JSyd4Zq++wXwGc83vgCZBWMiE4RT4r+sVPnzoV225tqGVj0sFvj7xNnSNSBf
	kgL/9jRJhtLOHe0qf1nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMk-0000000DTYY-1Vez;
	Wed, 23 Dec 2026 13:26:50 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMi-0000000DTTX-089v
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=GV4dv9OyrHSaya7uIYTnyGdzGnTMu5BWff9FMgRPnbc=; b=kFzAdqYd0xZphVRfC7RlevTtE8
	WP5AU9J2qwS353uby55+o8tA0ePk+27j1ua+trg/PVLiIuY+BpCWtjL/2lLYXoGKmeOuBEES2CwBo
	b6c+qWEyu+mxB6CudY7hKycScKu1gYhxS7t2moi1oWNzRJFw+mf+6LzRmUAxBRKGGGGMi8ONgDsRI
	FK4k5STk3f0co2qK5TrGt0v/H2aV4+C6BIuN5PGM9arZoA6YMnDIzNe0jEhxcolxRAWBwbycmixAK
	pC4Y6Af5E3IVKdFopXkFg/aOHPESmX4ItywdS657SnHCqxt1Zo/cg+Ayb0FimzmOei+BeI2HxgCG9
	1Q1FWWPA==;
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMe-00000008LUz-1REz
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:47 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c525b413cceso318788266b.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032403; x=1798637203; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GV4dv9OyrHSaya7uIYTnyGdzGnTMu5BWff9FMgRPnbc=;
        b=x7pdVIZkMiyFF5T1LP9PZo565oXHQetS0e+Vb/KSPld0ZIsKKKQbOX/CI1ksLY7gss
         +Q9TXdS7imUzo2LDD+Wl+mlC/a0ZPwVVQyP30oKITaT/9W9lCv34kxclXahOD1DCtm3d
         RZVSY8ZZiYDwCXaT7g+LeWxdoNGH32HlGkFgjHrSys84HDaGejgPrgu0BrH5ZG+ZyTdp
         9tt6RKAmciKWFwvI0zTus+NaclzOwPIKkc5QnmipKkCEOA1hzrTPyqcMZMezaWkBUvQC
         m1GOxF7futUyVDyRn5u9uno7fPpmXUqSZ52MkAL9JUzISRJISl6w+c+luIOOCY4CAXO7
         mbng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032403; x=1798637203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GV4dv9OyrHSaya7uIYTnyGdzGnTMu5BWff9FMgRPnbc=;
        b=2G3q+SoigifPBmnM799IUJ7w1+SRjXDp2ScNdugKWxPTa51fHJ+7a3zOz2wL2J/9fM
         i+Tmk/Q3oO/go77p1yu2yPRGkbEu8Os+GAv/FoN1C0PtIqGWcQdUXYewfrZ5voMU6X5b
         OMRuWkBisHpNZ7DeQDMRo4sigHJ+F9U/CtK7z1X08pfgQ7QCgmLeN/CyDJgpnZGUbety
         N84egpXYRylJF6O0a4gfTDwYVA0xjii1C/337vcv7a/JrNT+qZb3orwxJO8ERPDpr4G+
         Q/YALTLKzdyqbxUdTQG9BIleOSjWbeIZUYGmS+0hV4wiDwD+X5W+h5ZCPiwS2UW4l30d
         WMVA==
X-Forwarded-Encrypted: i=1; AL+hErFk3JZutrbAcBtW1R/PSeLMPFLF7sPxkjBJ1NhmHqWSUPq2D1I+6yDIP+b85/B8qKS7cbeul3g=@lists.infradead.org
X-Gm-Message-State: AB4q+uG47DZBuDhhVMhyWbXqSJZn6vi6Etph6dw5Au0s5fJiD26HBAM2
	r3V/AyCtX10+x9/P/TrCucW+pAX40EI2R69dZ8D22RD7iQ1TgLpzf5ExIDTNqO1wdQ==
X-Gm-Gg: AZFdTZe1g1vHyCoNJXjHf84TGDTpAE/hveDwLJA/gtAFNIaF3Zw2hyJRARQpX/mzSAx
	/UvZaE67BdzIVeNSLTVgy9HCQ4UAZ3kKzKayyG9NPiaFqR247PXdJdKMbmMCgs7jCgaxsTgPtuT
	X0Hy+4m3GC+0s8Z+YMQOD1zSbk+zJFXbDH1vJUZdgjPma2C0SsTEpYtFmY20lJVvrxGB+qVRrk8
	Adk7jxhliWMMUK4MYnSetbFqNyfAkKRHyatjvm+wRJiQHJUankg60CgxNd58PKhxHl/p0RwJpxd
	p9nS9ZLI16KBCB44PhrozS6evFdCqBOt0LmI+zo50FsppeYeu+Mu4I6BdL8qESnBHhjiWnPHFmg
	SsYFiERcdGhK5usNYWqH9GwmCfx2OuhAxGWyjmTvxGDI9H4tiFdudSM0CsNGDHK9gaNMsQYiTKb
	+2Kl5JL7z60iWLVPZO3vcwswMTwzkRY1f1ADgAeTA8U6DT/SZB63OUeVKfBbv+ol8H8wOB0Ivxr
	vDq3uuqsHisH2uOCDoTNYoGcHXOmIFXKNdVz8M6ILNJhvO7UcPBx/7Oow9/pYO62jonA/cTWlCs
	X9va7m4j7tD+Caxt2lY7YzkIq6RA8UfNifm1UCj7qupWY693aulbkA0CEQH/3Av1aFnbcGK2Hrj
	/M25XpvUVI05pMnsQyAarBY+1b3NqOwWPlOsSPOZl7fSDiUzuy2Dr72woL7ZtIRsxj7lDyEvQbb
	rP2ZB3EFerou8UW97/WzXUANQxn7CAOUsBd08VKXJYgSwgdKr+Nx2BiDKfmxTbLZmEIJ2khkbzI
	wRIjfG2rn8UCuxPtrdcxgftKDE3ooVh9mV3VPQhhitGeRCO3xe8qcBcKRrGgoTB+pbr3Vqf+AsT
	Mwf9lVJpNA0Bgvjm8FXYxts+bjMuPaBmSg==
X-Received: by 2002:a17:906:99c2:b0:c59:c1ed:e4e5 with SMTP id a640c23a62f3a-c59ea82506amr366363766b.38.1798032402990;
        Wed, 23 Dec 2026 05:26:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 06/14] wifi: ath11k: do not read a peer after dropping its lock
Date: Wed, 23 Dec 2026 14:26:25 +0100
Message-ID: <598f53df9d2acdd9b6a2d52fdb0ea06fb57cce4f.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132644_385427_0E6B3FD6 
X-CRM114-Status: UNSURE (   9.95  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_peer_unmap_event() frees a peer under base_lock, without a grace
period. The events for a peer kickout and for a change of its power save
state drop that lock before they print the vdev id of the peer in the
warning about a vdev without a radio. They read freed memory when an
unmap on another CPU comes in between.

Print the copy of the vdev id taken under the lock in the first, and
warn before the unlock in the second.

Fixes: 4c375743c5fe ("ath11k: avoid unnecessary BH disable lock in STA kickout event")
Fixes: 710a95f95586 ("wifi: ath11k: Add support to get power save duration for each client")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/wmi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..2ef1714c45973 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -7546,9 +7546,9 @@ static void ath11k_wmi_event_peer_sta_ps_state_chg(struct ath11k_base *ab,
 	ar = ath11k_mac_get_ar_by_vdev_id(ab, peer->vdev_id);
 
 	if (!ar) {
-		spin_unlock_bh(&ab->base_lock);
 		ath11k_warn(ab, "invalid vdev id in peer sta ps state change ev %d",
 			    peer->vdev_id);
+		spin_unlock_bh(&ab->base_lock);
 
 		goto exit;
 	}
@@ -7906,7 +7906,7 @@ static void ath11k_peer_sta_kickout_event(struct ath11k_base *ab, struct sk_buff
 	ar = ath11k_mac_get_ar_by_vdev_id(ab, vdev_id);
 	if (!ar) {
 		ath11k_warn(ab, "invalid vdev id in peer sta kickout ev %d",
-			    peer->vdev_id);
+			    vdev_id);
 		goto exit;
 	}
 
-- 
2.53.0


