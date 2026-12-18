Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A6F606A32F
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BjEbtmGm;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuZ18cb+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NSMdfroF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OYAZOK9yQchkICXjym/ouqd8WmX1TpF8NGwkGgJOdqQ=; b=BjEbtmGmBdSW/p
	Gp2rwmfdgnuzqi6eIkWnxnE83t642X4dZFAWXO3aA680Xa/6Lxwe2rX/3qbvHX7+/QVpdKh01ga+a
	4Okgkuf2XYz/41C0/u4gQ0/5JP9/ek6w+YXDyivJ1HTm8b7tXsNrRMpRFVtGQKCh23V9q7TSylxr5
	GPTczRWmm0I6rVrQpRvQ78HjXr3UqDP7M0lOL4K9DTay1jEXeL7M4ZsnlpT+APEw0cJ/iBOwrGTn4
	zCjzp13iG4eapw5P1KDCe2AjAXHWbBB7abU6e/LL1+39/U/IER/wNDlMX3WVQ8xQk7AiG3p5yEXRX
	3aOfVsRKyOVcpvR6Gr3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJj-00000002Cbi-2AsW;
	Fri, 18 Dec 2026 11:40:07 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJJ-00000002CT8-38Qx
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:40:01 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QeTE3767984
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=OYAZOK9yQch
	kICXjym/ouqd8WmX1TpF8NGwkGgJOdqQ=; b=UuZ18cb+/BCFd9hQZnKyveh32c7
	CmBJZXace4tpD/0PvkrH6PZYTPMw1JSB+WzWX1F42bN0wF41RSHxDcgijvBC9AjC
	2a/TyJU0AYOFgvaDY7ip+ClKVyMn2FkRDLOf/9HBbjRmXqWEC8bfzxIb1Dr1jE3b
	r3klnim+hsGndqxo1R+Fnh8auZ6FPU4syqfvOHMw5iMrp0WrcOeX0DyrYfU4JQ8E
	w5YYQKUfsRGEl12DLF1OCY+Ohfx4VAzvIWEhUUhwhj2U+X8yXK94CeoWF5iyWrMi
	TDa1nu6gZdbVgk4VQM9upY0hRwXhC7P7uJEF76LirTNjS9ptjwAV7B5x5wA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vhqq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:40 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so1818469eec.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593980; x=1798198780; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OYAZOK9yQchkICXjym/ouqd8WmX1TpF8NGwkGgJOdqQ=;
        b=NSMdfroFrJOfhyxqKAWWxnVHdN5vwEAU3WCtBDTnw67vAyOp5klIZI0T9y52ow3mW5
         xPiWccU/f7IR2KYCaVd8NvvDzImvTTxIzGN32lzAsNsDiv6Gal6dxYOrVA1DZbDx3g2b
         XQVNWWhJR4uIzfKT3jbX8n6up5MSPmFkR46Pz9GHkamsbHwFQz1U42/19kz2mmmeb05x
         FlTATIiKXRANbI5TjOQOsJL/0YmfTt6XTKaLqWCX0i3lcrgjXaq0Xpq6zzXJhASsflmU
         5XGIb+QWqUZPHaxC+AiXrjuLAxCBkTD1UzqT8Lt1CN+W/nNvhrjT0Y+DDaLf6ZZZPvD6
         a9pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593980; x=1798198780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OYAZOK9yQchkICXjym/ouqd8WmX1TpF8NGwkGgJOdqQ=;
        b=ICJ5m0+iB5v4TtCEPMXKPA8Fx6uAIHb8MY7UHV1551fH5gWP/OIORD29MTdjm36W02
         wwO6LE7qdrLTHyx2g80V/YekVPmrwLF47NHesUQWXDVCKMwKwUByKTtlD/2jL2hCGH9K
         zapOPmdNXu3UUR5OoRoLHnXiLndVEohDNHpgx6IO6waddsy7Jr7kKehBWFVYkIiuSmrg
         nnijaQfRCRT/dD9IdKs+bKfTWG4cNPYFHy8Epy4hKfQFILjMFHl5pfcydhGx7MuRPvPg
         dkAwBKZkP+qtU/XmK1fDQhEsFD2NIZW/TfJ4RB/R10lsWlFbzgalf1FcL+uVQKRiLMdi
         4lyw==
X-Gm-Message-State: AB4q+uEaxq1Bwe0l4gKlJ9LEdvvlPmOx40oShgJJGv/s7oG8K+R2IkXr
	7orTQxr+bZgkiEMMqNV3Gq3/HW1cj6uv+Ww0gEyXJa4V6jpzkj0WzMTGekwf5zwzw5mtVU2PRTV
	eYeIqoxC/zrCAeeXFHQ5ti2n2F/xaa6Ke/objf8Hk4Z9ErtIcDp/dW2M2JN6f5u4VKHxgIvB1
X-Gm-Gg: AZFdTZe4a+0VzBoldg7VkrvtIbocnpTWXUEln2USL52FB2iYWIIO/2+YmuKsV03c6xU
	YJdNfqnKAsg7Hct9HalAmPzByYJv40UsQveU/R5ohyytEhKaClzcaVrZECqSk3F2eLmkG+J+kTm
	xeSvWqJpkc/4tEbqnwkLyEb+cwa8MBoPW9FGggnbjNousu4Uoj+N7o4lZKcnPvxfD5FH2qRk6+c
	GwpwuR2G7YQX5nFjVXZ7YNbzvsOWgVWapif9fVKsGaRBn2J876QuXYMl6nvvLlXf8guEPnGZfT0
	Km1j7EntKWX855MlB9xrnBWdwQzn/YoDa6VUWx4ZV6B5aLR96P7ln3Sac7SLCiRQA3PcVOqLgWY
	TbdL1wqphkgSFXmTRf6sPggE4q12wMxLLENYSxhLLeE9Q4AT9y6RSn5Y1k5r4G2uQvYPw8KxV5+
	ki8JaVP7ZEiMjjrsQYBf5HpmOugwKaVnwXs+mQg5uiIMqvZiFOtfK3HU3YUH9SVq/7DEV0yojVB
	QcN
X-Received: by 2002:a05:7300:a286:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a7266503fmr5748625eec.30.1797593979713;
        Fri, 18 Dec 2026 03:39:39 -0800 (PST)
X-Received: by 2002:a05:7300:a286:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a7266503fmr5748585eec.30.1797593978925;
        Fri, 18 Dec 2026 03:39:38 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:38 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 07/15] wifi: ath12k: configure QCN9575 REO SRNGs
Date: Fri, 18 Dec 2026 17:08:59 +0530
Message-ID: <20261218113907.2492733-8-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: leMit3Rko1ESBwM2PeHsFj3IvgHvBbMu
X-Proofpoint-GUID: leMit3Rko1ESBwM2PeHsFj3IvgHvBbMu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXxPws7Eleq9wF
 cfDaMOEh0qs1Q8TWo1TUlf+mXREIz6Sf+oB0RIhRa2nsQPognPLyd1ZWh6jvU2HzqUuLLDeLaAR
 tr07aUZENe0mJdxIqHoI2VPJx+xgiMkR3vonVU4TU3mAKLtEAgbddXYAxR46IBezQfny26Vc62q
 sC+0clmoU79cwBEl5ZCSV1C2TnMGlJCFbySMeUN6/9Ugj/ZoJxCrSR0vrESugvUo8d1Nnakeybt
 potqKuVCnFx4lL7AB9bxqLOKtA123CZSVh0N5l1CmNS9ofM2uvJs3VtsyA1uDgStH+pd6ZdipT1
 Rg/WRXsAKPaf+JAfg9jKMbaa/eARVByHt9I2jOmgq6PGnyumOlbQjWEb53jKUrkOeUXBJdOXyAL
 UuX9qecb8r1XlfuQSJv5m2I0BJpKgwA2JI3GKgB+AUDdgFBp4VJQ5nlGlvsVJMBX6wy0/tny501
 6rax7KgCstqU05CU+uQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX2Fm32kYqaRey
 E+KYdOFb63enBU9U5KMNM/IGnFu187vu2sGzhw7zmF6bgvTolCeoOv5QQAMywkGLmiAs9SCU/hI
 Pxkacfu8bTYDyVZMGsO1pmbhquZp14s=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b251b7c cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=w0SHR2cRKoeY9muQEkQA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_033942_528838_86CA38DD 
X-CRM114-Status: GOOD (  20.64  )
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

QCN9575 requires REO destination and exception rings for receive
traffic, reinjection rings for returning packets to REO, and command
and status rings for REO control. Its HAL configuration does not yet
describe these rings.

Add the REO ring configuration, register definitions and descriptor
layouts needed for datapath initialization. Provide the register
strides for multiple ring instances and use distinct common ring
identifiers for receive destination and exception rings so their
ranges do not overlap.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wifi8/hal.h   |  27 +++
 .../net/wireless/ath/ath12k/wifi8/hal_desc.h  | 196 ++++++++++++++++++
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.c   |  80 +++++++
 3 files changed, 303 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.h b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
index 736a767b4025..b311224a6075 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
@@ -50,8 +50,30 @@
 #define HAL_REO1_RING_HP			0x00003078
 #define HAL_REO1_RING_TP			0x0000307c
 
+#define HAL_REO2_RING_HP			0x00003080
+
 #define HAL_REO1_RING_TP_OFFSET			(HAL_REO1_RING_TP - HAL_REO1_RING_HP)
 
+/* REO CMD R2 address */
+#define HAL_REO_CMD_HP				0x00003020
+
+/* REO CMD R0 address - priority cmd ring for SMD */
+#define HAL_REO_CMD1_RING_BASE_LSB		0x000007d0
+
+/* REO CMD R2 address - priority cmd ring for SMD */
+#define HAL_REO_CMD1_HP				0x00003070
+
+/* SW2REO R2 address */
+#define HAL_SW2REO_RING_HP			0x00003028
+#define HAL_SW2REO1_RING_HP			0x00003030
+
+/* REO status address */
+#define HAL_REO_STATUS_HP			0x00003128
+
+/* REO2SW6 exception ring registers */
+#define HAL_REO2SW6_RING_BASE_LSB	0x00000aa0
+#define HAL_REO2SW6_RING_HP		0x000030a0
+
 /* CE ring R0 address */
 #define HAL_CE_DST_RING_BASE_LSB		0x00000000
 #define HAL_CE_DST_STATUS_RING_BASE_LSB		0x00000058
@@ -92,6 +114,11 @@
 #define HAL_REO1_RING_PRDR_INT_SETUP_BATCH_COUNTER_THOLD GENMASK(14, 0)
 #define HAL_REO1_RING_MSI1_BASE_MSB_MSI1_ENABLE		BIT(8)
 #define HAL_REO1_RING_MSI1_BASE_MSB_ADDR		GENMASK(7, 0)
+#define HAL_REO_REO2SW1_RING_BASE_MSB_RING_SIZE	GENMASK(19, 0)
+#define HAL_REO_REO2SW6_RING_BASE_MSB_RING_SIZE	GENMASK(19, 0)
+#define HAL_REO_SW2REO_RING_BASE_MSB_RING_SIZE		GENMASK(15, 0)
+#define HAL_REO_CMD_RING_BASE_MSB_RING_SIZE		GENMASK(15, 0)
+#define HAL_REO_STATUS_RING_BASE_MSB_RING_SIZE		GENMASK(15, 0)
 
 /* CE ring bit field mask and shift */
 #define HAL_CE_DST_R0_DEST_CTRL_MAX_LEN			GENMASK(15, 0)
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h b/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
index d3aab326e29f..1f1b8ec0db2b 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
@@ -85,6 +85,202 @@ struct hal_ce_srng_dst_status_desc {
 	__le16 rsvd1;
 } __packed;
 
+struct hal_rx_mpdu_desc {
+	__le32 info0;
+	__le32 peer_meta_data;
+} __packed;
+
+/*
+ * hal_rx_mpdu_desc
+ *		Producer: RXDMA
+ *		Consumer: REO/SW/FW
+ *
+ * msdu_count
+ *		The number of MSDUs within the MPDU
+ *
+ * fragment_flag
+ *		When set, this MPDU is a fragment and REO should forward this
+ *		fragment MPDU to the REO destination ring without any reorder
+ *		checks, pn checks or bitmap update. This implies that REO is
+ *		forwarding the pointer to the MSDU link descriptor.
+ *
+ * mpdu_retry_bit
+ *		The retry bit setting from the MPDU header of the received frame
+ *
+ * ampdu_flag
+ *		Indicates the MPDU was received as part of an A-MPDU.
+ *
+ * bar_frame
+ *		Indicates the received frame is a BAR frame. After processing,
+ *		this frame shall be pushed to SW or deleted.
+ *
+ * valid_pn
+ *		When not set, REO will not perform a PN sequence number check.
+ *
+ * raw_mpdu
+ *		Field only valid when first_msdu_in_mpdu_flag is set. Indicates
+ *		the MSDU buffer contains a 'RAW' MPDU. This
+ *		'RAW' MPDU might be spread out over multiple MSDU buffers.
+ *
+ * more_fragment_flag
+ *		The More Fragment bit setting from the MPDU header of the
+ *		received frame
+ *
+ * mpdu_qos_control_valid
+ *		When set, the MPDU has a QoS control field
+ *
+ * tid
+ *		Field only valid when mpdu_qos_control_valid is set
+ */
+
+struct hal_rx_msdu_desc {
+	__le32 info0;
+} __packed;
+
+struct hal_rx_msdu_stream_desc_info {
+	__le16 rsvd0;
+} __packed;
+
+struct hal_rx_mpdu_ext_desc_info {
+	__le32 info0;
+} __packed;
+
+struct hal_reo_dest_ring {
+	struct ath12k_buffer_addr buf_addr_info;
+	struct hal_rx_mpdu_desc rx_mpdu_info;
+	struct hal_rx_mpdu_ext_desc_info rx_mpdu_ext_info;
+	union {
+		struct hal_rx_msdu_desc rx_msdu_info;
+		__le32 info2;
+	};
+	__le32 info0;
+	struct hal_rx_msdu_stream_desc_info rx_msdu_stream_info;
+	__le16 rsvd0;
+} __packed;
+
+struct hal_rx_reo_mpdu_desc_info {
+	__le32 info0;
+	__le32 peer_meta_data;
+	__le32 info1;
+	__le32 pn_31_0;
+	__le16 pn_47_32;
+	__le16 rsvd0;
+	__le32 rx_preamble_timestamp;
+	__le16 phy_lmac_latency;
+	__le16 rsvd1;
+} __packed;
+
+struct hal_reo_entrance_ring {
+	struct ath12k_buffer_addr buf_addr_info;
+	struct hal_rx_reo_mpdu_desc_info rx_reo_mpdu_info;
+	__le32 rx_reo_queue_desc_addr_31_0;
+	__le32 info0;
+	__le32 info1;
+	__le16 phy_ppdu_id;
+	__le16 rsvd0;
+	__le16 receive_queue_number;
+	__le16 rsvd1;
+	__le32 rsvd2[2];
+} __packed;
+
+struct hal_reo_cmd_hdr {
+	__le32 info0;
+} __packed;
+
+struct hal_reo_status_hdr {
+	__le32 info0;
+	__le32 timestamp;
+} __packed;
+
+/*
+ * hal_reo_status_hdr
+ *		Producer: REO
+ *		Consumer: SW
+ *
+ * status_num
+ *		The value in this field is equal to the REO command number.
+ *		This field correlates statuses with REO commands.
+ *
+ * execution_time (in us)
+ *		The amount of time REO took to execute the command. Note that
+ *		this time does not include the duration of the command waiting
+ *		in the command ring, before the execution started.
+ *
+ * execution_status
+ *		Execution status of the command; see enum hal_reo_cmd_status.
+ */
+
+struct hal_reo_get_queue_stats {
+	struct hal_reo_cmd_hdr cmd;
+	__le32 queue_addr_lo;
+	__le32 info0;
+	__le32 rsvd0[6];
+	__le32 tlv64_pad;
+} __packed;
+
+/*
+ * hal_reo_get_queue_stats
+ *		Producer: SW
+ *		Consumer: REO
+ *
+ * cmd
+ *		Details for command execution tracking purposes.
+ *
+ * queue_addr_lo
+ *		Address (lower 32 bits) of the REO queue descriptor.
+ *
+ * queue_addr_hi
+ *		Address (upper 8 bits) of the REO queue descriptor.
+ *
+ * clear_stats
+ *		Clear stats settings. When set, clear the stats after
+ *		generating the status.
+ *
+ *		The following statistics will be cleared.
+ *		Timeout_count
+ *		Forward_due_to_bar_count
+ *		Duplicate_count
+ *		Frames_in_order_count
+ *		BAR_received_count
+ *		MPDU_Frames_processed_count
+ *		MSDU_Frames_processed_count
+ *		Total_processed_byte_count
+ *		Late_receive_MPDU_count
+ *		window_jump_2k
+ *		Hole_count
+ */
+
+struct hal_reo_get_queue_stats_status {
+	struct hal_reo_status_hdr hdr;
+	__le32 info0;
+	__le32 pn_31_0;
+	__le16 pn_47_32;
+	__le16 info1;
+	__le32 info2;
+	__le32 rsvd0;
+	__le32 last_rx_enqueue_timestamp;
+	__le32 last_rx_dequeue_timestamp;
+	__le32 rx_bitmap_31_0;
+	__le32 rx_bitmap_63_32;
+	__le32 rx_bitmap_95_64;
+	__le32 rx_bitmap_127_96;
+	__le32 rx_bitmap_159_128;
+	__le32 rx_bitmap_191_160;
+	__le32 rx_bitmap_223_192;
+	__le32 rx_bitmap_255_224;
+	__le32 rx_bitmap_287_256;
+	__le32 info3;
+	__le16 info4;
+	__le16 duplicate_count;
+	__le32 info5;
+	__le32 mpdu_frames_processed_count;
+	__le32 msdu_frames_processed_count;
+	__le32 total_processed_byte_count;
+	__le32 info6;
+	__le16 aging_drop_mpdu_count;
+	__le16 info7;
+} __packed;
+
 struct hal_tcl_data_cmd {
 	struct ath12k_buffer_addr buf_addr_info;
 	__le32 info0;
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
index 788a281582b5..5233a5e13051 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
@@ -31,6 +31,48 @@ static const struct hal_srng_config hw_srng_config_template[HAL_MAX_RING_TYPES]
 		.ring_dir = HAL_SRNG_DIR_DST,
 		.max_size = HAL_CE_DST_STATUS_RING_BASE_MSB_RING_SIZE,
 	},
+	[HAL_REO_EXCEPTION] = {
+		.start_ring_id = HAL_SRNG_RING_ID_REO2SW6,
+		.max_rings = 1,
+		.entry_size = sizeof(struct hal_reo_dest_ring) >> 2,
+		.mac_type = ATH12K_HAL_SRNG_UMAC,
+		.ring_dir = HAL_SRNG_DIR_DST,
+		.max_size = HAL_REO_REO2SW6_RING_BASE_MSB_RING_SIZE,
+	},
+	[HAL_REO_DST] = {
+		.start_ring_id = HAL_SRNG_RING_ID_REO2SW1,
+		.max_rings = 5,
+		.entry_size = sizeof(struct hal_reo_dest_ring) >> 2,
+		.mac_type = ATH12K_HAL_SRNG_UMAC,
+		.ring_dir = HAL_SRNG_DIR_DST,
+		.max_size = HAL_REO_REO2SW1_RING_BASE_MSB_RING_SIZE,
+	},
+	[HAL_REO_REINJECT] = {
+		.start_ring_id = HAL_SRNG_RING_ID_SW2REO,
+		.max_rings = 2,
+		.entry_size = sizeof(struct hal_reo_entrance_ring) >> 2,
+		.mac_type = ATH12K_HAL_SRNG_UMAC,
+		.ring_dir = HAL_SRNG_DIR_SRC,
+		.max_size = HAL_REO_SW2REO_RING_BASE_MSB_RING_SIZE,
+	},
+	[HAL_REO_CMD] = {
+		.start_ring_id = HAL_SRNG_RING_ID_REO_CMD,
+		.max_rings = 2,
+		.entry_size = (sizeof(struct hal_tlv_64_hdr) +
+			       sizeof(struct hal_reo_get_queue_stats)) >> 2,
+		.mac_type = ATH12K_HAL_SRNG_UMAC,
+		.ring_dir = HAL_SRNG_DIR_SRC,
+		.max_size = HAL_REO_CMD_RING_BASE_MSB_RING_SIZE,
+	},
+	[HAL_REO_STATUS] = {
+		.start_ring_id = HAL_SRNG_RING_ID_REO_STATUS,
+		.max_rings = 1,
+		.entry_size = (sizeof(struct hal_tlv_64_hdr) +
+			       sizeof(struct hal_reo_get_queue_stats_status)) >> 2,
+		.mac_type = ATH12K_HAL_SRNG_UMAC,
+		.ring_dir = HAL_SRNG_DIR_DST,
+		.max_size = HAL_REO_STATUS_RING_BASE_MSB_RING_SIZE,
+	},
 	[HAL_TCL_DATA] = {
 		.start_ring_id = HAL_SRNG_RING_ID_SW2TCL1,
 		.max_rings = 6,
@@ -92,6 +134,7 @@ const struct ath12k_hw_regs qcn9575_regs = {
 	.tcl_status_ring_base_lsb = 0x00001cfc,
 
 	/* REO DEST ring address */
+	.reo2_ring_base = 0x000008c0,
 	.reo1_ring_base_lsb = 0x00000848,
 	.reo1_ring_base_msb = 0x0000084c,
 	.reo1_ring_id = 0x00000850,
@@ -103,6 +146,16 @@ const struct ath12k_hw_regs qcn9575_regs = {
 	.reo1_ring_msi1_base_msb = 0x00000894,
 	.reo1_ring_msi1_data = 0x00000898,
 
+	/* REO Reinject ring address */
+	.sw2reo_ring_base = 0x00000344,
+	.sw2reo1_ring_base = 0x000003bc,
+
+	/* REO CMD ring address */
+	.reo_cmd_ring_base = 0x000002cc,
+
+	/* REO STATUS ring address */
+	.reo_status_ring_base = 0x0000135c,
+
 	/* CE base address */
 	.umac_ce0_src_reg_base = 0x01b80000,
 	.umac_ce0_dest_reg_base = 0x01b81000,
@@ -130,6 +183,33 @@ static int ath12k_hal_srng_create_config_qcn9575(struct ath12k_hal *hal)
 	if (!hal->srng_config)
 		return -ENOMEM;
 
+	s = &hal->srng_config[HAL_REO_DST];
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO1_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO1_RING_HP;
+	s->reg_size[0] = HAL_REO2_RING_BASE_LSB(hal) - HAL_REO1_RING_BASE_LSB(hal);
+	s->reg_size[1] = HAL_REO2_RING_HP - HAL_REO1_RING_HP;
+
+	s = &hal->srng_config[HAL_REO_EXCEPTION];
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO2SW6_RING_BASE_LSB;
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO2SW6_RING_HP;
+
+	s = &hal->srng_config[HAL_REO_REINJECT];
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_SW2REO_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_SW2REO_RING_HP;
+	s->reg_size[0] = HAL_SW2REO1_RING_BASE_LSB(hal) - HAL_SW2REO_RING_BASE_LSB(hal);
+	s->reg_size[1] = HAL_SW2REO1_RING_HP - HAL_SW2REO_RING_HP;
+
+	s = &hal->srng_config[HAL_REO_CMD];
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_CMD_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_CMD_HP;
+	s->reg_size[0] = HAL_REO_CMD1_RING_BASE_LSB - HAL_REO_CMD_RING_BASE_LSB(hal);
+	s->reg_size[1] = HAL_REO_CMD1_HP - HAL_REO_CMD_HP;
+
+	s = &hal->srng_config[HAL_REO_STATUS];
+	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
+			  HAL_REO_STATUS_RING_BASE_LSB(hal);
+	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO_STATUS_HP;
+
 	s = &hal->srng_config[HAL_TCL_DATA];
 	s->reg_start[0] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL1_RING_BASE_LSB(hal);
 	s->reg_start[1] = HAL_SEQ_WCSS_UMAC_TCL_REG(hal) + HAL_TCL1_RING_HP;

