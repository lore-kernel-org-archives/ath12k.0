Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E113606A6A6
	for <ath12k@archiver.kernel.org>; Fri, 25 Dec 2026 04:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0BKSKlmw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bHjAUrfy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVB6SYH/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bNY2fp7RY4Menei0UqUXLlExPnHaZ6x5kv1mAB0O7mc=; b=0BKSKlmwpcJt/k
	ihFLa3qYqDGFIq4XnL5K9b0UG1gSDIi186ZJSmCDBXweEMx0slWAPclCMhgvjBSJBcvnQrM4GvgY6
	wfR3bwLTy8BG6CLaPq9oUcD/tiu6OsONGZ4wAWh/94PjvTFmWJXgLjCGC6AxREH+LRDbA/2eZh72A
	xn1A+oN2ehSya9CCvFXzstrniWZ1kGURR0AxQaFy4GAaTwPPgYezzW7wu05K4KJRt6OnVNFuf291a
	3RCDRRtdLn9hP4EB4jpDj316dR/wDgGdN/0QlprlI4+fm8ozYUktN9zZrre/SHJR+UmfKo7BY7809
	Tk00DuQ6vZf95pOJ8Lhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgx3Q-0000000Fyux-34bP;
	Fri, 25 Dec 2026 04:37:20 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgx3L-0000000Fyt5-2Nz5
	for ath12k@lists.infradead.org;
	Fri, 25 Dec 2026 04:37:16 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP42lNn3196846
	for <ath12k@lists.infradead.org>; Fri, 25 Dec 2026 04:37:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bNY2fp7RY4M
	enei0UqUXLlExPnHaZ6x5kv1mAB0O7mc=; b=bHjAUrfyoV7hl7c9oKPURmtDv8s
	rsFLiE+bcNpihYTXI0c6GZ80GCQ3spv34/Ul4zTf4bBqhdA5PdzsWiW9+FES/C/S
	VpPBsONmsRSHlXB87MO8HLdEQa95ECTE0ybTHAOka/dMMzcV1bcpdo7S9MeUZ3pS
	gIoOAxXxhTuJoAzgScXOzz0e/yMmtF4/H+SuSKOKST9X2VVGwSaGV1ZjU3C1LtH5
	jt8c+Y1b2iikQ2vuwEPOPdlXOV5I3EAutqkfs8eovyAf7ydLGUUIDIMjz33P+QMl
	jI2xMe+SMZ8ZCEhOcQLBj6Wfdf1pex42et2WkCgv9w7XHamI3o0O2AqbO2Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26wa7q8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 25 Dec 2026 04:37:14 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce13c91257dso2514808a12.1
        for <ath12k@lists.infradead.org>; Thu, 24 Dec 2026 20:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173433; x=1798778233; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bNY2fp7RY4Menei0UqUXLlExPnHaZ6x5kv1mAB0O7mc=;
        b=HVB6SYH/An+GLaBBxsJseBJOmD9Zbk36F1gNK7OoKuQiZwSXoc3v3WTa7XV0G4Eg6O
         OGr7BRbDFf598Cp0xAdgRAYLgc8ORInp2ZHe9yRLpS5mVbFfwbqKG6xHqpOqSuXrgeqn
         4LjuURsJ77g5TIYF/WpgjWigfg3FRxq/TAZVBiR8QmYXJhzzHQ0vpabCHQIbsaJGyU2E
         OirKy6Z32lYLSKJvPKwuLnSe4JOpWPGf3AiBtczq8LOm8+B72CCZI4cul2zoUPjVIVPV
         Q577Hi0YC9kOCrBnMtnfhvQcd8IN6vLeSgEWpOPY1EE5A6UVUjcZe2Q5RkB3T/C9zC+d
         6dCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173433; x=1798778233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bNY2fp7RY4Menei0UqUXLlExPnHaZ6x5kv1mAB0O7mc=;
        b=L5gvri3WlMcGhtLsdTsceBfeAp7YxnqFm7HEMG8c0UX74+RIKxKlrlbAutmt63gkEc
         D1MbI+RRr3wKa24N+YPUf6Kk6kS9l/vumdHn39zWxyq3LcCqlzTFSy7jNi0OAnuu6oSv
         hBOShjH80nRiPizz+JXmZ/mG0If081n2aFMb9K34z1VHC8iYntzYRcqivoVnLL/GqGI+
         oXjVobgyQnNY6M+PzQldKwAp+vhBkZHngawbQOSt2bPEK32jtlSuaqi8k368hdGaIqQx
         e9q+ZPSphteje1Vos+ebWDXT9epDd0BclxnwLNQfHymAEjDbkWg8nX8zbOZtC8pyqRU6
         YI9Q==
X-Gm-Message-State: AB4q+uHZDho1kzCtrtBikxQls5q0ClWpQdESG3zEPfBxl0B+SAvenrw5
	uGxH2kK9kviT8B9e6r743YHXX65r0enu1ll07bWIoVxmDxFVPgPsvXg+j4V7aKcvLMg2U6mx+1D
	LlTKAFX1oETYBpkzN6BxdUEx8XXw9ZPxpTqz8buCE7H5vXrmJsa6A8le67XuicOeJ
X-Gm-Gg: AZFdTZeo4rRm7a0XUYXeCcGF7055MptO1hgto299pYuxBPr4ck+4u641DPJEmJgqLh3
	gNnCAM5dqM1DlDdi92veGc0+HcwRjrWjLCGR4O7+tBNGAgQeCxbRlDYPdtq9iOyGMRMDUSyRzo2
	N4BhhKXyEPER3KJxK4ibAzQil2Qib5sTH20khFG2szQnBnBVmS54AOddlCv8wCak9qFoHoOEIfd
	/uHaYs3tRtN6T13l03UmoOAqn20DHf+nI3g7AiCSpiLexak90/elhFxoENxjDqyils4NA/YIQqI
	Z5s/7Mb8Qz1pQKPkkKQnfP9M3lgAjV8Ah39o2/OpiqVdd/Nl6ql/6Ak9zquU/s77u8imJe5LBZ/
	CywdSCLiHko77lRdUa5Ewt66mf1GcGN6VOD8KoFV+PYvJ83V0cKiKP2+XPmnUA88RMze4ZnsByz
	XjVCGsGfgzkcshVSj6/+yLiyiMYfHOFP7vlcwzOSDc9A==
X-Received: by 2002:a05:6a21:9191:b0:42d:5e45:b2b0 with SMTP id adf61e73a8af0-430dd035c24mr11627020637.19.1798173433281;
        Thu, 24 Dec 2026 20:37:13 -0800 (PST)
X-Received: by 2002:a05:6a21:9191:b0:42d:5e45:b2b0 with SMTP id adf61e73a8af0-430dd035c24mr11626983637.19.1798173432542;
        Thu, 24 Dec 2026 20:37:12 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:12 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 1/7] wifi: ath12k: add WMI response handling for MLO link set active command
Date: Fri, 25 Dec 2026 12:36:58 +0800
Message-Id: <20261225043704.3915154-2-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
References: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: LhCqmmf10mfmLrPNsTgCbwBtOTHH68-w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX/drM1EtHdNdo
 TlxeL6bpnSmIEZVhvhHPEDRMWk2lRWPXM8Ujnh3mU15Ifhww9ji7NCo9ItYT4WTBUR55SfBrVGF
 uRiuBpzH0RdHFVtFxbzbFK1ZTUNh2t4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX3kMz/1Zt02Wt
 IsUYf/zt0NeZu6K0aN7BX6nZWQxAS92jX7TxAFW/NAKCsZL1d5cjAjRFBoiWwFFDqkcCWC+JYt9
 iHHnVj6DR/t0riDYZBQl/UxZHVDkBhNclXMxAiP2BBLMf4dv525Oc3o7yFzGiUJovZFV/6caIRn
 /6hE8SEliAbWG9MW1yw9DEPAbG1HXZrkMs+z0NIiRwjABicKecNpkpGEtJBf9s0MyB00G2OmGD6
 0guw8eXuTK635HlQGtVJ8+USvOpi9yT6aGzfaMKkeQsQUIT+6p7dVS1084g1AqcIwm88GjE2Gdg
 VuWrrS1m+ZTWweqwigScDELfVHbyki8+2W9H+egONd1/MuWjWJuwoDBcp57PMaeLJtdXk+Y+P5N
 tM3hGFHM5wR5u+7atlSyc5mUBQo1mE/jMLt/11BjJkCfzF/pR7dL9MMJNjHMlJ27ioHePSUX5HX
 K53blvlq8Jq/TBj/v2A==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2df2fa cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=se8-P38KO_-aJsBOcBAA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: LhCqmmf10mfmLrPNsTgCbwBtOTHH68-w
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_203715_720415_3DBB34D3 
X-CRM114-Status: GOOD (  14.39  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WMI_MLO_LINK_SET_ACTIVE_CMDID allows the driver to tell firmware which
MLO links should be active or inactive. Add parsing and logging of the
corresponding firmware response event. Delivery of the response to the
sender is added in a subsequent patch.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wmi.c | 36 +++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wmi.h |  6 +++++
 2 files changed, 42 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index d082d043837f..655102c78450 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -227,6 +227,8 @@ static const struct ath12k_wmi_tlv_policy ath12k_wmi_tlv_policies[] = {
 		.min_len = sizeof(struct wmi_obss_color_collision_event) },
 	[WMI_TAG_PDEV_CSA_SWITCH_COUNT_STATUS_EVENT] = {
 		.min_len = sizeof(struct ath12k_wmi_pdev_csa_event) },
+	[WMI_TAG_MLO_LINK_SET_ACTIVE_RESP_EVENT] = {
+		.min_len = sizeof(struct wmi_mlo_link_set_active_resp_event) },
 };
 
 __le32 ath12k_wmi_tlv_hdr(u32 cmd, u32 len)
@@ -10053,6 +10055,37 @@ static void ath12k_wmi_gtk_offload_status_event(struct ath12k_base *ab,
 	rcu_read_unlock();
 }
 
+static void ath12k_wmi_event_mlo_link_set_active(struct ath12k_base *ab,
+						 struct sk_buff *skb)
+{
+	const struct wmi_mlo_link_set_active_resp_event *ev;
+	u32 status, use_ieee;
+	const void **tb;
+	int ret;
+
+	tb = ath12k_wmi_tlv_parse(ab, skb);
+	if (IS_ERR(tb)) {
+		ret = PTR_ERR(tb);
+		ath12k_warn(ab, "failed to parse mlo link set active resp: %d\n", ret);
+		return;
+	}
+
+	ev = tb[WMI_TAG_MLO_LINK_SET_ACTIVE_RESP_EVENT];
+	if (!ev) {
+		ath12k_warn(ab, "mlo link set active resp event tag not found\n");
+		return;
+	}
+
+	status = le32_to_cpu(ev->status);
+	use_ieee = le32_to_cpu(ev->use_ieee_link_id_bitmap);
+
+	ath12k_dbg(ab, ATH12K_DBG_WMI,
+		   "mlo link set active resp status %u use_ieee 0x%x\n",
+		   status, use_ieee);
+
+	/* Response delivery to waiters will be wired up in a subsequent patch */
+}
+
 static void ath12k_wmi_event_mlo_setup_complete(struct ath12k_base *ab,
 						struct sk_buff *skb)
 {
@@ -10901,6 +10934,9 @@ static void ath12k_wmi_op_rx(struct ath12k_base *ab, struct sk_buff *skb)
 	case WMI_GTK_OFFLOAD_STATUS_EVENTID:
 		ath12k_wmi_gtk_offload_status_event(ab, skb);
 		break;
+	case WMI_MLO_LINK_SET_ACTIVE_RESP_EVENTID:
+		ath12k_wmi_event_mlo_link_set_active(ab, skb);
+		break;
 	case WMI_MLO_SETUP_COMPLETE_EVENTID:
 		ath12k_wmi_event_mlo_setup_complete(ab, skb);
 		break;
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index d629db97baf2..a1dd8b2f023b 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -2020,6 +2020,7 @@ enum wmi_tlv_tag {
 	WMI_TAG_VDEV_SET_TPC_POWER_CMD = 0x3B5,
 	WMI_TAG_VDEV_CH_POWER_INFO,
 	WMI_TAG_MLO_LINK_SET_ACTIVE_CMD = 0x3BE,
+	WMI_TAG_MLO_LINK_SET_ACTIVE_RESP_EVENT,
 	WMI_TAG_EHT_RATE_SET = 0x3C4,
 	WMI_TAG_DCS_INCUMBENT_SIGNAL_INTERFERENCE_TYPE = 0x3C5,
 	WMI_TAG_MLO_TX_SEND_PARAMS,
@@ -6610,6 +6611,11 @@ struct wmi_mlo_link_set_active_arg {
 	struct wmi_ml_disallow_mode_bmap_arg disallow_bmap[WMI_ML_MAX_DISALLOW_BMAP_COMB];
 };
 
+struct wmi_mlo_link_set_active_resp_event {
+	__le32 status;
+	__le32 use_ieee_link_id_bitmap;
+} __packed;
+
 #define ATH12K_MAX_20MHZ_SEGMENTS	16
 #define ATH12K_MAX_NUM_ANTENNA		8
 #define ATH12K_MAX_NUM_NF_HW_DBM	32
-- 
2.34.1


