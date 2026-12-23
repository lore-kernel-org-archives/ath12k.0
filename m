Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2A0606A6BD
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 06:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TIbFb16G;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zICQrgXY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VGugSq6W8afQCHKLt662nMB7UnSs09QVwSOapwsZWXQ=; b=TIbFb16G8CwbzL
	oCJJkjzLdR3VKP2xbx0CE5Pe8m1VHWP2zqivMXE9dfcsnH2/WXhjzoCkxZdrIWKA4AAeGtNbT6Zlr
	R1INDwcADWZIdzqcLJeDrn1j2kdX32RNcocjWCb2P/Ge0/NG8YH2eXTIkwoLpEOz/qHV6IbJrv88o
	UJPHusQXUbGw+3G+oA1yOnVtSsTWYYHjRvRoQiB9K8+j2X8UZDj1knVKdBNqxJ654xa5iNElNXV6f
	rm7ndeRjyP746oQVTokj49Kd33wdD8KKuLOeDqTjnBlcTHqKWnY1LINcVujMIgwb6Pn23xseQ81R8
	HEvFKtZ9Nh/HtCsbzOXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFz1-0000000CbbU-1wZv;
	Wed, 23 Dec 2026 06:37:55 +0000
Received: from mail-ed1-f46.google.com ([209.85.208.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFyy-0000000CbWr-0tDt
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 06:37:53 +0000
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so1741836a12.0
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 22:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007870; x=1798612670; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGugSq6W8afQCHKLt662nMB7UnSs09QVwSOapwsZWXQ=;
        b=zICQrgXYGCwBuhypR1v1KlpaBM8wGiw2JXEcG1NuHfmoqBiV5n1M+F2tcvP1gsn0cN
         sZYNnBkbQJVCO5515lDS38NaBV2nsU70D6ySOeSC5OYrrjcLHL8OdSmKX+T1b25b9Bzm
         Q43oHPnJQTsdSDtUG/Yfv94EogLN+CXopEo5dKzKp+8iqbrGLQbkHA2Vo5UlL6Icytvc
         Dxx/tDf8UKwUqQq/yAE1qaI5hKfGuhRKq4k2h8Gd/FRnOCAFA0wtrScbcnWfxRcMrsow
         mZhR+BVcsE2O3Dw/pNFGGLxbL6jG9vx5qxq94NxYXlFUJoY9na5Rvr8dJxRsccUS0JLe
         SP2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007870; x=1798612670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGugSq6W8afQCHKLt662nMB7UnSs09QVwSOapwsZWXQ=;
        b=GfmkTvDI8ZUr02nMGyebAIm71iMvnA/561uHgrR1ll7K2pAONZZ1MF+5udZBQu60Si
         xnS8/FR/tThgI1ADNFGVXtGbxIJggHazsaWq5LVzQ6qOEYcGyL7L5ZRklxT6sq9w+BCi
         T4IbHc7Ze9Z9mESoQNc8KwF7jKLxj/IX/Y/26RwfjJa6x1F/ofex5Td3H7LuA/VcBfQt
         8Z1PpQ96n8xfNqage2m3/NadORZTt65W78ynl0BRvLZl6KOsGy9BPFWzisAGxr1ohT2r
         p1jIimWxXirBZi32FKwc5vqhYQsvohe1C01QAdrubfu8mEY4aHkQVSI3zK+m4/UP4m4i
         scBg==
X-Forwarded-Encrypted: i=1; AL+hErHAFcc3sDv+cJpG/qBOUADV3nitFDAMhd7jJY6Vss2W+bI2Xvdj/fPPM2hGLHtEIagwgpZGMDA=@lists.infradead.org
X-Gm-Message-State: AB4q+uHD7Jy/6ZVsKOoJpTXUj86WJmgrZ2yCp4c2kKzpHXTPKFUsFEg9
	/mbIzW7V2OSNIXiD+ZG5VW5GA9yq1jWPPvYJm/WkZrVFw6zkWTuprHHj8gWaSzSZsg==
X-Gm-Gg: AZFdTZfwFnjT2CtcXh3r1YhqdjZwbY/hNzDGgVuG+Vud+9iM94pg+150NdQbRKJhYkf
	ZERFsD1wkDKNw8lMj9uYlmi8ATEKzgS5vERbKmjTirXRhsmkEF6Tzgd4+n2t/QuDpDfdol2cAiq
	LQ/TteSHI6tN40ZNGtdDpuO13nw+fXTNm3bZzqu7QwtdqYqeikMVAHOfLF0ZXwNpWFC/El+xRXU
	jlenI6LTKT1DEaazJjbCvfnIHf03SWKtK1NUKITjwzNFmScicWeqsjVCWM2E4cd5URcafrTgSgx
	30O0RDC6OcGI69KkixVT06AfVCdGPw8t/JIcervK3LWDz5T5Tj/3AfNgfU4LMPmdSK9C+dYCCOX
	4NB8oCp9AbDLHxfs+vTmg5ynlLIPpnHEuIhD33OkrVEcApLweMQyEYcgu054iy7nTumU2tTLijT
	P4wbo6rjok53kjrLlQXoh/cQ/kuwVwdId5tMZOx53xO6bSkGUGmDyx5qkofMpEvV9IReLW+CNab
	k4Whd2qHHYAgN723tPM99UOMP1kbrZeRUjrmndGQ5GHMggRBkKUFPYeokOJUxC2nHlKKOdhmcUA
	3AL5VaiVS0kfoufYYr88diI0+ZSkYreylq1SBeydOoI9GICG//D+cqBgMVIiqr9TvFBHcS8ttL5
	7w4XdnqpbVStk4Zm+vD6zEhaBCBf55KrE/xG7TPO6kmZuTmIMwHZ7q+OX9gvYSIgzelMJbShyJF
	2NqIpfhsuHXs1e0gE2BiOtgDj7Q9SEexTa5x79/m7nu99UHRSPtVAIJxBGGQ4ZxFuPJ8m3e75fW
	jtfnxwZmgDiXi7aVDnK0F30ZtrGdpP5OjW6Gvm6V3wnXCyI1fcTmWAoSPp/i/bYtb7ZLPuqD4Zu
	e1hSYVUD6vyCPHvFaGRsy9nhE5ygJbCEOg==
X-Received: by 2002:a05:6402:210a:b0:6d4:8a7d:ab72 with SMTP id 4fb4d7f45d1cf-6d48a7dad6amr740953a12.36.1798007869917;
        Tue, 22 Dec 2026 22:37:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 3/5] wifi: ath11k: drop an EAPOL frame behind the first MSDU of an A-MSDU
Date: Wed, 23 Dec 2026 07:37:37 +0100
Message-ID: <48fc80081f4b4067a6b87178bb059cf4a80ee1c2.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_223752_275016_F69DEC17 
X-CRM114-Status: GOOD (  10.91  )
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

With Ethernet decap ath11k gives an EAPOL frame its 802.11 header back.
It takes the header from the RX descriptor, but only the descriptor of
the first MSDU of an A-MSDU holds it. The others have the A-MSDU subframe
header in its place, and mac80211 gets a frame whose 802.11 header is made
of the addresses and the payload the sender put there.

Drop such a frame.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6008629ffe6a7..429a3deda054c 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2256,6 +2256,10 @@ static int ath11k_dp_rx_h_undecap(struct ath11k *ar, struct sk_buff *msdu,
 
 		/* mac80211 allows fast path only for authorized STA */
 		if (ehdr->h_proto == cpu_to_be16(ETH_P_PAE)) {
+			/* The descriptor has no 802.11 header to put back */
+			if (!ATH11K_SKB_RXCB(msdu)->is_first_msdu)
+				return -EINVAL;
+
 			ATH11K_SKB_RXCB(msdu)->is_eapol = true;
 			ath11k_dp_rx_h_undecap_eth(ar, msdu, first_hdr,
 						   enctype, status);
-- 
2.53.0


