Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2076660A5BE6
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 23:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V/D/JPVa;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PTiKVVN+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=q/kWK7Lm6dQ4+EYP/3vCTclabsf8GzlPUbeJAM7j5W0=; b=V/D/JPVaX/r1nI
	I3o3Ce9qBRjd26Pvc12EGzPru309i/LhZdu9vGKeUc6XJNyOHH7nlMgeO0rm0nNekp4qLh5FbwJ5E
	LrB2D8l/jIpqo3myJD+Eoom3D0sbJ3SDyBgL5rWIyeszYpWJTqu0rRuaWzYQbYtA0iovAoQv7vtF9
	TWZhOrxTRl3fmYI/x8GKgoI7mS3haTEBn7c/mEx/1KDDLMlM9HapuQ3nI9y6QrKXh6dSShLCFzrQG
	N0VWVw5BBlW17Hllh9uzVlVdX4QC0Vyspog1qtQiBSqTUTDy7RhLuo0a4Euiau270PrzWVfkb2fWW
	I6AizJ3UakK2TsbHkVTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHv-00000004CGj-2zJm;
	Sun, 06 Dec 2026 23:04:59 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHr-00000004C10-05Nq
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 23:04:56 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c5545be0390so150879766b.2
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598292; x=1797203092; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/kWK7Lm6dQ4+EYP/3vCTclabsf8GzlPUbeJAM7j5W0=;
        b=PTiKVVN+c9odQEAs6dXbCTuJtcBa/Uc4Lqwz5BeKoV9t1nQM9c4LTWk/bvkXOa9EnL
         tUtB0iaU0apMCglH8g8N3zDP3Np0coefg7FCEI+BXOxSpm5T+1vZ2LvlKfx2O2twTlMd
         tnjemibv7yA0HtdON565GvG29nnO5fSQk1uNY/mCS6VzG57FT/YsBl/XJds5lYVggotv
         qY5aTVsosxx8/SVcWlTPhgZX/EK8zll977ARKPcVlI2XJsqtEvLi7gZkEUegX33oDbdk
         YDKKwNiq0JhM5thk3LmEQg1SRh1J6vlNLI6t3IFyOhGd2z0NggjpeMZWFpj5F5GfJ5zp
         i4nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598292; x=1797203092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/kWK7Lm6dQ4+EYP/3vCTclabsf8GzlPUbeJAM7j5W0=;
        b=nQawMJBY2iGV+4djzW/dKgeg08O0Vm1WKs9j2Wk6sUGvm4cd41xhMNutNcPBwW4o5e
         UV65+5BNmnOwWlTlLRTxyyXwyUxFW+OVsvNa0iY9VVy6/vpN5BkfFDul/cCVqv1LAEZU
         fInub0j8iJLRP5BY2ncAuB7zPA8VUXGWzdaJEo5v8t8yYxaN7xgOeVuLZWlO9OlvcuOV
         X0w8UoXVQDGKlXHD8d3alVwwRp5YuRjucPbfJa9pzMfk2dYvELaPBGyO68R684V79764
         4xU/AgGdhD5Yyj2p+CONv8fpAJ+qrqF5fZ17jwqd+MDmu+ZaNt3KjmUliFMfBn6yMIWe
         Benw==
X-Forwarded-Encrypted: i=1; AL+hErGl4ASJhbwkv9LlrA5Mv6qfxbefwry+POC3IsMU6iI9sGk3Yacwr2N/fQVpoFxgFioSGSx3J58=@lists.infradead.org
X-Gm-Message-State: APuU4Z8y3AokcB6UlPhsabmSdsnTSO+kbXWIpMhjCeGaPz8bjAd6OiNf
	pGZvSWyV3BWFRFOIxV0oUngPWJpkRTa+AZal/A8uHAlawazZ7JvFOEnMCbmdRu4IBw==
X-Gm-Gg: AZFdTZcs6kEERWgx3+Crfdd0KunWi8Tpez8FP2vyiqdTsyslDdV52pmgKJLs21bTTSx
	0KF0awvqun3lUvuh9KVlO7pPZz2NBXIA1hbBzCbrR3NtGSpnvK8E836jJeqwl1T16zlO4DifyKs
	UUl/pwMiC4cBE0++bGRzX3ZKJmEJvlAaqfTgNa/fe3w/6jViBhwUplUIay2T0LTD4c4OHLgz12X
	nsO0QXi3t7JX+RPwxAme0SHDvVgi6Y627WueVE69m8zU28NB6rdkEBwLPo7TJpKl8kJrKXicsVM
	iofVv2rMrsg4PTTeKu6HY0X3tZn9N2qE4r0U8yS+yEAM1ikSfv0hxv9ZtYf7ERd0JYgzbAO3WDJ
	E4QNugVHV5dI01Dtp9u3s8TXPGQpNDSamK7/Hs2+7KFLVOjt8b/wye6+aL6b9xwzqvYV0qRJTlD
	FRvL9IgDzSfxKDOpGlGposdGYymRJAByST66GnpSmDt2lC4g/+z/Qh5cTmAar6erGKD1LTW6y4k
	lMGMZRDkp/KqE3pwUmyf4jy9GgF6P9P4FtMsj4PCMbG5XJiiQOcdA7IuD6u5Q4oImf0vULiXXva
	vdVkX//zDyh/5MKEQMgov/Bg3PEST5JgLH9S5+I1MJnT1blOATxg1BNQPlpoiRQ+W5m+h6+0XqE
	YMOgNr9mNK2oXS/kJZ2GsOtDqmtQQLxSfvgcDpYREytp4dIWibwpqoPXQNJDnaLu3/FIdxBN4iM
	B8T8G4+JgqrQUY2TPwoJxRg5nL02kczkOWiZBo0pPEiYI871KzvOz6qT6Y/8cA4GKmxc/AyxWnL
	CYgs/6RhRi/0gzdAL9VgzVWK6wKsLzf6GRHokNgg3iOAHBsjQ9OP+lZpc2sbHbuoMOZZz8zpl5A
	koZ9JBB+IlMZk6V/EIvA4BTs+u+wSRbfInuKIGQcbmQ=
X-Received: by 2002:a17:907:1b06:b0:c50:5275:fb97 with SMTP id a640c23a62f3a-c5262521247mr540395566b.47.1796598291852;
        Sun, 06 Dec 2026 15:04:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:50 -0800 (PST)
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
Subject: [PATCH ath-next 08/13] wifi: ath11k: restart a radio whose firmware crashes during its restart
Date: Mon,  7 Dec 2026 00:04:31 +0100
Message-ID: <20261206230436.620621-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150455_206537_FF83D0CD 
X-CRM114-Status: GOOD (  27.59  )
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

ath11k restarts mac80211 for a firmware crash once the firmware is back:
ath11k_core_post_reconfigure_recovery() moves each radio that is on to
ATH11K_STATE_RESTARTING and calls ieee80211_restart_hw(), and
ath11k_mac_op_start() moves it on to ATH11K_STATE_RESTARTED. If the
firmware crashes again while mac80211 reconfigures the radio, the QMI
SERVER_EXIT handler only sets ATH11K_FLAG_CRASH_FLUSH, and mac80211 is
not told. Its reconfiguration goes on against the dead firmware:
station state changes fail and ieee80211_reconfig_stations() warns, a
failing ->start() or ->add_interface() makes mac80211 shut all
interfaces down, and ath11k_mac_op_reconfig_complete() reports the
radio recovered and wakes its queues. When the firmware is back,
post_reconfigure_recovery() restarts the radio only if that
reconfiguration has ended by then; a radio still in
ATH11K_STATE_RESTARTED is marked wedged and never restarted.

Request another restart for a radio in ATH11K_STATE_RESTARTED when the
firmware goes down, before CRASH_FLUSH makes its calls fail. mac80211
runs it once the running reconfiguration has ended; that the running one
ends without the warnings and without shutting the interfaces down on a
failing ->start() or ->add_interface() takes the mac80211 patch "wifi:
mac80211: let a restart supersede a running reconfig". The new restart
may start while the firmware is still down, so ath11k_mac_op_start()
waits for post_reconfigure_recovery(), which now completes
driver_recovery for all waiters, and halts the radio that the
superseded restart may have set up again. driver_recovery starts out
completed, so a restart that no crash precedes, such as the one after a
failed WoW resume, does not wait. A restart whose firmware
crashes during ath11k_mac_op_start() requests the next one itself. The
superseded restart ends with the radio in ATH11K_STATE_RESTARTING, not
on, and post_reconfigure_recovery() no longer marks such a radio
wedged. ar->restart_again records the request; it and the changes of
state to and from ATH11K_STATE_RESTARTED are under data_lock, which
orders them against the SERVER_EXIT handler, as it does not take
conf_mutex. reconfig_complete() reads ar->restart_again and moves the
radio on or back to restarting in one data_lock section, so a crash
either finds the radio on or has its restart request seen there.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.c | 57 ++++++++++++++++-
 drivers/net/wireless/ath/ath11k/core.h |  7 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 88 ++++++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/qmi.c  |  4 ++
 4 files changed, 150 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 4db58d0db62fa..03ac3cb098301 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2415,6 +2415,45 @@ static void ath11k_update_11d(struct work_struct *work)
 	}
 }
 
+/**
+ * ath11k_core_restart_reconfiguring() - restart the radios that mac80211 is
+ * restarting when the firmware goes down
+ * @ab: device
+ *
+ * Called on a firmware crash before anything fails because of it. A radio in
+ * ATH11K_STATE_RESTARTED is being reconfigured by mac80211 for an earlier
+ * crash, against the firmware that is now gone. Request another restart for
+ * it, which supersedes the running one and starts once the firmware is back.
+ */
+void ath11k_core_restart_reconfiguring(struct ath11k_base *ab)
+{
+	struct ath11k *ar;
+	bool restart;
+	int i;
+
+	/* ath11k_mac_op_start() tests it after it moved to RESTARTED */
+	reinit_completion(&ab->driver_recovery);
+
+	for (i = 0; i < ab->num_radios; i++) {
+		ar = ab->pdevs[i].ar;
+		if (!ar)
+			continue;
+
+		spin_lock_bh(&ar->data_lock);
+		restart = ar->state == ATH11K_STATE_RESTARTED &&
+			  !ar->restart_again;
+		if (restart)
+			ar->restart_again = true;
+		spin_unlock_bh(&ar->data_lock);
+
+		if (restart) {
+			ath11k_warn(ab, "firmware crashed while radio %d was restarting\n",
+				    i);
+			ieee80211_restart_hw(ar->hw);
+		}
+	}
+}
+
 void ath11k_core_pre_reconfigure_recovery(struct ath11k_base *ab)
 {
 	struct ath11k *ar;
@@ -2494,7 +2533,18 @@ static int ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
 			restarting++;
 			break;
 		case ATH11K_STATE_RESTARTED:
-			ar->state = ATH11K_STATE_WEDGED;
+			/*
+			 * A restart superseded by another one has not ended
+			 * yet; the next one restarts the radio.
+			 */
+			spin_lock_bh(&ar->data_lock);
+			if (!ar->restart_again)
+				ar->state = ATH11K_STATE_WEDGED;
+			spin_unlock_bh(&ar->data_lock);
+			if (ar->state == ATH11K_STATE_RESTARTED) {
+				restarting++;
+				break;
+			}
 			fallthrough;
 		case ATH11K_STATE_WEDGED:
 			ath11k_warn(ab,
@@ -2508,7 +2558,8 @@ static int ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab)
 
 		mutex_unlock(&ar->conf_mutex);
 	}
-	complete(&ab->driver_recovery);
+	/* every radio waiting in ath11k_mac_op_start() goes on */
+	complete_all(&ab->driver_recovery);
 
 	return restarting;
 }
@@ -2779,6 +2830,8 @@ struct ath11k_base *ath11k_core_alloc(struct device *dev, size_t priv_size,
 		return NULL;
 
 	init_completion(&ab->driver_recovery);
+	/* no firmware recovery is pending until the first SERVER_EXIT */
+	complete_all(&ab->driver_recovery);
 
 	ab->workqueue = create_singlethread_workqueue("ath11k_wq");
 	if (!ab->workqueue)
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index e90458c78a32a..369b01a3dc876 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -668,6 +668,12 @@ struct ath11k {
 	u8 mac_addr[ETH_ALEN];
 	struct ath11k_he ar_he;
 	enum ath11k_state state;
+	/*
+	 * The firmware crashed during the mac80211 restart of this radio and
+	 * another restart was requested; protected by data_lock with the
+	 * changes of state to and from ATH11K_STATE_RESTARTED.
+	 */
+	bool restart_again;
 	bool supports_6ghz;
 	struct {
 		struct completion started;
@@ -1284,6 +1290,7 @@ void ath11k_core_free_bdf(struct ath11k_base *ab, struct ath11k_board_data *bd);
 int ath11k_core_check_dt(struct ath11k_base *ath11k);
 int ath11k_core_check_smbios(struct ath11k_base *ab);
 void ath11k_core_halt(struct ath11k *ar);
+void ath11k_core_restart_reconfiguring(struct ath11k_base *ab);
 void ath11k_core_reset_done(struct ath11k_base *ab);
 int ath11k_core_resume_early(struct ath11k_base *ab);
 int ath11k_core_resume(struct ath11k_base *ab);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index e68389552e7e2..676962fa978c3 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6622,11 +6622,32 @@ static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 				    ATH11K_RECONFIGURE_TIMEOUT_HZ);
 }
 
+/*
+ * A crash recovery restarts mac80211 once the firmware is back, but a radio
+ * whose restart was superseded by a crash is restarted while the firmware is
+ * still down. Wait for ath11k_core_post_reconfigure_recovery() before this
+ * restart talks to the firmware. Returns false if it does not come.
+ */
+static bool ath11k_mac_wait_fw_recovery(struct ath11k *ar)
+{
+	struct ath11k_base *ab = ar->ab;
+	enum ath11k_state state = READ_ONCE(ar->state);
+
+	if (ab->is_reset ||
+	    (state != ATH11K_STATE_RESTARTING &&
+	     state != ATH11K_STATE_RESTARTED))
+		return true;
+
+	return wait_for_completion_timeout(&ab->driver_recovery,
+					   ATH11K_RECONFIGURE_TIMEOUT_HZ);
+}
+
 static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 {
 	struct ath11k *ar = hw->priv;
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_pdev *pdev = ar->pdev;
+	bool fw_back, restart = false;
 	int ret;
 
 	if (ath11k_ftm_mode) {
@@ -6635,17 +6656,43 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	}
 
 	ath11k_mac_drain_tx(ar);
+	fw_back = ath11k_mac_wait_fw_recovery(ar);
 	mutex_lock(&ar->conf_mutex);
 
 	switch (ar->state) {
 	case ATH11K_STATE_OFF:
 		ar->state = ATH11K_STATE_ON;
+		ar->restart_again = false;
 		break;
+	case ATH11K_STATE_RESTARTED:
+		/* ended by the restart that superseded it */
+		if (WARN_ON(!ar->restart_again)) {
+			ret = -EINVAL;
+			goto err;
+		}
+		fallthrough;
 	case ATH11K_STATE_RESTARTING:
+		/* the superseded restart may have set up the radio again */
+		if (ar->restart_again)
+			ath11k_core_halt(ar);
+
+		spin_lock_bh(&ar->data_lock);
+		ar->restart_again = false;
 		ar->state = ATH11K_STATE_RESTARTED;
+		spin_unlock_bh(&ar->data_lock);
+
 		ath11k_mac_wait_reconfigure(ab);
+
+		/*
+		 * A crash after the wait that found the radio RESTARTING has
+		 * not requested a restart for it.
+		 */
+		restart = fw_back && !ab->is_reset;
+		if (restart && !completion_done(&ab->driver_recovery)) {
+			ret = -ESHUTDOWN;
+			goto err;
+		}
 		break;
-	case ATH11K_STATE_RESTARTED:
 	case ATH11K_STATE_WEDGED:
 	case ATH11K_STATE_ON:
 	case ATH11K_STATE_FTM:
@@ -6750,9 +6797,27 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	return 0;
 
 err:
-	ar->state = ATH11K_STATE_OFF;
+	/*
+	 * A restart that fails because the firmware crashed again restarts
+	 * once more, superseding this one.
+	 */
+	restart = restart && !completion_done(&ab->driver_recovery);
+
+	spin_lock_bh(&ar->data_lock);
+	if (restart) {
+		restart = !ar->restart_again;
+		ar->restart_again = true;
+		ar->state = ATH11K_STATE_RESTARTING;
+	} else {
+		ar->state = ATH11K_STATE_OFF;
+	}
+	spin_unlock_bh(&ar->data_lock);
+
 	mutex_unlock(&ar->conf_mutex);
 
+	if (restart)
+		ieee80211_restart_hw(hw);
+
 	return ret;
 }
 
@@ -6772,7 +6837,9 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 			   ret);
 
 	clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+	spin_lock_bh(&ar->data_lock);
 	ar->state = ATH11K_STATE_OFF;
+	spin_unlock_bh(&ar->data_lock);
 	mutex_unlock(&ar->conf_mutex);
 
 	cancel_delayed_work_sync(&ar->scan.timeout);
@@ -9262,16 +9329,29 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 	struct ath11k_base *ab = ar->ab;
 	int recovery_count;
 	struct ath11k_vif *arvif;
+	bool recovered;
 
 	if (reconfig_type != IEEE80211_RECONFIG_TYPE_RESTART)
 		return;
 
 	mutex_lock(&ar->conf_mutex);
 
-	if (ar->state == ATH11K_STATE_RESTARTED) {
+	/*
+	 * If the firmware crashed during this restart and the restart that
+	 * supersedes it has been requested, the radio is not back yet.
+	 * Decided in one section with the move to on, so that a crash cannot
+	 * request that restart for a radio this sets on.
+	 */
+	spin_lock_bh(&ar->data_lock);
+	recovered = ar->state == ATH11K_STATE_RESTARTED && !ar->restart_again;
+	if (ar->state == ATH11K_STATE_RESTARTED)
+		ar->state = recovered ? ATH11K_STATE_ON :
+					ATH11K_STATE_RESTARTING;
+	spin_unlock_bh(&ar->data_lock);
+
+	if (recovered) {
 		ath11k_warn(ar->ab, "pdev %d successfully recovered\n",
 			    ar->pdev->pdev_id);
-		ar->state = ATH11K_STATE_ON;
 		ieee80211_wake_queues(ar->hw);
 
 		if (ar->ab->hw_params.current_cc_support &&
diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 7dc07339b9579..602fc867c11ca 100644
--- a/drivers/net/wireless/ath/ath11k/qmi.c
+++ b/drivers/net/wireless/ath/ath11k/qmi.c
@@ -3231,6 +3231,10 @@ static void ath11k_qmi_driver_event_work(struct work_struct *work)
 				set_bit(ATH11K_FLAG_QMI_FAIL, &ab->dev_flags);
 			break;
 		case ATH11K_QMI_EVENT_SERVER_EXIT:
+			/* before the driver calls of a restart fail on it */
+			if (!ab->is_reset)
+				ath11k_core_restart_reconfiguring(ab);
+
 			set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
 			set_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags);
 
-- 
2.53.0


