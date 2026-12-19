Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C454606A68F
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 06:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k0ne16+R;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=X1f6wl1U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kSPNO8Jfh/qYCYw4zYAsa+Q5MhEea1nps68gmaSgi7k=; b=k0ne16+RoVDUOg
	BCQVvWvU39qUiRwqiNC3/XLRwyVxcp8+1GPsxZR6UCcDXiGzXBgS2lpJRmfhIVwrblhZsorKNKMhR
	/ZfCjoB5zzldoeUyC3IEXBl/7BKNqpxTQYedzQyZVGkFflzr/NABdP9XKMw9Ze7kIlNEh7v1ObKS8
	LfFMmHcYa6H+EdiJ2aOo0UO13yJ5rJ8iT/kaSJX6qCk45VBoIilNer0MP99z0ULFSF0unVvaW+iNq
	FGi55QPSLCFetpOiL8CLvRJ+htFXxsVgwarjhiUsCoLi83cyj+mnIIS9lFb8h3m4SUnywFCDmUG4g
	0bwpCneJyYLTV7ZcWQ/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUQ-000000048JM-3NrL;
	Sat, 19 Dec 2026 06:00:19 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUC-000000048Dy-3U6H
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:07 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c598afac7ebso134656066b.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660003; x=1798264803; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kSPNO8Jfh/qYCYw4zYAsa+Q5MhEea1nps68gmaSgi7k=;
        b=X1f6wl1Ufp1yeggQ+HGxqZ0O4xlMhEpGwSq4me/rmH1YnCqrL7PVlinhEFbvl846eF
         NR9NNToc2wHl/a7yhFo75kOWIBNedWkNqyXvVxcVptWK4IbfACn0t6H4pYVunAB71nCr
         R/FnKRl5uHoNClMAznjO9tO4So3KomaLi5sxbR9qWKtmG5jsq/g+r2hSknxC3tw0FBWS
         BbxkA5igI5jmf37tCoVylrkrfyUaJq134K0IK/YnNvqGjkaPqUDjdyL97360rTy6ANQG
         ZrNej5rsMLlfad0BJqDBPCw+/5pw/81JinR9su2pAQlv6FDVDomHZU0PK3vTY61JWVqq
         2/dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660003; x=1798264803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kSPNO8Jfh/qYCYw4zYAsa+Q5MhEea1nps68gmaSgi7k=;
        b=h916tTf3KHKAFZX/5diT7XI2oyn5BP+nuJAGJoWdr9SodGwASMeIZf95Mm28S+FVYU
         wqczCC98tmJ2+PbqRjf/8yAbRnsMXmxTuiqLLXTiwmqBRq97PSXLrXu0WhL6GDjternq
         UntFuRr8KAd6F3pM7pXimy7ETYHrcj12VkdobUgqEfzWjqNKp50CgRYNUIrXndfuQ0Ij
         4pYKol+Mc+2A92KI36lMJdYfLnYPW0hl58jFRyIbPXtHgAk+UAkMkffmuvI7dZNkHEmJ
         rY4d0aP3TaxXuVcj6Yak1FeGV6m77ozh4OOscYY0Kij5/Q81X1c13QajiFh+aIa0BLzU
         FDXw==
X-Forwarded-Encrypted: i=1; AL+hErF0QVCSPfb1E4n/+BExlaDRvUnb+XtcVtztROE9KuDG86lUcfk9cbW8o5t7oncEPyWhiOqr+l8=@lists.infradead.org
X-Gm-Message-State: AB4q+uGiS+362NC6efnbuzEhd1vNHOdRi0o6Hf3jjW8mjoQOsTIexJK0
	un51M3BouaJjdvYeuv/P3mqOY1TyV+supZPKvjf37bjsSzda1tg2RxnFwhsWwUfEkA==
X-Gm-Gg: AZFdTZcvzV4sTMcfw1gvWND7Z1gVSzKdjKOYmWsOVnuzgavpV+eUk/zVv76wxBI7Y5c
	daGBV3On4M0MN5LIm7NU1eQFtXnW7S7tUIJnrDD4vkhP5DBupljUnv45YhqUYW3G/ZoecT2Sm33
	BH3bkNYcdYEcIEh4hfjHllgYX90tzafhRZGLCK3xUD9VP4O+iaGb5kskEypSK+LV13oG9IjvZyu
	EknnOaoM5Vw0m1c6jvq0kRFYv+SFgPdI17ZUzkwhoY+UgP0MfesvF2fajRY8oTYYdXW+0EcNs/c
	mD+UxA1Ozvv08v4c2So/cWOJ0Wv8rrkpQIoIVwqNiTFT+Cor4f8lMOE3S4Aspns284EEfy3VLiJ
	mMGD366IkPM0b5vPWpHf/PZ7RBL8wJlcxj7zov3ZxrmhyVq7kAW3C/V4zwp13NAelppUWIPrXd7
	wm2LztBMhSpcu7K/N+1CR0LNIkdIgChwlohEFUKcTifZ1G3++A+jyHLHH7FmtdzAQB1p6zriQxi
	UbWmq1TLmWC5RI6DPL2J1gLCMnwteKp+qCwy7cjd3sL22Y7OAbnF6SXUScnwcy+KESRqK1QkfrK
	U4H5uOkhB+inFwGerY2ESkKiZGQIal9SWZonCaOvbgjE+AfVucBs6IIJrB+TdK39vrILtWlpoPd
	ZysXv2YAJijbdbrb+DMoh04tyySFAh/+dH8iVjdbx7VJUU1FztdYo68ZxWY3Yi8+tk9BWMy/IL6
	xHPYpTciN0FPjSH7AtaiFm1Xy1eYK110oW/STDJL7ysIwogVnGL2I6UBj3jH9GGj1mtrkXyns7/
	Urr7NY/lmmi5AP2MdKRIc02uk+YWrb4HbC9Jl8l03mBL8Su2PWVXatfjtuBh2cpt25LiLUuDLba
	BEDfc9OJZmYWQfdegymmcZy6fULf77j6sw==
X-Received: by 2002:a17:907:2d22:b0:c54:9fc0:dfdc with SMTP id a640c23a62f3a-c599c6595b6mr31628366b.16.1797660003160;
        Fri, 18 Dec 2026 22:00:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:02 -0800 (PST)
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
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 03/15] wifi: ath11k: stop the RX replenish retry timer in the CE cleanup
Date: Sat, 19 Dec 2026 06:59:44 +0100
Message-ID: <20261219055956.3803827-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220004_991922_87F563F6 
X-CRM114-Status: GOOD (  12.27  )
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

Fixes: 7f4beda2ba03 ("ath11k: pci: add HAL, CE and core initialisation")
Fixes: d455e805de70 ("wifi: ath11k: rearrange IRQ enable/disable in reset path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: Fixes now 7f4beda2ba03 and d455e805de70, as ath11k_ahb_stop()
    deleted the timer from the start (Sashiko). No code change.

 drivers/net/wireless/ath/ath11k/ahb.c | 1 -
 drivers/net/wireless/ath/ath11k/ce.c  | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 39505072072c4..ee4a30a66e3df 100644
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


