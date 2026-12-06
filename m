Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B526860A263D
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 23:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=478cBbaG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=qyV2Qp2j;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=v7M6Giiz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tk4e4hwD3H0F2kNZ01iQ/W/CK9tehdGNvSz7HF9jfzY=; b=478cBbaGQMiXRY
	1TGZ/Or9WcNgkAk6p5jvSQRV2+y3V88TTeqstNeepNaWYexnn+gHYuyLf+/i0n2w0LJAx/Va+lmmO
	JWi4VAPan7okvN4tF/j6ULp2Kck6TTRYLHoLuZHwJDxMiZsDH2KDejf0FfDOB7ehQefKAKX9dKqkG
	QP+QtBuNUExbzxUk5WVx7gXJyi1u0WMuFSmvhxP4VSTrya1b7CzLfCOAGACDSr4+fFPi2XQ/GEmtd
	sfzcuImarvb1Eg50fhD2pVAkxKdHTQo6XYUI2LfbY6cZXMNmv2j+kFWqq3fRYzF3XNELqiQIdq+qK
	CoJGYyLQGKKeVdfyEqKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLI8-00000004Cm5-12XO;
	Sun, 06 Dec 2026 23:05:12 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLI5-00000004Cb1-04iR
	for ath12k@bombadil.infradead.org;
	Sun, 06 Dec 2026 23:05:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=tk4e4hwD3H0F2kNZ01iQ/W/CK9tehdGNvSz7HF9jfzY=; b=qyV2Qp2jzjue7EEcXLqfyTnged
	DX9SLz7pL7k2BOtPhb+pvKoqkzxt+aCmJb9ElMng3uWOHyEGOI4FBncmSBxtlmG1jfHxZnqLPydsi
	t8otLW0hKsgW5+2dvxrNlpWsLsRkmys+ZGUXGi/pQOmluNfSdi0mYII02qxLH3W1I8i0wd8kDbZIx
	iX5ehO20MPQYK1pNsc3pJv7950otTnutvhwzGlprSVBvF/F6I2k/HdP7PUSLxL5zFoqcM5EmmF6sW
	yOgAo9WqrNZKrsSEkGscUYLIAGHtla8/n2Naz/wxFMKFRquU9rqo0P9fA86okimy+tk88shVcbX/s
	L5LhDmew==;
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLI0-0000000Azau-21p4
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 23:05:07 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c5552e47aaaso65674966b.0
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 15:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598300; x=1797203100; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tk4e4hwD3H0F2kNZ01iQ/W/CK9tehdGNvSz7HF9jfzY=;
        b=v7M6Giiz5/7SLe4Kvbl0JWR/+MIeqeG8jnFkPQUSdm8vvdZOCh3o+DX7UfGlKdJcbX
         C4psXJjLp+8COQbZoVobGsGXZ9A+Rlqr171NHPecs3BwiTExIfJ4ETt2tovvgNLOx8CV
         j2NYXnEG6n4x2H4YWrZ1+9Hpjkawqn88/SzVoa3yMg69XuBucwcGjze5rJnAxezf0iEh
         91/LWGlsIwlQcnHWptYiR1T1e6UZiej+PAR0KhXGRZ71Mg7Oa0T8HwSO8E0hKzx55Pmd
         lfvHRGbaY4Wm9g3i1irboiwlu5bBcgcE1Q5oj8v3Nd86Yd0P7cmJotgGfb6SX80S7G0K
         lB5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598300; x=1797203100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tk4e4hwD3H0F2kNZ01iQ/W/CK9tehdGNvSz7HF9jfzY=;
        b=HKnzw+crKFvHVHRaQsmq2usBivb1cWxUG/2AQhraOwhSMq9Ol6+cjAHSM0czgYbIfS
         AlpoQBb+Y3lLpi4catPjFQWlKdt8qlMznMlYDWcemSifUouv4hnvdoGad8eq50W6OYrk
         ZqcBcVg7I3B1z2xb7E31SlhRebTd4erzgKMuM+liYxmzN0Cpd6+uqX1dguvM/HFCcNao
         e9YxdNUtvEuciJrk/XM+zy8zGj1WUrCq4zt1NtWjohvtOvLe2FNxD2bp7/7FSznpc4hl
         tdJMh1Crrlwzjtzx34ALy+r4wXEZ7cgFc5moZzhBftSZosM79morJR5DOsy96OE4dSt1
         nkNw==
X-Forwarded-Encrypted: i=1; AL+hErHsLbLnm34eGqNG3IQW4fSHVNLwPSppAtUbc9KSwVPYcveI46Sjuor28lnmtbWkKecG2B0WGtA=@lists.infradead.org
X-Gm-Message-State: APuU4Z9svvJPl1qZ7pgccy0E98qBtwntVG9odppx2KVAKPUhbN1zvm7q
	G/GzL/cVHxzvc7OJt/G9dYJ3ZTgR0xGKHUkoBOpzu7DUHdnKDSeeiZy9iZOpUfzbWQ==
X-Gm-Gg: AZFdTZf8AMzxgcNrDiWLah+xNeV89QctqPnaf7ch5pumVp1HKvl0/D9rYch/mQglPEB
	v6YFFgnWr4b/Q6alqogFEMJYWsIWDZyRKXjzsaZ/PvV6+rdOX/8Uf+x2LvjFNHCwuJb3qrY1wx3
	xkeFmB0rjm5BKk4+SrXz0fKwqrvfia7c6ff1KOMwcg3+4o+Say6B4ERFsEz+xs3uXOPnXjeeYey
	o65kwz3y+e55by3HgLZPgcXdc09VMRstwjvrAiiyj1fquFWHh9HtU8dhAccZdWlpGF4ZIM4Bcu2
	7ZR7eWU3ZTv3bKf62JEps1d/C64dTxMYv5jz9VejPj6wbIxvl0WeQiEjwYBrGehdUg071DljYPv
	BwT7yPGRxbGhhmgI0IRFFqckkzY7rdKNcQBpYrwiIjvEn5XXQhsCuXUO8DSm/MBJAVS0weQp5Kf
	5yl4ItGkR/CUgYD5LeBwTsf6dTNhyNg4mbKIuLptCa3VJL/WQ6QtTw7EwR95J5PxLXWmzYU7vSP
	tmsxebWss8VZS4jKvHMIAJrHGEyCKGObESI0zFxdVZnjPoSdD+VZfeBJEu5wzTO62ii+E3idz3O
	C8IzUOwex9DMuyUeu+89vqERzppZGotQKgrzikbnmMRA2dMeC5DeHvQ72lMpAkIduK4o1nHoueM
	MxTaEd4tJcnBIVEs2nk2o5YFLy2QJMuSZaVxvq410TSCriuosgi7ImOLylWdA49mQ2rGn0+QUhz
	OQXFXzt1IctQeoa/cePZfJt7CCU3PvXvOWq4/Ewqn9bYMGtVlnt2uMxSoxi3+LxcCBCWYLxQTZH
	WqQ8S3SWAzw520qbre6TSYS/9Un81ExNB5yMxh+Plvq+whBOfGHnpF4TsOlXHZDMN9Mn6rPxtmA
	kgdY78oTySYq/EPOFg8my/LSirZ5xFuheAVGMb9Dc1L7k1FAXNYZlrHd4Q6KDVI+
X-Received: by 2002:a17:907:3e1a:b0:c43:ae92:9ad with SMTP id a640c23a62f3a-c52621ca5ccmr477228166b.17.1796598300496;
        Sun, 06 Dec 2026 15:05:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:59 -0800 (PST)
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
Subject: [PATCH ath-next 13/13] wifi: ath12k: end a reset when the radios it restarted are back
Date: Mon,  7 Dec 2026 00:04:36 +0100
Message-ID: <20261206230436.620621-14-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_230504_545180_AB70726F 
X-CRM114-Status: GOOD (  16.70  )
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

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.c | 22 +++++++++++++++++-----
 drivers/net/wireless/ath/ath12k/core.h |  2 ++
 drivers/net/wireless/ath/ath12k/mac.c  |  2 +-
 3 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 0a7abd8d97cc9..81abf6dadb135 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1627,12 +1627,13 @@ static void ath12k_update_11d(struct work_struct *work)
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
@@ -1672,11 +1673,20 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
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
 
 /**
@@ -1685,7 +1695,7 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
  *
  * Called once every radio of @ab that the reset restarted has reported
  * its mac80211 restart complete, or by the restart work when the device
- * is not registered.
+ * is not registered or the reset restarted none.
  */
 void ath12k_core_reset_done(struct ath12k_base *ab)
 {
@@ -1717,7 +1727,9 @@ static void ath12k_core_restart(struct work_struct *work)
 	}
 
 	if (ab->is_reset) {
-		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags)) {
+		/* No radio reports back to end a reset that restarted none */
+		if (!test_bit(ATH12K_FLAG_REGISTERED, &ab->dev_flags) ||
+		    !ab->reset_radios) {
 			ath12k_core_reset_done(ab);
 		} else {
 			/* the reset ends once mac80211 has restarted the radios */
@@ -1818,7 +1830,7 @@ static void ath12k_core_reset(struct work_struct *work)
 	ath12k_coredump_collect(ab);
 	ath12k_core_pre_reconfigure_recovery(ab);
 
-	ath12k_core_post_reconfigure_recovery(ab);
+	ab->reset_radios = ath12k_core_post_reconfigure_recovery(ab);
 	/*
 	 * Only now: post_reconfigure_recovery() took the wiphy lock of each
 	 * hw, so a hw still finishing the restart of a replaced reset has
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 5a996636f4d9f..a121a6a55d30d 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1075,6 +1075,8 @@ struct ath12k_base {
 	struct work_struct reset_work;
 	atomic_t reset_count;
 	atomic_t recovery_count;
+	/* radios of this device restarted by the current ath12k_core_reset() */
+	int reset_radios;
 	bool is_reset;
 	struct completion reset_complete;
 	/* continuous recovery fail count */
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index e804f60187af8..e296cbdbc9935 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13662,7 +13662,7 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			/* When there are multiple radios in an SOC,
 			 * the recovery has to be done for each radio
 			 */
-			if (recovery_count == ab->num_radios &&
+			if (recovery_count == ab->reset_radios &&
 			    test_and_clear_bit(ATH12K_FLAG_RESET_FW_READY,
 					       &ab->dev_flags))
 				ath12k_core_reset_done(ab);
-- 
2.53.0


