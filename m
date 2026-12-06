Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3D860A380D
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 23:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hk0MgvK4;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EAI90Dj+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yWzSM/Kzy5GYgDCtRdZ8vykdBJpE7N5y4A+jwIAglNY=; b=hk0MgvK4vOOxrl
	yBMtROFTqPMENwXUPwo6ONaHheXenuwa5G0HTJJNUjuqdLdR7xrQ7WD3YACdgRmfo5r4MHurTOF0B
	uwVsf1Nqx8HGQHdptCnhybOAa50mqfWu7LPhyzXSSkNWBXajbSZqrGhzsRS0adpRxUHwzYWeWg+Fk
	VMiUdagxWYv6vuGEEmqliFLeyhDX4CQLuPL0qaqAQUmOz55T/8lebOerV7AhHl3fZf5Cz/BgZ6M20
	BmKxp8n0u43kLlk/CIUyc+WYPA2GM65VLfVa777DsBAG1OHsdycsxRw9TgYVXHU8Dbv4zV5I2fz37
	1+Pmam6oCJL7jwpIj3PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHp-00000004C1y-0hN3;
	Sun, 06 Dec 2026 23:04:53 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHl-00000004BsI-36yB
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 23:04:51 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c5545be0390so150875166b.2
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598288; x=1797203088; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWzSM/Kzy5GYgDCtRdZ8vykdBJpE7N5y4A+jwIAglNY=;
        b=EAI90Dj+cZ5vq3yVE5707kidCbCQVDpLCCY2utt6kUf7bsXQa+QpS1C7dxCfKJg4YV
         fmrQbEtZmuc4vG35UnFM4qPK5yKAJrSUi2+Qb1qsZjHfwURj4fP5/XpdvqZQWEVDfNPm
         A/sK2hWTm7uPo/GkFAt6ZNKvI2/g3GSqw/z0f6Nd29DGK06b6Lw2OD8ujHDnDKj6GI7R
         PrlRcvpnHEsx0NWBk8kXuxEImCQyzaigdxk7Peo+xq2Mae8VHe3x1xNqsD5b5YhBB8Ku
         nTZXaXRQc2QVsLATPjFno3Ue9qrj43MXP58iQOWBAw3T/mPmtYasM3T2G5cjQDPOoawF
         hLiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598288; x=1797203088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWzSM/Kzy5GYgDCtRdZ8vykdBJpE7N5y4A+jwIAglNY=;
        b=ZMuI52TKLgQSU0gx3kEOri5lgWkKtDEpuBAkX+N3aPLPl98HM5kfEKgIQfjSLQlV1S
         IQYaRzXqUihN587/WZFDzl2aJxxawsmA7X9yqNAqqLq2m1icMLY5z0/TuRgbdfUzpV+Y
         uCo/D2QXYYGZD5dnv+OLES5tS8u8rLHvutTr/EYjAM0FOH9IBa87Rvziu1LwJkyOioiL
         tMkoTyqIXi3bjZq+zgLzSWK2pDUhRNtgKbxJlHWbPFQy5h04WUatIb6RxxJ1RjQngJPV
         vLDzwgFcyc5jxZykme459LrYvw/SDxoETWOL2tMxk8qohHUfrwvQ4jELnHiZhKR4g/jE
         L5WQ==
X-Forwarded-Encrypted: i=1; AL+hErG0Ql872Z29nP8b2Gqr7ZzABMHcBbLRoq5Fu/QWIdHHXQGaVkyRS2PGl3dfgXBqk+BIv6uUqao=@lists.infradead.org
X-Gm-Message-State: APuU4Z+/RcsYyvOYdtNfuImQU8jsedXcqriz3wwaSlaUzHJY1n5L+KHG
	ZXS/JYra/pTDW8GHbCVRPUoyirqCEgkl/E/8W3JpJaHpsYpat7kpplGx2jAs6jCegg==
X-Gm-Gg: AZFdTZd4RplIbk/HD91+Nbz8rc0lavJL8xaT9lcj/+r6r8ZmEPwJEaDCCkXOK8A0oW0
	hGdF2TSclGGuAXERaWn58NrRPpiFD9xz3+XGm3CfVFnfguSTrU/lJIsQOwbCgm85cwES/BrRZvZ
	YHkTX9RKLR8KqYCb1CLUH77qqiK8O8+IyBPobhksENm/mjqp9pgUMpjmV7Bcy4d5PqaS/kHJVeg
	90xDSs4PoHokf9UKLhzYiEeW678wNCaYBW9vvxPGuG8I9h2hSNj3HVahWaEavrcA2Ujou6XXO0s
	nIGBRnLlzhJ7VQiFlDAM77gLoJW2BFsTj/VlfNZ+jAUiJyZBuoQSLJGa0Cvi0qRtcX+NdDYHNyI
	huunzdTWKwShoRJ+XKiLUOsbx+c1JoAXzWa6rg3JlfoK+sfT/zxuBUazugQnURogH01/OCvVq/i
	HJYTjodGrzRuOrBuMlG4qDDST6N2J6YQU5a6K38jWxz5uTJOoLp+hpZFaGK/Z6KDcWEv+Vz3nwD
	0PmKjos6ph/6KqnsEIoZLj9nVzVVnPzsQM+uPzfUCULMbfzGUsKHlKTYA4z4Bv8uUgisETUeyAJ
	8CE0j3dQTUEuiCCPR0rZiJKJUj9ma5kbmtY1QO+OQRkTE5z0gMIwufcj2wlykFck3rv25xndr/P
	OZYkmz+N68XPhLmf8cJyMafwkZJTFhV7gaATFbevlk9gh8ikMxXQQo1FVt6VL3NUF5UtrKZa7Nk
	S0ONM9FjVbZJBbCL3RJxgGfQtweaTFjkuaRyTObwfrbuvEp9bjgzFegGxoIB9GDXBADgdK7FImr
	k52ldM9A7+XmUFkqec6ejB39oQMKi/RICsGMOJlIHCOS6acLtjWqEZwZxgp8YACk++KO0e0DN16
	nX+8obQn3B+7i+qkv+leoOmCItSi0aw6hepFIyTQt5MIIawc3lgMW9fzZetRJLVV
X-Received: by 2002:a17:907:9283:b0:c2e:5efe:f1cb with SMTP id a640c23a62f3a-c52621caafemr545556466b.8.1796598287846;
        Sun, 06 Dec 2026 15:04:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:47 -0800 (PST)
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
Subject: [PATCH ath-next 06/13] wifi: ath11k: end a reset when the radios it restarted are back
Date: Mon,  7 Dec 2026 00:04:29 +0100
Message-ID: <20261206230436.620621-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150450_028670_1DFDF069 
X-CRM114-Status: GOOD (  18.81  )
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

ath11k_mac_op_reconfig_complete() ends a reset started by
ath11k_core_reset() (reset_count back down, reset_complete, is_reset
cleared) once recovery_count reaches ab->num_radios. But
ath11k_core_post_reconfigure_recovery() restarts only the radios that
are started: a radio in ATH11K_STATE_OFF, FTM or WEDGED never reports a
restart, so with one radio down the reset never ends. is_reset then
stays set, the next QMI SERVER_EXIT skips
ath11k_core_pre_reconfigure_recovery(), the restart work no longer
restarts the radios after a crash, and every later reset finds
reset_count above 1, waits ATH11K_RESET_TIMEOUT_HZ for reset_complete
and counts as a failed recovery. With no radio started at all, the
reset also waits ATH11K_RECOVER_START_TIMEOUT_HZ for a radio to reach
ath11k_mac_op_start() before it powers the device down.

Count the radios whose mac80211 restart reports back, those that
ath11k_core_post_reconfigure_recovery() restarts or finds restarting,
and end the reset when that many have completed. When there are none,
do not wait for one before the power cycle, and end the reset from the
restart work once the firmware is back. The restart work reads is_reset
once: the radio that its complete_all() wakes can end the reset before
a second read, which would then restart that radio a second time.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 49 +++++++++++++++++++++-----
 drivers/net/wireless/ath/ath11k/core.h |  3 ++
 drivers/net/wireless/ath/ath11k/mac.c  |  9 ++---
 3 files changed, 45 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 9fce073c661d5..4db58d0db62fa 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2463,11 +2463,12 @@ void ath11k_core_pre_reconfigure_recovery(struct ath11k_base *ab)
 	reinit_completion(&ab->driver_recovery);
 }
 
-static void ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
+/* Returns the number of radios whose mac80211 restart reports back */
+static int ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
 {
 	struct ath11k *ar;
 	struct ath11k_pdev *pdev;
-	int i;
+	int i, restarting = 0;
 
 	for (i = 0; i < ab->num_radios; i++) {
 		pdev = &ab->pdevs[i];
@@ -2482,6 +2483,7 @@ static void ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
 			ar->state = ATH11K_STATE_RESTARTING;
 			ath11k_core_halt(ar);
 			ieee80211_restart_hw(ar->hw);
+			restarting++;
 			break;
 		case ATH11K_STATE_OFF:
 			ath11k_warn(ab,
@@ -2489,6 +2491,7 @@ static void ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
 				    i);
 			break;
 		case ATH11K_STATE_RESTARTING:
+			restarting++;
 			break;
 		case ATH11K_STATE_RESTARTED:
 			ar->state = ATH11K_STATE_WEDGED;
@@ -2506,11 +2509,30 @@ static void ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
 		mutex_unlock(&ar->conf_mutex);
 	}
 	complete(&ab->driver_recovery);
+
+	return restarting;
+}
+
+/**
+ * ath11k_core_reset_done() - end a reset started by ath11k_core_reset()
+ * @ab: device
+ *
+ * Called once every radio that the reset restarted has reported its
+ * mac80211 restart complete, or by the restart work when it restarted none.
+ */
+void ath11k_core_reset_done(struct ath11k_base *ab)
+{
+	atomic_dec(&ab->reset_count);
+	complete(&ab->reset_complete);
+	ab->is_reset = false;
+	atomic_set(&ab->fail_cont_count, 0);
+	ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset success\n");
 }
 
 static void ath11k_core_restart(struct work_struct *work)
 {
 	struct ath11k_base *ab = container_of(work, struct ath11k_base, restart_work);
+	bool is_reset;
 	int ret;
 
 	ret = ath11k_core_reconfigure_on_crash(ab);
@@ -2519,10 +2541,18 @@ static void ath11k_core_restart(struct work_struct *work)
 		return;
 	}
 
-	if (ab->is_reset)
+	/*
+	 * The radio that reconfigure_complete wakes can end the reset and
+	 * clear is_reset before a second read.
+	 */
+	is_reset = READ_ONCE(ab->is_reset);
+	if (is_reset)
 		complete_all(&ab->reconfigure_complete);
 
-	if (!ab->is_reset)
+	/* No radio reports back to end a reset that restarted none */
+	if (is_reset && !ab->reset_radios)
+		ath11k_core_reset_done(ab);
+	else if (!is_reset)
 		ath11k_core_post_reconfigure_recovery(ab);
 
 	complete(&ab->restart_completed);
@@ -2585,12 +2615,13 @@ static void ath11k_core_reset(struct work_struct *work)
 	ath11k_core_pre_reconfigure_recovery(ab);
 
 	reinit_completion(&ab->reconfigure_complete);
-	ath11k_core_post_reconfigure_recovery(ab);
+	ab->reset_radios = ath11k_core_post_reconfigure_recovery(ab);
 
-	ath11k_dbg(ab, ATH11K_DBG_BOOT, "waiting recovery start...\n");
-
-	time_left = wait_for_completion_timeout(&ab->recovery_start,
-						ATH11K_RECOVER_START_TIMEOUT_HZ);
+	if (ab->reset_radios) {
+		ath11k_dbg(ab, ATH11K_DBG_BOOT, "waiting recovery start...\n");
+		wait_for_completion_timeout(&ab->recovery_start,
+					    ATH11K_RECOVER_START_TIMEOUT_HZ);
+	}
 
 	ath11k_hif_power_down(ab, false);
 	ath11k_hif_power_up(ab);
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 075880b907780..e90458c78a32a 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -1023,6 +1023,8 @@ struct ath11k_base {
 	struct work_struct reset_work;
 	atomic_t reset_count;
 	atomic_t recovery_count;
+	/* radios restarted by the current ath11k_core_reset() */
+	int reset_radios;
 	bool is_reset;
 	struct completion reset_complete;
 	struct completion reconfigure_complete;
@@ -1282,6 +1284,7 @@ void ath11k_core_free_bdf(struct ath11k_base *ab, struct ath11k_board_data *bd);
 int ath11k_core_check_dt(struct ath11k_base *ath11k);
 int ath11k_core_check_smbios(struct ath11k_base *ab);
 void ath11k_core_halt(struct ath11k *ar);
+void ath11k_core_reset_done(struct ath11k_base *ab);
 int ath11k_core_resume_early(struct ath11k_base *ab);
 int ath11k_core_resume(struct ath11k_base *ab);
 int ath11k_core_suspend(struct ath11k_base *ab);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index d35d0f16ba797..aecdae6db2451 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9284,13 +9284,8 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios) {
-				atomic_dec(&ab->reset_count);
-				complete(&ab->reset_complete);
-				ab->is_reset = false;
-				atomic_set(&ab->fail_cont_count, 0);
-				ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset success\n");
-			}
+			if (recovery_count == ab->reset_radios)
+				ath11k_core_reset_done(ab);
 		}
 		if (ar->ab->hw_params.support_fw_mac_sequence) {
 			list_for_each_entry(arvif, &ar->arvifs, list) {
-- 
2.53.0


