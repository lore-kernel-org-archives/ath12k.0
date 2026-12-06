Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B99D060A2624
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 23:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HcTBiDAH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=QSheaQ3L;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=X5bQIgq9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HjEng4yF/I2occj1v3jWJSoLIIhHx7Zvi/45/xdYWC0=; b=HcTBiDAHhxiCPT
	b9Bihdz9ATLU/fs2Sm4uOZM9Tz60Oq0C0qgBoE0kEPwWbFhbBnl9QORE+IOyYttqC1+t8mMgVKXKd
	BXmJzDsl480Mv6HJRyIZR6JK9A0Qrnx4A00yWgiGzudD4uVmdjkjQatG9AYY39PRb0axsAacwUS6P
	h50Qq2S+iiuFgk0ZV+W2/21szcZLjFKvkJJETJ97nP/6/HecesiNRmjS0NfWx68d1SS8oI4tG9Liy
	V4FUTT7PcLjjm/uo8Df8+lEgmKtbtEaL+2uYCpRqlk+biWC/aCbUozy44/N+cb1+oQiX4qJnxeopk
	YRdlxc3PIXMEVv1f0GlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLI0-00000004CUE-0gSo;
	Sun, 06 Dec 2026 23:05:04 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHy-00000004CMh-1I7H
	for ath12k@bombadil.infradead.org;
	Sun, 06 Dec 2026 23:05:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=HjEng4yF/I2occj1v3jWJSoLIIhHx7Zvi/45/xdYWC0=; b=QSheaQ3LPYwpB8HjioR/xuss1g
	5Q1vQgM0/heRD0vI47/+/64V4uE8IpGr6QKDbEWie1WsNUnJg3ogccH/D0inogKEYmmlo6k6wDHNe
	tllUL2SFnTfHL0p/8jH+IeKZBiT4gTYu0CMu+Gtefy3z1ibNsP0oEmtEuXFgzje2VV/7S4auPZ6Tu
	ng7tN/cB+yqi5XP/aMH8XnkU7SLhm10OhyaCd2X2yf+pXfNYSdcAIfPqomh9iUCsoD3i+4Bh1TTwM
	co7/fU6kWEq+Y8cCm/yAtZ6NsWR7/x3ZOynBveY2XwEuVFvTf4j09FHQbO3NafC9bNmlk3wI10och
	6RqEECWQ==;
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHv-0000000FrhU-1kC6
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 23:05:01 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3801889a12.1
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598297; x=1797203097; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HjEng4yF/I2occj1v3jWJSoLIIhHx7Zvi/45/xdYWC0=;
        b=X5bQIgq9ub3Sub6hUPD+5iDQKnLaG/wmilgZNvTTxXFT3/In2+cvrZ6L8SnRqUF+Vx
         t5WqZCJQFxmTeCHWwdYWBeNC9moWVloUJjRXnfsTuwp5sz7A80XUJfsYtQmSWostClPN
         XMCAmqynwfJQW8Qe4PNXXH6v3CDJv2sH8wfc5f5XqDlgFxN/6xG3wjIorYuc0G+iMxMT
         4ct1F6DCISXI91KuTQZTR2NGN7iYEt+PfsVsjthbKjHEW+R1C9dAPjAEPnuz8Q7DzL/7
         Lkj/SBtr8hfNDTXCkLNCpJ/Si1+qaummGQwA1UzPi2RDGUg/jiHEU4vgekPz7e6wDIts
         BgHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598297; x=1797203097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HjEng4yF/I2occj1v3jWJSoLIIhHx7Zvi/45/xdYWC0=;
        b=XITWAnWI9yVK1QMgU18DVi5JQMHlLlNA3PHqiNVOsVnbvJjw2YBy/G9ZGqZr70xuaE
         n6zQBJyhH0wWF+JWYOOl1DUhS8GyaughrA3l9q7A3i30CVNi1wZc+8H6zULhBFIGhwub
         f89D+OsEeFpX4sAZZKn0zKp/Ys35A0gArjupfH10X2+Q2tjn8FhHrXBKzyRNESfqBHGp
         slMxRdCyOWDG/ehC1ylvHg/14Qefs+ebCwYx5BG6pq0kFH27Zt2rKFFFoTiPAPud77du
         Ip3N2Br2tU/GGkizCSFaTvJ+VXr/UnSOsJGUMZXpU4RM3wpgt4752ubfZmO52cmZlriJ
         4a0Q==
X-Forwarded-Encrypted: i=1; AL+hErEueF8bSc5V5wh3+qax/W50ArzOfjL1tupJWwq5CLTUJJzj4+v/D4cNiKUsdTUfaugVPhD2FcY=@lists.infradead.org
X-Gm-Message-State: AB4q+uFvZW/RMX7yTivPPkQGOant5zFRO/knCZJjDj8NmjRnty9Tmi2C
	bXcqF8A225lMQja3A+8PGYWGz1rNk2jAbclQD9hivsHqFK0SWlPp3x5Q3QYR9z45UA==
X-Gm-Gg: AZFdTZfsvOFYhZFK3xwLUFU3ZXRRYLDgFc7c/rqfK4OvK0O8lq6/fQbkDDorKidMCO0
	egrTQ49302zFyyh+IUUmdjAbVWGWA2zfmowMyFbcAgs+cDKVa9zvFPv5eTbZIqh43uBtQqApuQl
	Agg6Xukx/hP27N0SrQUpW/sB5cDJ3W7U7wlwjXs6y0TMAb5uOcsvdGT1Pq8R1/Ax4qQy8j4TP3q
	sXVv3T/yZLr+JHn/dTkV3/vXCXq1pRFwBTUUvvoDTu1gyhP/GV2xzNHIt2lqLnMdTx864E3bxc1
	eU7cGyr/O/QPDAKI161I1amTNQFMj/ANEsxD/bWdNsfFBXfdfJ9N0zjXjM7sQVy9LnETwLAGM0c
	7Gl7cP751hzRvvPLzcorMRskLM+FEidPuh/0AUlCc5OYlAnzzNBcapR/bzudPujvjVb1db7e84s
	2Vb4qX3n04HzOx7wY5p7UwnWZ9+sZUeXrth41Ox11ZqUHa3ELt1KtRqeDuiksY+Ol0VNXF4icvH
	7qKQKfQKYjxR/5fV8CTwaSwgDehT6rt24Sta43pLUEFFwnnEpgPENmIsm4oqoGqpr7enfPMrhe0
	O+YjlMDh9DYFc0joYiIdtL7uCKKpXPeuU6myyhTTz4aAf3C3D4+YP8cPrK7yNixg/6eOMjQVl/6
	ogjzfG+VtQeyBT0cjCIl9EEHHogZFnW8IhqBES/M8hBnIxq8TkUqd0Bhv7+OgWSbpYqMLbLsUCx
	v0NSqSHVaQw4w3NUb1p8huGzcVAoINbrM77u90CztuFi49MzEfFFdvxvyjPVCRxQtwQJpk3TA9G
	UiXjXrx/A9pd2vpGVu056lSnlt6Nhzur044bzBwi28zMPg834toIOVFBoJJL9ydWVzdWw70+LL7
	zbzOTWRfvG8octaewu+3u3KMVeLNH/Ixr0zbzP2Z4+c=
X-Received: by 2002:a05:6402:c743:b0:6bc:9f1e:9f38 with SMTP id 4fb4d7f45d1cf-6bcc1c0e469mr4478905a12.43.1796598297146;
        Sun, 06 Dec 2026 15:04:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:56 -0800 (PST)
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
Subject: [PATCH ath-next 11/13] wifi: ath12k: clear is_reset before a reset ends
Date: Mon,  7 Dec 2026 00:04:34 +0100
Message-ID: <20261206230436.620621-12-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_230459_495805_A3C0CBBA 
X-CRM114-Status: GOOD (  14.75  )
X-Spam-Score: -0.2 (/)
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
 drivers/net/wireless/ath/ath12k/core.c | 33 ++++++++++++++++++++------
 drivers/net/wireless/ath/ath12k/core.h |  1 +
 drivers/net/wireless/ath/ath12k/mac.c  |  9 ++-----
 3 files changed, 29 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 6e0bb1fecc09e..f29935b2253a1 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1679,6 +1679,30 @@ static void ath12k_core_post_reconfigure_recovery(struct ath12k_base *ab)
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
@@ -1693,13 +1717,8 @@ static void ath12k_core_restart(struct work_struct *work)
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
index 56b509841126f..f52f50edbeb2a 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1297,6 +1297,7 @@ int ath12k_core_fetch_regdb(struct ath12k_base *ab, struct ath12k_board_data *bd
 int ath12k_core_check_dt(struct ath12k_base *ath12k);
 int ath12k_core_check_smbios(struct ath12k_base *ab);
 void ath12k_core_halt(struct ath12k *ar);
+void ath12k_core_reset_done(struct ath12k_base *ab);
 int ath12k_core_resume_early(struct ath12k_base *ab);
 int ath12k_core_resume(struct ath12k_base *ab);
 int ath12k_core_suspend(struct ath12k_base *ab);
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 51ee44e72abf0..cbd9a770a335f 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13650,13 +13650,8 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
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


