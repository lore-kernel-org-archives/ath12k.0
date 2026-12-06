Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10E760A262F
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 23:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=guT96vv/;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qXN+mNQB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K/NfEdvYA07lkuHyNo717g/XlAnj1IJbta5uBdUKOcw=; b=guT96vv/KUXPnq
	e3MYhBfcO8mHatJMgrSG8aCe2pSJoZ+QnQPvcgngGZ/oWgRS2gwXnTV6R5wvv9ERUGbr79ImsG1/T
	XgDu1ZiYjgWxAIT+rSVnhpoNXT9AE2Z9Bso5SSVk+QQc6sHSy75SUh2Kiba5U/x7U0PIJukbKi4JB
	W5JZmzOum9t5kV2cketYy4rxHNxU+eIMEIYjIIRKCCoOEQxcjacIJ/Zf+jmQsz0Yd/QR7xfY4L5tv
	ndiGkOPf6iXdB81i5zRADcmHjOVdTiIft3JEfgRWuVLGZCHIID1B8Lds/U6oOaZx0rzIuzQOrjWli
	h85iPq0t7XiU3GCFKPAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHj-00000004Brl-4BwI;
	Sun, 06 Dec 2026 23:04:48 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHg-00000004BnH-1uWO
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 23:04:46 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c55429585ecso149139566b.3
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598283; x=1797203083; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/NfEdvYA07lkuHyNo717g/XlAnj1IJbta5uBdUKOcw=;
        b=qXN+mNQBwiuGk2HCC5RpSLtQewvl2AK/hu88SFbBTEINnLuHzZ+YsF0p21NeIjigb6
         Nv10/hfLVXMw24fICW1WFG21lYYhFNI+Xqv/UVjO3CC7RiS2ePZTN0kQnhyX4q3pwgzB
         Wn1usB2x+seTbVrX5ZRmT1tH7NqCz4p6plc8sMxpsUl6nhUaKzf3YAgbRLLYxZ2hQrWf
         PWwt9Zme3EG/bErY9M9aczguhvtFxAGsU2RYTJfAxZ0WciO7+nUozmd+SWS8OcIBmz6i
         tl6OmrxR6ul5Xb14w/YZwxQDmY7Sgd9ITvUmD0B3QAWDrqTMZuecMFA/cYsy/JuyaTIi
         ZXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598283; x=1797203083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K/NfEdvYA07lkuHyNo717g/XlAnj1IJbta5uBdUKOcw=;
        b=WLn3160quQd5/xfZuzWh2a9Hzi06Dc5r8Wv5ui/q2qRQph4pateboRQhlIfBZCN0xC
         1CiqO7N7r3BoOdPzA1wkTJiri+fdLzPpKVFecufrV/4+kRBTcnaPxSd6ZyCq3qq0Jhxs
         4el61Dq6f14oxXa7fXdXWqXiXwArL5GIUmCB/7+OrpgofqsrSDi1+KB/DHRZqZxeZfbt
         0AsxYzfKBPJ9WoxlrjgYHxpg2bbr7VSidcTk3gNsj16eK6pD5vcT2pHJ7eR1MnGuNOXc
         q4w6J7FHiI2JjZlBSKUYZUrk5htJ3u8xcPfYZwRm9sN02YZSqsIXmBRW6t+lXSweLXWm
         cUnA==
X-Forwarded-Encrypted: i=1; AL+hErH3DegEVnz/F+GRk1UFJSmI0Im2xRqAkDghv041u8qw3HlysO98SCa2rYQkEthN8El42iP6NBY=@lists.infradead.org
X-Gm-Message-State: APuU4Z+G9oSY0OsB/1Ft8riiL5EHdE+gEA5uPJeqWBHInhaicpzlSgp0
	HegO1+cCpaWSqXJ3HWS4j/rYQusmXihmwiZb7nfNDSpTjzT8CkLOIGmW8ci0Nbvrfg==
X-Gm-Gg: AZFdTZcRoNu+nPWAGnGcQRqG5bwhMLN+qOKr+UGrXfSGLIJcT0ht6cidQlccVBnRNL5
	a2ZK/JjblBnZO35lt0NKX0IuhHHi0Q9/jlrlipBcIZ5ey+hfn73SSyEaq/+G4ff/5XVVG3MjC10
	bw4Uo58zkDf5dmgSisIaXQsL4RIuZhTsG26gzdtqn+ponNHCcsQqDAGVq7P7vWp/QDC+r5MFsaI
	m8bgCNz30VtzgwJQ/BP6SejTIslMNZPmeyqVzCrRAjMGHMXWM6e98ssF3wZrrh2q7DL2DKE509k
	yY2c6pI33rTnv5oiQ0eHbk3XteYDPxliwcf8g4OUbZsLYjUU9Z69EswJnkVDimP9ahuU3r6Kwjp
	hu2dv3tOcUecEe2cZnCMVL9PIshLitFPwQlHTI+oA0qIEKf3foOnuejJG9PghxjlSDKcQj5V0Lc
	bBPG7u6sJp2f67eqSUwX1z630ONl+XYLDKlB3oAdZbHVUPK8Z92vqYURJnVE7OcEsTA4yOw1sXJ
	/koqnr96P2k9AW6SOV0aqzZODjup4iDaNwc3+dDtX8RbObGgzRgH2D/ZotUOaAE6lTMDHYWKIR2
	2sRf+xdZ3dSmOgE7xV/WnGMvg4CoD/IHsZCGmhnGbbB2RtjaCZAWtT1gwIMDlv+TCuNzw+0fUrD
	Tkft0OZ63AVGY2Ej/vwHj+RwbKi/hIr3WkLdA5d4aRSW/gXrw7bkGKP8nnd9cwqb0WCDx6VhCf1
	PuJI9fTfYujQ9od2r9IEA2VnRekEru3mjsZnmGe+r7mU+I7DG2ELruQ3pPNfpMzD0fKgesraGSY
	PI45HSQqrN4ZkdLGxKvEfMNz5I1ZZW2uDli6GcuNHHNg0NWpdMGEPltKsEkj7N8d9yblDLRzULD
	KfyoOFDRLtpdMFDEss7205oTCZphYUQD27grIY9luy8=
X-Received: by 2002:a17:907:7b99:b0:c52:6163:7068 with SMTP id a640c23a62f3a-c5262542f2fmr468507566b.33.1796598282860;
        Sun, 06 Dec 2026 15:04:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 03/13] wifi: ath11k: stop the RX replenish retry timer in the CE cleanup
Date: Mon,  7 Dec 2026 00:04:26 +0100
Message-ID: <20261206230436.620621-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150444_889316_FFFBDF7F 
X-CRM114-Status: GOOD (  11.18  )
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

ath11k_ce_rx_post_buf() and ath11k_ce_recv_process_cb() arm
rx_replenish_retry when a receive buffer cannot be allocated or DMA
mapped for a CE pipe, and the timer posts again from
ath11k_ce_rx_post_buf(). ath11k_ahb_stop() deletes the timer before
ath11k_ce_cleanup_pipes(), but ath11k_pcic_stop(), the hif stop of PCI
devices and of WCN6750, and ath11k_core_reconfigure_on_crash() do not.
A timer armed before either then maps and posts new receive buffers to
the rings that ath11k_ce_rx_pipe_cleanup() empties without the ce_lock
the timer posts under, and on PCI removal it can fire after
ath11k_core_free() has freed the ath11k_base that holds it.

Delete the timer in ath11k_ce_cleanup_pipes(), for all three callers,
instead of in ath11k_ahb_stop() alone.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: 7f4beda2ba03 ("ath11k: pci: add HAL, CE and core initialisation")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/ahb.c | 1 -
 drivers/net/wireless/ath/ath11k/ce.c  | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 27d01411b6e9c..5dd2b2e7b29ec 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -402,7 +402,6 @@ static void ath11k_ahb_ce_irq_disable_sync(struct ath11k_base *ab)
 static void ath11k_ahb_stop(struct ath11k_base *ab)
 {
 	ath11k_ahb_ce_irq_disable_sync(ab);
-	timer_delete_sync(&ab->rx_replenish_retry);
 	ath11k_ce_cleanup_pipes(ab);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/ce.c b/drivers/net/wireless/ath/ath11k/ce.c
index 1e08b0970b148..c0655a55a8261 100644
--- a/drivers/net/wireless/ath/ath11k/ce.c
+++ b/drivers/net/wireless/ath/ath11k/ce.c
@@ -866,6 +866,7 @@ void ath11k_ce_cleanup_pipes(struct ath11k_base *ab)
 	struct ath11k_ce_pipe *pipe;
 	int pipe_num;
 
+	timer_delete_sync(&ab->rx_replenish_retry);
 	ath11k_ce_stop_shadow_timers(ab);
 
 	for (pipe_num = 0; pipe_num < ab->hw_params.ce_count; pipe_num++) {
-- 
2.53.0


