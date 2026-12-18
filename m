Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77949606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nyz/b5Ws;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ntbQFIUx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zjf7gxDT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dboqn4aDuJsKgWLSNCZ/uvJ7GbEEPyP4QcV250+4Dqo=; b=nyz/b5Ws518C8K
	1R+dL+GZfRf6rsXIL2shVHdLud8jcwByEI+ZFyo8xPi+28l0Cbk439ZoYldNEy70FWPzv8lAu3J21
	2E1ms/y1mgF4Z+fO53DRJlIeZGS6O1GBv+uPjf1RKAadxYFdJfbrkZCCzpRD8zitF3/0jfuA1TwWw
	Pc54kAm5npnIdt0I5QFGEG04s4eRpNde8r72dPC0ZBrkqXvpGDWUGgtVE5fy0I98aFdN/YiUvJbsJ
	RHQBLR0doNycLzzwdmmb0xUFeW3r41F6szhuubdNVXLqSTtQAFqufdSj93AN4C5fYcIP2dcgkMqFc
	neNtuq1AMuIgs3uQTToA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWKA-00000002Cxr-2sOe;
	Fri, 18 Dec 2026 11:40:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJu-00000002CVV-12Ga
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:40:29 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7xg479595
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dboqn4aDuJs
	KgWLSNCZ/uvJ7GbEEPyP4QcV250+4Dqo=; b=ntbQFIUxl+QEySsobRB9G76YbZd
	ARJ8uc1q4YETbl5JqKyb+ucPXi1K/v0FYpwUr0plEc8+ZCouo7j95g3NTznB5MoK
	qbVHNnjeimST17zMePA2mhbkkYqE5+7fVjrKEqOjxPDGALT4egx3Rrfk12TYz6lA
	ndPUaSjhNP421hMw7INv7TJOpl97E01VrwLOWbhpGLUbn7z97j8IVIwi5C56NKs1
	Uooy64qcc9EzCcLL/W4EAtY339Mee/myhzV/eoWhzanh0YkcN3cuJFhfiFxR6hFo
	mXFkhS7e/vljL7z2t16BZEyJU5soD/V14yVDdtlEJjzlHZLn11ozGq5cElQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbfeg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:56 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2266183eec.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593996; x=1798198796; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dboqn4aDuJsKgWLSNCZ/uvJ7GbEEPyP4QcV250+4Dqo=;
        b=Zjf7gxDT9T9ystddDlSbGgFJKm68ibKLeQiO3DvJa3wS36DA/zRtCCbnyjs9pr7byZ
         mRR//KQsDtTlDI2wthDQ5eoJpO0A+3ksLtB+OhhzGuH8RtyetVn8t63K+KOWP5gBJ8tV
         7ljBUaVVJoK3kmpeV0vgqnZidRocCLATZtaqRgTjK3kibq9/xYGMfHmLQmovRAfwhhZn
         93LJ+bzSgYeUpZCpYVPl6AKAkgl4xwTbdikoqKuZalVKeMG2WXLQaXihXV/+NVb+lDMV
         Oys79Jahud8igu2gzF4VR5TQpKXl22m6sqZh2WnTEp+090xpBBUMA0lBAgv6dIu8UrCD
         NB2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593996; x=1798198796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dboqn4aDuJsKgWLSNCZ/uvJ7GbEEPyP4QcV250+4Dqo=;
        b=oaV0q0SPIw1r7gMTXszD3gZ3/VE04iArKkRy5lVdNCQFgb+hHdoepHLNgul0Bfk9yK
         msb4AxuAntP3gZ5rRjtMCuZFIJ6NPhcz11/dQwQByuJM6AM2NYz9WNvCjAXA4C0kLfE+
         OH2LAQsw2w6d9B1nIwjnhccydn7nBwBVl0xoA1D+GTX487Hsg7AWX5lF/AEssX+eVD0W
         P3LN5WQFTe4h/l5N2cK/hzApguC6oyAiMSwWyMldTZYjQyyTzkjOHKiBhEFAJGeKxoop
         ZoqczAHTa8MRU1mPeYady4Aae0Ga1Fd5D/3seQ40qDlYOWXQJnFstmOlxyyY6D24Yb6m
         vG1g==
X-Gm-Message-State: AB4q+uEz3slcA6ESFxlkncs4JtH4myQIFLmLVCqaU6e5CE+ulCDuktz2
	t6t6Co3W+3Y9t5N0gIm5lRR684AzZP6lbIJHkJDVSrU7nykDIFX3qe3gexYaNsYxX1wcYDHMDlD
	dxZ807DS36FjUdeN/4KAfMJ8CX1ejiWjGisS+ETMvesZku6xOQ5PFvu0SZsuvx74PkTZD+AI5
X-Gm-Gg: AZFdTZciUTPfQ1wXIVzf2fmp723YA2srRBAkUppuOT5AiUlpy/IRK+eDMK3adxEx8Vz
	mu/Wm1Xc9LeGWgRhrsSV1+X3Xt/cuAxa778+H7FWtsWJW2aKrtzuKY5NyISDuz7kbcfS/fRyli/
	xwW/GbN57veHyndAjTnhL1Tmf2yia+j7uoPpRh5zD0oyUxZMEUCYmXZsrxYuruRTcWQiW6jkNc+
	pxRkxhFKoUdIgmdu0t4Nkjv31ydO1EYMIIIpt38ZGOgUFVIUxKqpdNXhCHGI18gaTsH409+rYxn
	6Od142TXP6B0dYbD6jCYpHOJiC9j4CAqWH+DhMT578i0+G5GLOj4QExjWB25TjDE0y82XgvmOWN
	pgG7Tqo+vyA9mBea4dmXPBPPxVEWtQ5ogXnBG86GffMysoIxoDPMfJt5WXqPVenRM4Q4lsiG8iq
	9jJGxZ76J+xs4CHHvabXKKYvnb/Wouc8SJ8CuLHf/0pGr9ONz+1Jlxg6QU8lfdc9vVBhc8LfKIE
	GRB
X-Received: by 2002:a05:7300:7fac:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38a8823f68amr1710867eec.30.1797593995404;
        Fri, 18 Dec 2026 03:39:55 -0800 (PST)
X-Received: by 2002:a05:7300:7fac:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38a8823f68amr1710829eec.30.1797593994637;
        Fri, 18 Dec 2026 03:39:54 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:54 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 13/15] wifi: ath12k: select the QCN9575 compact RX descriptor layout
Date: Fri, 18 Dec 2026 17:09:05 +0530
Message-ID: <20261218113907.2492733-14-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX+Ev42JHtwzAb
 RoIZP3Rbrrnlm5tQg0Hpkbf/Hb57SS/RynXTPNpUod07Q/nw6z7Jn2qya4VzQWh2MxfivCLkbi0
 Xody1c+xkPrE85tNP4JvCVQCaf0jgflmFQO8KFsomNRsZRp45P2bZlVRReGsXfy8stJvsvEsJZe
 a9XzCP0rlhOhfMSJu3Pq1/Xt9carccwyoCcQDDuhkqhGGKzCkiJalc+1ywngp7Kr8NVKzBGJfkE
 hSw/gus5ActS5cX9y94psiDzUZ92FNG9TiB9A2rYXu2F4rbrbMWJSkm82Bwl1aPXIH8/Pg6HWZC
 mkeXv/xsgpWl27lQkkjOmERkmzC0WrIUKSSQ2QmqrhVZc60GqhpfZmuoolAbJuSf96tCQfyrPYs
 ZinXOIw9R2kHFrKazk7lq6I1JHdb2dg/kaVpO7HejP3cxPRz6xo1pAzkd4LbPfwkV/YjewNVSN0
 GJ2Mzgdaocr6M6GCEzg==
X-Proofpoint-ORIG-GUID: E9yEI9D3RJ5h23LmqkekAZhncdXO_L37
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b251b8c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=Wp4EDPKZOxQ-2j8xvjsA:9 a=FJplFmu-bi3v9FsC:21 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX+XLfXflQH1Ao
 iNaihSrBLIfpW5Efv89MRNQuMDwTdzLpGmo+kIcgvc6XAVUcINRnV9eeWNUMT4DttSmDG4f11FH
 3gg4IDfhpLszKpI6Opd/shu3VPF7CtA=
X-Proofpoint-GUID: E9yEI9D3RJ5h23LmqkekAZhncdXO_L37
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_034018_513083_A52E5183 
X-CRM114-Status: GOOD (  22.28  )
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

QCN9575 supports compact receive descriptors containing selected words
from the MPDU-start and MSDU-end hardware layouts. Datapath setup needs
the corresponding descriptor size for receive-buffer configuration.

Define the final QCN9575 compact receive descriptor structures together
with the MPDU-start and MSDU-end word-selection masks that determine
their layout. Select their size through the hardware version table during
ath12k_wifi8_hal_init(). Include only the compact layout used by datapath
setup; omit the unused full hardware layouts. Store the compact layout
directly in struct hal_rx_desc without a single-member union.
Preserve the field descriptions as reference for the non-compact
hardware layout, including fields omitted from the compact descriptor.
The word-selection masks and compact structures define which fields
are available to datapath code.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wifi8/hal.c   |   3 +
 .../wireless/ath/ath12k/wifi8/hal_rx_desc.h   | 355 ++++++++++++++++++
 2 files changed, 358 insertions(+)
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_rx_desc.h

diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.c b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
index f3278e2f804f..ec96ca372cda 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
@@ -9,6 +9,7 @@
 #include "hal.h"
 #include "hal_desc.h"
 #include "hal_qcn9575.h"
+#include "hal_rx_desc.h"
 
 static const struct ath12k_hal_rdi_mapping qcn9575_rdi_mapping[HAL_WIFI8_RDI_MAP_SIZE] = {
 	{ DESTINATION_RING_CTRL_SW0,    SOURCE_RING_CTRL_DATA },    /* 0 - DP ERR */
@@ -55,6 +56,7 @@ static const struct ath12k_hw_version_map ath12k_wifi8_hw_ver_map[] = {
 		.hw_regs = &qcn9575_regs,
 		.hal_ops = &hal_qcn9575_ops,
 		.hal_params = &qcn9575_hal_params,
+		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9575_compact),
 		.rdi_mapping = qcn9575_rdi_mapping,
 	},
 };
@@ -69,6 +71,7 @@ void ath12k_wifi8_hal_init(struct ath12k_base *ab)
 	hal->regs = ath12k_wifi8_hw_ver_map[hw_rev].hw_regs;
 	hal->ops = ath12k_wifi8_hw_ver_map[hw_rev].hal_ops;
 	hal->hal_params = ath12k_wifi8_hw_ver_map[hw_rev].hal_params;
+	hal->hal_desc_sz = ath12k_wifi8_hw_ver_map[hw_rev].hal_desc_sz;
 	hal->rdi_mapping = ath12k_wifi8_hw_ver_map[hw_rev].rdi_mapping;
 }
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_rx_desc.h b/drivers/net/wireless/ath/ath12k/wifi8/hal_rx_desc.h
new file mode 100644
index 000000000000..b088fb793581
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_rx_desc.h
@@ -0,0 +1,355 @@
+/* SPDX-License-Identifier: BSD-3-Clause-Clear */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef ATH12K_WIFI8_HAL_RX_DESC_H
+#define ATH12K_WIFI8_HAL_RX_DESC_H
+
+/* QCN9575 RXDMA selects MPDU-start words in 64-bit groups. */
+#define QCN9575_MPDU_START_SELECT_PN_31_0			BIT(2)
+#define QCN9575_MPDU_START_SELECT_PN_95_32			BIT(3)
+#define QCN9575_MPDU_START_SELECT_INFO2				BIT(5)
+#define QCN9575_MPDU_START_SELECT_PEER_MDATA			BIT(6)
+#define QCN9575_MPDU_START_SELECT_INFO4_INFO5			BIT(7)
+#define QCN9575_MPDU_START_SELECT_FRAME_CTRL_DURATION_ADDR1_31_0	BIT(8)
+#define QCN9575_MPDU_START_SELECT_ADDR2_47_0_ADDR1_47_32	BIT(9)
+#define QCN9575_MPDU_START_SELECT_ADDR3_47_0_SEQ_CTRL		BIT(10)
+#define QCN9575_MPDU_START_SELECT_ADDR4_47_0_QOS_CTRL		BIT(11)
+
+#define QCN9575_MPDU_START_WMASK (QCN9575_MPDU_START_SELECT_PN_31_0 |		\
+		QCN9575_MPDU_START_SELECT_PN_95_32 |			\
+		QCN9575_MPDU_START_SELECT_INFO2 |			\
+		QCN9575_MPDU_START_SELECT_PEER_MDATA |			\
+		QCN9575_MPDU_START_SELECT_INFO4_INFO5 |			\
+		QCN9575_MPDU_START_SELECT_FRAME_CTRL_DURATION_ADDR1_31_0 |	\
+		QCN9575_MPDU_START_SELECT_ADDR2_47_0_ADDR1_47_32 |	\
+		QCN9575_MPDU_START_SELECT_ADDR3_47_0_SEQ_CTRL |		\
+		QCN9575_MPDU_START_SELECT_ADDR4_47_0_QOS_CTRL)
+
+/*
+ * rx_mpdu_start_qcn9575_compact is determined by QCN9575_MPDU_START_WMASK.
+ * If the mask value changes, the structure must also change.
+ */
+struct rx_mpdu_start_qcn9575_compact {
+	__le32 rsvd0;
+	__le32 pn[3];
+	__le32 info2;
+	__le32 rsvd1;
+	__le32 peer_meta_data;
+	__le32 rsvd2;
+	__le32 info4;
+	__le32 info5;
+	__le16 frame_ctrl;
+	__le16 duration;
+	u8 addr1[ETH_ALEN];
+	u8 addr2[ETH_ALEN];
+	u8 addr3[ETH_ALEN];
+	__le16 seq_ctrl;
+	u8 addr4[ETH_ALEN];
+	__le16 qos_ctrl;
+} __packed;
+
+/*
+ * rx_mpdu_start
+ *
+ * reo_destination_indication
+ *		The Rx Destination Indicator (RDI) used to select a REO
+ *		destination after MPDU-level reordering.
+ *
+ * lmac_peer_id_msb
+ *
+ *		If use_flow_id_toeplitz_clfy is set and lmac_peer_id_msb
+ *		is 2'b00, Rx OLE uses a REO destination indication of {1'b1,
+ *		hash[3:0]} using the chosen Toeplitz hash from Common Parser
+ *		if flow search fails.
+ *		If use_flow_id_toeplitz_clfy is set and lmac_peer_id_msb
+ *		is not 2'b00, Rx OLE uses a REO destination indication of
+ *		{lmac_peer_id_msb, hash[2:0]} using the chosen Toeplitz
+ *		hash from Common Parser if flow search fails.
+ *
+ * use_flow_id_toeplitz_clfy
+ *		Indication to Rx OLE to enable REO destination routing based
+ *		on the chosen Toeplitz hash from Common Parser, in case
+ *		flow search fails
+ *
+ * pkt_selection_fp_ucast_data
+ *		Filter pass Unicast data frame routing selection
+ *
+ * pkt_selection_fp_mcast_data
+ *		Filter pass Multicast data frame routing selection
+ *
+ * pkt_selection_fp_ctrl_bar
+ *		Filter pass BAR frame routing selection
+ *
+ * rxdma0_src_ring_selection
+ *		Field only valid when for the received frame type the corresponding
+ *		pkt_selection_fp_... bit is set
+ *
+ * rxdma0_dst_ring_selection
+ *		Field only valid when for the received frame type the corresponding
+ *		pkt_selection_fp_... bit is set
+ *
+ * mcast_echo_drop_enable
+ *		If set, multicast echo check shall be performed by RXOLE
+ *
+ * wds_learning_detect_en
+ *		If set, WDS learning detection is enabled
+ *
+ * intrabss_check_en
+ *		If set, intra-BSS routing detection is enabled
+ *
+ * receive_queue_number
+ *		Indicates the MPDU queue ID to which this MPDU link
+ *		descriptor belongs.
+ *
+ * pre_delim_err_warning
+ *		Indicates that a delimiter FCS error was found in between the
+ *		previous MPDU and this MPDU.
+ *
+ * first_delim_err
+ *		Indicates that the first delimiter had a FCS failure.
+ *
+ * pn
+ *		The PN number.
+ *
+ * epd_en
+ *		If set use EPD instead of LPD
+ *
+ * all_frames_shall_be_encrypted
+ *		When set, all frames shall be encrypted.
+ *
+ * encrypt_type
+ *		Indicates type of decrypt cipher used.
+ *
+ * mesh_sta
+ *
+ * bssid_hit
+ *		When set, the BSSID of the incoming frame matched one of
+ *		the 8 BSSID register values
+ *
+ * bssid_number
+ *		Field only valid when bssid_hit is set.
+ *
+ * tid
+ *		Field only valid when mpdu_qos_control_valid is set
+ *
+ * peer_meta_data
+ *		Meta data that SW has programmed in the Peer table entry.
+ */
+
+/* QCN9575 RXDMA selects MSDU-end words in 64-bit groups. */
+#define QCN9575_MSDU_END_SELECT_MSDU_END_TAG			BIT(0)
+#define QCN9575_MSDU_END_SELECT_SA_SW_PER_ID_INFO5_INFO6_DA_ID	BIT(6)
+#define QCN9575_MSDU_END_SELECT_INFO7_FSE_METADATA		BIT(7)
+#define QCN9575_MSDU_END_SELECT_CCE_MDATA_TCP_UDP_CSUM_INFO8_IP_LEN	BIT(8)
+#define QCN9575_MSDU_END_SELECT_INFO11_INFO12			BIT(10)
+#define QCN9575_MSDU_END_SELECT_INFO13_AND_PHY_MDATA	BIT(12)
+#define QCN9575_MSDU_END_SELECT_INFO14_INFO15			BIT(16)
+
+#define QCN9575_MSDU_END_WMASK (QCN9575_MSDU_END_SELECT_MSDU_END_TAG |		\
+		QCN9575_MSDU_END_SELECT_SA_SW_PER_ID_INFO5_INFO6_DA_ID |	\
+		QCN9575_MSDU_END_SELECT_INFO7_FSE_METADATA |			\
+		QCN9575_MSDU_END_SELECT_CCE_MDATA_TCP_UDP_CSUM_INFO8_IP_LEN |	\
+		QCN9575_MSDU_END_SELECT_INFO11_INFO12 |				\
+		QCN9575_MSDU_END_SELECT_INFO13_AND_PHY_MDATA |		\
+		QCN9575_MSDU_END_SELECT_INFO14_INFO15)
+
+/*
+ * rx_msdu_end_qcn9575_compact is determined by QCN9575_MSDU_END_WMASK.
+ * If the mask value changes, the structure must also change.
+ */
+struct rx_msdu_end_qcn9575_compact {
+	__le64 msdu_end_tag;
+	__le16 sa_sw_peer_id;
+	__le16 info5;
+	__le16 info6;
+	__le16 da_idx_or_sw_peer_id;
+	__le32 info7;
+	__le32 fse_metadata;
+	__le16 cce_metadata;
+	__le16 rsvd_0;
+	__le16 info8;
+	__le16 rsvd_1;
+	__le32 info11;
+	__le32 info12;
+	__le32 info13;
+	__le32 phy_meta_data;
+	__le32 info14;
+	__le32 info15;
+} __packed;
+
+/*
+ * rx_msdu_end
+ *
+ * rxpcu_mpdu_filter_in_category
+ *		Field indicates what the reason was that this mpdu frame
+ *		was allowed to come into the receive path by rxpcu.
+ *
+ * sw_frame_group_id
+ *		SW processes frames based on certain classifications.
+ *
+ * ip_hdr_cksum
+ *		This can include the IP header checksum or the pseudo
+ *		header checksum used by TCP/UDP checksum.
+ *
+ * reported_mpdu_length
+ *		MPDU length before decapsulation. Only valid when first_msdu is set.
+ *
+ * cumulative_l3_checksum
+ *		FISA: IP header checksum including the total MSDU length
+ *		that is part of this flow aggregated so far.
+ *
+ * rule_indication
+ *		Bitmap indicating which rules have matched.
+ *
+ * ipv6_options_crc
+ *		32 bit CRC computed out of IP v6 extension headers.
+ *
+ * l3_type
+ *		The 16-bit type value indicating the type of L3 layer.
+ *
+ * tcp_seq_number
+ *		TCP sequence number.
+ *
+ * tcp_ack_number
+ *		TCP acknowledgment number.
+ *
+ * window_size
+ *		TCP receive window size.
+ *
+ * sa_sw_peer_id
+ *		sw_peer_id from the address search entry corresponding to the
+ *		source address of the MSDU.
+ *
+ * to_ds
+ *		Set if the to DS bit is set in the frame control.
+ *
+ * tid
+ *		TID field in the QoS control field
+ *
+ * da_is_mcbc
+ *		Field only valid if da_is_valid is set. Indicates the DA address
+ *		was a Multicast or Broadcast address.
+ *
+ * l3_header_padding
+ *		Number of bytes padded to make sure that the L3 header will
+ *		always start on a Dword boundary.
+ *
+ * first_msdu
+ *		Indicates the first MSDU of A-MSDU.
+ *
+ * last_msdu
+ *		Indicates the last MSDU of the A-MSDU.
+ *
+ * fr_ds
+ *		Set if the from DS bit is set in the frame control.
+ *
+ * da_idx_or_sw_peer_id
+ *		Offset in the address table matching the MAC destination address
+ *		or sw_peer_id from the corresponding address search entry.
+ *
+ * fse_metadata
+ *		FSE related meta data.
+ *
+ * cce_metadata
+ *		CCE related meta data.
+ *
+ * tcp_udp_chksum
+ *		The value of the computed TCP/UDP checksum.
+ *
+ * flow_idx_timeout
+ *		Indicates an unsuccessful flow search due to timeout.
+ *
+ * flow_idx_invalid
+ *		flow id is not valid.
+ *
+ * msdu_length
+ *		MSDU length in bytes after decapsulation.
+ *
+ * decap_type
+ *		Indicates the format after decapsulation.
+ *
+ * ipv4_proto
+ *		Set if L2 layer indicates IPv4 protocol.
+ *
+ * ipv6_proto
+ *		Set if L2 layer indicates IPv6 protocol.
+ *
+ * mesh_control_present
+ *		When set, this MSDU includes the 'Mesh Control' field
+ *
+ * user_rssi
+ *		RSSI for this user
+ *
+ * pkt_type
+ *		Values are defined in enum %RX_MSDU_START_PKT_TYPE_*.
+ *
+ * sgi
+ *		Field only valid when pkt type is HT, VHT or HE.
+ *
+ * rate_mcs
+ *		MCS Rate used.
+ *
+ * receive_bandwidth
+ *		Full receive Bandwidth.
+ *
+ * mimo_ss_bitmap
+ *		Bitmap indicating spatial streams used for this STA.
+ *
+ * a_msdu_error
+ *		Set if the number of MSDUs in A-MSDU is above a threshold or if
+ *		the size of the MSDU is invalid.
+ *
+ * overflow_err
+ *		RXPCU Receive FIFO ran out of space to receive the full MPDU.
+ *
+ * mpdu_length_err
+ *		Set by RXPCU if the expected MPDU length does not correspond
+ *		with the actually received number of bytes in the MPDU.
+ *
+ * tcp_udp_chksum_fail
+ *		Indicates that the computed checksum did not match the
+ *		checksum in the TCP/UDP header.
+ *
+ * ip_chksum_fail
+ *		Indicates that the computed checksum did not match the
+ *		checksum in the IP header.
+ *
+ * tkip_mic_err
+ *		Indicates that the MPDU Michael integrity check failed
+ *
+ * decrypt_err
+ *		Indicates that the MPDU decrypt integrity check failed
+ *
+ * fcs_err
+ *		Indicates that the MPDU FCS check failed
+ *
+ * decrypt_status_code
+ *		Field provides insight into the decryption performed.
+ *
+ * msdu_done
+ *		When set, indicates that the RX packet data, RX header data, RX
+ *		PPDU start descriptor, RX MPDU start/end descriptor, RX MSDU
+ *		start/end descriptors and RX Attention descriptor are all
+ *		valid.  This bit must be in the last octet of the descriptor.
+ *
+ * phy_meta_data
+ *		SW programmed Meta data provided by the PHY.
+ *
+ * toeplitz_hash_2_or_4
+ *		Toeplitz hash over 2-tuple or 4-tuple IPv4/IPv6 addresses
+ *		and ports used for hash-based REO routing.
+ */
+
+struct hal_rx_desc_qcn9575_compact {
+	struct rx_msdu_end_qcn9575_compact msdu_end;
+	struct rx_mpdu_start_qcn9575_compact mpdu_start;
+	u8 msdu_payload[];
+} __packed;
+
+struct hal_rx_desc {
+	struct hal_rx_desc_qcn9575_compact qcn9575_compact;
+} __packed;
+
+#endif /* ATH12K_WIFI8_HAL_RX_DESC_H */

