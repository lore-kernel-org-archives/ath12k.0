Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA00606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LJRqIuPS;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gs7lDvve;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJHsCgI7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TrWQu8/0mXk3rWVvqFhrLkqnPQgyH8IU9ZozavMy/P0=; b=LJRqIuPSr+9Zpa
	FNylkLFL+S1NxBr3NbM+3dc+IQ7m2LmhJ07YglpDWbCB4HSjVaMjXs7dd1sOf+uk9NKV3JDZWMc5e
	j5Z8PeQozR9ENP2oq2FNQoB4dR3hLoSC5ElfSe/7daOCtgwBdQZRwmAzxQx55NPcAFFAKpMepAveo
	n3wVF9yKgCKAJZV+kDvJxIFnqmv2DvRFCMWsYR0d2Ec8dVg4jdKbpIXOVM4tWA4aIogDl/RtpdtRk
	42LjMBStH/Yp9Q+cXkAzLbDT9eZ6pY//TE21iz3KH/VKh6FQXhd0yWDORK7dh04AbxRuDNtJts4El
	axdvVG6uK8Q+v9HORHfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJk-00000002Ccm-00xd;
	Fri, 18 Dec 2026 11:40:10 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJP-00000002CTo-1iBc
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:40:02 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PvCC2852096
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=TrWQu8/0mXk
	3rWVvqFhrLkqnPQgyH8IU9ZozavMy/P0=; b=gs7lDvveT5JJmki/TuL+BOzVYOW
	bWNOKUCiLFcU/k/vwy6B+JmAJEDc+jS7zi7cPHqRzlgj28xAf7wtOts30PjrDAgG
	mAcBGejuGw2/ofC2RYi4q2wh7cjefa7SaHllI00fE7v6WNhSuCASe6W21tyb76zz
	wNwhbdfg4+C9tqaneKZ3GKJuQrrNUO3KP0UBnZamxQp5JQuzwTNJF1QyKTTczgZM
	8mdCfgT3CY8TbeJPYZPXK1gl1vqhUIMfjNvd6fUUjLsObcOWzTO6weUFILp00f0l
	ueUoJew1nqcRMMTX3bwNhHhennuhAU6X0TcJzTSyF6WPPFLxGa2MHpIj4Eg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb981x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:46 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2266018eec.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593985; x=1798198785; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TrWQu8/0mXk3rWVvqFhrLkqnPQgyH8IU9ZozavMy/P0=;
        b=IJHsCgI7J8Itn++971YVpyDx+/CQGj0tbK3j3JgIrlhNZgsAqrM7rl4t0bfF4noTJ+
         Skq3DXw9Pzq3ubAYrWld82JGqAOGMJEeLP0lMwj6Q+rQZFS1JG5m8HTDpA8Re9BVK79F
         h/cr/Gc8Ibcem4UrLu6AxiC/iG3eGIhdDw5X0RBWMpwDzTLkn8WdbsbuecGV2Fr+bIQL
         uJh2tEioezEKiNDyZMA1kCFrI167P7uI+397rTYc3Wxj/Gxak+hUdbr1avjRrvJPUJ2E
         4dSx8BheSXY84nlWLWNMadNfNt8K/lfvZmxgTRjO6WQToH8R0e8IcVcx00wEAho2fckt
         2pvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593985; x=1798198785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TrWQu8/0mXk3rWVvqFhrLkqnPQgyH8IU9ZozavMy/P0=;
        b=FripR3BVIgLe9mD0jwrdONhcnnboeEQxGxcZN1E9e9RBc4dcGpEhS740mxDDW759PP
         dcxkSjbHE0gQo3vSp7Kby/pgEG2enrJmXDgiZw8TiiflKQAyTRg0+XTr0BnHvPOB7MIr
         GAYyw/Xt8F4+XnH8tjCgbcXYfeCdiB3gzN+86nIxlRWeb61kB3aHs742bjsEQYJtOrNQ
         o1rtfe+zlYSAulwNqRUoXjr1Zx+vYw+anLc3Rj7zmbhbd9SByE1kDeFYzvwJhYlw6JfZ
         sMwGxqa0+Zk4Ib2ZF0btsFybU6/0bUD2xMfSqwYtPYj7siikTbjJhz+YRog7A2utCOFX
         +g8g==
X-Gm-Message-State: AB4q+uFGiCxQ9QQHconNvYLbWgGxNspa4BOe3ey9JGpADnem6OUZIUZQ
	Jkdr2UH2rmp48SnD/maX0xRjYbiUm8Fd4mrEilBmBZFGhcArxq6NQJV3waCbeb+QGaNWQbTXAa4
	dyGZgpGAOdFn930r4A94gbWHvhXFJLGMS+4a2cU4wb9oGkpFHlVFyo/kXd3QKCtRWz9Ci1Lzn
X-Gm-Gg: AZFdTZcNrF0LIQ2gwZmmMsH1KSJVBEZyfQVAH1PAchgHmv0NE+65XlAmiWxtA1SWjVF
	c00nTbJJ9N4NrizlrvV1g0Al7J2e6HrmIOWNMRP7c9vF/AovxePvlXa2C5uZAvQMwawjVbuDZcn
	omp0QnK1mU2uDZCOQRhIV1BGB+Ap3kfB+s4mumO4is5Nm6xDJbo5ElTAkCSI7amjkfvZKuV65kQ
	JPWLZseYxIuGgSsI/2auyrcMUHC+2AyoujnYULpVvs6LeATjbKBCyTF66gH4jilFReahrWB+a93
	Oa5+8wPWDrdEtCs6foXD22VmEpxrIdLhVyfR159EErFQjAJq2rEJolPwqzHa84rEGu/Fh/Hc8Nm
	09WpRGo+KKxeCK+zD4NJ+RGm1DqJ49hr2EHIDz/fO/bptF8YhjPWzM1frGRoXg4j8ID05iG+4zw
	acupn0Rclrr6fGCuNOQ85V5e7uOUHgWJRjJ0muSv3PptLuOb3SKXoDJIWXG9KKQHnZmzQY9cAl/
	uI2
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr6694172eec.28.1797593985130;
        Fri, 18 Dec 2026 03:39:45 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr6694138eec.28.1797593984261;
        Fri, 18 Dec 2026 03:39:44 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:43 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 09/15] wifi: ath12k: move shared descriptor helpers to common HAL
Date: Fri, 18 Dec 2026 17:09:01 +0530
Message-ID: <20261218113907.2492733-10-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: alrsUnNKZGK7CFqBSSIKrAwio6No6vaP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXwrEw2oSiUy0L
 uNWwKWyTlZ7XoCZTx4lBbu5R46rbZEZ4J2xC/k7OF7ZymknAojy8HcTHZXRFPMvIw4oKNS8ApDs
 a1MARZWOrd0ECIf7lY3fMRMRrlEDRk0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXz31tGAb6M16n
 Zb5sOCuWCcu9Qpnlo8J4iC+1P3B4/0R4X4X2FklK5Ctydj0vj29mGf+fVOL0GlWvgu0h66OkdlG
 p+mlpehwr4dYm4g6fsoqeYyNpged2LWIOBoSL4aZLM20x/HlDXLWXk18pL6+VXqhG5YdB3s7f17
 hMGODhfPcyKzWuif1qqEjh+xxBfsChzqrQl1TzIsDHa444ub+dYWiN5BoJO5fJe6qYuIOk0WfHj
 KtdxGTa3Etnz2e29SI4MlCTO8IvHA5gtT4VCxMXFsCAiGtXTVbXYUR3sEEHhaEmby8oeO+H7DAU
 g0AF8lnzlwLJmybCwHEp7ma+oHfuHD4HRD9zXjVTfhOUtgrNbGUVZCwSBCwnIEv/p6WVzrmXRQB
 EsPw4IXsNrQcs9oDRiw9ySRYKcEC3CXl7mEo8nrgm+lkDWNkkG4obyKfe9NsTUcoXkG7hdQCtwi
 4ORLZQ+Ge2HZhCFNtlA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b251b82 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=i3yRcKgp8xQ_KCskRMkA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: alrsUnNKZGK7CFqBSSIKrAwio6No6vaP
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
X-CRM114-CacheID: sfid-20261218_033949_918662_C558417B 
X-CRM114-Status: GOOD (  17.98  )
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

Buffer address access, link-descriptor programming, REO queue lookup
configuration and 64-bit REO command-ring initialization use the same
layouts and programming sequence across the supported architectures.

Move these helpers and their shared definitions to common HAL. Update
Wi-Fi 7 callers and operation tables, and remove the replaced callbacks
and duplicate definitions. Keep idle-link return-manager selection in
an architecture callback so Wi-Fi 7 retains its device-dependent choice.

Preserve the register accesses, descriptor contents and command numbering.
QCC2072 continues to use its existing 32-bit command-ring initializer.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/hal.c         | 72 ++++++++++++++++---
 drivers/net/wireless/ath/ath12k/hal.h         | 25 ++++---
 .../net/wireless/ath/ath12k/wifi7/dp_mon.c    | 13 ++--
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 10 +--
 drivers/net/wireless/ath/ath12k/wifi7/hal.c   | 53 +-------------
 drivers/net/wireless/ath/ath12k/wifi7/hal.h   | 16 +----
 .../net/wireless/ath/ath12k/wifi7/hal_desc.h  |  5 --
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  8 +--
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   | 10 +--
 .../net/wireless/ath/ath12k/wifi7/hal_rx.c    | 49 -------------
 .../net/wireless/ath/ath12k/wifi7/hal_rx.h    |  7 --
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   | 10 +--
 .../net/wireless/ath/ath12k/wifi8/hal_desc.h  |  4 --
 13 files changed, 94 insertions(+), 188 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/hal.c b/drivers/net/wireless/ath/ath12k/hal.c
index 9d6c84f9ce15..a73e47be6459 100644
--- a/drivers/net/wireless/ath/ath12k/hal.c
+++ b/drivers/net/wireless/ath/ath12k/hal.c
@@ -129,22 +129,35 @@ void ath12k_hal_tx_configure_bank_register(struct ath12k_base *ab,
 
 void ath12k_hal_reoq_lut_addr_read_enable(struct ath12k_base *ab)
 {
-	ab->hal.ops->reoq_lut_addr_read_enable(ab);
+	struct ath12k_hal *hal = &ab->hal;
+	u32 val;
+
+	val = ath12k_hif_read32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
+				HAL_REO1_QDESC_ADDR(hal));
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
+			   HAL_REO1_QDESC_ADDR(hal),
+			   val | HAL_REO_QDESC_ADDR_READ_LUT_ENABLE);
 }
 
 void ath12k_hal_reoq_lut_set_max_peerid(struct ath12k_base *ab)
 {
-	ab->hal.ops->reoq_lut_set_max_peerid(ab);
+	struct ath12k_hal *hal = &ab->hal;
+
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
+			   HAL_REO1_QDESC_MAX_PEERID(hal),
+			   HAL_REO_QDESC_MAX_PEERID);
 }
 
 void ath12k_hal_write_ml_reoq_lut_addr(struct ath12k_base *ab, dma_addr_t paddr)
 {
-	ab->hal.ops->write_ml_reoq_lut_addr(ab, paddr);
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(&ab->hal) +
+			   HAL_REO1_QDESC_LUT_BASE1(&ab->hal), paddr);
 }
 
 void ath12k_hal_write_reoq_lut_addr(struct ath12k_base *ab, dma_addr_t paddr)
 {
-	ab->hal.ops->write_reoq_lut_addr(ab, paddr);
+	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(&ab->hal) +
+			   HAL_REO1_QDESC_LUT_BASE0(&ab->hal), paddr);
 }
 
 void ath12k_hal_setup_link_idle_list(struct ath12k_base *ab,
@@ -161,6 +174,32 @@ void ath12k_hal_reo_hw_setup(struct ath12k_base *ab)
 	ab->hal.ops->reo_hw_setup(ab);
 }
 
+void ath12k_hal_reo_init_cmd_ring_tlv64(struct ath12k_base *ab,
+					struct hal_srng *srng)
+{
+	struct hal_srng_params params;
+	struct hal_reo_cmd_hdr *cmd;
+	struct hal_tlv_64_hdr *tlv;
+	int i, cmd_num = 1;
+	int entry_size;
+	u8 *entry;
+
+	memset(&params, 0, sizeof(params));
+
+	entry_size = ath12k_hal_srng_get_entrysize(ab, HAL_REO_CMD);
+	ath12k_hal_srng_get_params(ab, srng, &params);
+	entry = (u8 *)params.ring_base_vaddr;
+
+	for (i = 0; i < params.num_entries; i++) {
+		tlv = (struct hal_tlv_64_hdr *)entry;
+		cmd = (struct hal_reo_cmd_hdr *)tlv->value;
+		cmd->info0 = le32_encode_bits(cmd_num++,
+					      HAL_REO_CMD_HDR_INFO0_CMD_NUMBER);
+		entry += entry_size;
+	}
+}
+EXPORT_SYMBOL(ath12k_hal_reo_init_cmd_ring_tlv64);
+
 void ath12k_hal_reo_init_cmd_ring(struct ath12k_base *ab, struct hal_srng *srng)
 {
 	ab->hal.ops->reo_init_cmd_ring(ab, srng);
@@ -176,15 +215,23 @@ void ath12k_hal_rx_buf_addr_info_set_mgr(struct ath12k_hal *hal,
 					 struct ath12k_buffer_addr *binfo,
 					 dma_addr_t paddr, u32 cookie, u8 manager)
 {
-	hal->ops->rx_buf_addr_info_set(binfo, paddr, cookie, manager);
+	u32 paddr_lo, paddr_hi;
+
+	paddr_lo = lower_32_bits(paddr);
+	paddr_hi = upper_32_bits(paddr);
+	binfo->info0 = le32_encode_bits(paddr_lo, BUFFER_ADDR_INFO0_ADDR);
+	binfo->info1 = le32_encode_bits(paddr_hi, BUFFER_ADDR_INFO1_ADDR) |
+		       le32_encode_bits(cookie, BUFFER_ADDR_INFO1_SW_COOKIE) |
+		       le32_encode_bits(manager, BUFFER_ADDR_INFO1_RET_BUF_MGR);
 }
+EXPORT_SYMBOL(ath12k_hal_rx_buf_addr_info_set_mgr);
 
 void ath12k_hal_rx_buf_addr_info_set(struct ath12k_hal *hal,
 				     struct ath12k_buffer_addr *binfo,
 				     dma_addr_t paddr, u32 cookie)
 {
-	hal->ops->rx_buf_addr_info_set(binfo, paddr, cookie,
-				       hal->hal_params->rx_buf_rbm);
+	ath12k_hal_rx_buf_addr_info_set_mgr(hal, binfo, paddr, cookie,
+					    hal->hal_params->rx_buf_rbm);
 }
 EXPORT_SYMBOL(ath12k_hal_rx_buf_addr_info_set);
 
@@ -193,8 +240,12 @@ void ath12k_hal_rx_buf_addr_info_get(struct ath12k_hal *hal,
 				     dma_addr_t *paddr, u32 *msdu_cookies,
 				     u8 *rbm)
 {
-	hal->ops->rx_buf_addr_info_get(binfo, paddr, msdu_cookies, rbm);
+	*paddr = (((u64)le32_get_bits(binfo->info1, BUFFER_ADDR_INFO1_ADDR)) << 32) |
+		le32_get_bits(binfo->info0, BUFFER_ADDR_INFO0_ADDR);
+	*msdu_cookies = le32_get_bits(binfo->info1, BUFFER_ADDR_INFO1_SW_COOKIE);
+	*rbm = le32_get_bits(binfo->info1, BUFFER_ADDR_INFO1_RET_BUF_MGR);
 }
+EXPORT_SYMBOL(ath12k_hal_rx_buf_addr_info_get);
 
 void ath12k_hal_rx_msdu_list_get(struct ath12k_hal *hal, struct ath12k *ar,
 				 void *link_desc,
@@ -407,7 +458,10 @@ void ath12k_hal_set_link_desc_addr(struct ath12k_hal *hal,
 				   struct hal_wbm_link_desc *desc, u32 cookie,
 				   dma_addr_t paddr)
 {
-	hal->ops->set_link_desc_addr(hal, desc, cookie, paddr);
+	u8 rbm = hal->ops->get_idle_link_rbm(hal);
+
+	ath12k_hal_rx_buf_addr_info_set_mgr(hal, &desc->buf_addr_info,
+					    paddr, cookie, rbm);
 }
 
 void *ath12k_hal_srng_dst_peek(struct ath12k_base *ab, struct hal_srng *srng)
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index aea2fa004176..38a44c1e3c3b 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -27,6 +27,9 @@ struct ath12k_base;
 #define HAL_RX_MAX_MPDU		256
 #define HAL_RX_NUM_WORDS_PER_PPDU_BITMAP	(HAL_RX_MAX_MPDU >> 5)
 
+#define HAL_REO_QDESC_MAX_PEERID		8191
+#define HAL_REO_QDESC_ADDR_READ_LUT_ENABLE	BIT(7)
+
 #define HAL_REO1_SW_COOKIE_CFG_CMEM_BASE_ADDR_MSB	GENMASK(7, 0)
 #define HAL_REO1_SW_COOKIE_CFG_COOKIE_PPT_MSB		GENMASK(12, 8)
 #define HAL_REO1_SW_COOKIE_CFG_COOKIE_SPT_MSB		GENMASK(17, 13)
@@ -877,6 +880,12 @@ struct hal_wbm_link_desc {
 	struct ath12k_buffer_addr buf_addr_info;
 } __packed;
 
+#define HAL_REO_CMD_HDR_INFO0_CMD_NUMBER	GENMASK(15, 0)
+
+struct hal_reo_cmd_hdr {
+	__le32 info0;
+} __packed;
+
 /* srng flags */
 #define HAL_SRNG_FLAGS_MSI_SWAP			0x00000008
 #define HAL_SRNG_FLAGS_RING_PTR_SWAP		0x00000010
@@ -1543,16 +1552,9 @@ struct hal_ops {
 	void (*ce_dst_set_desc)(struct hal_ce_srng_dest_desc *desc,
 				dma_addr_t paddr);
 	u32 (*ce_dst_status_get_length)(struct hal_ce_srng_dst_status_desc *desc);
-	void (*set_link_desc_addr)(struct ath12k_hal *hal,
-				   struct hal_wbm_link_desc *desc, u32 cookie,
-				   dma_addr_t paddr);
+	u8 (*get_idle_link_rbm)(struct ath12k_hal *hal);
 	void (*tx_configure_bank_register)(struct ath12k_base *ab,
 					   u32 bank_config, u8 bank_id);
-	void (*reoq_lut_addr_read_enable)(struct ath12k_base *ab);
-	void (*reoq_lut_set_max_peerid)(struct ath12k_base *ab);
-	void (*write_ml_reoq_lut_addr)(struct ath12k_base *ab,
-				       dma_addr_t paddr);
-	void (*write_reoq_lut_addr)(struct ath12k_base *ab, dma_addr_t paddr);
 	void (*setup_link_idle_list)(struct ath12k_base *ab,
 				     struct hal_wbm_idle_scatter_list *sbuf,
 				     u32 nsbufs, u32 tot_link_desc,
@@ -1561,11 +1563,6 @@ struct hal_ops {
 				  struct hal_srng *srng);
 	void (*reo_shared_qaddr_cache_clear)(struct ath12k_base *ab);
 	void (*reo_hw_setup)(struct ath12k_base *ab);
-	void (*rx_buf_addr_info_set)(struct ath12k_buffer_addr *binfo,
-				     dma_addr_t paddr, u32 cookie, u8 manager);
-	void (*rx_buf_addr_info_get)(struct ath12k_buffer_addr *binfo,
-				     dma_addr_t *paddr, u32 *msdu_cookies,
-				     u8 *rbm);
 	void (*cc_config)(struct ath12k_base *ab);
 	void (*rx_msdu_list_get)(struct ath12k *ar,
 				 void *link_desc,
@@ -1670,6 +1667,8 @@ void ath12k_hal_reoq_lut_set_max_peerid(struct ath12k_base *ab);
 void ath12k_hal_write_reoq_lut_addr(struct ath12k_base *ab, dma_addr_t paddr);
 void
 ath12k_hal_write_ml_reoq_lut_addr(struct ath12k_base *ab, dma_addr_t paddr);
+void ath12k_hal_reo_init_cmd_ring_tlv64(struct ath12k_base *ab,
+					struct hal_srng *srng);
 void ath12k_hal_reo_init_cmd_ring(struct ath12k_base *ab, struct hal_srng *srng);
 void ath12k_hal_reo_hw_setup(struct ath12k_base *ab);
 void ath12k_hal_rx_buf_addr_info_set_mgr(struct ath12k_hal *hal,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
index 8415ac0fdee1..60f24e41fe98 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
@@ -2613,7 +2613,8 @@ ath12k_wifi7_dp_mon_next_link_desc_get(struct ath12k_base *ab,
 
 	buf_addr_info = &msdu_link->buf_addr_info;
 
-	ath12k_wifi7_hal_rx_buf_addr_info_get(buf_addr_info, paddr, sw_cookie, rbm);
+	ath12k_hal_rx_buf_addr_info_get(&ab->hal, buf_addr_info, paddr,
+					sw_cookie, rbm);
 
 	*pp_buf_addr_info = buf_addr_info;
 }
@@ -2782,8 +2783,8 @@ ath12k_wifi7_dp_rx_mon_mpdu_pop(struct ath12k *ar, int mac_id,
 			list_add_tail(&desc_info->list, used_list);
 		}
 
-		ath12k_wifi7_hal_rx_buf_addr_info_set(&buf_info, paddr,
-						      sw_cookie, rbm);
+		ath12k_hal_rx_buf_addr_info_set_mgr(&ab->hal, &buf_info, paddr,
+						    sw_cookie, rbm);
 
 		ath12k_wifi7_dp_mon_next_link_desc_get(ab,
 						       msdu_link_desc, &paddr,
@@ -2938,7 +2939,7 @@ ath12k_wifi7_dp_rx_mon_buf_done(struct ath12k_base *ab, struct hal_srng *srng,
 	if (!status_desc)
 		return DP_MON_STATUS_NO_DMA;
 
-	ath12k_wifi7_hal_rx_buf_addr_info_get(status_desc, &paddr, &cookie, &rbm);
+	ath12k_hal_rx_buf_addr_info_get(hal, status_desc, &paddr, &cookie, &rbm);
 
 	buf_id = u32_get_bits(cookie, DP_RXDMA_BUF_COOKIE_BUF_ID);
 
@@ -3081,8 +3082,8 @@ ath12k_wifi7_dp_rx_reap_mon_status_ring(struct ath12k_base *ab, int mac_id,
 			pmon->buf_state = DP_MON_STATUS_REPLINISH;
 			break;
 		}
-		ath12k_wifi7_hal_rx_buf_addr_info_get(rx_mon_status_desc, &paddr,
-						      &cookie, &rbm);
+		ath12k_hal_rx_buf_addr_info_get(hal, rx_mon_status_desc, &paddr,
+						&cookie, &rbm);
 		if (paddr) {
 			buf_id = u32_get_bits(cookie, DP_RXDMA_BUF_COOKIE_BUF_ID);
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 82fd868245a6..0597c48a89ab 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -957,9 +957,9 @@ static int ath12k_wifi7_dp_rx_h_defrag_reo_reinject(struct ath12k_dp *dp,
 
 	ATH12K_SKB_RXCB(defrag_skb)->paddr = buf_paddr;
 
-	ath12k_wifi7_hal_rx_buf_addr_info_set(&msdu0->buf_addr_info, buf_paddr,
-					      desc_info->cookie,
-					      HAL_RX_BUF_RBM_SW3_BM);
+	ath12k_hal_rx_buf_addr_info_set_mgr(hal, &msdu0->buf_addr_info,
+					    buf_paddr, desc_info->cookie,
+					    HAL_RX_BUF_RBM_SW3_BM);
 
 	/* Fill mpdu details into reo entrance ring */
 	srng = &hal->srng_list[dp->reo_reinject_ring.ring_id];
@@ -976,8 +976,8 @@ static int ath12k_wifi7_dp_rx_h_defrag_reo_reinject(struct ath12k_dp *dp,
 	}
 	memset(reo_ent_ring, 0, sizeof(*reo_ent_ring));
 
-	ath12k_wifi7_hal_rx_buf_addr_info_set(&reo_ent_ring->buf_addr_info, link_paddr,
-					      cookie, idle_link_rbm);
+	ath12k_hal_rx_buf_addr_info_set_mgr(hal, &reo_ent_ring->buf_addr_info,
+					    link_paddr, cookie, idle_link_rbm);
 
 	mpdu_info = u32_encode_bits(1, RX_MPDU_DESC_INFO0_MSDU_COUNT) |
 		    u32_encode_bits(0, RX_MPDU_DESC_INFO0_FRAG_FLAG) |
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.c b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
index ee4a5d173ceb..b1a09fb552a8 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
@@ -483,22 +483,6 @@ void ath12k_wifi7_hal_ce_dst_set_desc(struct hal_ce_srng_dest_desc *desc,
 				 HAL_CE_DEST_DESC_ADDR_INFO_ADDR_HI);
 }
 
-void ath12k_wifi7_hal_set_link_desc_addr(struct ath12k_hal *hal,
-					 struct hal_wbm_link_desc *desc,
-					 u32 cookie, dma_addr_t paddr)
-{
-	enum hal_rx_buf_return_buf_manager rbm =
-		ath12k_wifi7_hal_get_idle_link_rbm(hal);
-
-	desc->buf_addr_info.info0 = le32_encode_bits((paddr & HAL_ADDR_LSB_REG_MASK),
-						     BUFFER_ADDR_INFO0_ADDR);
-	desc->buf_addr_info.info1 =
-			le32_encode_bits(((u64)paddr >> HAL_ADDR_MSB_REG_SHIFT),
-					 BUFFER_ADDR_INFO1_ADDR) |
-			le32_encode_bits(rbm, BUFFER_ADDR_INFO1_RET_BUF_MGR) |
-			le32_encode_bits(cookie, BUFFER_ADDR_INFO1_SW_COOKIE);
-}
-
 u32 ath12k_wifi7_hal_ce_dst_status_get_length(struct hal_ce_srng_dst_status_desc *desc)
 {
 	u32 len;
@@ -625,40 +609,6 @@ void ath12k_wifi7_hal_tx_configure_bank_register(struct ath12k_base *ab,
 			   bank_config);
 }
 
-void ath12k_wifi7_hal_reoq_lut_addr_read_enable(struct ath12k_base *ab)
-{
-	struct ath12k_hal *hal = &ab->hal;
-
-	u32 val = ath12k_hif_read32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
-				    HAL_REO1_QDESC_ADDR(hal));
-
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) + HAL_REO1_QDESC_ADDR(hal),
-			   val | HAL_REO_QDESC_ADDR_READ_LUT_ENABLE);
-}
-
-void ath12k_wifi7_hal_reoq_lut_set_max_peerid(struct ath12k_base *ab)
-{
-	struct ath12k_hal *hal = &ab->hal;
-
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(hal) +
-			   HAL_REO1_QDESC_MAX_PEERID(hal),
-			   HAL_REO_QDESC_MAX_PEERID);
-}
-
-void ath12k_wifi7_hal_write_reoq_lut_addr(struct ath12k_base *ab,
-					  dma_addr_t paddr)
-{
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(&ab->hal) +
-			   HAL_REO1_QDESC_LUT_BASE0(&ab->hal), paddr);
-}
-
-void ath12k_wifi7_hal_write_ml_reoq_lut_addr(struct ath12k_base *ab,
-					     dma_addr_t paddr)
-{
-	ath12k_hif_write32(ab, HAL_SEQ_WCSS_UMAC_REO_REG(&ab->hal) +
-			   HAL_REO1_QDESC_LUT_BASE1(&ab->hal), paddr);
-}
-
 void ath12k_wifi7_hal_cc_config(struct ath12k_base *ab)
 {
 	u32 cmem_base = ab->qmi.dev_mem[ATH12K_QMI_DEVMEM_CMEM_INDEX].start;
@@ -700,8 +650,7 @@ void ath12k_wifi7_hal_cc_config(struct ath12k_base *ab)
 	ath12k_hif_write32(ab, wbm_base + HAL_WBM_SW_COOKIE_CONVERT_CFG, val);
 }
 
-enum hal_rx_buf_return_buf_manager
-ath12k_wifi7_hal_get_idle_link_rbm(struct ath12k_hal *hal)
+u8 ath12k_wifi7_hal_get_idle_link_rbm(struct ath12k_hal *hal)
 {
 	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
 	u8 device_id = ab->device_id;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.h b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
index 93583967b269..4ed6f406083d 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
@@ -20,8 +20,6 @@
 #define HAL_NUM_RX_MSDUS_PER_LINK_DESC		6
 #define HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC	12
 
-#define HAL_REO_QDESC_MAX_PEERID		8191
-
 /* WCSS Relative address */
 #define HAL_SEQ_WCSS_CMEM_OFFSET		0x00100000
 #define HAL_SEQ_WCSS_UMAC_OFFSET		0x00a00000
@@ -149,7 +147,6 @@
 #define HAL_REO1_MISC_CTL_BAR_DST_RING			GENMASK(24, 21)
 #define HAL_REO1_GEN_ENABLE_AGING_LIST_ENABLE		BIT(2)
 #define HAL_REO1_GEN_ENABLE_AGING_FLUSH_ENABLE		BIT(3)
-#define HAL_REO_QDESC_ADDR_READ_LUT_ENABLE		BIT(7)
 #define HAL_REO_QDESC_ADDR_READ_CLEAR_QDESC_ARRAY	BIT(6)
 
 /* CE ring bit field mask and shift */
@@ -372,17 +369,12 @@ int ath12k_wifi7_hal_srng_get_ring_id(struct ath12k_hal *hal,
 				      int ring_num, int mac_id);
 u32 ath12k_wifi7_hal_ce_get_desc_size(enum hal_ce_desc type);
 void ath12k_wifi7_hal_cc_config(struct ath12k_base *ab);
-enum hal_rx_buf_return_buf_manager
-ath12k_wifi7_hal_get_idle_link_rbm(struct ath12k_hal *hal);
+u8 ath12k_wifi7_hal_get_idle_link_rbm(struct ath12k_hal *hal);
 void ath12k_wifi7_hal_ce_src_set_desc(struct hal_ce_srng_src_desc *desc,
 				      dma_addr_t paddr,
 				      u32 len, u32 id, u8 byte_swap_data);
 void ath12k_wifi7_hal_ce_dst_set_desc(struct hal_ce_srng_dest_desc *desc,
 				      dma_addr_t paddr);
-void
-ath12k_wifi7_hal_set_link_desc_addr(struct ath12k_hal *hal,
-				    struct hal_wbm_link_desc *desc,
-				    u32 cookie, dma_addr_t paddr);
 u32
 ath12k_wifi7_hal_ce_dst_status_get_length(struct hal_ce_srng_dst_status_desc *desc);
 void
@@ -390,11 +382,5 @@ ath12k_wifi7_hal_setup_link_idle_list(struct ath12k_base *ab,
 				      struct hal_wbm_idle_scatter_list *sbuf,
 				      u32 nsbufs, u32 tot_link_desc,
 				      u32 end_offset);
-void ath12k_wifi7_hal_reoq_lut_addr_read_enable(struct ath12k_base *ab);
-void ath12k_wifi7_hal_reoq_lut_set_max_peerid(struct ath12k_base *ab);
-void ath12k_wifi7_hal_write_reoq_lut_addr(struct ath12k_base *ab,
-					  dma_addr_t paddr);
-void ath12k_wifi7_hal_write_ml_reoq_lut_addr(struct ath12k_base *ab,
-					     dma_addr_t paddr);
 u32 ath12k_wifi7_hal_reo_qdesc_size(u32 ba_window_size, u8 tid);
 #endif
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_desc.h b/drivers/net/wireless/ath/ath12k/wifi7/hal_desc.h
index 822de3a4abc8..6b8457b44db7 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_desc.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_desc.h
@@ -1000,13 +1000,8 @@ struct hal_reo_entrance_ring {
  *		this ring has looped around the ring.
  */
 
-#define HAL_REO_CMD_HDR_INFO0_CMD_NUMBER	GENMASK(15, 0)
 #define HAL_REO_CMD_HDR_INFO0_STATUS_REQUIRED	BIT(16)
 
-struct hal_reo_cmd_hdr {
-	__le32 info0;
-} __packed;
-
 #define HAL_REO_GET_QUEUE_STATS_INFO0_QUEUE_ADDR_HI	GENMASK(7, 0)
 #define HAL_REO_GET_QUEUE_STATS_INFO0_CLEAR_STATS	BIT(8)
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
index 872488c6cfe1..243a25b72675 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcc2072.c
@@ -488,18 +488,12 @@ const struct hal_ops hal_qcc2072_ops = {
 	.ce_src_set_desc = ath12k_wifi7_hal_ce_src_set_desc,
 	.ce_dst_set_desc = ath12k_wifi7_hal_ce_dst_set_desc,
 	.ce_dst_status_get_length = ath12k_wifi7_hal_ce_dst_status_get_length,
-	.set_link_desc_addr = ath12k_wifi7_hal_set_link_desc_addr,
+	.get_idle_link_rbm = ath12k_wifi7_hal_get_idle_link_rbm,
 	.tx_configure_bank_register =
 				ath12k_wifi7_hal_tx_configure_bank_register,
-	.reoq_lut_addr_read_enable = ath12k_wifi7_hal_reoq_lut_addr_read_enable,
-	.reoq_lut_set_max_peerid = ath12k_wifi7_hal_reoq_lut_set_max_peerid,
-	.write_reoq_lut_addr = ath12k_wifi7_hal_write_reoq_lut_addr,
-	.write_ml_reoq_lut_addr = ath12k_wifi7_hal_write_ml_reoq_lut_addr,
 	.setup_link_idle_list = ath12k_wifi7_hal_setup_link_idle_list,
 	.reo_init_cmd_ring = ath12k_wifi7_hal_reo_init_cmd_ring_tlv32,
 	.reo_hw_setup = ath12k_wifi7_hal_reo_hw_setup,
-	.rx_buf_addr_info_set = ath12k_wifi7_hal_rx_buf_addr_info_set,
-	.rx_buf_addr_info_get = ath12k_wifi7_hal_rx_buf_addr_info_get,
 	.cc_config = ath12k_wifi7_hal_cc_config,
 	.rx_msdu_list_get = ath12k_wifi7_hal_rx_msdu_list_get,
 	.rx_reo_ent_buf_paddr_get = ath12k_wifi7_hal_rx_reo_ent_buf_paddr_get,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index dd5f988a2b2d..e45879833cf3 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -1264,19 +1264,13 @@ const struct hal_ops hal_qcn9274_ops = {
 	.ce_src_set_desc = ath12k_wifi7_hal_ce_src_set_desc,
 	.ce_dst_set_desc = ath12k_wifi7_hal_ce_dst_set_desc,
 	.ce_dst_status_get_length = ath12k_wifi7_hal_ce_dst_status_get_length,
-	.set_link_desc_addr = ath12k_wifi7_hal_set_link_desc_addr,
+	.get_idle_link_rbm = ath12k_wifi7_hal_get_idle_link_rbm,
 	.tx_configure_bank_register =
 				ath12k_wifi7_hal_tx_configure_bank_register,
-	.reoq_lut_addr_read_enable = ath12k_wifi7_hal_reoq_lut_addr_read_enable,
-	.reoq_lut_set_max_peerid = ath12k_wifi7_hal_reoq_lut_set_max_peerid,
-	.write_reoq_lut_addr = ath12k_wifi7_hal_write_reoq_lut_addr,
-	.write_ml_reoq_lut_addr = ath12k_wifi7_hal_write_ml_reoq_lut_addr,
 	.setup_link_idle_list = ath12k_wifi7_hal_setup_link_idle_list,
-	.reo_init_cmd_ring = ath12k_wifi7_hal_reo_init_cmd_ring_tlv64,
+	.reo_init_cmd_ring = ath12k_hal_reo_init_cmd_ring_tlv64,
 	.reo_hw_setup = ath12k_wifi7_hal_reo_hw_setup,
 	.reo_shared_qaddr_cache_clear = ath12k_wifi7_hal_reo_shared_qaddr_cache_clear,
-	.rx_buf_addr_info_set = ath12k_wifi7_hal_rx_buf_addr_info_set,
-	.rx_buf_addr_info_get = ath12k_wifi7_hal_rx_buf_addr_info_get,
 	.cc_config = ath12k_wifi7_hal_cc_config,
 	.rx_msdu_list_get = ath12k_wifi7_hal_rx_msdu_list_get,
 	.rx_reo_ent_buf_paddr_get = ath12k_wifi7_hal_rx_reo_ent_buf_paddr_get,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
index e405290b4c81..9d1cb0927bd5 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
@@ -262,30 +262,6 @@ int ath12k_wifi7_hal_reo_cmd_send(struct ath12k_base *ab, struct hal_srng *srng,
 	return ret;
 }
 
-void ath12k_wifi7_hal_rx_buf_addr_info_set(struct ath12k_buffer_addr *binfo,
-					   dma_addr_t paddr, u32 cookie,
-					   u8 manager)
-{
-	u32 paddr_lo, paddr_hi;
-
-	paddr_lo = lower_32_bits(paddr);
-	paddr_hi = upper_32_bits(paddr);
-	binfo->info0 = le32_encode_bits(paddr_lo, BUFFER_ADDR_INFO0_ADDR);
-	binfo->info1 = le32_encode_bits(paddr_hi, BUFFER_ADDR_INFO1_ADDR) |
-		       le32_encode_bits(cookie, BUFFER_ADDR_INFO1_SW_COOKIE) |
-		       le32_encode_bits(manager, BUFFER_ADDR_INFO1_RET_BUF_MGR);
-}
-
-void ath12k_wifi7_hal_rx_buf_addr_info_get(struct ath12k_buffer_addr *binfo,
-					   dma_addr_t *paddr,
-					   u32 *cookie, u8 *rbm)
-{
-	*paddr = (((u64)le32_get_bits(binfo->info1, BUFFER_ADDR_INFO1_ADDR)) << 32) |
-		le32_get_bits(binfo->info0, BUFFER_ADDR_INFO0_ADDR);
-	*cookie = le32_get_bits(binfo->info1, BUFFER_ADDR_INFO1_SW_COOKIE);
-	*rbm = le32_get_bits(binfo->info1, BUFFER_ADDR_INFO1_RET_BUF_MGR);
-}
-
 void
 ath12k_wifi7_hal_rx_msdu_link_info_get(struct hal_rx_msdu_link *link,
 				       u32 *num_msdus, u32 *msdu_cookies,
@@ -868,31 +844,6 @@ void ath12k_wifi7_hal_reo_qdesc_setup(struct hal_rx_reo_queue *qdesc,
 					  REO_QUEUE_DESC_MAGIC_DEBUG_PATTERN_3);
 }
 
-void ath12k_wifi7_hal_reo_init_cmd_ring_tlv64(struct ath12k_base *ab,
-					      struct hal_srng *srng)
-{
-	struct hal_srng_params params;
-	struct hal_tlv_64_hdr *tlv;
-	struct hal_reo_get_queue_stats *desc;
-	int i, cmd_num = 1;
-	int entry_size;
-	u8 *entry;
-
-	memset(&params, 0, sizeof(params));
-
-	entry_size = ath12k_hal_srng_get_entrysize(ab, HAL_REO_CMD);
-	ath12k_hal_srng_get_params(ab, srng, &params);
-	entry = (u8 *)params.ring_base_vaddr;
-
-	for (i = 0; i < params.num_entries; i++) {
-		tlv = (struct hal_tlv_64_hdr *)entry;
-		desc = (struct hal_reo_get_queue_stats *)tlv->value;
-		desc->cmd.info0 = le32_encode_bits(cmd_num++,
-						   HAL_REO_CMD_HDR_INFO0_CMD_NUMBER);
-		entry += entry_size;
-	}
-}
-
 void ath12k_wifi7_hal_reo_init_cmd_ring_tlv32(struct ath12k_base *ab,
 					      struct hal_srng *srng)
 {
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h
index c04719827d3d..48c8b27d13b1 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h
@@ -870,11 +870,6 @@ void ath12k_wifi7_hal_rx_msdu_link_desc_set(struct ath12k_base *ab,
 					    struct hal_wbm_release_ring *desc,
 					    struct ath12k_buffer_addr *buf_addr_info,
 					    enum hal_wbm_rel_bm_act action);
-void ath12k_wifi7_hal_rx_buf_addr_info_set(struct ath12k_buffer_addr *binfo,
-					   dma_addr_t paddr, u32 cookie, u8 manager);
-void ath12k_wifi7_hal_rx_buf_addr_info_get(struct ath12k_buffer_addr *binfo,
-					   dma_addr_t *paddr,
-					   u32 *cookie, u8 *rbm);
 int ath12k_wifi7_hal_desc_reo_parse_err(struct ath12k_dp *dp,
 					struct hal_reo_dest_ring *desc,
 					dma_addr_t *paddr, u32 *desc_bank);
@@ -890,8 +885,6 @@ void ath12k_wifi7_hal_rx_msdu_list_get(struct ath12k *ar,
 				       void *link_desc,
 				       void *msdu_list_opaque,
 				       u16 *num_msdus);
-void ath12k_wifi7_hal_reo_init_cmd_ring_tlv64(struct ath12k_base *ab,
-					      struct hal_srng *srng);
 void ath12k_wifi7_hal_reo_init_cmd_ring_tlv32(struct ath12k_base *ab,
 					      struct hal_srng *srng);
 void ath12k_wifi7_hal_reo_shared_qaddr_cache_clear(struct ath12k_base *ab);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 2d2362d26cb3..ca77e41d060a 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -835,19 +835,13 @@ const struct hal_ops hal_wcn7850_ops = {
 	.ce_src_set_desc = ath12k_wifi7_hal_ce_src_set_desc,
 	.ce_dst_set_desc = ath12k_wifi7_hal_ce_dst_set_desc,
 	.ce_dst_status_get_length = ath12k_wifi7_hal_ce_dst_status_get_length,
-	.set_link_desc_addr = ath12k_wifi7_hal_set_link_desc_addr,
+	.get_idle_link_rbm = ath12k_wifi7_hal_get_idle_link_rbm,
 	.tx_configure_bank_register =
 		ath12k_wifi7_hal_tx_configure_bank_register,
-	.reoq_lut_addr_read_enable = ath12k_wifi7_hal_reoq_lut_addr_read_enable,
-	.reoq_lut_set_max_peerid = ath12k_wifi7_hal_reoq_lut_set_max_peerid,
-	.write_reoq_lut_addr = ath12k_wifi7_hal_write_reoq_lut_addr,
-	.write_ml_reoq_lut_addr = ath12k_wifi7_hal_write_ml_reoq_lut_addr,
 	.setup_link_idle_list = ath12k_wifi7_hal_setup_link_idle_list,
-	.reo_init_cmd_ring = ath12k_wifi7_hal_reo_init_cmd_ring_tlv64,
+	.reo_init_cmd_ring = ath12k_hal_reo_init_cmd_ring_tlv64,
 	.reo_shared_qaddr_cache_clear = ath12k_wifi7_hal_reo_shared_qaddr_cache_clear,
 	.reo_hw_setup = ath12k_wifi7_hal_reo_hw_setup,
-	.rx_buf_addr_info_set = ath12k_wifi7_hal_rx_buf_addr_info_set,
-	.rx_buf_addr_info_get = ath12k_wifi7_hal_rx_buf_addr_info_get,
 	.cc_config = ath12k_wifi7_hal_cc_config,
 	.rx_msdu_list_get = ath12k_wifi7_hal_rx_msdu_list_get,
 	.rx_reo_ent_buf_paddr_get = ath12k_wifi7_hal_rx_reo_ent_buf_paddr_get,
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h b/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
index 3a9654412295..a991700891c3 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h
@@ -183,10 +183,6 @@ struct hal_reo_entrance_ring {
 	__le32 rsvd2[2];
 } __packed;
 
-struct hal_reo_cmd_hdr {
-	__le32 info0;
-} __packed;
-
 struct hal_reo_status_hdr {
 	__le32 info0;
 	__le32 timestamp;

