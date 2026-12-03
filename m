Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EDC606A333
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 04:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3995J2/7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TmryQKEE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MyURKWE3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9zM8QE529GTljcRaQNvkOWLsgMe2Yrh/SzYMGSt5yOE=; b=3995J2/7RcyPYz
	Pcxvn4H5fokzKLIvJRnBkPQ4OZ3ZCJyF6IftLIU/2HCnoneDtY9FfNTpe+9FPC9mhMIxDeOFFUqy9
	yTrTBgwqoGGD2lszzFlA8bxeydWUyAg4rnnX2zlJq0BVSNLDnSt65wnOlVGRnfHr6dxN9sGsmjL2O
	QTVzAV0lknydTlAKhxNGl8BhxeCIel67CAmgOwfCV4hLJSJ1EFRI1EYQWk+niXH3RpTTzdR0c/0NG
	8slrStR59OpGoCC1m1KGd4NhBN7yJFiHddLOvzhUaIasUL+9ou6FXpm9v1PQpO2SMCZ4P+GM6Zu/W
	/Nwgo4onYWnk6cfZUVTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZT-0000000DVti-26kS;
	Thu, 03 Dec 2026 04:37:27 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZQ-0000000DVrM-2FP5
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 04:37:25 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3367u22626669
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 04:37:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9zM8QE529GT
	ljcRaQNvkOWLsgMe2Yrh/SzYMGSt5yOE=; b=TmryQKEEcq4tMMMdKtTqEPKU13d
	NeA0Pi/rRAzr2/FU3R00syNzjaSVHLsIlPacjRhFZ/qcs+l6f6BLtFy7bBjrRmao
	ChGER6x3mVlfLPUpMPBT1FEuygexC9kAibHTeM3Zr4nyTWhLfGl6ltKR5daRMmR7
	irjYzECYCqSbQ/XmoSCfQutQix3m4Y8NykBs+g+vYqK33Kqmeyjey5dykHiGCciQ
	I6sjI9EkwhcjaC+sQKfmz1gn6moJu7NF8i0JJbH+9n3C1xnigM08jlyRDM6M5eo3
	DuSMxjhEV7ij/mxOQolCEu4H5uYH/yzkJXMroxTCfBOCCK5jNH1TuYa82Wg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjuyd9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 04:37:24 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386ad819860so12834771eec.0
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 20:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272643; x=1796877443; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9zM8QE529GTljcRaQNvkOWLsgMe2Yrh/SzYMGSt5yOE=;
        b=MyURKWE38lvqLRqGEFB2nhOeGsHnHWE00x9P6U4KyRkKPJM5kzU+gh1o+2SBAvNcHS
         KBMHdStZcKNZR5cdd4ldaCyVDl6SCQX2/aCFdOyKZt+0ecozJf3b4F6jac4F5HrMdPNF
         L7q5TeDDeLYQTTeZEJXHUNEkmccVHR63XT9uPXfZIR54OdH3235ddHzmhlIb+7wTmdey
         h+7ooiY02pFyYS+e+OJoUmvXbocxYmtWAaNulFEYYu1hzf9M+oB70FjzHfidKXoThu+x
         mJOmvUrUAApmJRvZMyqQp4QczwKA7W68Ix9oY9/zYeaq1brbxafnMU78cLdlk/nJoiKn
         6KLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272643; x=1796877443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9zM8QE529GTljcRaQNvkOWLsgMe2Yrh/SzYMGSt5yOE=;
        b=yiw/EOLqdwkEwerIuyg2cYHIaDzovRTr8u9BuYrCNl+M8+uN+YNSK/ChChOHVN3JUI
         t3KY+LKpbrP59hiQajVeSsgrBfscNawB52Stj98wbNuX+TH9fyDjZAkFFMiFGyujzGI+
         qnCXneyMDu3vPfNnjoQAVIAAAOS2eqTemBhUy6WP9SIinhK64wH6mVm+Qt/2jm38EaUl
         F5dnhk+GYcDxz1LJp2crKZeJY8AzkKcF9WQLvnE5Zsysmc1m1ufWL2CIY7u8gHpip+8L
         oWxSj/ZWM5nnx0MhOpPu1s3ag45PLpfF0xacUhh/b/rO1dzYwrvE1KW51gj4JZd5l12i
         go8A==
X-Gm-Message-State: APuU4Z+mAhcYVxpjJQdb3IT1ga4982J88DdRdmYNH45/zS8kwUGyAtOZ
	qStbf2az4RdvClM3dOSahjsFjdbgZNWPxvVHbYj1gEn5nKrvxVv6ob0udsbi1RviB4R6XCrzDF5
	d8QJIg9cHlbXAfAMmL69MB+FFe6sSxUJ0Y26LKSFna2GGLZ/Uc3OCNw1BBPl3EtW6e93UaKXB
X-Gm-Gg: AZFdTZeI0YFFj+RVDWJe5ASzG9E6eQ9cv/z/M3dtxdReBYmjdJ2pTO0gW1BVgDNBUA9
	rwysB9rWln4IeDa1hadHCVg3KwUOgWM+6tp67ma2aRB4WkyYc2n0fa5Xys35TaCBd22CtnN2Q58
	OQ43u3rsCsNXyinu0kurgD7AlETQEZFcmtvxKBb1xyUEtdWHKi2GEaqdhoJKnRJEAHdZ9w/dZEO
	3p4U+usvW8kE/Q0yeQXDJCxq6CK5XMipEbDpWboCIQR/Ez4x1A3STmUQPJJEm9rqReDywVg12KH
	YmLLcrO77fxx+lj4udKjsEehHVKgBox5M8cdVhWXWi5okCf8mZhVauddq6adNXkqeCDL5q9V/vT
	d+2aLB0dU5VsBfIyvSo0uTF5Ur9zYwhJ+W1enBH+de2Lv+Nn0rv1G71QBFxS1uWbkdYLe9kgjCF
	ukwXTda/AHhF3iVMunOj2o+LNl4s35jUNXbHTkn+4XudhmZ0oJX4hQxT/XJARqv7yuEVLhkeSV7
	VV5+9I=
X-Received: by 2002:a05:693c:894c:20b0:386:b566:85e with SMTP id 5a478bee46e88-386b5660d73mr34336800eec.16.1796272643327;
        Wed, 02 Dec 2026 20:37:23 -0800 (PST)
X-Received: by 2002:a05:693c:894c:20b0:386:b566:85e with SMTP id 5a478bee46e88-386b5660d73mr34336786eec.16.1796272642752;
        Wed, 02 Dec 2026 20:37:22 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:22 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 05/10] wifi: ath12k: Prepare WMI to pass peer id and STA id for Wi-Fi 8
Date: Thu,  3 Dec 2026 10:07:00 +0530
Message-Id: <20261203043705.2936613-6-sriram.ramachandran@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: I1v8RK8nAAC3hFXBDilNn5CeSMJEzMVe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX0Ss6hIReIJ9d
 FaWxeyBBZxmhOQyNe92CIquDqeAu3GEe5UKpOhxQKZvDIn99Jb9OawFHl7d1ReY8bNYIpFHF99O
 2EDuGmjzjtuNB/IYOFjlNxal8TPYoAs=
X-Proofpoint-GUID: I1v8RK8nAAC3hFXBDilNn5CeSMJEzMVe
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b10f204 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=YA6X_OU7rsPsqiNx:21 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=FLTPFA4NZUrSp4GuYgEA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfXzbQkPtH5gvFP
 xcNmDgtjCquELDufC4tSWfJ9HFE5Ea7rjEDR46K4QIyaTMvgBKMHvfKoI6vF2KWRrvynLOJTwgC
 oNcR+lH6SzY7emlHPKcHmkiwVQdJAhS8oa3J0Jnq0kM/s1kpFpyVKNCS6FxBSZgYDrIelKJ2Hl8
 4HGu5wcWgrhj4o2zVvyiJ9WEr5AOb8pF6KfGeCKTVLh716iaOgNQuCfXBjC50+c11hwjxHYBlqk
 M9sJIAvVLlg/NygNds5lpej5KUtOfxAAFldqyqWaJkWrQTVG6/mKimPKk47Mf1Rb2w/Lu1EHLFw
 sh3vs7CaEx3bK0oyGLqHda5VCWl7UmYq3yJ8sZUPhCm5LxODOKbmNrqp0v4KDlrwGT/nqPEzzUJ
 4fXwwBQAdJSottZEs7w9XKbEw1sBsIiVUxIVhTBONrkd/BqdTlhRMsdX3boSlV9EzOYHblJjYhg
 +3lC0sSNg4hIYV4apZw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1011
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_203724_599843_5C98DE39 
X-CRM114-Status: GOOD (  21.25  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>

On devices with global_peer_id_supported enabled, the host allocates
peer_id and sta_id from local bitmaps before issuing WMI peer
create. Extend the WMI peer create command to carry these
host-allocated IDs so firmware can use them directly.

peer_id (sw_peer_id in firmware) is the sw peer identifier.
It covers all peer types including remote peers, self peers,
with additional bubble space to handle simultaneous
create/delete races.

sta_id (hw_peer_id in firmware) is the hardware station index
allocated exclusively for actual remote peers and its usage in
firmware.

Add sta_id to ath12k_dp_peer_create_params and ath12k_dp_peer.
Add peer_id and sta_id accessor helpers to retrieve the values
from the dp_peer table by address and sta object. These accessor
apis are planned to be used only in station association path where
a valid sta object is available.
Pass the allocated IDs into the WMI peer create command when
valid.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>
Co-developed-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.h        |  2 ++
 drivers/net/wireless/ath/ath12k/dp_cmn.h      |  5 ++++
 drivers/net/wireless/ath/ath12k/dp_peer.c     | 30 +++++++++++++++++++
 drivers/net/wireless/ath/ath12k/dp_peer.h     |  3 +-
 drivers/net/wireless/ath/ath12k/mac.c         | 19 ++++++++++--
 .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |  1 +
 drivers/net/wireless/ath/ath12k/wmi.c         | 13 ++++++--
 drivers/net/wireless/ath/ath12k/wmi.h         |  7 +++++
 8 files changed, 74 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index e1602236c3c1..796d78f84bb6 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -69,6 +69,8 @@
 #define ATH12K_INVALID_GROUP_ID  0xFF
 #define ATH12K_INVALID_DEVICE_ID 0xFF
 
+#define ATH12K_STA_ID_INVALID		0xFFFF
+
 #define ATH12K_INVALID_RSSI_FULL -1
 #define ATH12K_INVALID_RSSI_EMPTY -128
 
diff --git a/drivers/net/wireless/ath/ath12k/dp_cmn.h b/drivers/net/wireless/ath/ath12k/dp_cmn.h
index 317da91ea92a..8be1d92e1b65 100644
--- a/drivers/net/wireless/ath/ath12k/dp_cmn.h
+++ b/drivers/net/wireless/ath/ath12k/dp_cmn.h
@@ -83,6 +83,7 @@ struct ath12k_dp_peer_create_params {
 	struct ieee80211_sta *sta;
 	bool is_mlo;
 	u16 peer_id;
+	u16 sta_id;
 	bool ucast_ra_only;
 };
 
@@ -117,4 +118,8 @@ void
 ath12k_dp_link_peer_get_sta_rate_info_stats(struct ath12k_dp *dp, const u8 *addr,
 					    struct ath12k_dp_link_peer_rate_info *info);
 void ath12k_dp_link_peer_reset_rx_stats(struct ath12k_dp *dp, const u8 *addr);
+u16 ath12k_dp_peer_get_peer_id(struct ath12k_dp_hw *dp_hw,
+			       struct ieee80211_sta *sta);
+u16 ath12k_dp_peer_get_sta_id(struct ath12k_dp_hw *dp_hw,
+			      struct ieee80211_sta *sta);
 #endif
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
index 79fc8416a59f..e945e4fc7b59 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.c
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.c
@@ -541,6 +541,36 @@ static void ath12k_dp_peer_free_logical_link_id(struct ath12k_dp *dp,
 	dp_peer->free_slot_map |= BIT(peer->drv_link_id);
 }
 
+u16 ath12k_dp_peer_get_peer_id(struct ath12k_dp_hw *dp_hw,
+			       struct ieee80211_sta *sta)
+{
+	u16 peer_id = ATH12K_MLO_PEER_ID_INVALID;
+	struct ath12k_dp_peer *dp_peer;
+
+	spin_lock_bh(&dp_hw->peer_lock);
+	dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw, sta->addr, sta);
+	if (dp_peer)
+		peer_id = dp_peer->peer_id;
+	spin_unlock_bh(&dp_hw->peer_lock);
+
+	return peer_id;
+}
+
+u16 ath12k_dp_peer_get_sta_id(struct ath12k_dp_hw *dp_hw,
+			      struct ieee80211_sta *sta)
+{
+	u16 sta_id = ATH12K_STA_ID_INVALID;
+	struct ath12k_dp_peer *dp_peer;
+
+	spin_lock_bh(&dp_hw->peer_lock);
+	dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw, sta->addr, sta);
+	if (dp_peer)
+		sta_id = dp_peer->sta_id;
+	spin_unlock_bh(&dp_hw->peer_lock);
+
+	return sta_id;
+}
+
 int ath12k_dp_link_peer_assign(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
 			       u8 vdev_id, struct ieee80211_sta *sta, u8 *addr,
 			       u8 link_id, u32 hw_link_id)
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
index 3ef0d7f3465b..f43c3337aa37 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.h
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.h
@@ -134,7 +134,8 @@ struct ath12k_dp_peer {
 
 	u8 mcast_keyidx;
 	bool ucast_ra_only;
-	int peer_id;
+	u16 peer_id;
+	u16 sta_id;
 	struct ieee80211_sta *sta;
 
 	/*
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index d61dd251eeef..a2cdcfd485e9 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -3570,7 +3570,9 @@ static void ath12k_peer_assoc_h_mlo(struct ath12k_link_sta *arsta,
 	/*
 	 * Only chips that allocate the MLD peer ID on the host send a valid
 	 * ml_peer_id in WMI_PEER_ASSOC_CMDID. For chips where the firmware
-	 * picks the ID, leave peer_id_valid false to avoid unexpected issues.
+	 * picks the ID, leave peer_id_valid false to avoid unexpected issue.
+	 * On devices that use a single host-allocated peer ID, ml_peer_id is
+	 * not applicable and peer_id_valid is also left false.
 	 */
 	ml->peer_id_valid = ah->host_alloc_ml_id;
 	ml->logical_link_idx_valid = true;
@@ -7249,6 +7251,12 @@ static int ath12k_mac_station_add(struct ath12k *ar,
 	peer_param.peer_addr = arsta->addr;
 	peer_param.peer_type = WMI_PEER_TYPE_DEFAULT;
 	peer_param.ml_enabled = sta->mlo;
+	peer_param.peer_id = ATH12K_MLO_PEER_ID_INVALID;
+	peer_param.sta_id = ATH12K_STA_ID_INVALID;
+	if (ab->dp->global_peer_id_supported) {
+		peer_param.peer_id = ath12k_dp_peer_get_peer_id(&ar->ah->dp_hw, sta);
+		peer_param.sta_id = ath12k_dp_peer_get_sta_id(&ar->ah->dp_hw, sta);
+	}
 
 	ret = ath12k_peer_create(ar, arvif, sta, &peer_param);
 	if (ret) {
@@ -10495,13 +10503,16 @@ int ath12k_mac_vdev_create(struct ath12k *ar, struct ath12k_link_vif *arvif)
 	struct ath12k_wmi_vdev_create_arg vdev_arg = {};
 	struct ath12k_wmi_peer_create_arg peer_param = {};
 	struct ieee80211_bss_conf *link_conf = NULL;
+	struct ath12k_dp_peer_create_params params = {
+		.peer_id = ATH12K_MLO_PEER_ID_INVALID,
+		.sta_id = ATH12K_STA_ID_INVALID,
+	};
+	struct ath12k_dp_link_vif *dp_link_vif = NULL;
 	u32 param_id, param_value;
 	u16 nss;
 	int i;
 	int ret, vdev_id;
 	u8 link_id;
-	struct ath12k_dp_link_vif *dp_link_vif = NULL;
-	struct ath12k_dp_peer_create_params params = {};
 	bool dp_peer_created = false;
 
 	lockdep_assert_wiphy(hw->wiphy);
@@ -10608,6 +10619,8 @@ int ath12k_mac_vdev_create(struct ath12k *ar, struct ath12k_link_vif *arvif)
 		peer_param.vdev_id = arvif->vdev_id;
 		peer_param.peer_addr = arvif->bssid;
 		peer_param.peer_type = WMI_PEER_TYPE_DEFAULT;
+		peer_param.peer_id = params.peer_id;
+		peer_param.sta_id = params.sta_id;
 		ret = ath12k_peer_create(ar, arvif, NULL, &peer_param);
 		if (ret) {
 			ath12k_warn(ab, "failed to vdev %d create peer for AP: %d\n",
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
index 73034ae7d0cd..c2636e87b4c2 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
@@ -40,6 +40,7 @@ int ath12k_wifi7_dp_peer_create(struct ath12k_hw *ah,
 	 * assigned at the time of link peer creation
 	 */
 	dp_peer->peer_id = params->is_mlo ? params->peer_id : ATH12K_DP_PEER_ID_INVALID;
+	dp_peer->sta_id = ATH12K_STA_ID_INVALID;
 	dp_peer->ucast_ra_only = params->ucast_ra_only;
 
 	dp_peer->sec_type = HAL_ENCRYPT_TYPE_OPEN;
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 76f93a4f14b1..b51137193e1d 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -1368,6 +1368,14 @@ int ath12k_wmi_send_peer_create_cmd(struct ath12k *ar,
 	cmd->peer_type = cpu_to_le32(arg->peer_type);
 	cmd->vdev_id = cpu_to_le32(arg->vdev_id);
 
+	if (arg->peer_id != ATH12K_MLO_PEER_ID_INVALID)
+		cmd->peer_id = cpu_to_le32(arg->peer_id);
+
+	if (arg->sta_id != ATH12K_STA_ID_INVALID) {
+		cmd->flags = cpu_to_le32(ATH12K_WMI_PEER_CREATE_FLAG_STA_ID_VALID);
+		cmd->sta_id = cpu_to_le32(arg->sta_id);
+	}
+
 	ptr = skb->data + sizeof(*cmd);
 	tlv = ptr;
 	tlv->header = ath12k_wmi_tlv_hdr(WMI_TAG_ARRAY_STRUCT,
@@ -1383,8 +1391,9 @@ int ath12k_wmi_send_peer_create_cmd(struct ath12k *ar,
 	ptr += sizeof(*ml_param);
 
 	ath12k_dbg(ar->ab, ATH12K_DBG_WMI,
-		   "WMI peer create vdev_id %d peer_addr %pM ml_flags 0x%x\n",
-		   arg->vdev_id, arg->peer_addr, ml_param->flags);
+		   "WMI peer create vdev_id %d peer_addr %pM ml_flags 0x%x peer_id %d sta_id %d\n",
+		   arg->vdev_id, arg->peer_addr, ml_param->flags,
+		   arg->peer_id, arg->sta_id);
 
 	ret = ath12k_wmi_cmd_send(wmi, skb, WMI_PEER_CREATE_CMDID);
 	if (ret) {
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index ab39c33ef61a..513974b3b4eb 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -3197,6 +3197,8 @@ struct ath12k_wmi_peer_create_arg {
 	u32 peer_type;
 	u32 vdev_id;
 	bool ml_enabled;
+	u32 peer_id;
+	u32 sta_id;
 };
 
 struct wmi_peer_create_mlo_params {
@@ -3304,11 +3306,16 @@ enum wmi_peer_type {
 	WMI_PEER_TYPE_TDLS = 2,
 };
 
+#define ATH12K_WMI_PEER_CREATE_FLAG_STA_ID_VALID	BIT(0)
+
 struct wmi_peer_create_cmd {
 	__le32 tlv_header;
 	__le32 vdev_id;
 	struct ath12k_wmi_mac_addr_params peer_macaddr;
 	__le32 peer_type;
+	__le32 flags;
+	__le32 peer_id;
+	__le32 sta_id;
 } __packed;
 
 struct wmi_peer_delete_cmd {
-- 
2.34.1


