Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4610B606A31A
	for <ath12k@archiver.kernel.org>; Sat, 12 Dec 2026 03:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gETnfhdu;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OUnYuEK4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bmkSApBF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OJY/keB7ekr1hq0IGpV1urEKAs35IFL04zXU3NcAu2Q=; b=gETnfhdu4PJVLaxZAYK7lS7Eo3
	2uxmK4LXWC4wuQPTjdbIJtoAmnVABPm/e4WTbyImqn/eV4PKCQm72LnhuwdrGOG6ue62N+ZJNtV9M
	Nl+iUKWTdnwyg7EquaVeag0TjlQ0fY9yxBrggxQakZjy4BpFb9puIRJdl/ro51vLp3cFGD9s+21SW
	g6jaE98RIOFKndI2nmES82Dr3+YJXM2XSz05FLN/comeDqpLspLiYKUqAEkXhSBqtV1XwLM5Euhoc
	U7wURs8XRkb4TFAISMkELd6vx2RLZoNb0p1/tSZ6Daol2BZF46l/0+VeTY3js4QoNzZ1JAOUkuV1f
	p3YGvMgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDeb-00000002Nzw-00r9;
	Sat, 12 Dec 2026 03:20:09 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcDeU-00000002NzK-1gza
	for ath12k@lists.infradead.org;
	Sat, 12 Dec 2026 03:20:03 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC1Sna71668040
	for <ath12k@lists.infradead.org>; Sat, 12 Dec 2026 03:20:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=OJY/keB7ekr1hq0IGpV1urEKAs35IFL04zX
	U3NcAu2Q=; b=OUnYuEK4lflv77RInwfKPC45tn89BCOf4RbUK1AQeGrXvLCOULC
	DQDQdxAnzrWUZuUXVQ6H1TdvGGip6+QdDlcgn/IobPPCVlAhW13c/HOnwSjfBcqf
	CwkW6KmqWB+sWD1nbx68K5GgNaKq1CwtkVkW9UQPz+hMPymwfC09AR7Hg40nnIGU
	Wxhj5bCfchRMhLPlGPs7R4pdodN0Ek9TVs9uJ/nO7zzYc29/3MdyTSSl7ssTYQ72
	Hw6C/kK5X3S/MCLC7Iay1FOVtlGZBcNI6cVokQDlc1bzbbMcolRLaduFV5/pfMdg
	ISBUcOQxVi0ToSfji2SAN6PeiSYg+P0N9FA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp6bsmah-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Sat, 12 Dec 2026 03:20:01 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so1770692eec.0
        for <ath12k@lists.infradead.org>; Fri, 11 Dec 2026 19:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797045600; x=1797650400; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJY/keB7ekr1hq0IGpV1urEKAs35IFL04zXU3NcAu2Q=;
        b=bmkSApBFp9dvsMDu/Y456fQWV4lc+r9ajpWInqTZ/rJCnDK53/5TtokSII382kboZN
         detGkicJ2TEaUf7gD2FhCHSSGDBw2+7qoMLTLUYHHT6GCY43EA715UYPsEGAZ0Wos+FZ
         Y4Ah0VJwIly2phZ4AF7MX+dze05hu8KX4eOR/YqQGmuiTlUvoM1/+oWQ1859Js6jZskl
         I1nWObMW+2JzM3p0FTLOhp6ZitoKQMCIIOG+z+huyIBzXJ2XGdrK4F8LzMGEhvxfKaIY
         WY4pZouM4scSKmp2ot9mdMjTd4H+S26gh3knCaLoxzwbNy1HVUNeBUTG7oqqlwPB3y5n
         ty2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797045600; x=1797650400;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJY/keB7ekr1hq0IGpV1urEKAs35IFL04zXU3NcAu2Q=;
        b=zFramCzJR6AUraMvMo5HzaxYdPhchoEd4KdqOCxWLJxCubjKbz9euJJHjVLGccXbq4
         0Xi1Hcg77U8jO3XAINig5KQuvE0x3Rz4YDB68H/Iy/gS6Ogx1KwFur4n0xKNM/Nc4md+
         vF7J2u8cBYfF6DaUI5VdDuPokXk/GZGO2966D13j5lpJauTW/MAHp7MXQ82u1ZqN6tLq
         jOwE7BUjWoR+ZuHPL5Da74YtLS7NBqSFcLg1uU5kJAtd6VTiy4bXqcrs7ez5MPLlTCfX
         2JPOLTyMeTOv5K8P6hTSFG4lhoJIQAsJ2hhwb2xQLQuGujyrjRqOAWGWZmm2SgSsYCdY
         cosw==
X-Gm-Message-State: AB4q+uGpk3lAHZiE4meDwQiHYQ4i6Da5j0koq8V1JMz+HwkjUBX8a/su
	4+wXVQaS4KYlfDnBnrRFgONS56G+8Gzb9M27rv8XG0hpcb9JlxuPbOCix5P5TF31M9V/9ucZOMZ
	3c27y7xseOzK7a0lsjctqBnaa7OtWLy/6NLAEZzcumLqqSLQ6hBLS4D3luZ89kgvPf4Ki9k0U
X-Gm-Gg: AZFdTZd/6+OAEZGugXUEGzlwlCEzhUfkYDl9pIIpPet6zvkn0kvmOWpVkkYUspWCULX
	JSJC2YvX4oVlXjS7sgaZaATuag60BFP4WeAR2NCAitraCRdPk9g0xnDxv0zY8RCjIgwcxWtIuJi
	xvdM8JJtjOHEHSDIMleIjnwFhX4EOcNFSjZWNU0X0aq/+7R5wrI7pj9J4xidTuL21FphTarLVN1
	BjkFMmQgAmKHzdKwLF/J8gVInICKFkBAGdIbknoldB4LRDIeHrDM9RZ2jUbcNc4I9krhDr2GyZ7
	H3/MOh/TQW4eHXCDK2uVtlo/S2TK+AYuzli8yNN1bWoYxoHRo8rWDW99uLY2K74MlHexogBjNeY
	ADhCGuSZS4p1a5QpXnhR+kp70ZzN7t3w3O2JQ8pyy6JzdEbN/dnJ9H1jO+lp59QVwEi6dBc3jJc
	EY5IXZeS6u4JoJAL10DF+RM0funo5g5VttSfIZZrxa83BeFnRfhAf3ThlsffHhGDeHpp7l6+UsR
	stAEDMY7y0tZEw/xmRV
X-Received: by 2002:a05:693c:3114:b0:386:ea31:7123 with SMTP id 5a478bee46e88-389e3652d09mr4367185eec.25.1797045599945;
        Fri, 11 Dec 2026 19:19:59 -0800 (PST)
X-Received: by 2002:a05:693c:3114:b0:386:ea31:7123 with SMTP id 5a478bee46e88-389e3652d09mr4367163eec.25.1797045599308;
        Fri, 11 Dec 2026 19:19:59 -0800 (PST)
Received: from hu-periyasa-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm3066998eec.15.2026.12.11.19.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:19:58 -0800 (PST)
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
Subject: [PATCH ath-next] wifi: ath12k: Avoid direct reference with ath12k_ar_to_hw()
Date: Sat, 12 Dec 2026 08:49:52 +0530
Message-Id: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=EutHPicA c=1 sm=1 tr=0 ts=6b1cbd61 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=M-f3o1XtfdH5ZpcSxd4A:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAxMiBTYWx0ZWRfX1zPofRzjI7mM
 XWQyzwZFcs/vfSvpHw/ZH03/8vt5SHlrLCOTkmqJ3htA2xSIKyGm2mN6Lp2Yg5/Zxs0mDYkRLn3
 tf1yHmYo3QI49hfNbI6Re0XDaBsskT/3r+1YmwD1mx1leDUBmYmNe4WxpEeqv1Yh9iOOvzGA3iD
 PD2g5+P03xmod1p4xMSvtUWQcjn0Z9EVky3qmKCkb8KhWdwyyCINS7N2gSHBJZ67P4RmY4Vzlue
 8SdBFyOKHIHJTOjxojh7IO/47jDQ6ol9jaVKBOLdUZUwVVQbz2frqy6mIvrbG304lH2xzlz1D/C
 LYUBMh1uRWRfU4gNXda9Ro4hfah0L9BymetBSU3sf50uI8mrC3mMtQxps2+pviqo1p4dCh5e+HY
 pVhfxDzfkZTfy1xyvi8095pgQfSxJNUXRx2fbZr5qfdHlQaRn6WKcgrvHCYWg7ZQVqfrAqnIBwx
 QCrxbQmMD01CyF6NVXg==
X-Proofpoint-GUID: -JkmdTclioEGYx5F0e5nc1XbmsXN0CSv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAxMiBTYWx0ZWRfX3bR5Rk76qRxI
 1/YAZr36acnc6U//1GJZuEYPo8RDloXMtFsGEOoPnfhmeUNoom0B5lXX4A0514Nr5hGOgpoTKNz
 UyyOqX+DDdfsk412mCFnoEQv0wWTNvU=
X-Proofpoint-ORIG-GUID: -JkmdTclioEGYx5F0e5nc1XbmsXN0CSv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 phishscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120012
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_192002_582992_FE8AFBBC 
X-CRM114-Status: GOOD (  13.89  )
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

Currently, the ieee80211_hw object (hw) is accessed with multiple direct
references from the ath12k radio object (ar). Use the existing
ath12k_ar_to_hw() helper to avoid these multiple direct references.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/debugfs.c  |  4 ++--
 drivers/net/wireless/ath/ath12k/dp.c       |  2 +-
 drivers/net/wireless/ath/ath12k/mac.c      |  9 +++++----
 drivers/net/wireless/ath/ath12k/testmode.c |  6 +++---
 drivers/net/wireless/ath/ath12k/thermal.c  | 11 +++++++----
 drivers/net/wireless/ath/ath12k/wow.c      |  3 ++-
 6 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs.c b/drivers/net/wireless/ath/ath12k/debugfs.c
index 12791e267d1a..091983e6c094 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs.c
@@ -1589,9 +1589,9 @@ void ath12k_debugfs_fw_stats_register(struct ath12k *ar)
 
 void ath12k_debugfs_register(struct ath12k *ar)
 {
+	struct ath12k_hw *ah = ath12k_ar_to_ah(ar);
+	struct ieee80211_hw *hw = ah->hw;
 	struct ath12k_base *ab = ar->ab;
-	struct ieee80211_hw *hw = ar->ah->hw;
-	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
 	struct dentry *ath12k_fs;
 	char buf[100] = {};
 	char pdev_name[5];
diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index d49576d29da9..930149af79eb 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -885,7 +885,7 @@ int ath12k_dp_pdev_alloc(struct ath12k_base *ab)
 
 		dp_pdev = &ar->dp;
 
-		dp_pdev->hw = ar->ah->hw;
+		dp_pdev->hw = ath12k_ar_to_hw(ar);
 		dp_pdev->dp = dp;
 		dp_pdev->hw_link_id = ar->hw_link_id;
 		dp_pdev->dp_hw = &ar->ah->dp_hw;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index fc0e30c5162a..f197e2d020d5 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7294,12 +7294,13 @@ static int ath12k_mac_station_remove(struct ath12k *ar,
 				     struct ath12k_link_sta *arsta)
 {
 	struct ieee80211_sta *sta = ath12k_ahsta_to_sta(arsta->ahsta);
+	struct wiphy *wiphy = ath12k_ar_to_hw(ar)->wiphy;
 	struct ath12k_vif *ahvif = arvif->ahvif;
 	int ret = 0;
 
-	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+	lockdep_assert_wiphy(wiphy);
 
-	wiphy_work_cancel(ar->ah->hw->wiphy, &arsta->update_wk);
+	wiphy_work_cancel(wiphy, &arsta->update_wk);
 
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_STA) {
 		ath12k_bss_disassoc(ar, arvif);
@@ -12249,7 +12250,7 @@ static void ath12k_mac_get_psd_channel(struct ath12k *ar,
 	 * struct ieee80211_channel of it and get the max_reg_power.
 	 */
 	*center_freq = *start_freq + i * step_freq;
-	*temp_chan = ieee80211_get_channel(ar->ah->hw->wiphy, *center_freq);
+	*temp_chan = ieee80211_get_channel(ath12k_ar_to_hw(ar)->wiphy, *center_freq);
 	*tx_power = (*temp_chan)->max_reg_power;
 }
 
@@ -12280,7 +12281,7 @@ static void ath12k_mac_get_eirp_power(struct ath12k *ar,
 	if (i != 0)
 		*center_freq += 10;
 
-	*temp_chan = ieee80211_get_channel(ar->ah->hw->wiphy, *center_freq);
+	*temp_chan = ieee80211_get_channel(ath12k_ar_to_hw(ar)->wiphy, *center_freq);
 	*tx_power = (*temp_chan)->max_reg_power;
 }
 
diff --git a/drivers/net/wireless/ath/ath12k/testmode.c b/drivers/net/wireless/ath/ath12k/testmode.c
index 05a65970c862..7c4516c1df83 100644
--- a/drivers/net/wireless/ath/ath12k/testmode.c
+++ b/drivers/net/wireless/ath/ath12k/testmode.c
@@ -62,7 +62,7 @@ void ath12k_tm_wmi_event_unsegmented(struct ath12k_base *ab, u32 cmd_id,
 
 	spin_lock_bh(&ar->data_lock);
 
-	nl_skb = cfg80211_testmode_alloc_event_skb(ar->ah->hw->wiphy,
+	nl_skb = cfg80211_testmode_alloc_event_skb(ath12k_ar_to_hw(ar)->wiphy,
 						   2 * nla_total_size(sizeof(u32)) +
 						   nla_total_size(skb->len),
 						   GFP_ATOMIC);
@@ -151,7 +151,7 @@ void ath12k_tm_process_event(struct ath12k_base *ab, u32 cmd_id,
 		   data_pos, ftm_msg->seg_hdr.len);
 
 	spin_lock_bh(&ar->data_lock);
-	nl_skb = cfg80211_testmode_alloc_event_skb(ar->ah->hw->wiphy,
+	nl_skb = cfg80211_testmode_alloc_event_skb(ath12k_ar_to_hw(ar)->wiphy,
 						   2 * nla_total_size(sizeof(u32)) +
 						   nla_total_size(data_pos),
 						   GFP_ATOMIC);
@@ -186,7 +186,7 @@ static int ath12k_tm_cmd_get_version(struct ath12k *ar, struct nlattr *tb[])
 		   ATH_TESTMODE_VERSION_MINOR);
 
 	spin_lock_bh(&ar->data_lock);
-	skb = cfg80211_testmode_alloc_reply_skb(ar->ah->hw->wiphy,
+	skb = cfg80211_testmode_alloc_reply_skb(ath12k_ar_to_hw(ar)->wiphy,
 						2 * nla_total_size(sizeof(u32)));
 	spin_unlock_bh(&ar->data_lock);
 
diff --git a/drivers/net/wireless/ath/ath12k/thermal.c b/drivers/net/wireless/ath/ath12k/thermal.c
index 97fc49c40ac1..5876e7453063 100644
--- a/drivers/net/wireless/ath/ath12k/thermal.c
+++ b/drivers/net/wireless/ath/ath12k/thermal.c
@@ -199,6 +199,7 @@ ATTRIBUTE_GROUPS(ath12k_hwmon);
 
 static int ath12k_thermal_setup_radio(struct ath12k_base *ab, int i)
 {
+	struct wiphy *wiphy;
 	char pdev_name[20];
 	struct ath12k *ar;
 	int ret;
@@ -221,7 +222,9 @@ static int ath12k_thermal_setup_radio(struct ath12k_base *ab, int i)
 	scnprintf(pdev_name, sizeof(pdev_name), "cooling_device%u",
 		  ar->hw_link_id);
 
-	ret = sysfs_create_link(&ar->ah->hw->wiphy->dev.kobj,
+	wiphy = ath12k_ar_to_hw(ar)->wiphy;
+
+	ret = sysfs_create_link(&wiphy->dev.kobj,
 				&ar->thermal.cdev->device.kobj, pdev_name);
 	if (ret) {
 		ath12k_err(ab, "failed to create cooling device symlink: %d\n",
@@ -230,7 +233,7 @@ static int ath12k_thermal_setup_radio(struct ath12k_base *ab, int i)
 	}
 
 	ar->thermal.hwmon_dev =
-		hwmon_device_register_with_groups(&ar->ah->hw->wiphy->dev,
+		hwmon_device_register_with_groups(&wiphy->dev,
 						  "ath12k_hwmon", ar,
 						  ath12k_hwmon_groups);
 	if (IS_ERR(ar->thermal.hwmon_dev)) {
@@ -244,7 +247,7 @@ static int ath12k_thermal_setup_radio(struct ath12k_base *ab, int i)
 	return 0;
 
 remove_sysfs:
-	sysfs_remove_link(&ar->ah->hw->wiphy->dev.kobj, pdev_name);
+	sysfs_remove_link(&wiphy->dev.kobj, pdev_name);
 unregister_cdev:
 	thermal_cooling_device_unregister(ar->thermal.cdev);
 	ar->thermal.cdev = NULL;
@@ -265,7 +268,7 @@ static void ath12k_thermal_cleanup_radio(struct ath12k_base *ab, int i)
 
 	scnprintf(pdev_name, sizeof(pdev_name), "cooling_device%u",
 		  ar->hw_link_id);
-	sysfs_remove_link(&ar->ah->hw->wiphy->dev.kobj, pdev_name);
+	sysfs_remove_link(&ath12k_ar_to_hw(ar)->wiphy->dev.kobj, pdev_name);
 
 	thermal_cooling_device_unregister(ar->thermal.cdev);
 	ar->thermal.cdev = NULL;
diff --git a/drivers/net/wireless/ath/ath12k/wow.c b/drivers/net/wireless/ath/ath12k/wow.c
index d8789104d886..afcf1a4862bf 100644
--- a/drivers/net/wireless/ath/ath12k/wow.c
+++ b/drivers/net/wireless/ath/ath12k/wow.c
@@ -1040,7 +1040,8 @@ int ath12k_wow_init(struct ath12k *ar)
 
 	ar->wow.max_num_patterns = ATH12K_WOW_PATTERNS;
 	ar->wow.wowlan_support.n_patterns = ar->wow.max_num_patterns;
-	ar->ah->hw->wiphy->wowlan = &ar->wow.wowlan_support;
+
+	ath12k_ar_to_hw(ar)->wiphy->wowlan = &ar->wow.wowlan_support;
 
 	device_set_wakeup_capable(ar->ab->dev, true);
 

base-commit: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325
-- 
2.34.1


