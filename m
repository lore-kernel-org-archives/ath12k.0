Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FA7606A331
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=matoDrU3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=biEv0Job;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsWeY6kS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rgk60qGIUfWhlk6LT90iRHzNzkeOQZq1Ffn7bLmN8M0=; b=matoDrU3K6Tr46
	nKbqa/Ta34uNyp6AeZSkM2GS7fYGYgleO3MCn6T73eIcqoji3vFtgzRB/Q/6zxDDC1sZyij7aqs5K
	4N4J5j9i6uMDxXklz8+swCqRSVFIvUVNgKxpjgMHh8hGsaMsvIWZ+TUjkc3k6W5ceRThWROznWbDw
	qqCP8iSNhbg45M9Qnu+FfcQpFD0/qAy91JqyGpdxZHoInFF9cpuaBg5X0kooLEi+/goK8BFaoO+6y
	H1afKBndW3Vy1O/u/eeEWpaTtBb12YjAVpmwUo/+HjAqVDwOxZRitNRYYLkt+iiuKk4+YED1GuLgR
	YcNfzeytdHxKKuMMv/Jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJh-00000002CYa-0KQs;
	Fri, 18 Dec 2026 11:40:05 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJ5-00000002CPS-3X7s
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:39:40 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBBQ1837335
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rgk60qGIUfW
	hlk6LT90iRHzNzkeOQZq1Ffn7bLmN8M0=; b=biEv0JobQyOowUK7nGsUg9WatZB
	BpXsWORZsmkUtyWt6xSxZQTludQdZgzrpU+Ig8uSGqqWZWJQo1Qx9wAlPb6Ayr5o
	BP9qCnKuyQSWIKQzjQIkWR3pKDru47YjMlBR4pL9UFogF+nzZhxpJ8WsBlTgqnHA
	yWDSeFJU48+gNy5xZKNNbwM3/2gT0cXBH6eDdBwZlnHPZz85WxNaZ1CASqnQJNY9
	CYEBLlWAVLYVtxlHDrbwy2Ts5fOvZNhPXJlfBh8ZFuH81QgyBrzYYGreU3amThoy
	BGDsaUn56FDZZMtuCzeuwEFzpreN2JyHsV5VxZv85Wyh1b/HuJOnJx9w4vQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2cha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:27 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a7d1cfb4eso436055eec.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593967; x=1798198767; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgk60qGIUfWhlk6LT90iRHzNzkeOQZq1Ffn7bLmN8M0=;
        b=JsWeY6kSwCetQiO8Jxzp7FyZVjdvHLAOVyd6KNsZEBxda1KAVhrl1/fvgF9ilgqX7h
         yPqK4D8r4oha0iw5F83EASWuMh1BlXpZxJp23pOLJiNPT+NlAzyh6sbtR/CvnVhGWQL7
         jhz5ymdcHhtNkhlewEcVGSLjY9wZUpjWZ/E19NXxE8/ygSXiZDO9FBeoyleSsGWOJhk2
         e89/A4Zrm8daPbeUhFoSpmLq0WJNtS8qnpv5Sdhj57q7zs08FFVUbtsHkazhKJ/mcPqz
         ssxWVEnB+qOnWGajRwROhrBw0bfy+aAL94OJvLp9EA87Yxdx6VFFZnlsWRo9K7BaL008
         RWPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593967; x=1798198767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgk60qGIUfWhlk6LT90iRHzNzkeOQZq1Ffn7bLmN8M0=;
        b=Yf8YRjC2e+l1iiqGzNc2xiwGEZ9VEM5+VY45zTx8NUbWiJ50/OaxalxlqxD6o4sCDe
         KABPB7D+DL09LMBvk9eXs3TFsISVILGP1PoDKGr/Obtsx7SsA9sT80XeCJOuCmEKgXoj
         pXGXCLValRZtdl84bO/S9/UKOXv4dWul7L7BT0CE1BRrLM2Xj/ZkVq/IDjMpg58TTLqk
         SSn/rUV081/GGqCU1Z+++S0HpVnG6UUjYBxxY6MY1PvWimoN6H8xMRSVuZDlJxfE3xfz
         F42ktk6Fs/JhBRIqp+mtA6/XWfSc8Q98/oX0jLeGbioNeVnaJuswo83U1FOu8QjbCZ8b
         Re6A==
X-Gm-Message-State: AB4q+uHFTEacWCRF09Gg0Qfyk6k8tZ3i6mKiHr1VdtmIV5KuOl7DS2uL
	/2L4zJZ3gIMtoA+LQkrgBZGVsIf2vGzga9nkbDdNpXKpwCQOPmVVHMR2ST/Yth6oHYK8DCYitvD
	PP1QrEX9k+rdZezBaGrIK9GiHDpkv1NzvFjWSblCJXFaL2BbjHFBgu9Eetx/jvWGGY0GZ1WHW
X-Gm-Gg: AZFdTZeO7ZL/HWTUi+fEuYAJIBPoIGbiXhT4qj/ZBNSg9Oy8JyJDXePx9jrUPFXXdK/
	EB4ZAyG0yCEfS1y5O284tOq92nbx7HAmki/6JZLcSgc6Rq+BlRCY52YuzpXPL8f8NvDOjuCpPQQ
	uqA1q+STfQimEKUhlFFsNLGPov+NyRKCYLjMex97SYz9xbWhsKAqf93hlJNOVt+NxqY95aP2gSr
	L0qxxxcU/izNXcb03amhV9ug+jSdhmbDShfbfDAgulH0LhiU2SA3/TLIQ0AXckJG3QbuI1ibMZZ
	pN3h2O5IMyYMyGQQDDXqNCV8hY9aWrQWaWGB9hFWuCvOFKVdzo7itIjatfTF+j1m49gX0OmSWBf
	n7KAcEZh1i2/ECMPY5f6JHbH6f4jQS0s3/gYxQvJvHoHqJQMXGEHTWArXlZhxa9bqnkp/QJquYh
	hhmEiZf8EVpiouUINVvjmd2DnB6965VZbIEbt9v/mLjg2quK/Jku7RiUxZkYLrUEKtizHQw3wOa
	SVk
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id 5a478bee46e88-38a658dff0emr9535029eec.8.1797593966469;
        Fri, 18 Dec 2026 03:39:26 -0800 (PST)
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id 5a478bee46e88-38a658dff0emr9535001eec.8.1797593965746;
        Fri, 18 Dec 2026 03:39:25 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:25 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 02/15] wifi: ath12k: move register-table accessors to common HAL
Date: Fri, 18 Dec 2026 17:08:54 +0530
Message-ID: <20261218113907.2492733-3-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b251b6f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=mHTJEncLIhPrJFQOezYA:9 a=7MSmUm1ia6U5tcmn:21 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX6y8xjMJoaEWJ
 O8XcI1YvcAueW5rORVeRtjPBYUKJQEdqh0lZk0No9TOLS/3a3859K1dipZcl2HWcG11wCrIU6D2
 Vhxd5sQISHAvFw+J2Z/FworOKHHYFbukxK6JdgCjx97HHRpMwUd1EYeYjrNcmlG01T1USqG5/z+
 C0X8kbo4l5jgReAuBcz2H1lL/mElqyy78N8Z+83BKInHYrWSeVgJIw38eO1UrXl3wL16nh53pre
 lljH7dRAL3J3wJJWMOEGppwU1Yevc73rKFEYGO5gY7CP+ZwH+h4yHP2pPF++wfXD1t5FvE3cywN
 BsPe7jp4QmH17lm7vb3r/+GsDiN3oRgeEkT11cSuUHtyKNW4fkioGhDZTf5wfYOmoU5iqqhoMXk
 LMjrsK5HGsOsij2rHgNVMK/sNm/90MDPWtP8zTbTP0DAFy1s5hlManx0ZbDFO60ZXqCzM0H2nLu
 EQEAD4PrewkzIcxWm9g==
X-Proofpoint-ORIG-GUID: -weElNsANy4nOc39vw1xHuuBDGNTQr6A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXw9+6RSOFAaje
 uQ3lqDMJ+PnJEcR/SBemFF+KFhBwSmwN0wU48hP8k2lI0NnzxbyPQwTLEjdV1lq4CuNXtfzRS7R
 ROe7PFq7c5IMFfQAtRZKZD+e+OtENVE=
X-Proofpoint-GUID: -weElNsANy4nOc39vw1xHuuBDGNTQr6A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_033929_985213_CA1EC19D 
X-CRM114-Status: GOOD (  12.17  )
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

Wi-Fi 7 and Wi-Fi 8 define accessors for the same hardware
register table in separate headers. This duplicates the runtime
selection already provided by ath12k_hw_regs.

Move all register-table accessors from the generation headers to
the common HAL header, including the existing Wi-Fi 7 accessors.
Move the identical TCL offset helpers that depend only on these
accessors as well. Preserve their expressions and argument
evaluation. Register-table values and callers are unchanged.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/hal.h       |  99 ++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal.h | 139 --------------------
 drivers/net/wireless/ath/ath12k/wifi8/hal.h |  67 ----------
 3 files changed, 99 insertions(+), 206 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 63d662153b66..3434093ca4ab 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -1188,6 +1188,105 @@ struct ath12k_hw_regs {
 	u32 unified_fw_board_id_reg;
 };
 
+/* Accessors for the hardware register table. */
+
+/* CE registers */
+#define HAL_SEQ_WCSS_UMAC_CE0_SRC_REG(hal)	((hal)->regs->umac_ce0_src_reg_base)
+#define HAL_SEQ_WCSS_UMAC_CE0_DST_REG(hal)	((hal)->regs->umac_ce0_dest_reg_base)
+#define HAL_SEQ_WCSS_UMAC_CE1_SRC_REG(hal)	((hal)->regs->umac_ce1_src_reg_base)
+#define HAL_SEQ_WCSS_UMAC_CE1_DST_REG(hal)	((hal)->regs->umac_ce1_dest_reg_base)
+
+/* TCL registers */
+#define HAL_TCL1_RING_BASE_LSB(hal)		((hal)->regs->tcl1_ring_base_lsb)
+#define HAL_TCL1_RING_BASE_MSB(hal)		((hal)->regs->tcl1_ring_base_msb)
+#define HAL_TCL1_RING_ID(hal)			((hal)->regs->tcl1_ring_id)
+#define HAL_TCL1_RING_MISC(hal)			((hal)->regs->tcl1_ring_misc)
+#define HAL_TCL1_RING_TP_ADDR_LSB(hal)		((hal)->regs->tcl1_ring_tp_addr_lsb)
+#define HAL_TCL1_RING_TP_ADDR_MSB(hal)		((hal)->regs->tcl1_ring_tp_addr_msb)
+#define HAL_TCL1_RING_CONSUMER_INT_SETUP_IX0(hal) \
+	((hal)->regs->tcl1_ring_consumer_int_setup_ix0)
+#define HAL_TCL1_RING_CONSUMER_INT_SETUP_IX1(hal) \
+	((hal)->regs->tcl1_ring_consumer_int_setup_ix1)
+#define HAL_TCL1_RING_MSI1_BASE_LSB(hal)	((hal)->regs->tcl1_ring_msi1_base_lsb)
+#define HAL_TCL1_RING_MSI1_BASE_MSB(hal)	((hal)->regs->tcl1_ring_msi1_base_msb)
+#define HAL_TCL1_RING_MSI1_DATA(hal)		((hal)->regs->tcl1_ring_msi1_data)
+#define HAL_TCL2_RING_BASE_LSB(hal)		((hal)->regs->tcl2_ring_base_lsb)
+#define HAL_TCL_RING_BASE_LSB(hal)		((hal)->regs->tcl_ring_base_lsb)
+#define HAL_TCL1_RING_MSI1_BASE_LSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_MSI1_BASE_LSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_MSI1_BASE_MSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_MSI1_BASE_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_MSI1_DATA_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_MSI1_DATA(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_BASE_MSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_BASE_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_ID_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_ID(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_CONSR_INT_SETUP_IX0_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_CONSUMER_INT_SETUP_IX0(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_CONSR_INT_SETUP_IX1_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_CONSUMER_INT_SETUP_IX1(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_TP_ADDR_LSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_TP_ADDR_LSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_TP_ADDR_MSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_TP_ADDR_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL1_RING_MISC_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
+	(HAL_TCL1_RING_MISC(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
+#define HAL_TCL_STATUS_RING_BASE_LSB(hal)	((hal)->regs->tcl_status_ring_base_lsb)
+
+/* REO registers */
+#define HAL_REO1_MISC_CTRL_ADDR(hal)		((hal)->regs->reo1_misc_ctrl_addr)
+#define HAL_REO1_QDESC_ADDR(hal)		((hal)->regs->reo1_qdesc_addr)
+#define HAL_REO1_QDESC_MAX_PEERID(hal)		((hal)->regs->reo1_qdesc_max_peerid)
+#define HAL_REO1_SW_COOKIE_CFG0(hal)		((hal)->regs->reo1_sw_cookie_cfg0)
+#define HAL_REO1_SW_COOKIE_CFG1(hal)		((hal)->regs->reo1_sw_cookie_cfg1)
+#define HAL_REO1_QDESC_LUT_BASE0(hal)		((hal)->regs->reo1_qdesc_lut_base0)
+#define HAL_REO1_QDESC_LUT_BASE1(hal)		((hal)->regs->reo1_qdesc_lut_base1)
+#define HAL_REO1_RING_BASE_LSB(hal)		((hal)->regs->reo1_ring_base_lsb)
+#define HAL_REO1_RING_BASE_MSB(hal)		((hal)->regs->reo1_ring_base_msb)
+#define HAL_REO1_RING_ID(hal)			((hal)->regs->reo1_ring_id)
+#define HAL_REO1_RING_MISC(hal)			((hal)->regs->reo1_ring_misc)
+#define HAL_REO1_RING_HP_ADDR_LSB(hal)		((hal)->regs->reo1_ring_hp_addr_lsb)
+#define HAL_REO1_RING_HP_ADDR_MSB(hal)		((hal)->regs->reo1_ring_hp_addr_msb)
+#define HAL_REO1_RING_PRODUCER_INT_SETUP(hal) ((hal)->regs->reo1_ring_producer_int_setup)
+#define HAL_REO1_RING_MSI1_BASE_LSB(hal)	((hal)->regs->reo1_ring_msi1_base_lsb)
+#define HAL_REO1_RING_MSI1_BASE_MSB(hal)	((hal)->regs->reo1_ring_msi1_base_msb)
+#define HAL_REO1_RING_MSI1_DATA(hal)		((hal)->regs->reo1_ring_msi1_data)
+#define HAL_REO2_RING_BASE_LSB(hal)		((hal)->regs->reo2_ring_base)
+#define HAL_REO1_AGING_THRESH_IX_0(hal)		((hal)->regs->reo1_aging_thres_ix0)
+#define HAL_REO1_AGING_THRESH_IX_1(hal)		((hal)->regs->reo1_aging_thres_ix1)
+#define HAL_REO1_AGING_THRESH_IX_2(hal)		((hal)->regs->reo1_aging_thres_ix2)
+#define HAL_REO1_AGING_THRESH_IX_3(hal)		((hal)->regs->reo1_aging_thres_ix3)
+#define HAL_REO_SW0_RING_BASE_LSB(hal)		((hal)->regs->reo2_sw0_ring_base)
+#define HAL_REO_CMD_RING_BASE_LSB(hal)		((hal)->regs->reo_cmd_ring_base)
+#define HAL_SW2REO_RING_BASE_LSB(hal)		((hal)->regs->sw2reo_ring_base)
+#define HAL_SW2REO1_RING_BASE_LSB(hal)		((hal)->regs->sw2reo1_ring_base)
+#define HAL_REO_STATUS_RING_BASE_LSB(hal)	((hal)->regs->reo_status_ring_base)
+
+/* WBM registers */
+#define HAL_WBM_PPE_RELEASE_RING_BASE_LSB(hal)	((hal)->regs->ppe_rel_ring_base)
+#define HAL_WBM_IDLE_LINK_RING_BASE_LSB(hal)	((hal)->regs->wbm_idle_ring_base_lsb)
+#define HAL_WBM_IDLE_LINK_RING_MISC_ADDR(hal)	((hal)->regs->wbm_idle_ring_misc_addr)
+#define HAL_WBM_R0_IDLE_LIST_CONTROL_ADDR(hal)	((hal)->regs->wbm_r0_idle_list_cntl_addr)
+#define HAL_WBM_R0_IDLE_LIST_SIZE_ADDR(hal)	((hal)->regs->wbm_r0_idle_list_size_addr)
+#define HAL_WBM_SCATTERED_RING_BASE_LSB(hal)	((hal)->regs->wbm_scattered_ring_base_lsb)
+#define HAL_WBM_SCATTERED_RING_BASE_MSB(hal)	((hal)->regs->wbm_scattered_ring_base_msb)
+#define HAL_WBM_SCATTERED_DESC_PTR_HEAD_INFO_IX0(hal) \
+	((hal)->regs->wbm_scattered_desc_head_info_ix0)
+#define HAL_WBM_SCATTERED_DESC_PTR_HEAD_INFO_IX1(hal) \
+	((hal)->regs->wbm_scattered_desc_head_info_ix1)
+#define HAL_WBM_SCATTERED_DESC_PTR_TAIL_INFO_IX0(hal) \
+	((hal)->regs->wbm_scattered_desc_tail_info_ix0)
+#define HAL_WBM_SCATTERED_DESC_PTR_TAIL_INFO_IX1(hal) \
+	((hal)->regs->wbm_scattered_desc_tail_info_ix1)
+#define HAL_WBM_SCATTERED_DESC_PTR_HP_ADDR(hal) \
+	((hal)->regs->wbm_scattered_desc_ptr_hp_addr)
+#define HAL_WBM_SW_RELEASE_RING_BASE_LSB(hal) ((hal)->regs->wbm_sw_release_ring_base_lsb)
+#define HAL_WBM_SW1_RELEASE_RING_BASE_LSB(hal) \
+	((hal)->regs->wbm_sw1_release_ring_base_lsb)
+#define HAL_WBM0_RELEASE_RING_BASE_LSB(hal)	((hal)->regs->wbm0_release_ring_base_lsb)
+#define HAL_WBM1_RELEASE_RING_BASE_LSB(hal)	((hal)->regs->wbm1_release_ring_base_lsb)
+
 /* HAL context to be used to access SRNG APIs (currently used by data path
  * and transport (CE) modules)
  */
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.h b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
index eb0755ad3a73..4764fb4144d6 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
@@ -27,14 +27,6 @@
 #define HAL_SEQ_WCSS_UMAC_OFFSET		0x00a00000
 #define HAL_SEQ_WCSS_UMAC_REO_REG		0x00a38000
 #define HAL_SEQ_WCSS_UMAC_TCL_REG		0x00a44000
-#define HAL_SEQ_WCSS_UMAC_CE0_SRC_REG(hal) \
-	((hal)->regs->umac_ce0_src_reg_base)
-#define HAL_SEQ_WCSS_UMAC_CE0_DST_REG(hal) \
-	((hal)->regs->umac_ce0_dest_reg_base)
-#define HAL_SEQ_WCSS_UMAC_CE1_SRC_REG(hal) \
-	((hal)->regs->umac_ce1_src_reg_base)
-#define HAL_SEQ_WCSS_UMAC_CE1_DST_REG(hal) \
-	((hal)->regs->umac_ce1_dest_reg_base)
 #define HAL_SEQ_WCSS_UMAC_WBM_REG		0x00a34000
 
 #define HAL_TCL_SW_CONFIG_BANK_ADDR		0x00a4408c
@@ -43,53 +35,6 @@
 #define HAL_TCL1_RING_CMN_CTRL_REG		0x00000020
 #define HAL_TCL1_RING_DSCP_TID_MAP		0x00000240
 
-#define HAL_TCL1_RING_BASE_LSB(hal) \
-	((hal)->regs->tcl1_ring_base_lsb)
-#define HAL_TCL1_RING_BASE_MSB(hal) \
-	((hal)->regs->tcl1_ring_base_msb)
-#define HAL_TCL1_RING_ID(hal)		((hal)->regs->tcl1_ring_id)
-#define HAL_TCL1_RING_MISC(hal) \
-	((hal)->regs->tcl1_ring_misc)
-#define HAL_TCL1_RING_TP_ADDR_LSB(hal) \
-	((hal)->regs->tcl1_ring_tp_addr_lsb)
-#define HAL_TCL1_RING_TP_ADDR_MSB(hal) \
-	((hal)->regs->tcl1_ring_tp_addr_msb)
-#define HAL_TCL1_RING_CONSUMER_INT_SETUP_IX0(hal) \
-	((hal)->regs->tcl1_ring_consumer_int_setup_ix0)
-#define HAL_TCL1_RING_CONSUMER_INT_SETUP_IX1(hal) \
-	((hal)->regs->tcl1_ring_consumer_int_setup_ix1)
-#define HAL_TCL1_RING_MSI1_BASE_LSB(hal) \
-	((hal)->regs->tcl1_ring_msi1_base_lsb)
-#define HAL_TCL1_RING_MSI1_BASE_MSB(hal) \
-	((hal)->regs->tcl1_ring_msi1_base_msb)
-#define HAL_TCL1_RING_MSI1_DATA(hal) \
-	((hal)->regs->tcl1_ring_msi1_data)
-#define HAL_TCL2_RING_BASE_LSB(hal) \
-	((hal)->regs->tcl2_ring_base_lsb)
-#define HAL_TCL_RING_BASE_LSB(hal) \
-	((hal)->regs->tcl_ring_base_lsb)
-
-#define HAL_TCL1_RING_MSI1_BASE_LSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MSI1_BASE_LSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_MSI1_BASE_MSB_OFFSET(hal)	({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MSI1_BASE_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_MSI1_DATA_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MSI1_DATA(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_BASE_MSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_BASE_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_ID_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_ID(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_CONSR_INT_SETUP_IX0_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_CONSUMER_INT_SETUP_IX0(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_CONSR_INT_SETUP_IX1_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_CONSUMER_INT_SETUP_IX1(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_TP_ADDR_LSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_TP_ADDR_LSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_TP_ADDR_MSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_TP_ADDR_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_MISC_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MISC(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-
 /* SW2TCL(x) R2 ring pointers (head/tail) address */
 #define HAL_TCL1_RING_HP			0x00002000
 #define HAL_TCL1_RING_TP			0x00002004
@@ -100,8 +45,6 @@
 		(HAL_TCL1_RING_TP - HAL_TCL1_RING_HP)
 
 /* TCL STATUS ring address */
-#define HAL_TCL_STATUS_RING_BASE_LSB(hal) \
-	((hal)->regs->tcl_status_ring_base_lsb)
 #define HAL_TCL_STATUS_RING_HP			0x00002048
 
 /* PPE2TCL1 Ring address */
@@ -109,43 +52,14 @@
 #define HAL_TCL_PPE2TCL1_RING_HP		0x00002038
 
 /* WBM PPE Release Ring address */
-#define HAL_WBM_PPE_RELEASE_RING_BASE_LSB(hal) \
-	((hal)->regs->ppe_rel_ring_base)
 #define HAL_WBM_PPE_RELEASE_RING_HP		0x00003020
 
 /* REO2SW(x) R0 ring configuration address */
 #define HAL_REO1_GEN_ENABLE			0x00000000
-#define HAL_REO1_MISC_CTRL_ADDR(hal) \
-	((hal)->regs->reo1_misc_ctrl_addr)
 #define HAL_REO1_DEST_RING_CTRL_IX_0		0x00000004
 #define HAL_REO1_DEST_RING_CTRL_IX_1		0x00000008
 #define HAL_REO1_DEST_RING_CTRL_IX_2		0x0000000c
 #define HAL_REO1_DEST_RING_CTRL_IX_3		0x00000010
-#define HAL_REO1_QDESC_ADDR(hal)		((hal)->regs->reo1_qdesc_addr)
-#define HAL_REO1_QDESC_MAX_PEERID(hal)	((hal)->regs->reo1_qdesc_max_peerid)
-#define HAL_REO1_SW_COOKIE_CFG0(hal)	((hal)->regs->reo1_sw_cookie_cfg0)
-#define HAL_REO1_SW_COOKIE_CFG1(hal)	((hal)->regs->reo1_sw_cookie_cfg1)
-#define HAL_REO1_QDESC_LUT_BASE0(hal)	((hal)->regs->reo1_qdesc_lut_base0)
-#define HAL_REO1_QDESC_LUT_BASE1(hal)	((hal)->regs->reo1_qdesc_lut_base1)
-#define HAL_REO1_RING_BASE_LSB(hal)	((hal)->regs->reo1_ring_base_lsb)
-#define HAL_REO1_RING_BASE_MSB(hal)	((hal)->regs->reo1_ring_base_msb)
-#define HAL_REO1_RING_ID(hal)		((hal)->regs->reo1_ring_id)
-#define HAL_REO1_RING_MISC(hal)		((hal)->regs->reo1_ring_misc)
-#define HAL_REO1_RING_HP_ADDR_LSB(hal)	((hal)->regs->reo1_ring_hp_addr_lsb)
-#define HAL_REO1_RING_HP_ADDR_MSB(hal)	((hal)->regs->reo1_ring_hp_addr_msb)
-#define HAL_REO1_RING_PRODUCER_INT_SETUP(hal) \
-	((hal)->regs->reo1_ring_producer_int_setup)
-#define HAL_REO1_RING_MSI1_BASE_LSB(hal)	\
-	((hal)->regs->reo1_ring_msi1_base_lsb)
-#define HAL_REO1_RING_MSI1_BASE_MSB(hal)	\
-	((hal)->regs->reo1_ring_msi1_base_msb)
-#define HAL_REO1_RING_MSI1_DATA(hal)	((hal)->regs->reo1_ring_msi1_data)
-#define HAL_REO2_RING_BASE_LSB(hal)	((hal)->regs->reo2_ring_base)
-#define HAL_REO1_AGING_THRESH_IX_0(hal)	((hal)->regs->reo1_aging_thres_ix0)
-#define HAL_REO1_AGING_THRESH_IX_1(hal)	((hal)->regs->reo1_aging_thres_ix1)
-#define HAL_REO1_AGING_THRESH_IX_2(hal)	((hal)->regs->reo1_aging_thres_ix2)
-#define HAL_REO1_AGING_THRESH_IX_3(hal)	((hal)->regs->reo1_aging_thres_ix3)
-
 /* REO2SW(x) R2 ring pointers (head/tail) address */
 #define HAL_REO1_RING_HP			0x00003048
 #define HAL_REO1_RING_TP			0x0000304c
@@ -153,26 +67,12 @@
 
 #define HAL_REO1_RING_TP_OFFSET			(HAL_REO1_RING_TP - HAL_REO1_RING_HP)
 
-/* REO2SW0 ring configuration address */
-#define HAL_REO_SW0_RING_BASE_LSB(hal) \
-	((hal)->regs->reo2_sw0_ring_base)
-
 /* REO2SW0 R2 ring pointer (head/tail) address */
 #define HAL_REO_SW0_RING_HP			0x00003088
 
-/* REO CMD R0 address */
-#define HAL_REO_CMD_RING_BASE_LSB(hal) \
-	((hal)->regs->reo_cmd_ring_base)
-
 /* REO CMD R2 address */
 #define HAL_REO_CMD_HP				0x00003020
 
-/* SW2REO R0 address */
-#define	HAL_SW2REO_RING_BASE_LSB(hal) \
-	((hal)->regs->sw2reo_ring_base)
-#define HAL_SW2REO1_RING_BASE_LSB(hal) \
-	((hal)->regs->sw2reo1_ring_base)
-
 /* SW2REO R2 address */
 #define HAL_SW2REO_RING_HP			0x00003028
 #define HAL_SW2REO1_RING_HP			0x00003030
@@ -188,54 +88,15 @@
 #define HAL_CE_DST_STATUS_RING_HP		0x00000408
 
 /* REO status address */
-#define HAL_REO_STATUS_RING_BASE_LSB(hal) \
-	((hal)->regs->reo_status_ring_base)
 #define HAL_REO_STATUS_HP			0x000030a8
 
-/* WBM Idle R0 address */
-#define HAL_WBM_IDLE_LINK_RING_BASE_LSB(hal) \
-	((hal)->regs->wbm_idle_ring_base_lsb)
-#define HAL_WBM_IDLE_LINK_RING_MISC_ADDR(hal) \
-	((hal)->regs->wbm_idle_ring_misc_addr)
-#define HAL_WBM_R0_IDLE_LIST_CONTROL_ADDR(hal) \
-	((hal)->regs->wbm_r0_idle_list_cntl_addr)
-#define HAL_WBM_R0_IDLE_LIST_SIZE_ADDR(hal) \
-	((hal)->regs->wbm_r0_idle_list_size_addr)
-#define HAL_WBM_SCATTERED_RING_BASE_LSB(hal) \
-	((hal)->regs->wbm_scattered_ring_base_lsb)
-#define HAL_WBM_SCATTERED_RING_BASE_MSB(hal) \
-	((hal)->regs->wbm_scattered_ring_base_msb)
-#define HAL_WBM_SCATTERED_DESC_PTR_HEAD_INFO_IX0(hal) \
-	((hal)->regs->wbm_scattered_desc_head_info_ix0)
-#define HAL_WBM_SCATTERED_DESC_PTR_HEAD_INFO_IX1(hal) \
-	((hal)->regs->wbm_scattered_desc_head_info_ix1)
-#define HAL_WBM_SCATTERED_DESC_PTR_TAIL_INFO_IX0(hal) \
-	((hal)->regs->wbm_scattered_desc_tail_info_ix0)
-#define HAL_WBM_SCATTERED_DESC_PTR_TAIL_INFO_IX1(hal) \
-	((hal)->regs->wbm_scattered_desc_tail_info_ix1)
-#define HAL_WBM_SCATTERED_DESC_PTR_HP_ADDR(hal) \
-	((hal)->regs->wbm_scattered_desc_ptr_hp_addr)
-
 /* WBM Idle R2 address */
 #define HAL_WBM_IDLE_LINK_RING_HP		0x000030b8
 
-/* SW2WBM R0 release address */
-#define HAL_WBM_SW_RELEASE_RING_BASE_LSB(hal) \
-	((hal)->regs->wbm_sw_release_ring_base_lsb)
-#define HAL_WBM_SW1_RELEASE_RING_BASE_LSB(hal) \
-	((hal)->regs->wbm_sw1_release_ring_base_lsb)
-
 /* SW2WBM R2 release address */
 #define HAL_WBM_SW_RELEASE_RING_HP		0x00003010
 #define HAL_WBM_SW1_RELEASE_RING_HP		0x00003018
 
-/* WBM2SW R0 release address */
-#define HAL_WBM0_RELEASE_RING_BASE_LSB(hal) \
-	((hal)->regs->wbm0_release_ring_base_lsb)
-
-#define HAL_WBM1_RELEASE_RING_BASE_LSB(hal) \
-	((hal)->regs->wbm1_release_ring_base_lsb)
-
 /* WBM2SW R2 release address */
 #define HAL_WBM0_RELEASE_RING_HP		0x000030c8
 #define HAL_WBM1_RELEASE_RING_HP		0x000030d0
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.h b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
index 89fa9a7f3fd9..c51c014c0fd4 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
@@ -12,79 +12,12 @@
 
 /* WCSS Relative address */
 #define HAL_SEQ_WCSS_UMAC_OFFSET		0xf00000
-#define HAL_SEQ_WCSS_UMAC_CE0_SRC_REG(hal) \
-	((hal)->regs->umac_ce0_src_reg_base)
-#define HAL_SEQ_WCSS_UMAC_CE0_DST_REG(hal) \
-	((hal)->regs->umac_ce0_dest_reg_base)
-#define HAL_SEQ_WCSS_UMAC_CE1_SRC_REG(hal) \
-	((hal)->regs->umac_ce1_src_reg_base)
-#define HAL_SEQ_WCSS_UMAC_CE1_DST_REG(hal) \
-	((hal)->regs->umac_ce1_dest_reg_base)
-
-#define HAL_TCL1_RING_BASE_LSB(hal) \
-	((hal)->regs->tcl1_ring_base_lsb)
-#define HAL_TCL1_RING_BASE_MSB(hal) \
-	((hal)->regs->tcl1_ring_base_msb)
-#define HAL_TCL1_RING_ID(hal)		((hal)->regs->tcl1_ring_id)
-#define HAL_TCL1_RING_MISC(hal) \
-	((hal)->regs->tcl1_ring_misc)
-#define HAL_TCL1_RING_TP_ADDR_LSB(hal) \
-	((hal)->regs->tcl1_ring_tp_addr_lsb)
-#define HAL_TCL1_RING_TP_ADDR_MSB(hal) \
-	((hal)->regs->tcl1_ring_tp_addr_msb)
-#define HAL_TCL1_RING_CONSUMER_INT_SETUP_IX0(hal) \
-	((hal)->regs->tcl1_ring_consumer_int_setup_ix0)
-#define HAL_TCL1_RING_CONSUMER_INT_SETUP_IX1(hal) \
-	((hal)->regs->tcl1_ring_consumer_int_setup_ix1)
-#define HAL_TCL1_RING_MSI1_BASE_LSB(hal) \
-	((hal)->regs->tcl1_ring_msi1_base_lsb)
-#define HAL_TCL1_RING_MSI1_BASE_MSB(hal) \
-	((hal)->regs->tcl1_ring_msi1_base_msb)
-#define HAL_TCL1_RING_MSI1_DATA(hal) \
-	((hal)->regs->tcl1_ring_msi1_data)
-
-#define HAL_TCL1_RING_MSI1_BASE_LSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MSI1_BASE_LSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_MSI1_BASE_MSB_OFFSET(hal)	({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MSI1_BASE_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_MSI1_DATA_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MSI1_DATA(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_BASE_MSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_BASE_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_ID_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_ID(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_CONSR_INT_SETUP_IX0_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_CONSUMER_INT_SETUP_IX0(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_CONSR_INT_SETUP_IX1_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_CONSUMER_INT_SETUP_IX1(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_TP_ADDR_LSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_TP_ADDR_LSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_TP_ADDR_MSB_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_TP_ADDR_MSB(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-#define HAL_TCL1_RING_MISC_OFFSET(hal) ({ typeof(hal) _hal = (hal); \
-	(HAL_TCL1_RING_MISC(_hal) - HAL_TCL1_RING_BASE_LSB(_hal)); })
-
 /* SW2TCL(x) R2 ring pointers (head/tail) address */
 #define HAL_TCL1_RING_HP			0x00004000
 #define HAL_TCL1_RING_TP			0x00004004
 
 #define HAL_TCL1_RING_TP_OFFSET (HAL_TCL1_RING_TP - HAL_TCL1_RING_HP)
 
-/* REO2SW(x) R0 ring configuration address */
-#define HAL_REO1_RING_BASE_LSB(hal)	((hal)->regs->reo1_ring_base_lsb)
-#define HAL_REO1_RING_BASE_MSB(hal)	((hal)->regs->reo1_ring_base_msb)
-#define HAL_REO1_RING_ID(hal)		((hal)->regs->reo1_ring_id)
-#define HAL_REO1_RING_MISC(hal)		((hal)->regs->reo1_ring_misc)
-#define HAL_REO1_RING_HP_ADDR_LSB(hal)	((hal)->regs->reo1_ring_hp_addr_lsb)
-#define HAL_REO1_RING_HP_ADDR_MSB(hal)	((hal)->regs->reo1_ring_hp_addr_msb)
-#define HAL_REO1_RING_PRODUCER_INT_SETUP(hal) \
-	((hal)->regs->reo1_ring_producer_int_setup)
-#define HAL_REO1_RING_MSI1_BASE_LSB(hal)	\
-	((hal)->regs->reo1_ring_msi1_base_lsb)
-#define HAL_REO1_RING_MSI1_BASE_MSB(hal)	\
-	((hal)->regs->reo1_ring_msi1_base_msb)
-#define HAL_REO1_RING_MSI1_DATA(hal)	((hal)->regs->reo1_ring_msi1_data)
-
 /* REO2SW(x) R2 ring pointers (head/tail) address */
 #define HAL_REO1_RING_HP			0x00003078
 #define HAL_REO1_RING_TP			0x0000307c

