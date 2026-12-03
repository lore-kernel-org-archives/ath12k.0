Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DDA606A330
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 04:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Av0GXLUh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JqLiIRnL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BWU946FA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=02OU1zG8oYMCqLukJuIg5NVoAY/lrQizELZ6rhKS7a0=; b=Av0GXLUh9gYrO2
	paObGFHh0mVk9/+FKwDlWL3wU+bAtB1EajQpkcpfhjfqQ3s0mJg+oKADDRAkfqsmVVmCynUn768cR
	042Y7KNxJF5QcBDNU10iuVmfJZEWtQ1cHMzMEqsd5AxjffIPV1VMnTECIq5JLALpAcIiVtCgB/xVV
	PJYSpZRSmoewPDP90GwWZmmiuxrf4Tq5TJ7+xDuoxuBiQcftZ4F0bIPROGfhooRkIdzd9PONks4jm
	18lzQCV0Zcq1tUocskDwQXhzYYcA2v4BRicQiB3t15zhqQ2scFS9QQ2XIvM9wYQssyXLamGB6yicS
	58hsD19EW1F7J58Uaisg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZb-0000000DW1Z-3JBm;
	Thu, 03 Dec 2026 04:37:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZY-0000000DVxE-0eoD
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 04:37:34 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336Bp53563326
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 04:37:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=02OU1zG8oYM
	CqLukJuIg5NVoAY/lrQizELZ6rhKS7a0=; b=JqLiIRnLmAdjqvYnnjKRnA/Ncdq
	IQqk0yEV/FCPmCmMXlwA6k6afvgaMrmQ3LMkw+3pYckdqGzKqz1mosOnDAE7qW0R
	V5sYv5RuY+h/ccGXhRD/Wnz2feraenglK4nvTy/g8Neo8ABMqToKdQBFhdTW3VHj
	ju6PCEHImRr8P5XGatMJxTYJM+bbX4+MYnt+y28VP7gezdZIgg48O73crDyxKPWd
	Rs2WKroHSxQ2PrGkHFWfp8jldSHZRiZOEkb7HDHIm2Hx/uH9jsFXDKOMVgyYR9d+
	G7eZqe9GIX/sA2wWtYRB34j6wZtcRgnrX30Sifivo5VrBJBfD8unf4LUdUg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq3sme-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 04:37:31 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so12201904eec.0
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 20:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272651; x=1796877451; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02OU1zG8oYMCqLukJuIg5NVoAY/lrQizELZ6rhKS7a0=;
        b=BWU946FAtL8mbEnj2VArhyG1CAJA4qGF2auxM42kPNVyhjKAsXG1rMKuJaNPWTD103
         0JtYIG+LlmYJE5YArZDCF9/O2mpecewt7X9tLPuUb8nI75+X8qcfw1Momhub+w4ksiG2
         2MonMqz4qj9BNY6L5nF59v8XDCFrDQcW44ini2tPZ7luZrPGl2oiI99kW4/teMfqd/eE
         IkInnF2AYe8VQF4AX3F+nn6Xrf9rOkyla6RuOB3pl89n222TZR3nFDAhqer6cAbv4hZJ
         I+Zgvkt916YPQuVgIFhyNbPTzWwN0aNd21IgIpn7yRGXEcuTbyVpfEaS1GN7jFmWT00/
         4VAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272651; x=1796877451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=02OU1zG8oYMCqLukJuIg5NVoAY/lrQizELZ6rhKS7a0=;
        b=iBPSUr/rQXmL7tc3JPnwBb8myCW84eZkknIpM9+FBVwFUzMiUu/jcZtGw/610oN6VS
         d1Pp8C1fB4r40yPJzhCF6U5P6fmeJ17jEK7f1wLxlF3ucjJP4zQhhgD+rX1FLXfOBa/S
         lZV/uHlUZQ2QjUH5t9EHIPHMo1IFut+fXGtv3fyn0MgQ6zi4fVncfOl++X3tL4CFHzG3
         RyJpNq5ruUlzFjkpggNhKfkjA5EmV8sAXK0pQT4W9n7D2bbv10g4+cuuM6tjHAaICSeZ
         H+KY6HRKvZ7Tk8hOi4DDcP4d6fPEJWGl90B12cwmJ5eYEkoVQv4hFcFAHhgRAo764Nop
         7/pA==
X-Gm-Message-State: APuU4Z8UXojc0u+CB6kZeSw3CO2A7LXvh9/hqbkAiBBiT4kpdR2NrghT
	r/lcON3kvxYA1yccMCkKtR/bwl380Jd1aiU2ReozJVRp05kRVqzh78b6wzrAVzTmsdlCPwfIftd
	qg8jdsdXpO+A47R6OdMazP3+Hf5YsLHQEH309UkrR48j0zIQFxC8WZNjLa8oTfBr5XUWvvTz5
X-Gm-Gg: AZFdTZckSBqf5DJsHL2K90QxVLjh5CDuj4vPdLK3Ox076kNT3z2bYVx1OWoEhMK8pec
	PbF9sokrQakOYv0p2KGne857SGRtJQ+ODiFO0MD2lB3Kzw1lyFxxn6PpQj2847wQ9420+9GB5Vl
	fG4fVnGrNV1G33BTrN6qZXyrudhu4Agfj7xbG5JNa/+eENtfvQtRxLVtl/pf7SrFSPT+mQKBRi0
	O7FXzJMaAE1ugbbEwUV95MluMtVL+m+0kQXeiImWNXOmI3VcqqaxK2qkkwFfbuxJ6v28emL7YeF
	HF1Je7KXzO+4p6yNwO0n/qSjHTaYhNgKv4rqlMeAbjgu+0unMaI0n1n5Ie7U66VrKNC3dSqtHRT
	l+RAZAb5hLag2FidBmoBiGr6Baocccvk1seyEJK6fOKUF4nffuMT8dXca9LDzwcvLrD2HEl3ylS
	etuMFGPWN9876KTG2I6bfQZv4GcYC6ahrc+8E0p6F2yX6ZFA8OJzOtPjTXX0He/F2wJup2MAeJ0
	uSGL1U=
X-Received: by 2002:a05:7301:78d:b0:385:bc4e:dbbf with SMTP id 5a478bee46e88-385bc4ee6c2mr38972383eec.37.1796272651021;
        Wed, 02 Dec 2026 20:37:31 -0800 (PST)
X-Received: by 2002:a05:7301:78d:b0:385:bc4e:dbbf with SMTP id 5a478bee46e88-385bc4ee6c2mr38972367eec.37.1796272650497;
        Wed, 02 Dec 2026 20:37:30 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:30 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 08/10] wifi: ath12k: Authorize AP self peer and use correct peer auth mode
Date: Thu,  3 Dec 2026 10:07:03 +0530
Message-Id: <20261203043705.2936613-9-sriram.ramachandran@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10f20b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=rfQJETCESuoOgqpPJrMA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX5KkTLrk1NXCs
 ZBvZorFcC1gfpvOpp9T/37u/tal+R3lNLLG0IKTh6tOvU+GGstXH4UBmMHiF80vBLjU+jc3EKtT
 v/wObptXA1Rwti/bi1H4/hrBSv8gWsE=
X-Proofpoint-ORIG-GUID: Jxx3aXbWSUS-NQBzgrPiW1_r2BQzCPMF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfXynAXcexmxKvP
 0z6Am73j369vhAty8l4+wdFcDcegp4VbelLBbSHkVzP7K1GX98gUqJFFIilezAc5lavQvjQERVM
 7IswEbScWNE1pfraSsCQRnTjVuRLHnbAFsXd2GhPcu5gyRDTljm2pbRY/Cke7+mBL6mlFgck1U7
 5BbV8bQGABRPb7H7Iy5dHq/zwLVkaM2p404hmNyFXYNy922LcEhHUYDfsWBBJF4NiU8TMZQdchj
 pp4C6J6lQW9dGuF996/3iJRoZNSpZuNa0EGWlOlEPfvZ+iCvvAV6xlDYvSYC0ZIuZDK89WXhjuT
 SfXMR9mTdrQEpVIwwsUFXzh0kYfO7I/L8cdbAx6ujITJ04DcMh4daZb782KVF57gC5Ve2MYvaf2
 JYpMay/y+sfka5Q6A11bE5zXFiMuSDiDWa4LHbgJF4R0Kl5SD8O6XlBZ+1pH3FEVlQhUGfYpnkg
 LpDH4FcHFV1TbCOUD+A==
X-Proofpoint-GUID: Jxx3aXbWSUS-NQBzgrPiW1_r2BQzCPMF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_203732_307037_A1DE100E 
X-CRM114-Status: GOOD (  16.99  )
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

AP vdevs rely on a self peer entry in firmware, but that peer is
not explicitly authorized. Wi-Fi 8 firmware requires the host to
explicitly authorize the self peer before traffic can flow.

Authorize self peer based on the AP mode during vdev bringup sequence
and abort vdev-up on authorization failure rather than continuing with
an unauthorized self peer. This is a no-op in Wi-Fi 7 firmware when
sent to the self peer.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>
Co-developed-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.h |  1 +
 drivers/net/wireless/ath/ath12k/mac.c  | 33 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wmi.h  |  5 ++++
 3 files changed, 39 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 04faee8ac057..1945eb1415fb 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -339,6 +339,7 @@ struct ath12k_link_vif {
 	int txpower;
 	bool rsnie_present;
 	bool wpaie_present;
+	bool self_peer_authorized;
 	u8 vdev_stats_id;
 	u32 punct_bitmap;
 	u8 link_id;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index e9d337b54316..c2e6e9601092 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -1897,6 +1897,32 @@ static int ath12k_mac_setup_bcn_tmpl(struct ath12k_link_vif *arvif)
 	return ret;
 }
 
+static int ath12k_mac_authorize_self_peer(struct ath12k_link_vif *arvif)
+{
+	struct ath12k *ar = arvif->ar;
+	enum wmi_peer_authorize_mode mode;
+	int ret;
+
+	if (arvif->self_peer_authorized)
+		return 0;
+
+	if (arvif->rsnie_present || arvif->wpaie_present)
+		mode = WMI_PEER_AUTHORIZE_MODE_SECURED;
+	else
+		mode = WMI_PEER_AUTHORIZE_MODE_OPEN;
+
+	ret = ath12k_wmi_set_peer_param(ar, arvif->bssid, arvif->vdev_id,
+					WMI_PEER_AUTHORIZE, mode);
+	if (ret) {
+		ath12k_warn(ar->ab, "unable to authorize self peer %pM vdev %d: %d\n",
+			    arvif->bssid, arvif->vdev_id, ret);
+		return ret;
+	}
+
+	arvif->self_peer_authorized = true;
+	return 0;
+}
+
 static void ath12k_control_beaconing(struct ath12k_link_vif *arvif,
 				     struct ieee80211_bss_conf *info)
 {
@@ -1914,6 +1940,7 @@ static void ath12k_control_beaconing(struct ath12k_link_vif *arvif,
 				    arvif->vdev_id, ret);
 
 		arvif->is_up = false;
+		arvif->self_peer_authorized = false;
 		return;
 	}
 
@@ -1929,6 +1956,12 @@ static void ath12k_control_beaconing(struct ath12k_link_vif *arvif,
 
 	ether_addr_copy(arvif->bssid, info->addr);
 
+	if (ahvif->vdev_type == WMI_VDEV_TYPE_AP) {
+		ret = ath12k_mac_authorize_self_peer(arvif);
+		if (ret)
+			return;
+	}
+
 	params.vdev_id = arvif->vdev_id;
 	params.aid = ahvif->aid;
 	params.bssid = arvif->bssid;
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index 5fad7749cd5f..e8c9717ecfbb 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -2335,6 +2335,11 @@ enum wmi_peer_param {
 	WMI_PEER_CHWIDTH_PUNCTURE_20MHZ_BITMAP = 39,
 };
 
+enum wmi_peer_authorize_mode {
+	WMI_PEER_AUTHORIZE_MODE_SECURED = 1,
+	WMI_PEER_AUTHORIZE_MODE_OPEN = 2,
+};
+
 #define WMI_PEER_PUNCTURE_BITMAP		GENMASK(23, 8)
 
 enum wmi_slot_time {
-- 
2.34.1


