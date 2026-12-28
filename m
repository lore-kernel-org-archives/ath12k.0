Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711FF60A381E
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nMf9kERQ;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GlSMshWU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5dUPR1Xs+4SjOVqsThiJUCo9VIrwxWFbcIgwIyZThGE=; b=nMf9kERQYvhB2W
	DS3aciubxXBAdvz6bqIInDeGMi3hy0/s/iMsxqw1y/ACOsQqRyjKGZjW3FVMAk18jqeX4t7/PhLHN
	UApBKgDP2zdfJf0Y4lHnxeKzvMGZDimhQmLYbFcGvEbaivmM6Cwvmur0j6bbThy30lu+YLHeljEea
	lKz+Z2EqGDRKyQAFajUlsNplLAuzXg3kRTl8525DHJtBT8omq3gh3iPd0OXuZAF0N4vac/N7aowVa
	amoMJ7FAfMLvPfB2F/KYmTI2Boubf6aqv3PakKms0f1nhDoQMKeZBj7UGr1A7dGtE/cETSzh94t50
	gmAU4100UQHg9gZuYLJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZk-00000002JSD-0PtO;
	Mon, 28 Dec 2026 13:15:44 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZg-00000002JKe-2HB3
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:41 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c59da68672dso834721566b.3
        for <ath12k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463738; x=1799068538; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dUPR1Xs+4SjOVqsThiJUCo9VIrwxWFbcIgwIyZThGE=;
        b=GlSMshWUIkS/IunuYg77Yqtco7mXsHT4wd/m7bnAaXhSo7rtSdDQiR1Epolrzwtr0d
         N1gdtMxFvves06ftN5jMmx8KrSopZ4l2etG+pBIHpuC0RMiFDtyLq3aw+AsJr/sQGcUt
         kNbQS1ZgTrDmidgisfxfVyGnHXrWoLUoeKdrmZQmkyDLnRzCrxPY64hMflp/fdqlsz5e
         ShFaO3fMhXD78zmejY4qo6nNAaT1HTBPT2FdOz1N2OBFKSOGcjipBBQKDUmDiPP/HMJN
         ffbmPSX1ALQmZ6Tf10obrVcSP89fWX35MtTYRBDQn0Wmj/Egji1qDoyrcSswQbHH9Hlo
         Emvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463738; x=1799068538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5dUPR1Xs+4SjOVqsThiJUCo9VIrwxWFbcIgwIyZThGE=;
        b=NBccurIONPgR8Wl4Z5dtk7YwVjMvYcBHrxgTUoG/Tb1mu/jj6zfMhZ6bxQ7y2eeFZS
         Ok4AdMhJ7fpLQPvwCzG7Da3bcvxyk36n4m8kM2VVIJ2gjYtQZMFDZ2+T6vyw/NzU/ICE
         50+ynvqcDvUjnF06si8TOdRJg93pSuvL4mxc7OCBZpF0/HzZqke8sznHWF/kHszwrako
         MjP5u9W71r8+j951DFjEGDUevK3SSo2wTx+J9sqEkyw50RErK0+NxRndgZKxjujZbyFl
         hq3XUhC4ne0/mMhcfYxV0+ISgqJODMVcRI2c26krcPfbjMUwR8Oksas8XIZRF7F6wQBM
         bGyQ==
X-Forwarded-Encrypted: i=1; AL+hErH1VgLeSl4ZfFLdNsnJ4Y1jet+dBNeJ8mVlEEVESGi7fVQq9c6ojjjHFT9i6LFljvdWiLAVYK8=@lists.infradead.org
X-Gm-Message-State: AB4q+uFTuZmrn4woRGrazgth2CVWGtAwWIZOq6Thfdy2Qi7MbWdFBpEq
	FLKSXeDGvf1npdEhcoHNHp0kfR0amyGCesYyZVi8NdhRPaTu4WgCpFGc5AsWPmE4yw==
X-Gm-Gg: AZFdTZcvoKRgWMivhnWmfpTv0OzibQpmxJE77+HqRQaBPwZAUIEuuolfbS5QGbqPqz1
	TgKl6yliQjy7kpigqr04pDVSa/i5YqUSRwNLXb98sBh8px3k8eYM6yEYeeTPkFbnwrWwMVIwlHp
	K27Irazoh28cXNpMdqLpdH5vRZdHIN4ExqOCfwsGQTG03n7+x3Uwh/hVLa2AE4Skys0KzNPSRqj
	CisBmblBZ6hwg2PZNRXDBeA/80sQ4aK/pFF0kNlVqSkJvzeSLCvCUYs74dNXieMxC2ZPMWiukWZ
	IRYs3Jy52sUSY13dBwxDoOilJq/LMO9jhKLJEztsZ8hzVN+J2VFV6uCOjBAd2fp2m9AR7XAJMvz
	xzbsmaqlsPKD7tsWN7EpJjJRZ9JaHq4ylDdamyCuN9BzLd4HrvTJe0JlpdO2Xv1aZmxABDUlPJI
	m5+U2neZxUDhocrjkLP5D/sea5fVwFWLL1n9a23J/zr9wTpw6Lnttyt23FNCGs+B385a8AbE5Tu
	B+Z7lXQSymSp6vKCL8flBW7YgKtjhJhcv/qgXTQ/LRzD8WLmIxEODymKUz6cworaqTfRK0Vao1G
	k5gq+9lGQ/Y/zRg/aJ82FONqJ8SHic8sUBdYcZyBIwxoHh7/eoQdCCINmi+HtJ7O5VqfxjsgSnx
	RbJtnsL7XgOSP+bUmGY9xK2589eFOiemFJhZAPLB2CNukOHHxz9ow+AD0tmEnOHpSkolf2qC3D0
	C4MaVTVI4LpiWdWIlTYn87sr60a6uQdtULxbcq+IjuQtwdoAzYwdyxAONhCFtVTB9vUj1MLfbQR
	mOOGuA3/T/WEE4lPiGbzwoljJAVIV6X5ebpWTq+oHmpCLlG2C2jqlsW5sKiy9UAh42pc7xcPHV/
	1q6rRxDQJQMYCY3cRnV+gCid3xgxClkNogTw/fqfFE0yWJ9paHdN9Qk7alMKBxQ=
X-Received: by 2002:a17:907:928b:b0:c55:5357:606e with SMTP id a640c23a62f3a-c59ea8264bdmr1195149266b.32.1798463738456;
        Mon, 28 Dec 2026 05:15:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:38 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 05/12] wifi: ath11k: keep the rate mask over a restart
Date: Mon, 28 Dec 2026 14:15:25 +0100
Message-ID: <f0ec66e50cdd6005d38a125b2fbca6b3658e469c.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051540_690951_D56C8585 
X-CRM114-Status: GOOD (  14.27  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

User space can restrict the TX rates of an interface ("iw dev <dev> set
bitrates ..."). mac80211 passes the mask on once, when it is set. After
a firmware restart it adds the interface again and does not repeat the
mask, and ath11k resets its own copy to all rates when the interface is
added. The restriction is gone, while mac80211 still holds the mask.

Keep the mask in the interface data and apply it again once the
interfaces and their stations are back.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h |  6 ++++++
 drivers/net/wireless/ath/ath11k/mac.c  | 13 ++++++++++++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..e6490635cad53 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -359,6 +359,12 @@ struct ath11k_reg_tpc_power_info {
 };
 
 struct ath11k_vif {
+	/* Set by user space and not repeated by mac80211 after a restart, must
+	 * be first.
+	 */
+	struct cfg80211_bitrate_mask user_bitrate_mask;
+	bool has_user_bitrate_mask;
+
 	u32 vdev_id;
 	enum wmi_vdev_type vdev_type;
 	enum wmi_vdev_subtype vdev_subtype;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 013647eb41cde..0dd59651880fc 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -7136,7 +7136,10 @@ static int ath11k_mac_op_add_interface(struct ieee80211_hw *hw,
 		goto err;
 	}
 
-	memset(arvif, 0, sizeof(*arvif));
+	if (ar->state == ATH11K_STATE_RESTARTED)
+		memset_after(arvif, 0, has_user_bitrate_mask);
+	else
+		memset(arvif, 0, sizeof(*arvif));
 
 	arvif->ar = ar;
 	arvif->vif = vif;
@@ -9263,6 +9266,9 @@ ath11k_mac_op_set_bitrate_mask(struct ieee80211_hw *hw,
 	if (ret) {
 		ath11k_warn(ar->ab, "failed to set rate params on vdev %i: %d\n",
 			    arvif->vdev_id, ret);
+	} else {
+		arvif->user_bitrate_mask = *mask;
+		arvif->has_user_bitrate_mask = true;
 	}
 
 	mutex_unlock(&ar->conf_mutex);
@@ -9282,6 +9288,11 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 	if (reconfig_type != IEEE80211_RECONFIG_TYPE_RESTART)
 		return;
 
+	list_for_each_entry(arvif, &ar->arvifs, list)
+		if (arvif->has_user_bitrate_mask)
+			ath11k_mac_op_set_bitrate_mask(hw, arvif->vif,
+						       &arvif->user_bitrate_mask);
+
 	mutex_lock(&ar->conf_mutex);
 
 	if (ar->state == ATH11K_STATE_RESTARTED) {
-- 
2.53.0


