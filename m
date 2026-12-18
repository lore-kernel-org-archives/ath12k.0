Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF659606A32E
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L8kwj0gF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LsP2hGsN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hERKhCaH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O906jKDnGtCn9VtKKvbCu4tmUCAbVWT+hYCOAfzhtFY=; b=L8kwj0gFMrRBui
	Iq3XwUg1sRVz1bpYccjrvLbHfBgfMptLJocJw/qR5RbBUwQFR82k44nlhg8XmEfLy/podxEx96b0R
	VYP3op3JOCLkBvO77mdiJFZMBrOmE53vjQyF3Aqt6vFX94Y3byF+38kt7uRnxuTR2VEkxveTBvpBA
	xnuFIjIphEoIw/wiKekWXWNUUUCVULt1FdjXXux/ELm9FCbnD6sLmdtQytmV6rX13SBIcyxN18ev6
	27VrXmu50hJNOI7ng/BbTxH0xvaNEdXydGVDpWf4zu6SB2AWz80nTiYkadhOZM1j/zHc69PHZgRz0
	58t9r7qe/O3F4iwOiejQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJg-00000002CYA-2ayj;
	Fri, 18 Dec 2026 11:40:04 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJC-00000002CQH-0p5U
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:39:46 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q766479558
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=O906jKDnGtC
	n9VtKKvbCu4tmUCAbVWT+hYCOAfzhtFY=; b=LsP2hGsNEEHfSJ8j/fY3YHP0LAX
	MQ1n/XCAkrOtuaEA+6pWV1GLSYIGd2YOzp0bynHaAkA6KTjO1CMt/OIUuKgiodrl
	ZdMjdFqVzcnICuw2eVihgkq91En2xuZdy9CcatSBpkjEqdHpxNdvY6yHD5XrnGX5
	J07A61fUFTbIHR1S7tjjInRFc29yZKQj5GbtN+/kVLT9hfWWzTQThAfG/hZdJgjj
	kDaz1SNKb98lKJ9XzkGQlS4Z1apeaoZMjIP1PYhwpQm+mRID0wJU8tgSR3sT4Oe3
	gBeDwXNM+/Ny2bPGxhZlPyMWdg2RDu5o132ukz1yJPDUZKAOYtKpN4CGq1g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbfbs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:33 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so1797071eec.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593972; x=1798198772; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O906jKDnGtCn9VtKKvbCu4tmUCAbVWT+hYCOAfzhtFY=;
        b=hERKhCaHBCNoRjSW+MZYAeNcJanPqsj62N5GwejiQZkFE4i+lfXE7P+A/CaGNW1FC2
         cWNLDOyRTv2CPJWwlSbRkWeABYD6H8zStUTboxGdG4GzzodJtI9pPcjCsvC26UIoawKA
         q3WUzRo/jsd+z9spGbltJ618Cy06QtJzsYYp756pm9C/uj/eHgoQpTkFoU7xY2RxRNC9
         UcC4eOXKDR40MiIuPne3voozgbXSDZDQ1mGxlJ9OYT4Mf2cb8AjaQorowQATv05dr1Sy
         wwabXw5elrjnsg/HeYRZC/UJqom4p1EgoueIzDN8Ub65wpHh/hOpl/wDvvgykCG38XS6
         EBCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593972; x=1798198772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O906jKDnGtCn9VtKKvbCu4tmUCAbVWT+hYCOAfzhtFY=;
        b=i9sV1NEPYes40r7JJHOy4y1n1x65ill21P4jWicySDFGZLQNT+nTnUn8AG8FKaejdB
         SnDQJw1Lm5yP6MFbyznEoyGiXDQLxQJsF+ZBFKRWyq8B6RW+xy9BpT0hMGN4+OcNh/5a
         nq+oJRSDUZHHG447pRSf6RVYIlT2XBsI1gW9RuRkL5VOVZzsRi2hVQiC/J8RMxs+Jeog
         kLqgRb0RPzWXBBjw76dJn7NB3aaaHHVq6ib4o7dD9iYX92mooYBPah27bEmOIMe27bjZ
         csiRjUfHH5B9TqQxlKW/jzN0WgzD9g56zWrQOrJMme18t1A60NSs1sgnnennAL4axYE4
         +Wuw==
X-Gm-Message-State: AB4q+uGlYOHMwLfu/Z91UZenfNTQQsWIx3yyHagfUpnxyE1wW0v21rw3
	CBcBU9tGb9T0vkUJjKTrHcK+klbUeQL0dRQp70PICDGcYdAdt8+qZCNlm/sOQTkgqmJ5bnhlrQK
	Kt48jTOev4lks2nqaTpgpYUAJ5CMY1WijLZk/ehCP0kGtf1eQBCPzDUVI0keUexxqc83IqMsJ
X-Gm-Gg: AZFdTZfQcgNkdiSYCeptRdIks1LyyIyk+Bep+0I53zodm+KSfwX8J+ydRkCpFNDl717
	BKM3Tb9lWFff7qZW74iNIAKUbgym4ih+e1XtAHlIC6jRtUeI4rAR++0fF0VUsvIWJphKiZLlxHC
	oEZmNWmxhieSW5eP4LHr0p9/j74X4jog6qE4j3GNc3GJsQzSxxWA7mA2A8sgcrAyBCXStPkn1q0
	rYuc/xBpV7TdT67n2T/GTQzx7Yut+9/72Hqn/wvRnLPXRf87+MpOLOYNXBLMq3WNTQ7j0+RGca+
	80mBRukGOJFCcJn7NyLc+V98GoIUWr6U22zm+RHvUsLZ7EwcyRX0Y9NeotIjMWdIuI24iJ1Gna6
	qmEyjgyWzqiS+YX5cxLn/uDT6QniMfvWf3cktbhMZtFPihHBUHmsbstFD3LjUzn2IfCKYDuWe0a
	krAN4IHtwawKe8ICzNtgK/+aP7LVACc/7UVmKV/eEYASOY8jkcT/kltshLq5JdH5jcltHpUm0ph
	pyX
X-Received: by 2002:a05:7300:8b94:b0:383:f646:9feb with SMTP id 5a478bee46e88-38a721ed648mr6026126eec.2.1797593971779;
        Fri, 18 Dec 2026 03:39:31 -0800 (PST)
X-Received: by 2002:a05:7300:8b94:b0:383:f646:9feb with SMTP id 5a478bee46e88-38a721ed648mr6026096eec.2.1797593970972;
        Fri, 18 Dec 2026 03:39:30 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:30 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 04/15] wifi: ath12k: share DSCP-to-TID table programming
Date: Fri, 18 Dec 2026 17:08:56 +0530
Message-ID: <20261218113907.2492733-5-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX90BnHEDp+mp3
 iHPmot1m1VaXxArevCkx9y/dDetkaONHh4WSRak+RyVhTvQcMiY3g3/rr3V+A+7PQ3tp+lJYn3M
 ORMS2itfojq/MPBGDPEwKef17GjI8KI1gPJ0WyIO7rC/y/N1pPhaS27oAM0mIPyJeuassyrShlf
 hKwZF51JRuO6CAQlDe8DJMDRKEguE4lpNAFOU5C9zC7Uyj0cqRZqQYq8gC1+AtmyrMHiCzd1882
 dbXsNoezr8i0gkWx4D5lkJ/t4xDQNYdDjrnCTCNlzWZkcyyHrYoRshTLDjIae+mGyLZZP3NoXCe
 xCFGW/9kpODGp+Y0OauPH9BIfTCCECIyq4VuKbftLCw2fxQ63qcKaLvuIgUx1evmClMtR8t5ANn
 Ib7BbPF2ZCpUK0EFETMV4dfg0UHNlDaOBAHMKSypyX0+j9uTidYye5bCotczWcQ+6KFKpR8ToyE
 a+cihogTKzQ13jFEtYg==
X-Proofpoint-ORIG-GUID: 9kmbMxsEqmitWDBi2bvPubMsf-xWP9Ps
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b251b75 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=XQQycZO109Q7AlTT-q0A:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX0P5+P6qv2fM/
 rjByiQXYtTjn+6fL7m6tcJe32yQcVFDdQ4+e6Tyb+kD22gZdM4z8TgAhlbaZVZg5uUApojAe91w
 K3J/VdT1mb6S2E21JKX421A3OEYNtlQ=
X-Proofpoint-GUID: 9kmbMxsEqmitWDBi2bvPubMsf-xWP9Ps
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_033934_569332_CA33821D 
X-CRM114-Status: GOOD (  18.76  )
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

Wi-Fi 7 and QCN9575 use the same default DSCP-to-TID mapping and table
programming sequence, but their TCL register addresses and programming
enable bits differ.

Move the Wi-Fi 7 implementation into ath12k_hal_tx_set_dscp_tid_map()
and obtain the hardware-specific register values from the chipset
table. Remove the generation-specific callback and populate the
register values for both hardware generations. This preserves the
Wi-Fi 7 mapping and prepares the shared programming path for QCN9575.

Remove the unused HAL_TCL1_RING_FIELD_DSCP_TID_MAP and
DSCP_TID_MAP_TBL_ENTRY_SIZE macros from the Wi-Fi 7 HAL while moving
the DSCP-to-TID programming into common code.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/hal.c         | 66 +++++++++++++-
 drivers/net/wireless/ath/ath12k/hal.h         | 38 +++++++-
 drivers/net/wireless/ath/ath12k/wifi7/hal.h   | 15 ---
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  5 +-
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   | 38 ++++++--
 .../net/wireless/ath/ath12k/wifi7/hal_tx.c    | 91 -------------------
 .../net/wireless/ath/ath12k/wifi7/hal_tx.h    |  1 -
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   | 18 ++--
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.c   |  4 +
 9 files changed, 150 insertions(+), 126 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/hal.c b/drivers/net/wireless/ath/ath12k/hal.c
index 780007dca1c6..9d6c84f9ce15 100644
--- a/drivers/net/wireless/ath/ath12k/hal.c
+++ b/drivers/net/wireless/ath/ath12k/hal.c
@@ -53,7 +53,71 @@ u32 ath12k_hal_ce_get_desc_size(struct ath12k_hal *hal, enum hal_ce_desc type)
 
 void ath12k_hal_tx_set_dscp_tid_map(struct ath12k_base *ab, int id)
 {
-	ab->hal.ops->tx_set_dscp_tid_map(ab, id);
+	u8 hw_map_val[HAL_DSCP_TID_TBL_SIZE], dscp, tid;
+	struct ath12k_hal *hal = &ab->hal;
+	u32 ctrl_reg_val;
+	u32 value;
+	u32 addr;
+	int i;
+
+	ctrl_reg_val = ath12k_hif_read32(ab, HAL_SEQ_WCSS_UMAC_TCL_REG(hal) +
+					 HAL_TCL1_RING_CMN_CTRL_REG(hal));
+	/* Enable read/write access */
+	ctrl_reg_val |= HAL_TCL1_RING_CMN_CTRL_DSCP_TID_MAP_PROG_EN(hal);
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_TCL_REG(hal) +
+			   HAL_TCL1_RING_CMN_CTRL_REG(hal), ctrl_reg_val);
+
+	addr = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL1_RING_DSCP_TID_MAP(hal) +
+	       (4 * id * (HAL_DSCP_TID_TBL_SIZE / 4));
+
+	/* Pack eight 3-bit DSCP-to-TID mappings into three bytes per iteration. */
+	for (i = 0, dscp = 0; i < HAL_DSCP_TID_TBL_SIZE; i += 3) {
+		tid = dscp2tid(dscp);
+		value = u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP0);
+		dscp++;
+
+		tid = dscp2tid(dscp);
+		value |= u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP1);
+		dscp++;
+
+		tid = dscp2tid(dscp);
+		value |= u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP2);
+		dscp++;
+
+		tid = dscp2tid(dscp);
+		value |= u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP3);
+		dscp++;
+
+		tid = dscp2tid(dscp);
+		value |= u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP4);
+		dscp++;
+
+		tid = dscp2tid(dscp);
+		value |= u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP5);
+		dscp++;
+
+		tid = dscp2tid(dscp);
+		value |= u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP6);
+		dscp++;
+
+		tid = dscp2tid(dscp);
+		value |= u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP7);
+		dscp++;
+
+		memcpy(&hw_map_val[i], &value, 3);
+	}
+
+	for (i = 0; i < HAL_DSCP_TID_TBL_SIZE; i += 4) {
+		ath12k_hif_write32(ab, addr, *(u32 *)&hw_map_val[i]);
+		addr += 4;
+	}
+
+	/* Disable read/write access */
+	ctrl_reg_val = ath12k_hif_read32(ab, HAL_SEQ_WCSS_UMAC_TCL_REG(hal) +
+					 HAL_TCL1_RING_CMN_CTRL_REG(hal));
+	ctrl_reg_val &= ~HAL_TCL1_RING_CMN_CTRL_DSCP_TID_MAP_PROG_EN(hal);
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_TCL_REG(hal) +
+			   HAL_TCL1_RING_CMN_CTRL_REG(hal), ctrl_reg_val);
 }
 EXPORT_SYMBOL(ath12k_hal_tx_set_dscp_tid_map);
 
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 4bd023dcfa00..ef6dacced731 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -36,6 +36,15 @@ struct ath12k_base;
 
 #define HAL_DSCP_TID_TBL_SIZE			24
 
+#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP0	GENMASK(2, 0)
+#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP1	GENMASK(5, 3)
+#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP2	GENMASK(8, 6)
+#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP3	GENMASK(11, 9)
+#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP4	GENMASK(14, 12)
+#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP5	GENMASK(17, 15)
+#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP6	GENMASK(20, 18)
+#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP7	GENMASK(23, 21)
+
 #define EHT_MAX_USER_INFO	4
 #define HAL_RX_MON_MAX_AGGR_SIZE	128
 #define HAL_MAX_UL_MU_USERS	37
@@ -1186,6 +1195,10 @@ struct ath12k_hw_regs {
 	u32 sw2reo_ring_base;
 	u32 sw2reo1_ring_base;
 
+	u32 tcl_seq_wcss_umac_reg;
+	u32 tcl1_ring_cmn_ctrl_reg;
+	u32 tcl1_ring_cmn_ctrl_dscp_tid_map_prog_en;
+	u32 tcl1_ring_dscp_tid_map;
 	u32 reo_cmd_ring_base;
 
 	u32 reo_status_ring_base;
@@ -1205,6 +1218,11 @@ struct ath12k_hw_regs {
 #define HAL_SEQ_WCSS_UMAC_CE1_DST_REG(hal)	((hal)->regs->umac_ce1_dest_reg_base)
 
 /* TCL registers */
+#define HAL_SEQ_WCSS_UMAC_TCL_REG(hal)	((hal)->regs->tcl_seq_wcss_umac_reg)
+#define HAL_TCL1_RING_CMN_CTRL_REG(hal)	((hal)->regs->tcl1_ring_cmn_ctrl_reg)
+#define HAL_TCL1_RING_CMN_CTRL_DSCP_TID_MAP_PROG_EN(hal) \
+	((hal)->regs->tcl1_ring_cmn_ctrl_dscp_tid_map_prog_en)
+#define HAL_TCL1_RING_DSCP_TID_MAP(hal)	((hal)->regs->tcl1_ring_dscp_tid_map)
 #define HAL_TCL1_RING_BASE_LSB(hal)		((hal)->regs->tcl1_ring_base_lsb)
 #define HAL_TCL1_RING_BASE_MSB(hal)		((hal)->regs->tcl1_ring_base_msb)
 #define HAL_TCL1_RING_ID(hal)			((hal)->regs->tcl1_ring_id)
@@ -1441,6 +1459,25 @@ enum nl80211_he_ru_alloc ath12k_he_ru_tones_to_nl80211_he_ru_alloc(u16 ru_tones)
 	return ret;
 }
 
+/*
+ * dscp_tid_map - Default DSCP-TID mapping
+ * =================
+ * DSCP        TID
+ * =================
+ * 000xxx      0
+ * 001xxx      1
+ * 010xxx      2
+ * 011xxx      3
+ * 100xxx      4
+ * 101xxx      5
+ * 110xxx      6
+ * 111xxx      7
+ */
+static inline u8 dscp2tid(u8 dscp)
+{
+	return dscp >> 3;
+}
+
 struct ath12k_hw_version_map {
 	const struct hal_ops *hal_ops;
 	u32 hal_desc_sz;
@@ -1492,7 +1529,6 @@ struct hal_ops {
 	void (*set_link_desc_addr)(struct ath12k_hal *hal,
 				   struct hal_wbm_link_desc *desc, u32 cookie,
 				   dma_addr_t paddr);
-	void (*tx_set_dscp_tid_map)(struct ath12k_base *ab, int id);
 	void (*tx_configure_bank_register)(struct ath12k_base *ab,
 					   u32 bank_config, u8 bank_id);
 	void (*reoq_lut_addr_read_enable)(struct ath12k_base *ab);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.h b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
index 73112e30704c..93583967b269 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
@@ -25,15 +25,10 @@
 /* WCSS Relative address */
 #define HAL_SEQ_WCSS_CMEM_OFFSET		0x00100000
 #define HAL_SEQ_WCSS_UMAC_OFFSET		0x00a00000
-#define HAL_SEQ_WCSS_UMAC_TCL_REG		0x00a44000
 #define HAL_SEQ_WCSS_UMAC_WBM_REG		0x00a34000
 
 #define HAL_TCL_SW_CONFIG_BANK_ADDR		0x00a4408c
 
-/* SW2TCL(x) R0 ring configuration address */
-#define HAL_TCL1_RING_CMN_CTRL_REG		0x00000020
-#define HAL_TCL1_RING_DSCP_TID_MAP		0x00000240
-
 /* SW2TCL(x) R2 ring pointers (head/tail) address */
 #define HAL_TCL1_RING_HP			0x00002000
 #define HAL_TCL1_RING_TP			0x00002004
@@ -136,16 +131,6 @@
 #define HAL_TCL1_RING_CONSR_INT_SETUP_IX1_LOW_THOLD	GENMASK(15, 0)
 #define HAL_TCL1_RING_MSI1_BASE_MSB_MSI1_ENABLE		BIT(8)
 #define HAL_TCL1_RING_MSI1_BASE_MSB_ADDR		GENMASK(7, 0)
-#define HAL_TCL1_RING_CMN_CTRL_DSCP_TID_MAP_PROG_EN	BIT(23)
-#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP		GENMASK(31, 0)
-#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP0		GENMASK(2, 0)
-#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP1		GENMASK(5, 3)
-#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP2		GENMASK(8, 6)
-#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP3		GENMASK(11, 9)
-#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP4		GENMASK(14, 12)
-#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP5		GENMASK(17, 15)
-#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP6		GENMASK(20, 18)
-#define HAL_TCL1_RING_FIELD_DSCP_TID_MAP7		GENMASK(23, 21)
 
 /* REO ring field mask and offset */
 #define HAL_REO1_RING_BASE_MSB_RING_SIZE		GENMASK(27, 8)
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
index 2f6f50f1a72b..872488c6cfe1 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
@@ -95,6 +95,10 @@ const struct ath12k_hw_regs qcc2072_regs = {
 
 	.qrtr_node_id = 0x1e03300,
 	.reo_seq_wcss_umac_reg = 0x00a38000,
+	.tcl_seq_wcss_umac_reg = 0x00a44000,
+	.tcl1_ring_cmn_ctrl_reg = 0x00000020,
+	.tcl1_ring_cmn_ctrl_dscp_tid_map_prog_en = BIT(23),
+	.tcl1_ring_dscp_tid_map = 0x00000240,
 };
 
 static void ath12k_hal_rx_desc_set_msdu_len_qcc2072(struct hal_rx_desc *desc, u16 len)
@@ -485,7 +489,6 @@ const struct hal_ops hal_qcc2072_ops = {
 	.ce_dst_set_desc = ath12k_wifi7_hal_ce_dst_set_desc,
 	.ce_dst_status_get_length = ath12k_wifi7_hal_ce_dst_status_get_length,
 	.set_link_desc_addr = ath12k_wifi7_hal_set_link_desc_addr,
-	.tx_set_dscp_tid_map = ath12k_wifi7_hal_tx_set_dscp_tid_map,
 	.tx_configure_bank_register =
 				ath12k_wifi7_hal_tx_configure_bank_register,
 	.reoq_lut_addr_read_enable = ath12k_wifi7_hal_reoq_lut_addr_read_enable,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index d2885a0f815b..f7c3f3719d19 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -300,6 +300,10 @@ const struct ath12k_hw_regs qcn9274_v1_regs = {
 
 	.qrtr_node_id = 0x1e03164,
 	.reo_seq_wcss_umac_reg = 0x00a38000,
+	.tcl_seq_wcss_umac_reg = 0x00a44000,
+	.tcl1_ring_cmn_ctrl_reg = 0x00000020,
+	.tcl1_ring_cmn_ctrl_dscp_tid_map_prog_en = BIT(23),
+	.tcl1_ring_dscp_tid_map = 0x00000240,
 };
 
 const struct ath12k_hw_regs qcn9274_v2_regs = {
@@ -396,6 +400,10 @@ const struct ath12k_hw_regs qcn9274_v2_regs = {
 
 	.qrtr_node_id = 0x1e03164,
 	.reo_seq_wcss_umac_reg = 0x00a38000,
+	.tcl_seq_wcss_umac_reg = 0x00a44000,
+	.tcl1_ring_cmn_ctrl_reg = 0x00000020,
+	.tcl1_ring_cmn_ctrl_dscp_tid_map_prog_en = BIT(23),
+	.tcl1_ring_dscp_tid_map = 0x00000240,
 };
 
 const struct ath12k_hw_regs ipq5332_regs = {
@@ -485,10 +493,18 @@ const struct ath12k_hw_regs ipq5332_regs = {
 	.umac_ce1_dest_reg_base = 0x00743000 -
 		HAL_IPQ5332_CE_WFSS_REG_BASE,
 	.reo_seq_wcss_umac_reg = 0x00a38000,
+	.tcl_seq_wcss_umac_reg = 0x00a44000,
+	.tcl1_ring_cmn_ctrl_reg = 0x00000020,
+	.tcl1_ring_cmn_ctrl_dscp_tid_map_prog_en = BIT(23),
+	.tcl1_ring_dscp_tid_map = 0x00000240,
 };
 
 const struct ath12k_hw_regs ipq5424_regs = {
 	/* SW2TCL(x) R0 ring configuration address */
+	.tcl_seq_wcss_umac_reg = 0x00a44000,
+	.tcl1_ring_cmn_ctrl_reg = 0x00000020,
+	.tcl1_ring_cmn_ctrl_dscp_tid_map_prog_en = BIT(23),
+	.tcl1_ring_dscp_tid_map = 0x00000240,
 	.tcl1_ring_id = 0x00000918,
 	.tcl1_ring_misc = 0x00000920,
 	.tcl1_ring_tp_addr_lsb = 0x0000092c,
@@ -578,6 +594,10 @@ const struct ath12k_hw_regs ipq5424_regs = {
 
 const struct ath12k_hw_regs qcn6432_regs = {
 	/* SW2TCL(x) R0 ring configuration address */
+	.tcl_seq_wcss_umac_reg = 0x00a44000,
+	.tcl1_ring_cmn_ctrl_reg = 0x00000020,
+	.tcl1_ring_cmn_ctrl_dscp_tid_map_prog_en = BIT(23),
+	.tcl1_ring_dscp_tid_map = 0x00000240,
 	.tcl1_ring_id = 0x00000918,
 	.tcl1_ring_misc = 0x00000920,
 	.tcl1_ring_tp_addr_lsb = 0x0000092c,
@@ -1126,18 +1146,19 @@ static int ath12k_hal_srng_create_config_qcn9274(struct ath12k_hal *hal)
 	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_STATUS_HP;
 
 	s = &hal->srng_config[HAL_TCL_DATA];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL1_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL1_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL1_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL1_RING_HP;
 	s->reg_size[0] = HAL_TCL2_RING_BASE_LSB(hal) - HAL_TCL1_RING_BASE_LSB(hal);
 	s->reg_size[1] = HAL_TCL2_RING_HP - HAL_TCL1_RING_HP;
 
 	s = &hal->srng_config[HAL_TCL_CMD];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL_RING_HP;
 
 	s = &hal->srng_config[HAL_TCL_STATUS];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL_STATUS_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL_STATUS_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) +
+			  HAL_TCL_STATUS_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL_STATUS_RING_HP;
 
 	s = &hal->srng_config[HAL_CE_SRC];
 	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_CE0_SRC_REG(hal) + HAL_CE_DST_RING_BASE_LSB;
@@ -1190,8 +1211,8 @@ static int ath12k_hal_srng_create_config_qcn9274(struct ath12k_hal *hal)
 	 * RXDMA_RX_MONITOR_BUF, TX_MONITOR_BUF, TX_MONITOR_DST, SW2RXDMA
 	 */
 	s = &hal->srng_config[HAL_PPE2TCL];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL_PPE2TCL1_RING_BASE_LSB;
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL_PPE2TCL1_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL_PPE2TCL1_RING_BASE_LSB;
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL_PPE2TCL1_RING_HP;
 
 	s = &hal->srng_config[HAL_PPE_RELEASE];
 	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_WBM_REG +
@@ -1244,7 +1265,6 @@ const struct hal_ops hal_qcn9274_ops = {
 	.ce_dst_set_desc = ath12k_wifi7_hal_ce_dst_set_desc,
 	.ce_dst_status_get_length = ath12k_wifi7_hal_ce_dst_status_get_length,
 	.set_link_desc_addr = ath12k_wifi7_hal_set_link_desc_addr,
-	.tx_set_dscp_tid_map = ath12k_wifi7_hal_tx_set_dscp_tid_map,
 	.tx_configure_bank_register =
 				ath12k_wifi7_hal_tx_configure_bank_register,
 	.reoq_lut_addr_read_enable = ath12k_wifi7_hal_reoq_lut_addr_read_enable,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_tx.c
index def540529872..5bf37c5e10c5 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_tx.c
@@ -9,26 +9,6 @@
 #include "../hif.h"
 #include "hal.h"
 
-#define DSCP_TID_MAP_TBL_ENTRY_SIZE 64
-
-/* dscp_tid_map - Default DSCP-TID mapping
- *=================
- * DSCP        TID
- *=================
- * 000xxx      0
- * 001xxx      1
- * 010xxx      2
- * 011xxx      3
- * 100xxx      4
- * 101xxx      5
- * 110xxx      6
- * 111xxx      7
- */
-static inline u8 dscp2tid(u8 dscp)
-{
-	return dscp >> 3;
-}
-
 void ath12k_wifi7_hal_tx_cmd_desc_setup(struct ath12k_base *ab,
 					struct hal_tcl_data_cmd *tcl_cmd,
 					struct hal_tx_info *ti)
@@ -67,74 +47,3 @@ void ath12k_wifi7_hal_tx_cmd_desc_setup(struct ath12k_base *ab,
 					  HAL_TCL_DATA_CMD_INFO4_CACHE_SET_NUM);
 	tcl_cmd->info5 = 0;
 }
-
-void ath12k_wifi7_hal_tx_set_dscp_tid_map(struct ath12k_base *ab, int id)
-{
-	u32 ctrl_reg_val;
-	u32 addr;
-	u8 hw_map_val[HAL_DSCP_TID_TBL_SIZE], dscp, tid;
-	int i;
-	u32 value;
-
-	ctrl_reg_val = ath12k_hif_read32(ab, HAL_SEQ_WCSS_UMAC_TCL_REG +
-					 HAL_TCL1_RING_CMN_CTRL_REG);
-	/* Enable read/write access */
-	ctrl_reg_val |= HAL_TCL1_RING_CMN_CTRL_DSCP_TID_MAP_PROG_EN;
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_TCL_REG +
-			   HAL_TCL1_RING_CMN_CTRL_REG, ctrl_reg_val);
-
-	addr = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL1_RING_DSCP_TID_MAP +
-	       (4 * id * (HAL_DSCP_TID_TBL_SIZE / 4));
-
-	/* Configure each DSCP-TID mapping in three bits there by configure
-	 * three bytes in an iteration.
-	 */
-	for (i = 0, dscp = 0; i < HAL_DSCP_TID_TBL_SIZE; i += 3) {
-		tid = dscp2tid(dscp);
-		value = u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP0);
-		dscp++;
-
-		tid = dscp2tid(dscp);
-		value |= u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP1);
-		dscp++;
-
-		tid = dscp2tid(dscp);
-		value |= u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP2);
-		dscp++;
-
-		tid = dscp2tid(dscp);
-		value |= u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP3);
-		dscp++;
-
-		tid = dscp2tid(dscp);
-		value |= u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP4);
-		dscp++;
-
-		tid = dscp2tid(dscp);
-		value |= u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP5);
-		dscp++;
-
-		tid = dscp2tid(dscp);
-		value |= u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP6);
-		dscp++;
-
-		tid = dscp2tid(dscp);
-		value |= u32_encode_bits(tid, HAL_TCL1_RING_FIELD_DSCP_TID_MAP7);
-		dscp++;
-
-		memcpy(&hw_map_val[i], &value, 3);
-	}
-
-	for (i = 0; i < HAL_DSCP_TID_TBL_SIZE; i += 4) {
-		ath12k_hif_write32(ab, addr, *(u32 *)&hw_map_val[i]);
-		addr += 4;
-	}
-
-	/* Disable read/write access */
-	ctrl_reg_val = ath12k_hif_read32(ab, HAL_SEQ_WCSS_UMAC_TCL_REG +
-					 HAL_TCL1_RING_CMN_CTRL_REG);
-	ctrl_reg_val &= ~HAL_TCL1_RING_CMN_CTRL_DSCP_TID_MAP_PROG_EN;
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_TCL_REG +
-			   HAL_TCL1_RING_CMN_CTRL_REG,
-			   ctrl_reg_val);
-}
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_tx.h b/drivers/net/wireless/ath/ath12k/wifi7/hal_tx.h
index c548a0fbf1bb..872ea80b0f45 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_tx.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_tx.h
@@ -182,7 +182,6 @@ struct hal_tx_fes_status_end {
 /* STA mode will have MCAST_PKT_CTRL instead of DSCP_TID_MAP bitfield */
 #define HAL_TX_BANK_CONFIG_DSCP_TIP_MAP_ID	GENMASK(22, 17)
 
-void ath12k_wifi7_hal_tx_set_dscp_tid_map(struct ath12k_base *ab, int id);
 void ath12k_wifi7_hal_tx_cmd_desc_setup(struct ath12k_base *ab,
 					struct hal_tcl_data_cmd *tcl_cmd,
 					struct hal_tx_info *ti);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index d20bce5c5f21..4e24e30ab45a 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -260,6 +260,10 @@ const struct ath12k_hw_regs wcn7850_regs = {
 
 	.qrtr_node_id = 0x1e03164,
 	.reo_seq_wcss_umac_reg = 0x00a38000,
+	.tcl_seq_wcss_umac_reg = 0x00a44000,
+	.tcl1_ring_cmn_ctrl_reg = 0x00000020,
+	.tcl1_ring_cmn_ctrl_dscp_tid_map_prog_en = BIT(23),
+	.tcl1_ring_dscp_tid_map = 0x00000240,
 };
 
 static inline
@@ -679,18 +683,19 @@ int ath12k_hal_srng_create_config_wcn7850(struct ath12k_hal *hal)
 
 	s = &hal->srng_config[HAL_TCL_DATA];
 	s->max_rings = 5;
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL1_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL1_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL1_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL1_RING_HP;
 	s->reg_size[0] = HAL_TCL2_RING_BASE_LSB(hal) - HAL_TCL1_RING_BASE_LSB(hal);
 	s->reg_size[1] = HAL_TCL2_RING_HP - HAL_TCL1_RING_HP;
 
 	s = &hal->srng_config[HAL_TCL_CMD];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL_RING_HP;
 
 	s = &hal->srng_config[HAL_TCL_STATUS];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL_STATUS_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL_STATUS_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) +
+			  HAL_TCL_STATUS_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL_STATUS_RING_HP;
 
 	s = &hal->srng_config[HAL_CE_SRC];
 	s->max_rings = 12;
@@ -831,7 +836,6 @@ const struct hal_ops hal_wcn7850_ops = {
 	.ce_dst_set_desc = ath12k_wifi7_hal_ce_dst_set_desc,
 	.ce_dst_status_get_length = ath12k_wifi7_hal_ce_dst_status_get_length,
 	.set_link_desc_addr = ath12k_wifi7_hal_set_link_desc_addr,
-	.tx_set_dscp_tid_map = ath12k_wifi7_hal_tx_set_dscp_tid_map,
 	.tx_configure_bank_register =
 		ath12k_wifi7_hal_tx_configure_bank_register,
 	.reoq_lut_addr_read_enable = ath12k_wifi7_hal_reoq_lut_addr_read_enable,
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
index fb6c9f757486..303e5b810511 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
@@ -69,6 +69,10 @@ const struct ath12k_hw_regs qcn9575_regs = {
 
 	.qrtr_node_id = 0x01e03300,
 	.reo_seq_wcss_umac_reg = 0x00f22000,
+	.tcl_seq_wcss_umac_reg = 0x00f13000,
+	.tcl1_ring_cmn_ctrl_reg = 0x00000030,
+	.tcl1_ring_cmn_ctrl_dscp_tid_map_prog_en = BIT(19),
+	.tcl1_ring_dscp_tid_map = 0x0000077c,
 	.unified_fw_board_id_reg = 0x1e03304,
 };
 

