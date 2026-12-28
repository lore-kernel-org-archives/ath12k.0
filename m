Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94EE60A5BCE
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bx0e0IZh;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pa7c86Q7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A3+k5Woyh5JfWi5qmNqqct+cWhP4q4m8DgNyfYxWAOQ=; b=Bx0e0IZhbSCkBd
	jgccHEV6qeyiSGv0bbeu9w5cZiCDEkPGRPLdY/rSycUSWsjX4gTSA9hxNxtpOUUyhLBPKAmcklmqK
	disicIegphWT/hPYBerkUGHnrYHtin9iA0BzjhNYvj2+75Dg16PDCySsrZjiEoK/06ZTy7Y+Tm/8F
	1CwM7K9X+vdlQDuUi6/zZn1WbRfk0SK1PPHctjlJjy6Y/1TRsJRJKh8VwFsiZbKZ640anBa05eJAn
	uKYY6Nf/wg+eCQAbNvtaxu+IorVFKRoDB3Dk9sxTChH3SCGy1/iuejRfVkMyxoUobaSOGKAOFL0ZV
	m2COYJJM+G0osH4ryGnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZm-00000002JYI-2RLM;
	Mon, 28 Dec 2026 13:15:46 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZh-00000002JKz-1GJ8
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:42 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c59f95a796eso615970466b.1
        for <ath12k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463739; x=1799068539; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3+k5Woyh5JfWi5qmNqqct+cWhP4q4m8DgNyfYxWAOQ=;
        b=pa7c86Q7sHs6r/p+Zk9BwLDhh+u8BuZ9TAqhhL8j2a4ntFNR1pLZjWOxs7IY0+sM1E
         Z7GFj+bb1A5a+zpGtaHxL7lIrDE5JAa/KZ5iKKggNVvzULiDsyzFb5ZnUPIpr1SOipCx
         7OOYHkyhCYNyRVdqz1QO1Pmt9zLTyFOry/YJGwAbVttk8vsboXKkPOTALAm2K/JORq15
         zZ1peJHZEqpxGh7VwWpqSIWm8dnNDhk775nekXiRVNjAnjC0jiXegRqK3tZ94R7hHvh5
         7A+NhNvyIBOXU7/u6iRq+6Fgd1bUweFb6jvpJniMvvQ9jsi59xil3TiQvYemHSavtsbK
         ouwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463739; x=1799068539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3+k5Woyh5JfWi5qmNqqct+cWhP4q4m8DgNyfYxWAOQ=;
        b=zO02VGuU6bQO7Yux1ECEZ2JZqrtGBhGonOsObyVLaSf4+FlwtqgFmn30m/UtiTPNxe
         KMr9ax/YSIAd/Jlf/UYPqvg7u01Qg4Q2CdIwxuXBQjQ3cR4Joz355vSmkKUlHq1zTkkA
         G20jprKdg4UaPJTPnCWhSHuGGxwOMLnEylcAdVUMpBl+mUGraNbsRI6+nqahofooDb0+
         dgxWoc+3GEp+yPv17qlFtijAPbSOI3yjL3ZJcr7E8WyMBS7K5nFLTIC6/IvAzSixXU0N
         M1je9Yje/9zCkvpReKyjx9hZfz4NuFq5adredGBK4Nnqh7qG4XCmgS3H6RRhlSzipMat
         BEBw==
X-Forwarded-Encrypted: i=1; AL+hErEhrjv2dHBGR8XpmeA0N2qk/Pyw0XkTyPJzHC+0+4e06tTs2GX0rI+3SKf1BB0zVNIeTPF8Csk=@lists.infradead.org
X-Gm-Message-State: AB4q+uHRdF0jet8BtapAk/bv1p/FDAaa7tTPjISjqTjt+bSKgd9MFIs6
	LTL5BERZJG7sDpjTT5YOwpzDYMKO0tBcZC0Cf5AG4FqkQEXix9wIA6763Ol7RvqlHA==
X-Gm-Gg: AZFdTZfKiqZMkAGixWCBGP7qxv10j0Fzg/GRI0QlemVp7ikE3c7e1YE8SNGEXqYlN/U
	kt+X4Ptk4DhZdhEjwOCavh294Imhe1S4y+cghD1//ZsTew+4wFv8WNOQPC1aG8X+tvlCdG+8UZH
	t2Q4sb88GPXurTluFCJtYrs2mhSyRflo+O+tV8OmJB7aHnhuja9SSSm5VUC0S1M48yx5dinpd+u
	+P9cE+/9GsNXJ+9QFG4oDNZJM68/imB+yzOlOfk2Oyq5OxIRssCxBfpXwUetDV2OJr4eIYWrLGU
	MiFbl8RUNOtEDi4VacSFyyvzpgsxJrxnwA6oGPH6DpO9BzEvR+YOvy29wsAzs40dy3WKJPO7pSc
	FPmaIkEJ/G22kK21C8DwMCmSEB+BWTz6MOfCRlZRrC9kg6Fh63j/JYxHSBKPVsdovVxUeVlRUss
	SP5K1me2jDAb+SibQzounoiUxmguqzRAW24LCF0Q6jhMASScb4RIQoOF0KouwQAXq7L4bujbrwf
	QyKT3USxqUAXgu10LxYKqQOgtB7xNyTZI3I0IA/gDUwWEbU8UJZxOQrw8nsc/+j2SFo7MzJ1DIc
	4zbS0RinKvG7V7z2UpsSA0yeOjrx3pKtzd/RJ/UXjxSVzOYofzoDPfKd6sjFrGBeqPepUqQySYv
	ovQfK1GXxLnGM24glDuSMXX3JtVxj24jc9l4WBGpcoJW7o7/IrB30qQk1/mwE07Rujzxn0beBXc
	LhJk0OmQq0OZRkejtfRb99wRRuTkrCEpQ7F3h6L/qY4jw+I39YkyXAPSx3V96IJoZt/kdEEvQ/0
	BeqCFKI9idXVa6XkL9CPE2qUPQmdnnnWXQEdekUAiM0LJKtsoRO6M6N8ufifd6+14SyjWcWc2CE
	RHM0hHYLvubzZ2/UsnQoHElW2JKUICixdtHWDz4fgasIBZt0gQHe2QWfxwUWi/U=
X-Received: by 2002:a17:907:db15:b0:c52:732e:b36d with SMTP id a640c23a62f3a-c59ea94561amr1191046766b.41.1798463739300;
        Mon, 28 Dec 2026 05:15:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.38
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
Subject: [PATCH ath-next 06/12] wifi: ath12k: keep the rate mask over a restart
Date: Mon, 28 Dec 2026 14:15:26 +0100
Message-ID: <c3ce4ce4fd0ec81761172135c45b337735831741.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051541_414654_5BF5F3A2 
X-CRM114-Status: GOOD (  14.14  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

User space can restrict the TX rates of an interface ("iw dev <dev> set
bitrates ..."). mac80211 passes the mask on once, when it is set. After
a firmware restart it adds the interface again and does not repeat the
mask, and ath12k resets its own copy to all rates when the interface is
added. The restriction is gone, while mac80211 still holds the mask.

Keep the mask in the interface data and apply it again once the
interfaces and their stations are back.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.h |  7 +++++++
 drivers/net/wireless/ath/ath12k/mac.c  | 13 ++++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..cdb464b91dc86 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -367,6 +367,13 @@ struct ath12k_link_vif {
 };
 
 struct ath12k_vif {
+	/*
+	 * Set by user space and not repeated by mac80211 after a restart, must
+	 * be first.
+	 */
+	struct cfg80211_bitrate_mask user_bitrate_mask;
+	bool has_user_bitrate_mask;
+
 	struct ath12k_dp_vif dp_vif;
 
 	enum wmi_vdev_type vdev_type;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index e74f8437e36a7..5f5b77f07d997 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -11098,7 +11098,10 @@ int ath12k_mac_op_add_interface(struct ieee80211_hw *hw,
 
 	lockdep_assert_wiphy(hw->wiphy);
 
-	memset(ahvif, 0, sizeof(*ahvif));
+	if (ah->state == ATH12K_HW_STATE_RESTARTED)
+		memset_after(ahvif, 0, has_user_bitrate_mask);
+	else
+		memset(ahvif, 0, sizeof(*ahvif));
 
 	ahvif->ah = ah;
 	ahvif->vif = vif;
@@ -13767,6 +13770,9 @@ ath12k_mac_op_set_bitrate_mask(struct ieee80211_hw *hw,
 	if (ret) {
 		ath12k_warn(ar->ab, "failed to set rate params on vdev %i: %d\n",
 			    arvif->vdev_id, ret);
+	} else {
+		ahvif->user_bitrate_mask = *mask;
+		ahvif->has_user_bitrate_mask = true;
 	}
 
 out:
@@ -13833,6 +13839,11 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 
 		list_for_each_entry(arvif, &ar->arvifs, list) {
 			ahvif = arvif->ahvif;
+
+			if (arvif == &ahvif->deflink && ahvif->has_user_bitrate_mask)
+				ath12k_mac_op_set_bitrate_mask(hw, ahvif->vif,
+							       &ahvif->user_bitrate_mask);
+
 			ath12k_dbg(ab, ATH12K_DBG_BOOT,
 				   "reconfig cipher %d up %d vdev type %d\n",
 				   ahvif->dp_vif.key_cipher,
-- 
2.53.0


