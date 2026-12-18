Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048A1606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2E0UyNU5;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hl/d2nry;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uvq+x+yJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r/5O1rNU2TlSXMcSE2qgLqjCrpdUNs1Zt8etYsX3SPU=; b=2E0UyNU5KBXuS7
	GHequzEIKQWS6zwxr/CcOT9nUjdwN3Qfud6SRZUuzaGSi7IgBDQJiGtVqPyMMkDk3W6INA4PEYlVI
	mCaSJmY4/JTxwkywPn9rF2yOlkIb8tftROmcY9KkU15VsTL8pHTKUBo7Q9A2EgndZzEM7KBlb+fIQ
	73o4o5Sgw1Cyyep/AcEoE/L+qtd0F9fgzU7Cq7toL63Q7DfdhnxaZ7ppFzRTQ6EDIFlSZfYAbu8Ov
	AzCJR0sOq5zxDjti4QXAL+tGFSrf2MOfffL8DSSX1FHKioYdTa5FgCzmdROQWLW1gGlWfXiCiNHsp
	4xYZlEGYzpw8U+rQS3uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWKQ-00000002DAF-0z21;
	Fri, 18 Dec 2026 11:40:50 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJu-00000002CVP-19vy
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:40:42 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QCt6480264
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=r/5O1rNU2Tl
	SXMcSE2qgLqjCrpdUNs1Zt8etYsX3SPU=; b=hl/d2nryHX0EC9otG1jDZFmQwqF
	yfQcct7kpIJW6uknizA/JV6fVBtIlTCkMOYvKCpadaPZVyBCrxMKO+30oWNgP/PE
	w1CsvuFzo1FFSDhKfN8CJlF1NzmAnasxjDj8yb98KpOreici6zywjOzQEZfDTOLJ
	mqo7o2RiDMV7DqK/MW1laQ5xVb1+0xZLRek0IgA7yHjv1j2wzFdlpNsByVB9n7xE
	ItCJsdvnSl9qH0b/51UaN5qGr/uPvM58UfdIuno5h/0Jjx4euyWPFIpItSex6neg
	nI3gj2TXqHvyAH1qjiaebukAER11NhJg3H7EU4Y9IYx331xc23UsFpYVHPA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbfe7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:53 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so2242980eec.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593993; x=1798198793; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/5O1rNU2TlSXMcSE2qgLqjCrpdUNs1Zt8etYsX3SPU=;
        b=Uvq+x+yJQsM270bbp/6lxjPm5tmm1hK69vXViBjguIyx3vHAbvN3QIkffhKGEcKkc8
         kZLQb/YvkC5ca7jCQbAJrA9jk0Y/jJK2xVhVQrNXt+tScWTYWDtBv6UkJ3EOuJuPY4rD
         61+RFo7nsyHUo7x3c2ErNJG2oVHXaQWeLOjCqtjFU5//pRBRymIU8K9Pr9Oa0YbuvoPT
         RY8bAFHrzy5EXYYyyTBew0urku4XPCPak6JeVzfallyXwAxgOQ6KG4pA7yTEhKW23b3l
         IHHsA4s7T0akxeVI3aCzgJ/eni5JsLF8FDXh4hCQecvYyWx+t02l8Ckifjv7LVFDbdZI
         APjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593993; x=1798198793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/5O1rNU2TlSXMcSE2qgLqjCrpdUNs1Zt8etYsX3SPU=;
        b=Rh7Yr20BthlI6ETUMm5hXRL2XP6xyJB99ZtRin4icSq2LZxJKQQ7xiT0YjLOBFl5YY
         Ev0ckegRujV317XP3KePx6UU77xBmKIDZCivBdcZVR7HQhqY05EsDRGPJUAKFqlRLWdA
         OLlcG3eZVOKM6Js4kFLOJCEVkiz/DttBNPtVoDUKRXR8ywarVtNXzF1y9VIhHmXdqE3g
         wQodxvjg24Zp6hNquzLjm6NABHa2w/vm8/4K8xIcUYa/AHEFoaKWEAJfHVPBRzK76hZC
         l5A1jkD7GXOTk57yXgNrJNNwH7gEKB78LaJjrEhCmcuwE9UnnOFHxjhRt9NP752Aa2+/
         NZxg==
X-Gm-Message-State: AB4q+uHQUDSDnv1pDxYH6E7zNoTlJ3eDNDUvVPpZr7+00YXvGiDfvP3k
	0w++KlbewuPIsz/j64Twmv3aBJLxmOTUMe+TRK0Tsk7NCQ0ZbTrOOLm+5J2yolZqMpjPAthGS+0
	vmD6YBUVPDpU+Ssd4wiFd16qn4hK2tFV6acxpon/dwtwcG/VHbIHgtKNW1F0U0k5z//znRn5w
X-Gm-Gg: AZFdTZcz6ELhDalp75i9yy28NPwRPNJ09FfNaqN0JT2bc8YBwp6Rl7A4BLbA2V+1lXu
	14Bbqr1mYsn966vwWLfOiC2UiAY89tPXfCF+bCenULkiX0kiq/IKdTW3yG4EqEC2kEUYjfDfm9a
	/xkQ956cVY5HthxwTF/B1zLFY5l7NdHXnvHF21RDdt/bg5J/lurUAM0vWmkoRK0GZZlFxEk+aOt
	w5RRDGjRd7E1smHcbbdCQE65GzaVkXDmigf87GxnRKG8729TZDKWicyWVdUFweEo3Lpbaej8UFY
	keveRSdjLui9Ex4GAMrRkPisFXJL8rTbGMDyryIy5htJtCvOFuKiIu52RkxweuTZTTEGynRbuoS
	mV36K12tcUHbE/RNldeQdZjvZrHsqcbVS6ecaLW/aJvPsu80d+fHn7b+szYdE6FKmVd6sR1f3lf
	0s60c1NwgzHeOKce6Hh1WWN3DFyeJGTd5Z5LETaq34DLqc3ytuwb3XatkjgvKwgzOuWMOpQegVB
	Mlm
X-Received: by 2002:a05:7300:80d0:b0:386:964d:45d2 with SMTP id 5a478bee46e88-38a725a4b6amr7071602eec.11.1797593992796;
        Fri, 18 Dec 2026 03:39:52 -0800 (PST)
X-Received: by 2002:a05:7300:80d0:b0:386:964d:45d2 with SMTP id 5a478bee46e88-38a725a4b6amr7071553eec.11.1797593991998;
        Fri, 18 Dec 2026 03:39:51 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:51 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 12/15] wifi: ath12k: configure QCN9575 REO error routing
Date: Fri, 18 Dec 2026 17:09:04 +0530
Message-ID: <20261218113907.2492733-13-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX6PqAI+TlbaqU
 fqtZ2HQ19Hvl3AlVr4VGpMCvB10j6dWDnKBCk/llwcM4dD/R51tgVgmTrlcw50qbUqyPI+AtBHu
 6iIq0Yk8acCw7JTanj5vnlVI0I3zRpsSUJ33xEIz3b4SP0NK2r8lv8AyPoEv04E1pkuetUaXkRr
 mK3tdKs5Hy47enXtRY9W2ahd2kotaAE8EO2fFmsTxJvOOHBGrnpgB1ptqF63ZDt+wtDIEPdU5ew
 +K3wOz9z8bmBJFlpuyYz73WtmyERVrZeMuN7hIU8DKXJ19kDegpAUY+O+vIDJjN1l9x67GtjbQh
 aI+vtRxSfKif7pdb0oMfLWBkCf3dOUwgM6SIlX0xWGK5SAL9//t+bJ7zgaJD/iedGyvWyJNlAFs
 0eir58uRYZvoddKGixfd6cbeQwrfc/tyLCpZHES8wa1yPyUYKLJHnoIFOmXWfwHaFLol5HGD01X
 6d9LLm67tyVu1gEK2/w==
X-Proofpoint-ORIG-GUID: EAcAPx---2gd8QDelNvaKB_lov7yQipM
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b251b89 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=KSsaxRBl7GKXmA-IosoA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX0w18jA4Dtzce
 BFPexBSIemmOo2Rrb0h5YdVhlPa9Qs7kgK22s9ZOBFKxtXzLgqjBXyyq+4fP8/ZZCS+jmbbUXo4
 Sope9NsSTiadyK0api2uMhnmTnQSyGU=
X-Proofpoint-GUID: EAcAPx---2gd8QDelNvaKB_lov7yQipM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_034019_020649_16A13D28 
X-CRM114-Status: GOOD (  15.71  )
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

QCN9575 uses explicit error destinations for REO and RXDMA errors
instead of normal RDI-based receive routing. Data and management
REO errors use separate destination rings.

Extend ath12k_wifi8_hal_reo_hw_setup() to route REO data errors,
fragment and BAR errors, and RXDMA errors to REO2SW6. Route management
REO errors to REO2SW8. Enable descriptor delinking and return-buffer
manager overrides for error handling, and disable cookie conversion
on REO2SW0 and the management rings.

Program the separate SW5 fragment and BAR error-destination fields in
IX1 so all five regular receive destinations route these errors to
REO2SW6.

Keep REO MSDU fetch optimization and MSDU link sharing disabled as part
of the QCN9575 datapath configuration. These controls affect receive
processing in addition to error routing; preserve the other MISC_CFG_1
bits when programming them.

Program the contiguous error-destination fields through a shared helper
using field_prep() for the runtime mask. Keep the mixed data and
management mappings explicit, preserving the register read/write order
and destination values.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wifi8/hal.h   | 61 ++++++++++++
 .../net/wireless/ath/ath12k/wifi8/hal_rx.c    | 96 +++++++++++++++++++
 2 files changed, 157 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.h b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
index bab41c565499..460588bb5360 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
@@ -97,6 +97,8 @@
 
 /* REO DEST RING CTRL AP IX registers */
 #define HAL_REO1_GEN_ENABLE				0x00000000
+#define HAL_REO_ERROR_CODE_REO_DELINK		0x00001bd0
+#define HAL_REO_ERROR_CODE_RBM_OVERRIDE		0x00001bd4
 #define HAL_REO1_DEST_RING_CTRL_AP_IX_0		0x00001be0
 #define HAL_REO1_DEST_RING_CTRL_AP_IX_1		0x00001be4
 #define HAL_REO1_DEST_RING_CTRL_AP_IX_2		0x00001be8
@@ -107,6 +109,65 @@
 #define HAL_REO_IX_FIELD_WIDTH			5
 #define HAL_REO_NUM_RDI_ENTRIES			32
 
+#define HAL_REO_RXDMA_ERROR_CODE_REO_DELINK	0x00001c54
+#define HAL_REO_RXDMA_ERROR_CODE_RBM_OVERRIDE	0x00001c58
+#define HAL_BAR_REO_ERROR_CODE_DELINK		0x00001df4
+#define HAL_REO_RXDMA_ERROR_CODE_ALL		GENMASK(21, 0)
+#define HAL_REO_ERROR_CODE_ALL			GENMASK(15, 0)
+
+#define HAL_REO1_MISC_CFG_1				0x0000190c
+#define HAL_REO1_MISC_CFG_1_REO_ERR_DELINK_ENABLE	BIT(3)
+#define HAL_REO1_MISC_CFG_1_RXDMA_ERR_DELINK_ENABLE	BIT(4)
+#define HAL_REO1_MISC_CFG_1_REO_MSDU_FETCH_OPTIMIZE	BIT(1)
+#define HAL_REO1_MISC_CFG_1_REO_MSDU_LINK_SHARING_EN	BIT(10)
+
+#define HAL_REO1_COOKIE_CONV_EN_RING			0x00001910
+#define HAL_REO1_COOKIE_CONV_REO2SW0_EN			BIT(0)
+#define HAL_REO1_COOKIE_CONV_REO2SW8_EN			BIT(8)
+#define HAL_REO1_COOKIE_CONV_REO2SW9_EN			BIT(9)
+#define HAL_REO1_COOKIE_CONV_REO2SW11_EN		BIT(20)
+
+/* REO error ring config for destinations */
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX0			0x00001c84
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW0_ERR		GENMASK(4, 0)
+
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX1			0x00001c88
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW5_ERR		GENMASK(4, 0)
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW6_ERR		GENMASK(9, 5)
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW8_ERR		GENMASK(19, 15)
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW9_ERR		GENMASK(24, 20)
+
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX2			0x00001c8c
+#define HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW11_ERR		GENMASK(24, 20)
+
+#define HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_IX0		0x00001de8
+#define HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_REO2SW0_ERR	GENMASK(4, 0)
+
+#define HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_IX1		0x00001dec
+#define HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_REO2SW5_ERR	GENMASK(4, 0)
+
+#define HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_IX0		0x00001df8
+#define HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_REO2SW0_ERR	GENMASK(4, 0)
+
+#define HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_IX1		0x00001dfc
+#define HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_REO2SW5_ERR	GENMASK(4, 0)
+
+/* REO RXDMA error destination mapping */
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX0	0x00001c5c
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_RING_0		GENMASK(4, 0)
+
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX1	0x00001c60
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_RING_6		GENMASK(4, 0)
+
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX2	0x00001c64
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_RING_12	GENMASK(4, 0)
+
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX3	0x00001c68
+#define HAL_REO1_RXDMA_ERROR_DESTINATION_RING_18	GENMASK(4, 0)
+
+#define HAL_REO1_MISC_CFG_2				0x00001c7c
+#define HAL_REO1_MISC_CFG_2_BAR_REO_ERR_DELINK_ENABLE	BIT(12)
+
 /* REO CMD R2 address */
 #define HAL_REO_CMD_HP				0x00003020
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_rx.c b/drivers/net/wireless/ath/ath12k/wifi8/hal_rx.c
index a5b6497139de..9828411dcdb4 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_rx.c
@@ -30,6 +30,23 @@ static void ath12k_wifi8_reo_dest_ring_ctrl_setup(struct ath12k_base *ab,
 	ath12k_hif_write32(ab, reo_base + reg_addr, hash_map);
 }
 
+/* Destination fields are contiguous and HAL_REO_IX_FIELD_WIDTH bits wide. */
+static void ath12k_wifi8_hal_reo_err_dest(struct ath12k_base *ab,
+					  u32 reg, u32 mask,
+					  unsigned int num_fields, u8 dest)
+{
+	u32 reg_addr = HAL_SEQ_WCSS_UMAC_REO_REG(&ab->hal) + reg;
+	u32 val = ath12k_hif_read32(ab, reg_addr);
+	u32 i;
+
+	for (i = 0; i < num_fields; i++) {
+		val = (val & ~mask) | field_prep(mask, dest);
+		mask <<= HAL_REO_IX_FIELD_WIDTH;
+	}
+
+	ath12k_hif_write32(ab, reg_addr, val);
+}
+
 void ath12k_wifi8_hal_reo_hw_setup(struct ath12k_base *ab)
 {
 	u32 stride = sizeof(u32) * BITS_PER_BYTE / HAL_REO_IX_FIELD_WIDTH;
@@ -75,4 +92,83 @@ void ath12k_wifi8_hal_reo_hw_setup(struct ath12k_base *ab)
 		ath12k_wifi8_reo_dest_ring_ctrl_setup(ab, start, end,
 						      ix_regs[j]);
 	}
+
+	/* Override ring selection for error packets instead of using RDI */
+	ath12k_hif_write32(ab, reo_base + HAL_REO_RXDMA_ERROR_CODE_RBM_OVERRIDE,
+			   HAL_REO_RXDMA_ERROR_CODE_ALL);
+	ath12k_hif_write32(ab, reo_base + HAL_REO_ERROR_CODE_RBM_OVERRIDE,
+			   HAL_REO_ERROR_CODE_ALL);
+
+	/* Enable delinking for error packets */
+	ath12k_hif_write32(ab, reo_base + HAL_REO_RXDMA_ERROR_CODE_REO_DELINK,
+			   HAL_REO_RXDMA_ERROR_CODE_ALL);
+	ath12k_hif_write32(ab, reo_base + HAL_REO_ERROR_CODE_REO_DELINK,
+			   HAL_REO_ERROR_CODE_ALL);
+	ath12k_hif_write32(ab, reo_base + HAL_BAR_REO_ERROR_CODE_DELINK,
+			   HAL_REO_ERROR_CODE_ALL);
+
+	val = ath12k_hif_read32(ab, reo_base + HAL_REO1_MISC_CFG_1);
+	val |= u32_encode_bits(1, HAL_REO1_MISC_CFG_1_REO_ERR_DELINK_ENABLE);
+	val |= u32_encode_bits(1, HAL_REO1_MISC_CFG_1_RXDMA_ERR_DELINK_ENABLE);
+	val &= ~HAL_REO1_MISC_CFG_1_REO_MSDU_FETCH_OPTIMIZE;
+	val &= ~HAL_REO1_MISC_CFG_1_REO_MSDU_LINK_SHARING_EN;
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_MISC_CFG_1, val);
+
+	val = ath12k_hif_read32(ab, reo_base + HAL_REO1_MISC_CFG_2);
+	val |= u32_encode_bits(1, HAL_REO1_MISC_CFG_2_BAR_REO_ERR_DELINK_ENABLE);
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_MISC_CFG_2, val);
+
+	/* disable cookie conversion for mgmt and REO2SW0 rings */
+	val = ath12k_hif_read32(ab, reo_base + HAL_REO1_COOKIE_CONV_EN_RING);
+	val &= ~HAL_REO1_COOKIE_CONV_REO2SW0_EN;
+	val &= ~HAL_REO1_COOKIE_CONV_REO2SW8_EN;
+	val &= ~HAL_REO1_COOKIE_CONV_REO2SW9_EN;
+	val &= ~HAL_REO1_COOKIE_CONV_REO2SW11_EN;
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_COOKIE_CONV_EN_RING, val);
+
+	/* Route data errors to REO2SW6 and management errors to REO2SW8. */
+	val = ath12k_hif_read32(ab, reo_base + HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX1);
+	val = u32_replace_bits(val, DESTINATION_RING_CTRL_SW6,
+			       HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW5_ERR);
+	val = u32_replace_bits(val, DESTINATION_RING_CTRL_SW6,
+			       HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW6_ERR);
+	val = u32_replace_bits(val, DESTINATION_RING_CTRL_SW8,
+			       HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW8_ERR);
+	val = u32_replace_bits(val, DESTINATION_RING_CTRL_SW8,
+			       HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW9_ERR);
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX1, val);
+
+	val = ath12k_hif_read32(ab, reo_base + HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX2);
+	val = u32_replace_bits(val, DESTINATION_RING_CTRL_SW8,
+			       HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW11_ERR);
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX2, val);
+
+	/* Route the uniform REO, fragment, BAR and RXDMA error groups to REO2SW6. */
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_ERROR_RING_CFG_FOR_DEST_IX0,
+				      HAL_REO1_ERROR_RING_CFG_FOR_DEST_REO2SW0_ERR,
+				      5, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_IX0,
+				      HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_REO2SW0_ERR,
+				      5, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_IX1,
+				      HAL_REO1_FRAG_ERROR_RING_CFG_FOR_DEST_REO2SW5_ERR,
+				      1, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_IX0,
+				      HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_REO2SW0_ERR,
+				      5, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_IX1,
+				      HAL_REO1_BAR_ERROR_RING_CFG_FOR_DEST_REO2SW5_ERR,
+				      1, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX0,
+				      HAL_REO1_RXDMA_ERROR_DESTINATION_RING_0,
+				      6, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX1,
+				      HAL_REO1_RXDMA_ERROR_DESTINATION_RING_6,
+				      6, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX2,
+				      HAL_REO1_RXDMA_ERROR_DESTINATION_RING_12,
+				      6, DESTINATION_RING_CTRL_SW6);
+	ath12k_wifi8_hal_reo_err_dest(ab, HAL_REO1_RXDMA_ERROR_DESTINATION_MAPPING_AP_IX3,
+				      HAL_REO1_RXDMA_ERROR_DESTINATION_RING_18,
+				      4, DESTINATION_RING_CTRL_SW6);
 }

