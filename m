Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DD6606A32F
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 06:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e+MDYexB;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xH3HLxd2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x1APv16v0dKj35UPpn/nZpi/S7YbP2elOwmig6w/vE0=; b=e+MDYexBGIoito
	04vQzRffSoZ9tEZSJ/lWZNuUmH/AyFRPwUYIgMuE6EfV7kvllrs6w7dmKkEewhw6n7w4k9jJd4EOE
	Wiyb5vEC5aqprLe6b7/u/1v7l+coFWnmDPLfcuvW1VAjfLfLIy2plYOtNzm6Evm82O+azoU7ZUkgC
	4v8D0wNT/ZxGoIQZQXXslTZZDOT0vd+z14LmcV797zFEXHyshwxvt6VEmNCTI3UhI1UqSFkAt9rN+
	YJo1BB0kHHsfjRnTxZrvigbMx0DW7ziDeDjH+hLD6MkVugMbT2306KVBiZQYc5sdmPpPYaybeTCvM
	bthBsKWPhVbEqxigZniQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenWG-00000004A2J-0qZ5;
	Sat, 19 Dec 2026 06:02:12 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUT-000000048Qv-3QZq
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:50 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c559e9bf774so376432066b.2
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660020; x=1798264820; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1APv16v0dKj35UPpn/nZpi/S7YbP2elOwmig6w/vE0=;
        b=xH3HLxd2lLVN9DRg3f596joytmB+3oAQfWouAVSq4fRnamc6zGSsIz5R2aP8A3WAJ4
         xSQdXGJzS0JEmw7yk2zlBkw9zNDGTlW35+Kk3wN7SkqBwCRok0li8jk7ca3tStG/Kngt
         +73usoNft97g5fDPd22xCZOL1Wq7dW1j92lGgWZi2i3iTYcR1N7wK0QtC6gZ1AnM0dZ0
         +ud1m8nObHNUjdveUB/ZpRP/d8ej6v/3R9ufwXvybpl5jYGgqhbp/xFcQiO/l9BwOrUB
         EmcMVvL/onC2lQVn+JIN4BPyHUYedWjMYqpfAwgYwULPQTW2MZz+LfYnNdShKFt9586o
         /8AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660020; x=1798264820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x1APv16v0dKj35UPpn/nZpi/S7YbP2elOwmig6w/vE0=;
        b=woI92YDvbaTAvELGUexSOiSyI8R04ryrok9IVcqELcREWtentkqnbSddvRE0k420Y+
         uiT3K4efzWwD22FMbKgGVRLaM3K21tBECmf4JprnlzEMhAXLDiv8daUreJa3oNJ3T9aA
         d2hVpCLLL9r1Ds1rXr+CkESRLGaVPTC+8klpn5naCXejEMR8dU9fu1KViMSbnx6wJtu3
         gLcXf64sPhbYbcqt1uvt5CkyndcXT/QTsk7n9hR4+zLfHRHzT1Dnf1ca+uedKwhMs0eE
         NQO7qJJ0MHSAx78Ssb+NgnlOzjWjXFS4MJ/1BQm+BXj9UKWFvZe8JeoJ3LMbwwklYML+
         OpCQ==
X-Forwarded-Encrypted: i=1; AL+hErG8K/Q/oqFX1RQvkfDoFkA3MJJn9u0l+hxlC2LYNIsIC95BUEMvSQdRuCQKzkGEBNq0uYVZdpY=@lists.infradead.org
X-Gm-Message-State: AB4q+uEf9OfHnEPsOV41wUCkmLPpsUCsOuAlT2WVRWh6pEMKguYDgTUG
	FepOT4Pqc+sexZzsvA5TpcJmdu8rgP3e7lppdRoo6WYWV2FxvpKl+17275ejUs0qQQ==
X-Gm-Gg: AZFdTZfN6GUpLAGVO+V4lZPjZKEL4LNWCv7/nju7zNfJvSTDxKsbxqKoFS54ayzKS0c
	bSGaoUdUrE9lVz3cjWtYTE5YYF9IRSblj9CweDZnGv4OSe1e2eSonfheoVZSf3bf4RKoefPE+uH
	ab82vSHEsNQ+TF6R/BB+dFU9qOmDB6hkwOlW0ZonlPZr1CNLPnRvSkGkA6xY+J2J+PM+3gcntSC
	7NYmzgYyAcvZXMd0N9wIAeyN5kPjcU80+X2fteXPaAG0NGz0C0uiPlkLWIAXhyiJzUxZAJWTLsL
	h9WNx8rC7/rlVOG4+c115XSBEK/uB8PAiJjAGz5Kt5Gj1cWmEp64uSq8jYTiYMJiJKVQum1/kJ3
	Ct98OgEMWmPw0rj3H5E+51vBLv+qc1u5rKBYuALuUtWoSRk2BkFZQf9i5P7rjMwW2Gq859LBhLq
	Ss6mPXq54YJ0xYqkQGovw+a88Oob/IdkJyIexRRSGJaVvEnb9h5qwTNhAYugF12KYNafazQqbgR
	ssFJ08/2WOfXnwGqYcYvnQdSUWFqTtLwpPj6i//upmN6WykBa+1Pj0+Nv1Ojp7KnV0TjZ7e2qn8
	Gh04fbLub7w1Ty/NlEFkuAN/MkChnWGlQrpUn7zNiTn2ZiyC6YW8dzWhkl1HVevkGFKOzt2yGv0
	3VXRVpV56WctdLnvxZDJRxk2GNsO9ikH+VXwxdLmFw18Ni9Vs8LBhh+L4VnLEzvkBmy/P5XQGQ0
	Ezc6n24BtwbTcmy8yfCs34yVn0yvK9Agh1Oll8+jLHHWwR9rAviRLTVX/L0yFgjwqVsHEz035zC
	AkG30Ftx9A6zkc9daLqJEACcqbpIqdLWQCJ8ciqQuOSaqb/CIi16rPSXYh/5/wc5XQHO90xTdqu
	LnJ1ZRFYAffRM7dkXtacehnnM8AmhTYtvfM=
X-Received: by 2002:a17:907:72cb:b0:c59:8939:43d9 with SMTP id a640c23a62f3a-c599c6fe639mr29248366b.41.1797660019923;
        Fri, 18 Dec 2026 22:00:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:18 -0800 (PST)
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
Subject: [PATCH ath-next v2 10/15] wifi: ath11k: restart a radio whose firmware crashes during its restart
Date: Sat, 19 Dec 2026 06:59:51 +0100
Message-ID: <20261219055956.3803827-11-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220022_617354_54D145DF 
X-CRM114-Status: GOOD (  33.10  )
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

Request another restart for a radio in ATH11K_STATE_RESTARTED when
the firmware goes down, before CRASH_FLUSH makes its calls fail.
mac80211 runs it once the running reconfiguration has ended; that
the running one ends without the warnings and without shutting the
interfaces down on a failing ->start() or ->add_interface() takes the
mac80211 patch "wifi: mac80211: let a restart supersede a running
reconfig". The restart is queued in the data_lock section that sets
ar->restart_again, so it is pending whenever the radio is seen as
superseded.

Until the new restart starts the radio, the WMI commands for it fail,
except the ones with which the driver sets up the firmware that came
back, such as the DMA ring configuration of spectral scan and CFR, which
no mac80211 restart sends: the superseded restart would otherwise set
the radio up again in that firmware, with vdevs and peers that the new
restart neither removes nor knows of. post_reconfigure_recovery() halts
the superseded radio with the others, before any of them is restarted on
the new firmware. Halting it in ath11k_mac_op_start() instead, when
another radio may already run again, would free that radio's peers in
ath11k_mac_peer_cleanup_all().

The new restart may start while the firmware is still down, so
ath11k_mac_op_start() waits for the recovery of the last firmware
stop. ath11k_core_restart_reconfiguring() counts the stops, and a
recovery lets the waiting radios go on only if none was counted since
the firmware it set up came back; a recovery that the next crash
overtakes would otherwise send them to a firmware that is down again.
Each run of the restart work takes the count of its own firmware. The
counts are compared under base_lock; the driver_recovery completion
they replace was reinitialised while waiters were still leaving it.
No stop is counted at first or before the radios are registered, so a
restart that no crash precedes, such as the one after a failed WoW
resume, does not wait. A failed recovery and the removal of the
device end the wait too, and the restart then gives up without a
firmware call; a radio left off that way with the state of a
superseded restart is halted by the next recovery and does not start
before.

A restart whose firmware crashes during ath11k_mac_op_start(), found
by the count after the wait or by a restart requested meanwhile, is
superseded by the next one. op_start() returns 0 then: mac80211 keeps
the radio started and stops it through ->stop() if it gives up,
instead of skipping ->stop() with a warning for a radio it counts as
not started.
The superseded restart ends with the radio in ATH11K_STATE_RESTARTING,
not on, and post_reconfigure_recovery() no longer marks such a radio
wedged. A reset that counted the radio waits for the next restart to
report it; a restart that fails for good leaves the radio off and
reports it. ar->restart_again and the changes of state to and from
ATH11K_STATE_RESTARTED are under data_lock, which orders them against
the SERVER_EXIT handler, as it does not take conf_mutex.
reconfig_complete() reads ar->restart_again and moves the radio on or
back to restarting in one data_lock section, so a crash either finds
the radio on or has its restart request seen there.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: count firmware stops under base_lock instead of the completion;
    halt a superseded radio in post_reconfigure_recovery(), not op_start();
    gate its WMI commands; return 0 from op_start() for it (Sashiko).

 drivers/net/wireless/ath/ath11k/ahb.c  |   9 +-
 drivers/net/wireless/ath/ath11k/core.c | 202 ++++++++++++++++++++++++-
 drivers/net/wireless/ath/ath11k/core.h |  28 +++-
 drivers/net/wireless/ath/ath11k/mac.c  | 121 ++++++++++++++-
 drivers/net/wireless/ath/ath11k/pci.c  |   2 +
 drivers/net/wireless/ath/ath11k/qmi.c  |   5 +
 drivers/net/wireless/ath/ath11k/wmi.c  |  39 ++++-
 7 files changed, 384 insertions(+), 22 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index ee4a30a66e3df..607b62bc04e06 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -1272,15 +1272,20 @@ static int ath11k_ahb_probe(struct platform_device *pdev)
 static void ath11k_ahb_remove_prepare(struct ath11k_base *ab)
 {
 	unsigned long left;
+	bool back;
+	u32 down;
 
 	if (test_bit(ATH11K_FLAG_RECOVERY, &ab->dev_flags)) {
-		left = wait_for_completion_timeout(&ab->driver_recovery,
-						   ATH11K_AHB_RECOVERY_TIMEOUT);
+		left = wait_event_timeout(ab->recovery_wq,
+					  ath11k_core_fw_recovered(ab, &down,
+								   &back),
+					  ATH11K_AHB_RECOVERY_TIMEOUT);
 		if (!left)
 			ath11k_warn(ab, "failed to receive recovery response completion\n");
 	}
 
 	set_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags);
+	ath11k_core_recovery_cancel(ab);
 	cancel_work_sync(&ab->restart_work);
 	cancel_work_sync(&ab->qmi.event_work);
 }
diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 28bd112c24ac8..63bb684b9b4d8 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2416,6 +2416,158 @@ static void ath11k_update_11d(struct work_struct *work)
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
+	/*
+	 * Before the radios are registered no recovery follows a stop: the
+	 * firmware that comes back is set up as on probe.
+	 */
+	if (!test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))
+		return;
+
+	/*
+	 * A radio that ath11k_mac_op_start() restarts waits for the recovery
+	 * from this stop now, and one that went on before it restarts again.
+	 */
+	spin_lock_bh(&ab->base_lock);
+	ab->fw_down_count++;
+	spin_unlock_bh(&ab->base_lock);
+
+	for (i = 0; i < ab->num_radios; i++) {
+		ar = ab->pdevs[i].ar;
+		if (!ar)
+			continue;
+
+		/* queued before anyone can see restart_again set */
+		spin_lock_bh(&ar->data_lock);
+		restart = ar->state == ATH11K_STATE_RESTARTED &&
+			  !ar->restart_again;
+		if (restart) {
+			WRITE_ONCE(ar->restart_again, true);
+			ieee80211_restart_hw(ar->hw);
+		}
+		spin_unlock_bh(&ar->data_lock);
+
+		if (restart)
+			ath11k_err(ab, "firmware crashed while radio %d was restarting\n",
+				   i);
+	}
+}
+
+/**
+ * ath11k_core_recovery_start() - note that the firmware is back for a recovery
+ * @ab: device
+ *
+ * Called before the recovery that ath11k_core_post_reconfigure_recovery() ends
+ * starts to set up the firmware that came back. A stop of that firmware seen
+ * by ath11k_core_restart_reconfiguring() from then on keeps the recovery from
+ * letting the radios that wait for it go on.
+ *
+ * Return: the count of firmware stops that the recovery ends
+ */
+u32 ath11k_core_recovery_start(struct ath11k_base *ab)
+{
+	u32 down;
+
+	spin_lock_bh(&ab->base_lock);
+	down = ab->fw_down_count;
+	ab->recovery_fw_down_count = down;
+	spin_unlock_bh(&ab->base_lock);
+
+	return down;
+}
+
+/*
+ * The radios waiting in ath11k_mac_op_start() for the recovery that started
+ * at @down go on, unless the firmware went down again since: they wait for
+ * the recovery from that stop then.
+ */
+static void ath11k_core_recovery_end(struct ath11k_base *ab, u32 down,
+				     bool back)
+{
+	spin_lock_bh(&ab->base_lock);
+	if (down == ab->fw_down_count) {
+		ab->recovered_fw_down_count = down;
+		ab->recovery_failed = !back;
+	}
+	spin_unlock_bh(&ab->base_lock);
+
+	wake_up_all(&ab->recovery_wq);
+}
+
+/**
+ * ath11k_core_fw_down_count() - count of firmware stops
+ * @ab: device
+ *
+ * Return: the stops seen by ath11k_core_restart_reconfiguring()
+ */
+u32 ath11k_core_fw_down_count(struct ath11k_base *ab)
+{
+	u32 down;
+
+	spin_lock_bh(&ab->base_lock);
+	down = ab->fw_down_count;
+	spin_unlock_bh(&ab->base_lock);
+
+	return down;
+}
+
+/**
+ * ath11k_core_fw_recovered() - test whether the last firmware stop is recovered
+ * @ab: device
+ * @down: set to the count of firmware stops
+ * @back: set to whether the recovery brought the firmware back
+ *
+ * A device that is being removed has no recovery to wait for, and its
+ * firmware does not come back.
+ *
+ * Return: true if no recovery is left to wait for
+ */
+bool ath11k_core_fw_recovered(struct ath11k_base *ab, u32 *down, bool *back)
+{
+	bool ended;
+
+	spin_lock_bh(&ab->base_lock);
+	*down = ab->fw_down_count;
+	ended = ab->recovered_fw_down_count == *down;
+	*back = ended && !ab->recovery_failed;
+	spin_unlock_bh(&ab->base_lock);
+
+	if (test_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags)) {
+		*back = false;
+		return true;
+	}
+
+	return ended;
+}
+EXPORT_SYMBOL(ath11k_core_fw_recovered);
+
+/**
+ * ath11k_core_recovery_cancel() - end the waits for a recovery on removal
+ * @ab: device
+ *
+ * Called once ATH11K_FLAG_UNREGISTERING is set: no recovery ends after it.
+ */
+void ath11k_core_recovery_cancel(struct ath11k_base *ab)
+{
+	wake_up_all(&ab->recovery_wq);
+}
+EXPORT_SYMBOL(ath11k_core_recovery_cancel);
+
 void ath11k_core_pre_reconfigure_recovery(struct ath11k_base *ab)
 {
 	struct ath11k *ar;
@@ -2460,8 +2612,6 @@ void ath11k_core_pre_reconfigure_recovery(struct ath11k_base *ab)
 
 	wake_up(&ab->wmi_ab.tx_credits_wq);
 	wake_up(&ab->peer_mapping_wq);
-
-	reinit_completion(&ab->driver_recovery);
 }
 
 /*
@@ -2478,11 +2628,17 @@ static int ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab,
 	for (i = 0; i < ab->num_radios; i++) {
 		pdev = &ab->pdevs[i];
 		ar = pdev->ar;
-		if (!ar || ar->state == ATH11K_STATE_OFF)
+		if (!ar || (ar->state == ATH11K_STATE_OFF &&
+			    !READ_ONCE(ar->restart_again)))
 			continue;
 
 		mutex_lock(&ar->conf_mutex);
 
+		/*
+		 * What a restart superseded by a crash set up belongs to the
+		 * firmware that is gone; the radio does not reach the new one
+		 * before the next restart starts it, see restart_again.
+		 */
 		switch (ar->state) {
 		case ATH11K_STATE_ON:
 			ar->state = ATH11K_STATE_RESTARTING;
@@ -2490,14 +2646,34 @@ static int ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab,
 			ieee80211_restart_hw(ar->hw);
 			break;
 		case ATH11K_STATE_OFF:
+			if (ar->restart_again) {
+				ath11k_core_halt(ar);
+				spin_lock_bh(&ar->data_lock);
+				WRITE_ONCE(ar->restart_again, false);
+				spin_unlock_bh(&ar->data_lock);
+				break;
+			}
 			ath11k_warn(ab,
 				    "cannot restart radio %d that hasn't been started\n",
 				    i);
 			break;
 		case ATH11K_STATE_RESTARTING:
+			if (ar->restart_again)
+				ath11k_core_halt(ar);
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
+				ath11k_core_halt(ar);
+				break;
+			}
 			fallthrough;
 		case ATH11K_STATE_WEDGED:
 			ath11k_warn(ab,
@@ -2520,7 +2696,6 @@ static int ath11k_core_post_reconfigure_recovery(struct ath11k_base *ab,
 
 		mutex_unlock(&ar->conf_mutex);
 	}
-	complete(&ab->driver_recovery);
 
 	return restarting;
 }
@@ -2631,8 +2806,14 @@ static void ath11k_core_restart(struct work_struct *work)
 {
 	struct ath11k_base *ab = container_of(work, struct ath11k_base, restart_work);
 	bool is_reset;
+	u32 down;
 	int ret;
 
+	/* the recovery of the firmware that came back for this run */
+	spin_lock_bh(&ab->base_lock);
+	down = ab->recovery_fw_down_count;
+	spin_unlock_bh(&ab->base_lock);
+
 	ret = ath11k_core_reconfigure_on_crash(ab);
 	if (ret) {
 		ath11k_err(ab, "failed to reconfigure driver on crash recovery\n");
@@ -2640,6 +2821,8 @@ static void ath11k_core_restart(struct work_struct *work)
 		spin_lock_bh(&ab->base_lock);
 		ath11k_core_reset_fail(ab);
 		spin_unlock_bh(&ab->base_lock);
+		/* the radios waiting for it go on and fail */
+		ath11k_core_recovery_end(ab, down, false);
 		return;
 	}
 
@@ -2665,6 +2848,7 @@ static void ath11k_core_restart(struct work_struct *work)
 			ath11k_core_reset_end(ab);
 	} else {
 		ath11k_core_post_reconfigure_recovery(ab, false);
+		ath11k_core_recovery_end(ab, down, true);
 	}
 
 	complete(&ab->restart_completed);
@@ -2675,6 +2859,7 @@ static void ath11k_core_reset(struct work_struct *work)
 	struct ath11k_base *ab = container_of(work, struct ath11k_base, reset_work);
 	int reset_count, fail_cont_count, radios;
 	long time_left;
+	u32 down;
 
 	if (!(test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags))) {
 		ath11k_warn(ab, "ignore reset dev flags 0x%lx\n", ab->dev_flags);
@@ -2742,8 +2927,12 @@ static void ath11k_core_reset(struct work_struct *work)
 	ath11k_core_pre_reconfigure_recovery(ab);
 
 	reinit_completion(&ab->reconfigure_complete);
+	/* the radios do not wait for the firmware in a reset */
+	down = ath11k_core_recovery_start(ab);
 	radios = ath11k_core_post_reconfigure_recovery(ab, true);
 
+	ath11k_core_recovery_end(ab, down, true);
+
 	if (radios) {
 		ath11k_dbg(ab, ATH11K_DBG_BOOT, "waiting recovery start...\n");
 		wait_for_completion_timeout(&ab->recovery_start,
@@ -2905,7 +3094,8 @@ struct ath11k_base *ath11k_core_alloc(struct device *dev, size_t priv_size,
 	if (!ab)
 		return NULL;
 
-	init_completion(&ab->driver_recovery);
+	/* no firmware stop is counted yet, so none waits for a recovery */
+	init_waitqueue_head(&ab->recovery_wq);
 
 	ab->workqueue = create_singlethread_workqueue("ath11k_wq");
 	if (!ab->workqueue)
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 6fdffaaea95a4..63f52f1ab3180 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -673,6 +673,16 @@ struct ath11k {
 	u8 mac_addr[ETH_ALEN];
 	struct ath11k_he ar_he;
 	enum ath11k_state state;
+	/*
+	 * The firmware crashed during the mac80211 restart of this radio and
+	 * another restart was queued before this was set. Until that restart
+	 * starts the radio, its WMI commands fail, see ath11k_wmi_cmd_send(),
+	 * except those that set up the firmware after a crash.
+	 * Set on a radio that is off, a restart gave up without the recovery
+	 * that halts what the superseded one set up. Written under data_lock
+	 * with the changes of state to and from ATH11K_STATE_RESTARTED.
+	 */
+	bool restart_again;
 	bool supports_6ghz;
 	struct {
 		struct completion started;
@@ -1024,7 +1034,18 @@ struct ath11k_base {
 	struct ath11k_soc_dp_stats soc_stats;
 
 	unsigned long dev_flags;
-	struct completion driver_recovery;
+	/*
+	 * Firmware stops seen by ath11k_core_restart_reconfiguring(), their
+	 * count when the firmware came back for the recovery being set up,
+	 * and their count when the last recovery ended, with whether it
+	 * failed; under base_lock. recovery_wq is woken when a recovery ends
+	 * and when the device is removed.
+	 */
+	wait_queue_head_t recovery_wq;
+	u32 fw_down_count;
+	u32 recovery_fw_down_count;
+	u32 recovered_fw_down_count;
+	bool recovery_failed;
 	struct workqueue_struct *workqueue;
 	struct work_struct restart_work;
 	struct work_struct update_11d_work;
@@ -1296,6 +1317,11 @@ void ath11k_core_free_bdf(struct ath11k_base *ab, struct ath11k_board_data *bd);
 int ath11k_core_check_dt(struct ath11k_base *ath11k);
 int ath11k_core_check_smbios(struct ath11k_base *ab);
 void ath11k_core_halt(struct ath11k *ar);
+void ath11k_core_restart_reconfiguring(struct ath11k_base *ab);
+u32 ath11k_core_recovery_start(struct ath11k_base *ab);
+u32 ath11k_core_fw_down_count(struct ath11k_base *ab);
+bool ath11k_core_fw_recovered(struct ath11k_base *ab, u32 *down, bool *back);
+void ath11k_core_recovery_cancel(struct ath11k_base *ab);
 void ath11k_core_reset_radio_done(struct ath11k *ar);
 int ath11k_core_resume_early(struct ath11k_base *ab);
 int ath11k_core_resume(struct ath11k_base *ab);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index a201243684ddc..371f16510b533 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6620,11 +6620,41 @@ static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 				    ATH11K_RECONFIGURE_TIMEOUT_HZ);
 }
 
+/*
+ * A crash recovery restarts mac80211 once the firmware is back, but a radio
+ * whose restart was superseded by a crash is restarted while the firmware is
+ * still down. Wait for the recovery of the last firmware stop before this
+ * restart talks to the firmware, and set @down to the count of stops it
+ * ended. Returns false if the firmware does not come back.
+ */
+static bool ath11k_mac_wait_fw_recovery(struct ath11k *ar, u32 *down)
+{
+	struct ath11k_base *ab = ar->ab;
+	enum ath11k_state state = READ_ONCE(ar->state);
+	bool back;
+
+	if (ab->is_reset ||
+	    (state != ATH11K_STATE_RESTARTING &&
+	     state != ATH11K_STATE_RESTARTED)) {
+		*down = ath11k_core_fw_down_count(ab);
+		return true;
+	}
+
+	if (!wait_event_timeout(ab->recovery_wq,
+				ath11k_core_fw_recovered(ab, down, &back),
+				ATH11K_RECONFIGURE_TIMEOUT_HZ))
+		return false;
+
+	return back;
+}
+
 static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 {
 	struct ath11k *ar = hw->priv;
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_pdev *pdev = ar->pdev;
+	bool fw_back, restarting = false, restart = false, superseded;
+	u32 fw_down;
 	int ret;
 
 	if (ath11k_ftm_mode) {
@@ -6633,17 +6663,54 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	}
 
 	ath11k_mac_drain_tx(ar);
+	fw_back = ath11k_mac_wait_fw_recovery(ar, &fw_down);
 	mutex_lock(&ar->conf_mutex);
 
 	switch (ar->state) {
 	case ATH11K_STATE_OFF:
+		/* not halted yet: the firmware has not come back since */
+		if (ar->restart_again) {
+			ret = -ESHUTDOWN;
+			goto err;
+		}
 		ar->state = ATH11K_STATE_ON;
 		break;
+	case ATH11K_STATE_RESTARTED:
+		/* ended by the restart that superseded it */
+		if (WARN_ON(!ar->restart_again)) {
+			ret = -EINVAL;
+			goto err;
+		}
+		fallthrough;
 	case ATH11K_STATE_RESTARTING:
+		/*
+		 * Not set up against a firmware that is down. What a
+		 * superseded restart set up is halted by the recovery,
+		 * ath11k_core_post_reconfigure_recovery(), if it comes.
+		 */
+		if (!fw_back) {
+			ret = -ESHUTDOWN;
+			goto err;
+		}
+
+		spin_lock_bh(&ar->data_lock);
+		WRITE_ONCE(ar->restart_again, false);
 		ar->state = ATH11K_STATE_RESTARTED;
+		spin_unlock_bh(&ar->data_lock);
+		restarting = true;
+
 		ath11k_mac_wait_reconfigure(ab);
+
+		/*
+		 * A crash after the wait that found the radio RESTARTING has
+		 * not requested a restart for it.
+		 */
+		if (ath11k_core_fw_down_count(ab) != fw_down) {
+			restart = true;
+			ret = -ESHUTDOWN;
+			goto err;
+		}
 		break;
-	case ATH11K_STATE_RESTARTED:
 	case ATH11K_STATE_WEDGED:
 	case ATH11K_STATE_ON:
 	case ATH11K_STATE_FTM:
@@ -6748,12 +6815,35 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	return 0;
 
 err:
-	ar->state = ATH11K_STATE_OFF;
-	/* a restart that failed leaves the radio off */
-	ath11k_core_reset_radio_done(ar);
+	/*
+	 * A restart that fails because the firmware crashed again, found
+	 * above or by ath11k_core_restart_reconfiguring() during this call,
+	 * restarts once more, superseding this one.
+	 */
+	spin_lock_bh(&ar->data_lock);
+	superseded = restarting && (restart || ar->restart_again);
+	if (superseded) {
+		if (!ar->restart_again) {
+			WRITE_ONCE(ar->restart_again, true);
+			ieee80211_restart_hw(hw);
+		}
+		ar->state = ATH11K_STATE_RESTARTING;
+	} else {
+		ar->state = ATH11K_STATE_OFF;
+	}
+	spin_unlock_bh(&ar->data_lock);
+
+	/* a restart that failed for good leaves the radio off */
+	if (!superseded)
+		ath11k_core_reset_radio_done(ar);
+
 	mutex_unlock(&ar->conf_mutex);
 
-	return ret;
+	/*
+	 * The next restart starts the radio; until then mac80211 counts it
+	 * started, and stops it through ath11k_mac_op_stop() if it gives up.
+	 */
+	return superseded ? 0 : ret;
 }
 
 static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
@@ -6777,7 +6867,11 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 	 * does not report from ath11k_mac_op_reconfig_complete().
 	 */
 	ath11k_core_reset_radio_done(ar);
+	/* stopped by mac80211: no restart of it is left to supersede */
+	spin_lock_bh(&ar->data_lock);
 	ar->state = ATH11K_STATE_OFF;
+	WRITE_ONCE(ar->restart_again, false);
+	spin_unlock_bh(&ar->data_lock);
 	mutex_unlock(&ar->conf_mutex);
 
 	cancel_delayed_work_sync(&ar->scan.timeout);
@@ -9316,16 +9410,29 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 {
 	struct ath11k *ar = hw->priv;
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
diff --git a/drivers/net/wireless/ath/ath11k/pci.c b/drivers/net/wireless/ath/ath11k/pci.c
index bcbbac096003d..e52c4e32998b7 100644
--- a/drivers/net/wireless/ath/ath11k/pci.c
+++ b/drivers/net/wireless/ath/ath11k/pci.c
@@ -1197,6 +1197,7 @@ static void ath11k_pci_remove(struct pci_dev *pdev)
 	}
 
 	set_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags);
+	ath11k_core_recovery_cancel(ab);
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
@@ -1231,6 +1232,7 @@ static void ath11k_pci_shutdown(struct pci_dev *pdev)
 	spin_lock_bh(&ab->base_lock);
 	set_bit(ATH11K_FLAG_UNREGISTERING, &ab->dev_flags);
 	spin_unlock_bh(&ab->base_lock);
+	ath11k_core_recovery_cancel(ab);
 
 	cancel_work_sync(&ab->reset_work);
 	cancel_work_sync(&ab->dump_work);
diff --git a/drivers/net/wireless/ath/ath11k/qmi.c b/drivers/net/wireless/ath/ath11k/qmi.c
index 7dc07339b9579..570a86779fd7e 100644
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
 
@@ -3262,6 +3266,7 @@ static void ath11k_qmi_driver_event_work(struct work_struct *work)
 			if (test_bit(ATH11K_FLAG_REGISTERED, &ab->dev_flags)) {
 				if (ab->is_reset)
 					ath11k_hal_dump_srng_stats(ab);
+				ath11k_core_recovery_start(ab);
 				queue_work(ab->workqueue, &ab->restart_work);
 				break;
 			}
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cbf..7066d2e5ae7d1 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -303,8 +303,14 @@ static int ath11k_wmi_cmd_send_nowait(struct ath11k_pdev_wmi *wmi, struct sk_buf
 	return ret;
 }
 
-int ath11k_wmi_cmd_send(struct ath11k_pdev_wmi *wmi, struct sk_buff *skb,
-			u32 cmd_id)
+/*
+ * Sends without the gate of ath11k_wmi_cmd_send(): for the commands with
+ * which the driver sets up a firmware that has come up, WMI init, the
+ * hardware mode and the DMA ring configuration. No mac80211 restart sends
+ * them, so the next one does not send them again either.
+ */
+static int ath11k_wmi_setup_cmd_send(struct ath11k_pdev_wmi *wmi,
+				     struct sk_buff *skb, u32 cmd_id)
 {
 	struct ath11k_wmi_base *wmi_ab = wmi->wmi_ab;
 	int ret = -EOPNOTSUPP;
@@ -344,6 +350,25 @@ int ath11k_wmi_cmd_send(struct ath11k_pdev_wmi *wmi, struct sk_buff *skb,
 	return ret;
 }
 
+int ath11k_wmi_cmd_send(struct ath11k_pdev_wmi *wmi, struct sk_buff *skb,
+			u32 cmd_id)
+{
+	struct ath11k_base *ab = wmi->wmi_ab->ab;
+	struct ath11k *ar = ab->pdevs[wmi - ab->wmi_ab.wmi].ar;
+
+	/*
+	 * A radio whose mac80211 restart a firmware crash superseded does not
+	 * reach the firmware until the next restart starts it: what it set
+	 * up there would have no host state after the recovery halted it.
+	 * The setup of the firmware itself goes through
+	 * ath11k_wmi_setup_cmd_send().
+	 */
+	if (ar && READ_ONCE(ar->restart_again))
+		return -ESHUTDOWN;
+
+	return ath11k_wmi_setup_cmd_send(wmi, skb, cmd_id);
+}
+
 static int ath11k_pull_svc_ready_ext(struct ath11k_pdev_wmi *wmi_handle,
 				     const void *ptr,
 				     struct ath11k_service_ext_param *param)
@@ -4360,7 +4385,7 @@ static int ath11k_init_cmd_send(struct ath11k_pdev_wmi *wmi,
 		}
 	}
 
-	ret = ath11k_wmi_cmd_send(wmi, skb, WMI_INIT_CMDID);
+	ret = ath11k_wmi_setup_cmd_send(wmi, skb, WMI_INIT_CMDID);
 	if (ret) {
 		ath11k_warn(ab, "failed to send WMI_INIT_CMDID\n");
 		dev_kfree_skb(skb);
@@ -4454,7 +4479,8 @@ int ath11k_wmi_set_hw_mode(struct ath11k_base *ab,
 	cmd->pdev_id = WMI_PDEV_ID_SOC;
 	cmd->hw_mode_index = mode;
 
-	ret = ath11k_wmi_cmd_send(&wmi_ab->wmi[0], skb, WMI_PDEV_SET_HW_MODE_CMDID);
+	ret = ath11k_wmi_setup_cmd_send(&wmi_ab->wmi[0], skb,
+					WMI_PDEV_SET_HW_MODE_CMDID);
 	if (ret) {
 		ath11k_warn(ab, "failed to send WMI_PDEV_SET_HW_MODE_CMDID\n");
 		dev_kfree_skb(skb);
@@ -4599,8 +4625,9 @@ int ath11k_wmi_pdev_dma_ring_cfg(struct ath11k *ar,
 	cmd->num_resp_per_event	= param->num_resp_per_event;
 	cmd->event_timeout_ms	= param->event_timeout_ms;
 
-	ret = ath11k_wmi_cmd_send(ar->wmi, skb,
-				  WMI_PDEV_DMA_RING_CFG_REQ_CMDID);
+	/* sent while the firmware is set up, see ath11k_wmi_setup_cmd_send() */
+	ret = ath11k_wmi_setup_cmd_send(ar->wmi, skb,
+					WMI_PDEV_DMA_RING_CFG_REQ_CMDID);
 	if (ret) {
 		ath11k_warn(ar->ab,
 			    "failed to send dma ring cfg req wmi cmd\n");
-- 
2.53.0


