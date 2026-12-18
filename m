Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75345606A334
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uOJc4+/a;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J7Cn6DHz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FK9tc+jN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2RIixZPEkfj8Cs/B7jFdFWqniNwrs9PRwI4uhTZeW4U=; b=uOJc4+/anm2MmF
	xYrxzl+R5cnz3PhySpyupybKIckEwk4LAOVajsWI7UZcQj7EeG1veVYOYaK6K5XY4y/XgfK6N74BH
	J99y8rYv+xsGUYq4kjD0xlXNTs3eQnnAmSMPAzRyRMypTZxpZqFv8mtv1Q84N6BKgVJ+/kvsadFu3
	mttcdGJ26WERQmn+RJtOt1ZHKxl/vml+ZTqsVxXiazgobRikSsAeC6jDUA4ku93/+YWbyXKkp/F4U
	BZzpjunJjwyMv/GQMc7ja1179U4qI9Vb4CH9vAM1BVgZqnPyKAifpTzqmlWPgAUoug8a2cuByILV2
	IOgLQrFt5Vz1G2GTCcVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWKG-00000002D5V-3rzw;
	Fri, 18 Dec 2026 11:40:40 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJu-00000002CWv-12fg
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:40:37 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PwQi1470327
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:40:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2RIixZPEkfj
	8Cs/B7jFdFWqniNwrs9PRwI4uhTZeW4U=; b=J7Cn6DHzT0OoOKers2AMADyEPZA
	1ezH5XwUWy+zhbexbJoUSV5Rjyk3WhZfDkNQmjYtZWVCsePT6/8YmY0hehxsiS4J
	KH8n4WV7msY0QtiNdqjmyCWB6ZlAA6NuQGDLNKCClrtN1XfYw1zcbkegf2MFXldy
	k3Jq6rM1FQ63z17SXAmklU7G1t0j+4hd6tYmg6aBlFzWpGDXn7qsMEf/JgMEInDB
	wqTdV/3dX1FF5pCzp1Lx0GD+Df6GDJhROvi8NONhABtKMyjuVEW33Ep+pmICoMdf
	l0uZEKMKhvA82dtqrHFQcZJilZFFBikXluurxuLl41nRP8XDuQzW+Jqoxxg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a3as-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:40:01 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so2885034eec.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594001; x=1798198801; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2RIixZPEkfj8Cs/B7jFdFWqniNwrs9PRwI4uhTZeW4U=;
        b=FK9tc+jNVdnbHTJ4f3gcXXM6i5FXjCCdh1z3SUxqmvni5FFtbhJ4tnqQrEBAav1QYG
         57aRKrCypuUnI/m/Ldvs2fH5Cn5f+Ticnx4DwCY84Q1cAGBoH1LNdSScuxrRbaZzZIUO
         1p4JWwpZvbRWy9zQzMWuWby0RzAqaru3lajg4BmYOiLVHnMf3Wcib+aqvqHeJS9u2JvZ
         ekkZVFLQZlXBZx3mB8ks9ovtEmvgBbcR1jTLfYqvXtwxNcHGQwKqRIwxLQ69K+2Ddx3y
         NG7u4YFdTORlVCSQ/B91QfMUPIs5+JuZNZEgA6ZIVLq4ZB+MmczqxyEN29VU7z8T0tkI
         JFdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594001; x=1798198801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2RIixZPEkfj8Cs/B7jFdFWqniNwrs9PRwI4uhTZeW4U=;
        b=caW/QnwMJgrBK3z9cu8bUsYV9oLKQz5mQK37hUcgAcwB5eHKw3KYL99qPkoxtBpVL/
         BYqCAzbqQeNjquS/6F+ILhrC33HEf5LPBAvkrz5Ls+I3+5kdkZGOR5ny3uVb/DhQTDjZ
         jzJRn2ttxpcUZwF4rb2xzfT9VNiXfc4yTZ83SE/PIxhSLqnd3Xp4mOPORUV++UKJ3hXr
         2AYUoNS/FM3deKvRmuzPIPOwxTQJ2BzqYV0jxOCA4D4wI4niO6I4KuSKs1uhyjfbcoYA
         5Le/8H4hqMDMzUKOjQEhQJiQ/q8f7f/LlC6o3PjqIR6QZbSj8dQVVm2ismHrbLBpO5x5
         gjrg==
X-Gm-Message-State: AB4q+uH9aRPS2fAyJUQqzUdaYGz6Jp8VpaeWAWcI1vXAfvHlwu6KrlEV
	8YKy0Ol2hNw/q9DeDeOvMBXLcbips9Kd28A3bHGORZmfMlUPHcCSPnQ7mNoERxT28nKGXcTgxMp
	CYLPI1syJkiFZk4FRN9WuxAeWCb8/vJv6QTpelU7li15LYzx0yn0MoRgj47c6P7AjJGIF+/E9
X-Gm-Gg: AZFdTZfQsAdE0FSVAFuT4+cnXR5pby+JbFLvGQPETr5hu7E8YIXQCcAF6ZJR0UZT+xv
	5gFI4q6v0SpgmWXgttn4HKvf23KofG0ITjIizsZat8339jLpgp9vK/bH4Jmi7Vh643V7/ZkxYQe
	Mx7b9mRrS/8NDn+AkHuNeUxKfSm1Jzt271sCPCn4YJJ+Sr4dkFaYDUZfwB/dArFQ1FeHir972PO
	AE3/KC8sMO2wNZ7U54ugQpCG7SgJTt7Se+EoasTYiy+IK8gRXhPW/DreuMeMc1SZFu2V9eeyYUt
	nSf7DSzUri24G1sDT8nptDztp7GB1mXV1QIAobbWCirpfG3WIAnRLrWKwgt9OOEItCv/SFj2JPL
	z+c+egHXDAe1uy6pCvKVqG7/mLgAq2AkKG068uYZAixIu3mloPhPOBQUjOPEJ2h4sNRKGhdXTqa
	kNYv82ZUWCtOz5fmLuldXOahxYswn9h27UT6nql2HTPz1c4+eqlXDYpVjrk08kGhIfl7EF5RdNx
	WBg
X-Received: by 2002:a05:7300:a286:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a7266503fmr5749657eec.30.1797594000526;
        Fri, 18 Dec 2026 03:40:00 -0800 (PST)
X-Received: by 2002:a05:7300:a286:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a7266503fmr5749619eec.30.1797593999861;
        Fri, 18 Dec 2026 03:39:59 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:59 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 15/15] wifi: ath12k: configure QCN9575 datapath interrupts
Date: Fri, 18 Dec 2026 17:09:07 +0530
Message-ID: <20261218113907.2492733-16-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXzmV5A386jhND
 iZ8a624jV5MKDn+IHeIlL1gK9HqZjpU+plGOjKayMQawKheQl7HqAhP96yKFkXexuHYDsEXIvaP
 6Sq/+CaI3e2BbbhwXM32fMKua8OY/hbywan8Ws6dWJB46jyb2oajCGYXmDfJVR/aK+2Z8uR/SKn
 GJaqapx71mJJwgDNijzWSmXiB84fvk3QfFbCTeXC7+mBb2hdYKC/7ANad5PGUFBdXaWr2ZxXF4M
 c5Z94GonLtTyPFPInjlhYqtdW8pENj1vG2ksWnZ0bdSCxb58QaMlXYPHEZ1/SSATNnqVzFASJoo
 74T3qeFghbj1c+Fa6GP9CGSYQ8x0h5+06NZRqi+Wd6GnJA8noCHTXhG20btOfd7hj9XhX00blaW
 XbUdvUpk/hMTOSOmv7KCJoiqYzSaVnGz896YBKrYjEP4lBfWAHS4G5HaTHddZzZu48BP1dsVkRE
 kMt8mGMnG+U6mwqCYQQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX2YAwl5RzrOAz
 PfycZvgAxeBWMJOSfpLRpxT+UlZbWdGk9GXlWb0kjkGU5/2A6A7X1Fl60QYmox1kT1HhSV1FMBH
 6Xe0Q7k8n9G8lQoaeA4aesdPgTnrP0M=
X-Proofpoint-ORIG-GUID: JZguA_m3ojN7V2ffZGBSKyCRGZfOaOSb
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251b91 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=UpieCvQjyCnXrLLnHa4A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: JZguA_m3ojN7V2ffZGBSKyCRGZfOaOSb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_034018_799272_B5AFC4E8 
X-CRM114-Status: GOOD (  14.00  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QCN9575 uses chipset-specific interrupt grouping for its transmit,
receive, exception and status rings.

Add the QCN9575 ring interrupt masks and extend common PCI IRQ
configuration to include TX exception and TCL status groups.

Map the four configured QCN9575 TX rings to interrupt groups 0-3.
Leave the remaining TX masks zero and omit the unused fifth TX mask.

Move the shared TX, RX, RX error and REO status ring masks into the
common hardware header, including the additional RX ring mask. Reuse
these definitions in both generations while retaining their ring-group
mappings and mask values.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/hw.h       | 14 ++++++
 drivers/net/wireless/ath/ath12k/pci.c      |  4 +-
 drivers/net/wireless/ath/ath12k/wifi7/hw.c | 15 -------
 drivers/net/wireless/ath/ath12k/wifi8/hw.c | 51 +++++++++++++++++++++-
 4 files changed, 67 insertions(+), 17 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/hw.h b/drivers/net/wireless/ath/ath12k/hw.h
index e74dd25d3455..b3b78a8bb542 100644
--- a/drivers/net/wireless/ath/ath12k/hw.h
+++ b/drivers/net/wireless/ath/ath12k/hw.h
@@ -128,6 +128,20 @@ enum ath12k_bus {
 
 #define ATH12K_EXT_IRQ_GRP_NUM_MAX 12
 
+#define ATH12K_TX_RING_MASK_0		0x1
+#define ATH12K_TX_RING_MASK_1		0x2
+#define ATH12K_TX_RING_MASK_2		0x4
+#define ATH12K_TX_RING_MASK_3		0x8
+
+#define ATH12K_RX_RING_MASK_0		0x1
+#define ATH12K_RX_RING_MASK_1		0x2
+#define ATH12K_RX_RING_MASK_2		0x4
+#define ATH12K_RX_RING_MASK_3		0x8
+#define ATH12K_RX_RING_MASK_4		0x10
+
+#define ATH12K_RX_ERR_RING_MASK_0	0x1
+#define ATH12K_REO_STATUS_RING_MASK_0	0x1
+
 struct hal_rx_desc;
 struct hal_reo_dest_ring;
 struct ath12k_dp;
diff --git a/drivers/net/wireless/ath/ath12k/pci.c b/drivers/net/wireless/ath/ath12k/pci.c
index d238603f6075..bb8497f28d96 100644
--- a/drivers/net/wireless/ath/ath12k/pci.c
+++ b/drivers/net/wireless/ath/ath12k/pci.c
@@ -607,7 +607,9 @@ static int ath12k_pci_ext_irq_config(struct ath12k_base *ab)
 		    ab->hw_params->ring_mask->reo_status[i] ||
 		    ab->hw_params->ring_mask->host2rxdma[i] ||
 		    ab->hw_params->ring_mask->rx_mon_dest[i] ||
-		    ab->hw_params->ring_mask->rx_mon_status[i]) {
+		    ab->hw_params->ring_mask->rx_mon_status[i] ||
+		    ab->hw_params->ring_mask->tx_exception[i] ||
+		    ab->hw_params->ring_mask->tcl_status[i]) {
 			num_irq = 1;
 		}
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index 4435d160f3b3..562426afc279 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -181,23 +181,8 @@ static const struct ath12k_hw_ops qcc2072_ops = {
 	.is_frame_link_agnostic = ath12k_wifi7_is_frame_link_agnostic_wcn7850,
 };
 
-#define ATH12K_TX_RING_MASK_0 0x1
-#define ATH12K_TX_RING_MASK_1 0x2
-#define ATH12K_TX_RING_MASK_2 0x4
-#define ATH12K_TX_RING_MASK_3 0x8
-#define ATH12K_TX_RING_MASK_4 0x10
-
-#define ATH12K_RX_RING_MASK_0 0x1
-#define ATH12K_RX_RING_MASK_1 0x2
-#define ATH12K_RX_RING_MASK_2 0x4
-#define ATH12K_RX_RING_MASK_3 0x8
-
-#define ATH12K_RX_ERR_RING_MASK_0 0x1
-
 #define ATH12K_RX_WBM_REL_RING_MASK_0 0x1
 
-#define ATH12K_REO_STATUS_RING_MASK_0 0x1
-
 #define ATH12K_HOST2RXDMA_RING_MASK_0 0x1
 
 #define ATH12K_RX_MON_RING_MASK_0 0x1
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hw.c b/drivers/net/wireless/ath/ath12k/wifi8/hw.c
index 77506ad3cc24..4f6fbde887c2 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hw.c
@@ -22,6 +22,9 @@
 #include "mhi.h"
 #include "wmi.h"
 
+#define ATH12K_TX_EXCEPTION_RING_MASK_0 0x1
+#define ATH12K_TCL_STATUS_RING_MASK_0	0x1
+
 static u8 ath12k_wifi8_hw_qcn9575_mac_from_pdev_id(int pdev_idx)
 {
 	return pdev_idx;
@@ -59,6 +62,52 @@ static const struct ath12k_hw_ops qcn9575_ops = {
 	.rxdma_ring_sel_config = ath12k_wifi8_dp_rxdma_ring_sel_config_qcn9575,
 };
 
+static const struct ath12k_hw_ring_mask ath12k_wifi8_hw_ring_mask_qcn9575 = {
+	.tx = {
+		ATH12K_TX_RING_MASK_0,
+		ATH12K_TX_RING_MASK_1,
+		ATH12K_TX_RING_MASK_2,
+		ATH12K_TX_RING_MASK_3,
+	},
+
+	.rx = {
+		0, 0, 0, 0,
+		ATH12K_RX_RING_MASK_0,
+		ATH12K_RX_RING_MASK_1,
+		ATH12K_RX_RING_MASK_2,
+		ATH12K_RX_RING_MASK_3,
+		0, 0,
+		ATH12K_RX_RING_MASK_4,
+	},
+
+	.tx_exception = {
+		0, 0, 0, 0,
+		0, 0, 0, 0,
+		ATH12K_TX_EXCEPTION_RING_MASK_0,
+	},
+
+	.rx_err = {
+		0, 0, 0, 0,
+		0, 0, 0, 0,
+		0,
+		ATH12K_RX_ERR_RING_MASK_0,
+	},
+
+	.reo_status = {
+		0, 0, 0, 0,
+		0, 0, 0, 0,
+		0,
+		ATH12K_REO_STATUS_RING_MASK_0,
+	},
+
+	.tcl_status = {
+		0, 0, 0, 0,
+		0, 0, 0, 0,
+		0,
+		ATH12K_TCL_STATUS_RING_MASK_0,
+	},
+};
+
 static const struct ath12k_hw_params ath12k_wifi8_hw_params[] = {
 	{
 		.name = "qcn9575 hw2.0",
@@ -79,7 +128,7 @@ static const struct ath12k_hw_params ath12k_wifi8_hw_params[] = {
 		.internal_sleep_clock = false,
 
 		.hw_ops = &qcn9575_ops,
-		.ring_mask = NULL,
+		.ring_mask = &ath12k_wifi8_hw_ring_mask_qcn9575,
 
 		.host_ce_config = ath12k_wifi8_host_ce_config_qcn9575,
 		.ce_count = 16,

