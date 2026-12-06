Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB0460A380D
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 23:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X7cUHqlU;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=H35Jrox7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XttNfRtyUADqL2A2W/AM4rfG1baJhiTfPxyfWsLtO00=; b=X7cUHqlU9ld8LK
	U0Da1SfpHru+FfvIg1LH8Wbr2YIPLZYQPOkDNtvG4YszakKAVpA/dLKQm8xpXzqZoeUfh2b+szPpX
	9iELSwG39NsoxXOufkzNPxxKgHTUVJ1tPzJ/Wuhb0IMawQid+pmEXD8h8xz43xujaTa3wouLi9lqm
	rBR2OKHnpkEYB1qE6mbDEoU4ygVwoYCbfxLDmWMkCS8JEk9cmcNhzQvynaPgaLUIa03wO05vE8ll9
	WWmnybuBaS9jDyWC8vwzyl4h3iFKsasqkVJ95C/RL4xLtywXxf2ZR1cX5OhJdi1JbvauXqbhjyiF9
	au2kbgm6xEZlHjSOLlRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHo-00000004C0q-2hR2;
	Sun, 06 Dec 2026 23:04:52 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHk-00000004BrJ-2FxK
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 23:04:50 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c54840de9ddso195601866b.1
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598287; x=1797203087; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XttNfRtyUADqL2A2W/AM4rfG1baJhiTfPxyfWsLtO00=;
        b=H35Jrox7lKU+x7LVI23bkXcGrHPReOyW88VS7GgNBxbT1ANp4GFeNZET+6+cu5Q3pU
         vb0we3Q8uClUagWRhu3vWmHIYcjQxeRDJfDYj3iF8cawkSDlOBFcAQB+FfDFNJMXR/DG
         FP19wVq6iUCT6++7q/wDyGBJltdmu78WCyaG8Cq6jDJTeH1bGipvypePYvtZ3Wv6auTN
         7M0B/adUtBjkUwfO84nWtk+q1CyknS/jdfXUfpi8JNqOZnMc0HwSkRCRHNmamnN7v1qZ
         puEYWaD3vrzRAnEoDgrQH8yLxUj22HoFvd9pNjFtOiXQUoDWZUGmPIrWzr4LLTY0QN1F
         WnIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598287; x=1797203087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XttNfRtyUADqL2A2W/AM4rfG1baJhiTfPxyfWsLtO00=;
        b=vaF4fV7ZYHaSJlFoTRhg4fpwd/Q12AHjWU7BEEPTPD4puBXfGrjHoKUflvbE/3qPGJ
         Dx/pnuPW8UAXZ22SIqHFGAJCcmnOwYKqOOEPO42fqaTBEcrHbwFyzuzRv2m6qk14xUUX
         Pi1gQQhYHqHgY+ejrcbms04+vnGgPFZ7wOHaPabUZ8ERLoZ1xI+B1zA2kss2tsVaUvoi
         uLaV9LKiK76P+i/HJiWwLk5sSmJ/WMpX0xatM+lT6iNxkvTCRighifUga6acqBlrEIAb
         GtupKWi9KUAcIdhn3Dg3g/2+X/+J/U/DQR0Xttxxnesued48LIK6hlshTr5YoZ1fIayD
         UDAw==
X-Forwarded-Encrypted: i=1; AL+hErGB8/3q0fpOLFFjewdYt1CkzTnnDh/WkNUE1HEmXgRTc4hfhfzZNCCj9JnjYVkxE+cAW1Gairs=@lists.infradead.org
X-Gm-Message-State: APuU4Z83ZDUdXmmFDRD+3ng/FD6YoXepRNF3sFv7g1NJQVRDc9D2Tzt3
	8uy/ZbI441hphGu6KWsJ1RZht/sdLiUjPPluFSpbHCHVaOW1Unk8icfZ/Whbs8blNw==
X-Gm-Gg: AZFdTZd6AVAtMJn7FxKHfPluHbW8yu4JC+zCHTs2ubMMS01Wy2/sb1fe9AvB70Ll67M
	/zkqNL/PwhZ2/PiLIxmVxWZKEM7roCQb5JMJ66HJYlt+TkeHkfIJ4z+Qk32oJkKSBPmfysVhxsd
	uVo1SAmKKSzFBt8wtfe+5shcry+CRRzRHOgDWeyfcd4rJO6m48ISVhxZjKtJRrEiLxRdzYUZqrM
	pdlwnvKpnfbUGh8TKxVbpss8LoldjpUkeEVfc/mtTKdvwjsZM6zbHeEl9NGwD1Bj7N9da2msLKd
	PPM52Z95yddaqr0QTmCCbC+ulvShXAu93gxUIk2FrnDUS6bi4h4aAgpTqtcq7IlYDUvFOMGJoRQ
	Ym579+xI7asAYGMFbQXh/7UQfzesOemczAniVq1g1Xr4AZly50U58W3glnEaloaJt9rBdFOgWDB
	cDsGWDM2qigaRgmfOhg8zAKeOIa4NGqVeBQ9pgEqOtsc3OaNIcBJrIt8UYrXEcwokzpc5E2Ps0q
	WWKPzZQpVbOfNihaf/1sYxIyxC2ljJRSX4mQXMYJyZul5IXJWdGiCo1lKthv9iGGtv0BM9tWJrN
	1ut2Aa8oEKJEPT51ohPxXO/Ftb7QNZU6rnvYtPCo/m0J90MtCf5CHFdiytzHMfpJzVqLdE2K3u2
	pID0aPtrO5tiaj7pufPXdSA4qz1jrafhTN1LY+nuYqD4JchF/1QIx89YWB3olZoQKJrqYK/kPVA
	IP/OOjhz3DVKG68mi51+4zNYsV2ItKQ273MgUmSPNvYe1Bev7lMOrzxvDRk5LroPkj7yspDTxVb
	q+vQzswt+m/w96OzMNIZMqDKT/UQ7i7wdUKhA1EOrJWLcZz0LgLUR4BDYt2fAp3+64InB+uwW6l
	/zCCTITxgg+z4YkdDhAqhQsI3dvwttgUejyU7hjyCG0=
X-Received: by 2002:a17:907:9c06:b0:c51:37e6:e036 with SMTP id a640c23a62f3a-c526237666emr553555466b.16.1796598286898;
        Sun, 06 Dec 2026 15:04:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:45 -0800 (PST)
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
Subject: [PATCH ath-next 05/13] wifi: ath11k: power cycle on a reset once the first radio waits
Date: Mon,  7 Dec 2026 00:04:28 +0100
Message-ID: <20261206230436.620621-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150448_617734_89236825 
X-CRM114-Status: GOOD (  12.20  )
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

ath11k_core_reset() restarts mac80211 on every started radio and waits
up to ATH11K_RECOVER_START_TIMEOUT_HZ (20 s) for recovery_start before
it powers the device down and up. ath11k_mac_wait_reconfigure() counts
the radios that reach ath11k_mac_op_start() and completes recovery_start
only when the count reaches ab->num_radios; each radio then waits up to
ATH11K_RECONFIGURE_TIMEOUT_HZ (10 s) for the firmware to come back.

Each radio is its own ieee80211_hw, and ieee80211_restart_work() holds
the RTNL from before ieee80211_reconfig() calls drv_start(), so the
restart of the second radio waits for the first radio's op_start to
return. With two radios the count stays at 1: the first radio gives up
waiting after 10 s and reconfigures its interfaces and stations on the
firmware that has not been reset yet, while ath11k_core_reset() still
waits, and the power cycle comes 10 s later under the reconfigured
radio. With a radio that is not started, which never reaches op_start,
the count stays short in the same way.

Complete recovery_start from the first radio that waits in op_start:
the radios after it cannot reach op_start before it returns, and they
find reconfigure_complete done once the firmware is back.

Fixes: 38194f3a605e ("ath11k: add synchronization operation between reconfigure of mac80211 and ath11k_base")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c |  1 -
 drivers/net/wireless/ath/ath11k/core.h |  1 -
 drivers/net/wireless/ath/ath11k/mac.c  | 19 ++++++++-----------
 3 files changed, 8 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f43..9fce073c661d5 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2580,7 +2580,6 @@ static void ath11k_core_reset(struct work_struct *work)
 	ab->is_reset = true;
 	atomic_set(&ab->recovery_count, 0);
 	reinit_completion(&ab->recovery_start);
-	atomic_set(&ab->recovery_start_count, 0);
 
 	ath11k_coredump_collect(ab);
 	ath11k_core_pre_reconfigure_recovery(ab);
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..075880b907780 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -1023,7 +1023,6 @@ struct ath11k_base {
 	struct work_struct reset_work;
 	atomic_t reset_count;
 	atomic_t recovery_count;
-	atomic_t recovery_start_count;
 	bool is_reset;
 	struct completion reset_complete;
 	struct completion reconfigure_complete;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 04acd526a3ab9..d35d0f16ba797 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6605,20 +6605,17 @@ static int ath11k_mac_config_mon_status_default(struct ath11k *ar, bool enable)
 
 static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 {
-	int recovery_start_count;
-
 	if (!ab->is_reset)
 		return;
 
-	recovery_start_count = atomic_inc_return(&ab->recovery_start_count);
-	ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery start count %d\n", recovery_start_count);
-
-	if (recovery_start_count == ab->num_radios) {
-		complete(&ab->recovery_start);
-		ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery started success\n");
-	}
-
-	ath11k_dbg(ab, ATH11K_DBG_MAC, "waiting reconfigure...\n");
+	/*
+	 * Each radio is restarted by an ieee80211_restart_work() that holds
+	 * the RTNL across ath11k_mac_op_start(), so the restart of the other
+	 * radios waits for this one to return: the first radio to get here
+	 * is all ath11k_core_reset() can wait for.
+	 */
+	complete(&ab->recovery_start);
+	ath11k_dbg(ab, ATH11K_DBG_MAC, "recovery started, waiting reconfigure...\n");
 
 	wait_for_completion_timeout(&ab->reconfigure_complete,
 				    ATH11K_RECONFIGURE_TIMEOUT_HZ);
-- 
2.53.0


