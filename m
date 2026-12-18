Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F745606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gqSghGol;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZwCY7c4c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jzaXWAxY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9EMVoP+49Su8UxDwaSirgo2JdZ/dGLm1mJmenQpg9nk=; b=gqSghGoliFPXu7
	nbJX+RUXwjYd1GrAyxMk3QxpEXlL7NSenRTOFULdVTDAB5EHVku0lKSSA8eebJqYW2QFf3yHIjWC9
	aKzwakYP7l4jywr9oBBGmYm0B3Q18l1IfUpnreAAMFkoXUzJRhnPNkbSmUH5TdqImFHV4TpOzRV1O
	IekqVXfJ8MQrzjLVT6pKLwBRU2QlzhU1YjgxI7wa8jQFM9ARcemhZZGtcyb4ttj7aCk/tWqDsqvNU
	psJMYaOqS5aI1vWOk4/b+Wumn5+HZil3+NPzX/uZp4+TObGriqntLyeMQ8pPAPDCWTkuott67ilcZ
	F+aXvYB0Wmuh4Dy1ZXpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJh-00000002CZW-48z7;
	Fri, 18 Dec 2026 11:40:05 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJ9-00000002CQ9-2tOn
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:39:41 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PsaX2852075
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9EMVoP+49Su
	8UxDwaSirgo2JdZ/dGLm1mJmenQpg9nk=; b=ZwCY7c4cB58M6HbAUzwPeL9/c30
	uupVq0sC8JOtLBvW/wiGzPrkcFKtGNU8HeBx8PnH5GTMNrftnrWH21TqPz0JPk3j
	4BsFLSTt/Ok0dCXog6+J1H4dEO/pkYZZm8/QjzwKDObRZnRR2mcmw4b+8nd6v3Vj
	Efr8rGTU6TCt5+Me2OOLV+GWPyE3E92DnLMKTWx2YZ3r/w1wwtSTfwBnnDgqx0Vl
	QeCZ3kUpZDmtFtVNS+yP8nplMFdv/7ARCgdM1CVjvFPdY2a76RMWk8H5Cdcoz4Nq
	f2Y1b9vJ1PTE9FW+U5/Z0wurDvWTqSWFG5K907+SqkL6/g58d54ooa5O2Wg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb980m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:30 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so2484206eec.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593970; x=1798198770; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9EMVoP+49Su8UxDwaSirgo2JdZ/dGLm1mJmenQpg9nk=;
        b=jzaXWAxYHcMHvRngn9tfmnwnvEib8BMQJzAE6oVj86SetRmk8ZqwcF9UYZf+fxX39q
         7x8QHpNkKHeKn1Cme02xk8touDVPYzwDcxBpfD+iM+za4v1YCuxm8rYWONOOuzxaqRuC
         AlrI9bk+WgYffpYQwiLLQtNhbJ62aAQG/7ya0GKMxxwhkxvQP/u84u854rxHqSOudFXa
         LQ3s2mickNBCiSBjJa1dFC47tPpOGnqS4OF6p7UeY58Wf8gajqHrDQ6el2D5suXhvLDy
         FD3d0YzX1O1vD8MEnO1eIvXOBYm/Af47b2A8D2h8sOsYmMyQEgHGTvLfRAfq/6FOOu99
         9CHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593970; x=1798198770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9EMVoP+49Su8UxDwaSirgo2JdZ/dGLm1mJmenQpg9nk=;
        b=o0wCsw2cJK/1/DKomGRiLheo/tdxtH7av4spjczDrRukFtsWrBHmQTLRUXdO4irE/y
         wPWn5fK/P4FXp6pZ32ZFBjrZUgyt5PacvOOf17p6AxQuiWOgMeqz2WM+/papKH7Mwd3w
         ijL9jRGkSz9+NIFTUkhVxBINtIpuHxde9Krn09qJOdZTvcSNYklpOG1UMuzHSOSd1W5x
         WNLSTg7cU/C4reLY6F7AtyFlpPNOzj2UtUwGLqUeKGxaXze2fK3si/t4sglzBZxquBZM
         zqs8fS3UjpXLtl85J9mSylRsElfp1XmWDg2ANtdU8qiLfS3idRbTmTZxJHds0SX7ynXl
         nqVg==
X-Gm-Message-State: AB4q+uHRU+o9+s6kXaDjxGZfYKiNYFfWcQSMZomn99b7WzYxWveK6ZeQ
	26SuNWPYUgU6IamXzl9qudRc4HNcRBpx4xOMNp+Z5sLOPrhzm34YG8XtEqxPdDAHVEd5x1JY8wz
	gAoDB5dnOhYVRaNZZQpfgku4QP2yoK24lrcO7IOVWl+MqxtDHKe1ix30pQ8I2VjWtnB61M2ch
X-Gm-Gg: AZFdTZcYWURy8mXUlF/6216RARxaWByu4/41HCknYBxutkyKCCMper1wb65aMj3d65V
	eDJhYEr/H3vDPIKDY8HzIEsL0/OhSxrrudWElRMPCzGlLvrishMPF+asVKPOZUX52YiVwsMvZPQ
	8AWVST/T889mALO7HeVMSNLYLenX7FNlZZO5NF3V4t0H2adf9lZckjpVYWpRiqxtTpuVuukCSSl
	uv6FtQWdXdwdkT7MV3qOvDlBjvi89TbCIRu8MBspy7xRi++syH314jq1ub15H4E6cfZzX5lNfYt
	6bM0N3bZiaIuT0yFCUq11tMG+4OHtXeMjhJiIyBb0vlJB27sIT5RpYDGYE54LmroMbLAzpoUnYy
	JD3CW9gFBbE+1iT00ohUGkgvUhNF/YBQ6gXvdyG+672e2q3xcTEzJx+5b/6wjxfJ8D03WxnNchb
	++D0CBEhVRHlEfVsxisdLiFc1hXe3qDokUrxFheLsqFFtqDstSGF0Y11xzFUbPeOJgNdjq6g1JA
	M1W
X-Received: by 2002:a05:7300:2148:b0:389:c077:ce9 with SMTP id 5a478bee46e88-38a725f654emr6917740eec.10.1797593968992;
        Fri, 18 Dec 2026 03:39:28 -0800 (PST)
X-Received: by 2002:a05:7300:2148:b0:389:c077:ce9 with SMTP id 5a478bee46e88-38a725f654emr6917710eec.10.1797593968349;
        Fri, 18 Dec 2026 03:39:28 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:27 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 03/15] wifi: ath12k: share REO cookie-conversion setup
Date: Fri, 18 Dec 2026 17:08:55 +0530
Message-ID: <20261218113907.2492733-4-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: KJTkTpx7jOWQ181vyM1gIUUenQGetd3O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX+0CcG9csFxnQ
 VfH523OcxnswFd48FLQ0rgBxheJMwnN2uiOWWDlfGUe6GWR0E3HxOD7qZEC4uJ8SMdI5qzP7GIv
 7WKTdqBBqggyJ59i/29lfMZkpWk6n5o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX0DntWIDcpYvv
 QQGhvGUg0TTlb1V3eSypSYhPuOQ9D28E0FUC1C7HgqbbK6Bh5Ehz5pEeEdHo8xk6fHpLPZB/ZzG
 Ifc3poShZRRMiMV0pJoYJe/44ORLLGudZra0BE4cd1IbwzNUhdyiHO3TnQD2ILdUyB5PltJd9nF
 Ic0bqqvHfy54pnrUyX1Th80QVge+xbcb8DfMfYZiryR8qxLEjmw+GzXTVaFBoYF+ZfU6ZZlDD00
 jQQ8KLlopLW3/l0Tx16/TXbTmV+40gi6K8ZYoLAyodrp9OjK2ej98L+XvamYDR48sto/fnSGwr1
 hN7kA02J+/KcsF2rd8ff4ksKuZ8dm04bmAo62ITF8IwuzYYfyY0f4Xa1gwkTbDKDIBcsv5LKLiD
 SMLk7hpnvNhgUAFFLCfJWM2t+s+nYxF9jglZ2wcKZphvjlKyrAKAv6G8hS8M81UmPbKwQhs6pkb
 7H9bYkxM037rKovBrVw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b251b72 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=E8H-gKHIX_j5Qly0TWsA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: KJTkTpx7jOWQ181vyM1gIUUenQGetd3O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_033934_535961_A8934064 
X-CRM114-Status: GOOD (  16.96  )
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

Wi-Fi 7 and QCN9575 use the same REO cookie-conversion programming
sequence with different register bases. Keeping this sequence in the
Wi-Fi 7 HAL prevents reuse by the QCN9575 HAL.

Move REO cookie-conversion setup into ath12k_hal_reo_cc_config() and
obtain the register base and offsets from the chipset register table.
Update ath12k_wifi7_hal_cc_config() to use the common helper and
populate the register bases for both hardware generations. This
preserves Wi-Fi 7 behavior and prepares the common setup for QCN9575.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/hal.c         | 23 ++++++++++++++++
 drivers/net/wireless/ath/ath12k/hal.h         | 10 +++++++
 drivers/net/wireless/ath/ath12k/wifi7/hal.c   | 26 +++++--------------
 drivers/net/wireless/ath/ath12k/wifi7/hal.h   |  7 -----
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  1 +
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   | 26 ++++++++++++-------
 .../net/wireless/ath/ath12k/wifi7/hal_rx.c    |  8 +++---
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   | 22 +++++++++-------
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.c   |  1 +
 9 files changed, 74 insertions(+), 50 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/hal.c b/drivers/net/wireless/ath/ath12k/hal.c
index 9b9936f6cf0d..780007dca1c6 100644
--- a/drivers/net/wireless/ath/ath12k/hal.c
+++ b/drivers/net/wireless/ath/ath12k/hal.c
@@ -150,6 +150,29 @@ void ath12k_hal_rx_reo_ent_buf_paddr_get(struct ath12k_hal *hal, void *rx_desc,
 					   pp_buf_addr, rbm, msdu_cnt);
 }
 
+void ath12k_hal_reo_cc_config(struct ath12k_base *ab)
+{
+	u32 cmem_base = ab->qmi.dev_mem[ATH12K_QMI_DEVMEM_CMEM_INDEX].start;
+	struct ath12k_hal *hal = &ab->hal;
+	u32 reo_base = HAL_SEQ_WCSS_UMAC_REO_REG(hal);
+	u32 val = 0;
+
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_SW_COOKIE_CFG0(hal), cmem_base);
+
+	val |= u32_encode_bits(ATH12K_CMEM_ADDR_MSB,
+			       HAL_REO1_SW_COOKIE_CFG_CMEM_BASE_ADDR_MSB) |
+		u32_encode_bits(ATH12K_CC_PPT_MSB,
+				HAL_REO1_SW_COOKIE_CFG_COOKIE_PPT_MSB) |
+		u32_encode_bits(ATH12K_CC_SPT_MSB,
+				HAL_REO1_SW_COOKIE_CFG_COOKIE_SPT_MSB) |
+		u32_encode_bits(1, HAL_REO1_SW_COOKIE_CFG_ALIGN) |
+		u32_encode_bits(1, HAL_REO1_SW_COOKIE_CFG_ENABLE) |
+		u32_encode_bits(1, HAL_REO1_SW_COOKIE_CFG_GLOBAL_ENABLE);
+
+	ath12k_hif_write32(ab, reo_base + HAL_REO1_SW_COOKIE_CFG1(hal), val);
+}
+EXPORT_SYMBOL(ath12k_hal_reo_cc_config);
+
 void ath12k_hal_cc_config(struct ath12k_base *ab)
 {
 	ab->hal.ops->cc_config(ab);
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 3434093ca4ab..4bd023dcfa00 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -27,6 +27,13 @@ struct ath12k_base;
 #define HAL_RX_MAX_MPDU		256
 #define HAL_RX_NUM_WORDS_PER_PPDU_BITMAP	(HAL_RX_MAX_MPDU >> 5)
 
+#define HAL_REO1_SW_COOKIE_CFG_CMEM_BASE_ADDR_MSB	GENMASK(7, 0)
+#define HAL_REO1_SW_COOKIE_CFG_COOKIE_PPT_MSB		GENMASK(12, 8)
+#define HAL_REO1_SW_COOKIE_CFG_COOKIE_SPT_MSB		GENMASK(17, 13)
+#define HAL_REO1_SW_COOKIE_CFG_ALIGN			BIT(18)
+#define HAL_REO1_SW_COOKIE_CFG_ENABLE			BIT(19)
+#define HAL_REO1_SW_COOKIE_CFG_GLOBAL_ENABLE		BIT(20)
+
 #define HAL_DSCP_TID_TBL_SIZE			24
 
 #define EHT_MAX_USER_INFO	4
@@ -1154,6 +1161,7 @@ struct ath12k_hw_regs {
 
 	u32 reo2_ring_base;
 	u32 reo1_misc_ctrl_addr;
+	u32 reo_seq_wcss_umac_reg;
 	u32 reo1_sw_cookie_cfg0;
 	u32 reo1_sw_cookie_cfg1;
 	u32 reo1_qdesc_lut_base0;
@@ -1235,6 +1243,7 @@ struct ath12k_hw_regs {
 #define HAL_TCL_STATUS_RING_BASE_LSB(hal)	((hal)->regs->tcl_status_ring_base_lsb)
 
 /* REO registers */
+#define HAL_SEQ_WCSS_UMAC_REO_REG(hal)	((hal)->regs->reo_seq_wcss_umac_reg)
 #define HAL_REO1_MISC_CTRL_ADDR(hal)		((hal)->regs->reo1_misc_ctrl_addr)
 #define HAL_REO1_QDESC_ADDR(hal)		((hal)->regs->reo1_qdesc_addr)
 #define HAL_REO1_QDESC_MAX_PEERID(hal)		((hal)->regs->reo1_qdesc_max_peerid)
@@ -1620,6 +1629,7 @@ void ath12k_hal_rx_buf_addr_info_get(struct ath12k_hal *hal,
 				     struct ath12k_buffer_addr *binfo,
 				     dma_addr_t *paddr, u32 *msdu_cookies,
 				     u8 *rbm);
+void ath12k_hal_reo_cc_config(struct ath12k_base *ab);
 void ath12k_hal_cc_config(struct ath12k_base *ab);
 void ath12k_hal_rx_msdu_list_get(struct ath12k_hal *hal, struct ath12k *ar,
 				 void *link_desc, void *msdu_list,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.c b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
index 3a44fa3b651e..ee4a5d173ceb 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
@@ -629,10 +629,10 @@ void ath12k_wifi7_hal_reoq_lut_addr_read_enable(struct ath12k_base *ab)
 {
 	struct ath12k_hal *hal = &ab->hal;
 
-	u32 val = ath12k_hif_read32(ab, HAL_SEQ_WCSS_UMAC_REO_REG +
+	u32 val = ath12k_hif_read32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
 				    HAL_REO1_QDESC_ADDR(hal));
 
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO1_QDESC_ADDR(hal),
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO1_QDESC_ADDR(hal),
 			   val | HAL_REO_QDESC_ADDR_READ_LUT_ENABLE);
 }
 
@@ -640,28 +640,28 @@ void ath12k_wifi7_hal_reoq_lut_set_max_peerid(struct ath12k_base *ab)
 {
 	struct ath12k_hal *hal = &ab->hal;
 
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO1_QDESC_MAX_PEERID(hal),
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
+			   HAL_REO1_QDESC_MAX_PEERID(hal),
 			   HAL_REO_QDESC_MAX_PEERID);
 }
 
 void ath12k_wifi7_hal_write_reoq_lut_addr(struct ath12k_base *ab,
 					  dma_addr_t paddr)
 {
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG +
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(&ab->hal) +
 			   HAL_REO1_QDESC_LUT_BASE0(&ab->hal), paddr);
 }
 
 void ath12k_wifi7_hal_write_ml_reoq_lut_addr(struct ath12k_base *ab,
 					     dma_addr_t paddr)
 {
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG +
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(&ab->hal) +
 			   HAL_REO1_QDESC_LUT_BASE1(&ab->hal), paddr);
 }
 
 void ath12k_wifi7_hal_cc_config(struct ath12k_base *ab)
 {
 	u32 cmem_base = ab->qmi.dev_mem[ATH12K_QMI_DEVMEM_CMEM_INDEX].start;
-	u32 reo_base = HAL_SEQ_WCSS_UMAC_REO_REG;
 	u32 wbm_base = HAL_SEQ_WCSS_UMAC_WBM_REG;
 	u32 val = 0;
 	struct ath12k_hal *hal = &ab->hal;
@@ -669,19 +669,7 @@ void ath12k_wifi7_hal_cc_config(struct ath12k_base *ab)
 	if (ath12k_ftm_mode)
 		return;
 
-	ath12k_hif_write32(ab, reo_base + HAL_REO1_SW_COOKIE_CFG0(hal), cmem_base);
-
-	val |= u32_encode_bits(ATH12K_CMEM_ADDR_MSB,
-			       HAL_REO1_SW_COOKIE_CFG_CMEM_BASE_ADDR_MSB) |
-		u32_encode_bits(ATH12K_CC_PPT_MSB,
-				HAL_REO1_SW_COOKIE_CFG_COOKIE_PPT_MSB) |
-		u32_encode_bits(ATH12K_CC_SPT_MSB,
-				HAL_REO1_SW_COOKIE_CFG_COOKIE_SPT_MSB) |
-		u32_encode_bits(1, HAL_REO1_SW_COOKIE_CFG_ALIGN) |
-		u32_encode_bits(1, HAL_REO1_SW_COOKIE_CFG_ENABLE) |
-		u32_encode_bits(1, HAL_REO1_SW_COOKIE_CFG_GLOBAL_ENABLE);
-
-	ath12k_hif_write32(ab, reo_base + HAL_REO1_SW_COOKIE_CFG1(hal), val);
+	ath12k_hal_reo_cc_config(ab);
 
 	/* Enable HW CC for WBM */
 	ath12k_hif_write32(ab, wbm_base + HAL_WBM_SW_COOKIE_CFG0, cmem_base);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.h b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
index 4764fb4144d6..73112e30704c 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
@@ -25,7 +25,6 @@
 /* WCSS Relative address */
 #define HAL_SEQ_WCSS_CMEM_OFFSET		0x00100000
 #define HAL_SEQ_WCSS_UMAC_OFFSET		0x00a00000
-#define HAL_SEQ_WCSS_UMAC_REO_REG		0x00a38000
 #define HAL_SEQ_WCSS_UMAC_TCL_REG		0x00a44000
 #define HAL_SEQ_WCSS_UMAC_WBM_REG		0x00a34000
 
@@ -165,12 +164,6 @@
 #define HAL_REO1_MISC_CTL_BAR_DST_RING			GENMASK(24, 21)
 #define HAL_REO1_GEN_ENABLE_AGING_LIST_ENABLE		BIT(2)
 #define HAL_REO1_GEN_ENABLE_AGING_FLUSH_ENABLE		BIT(3)
-#define HAL_REO1_SW_COOKIE_CFG_CMEM_BASE_ADDR_MSB	GENMASK(7, 0)
-#define HAL_REO1_SW_COOKIE_CFG_COOKIE_PPT_MSB		GENMASK(12, 8)
-#define HAL_REO1_SW_COOKIE_CFG_COOKIE_SPT_MSB		GENMASK(17, 13)
-#define HAL_REO1_SW_COOKIE_CFG_ALIGN			BIT(18)
-#define HAL_REO1_SW_COOKIE_CFG_ENABLE			BIT(19)
-#define HAL_REO1_SW_COOKIE_CFG_GLOBAL_ENABLE		BIT(20)
 #define HAL_REO_QDESC_ADDR_READ_LUT_ENABLE		BIT(7)
 #define HAL_REO_QDESC_ADDR_READ_CLEAR_QDESC_ARRAY	BIT(6)
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
index 14940965921d..2f6f50f1a72b 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
@@ -94,6 +94,7 @@ const struct ath12k_hw_regs qcc2072_regs = {
 	.gcc_gcc_pcie_hot_rst = 0x1e65304,
 
 	.qrtr_node_id = 0x1e03300,
+	.reo_seq_wcss_umac_reg = 0x00a38000,
 };
 
 static void ath12k_hal_rx_desc_set_msdu_len_qcc2072(struct hal_rx_desc *desc, u16 len)
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 9678d805d3e0..d2885a0f815b 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -299,6 +299,7 @@ const struct ath12k_hw_regs qcn9274_v1_regs = {
 	.gcc_gcc_pcie_hot_rst = 0x1e38338,
 
 	.qrtr_node_id = 0x1e03164,
+	.reo_seq_wcss_umac_reg = 0x00a38000,
 };
 
 const struct ath12k_hw_regs qcn9274_v2_regs = {
@@ -394,6 +395,7 @@ const struct ath12k_hw_regs qcn9274_v2_regs = {
 	.gcc_gcc_pcie_hot_rst = 0x1e38338,
 
 	.qrtr_node_id = 0x1e03164,
+	.reo_seq_wcss_umac_reg = 0x00a38000,
 };
 
 const struct ath12k_hw_regs ipq5332_regs = {
@@ -482,6 +484,7 @@ const struct ath12k_hw_regs ipq5332_regs = {
 		HAL_IPQ5332_CE_WFSS_REG_BASE,
 	.umac_ce1_dest_reg_base = 0x00743000 -
 		HAL_IPQ5332_CE_WFSS_REG_BASE,
+	.reo_seq_wcss_umac_reg = 0x00a38000,
 };
 
 const struct ath12k_hw_regs ipq5424_regs = {
@@ -504,6 +507,7 @@ const struct ath12k_hw_regs ipq5424_regs = {
 	.tcl_status_ring_base_lsb = 0x00000d48,
 
 	/* REO DEST ring address */
+	.reo_seq_wcss_umac_reg = 0x00a38000,
 	.reo2_ring_base = 0x00000578,
 	.reo1_misc_ctrl_addr = 0x00000b9c,
 	.reo1_sw_cookie_cfg0 = 0x0000006c,
@@ -592,6 +596,7 @@ const struct ath12k_hw_regs qcn6432_regs = {
 	.tcl_status_ring_base_lsb = 0x00000d48,
 
 	/* REO DEST ring address */
+	.reo_seq_wcss_umac_reg = 0x00a38000,
 	.reo2_ring_base = 0x00000578,
 	.reo1_misc_ctrl_addr = 0x00000b9c,
 	.reo1_sw_cookie_cfg0 = 0x0000006c,
@@ -1096,28 +1101,29 @@ static int ath12k_hal_srng_create_config_qcn9274(struct ath12k_hal *hal)
 		return -ENOMEM;
 
 	s = &hal->srng_config[HAL_REO_DST];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO1_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO1_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO1_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO1_RING_HP;
 	s->reg_size[0] = HAL_REO2_RING_BASE_LSB(hal) - HAL_REO1_RING_BASE_LSB(hal);
 	s->reg_size[1] = HAL_REO2_RING_HP - HAL_REO1_RING_HP;
 
 	s = &hal->srng_config[HAL_REO_EXCEPTION];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_SW0_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_SW0_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_SW0_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_SW0_RING_HP;
 
 	s = &hal->srng_config[HAL_REO_REINJECT];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_SW2REO_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_SW2REO_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_SW2REO_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_SW2REO_RING_HP;
 	s->reg_size[0] = HAL_SW2REO1_RING_BASE_LSB(hal) - HAL_SW2REO_RING_BASE_LSB(hal);
 	s->reg_size[1] = HAL_SW2REO1_RING_HP - HAL_SW2REO_RING_HP;
 
 	s = &hal->srng_config[HAL_REO_CMD];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_CMD_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_CMD_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_CMD_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_CMD_HP;
 
 	s = &hal->srng_config[HAL_REO_STATUS];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_STATUS_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_STATUS_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
+			  HAL_REO_STATUS_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_STATUS_HP;
 
 	s = &hal->srng_config[HAL_TCL_DATA];
 	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG + HAL_TCL1_RING_BASE_LSB(hal);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
index f6c9e1b10531..e405290b4c81 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
@@ -920,7 +920,7 @@ void ath12k_wifi7_hal_reo_init_cmd_ring_tlv32(struct ath12k_base *ab,
 
 void ath12k_wifi7_hal_reo_hw_setup(struct ath12k_base *ab)
 {
-	u32 reo_base = HAL_SEQ_WCSS_UMAC_REO_REG;
+	u32 reo_base = HAL_SEQ_WCSS_UMAC_REO_REG(&ab->hal);
 	struct ath12k_hal *hal = &ab->hal;
 	u32 ring_hash_map;
 	u32 val;
@@ -979,14 +979,14 @@ void ath12k_wifi7_hal_reo_shared_qaddr_cache_clear(struct ath12k_base *ab)
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 
 	lockdep_assert_held(&dp->dp_lock);
-	val = ath12k_hif_read32(ab, HAL_SEQ_WCSS_UMAC_REO_REG +
+	val = ath12k_hif_read32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
 				HAL_REO1_QDESC_ADDR(hal));
 
 	val |= u32_encode_bits(1, HAL_REO_QDESC_ADDR_READ_CLEAR_QDESC_ARRAY);
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG +
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
 			   HAL_REO1_QDESC_ADDR(hal), val);
 
 	val &= ~HAL_REO_QDESC_ADDR_READ_CLEAR_QDESC_ARRAY;
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG +
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
 			   HAL_REO1_QDESC_ADDR(hal), val);
 }
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 4fea79c57437..d20bce5c5f21 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -259,6 +259,7 @@ const struct ath12k_hw_regs wcn7850_regs = {
 	.gcc_gcc_pcie_hot_rst = 0x1e40304,
 
 	.qrtr_node_id = 0x1e03164,
+	.reo_seq_wcss_umac_reg = 0x00a38000,
 };
 
 static inline
@@ -653,27 +654,28 @@ int ath12k_hal_srng_create_config_wcn7850(struct ath12k_hal *hal)
 		return -ENOMEM;
 
 	s = &hal->srng_config[HAL_REO_DST];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO1_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO1_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO1_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO1_RING_HP;
 	s->reg_size[0] = HAL_REO2_RING_BASE_LSB(hal) - HAL_REO1_RING_BASE_LSB(hal);
 	s->reg_size[1] = HAL_REO2_RING_HP - HAL_REO1_RING_HP;
 
 	s = &hal->srng_config[HAL_REO_EXCEPTION];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_SW0_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_SW0_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_SW0_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_SW0_RING_HP;
 
 	s = &hal->srng_config[HAL_REO_REINJECT];
 	s->max_rings = 1;
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_SW2REO_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_SW2REO_RING_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_SW2REO_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_SW2REO_RING_HP;
 
 	s = &hal->srng_config[HAL_REO_CMD];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_CMD_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_CMD_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_CMD_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_CMD_HP;
 
 	s = &hal->srng_config[HAL_REO_STATUS];
-	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_STATUS_RING_BASE_LSB(hal);
-	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG + HAL_REO_STATUS_HP;
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
+			  HAL_REO_STATUS_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_STATUS_HP;
 
 	s = &hal->srng_config[HAL_TCL_DATA];
 	s->max_rings = 5;
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
index 92ea24634100..fb6c9f757486 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
@@ -68,6 +68,7 @@ const struct ath12k_hw_regs qcn9575_regs = {
 	.gcc_gcc_pcie_hot_rst = 0x1e38438,
 
 	.qrtr_node_id = 0x01e03300,
+	.reo_seq_wcss_umac_reg = 0x00f22000,
 	.unified_fw_board_id_reg = 0x1e03304,
 };
 

