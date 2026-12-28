Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439B660A2620
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y44Z1Zuf;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=c/M1T7zQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XL6q1+Of+hXTwvaWXgvA8H1vkE23ZSZpwA+mLnZxwbU=; b=y44Z1ZufHPxFrN
	HHnzcr/SLqLiyDSggPT1i6dwFB0RuJnmqnpVFgEwL03uc94IcDyr3htdIos5JQ+lJXKqdfxbfOLNc
	Xcshbhk9RH98seHnIP28QTn2H4+RoxAusZ6Qg2/4yU4yYQ6Y76YUoVOdef7Lt+R4NHXNY/LChdrdW
	/RWzbsPknb7gTme0c8mCMNnS3CT0DX//l4gw+rOAphdQV1pxpZ5lEFmNaRWcrcmOz8R/W4Jx4bYJz
	x4kjeRPgWKq6rUGGMuNLAXuwJQcuXMq5aLGU9f/embgL9wxfJZfb/dxw0z6V6dkygmazbPjnrj9lR
	7KUm7VJsfwUTjIIz5AHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZu-00000002Jse-2MWt;
	Mon, 28 Dec 2026 13:15:54 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZm-00000002JUf-1hbG
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:48 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6d353b3a710so5905742a12.1
        for <ath12k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463744; x=1799068544; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XL6q1+Of+hXTwvaWXgvA8H1vkE23ZSZpwA+mLnZxwbU=;
        b=c/M1T7zQ4RfO4BsHxP6oW2FIqxZauU2r6RFn+PDlK8WEPBt822WrvIWTEdbXmP/77d
         x5a20mR5n+Ysl9/KlVghPbvWrOxL0pTZ+vlM9jujcn2OTdkVmzkZvkcz5ahJAXHsBbwn
         ZkDK3WLGnIM4ULdB8E9h7U2V6pZKRk7TCeByL+fhem+facHjWBHTbHtUun5H7mhMM/a4
         4cgw260aoHZNxCDeRjX/NIhxgrrvzlEH73GviyTd2dwekGsHgxYST3TXhDLnUskn1tNL
         6ntkBBZKe1wE9/om66FbSBPWpRCaieXba/bS3bKpZ3E/V4xj/mHdnULkLJepGUfyrVav
         5iJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463744; x=1799068544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XL6q1+Of+hXTwvaWXgvA8H1vkE23ZSZpwA+mLnZxwbU=;
        b=wacPOSZU/JVHOZSCtPtgKBjPSA5izetIKcRB8s891IcePJQly4/L3UxvaUiH0dyKJY
         m6sxDGrP7btpWjbgXD34SiJ7wOnFVaHVYRYSEUjs+lt2T+SNsmuPH2oBZKBrqB7PfK/y
         xD/RNTXPeeJ02tTbkFo0EPsA5r3snymbjyEJrQo1SzgwutGB1DSGzwUvuMgGbgxG5huX
         GvYARVYq5K8bS01CNz05LZu6LUorUe9PQ4VNELDCezDltBo/yE33Gn9De1Gg3dFluF5G
         xFu0aQ6i7JwlFJf6jCmWwvWInivUXRVgJ7zzY/UwuofI7MZjG5MZgim9odh8fq/HAhNS
         y4hQ==
X-Forwarded-Encrypted: i=1; AL+hErHoW8D1SsFRdgbzQn/2YvCk1VB7HqZObWHubOWp0gq0SATl4YQ5aBYUSpE35DmvwOPWCmmyFoQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uFZlL0GnTbJOoQJN3zo1d47WutSayRsbsv1rfXKwFyMD19xkY7j
	HPg2/pTcL6tT18BS90BlD2GW1Go0tuq7D35BpcEyz2vF6yR2NePpsNMFczrsJVyOOA==
X-Gm-Gg: AZFdTZewM54VGZgvrl8TvMi+qTpwBYzKSBqMut38A6jHTVMD96l5bPZJCr9QhZ3IPlu
	vX0sqoySC8X/GzL1XCpBv8H29ED9bth1Mg8cLmVPHbPiuyYFbmtO42IoWV+EwX1t2W4OUzfv8Wl
	d3u7wAMgiPMV9XGXvq+j0JPoBzj11h06ZqLqh0VUU0vAuy0jNjBsLJUCITj7gfou6QI9xfBQJ1R
	uHZKKZVbNuyU6uFaX52V3E1GKDs7k/aCKfFS2l+5FXh83zU8PqqmwEAObaExnuh4wxksuIe8Khc
	4b+mi4WrK2WEwE86kCDrIFFkZgVfdmxN4vypEATIf3onVsKFBpJVObL38iVQYPXxl3kFm/HL08v
	OHoYHqjBgVs57coIFFx712vZtUYvL07KrkSteiqmWXLz8btPhHYej2zbAOXYIsWRz5Ki+QLjBib
	0fxuV6m+5v15wqQpEECmyy8yfL+k/VCw6nEAxc5oWEUdAqjiXTQk5CYFF4xN4hJUzxUOttbYcNU
	+RkkNR/8BsGoQ9zpL+/5WhJche5IUu3MMZnhxBTrWTp95hH+sKiT32mg9YiDMlWlQjhkhClLCOl
	itURkmJ2T1Wu8mC6Jx9vYFglPDm/MzMB2HvPESmuZEcdnscLQW1FckCr1TmOPe/XOdZ+DEKD8Xo
	8zAHm1J50CGjnXJSNYjgUFswRIGdiVurliZcpjHVUH9u2FkTZZXS+mo4xfmmqqcHsZNbZmTGd/s
	2SPyvw0BNvWHHXwK5XuOX/6CIo+s4pKBatgkfNsH4eqW2xKXcMLyUgg8BH1sgDqnC9hO7yd+iMQ
	Ylysv+1HJJhePjzR8uuOJJfmzRXtci8shRlkdYjaYIjugJHSd0N0LyUYHkaIdIVEg7psJjek6SS
	PpfuwNmGe8/zs3zn9+dtF98SSriVp36jBBSXqpwd6i618h17bMEiv+j4C+uSlK4=
X-Received: by 2002:a17:906:7953:b0:c59:90be:1896 with SMTP id a640c23a62f3a-c59ea82f14dmr1169077766b.40.1798463744232;
        Mon, 28 Dec 2026 05:15:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:43 -0800 (PST)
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
Subject: [PATCH ath-next 11/12] wifi: ath11k: keep TWT on while an interface of the radio uses it
Date: Mon, 28 Dec 2026 14:15:31 +0100
Message-ID: <ae619c66881417a88943297809be9af78b8534fe.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051546_492823_BF1B09AD 
X-CRM114-Status: GOOD (  11.66  )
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

The firmware switches TWT per radio, but the driver sets it from the
interface that changed last. mac80211 raises BSS_CHANGED_TWT for every
AP that starts. An AP without 11ax that starts beside an 11ax AP, or a
station interface that joins an AP without TWT, therefore turns TWT off
for the whole radio. The 11ax AP still announces that it is a TWT
responder, but its stations can no longer use TWT.

Leave TWT on as long as one interface of the radio uses it.

Fixes: 6d293d447670 ("ath11k: add TWT support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 35 ++++++++++++++++++---------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index be9a59071c6bc..e9a738d568ad5 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -3580,6 +3580,28 @@ static u64 ath11k_mac_bss_lost_on_restart(struct ieee80211_vif *vif,
 	return changed;
 }
 
+static void ath11k_mac_update_twt(struct ath11k *ar)
+{
+	struct wmi_twt_enable_params twt_params = {};
+	struct ieee80211_bss_conf *info;
+	struct ath11k_vif *arvif;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		info = &arvif->vif->bss_conf;
+
+		if (info->twt_requester || info->twt_responder) {
+			ath11k_wmi_fill_default_twt_params(&twt_params);
+			ath11k_wmi_send_twt_enable_cmd(ar, ar->pdev->pdev_id,
+						       &twt_params);
+			return;
+		}
+	}
+
+	ath11k_wmi_send_twt_disable_cmd(ar, ar->pdev->pdev_id);
+}
+
 static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 					   struct ieee80211_vif *vif,
 					   struct ieee80211_bss_conf *info,
@@ -3844,17 +3866,8 @@ static void ath11k_mac_op_bss_info_changed(struct ieee80211_hw *hw,
 	    !ath11k_mac_vif_chan(arvif->vif, &def))
 		ath11k_recalculate_mgmt_rate(ar, vif, &def);
 
-	if (changed & BSS_CHANGED_TWT) {
-		struct wmi_twt_enable_params twt_params = {};
-
-		if (info->twt_requester || info->twt_responder) {
-			ath11k_wmi_fill_default_twt_params(&twt_params);
-			ath11k_wmi_send_twt_enable_cmd(ar, ar->pdev->pdev_id,
-						       &twt_params);
-		} else {
-			ath11k_wmi_send_twt_disable_cmd(ar, ar->pdev->pdev_id);
-		}
-	}
+	if (changed & BSS_CHANGED_TWT)
+		ath11k_mac_update_twt(ar);
 
 	if (changed & BSS_CHANGED_HE_OBSS_PD)
 		ath11k_mac_config_obss_pd(ar, &info->he_obss_pd);
-- 
2.53.0


