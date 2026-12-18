Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C04606A32E
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2TGZYiim;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4BduTBV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DQeqH0Bo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8TktD4sGpBGBTf+VO8roJkte1SySYNp5oBlFjEOmDMI=; b=2TGZYiimwFpQTO
	exvEc4SJC9fW8kFUevCG55p3Whh8ArZ6tbzDl13czK+Mp2rdgV4OUQqCABjwsNkfieiDLHyaMR7+U
	lZCaeiY1Nre9vGwyzOKuae7N9sRMA3AiXRZtYN2x4FrVfdoCe9WvdR0YsUO/mQ7Mkao0WwFECNrSE
	2Aob5zuLvMdY0IsNrxvtzMgzDprNqZDaF6RRJ7VDJ/dIc5fTuiAYr/O7sWU6ChVOx15/jGzE0k1qz
	q982st9vBLbjy6XSG28BamJensvVDlsfuRNoKbYVFEe5vhNgiDW7gPQHIyMCgVtnf9qCpOPEOjfTH
	282Nbi1IFy5v+zuvcn5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWK4-00000002CsH-3wdk;
	Fri, 18 Dec 2026 11:40:28 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJR-00000002CTs-1kmA
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:40:06 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q4603189068
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8TktD4sGpBG
	BTf+VO8roJkte1SySYNp5oBlFjEOmDMI=; b=I4BduTBVrpbFrLXUdU7MWDT4sqC
	u7lV/LHEOgWL69qVQyL3g79HSmuWFCAUXsxfIpv8mk3/6W+3UlMK6y8AqBU1vSbc
	oKWMiz6s7jN7jUTHHpXpDhUR2/+02ev3dX6qgVt1rrD5BLBlERJdoMRt9bRvPfxR
	58U7IxSv5zRDjlXjmzobYHgcwZARWsnDyhhS019lU6h+f0UQo/RkB9NNyr9v1jr/
	0HidZZmDRgl8xiLexAq+UANEx2YpCtmWJHFIhD3bg1+rJvSibE9I+9acfvbE1fb2
	Dn4jierwUYblcr/yaNHWTyubXXt719E/BDcr7VvKX4LR/FyXGCMYiiSBjuQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3141cx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:48 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so1797223eec.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593988; x=1798198788; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8TktD4sGpBGBTf+VO8roJkte1SySYNp5oBlFjEOmDMI=;
        b=DQeqH0BodKq0jNmJ2c4lxZxno9QJOHMmpd2M+dvriNY+1+R5T500dzN9WJx4MsKRJE
         sCHcnd+9k8Bjgm25RBApdAGcqWoa6oBUReHWYzPibD3WZIYx7+WbrST/B0esUTMW0EhV
         /xhO2OtnzWxefj/EWlViFB12L7Zz8pTK5/AxwRO8Kl8FnmBcXpb4vXZg5C+tOt6AmQvm
         Ti4oaYxcsCwD8n0pBI4r+V2VzH/hKMs1AlNznFnKuFZu7yb9pE4E1m95SkeU6TkboiU8
         8NOEpdN7Mob3kDAWTDQlmQZwYuleS886JvTp0Z1gut6VH0kwSaDZw5UWy0/5tvjfZa0o
         YLFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593988; x=1798198788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8TktD4sGpBGBTf+VO8roJkte1SySYNp5oBlFjEOmDMI=;
        b=xxIEDbBsysrnaUl4mYQiZHaTLVhAhDKHZmvqgXHHBnM3ra9dm0LqnDA9T+S1fm4Mzk
         Pt+OOCH9pvR1votjyL1gyqFXHrUPzoylS+yJNVpKtD5fPP1H0ADiSu23/JkDAFjbXCfJ
         TJY/5GhjD3ECVjNbOt0PtDThHgSDXdIElCWtBTWjgodk/Pi/l1h/zbUwrWOJI5FIBAdo
         7oOchWvaM+SHMx11vaAJHFrH/GqW+eTNf+sI4ZQ8JkppqM5XcWuLvTZ9ePDa1Zih/BkQ
         b5pl/HBrTC0lNIo35AXiHrRQGOmxNmYhkjVffVDjWzn0/Yie1IMuydAqTxgBvLNbW5I1
         hqAw==
X-Gm-Message-State: AB4q+uFXcvp96/f6lfmASjLHViVVBOLLz+7NvZjmx8zVss1lJp5h7lOx
	FIsNReE9vHRg1b+ANwB2Em379mUCfln9q0yJOEfJlTCmrhZSJ8uTL4JddfHaikhcKLjrk/Gw6xU
	Z4S+0PO4k+H/i6DZbI/D4AIX4fFW0h35ZwGyZHVGTEudg65QG377notA1TR5oAdYzH84AoLxa
X-Gm-Gg: AZFdTZcR/yq8od/jvm47y/nJvfYQYYa+eGiCil/DyIcKKl70f+X/JEyc9AGV9Yy0N74
	KTukymQr3a+S1lGqANjMka7Hkm3uqwdh05Nkz5R/Nrvj5cIu+go+sAgM/jE5QvDzqedLe5zxztX
	68Eb484I5gpDu5UVXqpSssI2DP7AgGtqJ7AadKZzTc+ULXMSGMOEybgKqI4ib6eJMrJCsQIO1WR
	dD3Q3TihFOKbjGjknyw+t6VzbMS4QLVNrAL5MAeyQv8mX6OhiDt97LCKSC9KIq6453YvOlPXhQf
	S3BQyX7+GNR/5Zt5BbAoEOQ2CZqnuATw07h+b58dVlWyHZ+2tsMkXkDozb/nWyIt4JfrZfGrpd2
	5OsC7sB5O/H8WGlz5vpf5BYvLv/3vM0IrbhpG11lcgcrnhXROJRZyqM9lHbkFSGHw28Zln8sEQG
	N/mNAi9XWNLCkWM+t3Z3tA1mI0VvXsXHpJNfiGTG7l+wN/kAe0bTg9Pg33TMR3k08e+CPtduRrF
	u7C
X-Received: by 2002:a05:7300:bb0a:b0:38a:45de:f6dc with SMTP id 5a478bee46e88-38a726021famr7229049eec.22.1797593987459;
        Fri, 18 Dec 2026 03:39:47 -0800 (PST)
X-Received: by 2002:a05:7300:bb0a:b0:38a:45de:f6dc with SMTP id 5a478bee46e88-38a726021famr7229011eec.22.1797593986845;
        Fri, 18 Dec 2026 03:39:46 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:46 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 10/15] wifi: ath12k: add QCN9575 cookie and descriptor HAL operations
Date: Fri, 18 Dec 2026 17:09:02 +0530
Message-ID: <20261218113907.2492733-11-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX9rgSa/3J6seO
 JohKRnRysdbVfS4BHQKcbcLhwrNxbQ9+PdPKQ3T4Nn+S/V+YHxWBdiUVBuJZqQVPSf1CoPJHrqg
 Cbkd1+UjED1FqZ6cDWCPQmArGwEfHMA=
X-Proofpoint-GUID: 6npt2SwOlA3SBgryZYoqfkbjfdmKIIwy
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b251b84 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=t2dKXyrxn0FRRF7a5L4A:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX/ULK1IwIPE+A
 MoR8sjZpp8QMT3NqXzt7XQCW7sNXgqcmr3McEc7+1fXvB/Vibci7SJfo3Rgm66GP2YHxy9eWMaW
 QjATXALKo7q4P97ZSLE+9TCHQpTpAFRAk2tj2LIqcFSbtu943smjMlRfD8415aqTGJwBBTDMA50
 1vMkVdGbYqS5loazd6tV2ZIqWDE6KY2T4TCPW2/iS4XbcMan0i5yOwL+atvEY/t0XHU41b1AmYc
 ddiJtLXKmbYU6F3g4f96Ve+1XtKwcQ2WzSS+AYFQS8I0maXR7hp8/vfQjjqLgDhEsmgxVKiHrvl
 o+UH+hADBq4oVyVQBFkqwPRqzMbRx9ZDTJJ08UuqZOEMfaP506mypIjivqPmWhx1pOVoXBHG4zw
 dwBoXUpw23IM26M0JPyla+T78v1j5LSUjouGO84pponzymoyLdywtF0ks40+mgERksuoNMks/6W
 2rKtKKDCWT/31XH4qEQ==
X-Proofpoint-ORIG-GUID: 6npt2SwOlA3SBgryZYoqfkbjfdmKIIwy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_033950_073496_34A37727 
X-CRM114-Status: GOOD (  17.49  )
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

QCN9575 datapath initialization requires REO and TQM hardware cookie
conversion, link-descriptor return-manager selection, REO command-ring
initialization and transmit bank programming.

Add the REO cookie and queue-lookup register offsets, configure TQM cookie
conversion, and implement TCL bank programming. Register the QCN9575 HAL
operations using the shared REO cookie-conversion and 64-bit command-ring
helpers.

Return link descriptors to the CUMAC idle list regardless of the selected
CUMAC device ID. Rename the Wi-Fi 8 return-manager selector to describe
this ownership while preserving its encoded value.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wifi8/hal.c   | 58 +++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/hal.h   | 42 ++++++++++++--
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.c   | 15 +++++
 3 files changed, 111 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.c b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
index f83793acd795..d21ff6ee0544 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
@@ -3,6 +3,7 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 #include "../debug.h"
+#include "../dp.h"
 #include "../hal.h"
 #include "../hif.h"
 #include "hal.h"
@@ -436,3 +437,60 @@ u32 ath12k_wifi8_hal_ce_dst_status_get_length(struct hal_ce_srng_dst_status_desc
 
 	return len;
 }
+
+void ath12k_wifi8_hal_cc_config(struct ath12k_base *ab)
+{
+	u32 cmem_base = ab->qmi.dev_mem[ATH12K_QMI_DEVMEM_CMEM_INDEX].start;
+	u32 tqm2sw_cc_enable1 = HAL_TQM_SW_CC_CFG_TQM2SW0_EN |
+			       HAL_TQM_SW_CC_CFG_TQM2SW1_EN |
+			       HAL_TQM_SW_CC_CFG_TQM2SW2_EN |
+			       HAL_TQM_SW_CC_CFG_TQM2SW3_EN |
+			       HAL_TQM_SW_CC_CFG_TQM2SW4_EN |
+			       HAL_TQM_SW_CC_CFG_TQM2SW5_EN |
+			       HAL_TQM_SW_CC_CFG_TQM2SW6_EN;
+	u32 tqm2sw_cc_enable2 = HAL_TQM_SW_CC_CFG2_TQM2SW7_EN |
+			       HAL_TQM_SW_CC_CFG2_TQM2SW8_EN;
+	u32 tqm_base = HAL_SEQ_WCSS_UMAC_TQM_REG;
+	u32 val;
+
+	if (ath12k_ftm_mode)
+		return;
+
+	ath12k_hal_reo_cc_config(ab);
+
+	/* Enable HW CC for TQM */
+	ath12k_hif_write32(ab, tqm_base + HAL_TQM_SW_COOKIE_CFG0, cmem_base);
+
+	val = u32_encode_bits(ATH12K_CMEM_ADDR_MSB,
+			      HAL_TQM_SW_COOKIE_CFG1_CMEM_BASE_ADDR_MSB) |
+	      u32_encode_bits(ATH12K_CC_PPT_MSB,
+			      HAL_TQM_SW_COOKIE_CFG1_COOKIE_PPT_MSB) |
+	      u32_encode_bits(ATH12K_CC_SPT_MSB,
+			      HAL_TQM_SW_COOKIE_CFG1_COOKIE_SPT_MSB) |
+	      u32_encode_bits(1, HAL_TQM_SW_COOKIE_CFG1_ALIGN);
+
+	ath12k_hif_write32(ab, tqm_base + HAL_TQM_SW_COOKIE_CFG1, val);
+
+	/* Enable conversion complete indication */
+	val = ath12k_hif_read32(ab, tqm_base + HAL_TQM_TX_COMPLETION_MISC_CFG);
+	val |= u32_encode_bits(1, HAL_TQM_TX_COMPLETION_MISC_CFG_RELEASE_PATH_EN) |
+	       u32_encode_bits(1, HAL_TQM_TX_COMPLETION_MISC_CFG_ERR_PATH_EN) |
+	       u32_encode_bits(1, HAL_TQM_TX_COMPLETION_MISC_CFG_CONV_IND_EN);
+	ath12k_hif_write32(ab, tqm_base + HAL_TQM_TX_COMPLETION_MISC_CFG, val);
+
+	val = ath12k_hif_read32(ab, tqm_base + HAL_TQM_SW_CC_CFG);
+	val |= u32_encode_bits(1, HAL_TQM_SW_CC_CFG_GLOBAL_EN) |
+	       tqm2sw_cc_enable1;
+	ath12k_hif_write32(ab, tqm_base + HAL_TQM_SW_CC_CFG, val);
+
+	val = ath12k_hif_read32(ab, tqm_base + HAL_TQM_SW_CC_CFG2);
+	val |= tqm2sw_cc_enable2;
+
+	ath12k_hif_write32(ab, tqm_base + HAL_TQM_SW_CC_CFG2, val);
+}
+
+void ath12k_wifi8_hal_tx_configure_bank_register(struct ath12k_base *ab,
+						 u32 bank_config, u8 bank_id)
+{
+	ath12k_hif_write32(ab, HAL_TCL_SW_CONFIG_BANK_ADDR + 4 * bank_id, bank_config);
+}
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.h b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
index 6bbc0f54e60e..565d039b9651 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
@@ -25,6 +25,8 @@
 #define HAL_SEQ_WCSS_UMAC_WBM_REG		0x00f04000
 #define HAL_SEQ_WCSS_UMAC_TQM_REG		0x00f08000
 
+#define HAL_TCL_SW_CONFIG_BANK_ADDR		0x00f130e0
+
 /* SW2TCL(x) R2 ring pointers (head/tail) address */
 #define HAL_TCL1_RING_HP			0x00004000
 #define HAL_TCL1_RING_TP			0x00004004
@@ -51,6 +53,34 @@
 #define HAL_TQM2SW0_RELEASE_RING_BASE_LSB	0x0000073c
 #define HAL_TQM2SW1_RELEASE_RING_BASE_LSB	0x000007b4
 
+/* TQM cookie config */
+#define HAL_TQM_SW_CC_CFG					0x00001220
+#define HAL_TQM_SW_CC_CFG_TQM2SW0_EN				BIT(1)
+#define HAL_TQM_SW_CC_CFG_TQM2SW1_EN				BIT(2)
+#define HAL_TQM_SW_CC_CFG_TQM2SW2_EN				BIT(3)
+#define HAL_TQM_SW_CC_CFG_TQM2SW3_EN				BIT(4)
+#define HAL_TQM_SW_CC_CFG_TQM2SW4_EN				BIT(5)
+#define HAL_TQM_SW_CC_CFG_TQM2SW5_EN				BIT(6)
+#define HAL_TQM_SW_CC_CFG_TQM2SW6_EN				BIT(7)
+#define HAL_TQM_SW_CC_CFG_GLOBAL_EN				BIT(8)
+
+#define HAL_TQM_SW_CC_CFG2					0x00001224
+#define HAL_TQM_SW_CC_CFG2_TQM2SW7_EN				BIT(0)
+#define HAL_TQM_SW_CC_CFG2_TQM2SW8_EN				BIT(1)
+
+#define HAL_TQM_TX_COMPLETION_MISC_CFG				0x00001310
+#define HAL_TQM_TX_COMPLETION_MISC_CFG_RELEASE_PATH_EN		BIT(0)
+#define HAL_TQM_TX_COMPLETION_MISC_CFG_ERR_PATH_EN		BIT(1)
+#define HAL_TQM_TX_COMPLETION_MISC_CFG_CONV_IND_EN		BIT(3)
+
+#define HAL_TQM_SW_COOKIE_CFG0					0x00001314
+
+#define HAL_TQM_SW_COOKIE_CFG1					0x00001318
+#define HAL_TQM_SW_COOKIE_CFG1_CMEM_BASE_ADDR_MSB		GENMASK(7, 0)
+#define HAL_TQM_SW_COOKIE_CFG1_COOKIE_PPT_MSB			GENMASK(12, 8)
+#define HAL_TQM_SW_COOKIE_CFG1_COOKIE_SPT_MSB			GENMASK(17, 13)
+#define HAL_TQM_SW_COOKIE_CFG1_ALIGN				BIT(18)
+
 /* Ring size masks */
 #define HAL_TCL_STATUS_RING_BASE_MSB_RING_SIZE		GENMASK(15, 0)
 #define HAL_TX_EXCEPTION_RING_BASE_MSB_RING_SIZE	GENMASK(15, 0)
@@ -144,6 +174,7 @@
 #define HAL_REO1_RING_PRDR_INT_SETUP_BATCH_COUNTER_THOLD GENMASK(14, 0)
 #define HAL_REO1_RING_MSI1_BASE_MSB_MSI1_ENABLE		BIT(8)
 #define HAL_REO1_RING_MSI1_BASE_MSB_ADDR		GENMASK(7, 0)
+
 #define HAL_REO_REO2SW1_RING_BASE_MSB_RING_SIZE	GENMASK(19, 0)
 #define HAL_REO_REO2SW6_RING_BASE_MSB_RING_SIZE	GENMASK(19, 0)
 #define HAL_REO_SW2REO_RING_BASE_MSB_RING_SIZE		GENMASK(15, 0)
@@ -173,9 +204,8 @@
  * enum hal_wifi8_rx_buf_return_buf_manager - manager for returned rx buffers
  *
  * @HAL_RX_BUF_RBM_WBM_IDLE_BUF_LIST: Buffer returned to WBM idle buffer list
- * @HAL_RX_BUF_RBM_WBM_DEV0_IDLE_DESC_LIST: Descriptor returned to WBM idle
- *	descriptor list, where the device 0 WBM is chosen in case of a
- *	multi-device config
+ * @HAL_RX_BUF_RBM_WBM_IDLE_DESC_LIST: Descriptor returned to the CUMAC WBM
+ *	idle descriptor list, independent of the selected CUMAC device ID
  * @HAL_RX_BUF_RBM_FW_CHIP1_BM: Buffer returned to chip 1 FW
  * @HAL_RX_BUF_RBM_FW_CHIP2_BM: Buffer returned to chip 2 FW
  * @HAL_RX_BUF_RBM_FW_CHIP0_BM: Buffer returned to chip 0 FW
@@ -198,7 +228,7 @@
  */
 enum hal_wifi8_rx_buf_return_buf_manager {
 	HAL_RX_BUF_RBM_WBM_IDLE_BUF_LIST,
-	HAL_RX_BUF_RBM_WBM_DEV0_IDLE_DESC_LIST,
+	HAL_RX_BUF_RBM_WBM_IDLE_DESC_LIST,
 	HAL_RX_BUF_RBM_FW_CHIP1_BM,
 	HAL_RX_BUF_RBM_FW_CHIP2_BM,
 	HAL_RX_BUF_RBM_FW_CHIP0_BM,
@@ -238,4 +268,8 @@ void ath12k_wifi8_hal_ce_dst_set_desc(struct hal_ce_srng_dest_desc *desc,
 u32
 ath12k_wifi8_hal_ce_dst_status_get_length(struct hal_ce_srng_dst_status_desc *desc);
 
+void ath12k_wifi8_hal_cc_config(struct ath12k_base *ab);
+void ath12k_wifi8_hal_tx_configure_bank_register(struct ath12k_base *ab, u32 bank_config,
+						 u8 bank_id);
+
 #endif /* ATH12K_WIFI8_HAL_H */
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
index 9ab8d9d0cd68..f5c3da39fac2 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
@@ -183,6 +183,12 @@ const struct ath12k_hw_regs qcn9575_regs = {
 
 	/* REO DEST ring address */
 	.reo2_ring_base = 0x000008c0,
+	.reo1_sw_cookie_cfg0 = 0x0000006c,
+	.reo1_sw_cookie_cfg1 = 0x00000070,
+	.reo1_qdesc_lut_base0 = 0x00000074,
+	.reo1_qdesc_lut_base1 = 0x00000078,
+	.reo1_qdesc_addr = 0x0000007c,
+	.reo1_qdesc_max_peerid = 0x00000088,
 	.reo1_ring_base_lsb = 0x00000848,
 	.reo1_ring_base_msb = 0x0000084c,
 	.reo1_ring_id = 0x00000850,
@@ -339,6 +345,11 @@ static int ath12k_hal_srng_create_config_qcn9575(struct ath12k_hal *hal)
 	return 0;
 }
 
+static u8 ath12k_wifi8_hal_get_idle_link_rbm(struct ath12k_hal *hal)
+{
+	return HAL_RX_BUF_RBM_WBM_IDLE_DESC_LIST;
+}
+
 const struct hal_ops hal_qcn9575_ops = {
 	.create_srng_config = ath12k_hal_srng_create_config_qcn9575,
 	.ce_dst_setup = ath12k_wifi8_hal_ce_dst_setup,
@@ -351,6 +362,10 @@ const struct hal_ops hal_qcn9575_ops = {
 	.ce_src_set_desc = ath12k_wifi8_hal_ce_src_set_desc,
 	.ce_dst_set_desc = ath12k_wifi8_hal_ce_dst_set_desc,
 	.ce_dst_status_get_length = ath12k_wifi8_hal_ce_dst_status_get_length,
+	.cc_config = ath12k_wifi8_hal_cc_config,
+	.get_idle_link_rbm = ath12k_wifi8_hal_get_idle_link_rbm,
+	.reo_init_cmd_ring = ath12k_hal_reo_init_cmd_ring_tlv64,
+	.tx_configure_bank_register = ath12k_wifi8_hal_tx_configure_bank_register,
 };
 
 const struct ath12k_hw_hal_params qcn9575_hal_params = {

