Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECE9606A32F
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 03:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q1aq5b/a;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y637qxoM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hAn0g7QX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KVNa8+0+IYQ05ie6HBmhvsc7DsVVY29udCmgcYMZdmA=; b=q1aq5b/a86CW5uDQeQGFH9D9wQ
	B//8ZJQ4oH9s0liM8FMrBp6rOJxni1EU1gMGMPuwQaExEjULX4mZaJywrVJUYLuVfqAnzjc4NCDvY
	sOpoSOQbktD3vhP74tRR9EMvqRVkn8K9K1KChDlqZOwHAQ6IDF3MS7OSEbrreIAImkMqgQ8bAa1m3
	DQWyeXrcXYSgLbCUFLzd3+pxN+x+F1AOjqIoPZnkIzE9bo7GpeQeU8CF+V9uEvsl5RTikfssCXkNF
	aOREQ5uNUAXDvTdLzaj4NrNKP6R+R4HE6CKP6uBrT5RRuX7rmhubj3Go2vQui61C49Jeoqf1fV5Rc
	/qMDOGdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx9B-0000000DJJC-0Axc;
	Thu, 03 Dec 2026 03:06:13 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx95-0000000DJHo-3BX5
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 03:06:11 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3367ee1713348
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 03:06:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KVNa8+0+IYQ05ie6HBmhvsc7DsVVY29udCm
	gcYMZdmA=; b=Y637qxoMpkKfBVJqTBBIQXaSHbcbkaHigV/XgdlVtnk2oO6opWd
	XzrvV3mShASDGB7kk5YIhiPJv7cxbGGD1z9OOylbim6iqnBopRRRyNvisnD7wgv+
	Wc4zUKlEXtDPVem3bXB3GgXV2fq31cVh38uAU/0bWsswmjCPnqjceQ2XxZqa6eFS
	n6ALXCVozR6RwW+SMq9BQ0ebhjPW9Mnt/yUae7hkSnaaNTe3dYG/ouca5TKP/BVy
	9E5ES8McuJqMzx+NPmdU648gAg9cl4GWLmDPebYve+tOJQYXyfm0GAYOAARjThK2
	077/frOQ5wApTarYUHU8YHDVbA8JImIqoFQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx3tgu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 03:06:06 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a59717b0c0so9454619b3a.3
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 19:06:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796267166; x=1796871966; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KVNa8+0+IYQ05ie6HBmhvsc7DsVVY29udCmgcYMZdmA=;
        b=hAn0g7QXwPa/PTVFmknmJwIMyQNC6XPt5hhfSX59SfWU23ivvZWcD5fPHKIFMGDnUK
         ZEtX6sPze0zdURVCvR+FLQf/TzIjlYnmWNGGAMm9ikWPs2XRZn45zdqhJ1uioORGrt4s
         Q4/BxZGnvlJWAUk4MTayR44OuU+woK9j3RluMwYeCbqJVUI5U7Rd1bSn1KFsM+3SFIEV
         99CwkEBsGTB1Ly7UJ38QLz+QnkXsXA3wjNmcA26uF8D6Bc3s9GX+9yPLk6/M+zGgObah
         /bWHbodiYm6ZRO5Vf3+FcyOJspQmSYM+u0Y7dNLjiq9O7VMd35jZ1rCKA4pAc349h32G
         8cZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267166; x=1796871966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KVNa8+0+IYQ05ie6HBmhvsc7DsVVY29udCmgcYMZdmA=;
        b=E+OjX/LWw3C5dZD0Dof0MuG1Ys+o86c5ec5gVS/KrB8Vd1HtBWddPvMq+c7cxFr/dj
         /Plb8vSFABfLmKPaUbsdIbf+/wqApD5bY4KJzzxQg6NWZkdjRgJtu8NadlYfKe9sB2Ks
         DqnguxlewolKafydVrEO4DgUFLWwONiQLsg6b1JvAKpbWAIH9znc0kWuCqie8FK7HlOS
         jp0wMmTEV3B68pFULUufaDeq/OdTiWWRKecP1R5qXrY7VBRSKn1thIAWgGYR8vYQYe/o
         1v/+Cqdl5umECIsDtG7uXCd2UMO4vlw7M8VapUMEKf9kuS3UqJLjUuS6DA4WtUBKW5R6
         IBRw==
X-Gm-Message-State: APuU4Z8YCrxAz95EGsD6ylMlOYy3csAUEOICjl4yBthXvAn6FFVQe3IP
	LvdfQMUY0Jcwg2BfaRVzO2SE4j5Ft/KrNsFZgir65cn5J6GbA9pBm0vPq8g4aHOTu1CQRGnzqPX
	Iv0BLmzCXj3vYY+zoa5IBkiDyW0z/8pUud3jxCyyZjxUqW9zUc8odYi4NsTl+bdb+bNo0GG0H
X-Gm-Gg: AZFdTZcwfF206+1PNPPHZRnUD5K6jyVyBcLSAIF3xw8GvgK7FkYdD9Jw9iW001PFB1r
	D7IUO2+3KREoiroSchPgXeuaug1jgUy8Wr/BmiHgGhPO7Fonvn8xYmgho9276o5TH69g0Qk88cL
	w9HVQp5TvEr7kfG5QrG3NJgv+reC4RNvOFCQZiUX278c7KrDeBEO8f2Hhoo9JqgSoDL0wQwF6mA
	6+LOxLNXNUYkvf32spblHeScU46THlN0uv51IF5hh0etoQndepNXJMCvoSexLIgvv+FhN4rE9EK
	1Os+vI5jdcI4mrZJd8eJf49m4XyqbveKtbbSAbrf/Mu0hUVwlUjwfu3maEZsYm+XqX1+ElpaCc/
	9CvFjvztPujexBEvbIzuIqIKWgJ0/hM//HZYvhHFhdriEGQMeVuXlGe60oxKGUBnwKXHUHR+Wfi
	b63ya27h7dc+Xei9Rpf4c2vf742/IqDLNq+DlKWjXSEtirOeGpAckRz2XrkF7nsI0aoyN4gHlJW
	2BUnq9Yh3U=
X-Received: by 2002:a05:6a00:419b:b0:881:c881:96e8 with SMTP id d2e1a72fcca58-8c87c388455mr42504590b3a.23.1796267166082;
        Wed, 02 Dec 2026 19:06:06 -0800 (PST)
X-Received: by 2002:a05:6a00:419b:b0:881:c881:96e8 with SMTP id d2e1a72fcca58-8c87c388455mr42504565b3a.23.1796267165519;
        Wed, 02 Dec 2026 19:06:05 -0800 (PST)
Received: from hu-periyasa-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e457d1sm22410617b3a.30.2026.12.02.19.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:06:05 -0800 (PST)
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
Subject: [PATCH ath-next v2] wifi: ath12k: Avoid using dev inside the HAL object
Date: Thu,  3 Dec 2026 08:36:01 +0530
Message-Id: <20261203030601.2294890-1-karthikeyan.periyasamy@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b10dc9e cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Qe8NbZ0aHHEnm21GvkMA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: ZZ5Q3KAMsYzsyIadjEJUSfdz47Jb5pPC
X-Proofpoint-ORIG-GUID: ZZ5Q3KAMsYzsyIadjEJUSfdz47Jb5pPC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxMSBTYWx0ZWRfXwgbL1fZDByJW
 LiicP2fZ8v/Jr7Xc0POHAT1aF4oqRh1C5v8W/vS/trEjewcbQzi05qm980X2vBwtIk9QtdxMsCD
 klNBUu5Jal2F4ZrvSEej2PBqQT1HXMY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxMSBTYWx0ZWRfX+drnCcguNk1A
 iaSctaCfnYziC4TYyy5kkdp0tSC4gEDA8dQh/gEMQp1ETjXJIDQvbl/Bo7vmtygnrijXOijmBjP
 EHbm91v05R6ZLd5k3Gc1FU63NaPUEcLlRKGizaSz5cR97RZ88C1dLhCOY+F9fAsawRN/lBl3rWF
 epL8zyelw00x0sVYjx3rFGUm5nAdfQZv8Ky/iruVdnSgXXpd5B6dcTS5+Tdk/mtsK8m75xGRbpk
 4d/25X48sFB1MoF0FLS1q7ZgyDf8bZHPF5aRYFAbuO6SCLoHMqvfSX00MpPVtTNiktANcyh+2u+
 7Glht5nf/qkQ8lJL6vS9PNc6F4DZnP9HXv+f/yF5bC1IWIeR1QqimNDKtn3nHHL5fYKnXDYts6T
 ZK7+K3wNMqkAUvdbMhIm4TSbVJkAP2Wkx8ta7p4bbLhA+qBA2eTrDby7HRZ1mdnBBUHiQx+iWuZ
 kOV0ai3PlmEi7v+yKNA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_190607_818971_B74E5346 
X-CRM114-Status: GOOD (  16.95  )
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
 v2:
  - changed the wifi8 references
  - Rebased

 drivers/net/wireless/ath/ath12k/hal.c       | 14 ++++++++------
 drivers/net/wireless/ath/ath12k/hal.h       |  1 -
 drivers/net/wireless/ath/ath12k/wifi7/hal.c |  7 +++++--
 drivers/net/wireless/ath/ath12k/wifi8/hal.c |  3 ++-
 4 files changed, 15 insertions(+), 10 deletions(-)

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
index b30a8039b2ec..89742b2e8fb5 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -1247,7 +1247,6 @@ struct ath12k_hal {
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
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.c b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
index fb5402119ad6..216c036c4e2f 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
@@ -307,11 +307,12 @@ int ath12k_wifi8_hal_srng_get_ring_id(struct ath12k_hal *hal,
 				      enum hal_ring_type type,
 				      int ring_num, int mac_id)
 {
+	struct ath12k_base *ab = container_of(hal, struct ath12k_base, hal);
 	struct hal_srng_config *srng_config = &hal->srng_config[type];
 	int ring_id;
 
 	if (ring_num >= srng_config->max_rings) {
-		dev_warn(hal->dev, "invalid ring number: %d\n", ring_num);
+		ath12k_warn(ab, "invalid ring number: %d\n", ring_num);
 		return -EINVAL;
 	}
 

base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
-- 
2.34.1


