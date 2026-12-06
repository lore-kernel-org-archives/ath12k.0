Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D53606A69B
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 23:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ruxr12Wt;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PSbwzTWE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6QfAjeFDxG56aROwjd7bQ/DyQRSSCB4/RyIxvgUKj0A=; b=ruxr12WtG12D/F
	m5WHh+xo5I/zVEJR/OaEW/7DK7d6ujqz0XHiou1VPAfXmc2nc0jh5oE5VQw6xa8uIV2tKf1ZWR8/e
	coQCcvjW+Tu9Ig4z7DoMT8RtFkEJGbua408VqY1PG4M1q5hbWHC/hd/yQKz5BMJuIbNZ0cgOVEJsT
	Sv7NBgVWZdnJMyv7yC+/EjeZxM/fPBaJfDaQqH312RDtlXuCnXZl5fj6Lm4txNNVoIWfSXhlhtBCr
	+tdVuqVF664q50leXFMGy2Adf6WX6H89whUXRJNIDYcLdUr36g7d5VONEul/hnIE513UAKJO48ELu
	7T3fXkUdkQ53WomKexbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLI4-00000004CaS-2b6U;
	Sun, 06 Dec 2026 23:05:08 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHv-00000004CAp-0Pe3
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 23:05:04 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c5545be03dcso123217366b.2
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598296; x=1797203096; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6QfAjeFDxG56aROwjd7bQ/DyQRSSCB4/RyIxvgUKj0A=;
        b=PSbwzTWEX4xwo8Q5BQvUOKF88sNyEpUOh1QAbv+jRHlAC9oMMIuagu7HAU4khn4J0M
         qDqJNC5vTbwb7RUV/L7F+UFbJmgnxBk6V2mHZ1BNL1v7H5517XcH9Dd2c51HwisNGHBk
         oXhIyDiO9ChgWDrdy4pkPHaWO3qraNU9t7Twfngn3klQ9X6WTnue0Sd1IztnPlzVkz7N
         lhrs/YtqDd40qghqlE5bjoH0SE8snbnypDc8QaGfyyQJkTiAyJMp5l7Dc0tAtacnzGGl
         IX1fYHBPpU6qU3a1XyEsHc7pjyBCMOTZE51CWvGwXPcfMdjdAu5mGYOUznEhxMrROcKZ
         pIGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598296; x=1797203096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6QfAjeFDxG56aROwjd7bQ/DyQRSSCB4/RyIxvgUKj0A=;
        b=1BaAcEIO5u4XEITiK7FK4ilflwk4AgB7Dt+F2grdXGPaNEUPK0IBpn2ZE8AW2VQLei
         rudCCnDhtE6/ZQBeGEuEDC0+J0nNMeQd4IaOpzIh9rRbU0AJptcdjC2vXOC0jBq/m2KO
         h22U8KcazTptTVTZO3Oj6kxDvWvl4K+lCnqPS3GZ++izAHyM8mkog8qJYq9wyY2LiHl8
         mt8YriRuJC2XjrJuYx0urG/SlMk3UBCvVx9kVHABL1eaePvgmtEXhLY/STMjisKheKVW
         3A8FfRv2NXvavbpHViZjxXFkWCtsP8/xtmwMGbYaepfZeYQkS777j8FDirlLFuiQVLyd
         5WTA==
X-Forwarded-Encrypted: i=1; AL+hErGHmgfdAm/qItaMextP2X9ZOiGHapeKYRHSgtI/MHnru0+azGrGk4qFxxpeRSRPVkVZTEbk7Gk=@lists.infradead.org
X-Gm-Message-State: APuU4Z/CJA09n4gLVEwzHvs2xovT7vA1ehTbH5Em5bZ8L9mUwkTUWjlh
	WKUQ4TeTL9kyf9EAnf/6itZtYtj3tmq8S/NiQKbOXi4feMlZ9iS+XeeKfvNRvgAB6A==
X-Gm-Gg: AZFdTZc1C/8zbXfHkEzqpVHwtQZgfEGfK4od1Mvaf5CH7/qTAKrUhR5ZBYejBJPev0D
	AK+qn9U4v4sMtXAJDmkPjjSq6ofWHFlFxKbRsy192fF4jBZR4egFWfUE4KU9n5mqEgQlVKHL43Y
	f3+sJ84aaNJAB6uxHdVlVE98GR2vgGP9Vs6KO5A5u6aBCwcpizQDFx8+9mDUQwqikTdEjM2TotV
	bWRMYAXQiQ+1VRb9fB+ry4/Wq0J5huSPp+9aJ7i2SdDSlK759pi0nrWHKZp2/ynsbWN3dSsyHDb
	GNlTrukpZYE6SHPDsLphG3eKS8Jcm9QdFKsLUp8vQL3xD+dhlbz0PHAbxYiO9vv3e/+BF07P0Qi
	LuaGhdedSaanR2E+SXOS/yImTcqzz+vl7iyXYNH8aTRoDydJkAg2T4x91KsMe1LdQK/8hQ24b4F
	Vt68BO7RtYp3tbCO74lP2hGDxcqcwXtIBoaQFeDx8rcCMwkuM/CezrdyIqE+M/H8Q3GwDz286/T
	h7JVOunYjenakJty+kZOncf3o0FQOoT9V0otpzQdhVZDfgGNd6g90cS+2GkVqyBNsS5URu1x/Xt
	uxZCB3jWTi2v8uDtvvzvK5gaDcUIYb78W5LSxp3mRdLv1Ejl+JkClUJlZ4rXWlwXpbnJeS3B01K
	MLXYQXQr6fHqK0k76zt1nTMi4avp+ETfZVDhl7uVFQgHgHyauPcKQBfHsoJX+ZE+fNZ+eWBVLXf
	sCNifeAi7euNP/4JQyIc8Eo4GgfUH3gkvLBD9G3EeUh2goLIRxhRV3WG6rFjRULACiFE4WA7i9h
	/1MOu6Z/+G+7bnxGF8E4POdBRKY2gkXWOs4XOn/VG9eNiHRZSoOdmjlYAbnEdItq3gD4IshsF94
	PXAZ4hvyXybwEgW0NoWVObT4j4cHsCQtuHA52m3loQ4=
X-Received: by 2002:a17:907:9348:b0:c46:cf73:bdf9 with SMTP id a640c23a62f3a-c526220a2f7mr540880366b.21.1796598295952;
        Sun, 06 Dec 2026 15:04:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:54 -0800 (PST)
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
Subject: [PATCH ath-next 10/13] wifi: ath11k: do not skip the reset for a crash during a restart
Date: Mon,  7 Dec 2026 00:04:33 +0100
Message-ID: <20261206230436.620621-11-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150459_281659_519F7292 
X-CRM114-Status: GOOD (  26.43  )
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

On PCI devices ath11k recovers from a firmware crash in
ath11k_core_reset(), queued by the MHI RDDM callback: it halts the
radios, power cycles the device and, once the firmware is back,
ath11k_core_restart() lets the mac80211 restart of the radios go on.
The reset ends in ath11k_mac_op_reconfig_complete(), which marks the
radio on, reports it recovered and, after the last radio, calls
ath11k_core_reset_done().

If the firmware crashes again while mac80211 reconfigures a radio, the
new reset finds reset_count above one and waits up to 20 s for
reset_complete, as for a second report of the crash already being
handled. Nothing tells the running reconfiguration: the RDDM callback
does not set ATH11K_FLAG_CRASH_FLUSH, and the QMI SERVER_EXIT handler
leaves the radios alone while is_reset is set. The reconfiguration goes
on against the crashed firmware and ends in reconfig_complete(), which
reports the radio recovered and ends the reset. The new reset then
skips itself: the firmware stays crashed and nothing recovers it.

A crash reported after the firmware of the previous reset is back is a
new crash. Handle it as ath12k does:

- The RDDM callback sets ATH11K_FLAG_CRASH_FLUSH before it queues the
  reset, so WMI calls fail at once and a restart can tell that the
  firmware is gone. ath11k_core_reconfigure_on_crash() clears it when
  the firmware is back, as before.
- ath11k_core_restart() records that the firmware is back in
  ATH11K_FLAG_RESET_FW_READY. A reset that finds the flag set ends the
  previous reset in its place, counted as a failed recovery so that the
  limits on consecutive failures still apply, and runs as soon as the
  restart work that set the flag has finished. reconfig_complete()
  ends the reset only if it clears the flag itself, so exactly one of
  them ends it.
- A reset requests another mac80211 restart for a radio still being
  restarted, as the SERVER_EXIT handler does since "wifi: ath11k:
  restart a radio whose firmware crashes during its restart", so that
  ath11k_core_post_reconfigure_recovery() does not mark it wedged.
- A restart during which the firmware crashed and that no other restart
  supersedes leaves its radio on, as a radio that runs when the firmware
  crashes, without reporting it recovered or ending the reset; the reset
  for the crash restarts it.
- A reset that waited skips itself only if the firmware has not crashed
  again since the previous reset brought it back.
- A reset zeroes recovery_count only once post_reconfigure_recovery()
  has taken conf_mutex of each radio, so a reconfig_complete() of the
  restart it replaces, still running, does not count toward it and
  leave the count above reset_radios.

Fixes: 13da397f884d ("ath11k: add support for device recovery for QCA6390/WCN6855")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 46 ++++++++++++++++++++++----
 drivers/net/wireless/ath/ath11k/core.h |  2 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 17 +++++++++-
 drivers/net/wireless/ath/ath11k/mhi.c  |  5 ++-
 4 files changed, 61 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index ed6763a0fe432..a9cc1035abc8c 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2604,8 +2604,12 @@ static void ath11k_core_restart(struct work_struct *work)
 	 * clear is_reset before a second read.
 	 */
 	is_reset = READ_ONCE(ab->is_reset);
-	if (is_reset)
+	if (is_reset) {
+		/* set before a restarted radio can report back */
+		if (ab->reset_radios)
+			set_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags);
 		complete_all(&ab->reconfigure_complete);
+	}
 
 	/* No radio reports back to end a reset that restarted none */
 	if (is_reset && !ab->reset_radios)
@@ -2641,7 +2645,21 @@ static void ath11k_core_reset(struct work_struct *work)
 
 	reset_count = atomic_inc_return(&ab->reset_count);
 
-	if (reset_count > 1) {
+	if (reset_count > 1 &&
+	    test_and_clear_bit(ATH11K_FLAG_RESET_FW_READY, &ab->dev_flags)) {
+		/*
+		 * The firmware that the previous reset brought back crashed
+		 * while mac80211 restarted the radios. That reset is over and
+		 * failed; this one replaces it once the restart work that
+		 * brought the firmware back has finished.
+		 */
+		ath11k_warn(ab, "firmware crashed again during recovery\n");
+		flush_work(&ab->restart_work);
+		atomic_dec(&ab->reset_count);
+
+		ab->reset_fail_timeout = jiffies + ATH11K_RESET_FAIL_TIMEOUT_HZ;
+		atomic_inc(&ab->fail_cont_count);
+	} else if (reset_count > 1) {
 		/* Sometimes it happened another reset worker before the previous one
 		 * completed, then the second reset worker will destroy the previous one,
 		 * thus below is to avoid that.
@@ -2652,28 +2670,42 @@ static void ath11k_core_reset(struct work_struct *work)
 		time_left = wait_for_completion_timeout(&ab->reset_complete,
 							ATH11K_RESET_TIMEOUT_HZ);
 
-		if (time_left) {
+		/*
+		 * The previous reset ended. It covered this crash unless the
+		 * firmware it brought back has crashed again since.
+		 */
+		if (time_left &&
+		    !test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
 			ath11k_dbg(ab, ATH11K_DBG_BOOT, "to skip reset\n");
 			atomic_dec(&ab->reset_count);
 			return;
 		}
 
-		ab->reset_fail_timeout = jiffies + ATH11K_RESET_FAIL_TIMEOUT_HZ;
-		/* Record the continuous recovery fail count when recovery failed*/
-		atomic_inc(&ab->fail_cont_count);
+		if (!time_left) {
+			ab->reset_fail_timeout = jiffies + ATH11K_RESET_FAIL_TIMEOUT_HZ;
+			/* Record the continuous recovery fail count when recovery failed*/
+			atomic_inc(&ab->fail_cont_count);
+		}
 	}
 
 	ath11k_dbg(ab, ATH11K_DBG_BOOT, "reset starting\n");
 
 	ab->is_reset = true;
-	atomic_set(&ab->recovery_count, 0);
 	reinit_completion(&ab->recovery_start);
 
 	ath11k_coredump_collect(ab);
+	/* a radio that mac80211 is still restarting is restarted again */
+	ath11k_core_restart_reconfiguring(ab);
 	ath11k_core_pre_reconfigure_recovery(ab);
 
 	reinit_completion(&ab->reconfigure_complete);
 	ab->reset_radios = ath11k_core_post_reconfigure_recovery(ab);
+	/*
+	 * Only now: post_reconfigure_recovery() took the conf_mutex of each
+	 * radio, so a radio still finishing the restart of a replaced reset
+	 * has counted already.
+	 */
+	atomic_set(&ab->recovery_count, 0);
 
 	if (ab->reset_radios) {
 		ath11k_dbg(ab, ATH11K_DBG_BOOT, "waiting recovery start...\n");
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 369b01a3dc876..8b28b20be0285 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -288,6 +288,8 @@ enum ath11k_dev_flags {
 	ATH11K_FLAG_DEVICE_INIT_DONE,
 	ATH11K_FLAG_MULTI_MSI_VECTORS,
 	ATH11K_FLAG_FTM_SEGMENTED,
+	/* the firmware of the reset in progress is back */
+	ATH11K_FLAG_RESET_FW_READY,
 };
 
 enum ath11k_monitor_flags {
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 676962fa978c3..fde51912f8406 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9349,6 +9349,18 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 					ATH11K_STATE_RESTARTING;
 	spin_unlock_bh(&ar->data_lock);
 
+	/*
+	 * The firmware crashed again during this restart, and no restart
+	 * that supersedes it has been requested yet. The radio is up like a
+	 * running one, and the recovery of the crash restarts it.
+	 */
+	if (recovered && test_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags)) {
+		ath11k_warn(ab, "firmware crashed while pdev %d was restarting\n",
+			    ar->pdev->pdev_id);
+		ieee80211_wake_queues(ar->hw);
+		goto out;
+	}
+
 	if (recovered) {
 		ath11k_warn(ar->ab, "pdev %d successfully recovered\n",
 			    ar->pdev->pdev_id);
@@ -9365,7 +9377,9 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->reset_radios)
+			if (recovery_count == ab->reset_radios &&
+			    test_and_clear_bit(ATH11K_FLAG_RESET_FW_READY,
+					       &ab->dev_flags))
 				ath11k_core_reset_done(ab);
 		}
 		if (ar->ab->hw_params.support_fw_mac_sequence) {
@@ -9376,6 +9390,7 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 		}
 	}
 
+out:
 	mutex_unlock(&ar->conf_mutex);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/mhi.c b/drivers/net/wireless/ath/ath11k/mhi.c
index a6c9ff112c68f..6ddfdf33ca459 100644
--- a/drivers/net/wireless/ath/ath11k/mhi.c
+++ b/drivers/net/wireless/ath/ath11k/mhi.c
@@ -283,8 +283,11 @@ static void ath11k_mhi_op_status_cb(struct mhi_controller *mhi_cntrl,
 		}
 
 		spin_lock_bh(&ab->base_lock);
-		if (!(test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags)))
+		if (!(test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags))) {
+			/* a restart in progress must not take it for recovered */
+			set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
 			queue_work(ab->workqueue_aux, &ab->reset_work);
+		}
 		spin_unlock_bh(&ab->base_lock);
 
 		break;
-- 
2.53.0


