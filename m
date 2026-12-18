Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A933606A32F
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 07:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2nbm5nMm;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LClfkQdT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FDGBRhJn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Jfsooecj2aanuuTJtlPqHpv5U0mc7jT6GrhkueZbK9E=; b=2nbm5nMmmrmH2d
	smyh+ypEHHVg62OEEB5vRKAHsMnLoxyO/pn5SQrKlR1NC01PzwTqm/DSqJEeqajuJKt4t3t25lsOY
	e5sh38eDX5O6fEEYhMqN2OdcAs7fZ/Tie6zJtuVSt7PpAy9tVg+BlGGEXTb+MXGRL+Cp9ZtvmsJWu
	dP5ZTBn4TQbWzeQCZiU0SF1SBAyoapA3/DplAFskl9pHMyvXnhDiksask1MQv3tUj7x8B6mIPyFuH
	pjux2sd8vmWWBmxG1D2xXCh5LpTpgLUzoWJZeVFEgXfaZM5mbuIevR8hiPjfRn8QbeMJb4IIzzItO
	1q7wKnunpLJpnSiE+xEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRwP-00000001PU7-1Mfi;
	Fri, 18 Dec 2026 06:59:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRvd-00000001PGq-3q34
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 06:59:32 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3cPeo2107133
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:58:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Jfsooecj2aa
	nuuTJtlPqHpv5U0mc7jT6GrhkueZbK9E=; b=LClfkQdTlW36JSrac6rs8RVVarT
	gnEOtvZkc4vGNReE1Vnwq4j3gKcUoKwwynOMUoclwE8eQycXiQwiAvD0CLJ38Ksu
	0BZmOJ5DzaRvg5jO+bIzs3JLNac9zyjSOwI7siDg17KVDOMY5t3/T8k5SnEDaOLP
	TH4B//86ZUyGIiyW1eidAdGJO1/FIgs1eeKeFBsx+ovIJXywsoR+cGhCUXZe8RRG
	r7dGETRyqqFcoi84ZoWr14WPNR3sruGzLPmTllxPFw4wrqiilA41NMdubSsmllor
	Rm6nkIzdu97iYV+TEnXtUQwSdz6nwUtIU5n0RuHdHtxCCTLpIRoAFXPO7/g==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882a49-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:58:56 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d6036854so4610856c88.1
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 22:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577136; x=1798181936; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jfsooecj2aanuuTJtlPqHpv5U0mc7jT6GrhkueZbK9E=;
        b=FDGBRhJnSuRB1tfmj3WWye2BDDU5T2XUTzdu0ddY13WbxTCKDVH3w3IBIfOYxRisXu
         +XpIBCz1RKrkwyecBJ+nGfWnop6wgzXlwv/SvtYhzIPfioEjutAKfGMTl/cIXywYOhE5
         ElRRCunZyYOP77ysTjXz/zCmg9PeRDENUUDwTicT0+o6DkvPcUiEWb4oBln1Vb3bDh9U
         a7X3CLrLuOMUlK08zScEkXvADDY+CmOrsvwsAk+JmSBLmDy2dXHEVcae8FJJ/JMKysqp
         eHoaFOb+dsuI7R+GZhf7JgbnPFl2f8cj0N1RILMkWAzSbOSUs0ZvpuwjXJBuLhYbL+7a
         hh4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577136; x=1798181936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jfsooecj2aanuuTJtlPqHpv5U0mc7jT6GrhkueZbK9E=;
        b=TFDToEBpZcgKOgZghcZl0xB+YAruD7rWtwSHHPMjtxSWAwGxmBbCDuT/gymk6SH+u0
         3LJF1F0lM0kUsO0p/ZWy3z9ar46HHgP8DTHvGwCOuuZIBAuGtC7qx0px3tASYYGzTDAE
         AOErDHebkk7RfUPxNEwSWnXP4uTBn8gHZw6E0LGVslVyoPfuL/OyJcIk3QXegmW7j4Sr
         sUPMFCY+La3SXHRoc2BsSVNBnvA8vZqmKjKtc8kpaYb3B0EUJKXwGyO0CeC7Y6utdg1N
         WiVFM7oAWPPDXn8xMoi8OKSdNhVXSYJOejiKAlXA+HEcMdvvSkiYLPGk4W62GemolQPR
         BzAA==
X-Gm-Message-State: AB4q+uGO1CRstBzpXk7+xCbOW0uCgu8ms0X+8iZTqPab6jFTG9lXifTm
	Dy1F2Ua+xifnjVZZpMGAqzKElXgWHDGIvjnLfGWm+qZIOojJQ56s4+3Ypzk+8PjvGsBBskXdBnM
	N1nfhKZDblPlJnXwczCQGALmcOFFJnv+FePpVjQdk+CuLKfa5ngfY5C5i43E+m3hPrhmvrXJC
X-Gm-Gg: AZFdTZfAYRBfIyRTCGc89+ld9fJ+Mwv7/f+k3sCNSMVhCzT/L3jJ+xY1BGkGthZPqfh
	bvlzRjtFO0AKmWnAWVGULqHzXRY79UHDmnXFr8Gnd+csAeG7jUYWTVHeI1GVhT1mbFctsIxk2bt
	zqV0FKiA8EPZHj9sOCLxd+xz7pxrhFivBaVEbGRTqBwRbqmd8E7SSETneKbdU4x1dBB6N/Jw8p9
	o7ZZQG7F3YjPJE1PdITyIJaNrUjhJbQ+MYi/ImxzyptbsuHB9sKM/V7TlSZpPCwwIWv6eyZhu+G
	sEOw1B/kYNMlFnYZ8gD1WtY6vikbTpFUp/tlDl1EcSGqK0s+CqpiqUeB5ihRt9O/Q0cOKjfg5n6
	Th4ZiHzArOD2qFyJFfWxfUESZ6nKINcEOmq+0Zu4ZaUpSynOtRYpKJHeLNfWUrJvlBzZOiFrh+4
	F/KF322/afYgCBs+P3iwVZo3dEaqINtid2CMZr4VfRT9HWkldhyqvn30HCBukVQRj0fTFsH7Am+
	MKU3Q==
X-Received: by 2002:a05:701a:cbd0:20b0:1bb:4f7f:1c7b with SMTP id a92af1059eb24-1bc0c4e5d16mr4235636c88.29.1797577135713;
        Thu, 17 Dec 2026 22:58:55 -0800 (PST)
X-Received: by 2002:a05:701a:cbd0:20b0:1bb:4f7f:1c7b with SMTP id a92af1059eb24-1bc0c4e5d16mr4235618c88.29.1797577135145;
        Thu, 17 Dec 2026 22:58:55 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:58:54 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 4/9] wifi: ath12k: move REO hash routing configuration to arch-specific code
Date: Fri, 18 Dec 2026 12:28:15 +0530
Message-ID: <20261218065820.2192534-5-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 7nCO_aFp6DuuKRxT7hFqsXOiEIqJ5VDq
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24d9b0 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=V4I3hBcDK2jQQ74dRAsA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX3NR3MxbnCBPg
 xgDIlmF17OwpexTp9X2+DXsty0JOfgKc8MF6xEPXJFeS7zDOLkaFCDhnjD8Sc5cvfD8UdYpUahA
 ySnpxRvfv/jh8gdHYvoFIv2oosq4WbZnOqoCGTR8c1wz3Ex9D0QEi7TyWBSGnfhJEEugazNCbrP
 7tsBqYUOicDXN/rSOtOXXBCxMhSJEPjTVgKwzhWfjnNPrC1s7e79xCODl4FfJPP9QZq+NrqGRVG
 zOucBVLsecEha8FRdE6Zf9dz2dfq1H62yXXjmP52GizCAKDgOgZdQumP6wyGuTDh29CQNVd13ZX
 NbkGTYWLvktV0fFWID9YfEJ6kLppkmGk1VkxMRlL91vmER0e5zU2Uv6hY/ZX7kiN+HXZWyE/UMX
 QWLT8Ni6JajJVRXxIAFTeNuroNTCYnC7d7EoExisVMs+wNq6ScMx5pioIjJLJgg1PUwUkSOQ4Ug
 iSqqjXh4AEHlrxmB1gg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX+XPkeDPhNUBZ
 c9tj3pBNUHwbeILqdMvbLAeaccOIYXk77nfByM2LgCwR8yZWmwsBaIZMS7d7Ik+pjCW+wc9pc0H
 sBOWnhzeTgjthiLm1h0+qXlUgwPHLgE=
X-Proofpoint-GUID: 7nCO_aFp6DuuKRxT7hFqsXOiEIqJ5VDq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225858_074974_2A629E17 
X-CRM114-Status: GOOD (  15.90  )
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

Common DP setup computes the Wi-Fi 7 REO hash routing map and passes it
to HAL. This makes a hardware-specific routing decision in common code.

Move the mapping calculation into the Wi-Fi 7 HAL so each hardware
generation can configure its own REO routing. Preserve the existing
Wi-Fi 7 destination-ring mapping.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.c          | 18 +--------------
 drivers/net/wireless/ath/ath12k/hal.c         |  4 ++--
 drivers/net/wireless/ath/ath12k/hal.h         |  4 ++--
 .../net/wireless/ath/ath12k/wifi7/hal_rx.c    | 22 ++++++++++++++++---
 .../net/wireless/ath/ath12k/wifi7/hal_rx.h    |  2 +-
 5 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index b7fb1a4b8002..b9b04dc10873 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -454,7 +454,6 @@ static int ath12k_dp_srng_common_setup(struct ath12k_base *ab)
 	const struct ath12k_hal_tcl_to_wbm_rbm_map *map;
 	struct hal_srng *srng;
 	int i, ret, tx_comp_ring_num;
-	u32 ring_hash_map;
 
 	ret = ath12k_dp_srng_setup(ab, &dp->wbm_desc_rel_ring,
 				   HAL_SW2WBM_RELEASE, 0, 0,
@@ -529,22 +528,7 @@ static int ath12k_dp_srng_common_setup(struct ath12k_base *ab)
 		goto err;
 	}
 
-	/* When hash based routing of rx packet is enabled, 32 entries to map
-	 * the hash values to the ring will be configured. Each hash entry uses
-	 * four bits to map to a particular ring. The ring mapping will be
-	 * 0:TCL, 1:SW1, 2:SW2, 3:SW3, 4:SW4, 5:Release, 6:FW and 7:SW5
-	 * 8:SW6, 9:SW7, 10:SW8, 11:Not used.
-	 */
-	ring_hash_map = HAL_HASH_ROUTING_RING_SW1 |
-			HAL_HASH_ROUTING_RING_SW2 << 4 |
-			HAL_HASH_ROUTING_RING_SW3 << 8 |
-			HAL_HASH_ROUTING_RING_SW4 << 12 |
-			HAL_HASH_ROUTING_RING_SW1 << 16 |
-			HAL_HASH_ROUTING_RING_SW2 << 20 |
-			HAL_HASH_ROUTING_RING_SW3 << 24 |
-			HAL_HASH_ROUTING_RING_SW4 << 28;
-
-	ath12k_hal_reo_hw_setup(ab, ring_hash_map);
+	ath12k_hal_reo_hw_setup(ab);
 
 	return 0;
 
diff --git a/drivers/net/wireless/ath/ath12k/hal.c b/drivers/net/wireless/ath/ath12k/hal.c
index db5a42a91c92..2a97fe4c05ed 100644
--- a/drivers/net/wireless/ath/ath12k/hal.c
+++ b/drivers/net/wireless/ath/ath12k/hal.c
@@ -91,9 +91,9 @@ void ath12k_hal_setup_link_idle_list(struct ath12k_base *ab,
 					      end_offset);
 }
 
-void ath12k_hal_reo_hw_setup(struct ath12k_base *ab, u32 ring_hash_map)
+void ath12k_hal_reo_hw_setup(struct ath12k_base *ab)
 {
-	ab->hal.ops->reo_hw_setup(ab, ring_hash_map);
+	ab->hal.ops->reo_hw_setup(ab);
 }
 
 void ath12k_hal_reo_init_cmd_ring(struct ath12k_base *ab, struct hal_srng *srng)
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 9ed204727f41..042672a80cc8 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -1399,7 +1399,7 @@ struct hal_ops {
 	void (*reo_init_cmd_ring)(struct ath12k_base *ab,
 				  struct hal_srng *srng);
 	void (*reo_shared_qaddr_cache_clear)(struct ath12k_base *ab);
-	void (*reo_hw_setup)(struct ath12k_base *ab, u32 ring_hash_map);
+	void (*reo_hw_setup)(struct ath12k_base *ab);
 	void (*rx_buf_addr_info_set)(struct ath12k_buffer_addr *binfo,
 				     dma_addr_t paddr, u32 cookie, u8 manager);
 	void (*rx_buf_addr_info_get)(struct ath12k_buffer_addr *binfo,
@@ -1510,7 +1510,7 @@ void ath12k_hal_write_reoq_lut_addr(struct ath12k_base *ab, dma_addr_t paddr);
 void
 ath12k_hal_write_ml_reoq_lut_addr(struct ath12k_base *ab, dma_addr_t paddr);
 void ath12k_hal_reo_init_cmd_ring(struct ath12k_base *ab, struct hal_srng *srng);
-void ath12k_hal_reo_hw_setup(struct ath12k_base *ab, u32 ring_hash_map);
+void ath12k_hal_reo_hw_setup(struct ath12k_base *ab);
 void ath12k_hal_rx_buf_addr_info_set_mgr(struct ath12k_hal *hal,
 					 struct ath12k_buffer_addr *binfo,
 					 dma_addr_t paddr, u32 cookie, u8 manager);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
index 60e7a36097f1..f6c9e1b10531 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.c
@@ -918,11 +918,11 @@ void ath12k_wifi7_hal_reo_init_cmd_ring_tlv32(struct ath12k_base *ab,
 	}
 }
 
-void ath12k_wifi7_hal_reo_hw_setup(struct ath12k_base *ab, u32 ring_hash_map)
+void ath12k_wifi7_hal_reo_hw_setup(struct ath12k_base *ab)
 {
-	struct ath12k_hal *hal = &ab->hal;
-
 	u32 reo_base = HAL_SEQ_WCSS_UMAC_REO_REG;
+	struct ath12k_hal *hal = &ab->hal;
+	u32 ring_hash_map;
 	u32 val;
 
 	val = ath12k_hif_read32(ab, reo_base + HAL_REO1_GEN_ENABLE);
@@ -950,6 +950,22 @@ void ath12k_wifi7_hal_reo_hw_setup(struct ath12k_base *ab, u32 ring_hash_map)
 	ath12k_hif_write32(ab, reo_base + HAL_REO1_AGING_THRESH_IX_3(hal),
 			   HAL_DEFAULT_VO_REO_TIMEOUT_USEC);
 
+	/*
+	 * When hash based routing of rx packet is enabled, 32 entries to map
+	 * the hash values to the ring will be configured. Each hash entry uses
+	 * four bits to map to a particular ring. The ring mapping will be
+	 * 0:TCL, 1:SW1, 2:SW2, 3:SW3, 4:SW4, 5:Release, 6:FW and 7:SW5
+	 * 8:SW6, 9:SW7, 10:SW8, 11:Not used.
+	 */
+	ring_hash_map = HAL_HASH_ROUTING_RING_SW1 |
+			HAL_HASH_ROUTING_RING_SW2 << 4 |
+			HAL_HASH_ROUTING_RING_SW3 << 8 |
+			HAL_HASH_ROUTING_RING_SW4 << 12 |
+			HAL_HASH_ROUTING_RING_SW1 << 16 |
+			HAL_HASH_ROUTING_RING_SW2 << 20 |
+			HAL_HASH_ROUTING_RING_SW3 << 24 |
+			HAL_HASH_ROUTING_RING_SW4 << 28;
+
 	ath12k_hif_write32(ab, reo_base + HAL_REO1_DEST_RING_CTRL_IX_2,
 			   ring_hash_map);
 	ath12k_hif_write32(ab, reo_base + HAL_REO1_DEST_RING_CTRL_IX_3,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h
index 852735f0f0d1..c04719827d3d 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_rx.h
@@ -895,7 +895,7 @@ void ath12k_wifi7_hal_reo_init_cmd_ring_tlv64(struct ath12k_base *ab,
 void ath12k_wifi7_hal_reo_init_cmd_ring_tlv32(struct ath12k_base *ab,
 					      struct hal_srng *srng);
 void ath12k_wifi7_hal_reo_shared_qaddr_cache_clear(struct ath12k_base *ab);
-void ath12k_wifi7_hal_reo_hw_setup(struct ath12k_base *ab, u32 ring_hash_map);
+void ath12k_wifi7_hal_reo_hw_setup(struct ath12k_base *ab);
 void ath12k_wifi7_hal_reo_qdesc_setup(struct hal_rx_reo_queue *qdesc,
 				      int tid, u32 ba_window_size,
 				      u32 start_seq, enum hal_pn_type type);

