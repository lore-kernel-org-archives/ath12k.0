Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A92606A33F
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 06:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Fvlf0G3;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OpWKAsQI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a3/9reCVCHl/puzbIdXraMQOC0RTlKS8GRAm9+NEi/s=; b=2Fvlf0G3ApMUwy
	4o4FAQYzdotFSpVO1KEnX1upLyoACDFqCxMU66/yo2JBdCwb7jjxdtHDH0thVVglHJgF6MTwY37qr
	bBMiQueK3X63unz2JKoG+Q+LPF6uzmwKVLsU5cfy61V9nvfgpD26UKPOJolzeIYOEO6TWomWD/GBg
	IoADKz70oN7yHd/eh1AdUN6vUXkotl8al2YiLW+gtkdgOrQ0P9kZgQMAgkuonEYoa492w4OHxIhRl
	gLHwLgP3y0hZCKFcDpMjiP1cg9ZrCrT8EozsgP+PIPb6Fs7LypPLwD20aVMhg5N5LfJk8u2QV6Ztf
	nhigBfOLwUmxQti9huEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUS-000000048Qb-3tEZ;
	Sat, 19 Dec 2026 06:00:20 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUC-000000048DM-2Xak
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:07 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c599178442fso114325466b.2
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 22:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660003; x=1798264803; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a3/9reCVCHl/puzbIdXraMQOC0RTlKS8GRAm9+NEi/s=;
        b=OpWKAsQI2myKZ52p567ul1AaqhKqzS4JbUcvXw/wW4Az0qXEtqbHdUKtVpigdBxLq3
         W3HhEr3XLyxSNf1HA3s5BP7UUfOoZwsmR5PhyjIsAFUeTo/OuGTDvKOmZ+7PoK9Q/vlP
         gAdu/CY2iXS6rPbricd44re1OhbM5py0AE072RchcCKcQSM3gxCz3rX51qK13ZsWlkxi
         KC16BcSzhkclkjHjIjgx+XLwKeGOD66KafDsj/AoMQIcMO00bRUyVImxYEJjp1GjY60c
         r/ASRspOhu6fBPv2hs10baNi290DxVLR0/7ERrPIL/xCe67D8V6Aq9ARO0NbbBDh1hP1
         OjlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660003; x=1798264803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a3/9reCVCHl/puzbIdXraMQOC0RTlKS8GRAm9+NEi/s=;
        b=U8HnZJgEGLfoet4ZeGQN7RsU2Fs6sIhdOLr/StwPiLToHuMkx+57a3VMBTkyOKhdTb
         2lcilNhp3G/Z5fIJzFodaXYoTNzh0QrFoZDbEFlheC4WRnRZOTgZw1DSd0pZ368TRqh6
         yh/RAsPIH2Z3K2mm8gyU3g/gUoRjET16qxqJYFt4mmy54EOy4pDnNC0YRclpEYyD+otC
         xURMVR3IwzaGHGepz+sZ2RC5tkibdBYHNCbajbL4/PK2ptjDhHdfoLRql5r5jhfCzK6X
         tQsXTRBAZaQuCMNNWZDH8GTuJWwAqUgne6BogN5AneTwzNpkmCxyy1zWleDEtE7Q3TIL
         F47g==
X-Forwarded-Encrypted: i=1; AL+hErG+zFc8DnS6hEyJ7oFxwuY+thRDQd0EDjC8tKlrfA8jW9mhgmAVhZggpLNGgKUZNdOKDaKSLm0=@lists.infradead.org
X-Gm-Message-State: AB4q+uEqQNlLm7I9/0oOoHtkZqYP6fGBH4E+2xbeNen2+/LaG8g9pq7t
	e86ORwKg457hVfmWZwlX0kUiPWQMF8z+O76LKH+q0eMkfGF+/EOVBboFYGrtIDjKwg==
X-Gm-Gg: AZFdTZcVJXWea+YD0K5jwjDl8K56nN4DE8MaDPU17jZEirGHEn8UGv3N9zT1SWfNvYo
	pHcXKuAthi+LvuMqEFS7CYiIP2KJr7ma/Fa/obaFe6o05GC5dtwhIpTiDaNZscaMADX/B846J7H
	8XOAng6hyNV24jTmCkpvkhmXQruPDxiiFC9eiU5qaPlSxqY/bZIwnKiyrXB32KpwO1qs3A/xbFz
	Wr+9TTgLS3iYZkYLE2Aew/0ufn7H3r5asetIj4WUSwkSkIQi+WU+AOBNaE5uLmf1+HZRSEZEu83
	WNqyYDCpZoSGEiyngtI7v5xerqJV4U/icaKNZzA/tckDIm58KZcc6HmUze5MRnYAss5Tv57XXn5
	d63Sa8mJkzkS1advqGEwutqqjLPxepCe+oYVOb47L24AniMfkP9r+CYNzL+0fErYUAddrY1UBMf
	u8cvw12+HAFI8sdn3029JFs3uBj11jk/GTJujxR8xefSvpvR/LwLzmOUc6c5QW6JgCZluQf7RTi
	hlR5qYGGwJoDW75whdzQr3h+nVVvbv/ivT5+I7Bvp2AQciF4daJliaiTYAjqJDGJOJIyxEya2qm
	qmS98yxcSMww6EtHlsFLozxs+fvgI0jc1i89CjdSoOAxnJ9pn7HxFXuPuhgtGQSzotX3tFz6sdK
	8gI5egWWnPD8Ov2wanHb+GCrFjdvmE83dBIqm5ItJcFMsmSoS0Bop0DA0ZNAg/GYrU5Kmlyiitb
	X0cVz/kGKmbjAV0Nue+CO82xsE96TS0ajY8aCVI14Lzv5A4AR5pec0SvaV+GpH+LLk2LCr0oVql
	XjjRKWWarIObO8wKKbrbpZDAVvJFe2YvA45s3bpGhlJ2jSLd2sFNjF/WJjYakXKdO9NqxzhOuit
	1B07B5JYsvJcS4Rxp2FCSwR3qZYkv6JPcw==
X-Received: by 2002:a17:906:9fc8:b0:c55:45b4:e7b4 with SMTP id a640c23a62f3a-c599c739937mr32377466b.48.1797660002042;
        Fri, 18 Dec 2026 22:00:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.21.59.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:00 -0800 (PST)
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
Subject: [PATCH ath-next v2 02/15] wifi: ath11k: disable the wake CE interrupt for a firmware recovery
Date: Sat, 19 Dec 2026 06:59:43 +0100
Message-ID: <20261219055956.3803827-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220004_697910_CE1EC572 
X-CRM114-Status: GOOD (  13.33  )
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

ath11k_pci_disable_ce_irqs_except_wake_irq() leaves the interrupt of CE
ATH11K_PCI_CE_WAKE_IRQ enabled so that the firmware can wake a WoW
suspended host. WCN6750 uses it as its ce_irq_disable hif op, so
ath11k_core_reconfigure_on_crash() also leaves that interrupt enabled
when it tears down the CE pipes for a firmware recovery. The recovery
then starts the hif again, and ath11k_pcic_start() enables the interrupt
of every CE, which for the wake CE is an enable_irq() at depth 0:
"Unbalanced enable for IRQ" with a WARN on each recovery. Meanwhile the
wake CE interrupt stays enabled and its tasklet is not killed while
ath11k_ce_cleanup_pipes() and ath11k_hal_srng_clear() tear down the
rings its handler services.

Keeping the wake CE armed is what a WoW suspend needs, not what the
device needs on every CE disable. Give the WoW suspend and resume their
own hif ops, which fall back to ce_irq_enable/disable, and use the
except-wake functions only there for WCN6750. Its ce_irq_enable/disable
become ath11k_pcic_ce_irqs_enable() and
ath11k_pcic_ce_irq_disable_sync(), as for PCI devices, so the disable of
a recovery covers every CE and pairs with the enable in
ath11k_pcic_start().

Fixes: d455e805de70 ("wifi: ath11k: rearrange IRQ enable/disable in reset path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: WoW suspend and resume use hif ops of their own instead of reading
    ATH11K_FLAG_CRASH_FLUSH, which is set asynchronously; Fixes now
    d455e805de70, which added the CE IRQ disable of a recovery (Sashiko).

 drivers/net/wireless/ath/ath11k/ahb.c |  6 ++++--
 drivers/net/wireless/ath/ath11k/hif.h | 19 +++++++++++++++++++
 drivers/net/wireless/ath/ath11k/wow.c |  4 ++--
 3 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 27d01411b6e9c..39505072072c4 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -828,8 +828,10 @@ static const struct ath11k_hif_ops ath11k_ahb_hif_ops_wcn6750 = {
 	.power_up = ath11k_ahb_power_up,
 	.suspend = ath11k_ahb_hif_suspend,
 	.resume = ath11k_ahb_hif_resume,
-	.ce_irq_enable = ath11k_pci_enable_ce_irqs_except_wake_irq,
-	.ce_irq_disable = ath11k_pci_disable_ce_irqs_except_wake_irq,
+	.ce_irq_enable = ath11k_pcic_ce_irqs_enable,
+	.ce_irq_disable = ath11k_pcic_ce_irq_disable_sync,
+	.wow_ce_irq_enable = ath11k_pci_enable_ce_irqs_except_wake_irq,
+	.wow_ce_irq_disable = ath11k_pci_disable_ce_irqs_except_wake_irq,
 };
 
 static int ath11k_core_get_rproc(struct ath11k_base *ab)
diff --git a/drivers/net/wireless/ath/ath11k/hif.h b/drivers/net/wireless/ath/ath11k/hif.h
index 017fed1b4bd15..77e6193bf1996 100644
--- a/drivers/net/wireless/ath/ath11k/hif.h
+++ b/drivers/net/wireless/ath/ath11k/hif.h
@@ -30,6 +30,8 @@ struct ath11k_hif_ops {
 				u32 *msi_addr_hi);
 	void (*ce_irq_enable)(struct ath11k_base *ab);
 	void (*ce_irq_disable)(struct ath11k_base *ab);
+	void (*wow_ce_irq_enable)(struct ath11k_base *ab);
+	void (*wow_ce_irq_disable)(struct ath11k_base *ab);
 	void (*get_ce_msi_idx)(struct ath11k_base *ab, u32 ce_id, u32 *msi_idx);
 	void (*coredump_download)(struct ath11k_base *ab);
 };
@@ -46,6 +48,23 @@ static inline void ath11k_hif_ce_irq_disable(struct ath11k_base *ab)
 		ab->hif.ops->ce_irq_disable(ab);
 }
 
+/* A WoW suspend keeps the CE that wakes the host armed on a bus that has one */
+static inline void ath11k_hif_wow_ce_irq_enable(struct ath11k_base *ab)
+{
+	if (ab->hif.ops->wow_ce_irq_enable)
+		ab->hif.ops->wow_ce_irq_enable(ab);
+	else
+		ath11k_hif_ce_irq_enable(ab);
+}
+
+static inline void ath11k_hif_wow_ce_irq_disable(struct ath11k_base *ab)
+{
+	if (ab->hif.ops->wow_ce_irq_disable)
+		ab->hif.ops->wow_ce_irq_disable(ab);
+	else
+		ath11k_hif_ce_irq_disable(ab);
+}
+
 static inline int ath11k_hif_start(struct ath11k_base *ab)
 {
 	return ab->hif.ops->start(ab);
diff --git a/drivers/net/wireless/ath/ath11k/wow.c b/drivers/net/wireless/ath/ath11k/wow.c
index d6c2725903cc3..04e7a1961fb8a 100644
--- a/drivers/net/wireless/ath/ath11k/wow.c
+++ b/drivers/net/wireless/ath/ath11k/wow.c
@@ -747,7 +747,7 @@ int ath11k_wow_op_suspend(struct ieee80211_hw *hw,
 	ath11k_dp_stop_shadow_timers(ar->ab);
 
 	ath11k_hif_irq_disable(ar->ab);
-	ath11k_hif_ce_irq_disable(ar->ab);
+	ath11k_hif_wow_ce_irq_disable(ar->ab);
 
 	ret = ath11k_hif_suspend(ar->ab);
 	if (ret) {
@@ -790,7 +790,7 @@ int ath11k_wow_op_resume(struct ieee80211_hw *hw)
 		goto exit;
 	}
 
-	ath11k_hif_ce_irq_enable(ar->ab);
+	ath11k_hif_wow_ce_irq_enable(ar->ab);
 	ath11k_hif_irq_enable(ar->ab);
 
 	ret = ath11k_dp_rx_pktlog_start(ar->ab);
-- 
2.53.0


