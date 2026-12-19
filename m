Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64942606A32D
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 06:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mA/DMcEk;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GpByYvdG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=140C5IfAN6o1z7MVExUzETvJfv74duQRuasBZp30CX0=; b=mA/DMcEkF8JHmQ
	DCqiGoIOFTkN200/PZAYyXy2bQK9sk0s3TuT1uAj1sXx3h9bB6EojgBsfklsRUDDjHAKarRmfACk3
	POkpNpJH8Sii5HCf5jIng97hdH6uTPeHWphj82HA+6nVnECUBqAzO5+e5tuNySEbyLb5LVOJ9dnMe
	OolGJxLF3UrBS4sM9STr+KpSKNC4BLhwHMBHJf9rE9+jaqcnugSgQKw0tFR7oYu4/PdiVgeqiX30U
	riRPU3lHproA++8qk5jpv0BveLaQb+GGMZyrzJTx5EXBwwea8kDh3JVlNavT5mCNMEApH3Jbv6VuA
	MNTbzg+jCezn0DEfN/PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenbG-00000004BNC-0xWa;
	Sat, 19 Dec 2026 06:07:22 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenb6-00000004BLt-0xef
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 06:07:14 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c526cd606f0so406911066b.3
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 22:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660430; x=1798265230; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=140C5IfAN6o1z7MVExUzETvJfv74duQRuasBZp30CX0=;
        b=GpByYvdGlgsLhzldeQSA77LIFIkbq88PhmLrHJzHBugg6AKpajAHZraiTCN0Qt02aJ
         mL02MIHtTLvoxOAfmWY9TpC7Q2lPZR6c50++EaF2OnRltp3wCEWFJxJXTTN+1uagdoNF
         pAMj9adWm7ZGBaLnkQxyPL8kPjzT7ZIJdRjKb9/nfCiCrMMJJlxIBXiXYUIAxEIzG0Ax
         GJrQHaFymv6koWutu82kFsjLTPLUvILp7Xgkah3TbaMPmfFlI0hjUsglhKeKwXi6ikBR
         U6z24KpNmj8y4sW0nXLnDo6uayYvJgLWs4lhQKthiyr8vmd220rInL10ympdUbg478z9
         Jdcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660430; x=1798265230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=140C5IfAN6o1z7MVExUzETvJfv74duQRuasBZp30CX0=;
        b=vwpqVutp9FlDy43wrap1KYpMy/Zgg4E3QMrY8AYgELUKwfFYMRluNtQ6bcDrN0q44D
         Hrz5Z7XaBze/tEdyHwkl+YBY8d165huUmcGwrkJKYZlMnovYXHlcDPTOxnPrZcKIwMtW
         yxZ5Ch/7ZS104D3wNxc0/NNjmK4vsbvKckw/345fEfwz4kCRw2LYvvLh2kZGyGRUsIpO
         oSb4v75mCYKV6kN8W1lt4syfVRvIZ6c+Q1wVSjqcFcoC/ETWowPIhc7V/eXw0meVGzeo
         DYhIXqPwmxHEPp0Tms4FrRDjmigx95UW5b1GIoOlZ0dHx08GPq0AV/o8AbeWUiQddapq
         AyYQ==
X-Forwarded-Encrypted: i=1; AL+hErFpnQWf9XkV+qeGWuVaiQyRT5yJFGN3R5OWselwpDN89may9QJtbVvmfK1qLgHPByfW4Em/Nvo=@lists.infradead.org
X-Gm-Message-State: AB4q+uFO2r3OaENWxKvMxQx7UMEKOJWG9bwR5DG1xU9b9ZHaOSgEaZC5
	c9kWpkv5N0GT7LiPXU3m6WK/oQo+UUsdbmivAiq01ujkxnOckZscdK+YKWGkAtd226WkRIyL31L
	QLNV0EV37
X-Gm-Gg: AZFdTZcNmqbF//XMXRTAEI+1bMdCUA2mYz2GzQFXNsDVwKWVnZ3l7rTKDP+Lu+rALQe
	EAb7gterBFfydKogcpq1KqYqahNPkvK82lRhVrb8HwTChbFELyGdhLDUZgT1n5XWg2jiBm0tyc2
	snNRoEW9Wu9L4mi+PwCxqP95Ewb1gp/3y6bU2yXJWfnd6eShTI3OCDMlrnHTbUHrl+uqYUd4v7c
	V1dZztFVeYLKc3qsvNQEYS+kCOMdbFs4KUF3AgnkqDxoV/IUM6efQP/bGAjKnVOZDe9xqog6QHw
	DLbhoG8eGw9w1tT6mPkQ+jfsdC3yynmFzFhOTfjIKuuBDdkj8djFa+x5ClZR3QqpVwREegHxd5o
	Dw3NH3SbwTfx/qn7tw3++Tnmtt9xthLONkW87dAD5al4eTzReYH6nH3nAF2getRb0qd8kKxA0RD
	VA0+p30A5EOus9fuTteH1kYX7+IrkDKUzhP+HN38RTw8VMQX80iJMY/42I2vyc7156sfhKcxIlF
	tR+14lq/GX8pLNluyiO3rouK5LQhG8c+0Hh3XIEM5ipbwX8RX8ueMTwmTkgsj01OcCFFJasiQNv
	FNYn2FSN1QgX6ZDKgW5NR0bgAmovuvA7Sh1wfrAVdm6KICT3/oIPcGmSTiN6XMNwKMjYpGu/ai4
	0APu25ozB5RZOjaWodGUEWSGVXUYZqLHbFaOIPdIfoffxKMlvHt29djURsudzwxk25FBujYLsVl
	J//kAlad3HcqW8GK+mz1+E9qwNSaCHko/aRp2N79k34AKiVGk8kPpDqKB68fFtlQoZK1bBlfd8z
	Y5PENZqP175FpSFmFiWoDo5HFof0WSElfWR6HQvqTbonjp8S5G1gHRqzbocCioLsOtS57X9StDH
	LFpf+fX1O8Ku4pKwTBpAli5L8kF7sdmSvg==
X-Received: by 2002:a17:907:3d8f:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c599c710bcamr27913066b.42.1797660032254;
        Fri, 18 Dec 2026 22:00:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.22.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:31 -0800 (PST)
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
Subject: [PATCH ath-next v2 15/15] wifi: ath12k: remove a station even when one of its links fails
Date: Sat, 19 Dec 2026 06:59:56 +0100
Message-ID: <20261219055956.3803827-16-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220712_323629_D7191F46 
X-CRM114-Status: GOOD (  11.86  )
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

mac80211 moves a station down its states whatever the driver returns,
and frees it once drv_sta_state() for NONE to NOTEXIST has returned;
a failure only triggers a warning. ath12k_mac_op_sta_state() returns at
the first link whose ath12k_mac_handle_link_sta_state() fails, so for
NONE to NOTEXIST it skips the remaining links,
ath12k_mac_ml_station_remove() and ath12k_dp_peer_delete().

For an MLO station on a station vdev, ath12k_mac_station_remove()
returns the error of the vdev stop, for example -ESHUTDOWN while the
firmware is being recovered, before any peer is removed. The dp_peer
and its link peers then stay in dp_peers[] with ->sta pointing at the
station that mac80211 frees. The RX path and the TX completion path
pass that pointer to ieee80211_rx_napi() and ieee80211_tx_status_ext(),
and ath12k_mac_dp_peer_cleanup() writes to it through
ath12k_peer_ml_free() at the next hardware restart. For a non-MLO
station whose peer delete fails, the dp_peer stays in the peer hash
with the stale ->sta, and ath12k_dp_peer_create() refuses a later MLO
station with the same address with -EEXIST.

For a change down the list, log a link that fails and go on with the
other links and the removal of the station, and return 0, as ath11k
does. The warnings still say what the firmware failed.

Fixes: 8e6f8bc28603 ("wifi: ath12k: Add MLO station state change handling")
Fixes: ee16dcf573d5 ("wifi: ath12k: Define ath12k_dp_peer structure & APIs for create & delete")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new in v2.

 drivers/net/wireless/ath/ath12k/mac.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index ea8c939bdfe15..129b07537e7a6 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8100,6 +8100,15 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 			ath12k_hw_warn(ah, "unable to move link sta %d of sta %pM from state %d to %d",
 				       link_id, arsta->addr, old_state, new_state);
 
+			/*
+			 * mac80211 moves the station down whatever is
+			 * returned, and frees it after NONE -> NOTEXIST.
+			 * Go on with the other links and the removal of
+			 * the station below; the warning says what failed.
+			 */
+			if (new_state < old_state)
+				continue;
+
 			if (old_state == IEEE80211_STA_NOTEXIST &&
 			    new_state == IEEE80211_STA_NONE)
 				goto free_unassign_link;
-- 
2.53.0


