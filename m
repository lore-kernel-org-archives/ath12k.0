Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A283606A31A
	for <ath12k@archiver.kernel.org>; Tue,  1 Dec 2026 17:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CukJjFHo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Z/XgO1fh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WoX98as+;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OnLdNtod
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Tahr0KOrPRq3tgh9kCDzxL4OT/ar8yXVCBEOfnFPv+o=; b=CukJjFHomhfuSXtUTUlfX7/xVI
	hPCpgJkGd+9x8Lb+Qg2uZ6xr8BQm12X+ZNsIv/UoDUdJ5CXUF5Tu6fpexUDjRNv80dwfcTzylVL49
	tA0fJgL6hNEeqFw74DTBA5tk4sYNxv7R30jUS95dVuJsI3M55pbdhRO/GHI36vZ0S5xHvJp9ocxMr
	Awc3JMnx62ICZNQAUT7FD0LPwmg7+8SQjTGhDEkvwzJvv0ltTOhQkUmAmXeBNrZAcBx8Wx7Ywqh1A
	pxloIk7i6f8HdNCZaBxOR8p4QBlYE5TRjC9QChApifWuCF08XuxAdDg7CqqUFnbuWgCQWtAJBQtjw
	Ze5NYaUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRcD-00000008vLf-3iS0;
	Tue, 01 Dec 2026 17:26:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRcC-00000008vLT-0EZ2
	for ath12k@bombadil.infradead.org;
	Tue, 01 Dec 2026 17:26:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=Tahr0KOrPRq3tgh9kCDzxL4OT/ar8yXVCBEOfnFPv+o=; b=Z/XgO1fhE5fK2q0SyKpOOeER6Z
	d7Yn0Fd3Gke+xkkYa5qWvuj+uu4C3GCRME7z1l4cQsKtWAIqHOE/i3nGh7JHv856Vkr/QBiYr4Wmy
	+CjXpwsDqrE889+b4W4WBGJGYOrsl7ijKjZO6HQIVeiCSn55c3ndtNVWV81QMoGXvfFA5wDNgVAfa
	QRW3cSaFes3hclTACDkGg5G7Zn+6VD2nDKh4smAt3S9CS9/9Q8/GwfRflIZX1RPnAzYMeVrNqSixO
	vmKFiU0Qs2w23q8O5JA79CALe4QV5/nU4bpgoZPjN0vpOfBRciQJ9NUmQv5SUcnfWmH/P314Y4Zlk
	Z6JJvXcg==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRc8-0000000BKAN-0Pq6
	for ath12k@lists.infradead.org;
	Tue, 01 Dec 2026 17:26:02 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6ilx2347386
	for <ath12k@lists.infradead.org>; Tue, 1 Dec 2026 17:25:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Tahr0KOrPRq3tgh9kCDzxL4OT/ar8yXVCBE
	OfnFPv+o=; b=WoX98as+IyRPQ3Seda4ELVVBXvvi6+vMr9DDCm9Za6z6PSOlkdG
	FV+EZRgTROk+U1Ze2noxoTd2WCAM+zWRZefbuuQvz3TsOXjSOgLsVvrDVBUivwD5
	9My3x99Gt9YB8E1e0nMWYRh5yTzTJR/gHpdeu8t68t0fQ1/9YFN+FHhU2zNxyamp
	1sdSgbtT4h338sK2kITVV9f7dWR+flqa7gujyA0ak724nuuSD32IM1rBYoiIal9b
	h2Gr2iEv2m+1m4TOtjvbqMOFc3j7N4KD29z1yNAJ+ksI1LbV//SjDnVRlTAEc1el
	AnywSFmLzSwezfBGwkwRPRCGBbR5zkwV0NA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadjq8h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 17:25:54 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-14373747468so11519608c88.1
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 09:25:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145954; x=1796750754; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tahr0KOrPRq3tgh9kCDzxL4OT/ar8yXVCBEOfnFPv+o=;
        b=OnLdNtodnwogO1AoH5+hkioojS6bAPSJrGJ5IlrUA8qDNUSQu1U3p879+np0eWzMLg
         dTWDv83HPQxOyem2Bcc87oqiWPP/DNu3kn1UDvs08yFY/ian2E4lKN9bZDmp/LrW7pvx
         pBCL3Ha71BN1Wfm1bxK4JOu9diegzY8pQRch4y4CAhmPzOLHkVip3KWct7HS+Bj4BB0H
         u81QwgdzaELCfJI4sswi0/RUd1lVPUOdLGVf+eEwI4SJ1w5p9lrxczxlINVPKbAwITzT
         +0hpq4OYOh+f6OuvZ1nYVLKe06FWuSAvCGI9ySAXTjkz9zsIuuH5ZR9Tb4qmZ0Jzq3hz
         vb2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145954; x=1796750754;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tahr0KOrPRq3tgh9kCDzxL4OT/ar8yXVCBEOfnFPv+o=;
        b=ivDzSK7n0nnthk4+lNAbutwUGXohaF5QUanL6NKTikIbmFDoRfmwzB+4Wjrs2ly9hN
         bPZM8PG7dLTMZxEFUOCMu6UsrjDIhxQ4/fuPvRQqye7VdIB7XAPzvW+p2/gJf9drGwu8
         Ede1lmNJ6hZndHFsMbheu8ly8pE7WqSHO6DtVsV1r4D74RPmho/Tjk6zYwP/nb9eSYV8
         5zURAa54iQ9x4frkgu3azWdhaFaxeo7fOyLXMFxpMqjAR56bvR5a9RidfQL+3+r/0ZiY
         +yy4g4NBu5KvEdGnoh+llqBYUJajm4XV8ml2ZADSMqLZfylYP7O5lt1hTjVg1ZHYz7Xb
         YfXQ==
X-Gm-Message-State: APuU4Z/E3SX4FuIvwgDa9SDS5z7Co5YapqaBUVIK6EALj/tExmIVGGJx
	Iak2eEIV4O+NVxl0GLph6oLvC6xl1KbTYzhsDTVYHIuI524Ax5pLaTAErsfDA4vCYJ9HJgCztE0
	ukrgW+Jhclz/cUcZvnmxEhJah9d7BvUVs6yYMFRU8+a05G/CB0cnw258AIDCxSLZL+9s1fMpC
X-Gm-Gg: AZFdTZeyG2dwyTngfynnJBUkBYKtGkXMmZHa3ZGvS7pe14/pESAajQ0metMBbnmDkwY
	CVKYmjE10ojaqaVzWaIBv9W6jKRLMiLSymdEFnTozRBrsUCv7EoACArdkLD12Ui+wcxgvxivYoR
	AH2MlUk1XtBsY+PD7fVFe0wh262Euufw9pgzBnQs1yU5JISuLU7zQcCuqpT8VF5o9ImNNeekcq/
	Z9Wzp9POzetV08TYuBcxH971xhG5M5uPPmu11sAIRf9KsuH6qISU2RvoVXsCjyKZg3WNZOqSr/5
	5C1F0upsNLlHKchoW/rZLHx0Q1F8zbbBIpWu+eBi+ggHTCSAbqNlKhrr7xfvD9BuQVlrc56zsU7
	jcdm0GU/5TCZLBeFcLZq3O1QXCMA3WRRK7qGxXww/TBoLZUcWqbDHIMB1Fbf2HAR9Djog5Sn+/A
	idbQAgVAzwcHmO+GaVe/2+i1j//XVqgo8252W2SF+Ty8SgZYr8X9LT2Kp28Z7d+DmMEs+6niIjS
	CKidlTTmg==
X-Received: by 2002:a05:7022:f516:b0:1b5:1a41:f3b6 with SMTP id a92af1059eb24-1b5567b4783mr30281625c88.4.1796145953906;
        Tue, 01 Dec 2026 09:25:53 -0800 (PST)
X-Received: by 2002:a05:7022:f516:b0:1b5:1a41:f3b6 with SMTP id a92af1059eb24-1b5567b4783mr30281601c88.4.1796145953100;
        Tue, 01 Dec 2026 09:25:53 -0800 (PST)
Received: from hu-periyasa-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm46114790eec.4.2026.12.01.09.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:25:52 -0800 (PST)
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
Subject: [PATCH ath-next] wifi: ath12k: Avoid using dev inside the HAL object
Date: Tue,  1 Dec 2026 22:55:47 +0530
Message-Id: <20261201172547.1824986-1-karthikeyan.periyasamy@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: EW8pJgfHQbVMs7UvnVwWUCYcoCb6zxQl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX9zjkmDGgDCy8
 JuQsqiN39avYCxHz7kj/zYMz/7Nd7xi0kCSRkPy33APd4qYhZBS48qhf9mp7ZTJ639nwzD0O0Qh
 +m7v1VU0+MP6AchkM+IJg7Qh/Ds478aE0xxn49+3SCxA4jt+ZinSxi30vLEfxmoq16O4qnn6AEe
 lCtGzTMekc0Bq0T0NJgMc/I2AHiAZiXPqDZ377IsEKWT/vbGsYS5MtZaIZ2SR0pDMOZQ3F9sx13
 ir0XvmVJOnnOTDk0XUR61XaGEcGpLTG4glFvRFPuQB+3Wcz0S5dBYOIwizDSrryCZ+eZxkcNFIn
 EgVJehjiiIU+CsxnTSruLdEB9CIcDyFjwcoRscBq1xXLRiNmzrCm1WZyGhKtmAL/1OUu6xW1a7C
 uD+UvNqpbiMIt5xB3UFwjH/wLfffix/hIF5TDeWyPHRGaeO0cYmhp9l1P6zaarIcZJoxJoONvBL
 muhDc7Q2k9MHNLHtj/Q==
X-Proofpoint-ORIG-GUID: EW8pJgfHQbVMs7UvnVwWUCYcoCb6zxQl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX6bfV1YxL2CWI
 CVZAAeoyzlSYIk0C7sixRkcoKPdxXXE62UT6d4HJz0wpygxFqrxnpRHeUVzwKC9CZCpHiHO7POO
 trMCVScLKb0M8ZpXbDiR3ufHKwfVZ24=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0f0322 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=nLMV9VCmVyrb_LDdGG4A:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_172600_573705_898331D7 
X-CRM114-Status: GOOD (  17.69  )
X-Spam-Score: -0.9 (/)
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

Currently, the 'dev' pointer is stored in the HAL object, but this
is redundant because the HAL object is part of the 'ab' device handle,
which already contains a reference to 'dev'. Remove the duplicate
'dev' pointer from the HAL object and update any 'hal->dev' accesses
to use the reference in 'ab' instead. Also, pass the device handle
'ab' to ath12k_warn() rather than the HAL object.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/hal.c       | 14 ++++++++------
 drivers/net/wireless/ath/ath12k/hal.h       |  1 -
 drivers/net/wireless/ath/ath12k/wifi7/hal.c |  7 +++++--
 3 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/hal.c b/drivers/net/wireless/ath/ath12k/hal.c
index 8dafbe44df38..4563a3a1a120 100644
--- a/drivers/net/wireless/ath/ath12k/hal.c
+++ b/drivers/net/wireless/ath/ath12k/hal.c
@@ -153,10 +153,11 @@ ath12k_hal_get_idle_link_rbm(struct ath12k_hal *hal, u8 device_id)
 
 static int ath12k_hal_alloc_cont_rdp(struct ath12k_hal *hal)
 {
+	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
 	size_t size;
 
 	size = sizeof(u32) * HAL_SRNG_RING_ID_MAX;
-	hal->rdp.vaddr = dma_alloc_coherent(hal->dev, size, &hal->rdp.paddr,
+	hal->rdp.vaddr = dma_alloc_coherent(ab->dev, size, &hal->rdp.paddr,
 					    GFP_KERNEL);
 	if (!hal->rdp.vaddr)
 		return -ENOMEM;
@@ -166,23 +167,25 @@ static int ath12k_hal_alloc_cont_rdp(struct ath12k_hal *hal)
 
 static void ath12k_hal_free_cont_rdp(struct ath12k_hal *hal)
 {
+	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
 	size_t size;
 
 	if (!hal->rdp.vaddr)
 		return;
 
 	size = sizeof(u32) * HAL_SRNG_RING_ID_MAX;
-	dma_free_coherent(hal->dev, size,
+	dma_free_coherent(ab->dev, size,
 			  hal->rdp.vaddr, hal->rdp.paddr);
 	hal->rdp.vaddr = NULL;
 }
 
 static int ath12k_hal_alloc_cont_wrp(struct ath12k_hal *hal)
 {
+	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
 	size_t size;
 
 	size = sizeof(u32) * (HAL_SRNG_NUM_PMAC_RINGS + HAL_SRNG_NUM_DMAC_RINGS);
-	hal->wrp.vaddr = dma_alloc_coherent(hal->dev, size, &hal->wrp.paddr,
+	hal->wrp.vaddr = dma_alloc_coherent(ab->dev, size, &hal->wrp.paddr,
 					    GFP_KERNEL);
 	if (!hal->wrp.vaddr)
 		return -ENOMEM;
@@ -192,13 +195,14 @@ static int ath12k_hal_alloc_cont_wrp(struct ath12k_hal *hal)
 
 static void ath12k_hal_free_cont_wrp(struct ath12k_hal *hal)
 {
+	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
 	size_t size;
 
 	if (!hal->wrp.vaddr)
 		return;
 
 	size = sizeof(u32) * (HAL_SRNG_NUM_PMAC_RINGS + HAL_SRNG_NUM_DMAC_RINGS);
-	dma_free_coherent(hal->dev, size,
+	dma_free_coherent(ab->dev, size,
 			  hal->wrp.vaddr, hal->wrp.paddr);
 	hal->wrp.vaddr = NULL;
 }
@@ -740,8 +744,6 @@ int ath12k_hal_srng_init(struct ath12k_base *ab)
 	if (ret)
 		goto err_hal;
 
-	hal->dev = ab->dev;
-
 	ret = ath12k_hal_alloc_cont_rdp(hal);
 	if (ret)
 		goto err_free_config;
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 343e1636b4cc..6b26e1e22254 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -1237,7 +1237,6 @@ struct ath12k_hal {
 		dma_addr_t paddr;
 	} wrp;
 
-	struct device *dev;
 	const struct hal_ops *ops;
 	const struct ath12k_hw_regs *regs;
 	const struct ath12k_hw_hal_params *hal_params;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.c b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
index 7c468159085f..868b14d17758 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
@@ -361,11 +361,12 @@ int ath12k_wifi7_hal_srng_get_ring_id(struct ath12k_hal *hal,
 				      enum hal_ring_type type,
 				      int ring_num, int mac_id)
 {
+	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
 	struct hal_srng_config *srng_config = &hal->srng_config[type];
 	int ring_id;
 
 	if (ring_num >= srng_config->max_rings) {
-		ath12k_warn(hal, "invalid ring number :%d\n", ring_num);
+		ath12k_warn(ab, "invalid ring number: %d\n", ring_num);
 		return -EINVAL;
 	}
 
@@ -710,6 +711,8 @@ void ath12k_wifi7_hal_cc_config(struct ath12k_base *ab)
 enum hal_rx_buf_return_buf_manager
 ath12k_wifi7_hal_get_idle_link_rbm(struct ath12k_hal *hal, u8 device_id)
 {
+	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
+
 	switch (device_id) {
 	case 0:
 		return HAL_RX_BUF_RBM_WBM_DEV0_IDLE_DESC_LIST;
@@ -718,7 +721,7 @@ ath12k_wifi7_hal_get_idle_link_rbm(struct ath12k_hal *hal, u8 device_id)
 	case 2:
 		return HAL_RX_BUF_RBM_WBM_DEV2_IDLE_DESC_LIST;
 	default:
-		ath12k_warn(hal,
+		ath12k_warn(ab,
 			    "invalid %d device id, so choose default rbm\n",
 			    device_id);
 		WARN_ON(1);

base-commit: 92adc530e9b0c1f680a3b78326e069b55ccf2029
-- 
2.34.1


