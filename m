Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D6A606A68A
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 07:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xYis029g;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YB2fsZ3+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZGrHwGJD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ROhIVQAuyVsm7jnfDHXbjk9s5qf6FIyHLvPIz/JeHhc=; b=xYis029gsOlvGF
	xUmli6v8EVY7+lcKR5aGe2lu0opyFLv0TnbiFco2wXQyG9gWQk0U6WwkZzXgdfYhknvBOmakmc5BL
	4oYGNyglJa6o10riG6A1mCRFGYCzATZd2XTFLmq1OjZLrKpVtCGF9Ak0sc8D+JPLuX/FaLy3w8jsR
	psSJTllG/n8SwYPXvLkLh/g8mp9Evlt4+kLUqtxlDIH3+oRXXdR2q/16O0kjwMqjIZmJX/gm4fA1f
	OfE/Ch0vY/FuiGANdlwcvKP+S05TO+LaG7CUZVFObQs3JWPb1rK1ARCoKnXEuA0UEpG+TTFSLu/Zl
	mb15SkBi9g4voF03urYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfF5-0000000AarP-1jcF;
	Wed, 02 Dec 2026 07:59:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfF2-0000000AapR-1zAk
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 07:59:05 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGlV3829944
	for <ath12k@lists.infradead.org>; Wed, 2 Dec 2026 07:59:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ROhIVQAuyVs
	m7jnfDHXbjk9s5qf6FIyHLvPIz/JeHhc=; b=YB2fsZ3+CRleTSSbZ/O7mFhwx1p
	NZKCeW+hT1Xvxut4mQIBqtypnosHi8MpiVQfv9BMBgovuaYLNIGP2pLJTK7AKmO4
	pgK68f5MjMJAue28PoJ5UoWhi3khBVJVzUSp4FOChYRf4lykIsZOPDMzarkt79NZ
	+FoAXpl3Q4Ki+T9wEwr5cRxWgiG0Ed2ahV2wKBF3bXcm5wiG6SjfxxEVevPrWGvs
	QKGud+wev8JoKAvNQl10Dj9+o/T/hiLtnTR4KXa4CZJL9PalxN2Mm4PHwJrFkXmz
	wWy35cnYq6/guOwkEEMPGcNkfzvJLH38WaVUSBXp71lwg90P41KR7AfX1tw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9jd90-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 07:59:03 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so7477375a12.1
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 23:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198342; x=1796803142; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROhIVQAuyVsm7jnfDHXbjk9s5qf6FIyHLvPIz/JeHhc=;
        b=ZGrHwGJDnQd99aa4Cg80GvF0x2TsbA81DGT7BMLNKBbckXaGnaWXLmjZ2ed1GIn6D6
         xzoCekLsEL8ZNNi0u/cI4pWOPrBtPYwelXfo2S7MjCqjfTlOs2G+psEsJgcrMTPjhu4P
         uC3+XPWNRraxkPEkmBPayXmFQOyyRZ4aHqe31q5n7R7OUFQy3yK6oXP0YI9dVSewlj5V
         Z88yq9TE56PourZmxVZpqUodZ2v/3gBNs6FAk4MZOOKkwYZCaKByLTbXxrBdNL1mreXT
         oNZr7MXg1/4c5XcED3aEBBS3q6GXf8WnLr4Vob/5BXPzvfZquFhF1jlrOMduwbg9+E7l
         7zwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198342; x=1796803142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROhIVQAuyVsm7jnfDHXbjk9s5qf6FIyHLvPIz/JeHhc=;
        b=flslT44IB+3EV7Lu7YkvWLN5NUle+OQspX2a/IMmkw2e+jERBQeu3K/zx5zgwjlBBK
         W2wN5tl+E1s7tKOIzyprmXQPK0XbRHWtXGJEblAveSkxc0r0sJig92girLiE+yoIXsYQ
         ya5yHMSg8BrNCootYZOqMI5GyaCWFNkiTM9xTZSQgKeQ1/IpKNmm7fYq+jgC8rtueDbQ
         Z7Y90E/AFn8fC7TigWmsRHyjc2sOT1rpkUuFWXBtjaprUB9VIXXuYSZo+YoNBgh138FD
         oOQoWUt7I/rNBMuwE6C8EUrsRpCrUzDlY0GEcAvImQKcYcGkq1Nca33ldv6aCw8YOJDJ
         +18w==
X-Gm-Message-State: APuU4Z9xMcVJ/uPg/vm3KNm1ghpw0qomZqTNaQz4/dnmlpfb90jFeJC/
	qoR4V91+EUbjnUNTHL2xrqIHktZ+7kAbxfKvzimi2vXU52nFetWDFYVvUexQui0k0A6tUvHhVZJ
	iL5I61QvB5up93eilMiUgmz1eP495zh9l0v3/syySyZHstN0rpwT1LEjo+V6r8Mkr
X-Gm-Gg: AZFdTZdTl6Ux9GzQgsJ2lgJfkhwK5p9N1Li51ojrfau7nk9cmccl309U5JC+/G9NIG0
	lRU1wPPPiZrL2/8Sm8dUzVRP2JOBspDLDTaBc6fy8aZ9ktqyDm00H+AScjKheXi9f3CS5d6/6ko
	Z+oU5hR5k65SWZjkRUx1SB9H+uqjLM9KbdtJz1rA6r7VBmufAQQi5A/So1VmnOb1gX+OMNply0c
	yYu2JZR4gtYpibNjIr8HUQLgisBZhGaKdyuL9NXXr3LraEPfXQATp2gdj5evAqSk+nmr5c1kzkS
	qOurvEfLa8AWk91NZvZ68Wih5+pmwsdVZA9474oYBCU3CWFqguw+pPJU/xDmXBaa+ct2LKNVSP/
	Dyum17tM6Bd9AGP8WbQQG63rVFHcSKUSmU69OnV50kK7ipODuRGUFpyGWH7/84LNy3ATz8SAHcq
	27A+b4sf+KCVdR7XCTNgrE1coyJTretu0=
X-Received: by 2002:a05:6a20:7350:b0:3e1:282b:b69 with SMTP id adf61e73a8af0-4014d25bf36mr50023187637.28.1796198342469;
        Tue, 01 Dec 2026 23:59:02 -0800 (PST)
X-Received: by 2002:a05:6a20:7350:b0:3e1:282b:b69 with SMTP id adf61e73a8af0-4014d25bf36mr50023158637.28.1796198342002;
        Tue, 01 Dec 2026 23:59:02 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.58.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:01 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 1/7] wifi: ath12k: add WMI response handling for MLO link set active command
Date: Wed,  2 Dec 2026 15:58:48 +0800
Message-Id: <20261202075854.709417-2-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
References: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: CffT9KclAxTiIs4hC4Sye3nghPnVBFnh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfXziL2uxb0lKo3
 JNP9Cvh5aHjTu3mdQEEkqI4oIrBLzPGPua+XJ/l2csy4Sp3aijOB8CJ6lcN5G11mmgTrvi2sPsQ
 Q39P5DZf4025gPtP3w80o3uAy2v5eVc=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fcfc7 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=se8-P38KO_-aJsBOcBAA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: CffT9KclAxTiIs4hC4Sye3nghPnVBFnh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX85YulQrWvbBR
 BXabYiBvWIfSmt7ABcHcZInlMFEvB519QmawyMxjLHWD74bQCtqavyBK/U+uSVXVwCeXM7+y2oy
 DMjeov38TdE3gL+XQAsLmV1hgJ+EyRlBcpOFw5nNB0D57Aio79KtP2lWvkBqf7YQDusKXPJYv9D
 7HJqz92E3EqH/vpC03xbfF5qkFOO55AYx3Rg5ye8cX92g8dPoGvJIE8/p0RnGkmnRAfT1qIUHbF
 uqfiJTsY7lSXyn4XLo67aIkSlOLMGKSsb37OnMrB7bi+528paGi3pazxVu9a4BAfE+KmLp4gf7K
 QiDUnUJvBqyl0Ox/3oJpnX5uMmCe44Jq8wnv6JPnBchjalmaaWTDh0mQ7jRwE48eZgsIdJrKliK
 MugsDKKeDcGvnXfOAF37n2EMaMulHYg+SQqqmExbdPkWMASLENDg81FWBIF+WHamQ/+BLS/Hk4z
 YhudfSQOX2cLKMonvKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_235904_646584_E2D24040 
X-CRM114-Status: GOOD (  15.33  )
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
index f41138a7c68e..dde7721182af 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -209,6 +209,8 @@ static const struct ath12k_wmi_tlv_policy ath12k_wmi_tlv_policies[] = {
 		.min_len = sizeof(struct wmi_obss_color_collision_event) },
 	[WMI_TAG_PDEV_CSA_SWITCH_COUNT_STATUS_EVENT] = {
 		.min_len = sizeof(struct ath12k_wmi_pdev_csa_event) },
+	[WMI_TAG_MLO_LINK_SET_ACTIVE_RESP_EVENT] = {
+		.min_len = sizeof(struct wmi_mlo_link_set_active_resp_event) },
 };
 
 __le32 ath12k_wmi_tlv_hdr(u32 cmd, u32 len)
@@ -9710,6 +9712,37 @@ static void ath12k_wmi_gtk_offload_status_event(struct ath12k_base *ab,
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
@@ -10504,6 +10537,9 @@ static void ath12k_wmi_op_rx(struct ath12k_base *ab, struct sk_buff *skb)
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
index 843f1d11f9c8..68dd13cafe51 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -2016,6 +2016,7 @@ enum wmi_tlv_tag {
 	WMI_TAG_VDEV_SET_TPC_POWER_CMD = 0x3B5,
 	WMI_TAG_VDEV_CH_POWER_INFO,
 	WMI_TAG_MLO_LINK_SET_ACTIVE_CMD = 0x3BE,
+	WMI_TAG_MLO_LINK_SET_ACTIVE_RESP_EVENT,
 	WMI_TAG_EHT_RATE_SET = 0x3C4,
 	WMI_TAG_DCS_INCUMBENT_SIGNAL_INTERFERENCE_TYPE = 0x3C5,
 	WMI_TAG_MLO_TX_SEND_PARAMS,
@@ -6496,6 +6497,11 @@ struct wmi_mlo_link_set_active_arg {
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


