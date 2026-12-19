Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8985C606A32F
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 06:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2K7S3CY6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=LIZObfh5;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RLP/19kR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AdUaW9jnyGNFxXj/4v2ZaozmC399s4Kkjbwgg7BeICo=; b=2K7S3CY6oOzna0
	79yX9WemreSlgcpOXZodWcCmoUvKF/U3PlJWgwrteQ8XFVFFZ39L4YaqJV9A55QDwhOfVoZNc1tGe
	LRlEEEwWxCKSi3SxmgUOzryjcB78yt0LJ2w6O1szqEXeuWEOEYSBOwON04xb/knohaunKzv2VqIve
	2wXVKJi2R3nNaqw8MTQwm/y1/zJwBYTS9lNvoYbhcDiifKEkv2yHOCOpSyyr4mHsJXmj9MtHDe6zM
	YWI69i7MnjIl6SStbIR0OXpmKQ84EMJGeVbSfd7mevvH0iLpYfD8DOjwTx7V5yjNego25OVB+owLe
	RzhwpWCk70yc1rYcqE1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenWB-000000049xK-0eYr;
	Sat, 19 Dec 2026 06:02:07 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUt-000000048ht-3nfw
	for ath12k@bombadil.infradead.org;
	Sat, 19 Dec 2026 06:00:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=AdUaW9jnyGNFxXj/4v2ZaozmC399s4Kkjbwgg7BeICo=; b=LIZObfh5j3/+pae8A3dks3Tgf4
	qIdLFsM4RBI9QKo3HsCulqWIf6QA56IcSFxKJYl/vrEzEXqBHv+PXQiwg0vXL3RH4QkbaKRd4yzIt
	tFJEmax3Q1/nN4cOt9DDIajsKZmPYRbvSy5X7F0Ll8DL7GOMNg6TrYUEJ2efKb0UMIarp6GHGkbVp
	JbnrROXKLOIBKgRRgeq2j/k3KKyryw0t+pSWQvaXT26Xi2SanIvmVxyxo1G+C4XnEeUq/rYJWBHuV
	8LKHHZoeWH5t7K1S3CzeG8WDueLoy/JhIU4wkPMhWHA40iYTRthfxFGsVGeuyqvZw+pFQ/109BJNo
	R2jHi+mg==;
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUg-0000000F76B-0dST
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:45 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c50aaad19fbso308750366b.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660030; x=1798264830; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AdUaW9jnyGNFxXj/4v2ZaozmC399s4Kkjbwgg7BeICo=;
        b=RLP/19kRsMIDWJ1GAnjPxMVOWt2fFlrp60kL+OLryI7nBTKZAz3n1twmyt0J5bN4eb
         DgtttaPiFIbkjYnZ7OGt+B0cKSD92AWonsdYgIos+k9FJ/Grvr6vGUeZ6APnG7/eUDsD
         Rw1nz5s7Zyb0N0crnFkHwPpYnvQdpmZWOBuYAgehmZZNWx9TiKgjgJ5k1/esoJxwa8/U
         lsIp+pgiNf3NXqYYtBFF1GpGpFzydvIODbku0ojGiG7mYULIuZaeg11Fi62Z5ihmsb0K
         Ya4y1PaHpFam+fvKkTmMXVjZnQgEp5FwhULfMOqrzLS/qWMCCLmRQuZcCTR+k3bqCXjO
         ckzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660030; x=1798264830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AdUaW9jnyGNFxXj/4v2ZaozmC399s4Kkjbwgg7BeICo=;
        b=i3ADk/UKJ+NEcmWjUCmkoaEpH1k3dz5Tn15NImln+j5G1/z4lnbe/3n9CZJpY+I1+j
         JEnBqXE0YrcAG/UC3E2kRqhDWhL+t/shZwbkHC+fZvXR7xqorx32I1qrEALge9BYV8NL
         xoJqm9565nagdnHDb1aa1KjxhR2g3tnRdjwEuJw228+Jcof5B2vcZleeFAjwMCt8g+jh
         +EtqoXGHRM370yC4C6JKrjoPiIgw5WMBwk/v8D09Rk3Aq7pvJwTpDPT/i971KHG8uSFT
         KN3Bk3Ii598DiUFuAY9GcQJKq7jnEkTe8hVHYPDYF5eYywYhVY29E/AEvqVmeRED9jfg
         HtNA==
X-Forwarded-Encrypted: i=1; AL+hErGVCCgQne2KWOnastVFyYf/jH6C30+NhCeQHlR93Z4oSadn+R6T1IRvNNI77HNnCePE4bQMl3s=@lists.infradead.org
X-Gm-Message-State: AB4q+uEz7xbwLTSdy6qXrtMEyD18hUazY+8Saw67Yo9KmCX8h6jpySG6
	RpIz8K21jUd10rfn5vg31WClV2ZcO1htQD/m8cecJneB3UtB0h25ztheEq3g35aPMQ==
X-Gm-Gg: AZFdTZeWNxIOjP5mi9Yi6CbmkOXgX8qgQP/pqTIjCjfILjg9/05v82yTK3YbTVZPIp4
	SYx+F3Z634SusPSf9De5cWr/9DEcIK0tCjyBMMoAu9+MDH5xaizLjO5IhdMtw/3STK2PpVv6TAo
	Q6GZTbhrE32M7INKWMUyZGoQZBqKY8cBXy2Q7vuZ5bUswIGPDeMIk+qov31fLjohSNj2SAhCB8Y
	BZEbgIvtD0+RCJjvAfgeu5t1iOnEsalZ0r5yb6fHWjDWa8W1BGrrrmmCf9Bd2vWefR6jPFnYr6Z
	VY0y77sDIYQTAoAMRnrUwDLPDl1t2v8DWXMf8p2rdZRUXEwax0x5HXC15txNrRO3Qepm659XGW5
	sqZzTBej3jnxu1Fynmu1HFdtmXi6GmS0OHedaHKKcpN1C/rfgcaHfQcKI0KwQHTltsna5z3v5Rm
	vmBq40PMiwq78+uOIOkEjX8M21MKkk5doM0l4VuoPLKyrrcJHGPEMclfMjJiVfY2Ek+RWdJyz/y
	LK+bp0j4vc+BCrVbpdCcZjI6D+/s6p79rKAP2Lp8Yd4Wcoc6pJRVxUZp6MPYJwu2oodIx/WcWHu
	OUkiN1Qhyh93/8Tjf1K79xX9hNdHJjh0Nd8AkeXrU96X+liWXd9luFQWTUJm10m5haE9jr90/b2
	DAJuEZqJQP/9ekPdTLZEDS6zlg1YnA5atJDciA+JtaVqWh2geu8Ic5keCRfY3M3ubezGWq41Nt3
	WsNuhVDRXNBsTV5YdHZIRmOKmxFuYoUaLSMFf7VyGsZ/ga3ay7dfkdkYwWpY8aHI7EQah9NenHj
	2IyvxGsWzq8u7FVWdIGNVfQwTN7Av9E7eOxUQ2Ak3xWKbk9fpgv4ZvIpwAbhvDOJNUyQ3ErUj9z
	w5rM9zZy84w3Mlxkqv6A1Wts+3c8uAES/g==
X-Received: by 2002:a17:906:c106:b0:c50:4a70:b7f5 with SMTP id a640c23a62f3a-c599c693c50mr29082266b.17.1797660030460;
        Fri, 18 Dec 2026 22:00:30 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:29 -0800 (PST)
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
Subject: [PATCH ath-next v2 14/15] wifi: ath12k: end a reset when the radios it restarted are back
Date: Sat, 19 Dec 2026 06:59:55 +0100
Message-ID: <20261219055956.3803827-15-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_060034_271613_720E036F 
X-CRM114-Status: GOOD (  23.24  )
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

ath12k_mac_op_reconfig_complete() ends a reset started by
ath12k_core_reset() once recovery_count reaches ab->num_radios. But
ath12k_core_post_reconfigure_recovery() halts only the hw that are
started, and mac80211 does not call ->reconfig_complete() for a hw
that is not open: the radios of a hw that is down never report a
restart, so the reset never ends. That is the case for every reset of a
device whose radios are each in a hw of their own, without MLO, while
one of those hw is down, and for any device whose hw are all down.
is_reset then stays set and ATH12K_FLAG_RESET_FW_READY stays set.
Every later crash is taken for a crash during that reset's restart and
counts as a failed recovery, and after ATH12K_RESET_MAX_FAIL_COUNT_FINAL
of them no reset runs at all until the driver is reloaded.

Count the radios of the device in the hw whose mac80211 restart reports
back, those that ath12k_core_post_reconfigure_recovery() halts or finds
restarting, and end the reset when that many have completed. When there
are none, end the reset from the restart work once the firmware is
back, as for a device that is not registered.

With several devices in a group, the restart work of each device marked
its reset before it checked that the group had started, and each one
that found the group started restarted the hw. A device whose firmware
crashed again before the group started then took the path for a crash
during a restart instead of waiting for the reset in progress, and its
reset cleared the MLO memory and powered up every device of the group
while a partner was still booting; a restart requested by a partner
before the device marked its reset left that reset without an end. Mark
the reset of a device, and request the restart of the hw, only under
ag->mutex in the restart work of the last device of the group in a reset
to get its firmware back, once for all of them. A reset that starts
takes the device out of that under the same mutex, and so does a
restart work that cannot set up its firmware again for each device of
the group, whose reset then ends as failed.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: request the restart once per group under ag->mutex (Sashiko).

 drivers/net/wireless/ath/ath12k/core.c | 95 +++++++++++++++++++++-----
 drivers/net/wireless/ath/ath12k/core.h |  4 ++
 drivers/net/wireless/ath/ath12k/mac.c  |  2 +-
 3 files changed, 83 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 199ec283bc6c4..bdd95150c1585 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1690,12 +1690,13 @@ static void ath12k_update_11d(struct work_struct *work)
 	}
 }
 
-static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
+/* Returns the number of radios of @ab whose mac80211 restart reports back */
+static int ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
 {
 	struct ath12k_hw_group *ag = ab->ag;
 	struct ath12k_hw *ah;
 	struct ath12k *ar;
-	int i, j;
+	int i, j, restarting = 0;
 
 	for (i = 0; i < ag->num_hw; i++) {
 		ah = ath12k_ag_to_ah(ag, i);
@@ -1735,11 +1736,20 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
 			break;
 		}
 
+		if (ah->state == ATH12K_HW_STATE_RESTARTING) {
+			for_each_ar(ah, ar, j) {
+				if (ar->ab == ab)
+					restarting++;
+			}
+		}
+
 		mutex_unlock(&ah->hw_mutex);
 		wiphy_unlock(ah->hw->wiphy);
 	}
 
 	complete(&ab->driver_recovery);
+
+	return restarting;
 }
 
 /*
@@ -1814,12 +1824,55 @@ static void ath12k_core_hw_group_reset_fail(struct ath12k_hw_group *ag)
 		if (!ab)
 			continue;
 
+		ab->reset_fw_back = false;
 		spin_lock_bh(&ab->base_lock);
 		ath12k_core_reset_fail(ab);
 		spin_unlock_bh(&ab->base_lock);
 	}
 }
 
+/*
+ * Whether each device of @ag in a reset has its firmware back, and none
+ * waits to have its hw restarted.
+ */
+static bool ath12k_core_hw_group_reset_fw_back(struct ath12k_hw_group *ag)
+{
+	struct ath12k_base *ab;
+	int i;
+
+	lockdep_assert_held(&ag->mutex);
+
+	for (i = 0; i < ag->num_devices; i++) {
+		ab = ag->ab[i];
+		if (ab && READ_ONCE(ab->is_reset) && !ab->reset_fw_back)
+			return false;
+	}
+
+	return true;
+}
+
+/* Marks the reset of @ab, if its firmware is back, before the hw restart */
+static void ath12k_core_reset_restart_hw(struct ath12k_base *ab)
+{
+	lockdep_assert_held(&ab->ag->mutex);
+
+	if (!ab->reset_fw_back)
+		return;
+
+	ab->reset_fw_back = false;
+
+	/* No radio reports back to end a reset that restarted none */
+	spin_lock_bh(&ab->base_lock);
+	if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags) ||
+	    !ab->reset_radios) {
+		ath12k_core_reset_done(ab, true);
+	} else {
+		/* the reset ends once mac80211 restarted the radios */
+		set_bit(ATH12K_FLAG_RESET_FW_READY, &ab->dev_flags);
+	}
+	spin_unlock_bh(&ab->base_lock);
+}
+
 static void ath12k_core_restart(struct work_struct *work)
 {
 	struct ath12k_base *ab = container_of(work, struct ath12k_base, restart_work);
@@ -1837,22 +1890,24 @@ static void ath12k_core_restart(struct work_struct *work)
 	}
 
 	if (ab->is_reset) {
-		spin_lock_bh(&ab->base_lock);
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
-			ath12k_core_reset_done(ab, true);
-		} else {
-			/* the reset ends once mac80211 restarted the radios */
-			set_bit(ATH12K_FLAG_RESET_FW_READY, &ab->dev_flags);
-		}
-		spin_unlock_bh(&ab->base_lock);
-
 		mutex_lock(&ag->mutex);
 
-		if (!ath12k_core_hw_group_start_ready(ag)) {
+		ab->reset_fw_back = true;
+		if (!ath12k_core_hw_group_start_ready(ag) ||
+		    !ath12k_core_hw_group_reset_fw_back(ag)) {
 			mutex_unlock(&ag->mutex);
 			goto exit_restart;
 		}
 
+		/*
+		 * The last device of the group to come back restarts the hw
+		 * of all, once, and marks the reset of each before that.
+		 */
+		for (i = 0; i < ag->num_devices; i++) {
+			if (ag->ab[i])
+				ath12k_core_reset_restart_hw(ag->ab[i]);
+		}
+
 		for (i = 0; i < ag->num_hw; i++) {
 			ah = ath12k_ag_to_ah(ag, i);
 
@@ -1962,6 +2017,13 @@ static void ath12k_core_reset(struct work_struct *work)
 	 */
 	flush_work(&ab->restart_work);
 
+	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset starting\n");
+
+	/*
+	 * Under ag->mutex: the restart work of another device of the group
+	 * may mark the reset of this one, or restart the hw.
+	 */
+	mutex_lock(&ag->mutex);
 	/*
 	 * A previous reset that has not ended by now failed. It is ended here,
 	 * which counts the failure and drops its reset_count.
@@ -1969,17 +2031,16 @@ static void ath12k_core_reset(struct work_struct *work)
 	spin_lock_bh(&ab->base_lock);
 	ath12k_core_reset_fail(ab);
 	spin_unlock_bh(&ab->base_lock);
+	ab->reset_fw_back = false;
+	ab->is_reset = true;
+	mutex_unlock(&ag->mutex);
 
 	ath12k_core_wait_restart_started(ag);
 
-	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset starting\n");
-
-	ab->is_reset = true;
-
 	ath12k_coredump_collect(ab);
 	ath12k_core_pre_reconfigure_recovery(ab);
 
-	ath12k_core_post_reconfigure_recovery(ab);
+	ab->reset_radios = ath12k_core_post_reconfigure_recovery(ab);
 	/*
 	 * Only now: post_reconfigure_recovery() took the wiphy lock of each
 	 * hw, so a hw still finishing the restart of a replaced reset has
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 47148a954e9bd..23840e4fbe9a5 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1097,6 +1097,10 @@ struct ath12k_base {
 	struct work_struct reset_work;
 	atomic_t reset_count;
 	atomic_t recovery_count;
+	/* radios of this device restarted by the current ath12k_core_reset() */
+	int reset_radios;
+	/* firmware back from a reset, hw not restarted yet; under ag->mutex */
+	bool reset_fw_back;
 	bool is_reset;
 	struct completion reset_complete;
 	/* continuous recovery fail count */
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 0f211128da8a0..ea8c939bdfe15 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13833,7 +13833,7 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios)
+			if (recovery_count == ab->reset_radios)
 				ath12k_core_reset_end(ab);
 		}
 
-- 
2.53.0


