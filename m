Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40B8606A682
	for <ath12k@archiver.kernel.org>; Thu, 17 Dec 2026 12:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=06BsXpab;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fzo/KLTK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H1UgD/2m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QhkhFXlDPOMnzxsiuQtdSb7xodmvRGehFKog0xoiZdw=; b=06BsXpabzVVq2t6PwaAljy1nMw
	aorCLERMNOeOkULOuqYV0aNMP06vnbEsWCgZefuQUZck72zYdMxfEf8BT1rUMqSOhGl38hy+/I0Sx
	u8VAVFJEFwQ4MsCBydBqaeXANZjepgbvrmVXWYwWZz0rUF/MZ3WA3uoWSsjnBr48NbKwbSeUCJ4Jh
	VU81lDS8rOCy+YwNEJDtqWxj40jDP2uSvnF9I/lZUpxsnyi8SSe/5Xm9NqplS7LTAmyclnfr2hnpn
	r1wlWrjMNHK7dBhkCdAYDOkS2QRjXamDj2xyeF4Nuq/ONdVIt5++L0yxGlCSxBZM9ve45ZoiQcIHb
	yBztNc+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeApd-0000000GkTI-2UcF;
	Thu, 17 Dec 2026 12:43:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeApa-0000000GkSf-3E8A
	for ath12k@lists.infradead.org;
	Thu, 17 Dec 2026 12:43:36 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQOpP1322410
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 12:43:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=QhkhFXlDPOMnzxsiuQtdSb7xodmvRGehFKo
	g0xoiZdw=; b=Fzo/KLTKI2X5pFjziyAQ4VrddeW6whu02uwHOO5l3GB+b+UOc3O
	cn1AwCj1tQjrfJCTW74Loy+qKBvXik12L+Cz/jt20KvorjWvcJMDaW1mgFRQZnre
	sm9MB71vEko2sbvta9dilf/PnujvpoY+NqjgJFfRicVvkYQO7Yv3cXdtezh2xQ+F
	/dNRg1u7m3K/My0Rkv+rvvJUUc1gQKk07A7AhTQHVYhk/uPCNFce63jNQHUrQ8+l
	PbvJVB0t7w5oU95bSsbfEK4ktAq4EXIQheo7C1FobD0Udq0MraHNCNM39lR7i+Io
	GjJxXwauzCtAQwDpG23dUpWT7CB+zY4CIIg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegqnx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 12:43:34 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20fbb4420so8878605ad.1
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 04:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797511413; x=1798116213; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QhkhFXlDPOMnzxsiuQtdSb7xodmvRGehFKog0xoiZdw=;
        b=H1UgD/2majZeyS1DcBwjvNgBzNRTd6h0TzsNJu02ub1OmmZkNmyW9C+2vBMkiYolW1
         X3Ld2c65ar9Z1EVQg+oZcyjg4pqQHgRhYG6KYxnZ9oROKEqzc3xYp0QcIhwBDhnBSzw+
         rfQ8IQ0ppu6K8Fr4eTJWBFOnlAMM50fdqivn1hjV/dfMuuJgAEXkGrx4Cw7wmDOOT/zy
         lO2GwD0uKy85n+yPi7KHHBR3ELpqzaqJ46+W2CgdYajZlB0eMQl2GpC+hpdQ1+rmVBp9
         GVoZESnBTDl3t9sObuTAX/OCFZbou6e5SW1ll56wogCKh3JYFk/F2ADbFsyB+nI2LVmw
         YuQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511413; x=1798116213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QhkhFXlDPOMnzxsiuQtdSb7xodmvRGehFKog0xoiZdw=;
        b=BdhlTMQ8U3PZsPXyaf1yY0F70Ye3mT06weZgLuhNY3bH2N2/Qg2xz36u1/1buPxmlp
         K9SHSMJVuGapmemWLOHY6BRBVSSjWD+kNENJgI7TzvPCxUojWwwfVpe5QK7yzW3VfcUB
         qdaGFJkA1zrnvDhW1lcd6azGNBpvZZ8E+REMaT10F9EbupMXgIbBvslyttk+sfmCZE5L
         jZbc9EreiJ9Y1V0//TXMS5RPE+fxaQah5/Wq3lbTjBv3ue/R8Ujb7JVW6f5ID5unkw23
         dDBuj6W4CgJQCDnD6tL/B/3YDi1qzwki1q0xwrrBrfHu0zvZLWIR9W+W70akxaOy+nfc
         PEuA==
X-Gm-Message-State: AB4q+uGCgsqi4/YqgUGiSYnnNPd5KpisoI9POSKRTfzShylyHB9TZdl3
	WdeLgMHwNciIT+UEIZBa1H++p1hh+8mUVplMuCQWbGZCwzoZgPmuI9MT3d9ji6y6tbeVEiEqUMm
	gC1qDVlODBLC9pHXzTzlpdUaFpyJVdJAPLpPeA/9S2wlNpXdFUNYG/WPYFHtTMosYZhXnbhR5
X-Gm-Gg: AZFdTZc3JHM1QvRkakRdvK6j20RCJAIpUqc4pMzHc13QcsdSbY3f1aHoZyqw95+BcpP
	irCggoJ/rKAca3sxsk7UfxhBcq1DpRjCAhw7qf5WWeP8eobLcJsqGv3XqyC6brrtdtWrZrI3Zow
	a003dAelricIa7HVHIp9JrpCvmYG/2A9735BEOdDx/y2PHv0g0cREilmxjp/CoVEx4WpKEuyhS6
	QpRFqajqqv2pt8NGc6BXt6/AVwiXB4O4R8fJprlVKkjGEpDCY8MR7g+uaeA3e/FtfyBCQah3WYM
	RY0XdNkKviCSUeOQ2EezE7pNfkr86b4A9NroBb367Ul50RmjFafMxLozK7b5mOXiLIA+jnH+H8o
	UgnLGPyjTWBF7SxNLuTCPBQi46Y8bL4NbpVUo4aOf4QJJ14/ntmrZUSr8wz3xuk7fzPA+sKYgPR
	OLMynIym3j8i8Ee/LteuD08VBXqlJ7RETVJAjYyG3JxzDZ1Yp0xcHGEK6QvNRDmGprhiemynu57
	u60MzZlBw/0Wzpby+V2
X-Received: by 2002:a17:903:41d2:b0:2f4:b3:453b with SMTP id d9443c01a7336-2f53b491247mr26220765ad.36.1797511413406;
        Thu, 17 Dec 2026 04:43:33 -0800 (PST)
X-Received: by 2002:a17:903:41d2:b0:2f4:b3:453b with SMTP id d9443c01a7336-2f53b491247mr26220545ad.36.1797511412881;
        Thu, 17 Dec 2026 04:43:32 -0800 (PST)
Received: from hu-periyasa-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509207c24sm73685975ad.0.2026.12.17.04.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:43:32 -0800 (PST)
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Subject: [PATCH ath-next v2] wifi: ath12k: Avoid unnecessary reference of hw object from ath12k radio object
Date: Thu, 17 Dec 2026 18:13:26 +0530
Message-Id: <20261217124326.4151346-1-karthikeyan.periyasamy@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MCBTYWx0ZWRfX2hj61rfJGBPC
 7/PWebwN1GF/H7lcl97TtzjzCWXV3/w48/kQ5MtiCoGlzvBOzm1q9hp/PC8SR2oBRE20nqZcQ2w
 RIv/loYmhq4HTWG0G4Sb+K8i0m/eMMI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MCBTYWx0ZWRfX7v/8Q5weGlY7
 gG8F3mcr/cljnQRpLn3xtppsASV1Ozzlm+dFCCAJSshlyU4ZmHlDFr8+GIjt5K9o78nJda4g2sM
 mljqVsL4Myzd6f3lDJ8RWi+cnG/F62jkM4a+OZ5oF7lCPH/+xRFtrUYnDNl55/zHqMXWMtpJGLb
 mXUp5OqWZXPTk/+xrfkwVLA7eEj5P43yWorQxq4IU+xaI23J1ZneRtx4C/s96tatmRLZcR97pcw
 1e82zaj2lHk/7UALTPVfBqkKe/+au5QRWnmFB2Axd34POqHOdf8gE7hQHTzfUtviHsXfySqeX/z
 uKdsoRitMCeK+qvcj76hvH1G8AZieNC7wrP4akaXVPKrn+fmIL1oUkUwVGG/0Znk/CH2VvXBxLJ
 VdANyAsG8h44bPupi0iYJ72CRlSrklyIHLHkXV4XW6VG59sdCPksscaCs9idxFenLXnS2BXqWUL
 HYVIx4kHbszDqXxPljA==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23d8f6 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=gav-2vs4RsJB3SQ2oVgA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: JelKJgCw9simu1otLdrLNzxlPRz7Z6AL
X-Proofpoint-ORIG-GUID: JelKJgCw9simu1otLdrLNzxlPRz7Z6AL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_044334_814006_F8A156B6 
X-CRM114-Status: GOOD (  15.03  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, the ieee80211_hw object (hw) is accessed through the ath12k
radio object (ar). Use the hw pointer already available in some functions
or access it directly through the ath12k hardware object (ah).

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
---
 v2:
  - Updated the commit message

 drivers/net/wireless/ath/ath12k/mac.c      | 23 +++++++++++-----------
 drivers/net/wireless/ath/ath12k/wifi7/hw.c |  4 ++--
 drivers/net/wireless/ath/ath12k/wmi.c      |  4 ++--
 3 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d..6585878b9514 100644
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
@@ -12038,7 +12039,7 @@ ath12k_mac_update_active_vif_chan(struct ath12k *ar,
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
index d082d043837f..fbccf0525ef1 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -8058,7 +8058,7 @@ static void ath12k_chan_info_event(struct ath12k_base *ab, struct sk_buff *skb)
 		break;
 	}
 
-	idx = freq_to_idx(ath12k_ar_to_hw(ar), le32_to_cpu(ch_info_ev.freq));
+	idx = freq_to_idx(ah->hw, le32_to_cpu(ch_info_ev.freq));
 	if (idx >= ARRAY_SIZE(ah->survey)) {
 		ath12k_warn(ab, "chan info: invalid frequency %d (idx %d out of bounds)\n",
 			    ch_info_ev.freq, idx);
@@ -8141,7 +8141,7 @@ ath12k_pdev_bss_chan_info_event(struct ath12k_base *ab, struct sk_buff *skb)
 
 	ah = ath12k_ar_to_ah(ar);
 
-	idx = freq_to_idx(ath12k_ar_to_hw(ar), le32_to_cpu(bss_ch_info_ev.freq));
+	idx = freq_to_idx(ah->hw, le32_to_cpu(bss_ch_info_ev.freq));
 	if (idx >= ARRAY_SIZE(ah->survey)) {
 		ath12k_warn(ab, "bss chan info: invalid frequency %d (idx %d out of bounds)\n",
 			    bss_ch_info_ev.freq, idx);

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.34.1


