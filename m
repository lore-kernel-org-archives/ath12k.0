Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FF4606A6B4
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oBkuCGA4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=mlMmcz40;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wFNN9Vy9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CWHL2YVJhvqjaV+OIA7V4CMYPLl4Y5hbkKkxJaNAO60=; b=oBkuCGA45FtskK
	I0GV4Tq3ZQEJCd02nJDK5uPTWuZ77hV0noFimdFBLvNzTwHFphsRnshQq8PayVZXxbwoVhfej2obJ
	rwUO652XIm3hKVY8RBYh3El2FpVqSF3XsgPV0b9HJS3VvlIjxyOJr5Jpg7jNO13OvzDrVjZFAB6bq
	f5lSY8DaY78tB/GxIUyOpw+4mFCB5fu2JKm3fss/wtR/DVy7oT8iAA8wm7IV55bkDrTrAOZ5sr7Su
	kzo60iGYK89CljOYIMgYmR29wmZyEbrJyQi9F7Xz+xLGwgmAKoOy2ZunGlYltlt4dzO4XTwxeKJt1
	Z8FevEge/DF+69EjHJpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMk-0000000DTXj-00cM;
	Wed, 23 Dec 2026 13:26:50 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMh-0000000DTTO-3iYV
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=CWHL2YVJhvqjaV+OIA7V4CMYPLl4Y5hbkKkxJaNAO60=; b=mlMmcz40OmLlxEDraTkSBwnDkT
	l5fivtz/TcXpZFUnZvQvghORIn9B+2FQNFkells2dUnHXbgE+nI8T5lxJfS5FDiNNPWgVTCNmu0uM
	4Xpdtan6SP2Hfbw/4l3X7rbxZzFxI0z6jPkWr98z5Do+6vXlZW9qguRc3qEMhRq5jAJOWFqW2ru6m
	RE2IHB/RrDkUE7z+0my7taijje0pMDzOtFdOM+D0fMo14TMRsFM8/rimT0ocxqxuooExvHlKyQ25w
	DszsjUv0be49VSw+/UWhX2MxmbjstUnq7oxaIFQNSTWsJ/JWq9/X+ioJBR6gxVWtvBjZDRVaI1kFD
	I2M3lVtw==;
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMc-0000000CHhA-3qbf
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:45 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c4d28f75d62so284496666b.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032401; x=1798637201; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CWHL2YVJhvqjaV+OIA7V4CMYPLl4Y5hbkKkxJaNAO60=;
        b=wFNN9Vy9OAdnErFU4vKymbbe3ozvkUbrqOXNhaU4b7aqivXEzs5BnahxDBh52rZKud
         S5pRiYQa5oqiMWxjWTGh/rpwImnLMpxdV1jrYE5asg/twRMKwuYW3tGJwy6eiZ4XfwwK
         WYoI1qc1a9O1KWs1Dh6MhGLpYYLWHhkHpQ2MojqYg3n657xANWRhbSkw8Rc8HkRm++a/
         AexXT0BRPPAYJLcZ2BNPa5npnrvgLpjajsEDxf0rfLN1ppB/dQdexIaZ15URmhZmvohs
         VAF1mPAkVf3VAPXYJn/wzKwTtzFLWH//dYp+1Y/HBgb4xt4MFpvtr/OiahKtVxh2MUq7
         7hGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032401; x=1798637201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CWHL2YVJhvqjaV+OIA7V4CMYPLl4Y5hbkKkxJaNAO60=;
        b=0Oa4Cz71/kT/5awILHZk1D+Be3dU0nStIbqrmnfYytGPkWt7FJ8XpJAhlhr29Zohc+
         Tqw1O+Ld5DrFba44fxas/3jHRuLL0KDVZ8inSDc+dIz1BA0WW9Z+VClgJKfMClKy5bkd
         l9jm/MObVbaDL0o2stc6oA/+vIA4qyaweP3+bbX7RDszJsjG/nskTknBh3eP/N3t0Usw
         ADQ0gAypFh1Gqwsvzzmy0Sp2qsUDNIPBL3Kq1Zseq0nGiwTIa5uHaTdlBwo8eHrZm5cY
         RmjxgcmQ1R1tsyKyPGBhyvosZr11lBbH/8VgnqPp0OKiDN7w+QY9poQW7rEWs4NSrUI0
         oPGA==
X-Forwarded-Encrypted: i=1; AL+hErGyNsPvOYt6G5ikKXGMxW2BUvFiSZI+eWsPc4aNL9mXSnbqGJrwNZ0Ut7+5Z9VjNax29PqU4YA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFIyVEsLGgbjjkR+9PaEQFrsh5L2USNIlXmaSqg/LpQaDzbBU2u
	YzMDBf9mL5R8JlFi2AMXGFi/LGlW8SuXIdhnmh55TRHl+L+IpAl7VVA7Bjwth/OlGnE0UrnYClv
	6jwI6oOKA
X-Gm-Gg: AZFdTZc5R8+K8EufgEeQqKuNC/aG+OF4yVQwmPosOjCZHe+q0oL9E/njfH3mWKRLo81
	2koV23ovwXif8xC8YKNCf3koBZ8LcqqDXI/2D9fySZDZBXGppf+PHYK/iQldM53IlZ2gKQEyAIy
	SYHTFYse0UprugVCP97EhjMgCKOfrK8ZDothiQqg/tGdiKrAJpLL8DFca7B+vFjr8K4s99hzBSp
	Ei6GNYs1M5BZ9wShJuGCluUtzq2rpGn4yusCF8DcMpVsaXAEw6MvOOr9jHNy5zmKxURilOqgNzz
	PcmL8u557KU6wqGyzZz5ByIR7VPiaD6RrnfWHl96ft/LwtPEGp6OhlKpuQYRpqMt2QGN4TdH85A
	KTIz9uPb8YzG0bUFrr6v420Jz0Vl0EGjsk/codcSKmY7B8afdR2O9R2S5dbsoprUBEM/Q0c9KSW
	hBuF/TSKoonlKCE+4h07GaiemzsJ3xi+J79sEtGYsYHVBbcwEphMs/kCQoGpQe2w99i3h2LiJnB
	ZuFbc67aYmpVYrX96TbIp9z02vsZ56qehmcxhuj/KFZR6etBZK+I2XK7fr6vdnALmEh1h9Nk6hX
	8rBgfwEy+Q8lnaDC1RvzNrRPGn9bjZc/lLigTtdKIuHAu6yC2/7DR4yBKNVzTw6j29loQTkGA5W
	jIJfmzPenrTYzUYLpJGRdr/pmCGWR8rGPotxZ0xIMii9IDpYKsjAVum1nKO404y8FOoDq/4ImBY
	g057NmhsSVm9pQuICcVQsfzab4q9beyYGb9L5gRZeKq1OhvzWch6aT0N9hH/hOTRYXW2ualtTye
	/Eunl+dVBJr/hgHE8MdBVrguBXI14U70NJOzDclQT5m2vCvPwwLlh9nei2VwOBx6Dag1qO+z6lF
	SheRdaCMzC4/m1Cdk90p1G/lHxeqDQhlVw==
X-Received: by 2002:a17:906:c150:b0:c52:5d33:2dc2 with SMTP id a640c23a62f3a-c59ea5e33d9mr352464366b.5.1798032401313;
        Wed, 23 Dec 2026 05:26:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:40 -0800 (PST)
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
Subject: [PATCH ath-next v2 05/14] wifi: ath11k: read the station of an HTT TX completion under base_lock
Date: Wed, 23 Dec 2026 14:26:24 +0100
Message-ID: <0b9de5356548857ce1d8104c3e8418c885473351.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132644_207998_48F9BAFA 
X-CRM114-Status: GOOD (  10.84  )
X-Spam-Score: -0.2 (/)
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

ath11k_dp_tx_htt_tx_complete_buf() looks up the peer of the frame under
base_lock and reads peer->sta after it dropped the lock. The peer is
freed under that lock: a peer unmap event on another CPU in between
frees it, and the completion reads the station from freed memory.

Read it before the unlock, as ath11k_dp_tx_complete_msdu() does.

Fixes: 6257c702264c ("wifi: ath11k: fix tx status reporting in encap offload mode")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index e54e2cc199fd2..82cad7c7c514d 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -374,9 +374,9 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 		ieee80211_free_txskb(ar->hw, msdu);
 		return;
 	}
+	status.sta = peer->sta;
 	spin_unlock_bh(&ab->base_lock);
 
-	status.sta = peer->sta;
 	status.info = info;
 	status.skb = msdu;
 
-- 
2.53.0


