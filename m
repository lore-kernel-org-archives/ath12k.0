Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EDE6606A32D
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 06:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JN8yivQ/;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=q2LVZqJ9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cOfZQo/krVJXcXklpnMvEpay9S3BQhvKBAh7mcK4xAQ=; b=JN8yivQ/IZCHqq
	ixKllJlTGTx/+qgGy2T/w0S8MMHbklEIOBYVHRlKjFsOobE/oGSD2xBXy3RmJrxNtYp+xEBZZVdq2
	O3athfQdxzZgDXiW3E7ZI/TEqPmSko6Q6Hi8dpKIU+KSIdSU8RCozYCG8/HtRHY3Qid7g+PFWLfDj
	B8PoSkUshpuk8c69OxJgq6X8ER5nKPs9EhavDdZ1cgCgSZBEHxLP6P2+jpAgRJ/ox7H43VLym9SDX
	fjje+0ywPA7SClODL1OFvaKjPGh8D1LP7QnIcMUvXDx4cgNLRtR5tq2M550Ov59pYKzffJG7ZQAMc
	1ZVvqncMMGATK5QtSzeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenWZ-00000004AHt-1T3I;
	Sat, 19 Dec 2026 06:02:32 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUZ-000000048Xe-0hwD
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:57 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2006376a12.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660025; x=1798264825; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cOfZQo/krVJXcXklpnMvEpay9S3BQhvKBAh7mcK4xAQ=;
        b=q2LVZqJ9nqmnTaYxsvd/dr0W9KbkWpyPmcZLzislzbEK5ADBiBy9ipZMU+P2g5gbPz
         KHDoSlHNsCVnh4wtlLJsHDAuq1rbnvZQLA8MxBrD5Q9Izb7sY+XqVtYp0Oipi6mRGXMQ
         Xaq0xfjmNqYgAnK2l5RFOjMhVASsHkiDIjPLiSY9TjbrCtZ8VY/vdnOgPegi51t/f7nb
         4iRVbKec/u6nDYykjNWLbBlptUtg0wpNhbddUzOdNda0lb5qTq92FdzUMARxZPa2eT0Y
         1P+CswPckV0d8La+MXcSoiyQlYTmYPwI4X8AeOpNCd3UbEKpQ9XEBmIJJ2OKbu8m/N6b
         FLnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660025; x=1798264825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cOfZQo/krVJXcXklpnMvEpay9S3BQhvKBAh7mcK4xAQ=;
        b=iZO7cQAGp5oAo/ia6Tcng6jwWVANGumIGl8MHK4gZk4GUuo/mc2/FlCoDvV3Tkmfge
         jHmfES9ZJJVx2ptFoAQZcWGDHJJhCN+O8qW9aqP0YiBnhnmkcwlL1HYRcYgrsrlzXWw8
         +PwNEEoX9HhaSr/BsI8uVbSaRUpmSYE0+alWZl6kYiekUbITbp2lCyUCJ/9eUsZRYAN/
         sgjoAAc2g4OiwSeUe67/XE9IR7+7/+9YUZyMVLAEm825ViPcH/mhTSNReDuufLjJao9d
         DLjRELaMsePgjlGrj/oayVGQ28jW0H0hIDo3j43XuvJ3/EZs58Uc6GCpvJ4tz0Za2obj
         scKA==
X-Forwarded-Encrypted: i=1; AL+hErHMz8lx3CiQVgONAfsm8tyccsOSV9DQeAS0Fv8FpgtI+dtp09pbfDTUtLywzZK7rRGGasThf0A=@lists.infradead.org
X-Gm-Message-State: AB4q+uGMx2a9efV3/PZMlOK6pWOZ0UIDLajQA5wP1MY8xuAsCT8/dHBK
	ihonuY3W+I6RoO54CS4g9BSQkQwc054XcIf3S4r9O0Kko6VA5pWqp12Ns8Wn5EoomQ==
X-Gm-Gg: AZFdTZdpraieodhaxMWJmc5Z3AdYvRZ58ogPV6nSZDtgEPl22p+lW34adsaNr/HfzNI
	SGjPCdEA1a9l1wLPB1a4IORONd99ltfwboIVHVE92VK04ugjBLoBSw96exR5IdHqpFCDnLk1QNQ
	b/I2CDH70xeqsXlAl33OiOfEotz3nE1hCV2A9B+EExcormrLx//wr2l34uEDX0BNKpo92tnEiJU
	qGw++aQm29Qpz8PRrWktCfZS/9mrYhAPMtv1GzKBjfqcuCB4NpL/Mz0lrTyC/NXlSP3iWQquYdp
	riLY35BTycZHfem/5j2qJYMQ5qvnQFe0zBC0Qsapwkp/PAYXrVjW0WROvALDva2obHVzb4FrBwG
	D5uguKo2P21aGtmH8yESd/KAbYgxKhvK1uQmH03ZLzLybVtDM67dNBMLMuolY7zO8XBrGMAUag5
	JOOGVQWPL9h5qEuS7Go62j7BpT07GKM7Uxj7y4fkBcG6jn+yIbq3YQkEQj700jl5SNAyDp/vT3q
	QzcGY0Uhk12Rx2E6WFbKoPsDUY73kW6DZThi2nO+9AOXzFeKCPGxG9n2cSgfVFoH+lB2tpk0JTg
	0ooSyovq6H5f+8M3+Vf8RExEd6ZaMd8vfKE1BCl1kZNEaVCOyaiFpcZSvf1goRo5b0EknUFj5OD
	In1ncahliSj3X7zHsmbIeLlDrxWZxshxsxkEOpn37aDs7PFgWy5IKbI8hsqLJMk22WhZd+MDGqa
	W4t3rKbcK4oye63k81h81OBndaW9HR2rBp3tgPF0qYamrAlFgcEZ/nd+gh8T78yqT+4C6pi3EAO
	AfY4iFXKYoJo0lPpky8zCFRX+wYMx9iR0ulE41sNr9L02t7MrYBZ+TSdSI1zn5z3HO2+1EvHRNO
	21C8G4IarZwk7NjNeNVB7c+Lv1ciuE8JvQ==
X-Received: by 2002:a17:907:3c86:b0:c52:5ee1:f2c with SMTP id a640c23a62f3a-c59914bd0demr147956566b.26.1797660025115;
        Fri, 18 Dec 2026 22:00:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:23 -0800 (PST)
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
Subject: [PATCH ath-next v2 12/15] wifi: ath12k: clear is_reset before a reset ends
Date: Sat, 19 Dec 2026 06:59:53 +0100
Message-ID: <20261219055956.3803827-13-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220027_410411_94576C68 
X-CRM114-Status: GOOD (  14.26  )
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

ath12k ends a reset, in ath12k_mac_op_reconfig_complete() or in
ath12k_core_restart() for a device that is not registered, by
decrementing reset_count and completing reset_complete, and only then
clears is_reset. A firmware crash reported in between queues a reset
that finds reset_count back at zero, does not wait, and sets is_reset;
the late store of the ending reset then clears it again. The new reset
runs with is_reset clear, and its ath12k_core_restart() does not
restart the hardware.

Move the two copies of the end of a reset into ath12k_core_reset_done(),
which clears is_reset and fail_cont_count first and orders those stores
before the decrement with smp_mb__before_atomic(). The
atomic_inc_return() in ath12k_core_reset() is fully ordered, so a reset
that sees the decremented count also sees is_reset cleared, and its own
store wins.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath12k/core.c | 33 ++++++++++++++++++++------
 drivers/net/wireless/ath/ath12k/core.h |  1 +
 drivers/net/wireless/ath/ath12k/mac.c  |  9 ++-----
 3 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 65cc8ba2342c5..c016fd6590c1a 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1742,6 +1742,30 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
 	complete(&ab->driver_recovery);
 }
 
+/**
+ * ath12k_core_reset_done() - end a reset started by ath12k_core_reset()
+ * @ab: device
+ *
+ * Called once every radio of @ab that the reset restarted has reported
+ * its mac80211 restart complete, or by the restart work when the device
+ * is not registered.
+ */
+void ath12k_core_reset_done(struct ath12k_base *ab)
+{
+	ab->is_reset = false;
+	atomic_set(&ab->fail_cont_count, 0);
+
+	/*
+	 * A reset that starts once reset_count is down sets is_reset; order
+	 * the stores above before it. Pairs with the atomic_inc_return() in
+	 * ath12k_core_reset().
+	 */
+	smp_mb__before_atomic();
+	atomic_dec(&ab->reset_count);
+	complete(&ab->reset_complete);
+	ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
+}
+
 static void ath12k_core_restart(struct work_struct *work)
 {
 	struct ath12k_base *ab = container_of(work, struct ath12k_base, restart_work);
@@ -1756,13 +1780,8 @@ static void ath12k_core_restart(struct work_struct *work)
 	}
 
 	if (ab->is_reset) {
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
-			atomic_dec(&ab->reset_count);
-			complete(&ab->reset_complete);
-			ab->is_reset = false;
-			atomic_set(&ab->fail_cont_count, 0);
-			ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
-		}
+		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags))
+			ath12k_core_reset_done(ab);
 
 		mutex_lock(&ag->mutex);
 
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..e0fcecfef9888 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1309,6 +1309,7 @@ int ath12k_core_fetch_regdb(struct ath12k_base *ab, struct ath12k_board_data *bd
 int ath12k_core_check_dt(struct ath12k_base *ath12k);
 int ath12k_core_check_smbios(struct ath12k_base *ab);
 void ath12k_core_halt(struct ath12k *ar);
+void ath12k_core_reset_done(struct ath12k_base *ab);
 int ath12k_core_resume_early(struct ath12k_base *ab);
 int ath12k_core_resume(struct ath12k_base *ab);
 int ath12k_core_suspend(struct ath12k_base *ab);
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..657d06e309c6d 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13815,13 +13815,8 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios) {
-				atomic_dec(&ab->reset_count);
-				complete(&ab->reset_complete);
-				ab->is_reset = false;
-				atomic_set(&ab->fail_cont_count, 0);
-				ath12k_dbg(ab, ATH12K_DBG_BOOT, "reset success\n");
-			}
+			if (recovery_count == ab->num_radios)
+				ath12k_core_reset_done(ab);
 		}
 
 		list_for_each_entry(arvif, &ar->arvifs, list) {
-- 
2.53.0


