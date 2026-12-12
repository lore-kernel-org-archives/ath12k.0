Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5219B606A31A
	for <ath12k@archiver.kernel.org>; Sat, 12 Dec 2026 02:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R/v6+rLq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJnAqDHO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OKDS3d2L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JqRuu4rZG6YzkJ9WcFXyhXF0TyQwjZb3tQMUmoR6aR8=; b=R/v6+rLqpxOlXGJ8wSRTWfv27l
	osXTR/MWXJFu2WtGMJ6VxFUoYBtXZVZUZ6g8VD6wYhYtpNN+4ls+cqlGOGqvqkbbinrvapmsXnAmr
	QruIwBN+Uc1jBXHoKol7tbeMPkJXOGqTZgnvFE/rHkrwYkdaZfyOPglPau+E3C/ie7OYtdsxxhQwH
	/ADP8jq6tdc7z3JdPW3nf21GplcBiClOGPaOJiznSaQ/HRHbPu6sxKJgk4/pbuD+lZn2orgtQYdt4
	L77Y7aPwdKnYx/gFh5mZvn1hFAMuFqkAwc3AOKOzoNCo4MH9Ffm4c2mBAP/o9p6RthzxGTlLuEtET
	WfcAhVQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcCxS-00000002LTr-09cm;
	Sat, 12 Dec 2026 02:35:34 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcCxP-00000002LTV-0Xnv
	for ath12k@lists.infradead.org;
	Sat, 12 Dec 2026 02:35:32 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC1SRWI163470
	for <ath12k@lists.infradead.org>; Sat, 12 Dec 2026 02:35:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=JqRuu4rZG6YzkJ9WcFXyhXF0TyQwjZb3tQM
	UmoR6aR8=; b=VJnAqDHOhiay2138SQUd8DYRwPFiumyE+yqLVJviWk5LJgOVMiv
	0y5266uuJqJ+OH/uybrWP9KIKIUTvyn1wP4A+asP3340Ex3D7qoQTJT1uOTozFwQ
	bwo9g/3sST+2GYWRCYsTgi+5AfP1ZkePktqXxotMP0QxwfzZZdmZK9AOeKI57mlh
	ipBAROaPGkFhaOXCQ0IYZ7tCP0tYizNJkAMZ+Yu+gCl0LCmlW/jCng7ZGo8CMiZJ
	IXDKl/XwCBFnjJTtgjpVXptfqE+l5np5fnrpIdNJR0reJaBVdQ1KdSCTGkdlnn7a
	WJKQ49jjg+WIAnZSACWGe+dDekSac7ZQTyg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgnp4spxc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Sat, 12 Dec 2026 02:35:30 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f033dc37cfso12855985ad.0
        for <ath12k@lists.infradead.org>; Fri, 11 Dec 2026 18:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797042929; x=1797647729; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JqRuu4rZG6YzkJ9WcFXyhXF0TyQwjZb3tQMUmoR6aR8=;
        b=OKDS3d2LPYKSYQ1FmbZEbo2C6YjO5fjgbF/rUbTmg0o4OaWuRGalD3IuTOtOiOgf/J
         t0YNZxazxhvRxPwLrpEgHxPl0otfKxa9BoctsmRBN85DDSacLsk/8Z81Uc/kTkgcSryj
         xqEuV+MN/R5oeGuAuLaTtGWQLiD8LbtctlNnDB7L9SPDDgRKPne/z2tK9J6yO6PSuL3T
         TpR4+4j0MP1KlGioYQ0zV3oduABZek4/zQi859il4N3I+8iP+2swBMSOmW1D+hpWwF/6
         s2Clbf4xT6rTQ7pHPOEfUCHqt9Pym+jCMbuXIcf4hnYevNd92YIvuitveJ5JjnNWzZlS
         IBqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042929; x=1797647729;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JqRuu4rZG6YzkJ9WcFXyhXF0TyQwjZb3tQMUmoR6aR8=;
        b=jOOCSIC/S/Q4eCD8L/lUsiYK448sky4amqjjCNJdMDs6UNWWQFMDucJsYW/u3vwWlo
         cdU1gHxm3+0GS848585DZJeeJcLTt4GmZDKvI3YSeE5Cvu28DaX7NKY6DT3AlLQKugIe
         pfIHUK+EC02sBmZ/Y27kbjl6Kb6SpVDJAr83uxoa2ZzYgM3C8zV1meIK6DT2ToVtvHAN
         kalrAgzKel+4e+/V4WyloMbGKIYapWuh4+yTQKkZb5SEASGf0ZW77fWMAV4hm7A40W51
         wqj/axR7f0PMiexBgATktEPR/ud/K94aet9WiuvjxTRJCg8r5fRM634EqtxRhBHb+1U6
         I9HA==
X-Gm-Message-State: AB4q+uEJKPzvWW3Z34lQMwxczwpMcFSAaIwYv/VtwyVw/ZXZrawx1REO
	23avFzgjsvRDQM+MjvRW0PrDM2S4u3iKbCbx4umI2bdGN5IMfnP97ZjjeeqQ2m4rbZi4/F7mKJE
	hv3dT5jVG3OCTl8D+VZ70fOQknMQtPpwHZjilA1CF4hRCXxfMtXBX2IotUxQVFvAYKgbj9Dh7
X-Gm-Gg: AZFdTZfY5kxUW7370hDjovRh20gkb5Cs4+1zhV8dFvA1+tCpC463CVwJuPWXsGOB8bx
	TtFewcasP1+iMLDpeZjhFNa/pO4Ef2PWiK32yLXvuSwZps8Er+r6Gkywodq65pFloMDE+rXFzLh
	MrUuUxabICILcaveelx1wBvIoMfxmXaTwUEaOe625cR7DmRQdN2ETTV5RgWVmKQdbRyBNNwV2/c
	zmlNQuTLOT1aeLujMpQJYtIpVy+KP4ukF3giWggIXnNRGmEpPyR2O9HI8nVXZ0g47bwjj/wdkf3
	ABj4XoFvXh5jvOgFHrTkDu5YaQFSMbvQp5ZkbM01tbuYRgI9osAnWP1HdhAiHi1lY19tkwuMkUC
	apfYzhPzAXBQ/cIkZp0x3TH+8U/RfWhEkUC2matfInsqPX0QQNakXtDHWh4zMHFqP34x51zAbFz
	j1LO6PeZ0/zymuibxvLCbtFtEWTT/uC9rBjsUQtqA0kIOiKbVAMTT1LU9jNBcXm9BAYX3wrcgq8
	SgJkHlm9Y5z9VdmS3WL+A==
X-Received: by 2002:a17:903:19c6:b0:2ed:630:40ad with SMTP id d9443c01a7336-2f49f519154mr4214395ad.19.1797042929389;
        Fri, 11 Dec 2026 18:35:29 -0800 (PST)
X-Received: by 2002:a17:903:19c6:b0:2ed:630:40ad with SMTP id d9443c01a7336-2f49f519154mr4214255ad.19.1797042928921;
        Fri, 11 Dec 2026 18:35:28 -0800 (PST)
Received: from hu-periyasa-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b045esm29184345ad.69.2026.12.11.18.35.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:35:28 -0800 (PST)
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
Subject: [PATCH ath-next] wifi: ath12k: Avoid unnecessary reference of hw object from ath12k radio object
Date: Sat, 12 Dec 2026 08:05:21 +0530
Message-Id: <20261212023521.570304-1-karthikeyan.periyasamy@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 18wfR1BEHzesYqj0bXCLin57qcovn4UV
X-Authority-Analysis: v=2.4 cv=borZl0ai c=1 sm=1 tr=0 ts=6b1cb2f2 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=gav-2vs4RsJB3SQ2oVgA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAwOSBTYWx0ZWRfX3JWRUQGJz0+9
 qcWMmgew2Amyz/L31+94TUVLs/CPe0lhJPsabqzKJ8WoE24GcQWFLsNLbimbBPCv4PQxLMFl2SK
 1wlrsnaxFEt5BNMgPIlnC6J5kSUjkpQ=
X-Proofpoint-ORIG-GUID: 18wfR1BEHzesYqj0bXCLin57qcovn4UV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAwOSBTYWx0ZWRfX2o4VqBm7ew06
 xGNTxqpf37ws9l26Lr26PCHnpG+cWZPzKnzGc5WBn57WbgXlKUZrb6fKRdqtbZHzpdrm7AE5NKs
 OEe+iqNlpBOq5ZFYFSCGNT7yHUjtJWYGr/LzUS6UZVXy96Hf+E9VXSQ32scgCZD1nW1LaLl+AHm
 AS3rAr3ZwaI3+iTgP3T9c9Jt8rcrncGWmpZ13UeCRlufs/3AZ1eaGkPdQEUdX+oh8KI+3E08sXd
 xCAl9VMFN9Fc74jFqd4XhWyqPay7a8WvmaFrDX+lhpNOtGuKw1de3f72G3nxSwn+L2i4/SLJQFk
 +Q7A7zwQvnsjT5rWmCw108q7tevV/e7xhHQglzDXeBQhYQPR8Sm86hCOh2uqo21HZcZ8FpubOEJ
 1eDIGlfp9ac6Aa75mBzAgDnYDenQsUBZqn5leJOOe4tnY1t3+33JqqutxRBZQ67sno8I7vSu7BT
 zRsPb9hGkTX8IXF0QlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120009
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_183531_220656_8487364C 
X-CRM114-Status: GOOD (  14.08  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, the ieee80211_hw object (hw) is accessed through the ath12k
radio object (ar). Avoid this unnecessary access, as hw is already
available in this function.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c      | 23 +++++++++++-----------
 drivers/net/wireless/ath/ath12k/wifi7/hw.c |  4 ++--
 drivers/net/wireless/ath/ath12k/wmi.c      |  4 ++--
 3 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index fc0e30c5162a..5520079cba5d 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -1189,18 +1189,19 @@ static int ath12k_mac_set_kickout(struct ath12k_link_vif *arvif)
 
 void ath12k_mac_peer_cleanup_all(struct ath12k *ar)
 {
+	struct ath12k_hw *ah = ath12k_ar_to_ah(ar);
 	struct ath12k_dp_link_peer *peer, *tmp;
 	struct ath12k_base *ab = ar->ab;
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	struct ath12k_link_vif *arvif, *tmp_vif;
-	struct ath12k_dp_hw *dp_hw = &ar->ah->dp_hw;
+	struct ath12k_dp_hw *dp_hw = &ah->dp_hw;
 	struct ath12k_dp_peer *dp_peer = NULL;
 	u16 peerid_index;
 	struct list_head peers;
 
 	INIT_LIST_HEAD(&peers);
 
-	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+	lockdep_assert_wiphy(ah->hw->wiphy);
 
 	spin_lock_bh(&dp->dp_lock);
 	list_for_each_entry_safe(peer, tmp, &dp->peers, list) {
@@ -4416,10 +4417,10 @@ static void ath12k_mac_remove_link_interface(struct ieee80211_hw *hw,
 	struct ath12k *ar = arvif->ar;
 	int ret;
 
-	lockdep_assert_wiphy(ah->hw->wiphy);
+	lockdep_assert_wiphy(hw->wiphy);
 
 	cancel_delayed_work_sync(&arvif->connection_loss_work);
-	wiphy_work_cancel(ath12k_ar_to_hw(ar)->wiphy, &arvif->bcn_tx_work);
+	wiphy_work_cancel(hw->wiphy, &arvif->bcn_tx_work);
 
 	ath12k_dbg(ar->ab, ATH12K_DBG_MAC, "mac remove link interface (vdev %d link id %d)",
 		   arvif->vdev_id, arvif->link_id);
@@ -5414,7 +5415,7 @@ void __ath12k_mac_scan_finish(struct ath12k *ar)
 	case ATH12K_SCAN_STARTING:
 		cancel_delayed_work(&ar->scan.timeout);
 		complete_all(&ar->scan.completed);
-		wiphy_work_queue(ar->ah->hw->wiphy, &ar->scan.vdev_clean_wk);
+		wiphy_work_queue(hw->wiphy, &ar->scan.vdev_clean_wk);
 		break;
 	}
 }
@@ -5946,7 +5947,7 @@ static int ath12k_mac_initiate_hw_scan(struct ieee80211_hw *hw,
 	ath12k_dbg(ar->ab, ATH12K_DBG_MAC, "mac scan started");
 
 	/* Add a margin to account for event/command processing */
-	ieee80211_queue_delayed_work(ath12k_ar_to_hw(ar), &ar->scan.timeout,
+	ieee80211_queue_delayed_work(hw, &ar->scan.timeout,
 				     msecs_to_jiffies(arg->max_scan_time +
 						      ATH12K_MAC_SCAN_TIMEOUT_MSECS));
 
@@ -9307,7 +9308,7 @@ static int __ath12k_set_antenna(struct ath12k *ar, u32 tx_ant, u32 rx_ant)
 	struct ath12k_hw *ah = ath12k_ar_to_ah(ar);
 	int ret;
 
-	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+	lockdep_assert_wiphy(ah->hw->wiphy);
 
 	if (ath12k_check_chain_mask(ar, tx_ant, true))
 		return -EINVAL;
@@ -9948,7 +9949,7 @@ static int ath12k_mac_start(struct ath12k *ar)
 	int ret;
 
 	lockdep_assert_held(&ah->hw_mutex);
-	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+	lockdep_assert_wiphy(ah->hw->wiphy);
 
 	dp_params = &ab->profile_param->dp_params;
 
@@ -10210,7 +10211,7 @@ static void ath12k_mac_stop(struct ath12k *ar)
 	int ret;
 
 	lockdep_assert_held(&ah->hw_mutex);
-	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+	lockdep_assert_wiphy(ah->hw->wiphy);
 
 	ret = ath12k_mac_config_mon_status_default(ar, false);
 	if (ret && (ret != -EOPNOTSUPP))
@@ -10220,7 +10221,7 @@ static void ath12k_mac_stop(struct ath12k *ar)
 	clear_bit(ATH12K_FLAG_CAC_RUNNING, &ar->dev_flags);
 
 	cancel_delayed_work_sync(&ar->scan.timeout);
-	wiphy_work_cancel(ath12k_ar_to_hw(ar)->wiphy, &ar->scan.vdev_clean_wk);
+	wiphy_work_cancel(ah->hw->wiphy, &ar->scan.vdev_clean_wk);
 	cancel_work_sync(&ar->regd_channel_update_work);
 	cancel_work_sync(&ar->regd_update_work);
 	cancel_work_sync(&ar->ab->rfkill_work);
@@ -12037,7 +12038,7 @@ ath12k_mac_update_active_vif_chan(struct ath12k *ar,
 	struct ath12k_mac_change_chanctx_arg arg = { .ctx = ctx, .ar = ar };
 	struct ieee80211_hw *hw = ath12k_ar_to_hw(ar);
 
-	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+	lockdep_assert_wiphy(hw->wiphy);
 
 	ieee80211_iterate_active_interfaces_atomic(hw,
 						   IEEE80211_IFACE_ITER_NORMAL,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index 05cdb8e88827..fd8f35780b4a 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -1218,7 +1218,7 @@ static void ath12k_wifi7_mac_op_tx(struct ieee80211_hw *hw,
 		ret = ath12k_wifi7_dp_tx(dp_pdev, arvif, arsta, skb, false, 0, is_mcast);
 		if (unlikely(ret)) {
 			ath12k_warn(ar->ab, "failed to transmit frame %d\n", ret);
-			ieee80211_free_txskb(ar->ah->hw, skb);
+			ieee80211_free_txskb(hw, skb);
 			return;
 		}
 	} else {
@@ -1345,7 +1345,7 @@ static void ath12k_wifi7_mac_op_tx(struct ieee80211_hw *hw,
 				dev_kfree_skb_any(msdu_copied);
 			}
 		}
-		ieee80211_free_txskb(ar->ah->hw, skb);
+		ieee80211_free_txskb(hw, skb);
 	}
 }
 
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 561b76b5b6cc..0ca512964b37 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -8043,7 +8043,7 @@ static void ath12k_chan_info_event(struct ath12k_base *ab, struct sk_buff *skb)
 		break;
 	}
 
-	idx = freq_to_idx(ath12k_ar_to_hw(ar), le32_to_cpu(ch_info_ev.freq));
+	idx = freq_to_idx(ah->hw, le32_to_cpu(ch_info_ev.freq));
 	if (idx >= ARRAY_SIZE(ah->survey)) {
 		ath12k_warn(ab, "chan info: invalid frequency %d (idx %d out of bounds)\n",
 			    ch_info_ev.freq, idx);
@@ -8126,7 +8126,7 @@ ath12k_pdev_bss_chan_info_event(struct ath12k_base *ab, struct sk_buff *skb)
 
 	ah = ath12k_ar_to_ah(ar);
 
-	idx = freq_to_idx(ath12k_ar_to_hw(ar), le32_to_cpu(bss_ch_info_ev.freq));
+	idx = freq_to_idx(ah->hw, le32_to_cpu(bss_ch_info_ev.freq));
 	if (idx >= ARRAY_SIZE(ah->survey)) {
 		ath12k_warn(ab, "bss chan info: invalid frequency %d (idx %d out of bounds)\n",
 			    bss_ch_info_ev.freq, idx);

base-commit: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325
-- 
2.34.1


