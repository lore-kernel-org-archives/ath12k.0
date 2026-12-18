Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEF0606A32E
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 06:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=svAkyuBY;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hZ7s/4ak;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gkKFszqd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QPFIwqfGOAbT3k0Qc4lgF/xOIk+2iP2II/lditTOnbs=; b=svAkyuBYJhCzWQ
	rsPA5zVXgU6voAkjV13Gzu3+u/S6VdVMjuBVEyPlVLRxMXIXFyHQJ8be6/91l1PYmdQ0IA/SpkMI+
	fMM0bjQbjl8uQMS1QvGaeNrxwV558y4xwIVBc8y8y9a0ihDpYpEulA8oBR/dP14HacmY+TFxmj7bx
	eyn/E5sOg6/1XWGl/t91YfQftfnIJlzUv5x341ixy9mfXfAqrQHB0nCVgfj+FUBAnqFfaUP2CCQL9
	0TuEdiHODRsSI/eg/M0JmFmEULz4x1kis3E5KpxsqN7fgufF2H8qbwCtlamU3CRIORVGuybZBDF4c
	BiZkkWjElcELP0oEAVNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRwP-00000001PTf-0FKg;
	Fri, 18 Dec 2026 06:59:45 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRvg-00000001PHv-2JEZ
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 06:59:36 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3cH832106977
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:58:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QPFIwqfGOAb
	T3k0Qc4lgF/xOIk+2iP2II/lditTOnbs=; b=hZ7s/4akdT1ZL++jwb7XbyyxvTR
	TdrXag2c/nQGf26hFViGp15T6UYruzi+rZqo6QmqXFrr+y1j/vCsAk6UqbeLnU6I
	rapWBY95I+H8U4ZWLgy8yIliCb/gX7lBhEMEYIihBYGLEHjAmyJSm8tLgiY7NJmK
	J4ia0+PU9gc2E0Zfo9AvfCKpEYUeltKuxLMrJSIvSH09N5i9QHL3LfwgGUfzidLo
	d7dtYh4nCGjwiRjskNtlzqOAD/AWL+tZX2qfrgyVBcv7ICbbuJkl+m9XZ/c+dsPg
	G5HC4ccOa+VyEKancs7dFzQnddRP3A0eg+n1c5vrktjokXj/5zjH66wKsbA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882a4g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:58:59 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a66so3910078c88.1
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 22:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577138; x=1798181938; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QPFIwqfGOAbT3k0Qc4lgF/xOIk+2iP2II/lditTOnbs=;
        b=gkKFszqduPUABQtgsnWTEnPePfQqmFW7+vc6ax+9c11AMSgDimMykL4X2iuespaCl1
         e8xzYrjERbLRcFKoB4OROxCeS48oLLx6diPIen/79Mhl1Ti3xkljFjIgKeiPp3QzTvcS
         IP0/MBvjXGu/rjs6DOFZAh+LSDz0n2W8NHmBszAeCy8A11jdY6Qf3UfB4GnS6LIS4jcJ
         CvyY9E7qGWORisLl28A2hiLLZkJyQPuf5gw4gUlwVRR+ZudYJPPRQFJTMlKwfCule1mu
         Jz0qw+NvVPnpiK/34wTR8rwl6rzMEEQgoK5d/fTASuhbrZEhBDKaURv9/h7sCcJHCRCy
         MR+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577138; x=1798181938;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QPFIwqfGOAbT3k0Qc4lgF/xOIk+2iP2II/lditTOnbs=;
        b=s/LSefU9FSVS61R+xYv6Fdd+XKSCn4nCR4T/mvgkYzRN1HSHe1D2wX6Z727uCNZHM+
         U41gUfnpX1aS1EqOLan52vHFiG1cQXkgCzZArpwWVgd0xlR6qSt2U/EbSK2tRwV7RI77
         DLhwQLASDTKxayxJIPYCu0a74PertyAF6HffAcjIOAAI9YZNymkXxZXVu0ajyuKVrHLx
         ArocVm06WHIYKHAxiNzaL5S+2Y2Jd9NRu6QS+JSdvXgVEiM7Fk3QM2eLjZM1645pktj0
         Mg97o2GpEAKSAuoKvS0wkon+GcXDr30ALFEof34EbbIGDzKz4vteeRzBA4ALqLAPpcVy
         ZL4w==
X-Gm-Message-State: AB4q+uERuEx+eQlvfVUSiWXB3xyYfPwb9UkXSgtMBAiRKGds7ePu7bOY
	TqBzgEZQ+agBoTG/is3RerIXuKQ8u7RprD9q1KoZ3ADWCcm9IbPDYEYzIs49abBP0IpggVpQONP
	tKz8gNB1OdfMPt5XDkmNK0mpft3oZxQchc1hDFtOVwtaQuxBksy4rwici013KzYJ9fp2m3sLg
X-Gm-Gg: AZFdTZcmoXmcCJ4Dw30H1Nk0dkwrwjUBYwj8mzCqVMVvcEIN6J9FvCWrmFsgGSOVPiZ
	84suWsOXKM+1n2ZHAG58ptksdiI4LJ3Gc6XpWdv/LtFs66pYx7g9Ks/wVGg9AUV2kC0JHfDgAZD
	NEe6jy+0hGBqb7VCZzzoTS+tStrheaUVIyAhCAF0QbS02v2TAgG8/tsYGn66Wt76lbwhXgtryep
	SgvF3ti7IYoeuZy/okgE/i+bvcQyDz92LI+Au0nuVul/6cvLSzWpW/UekGaBD85rwvr+kzDL5Hw
	BFaPeKd8iXOZVfRDBg4wHPgEF9VMIpN29drEBTb+9LhmJ4sipkTyj3ERmoDp1IPuuDmma9RamQp
	dR0+czOWErUXaPT6d5EUdX+DF3JKs6jByM6UwAeGfGgZekEKw/iwXGyOEPwQcVvKykAxwknuQSA
	rjypkYZBpk9197ao5WQYnBKs7jGRyFFimJLwTxMy23RPtUqY2Rm+UcsHuUB7K126ByjdM2C98On
	lQg/Q==
X-Received: by 2002:a05:701a:cc9b:10b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1bc0c204207mr4320550c88.31.1797577138266;
        Thu, 17 Dec 2026 22:58:58 -0800 (PST)
X-Received: by 2002:a05:701a:cc9b:10b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1bc0c204207mr4320523c88.31.1797577137642;
        Thu, 17 Dec 2026 22:58:57 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.58.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:58:57 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 5/9] wifi: ath12k: rename TCL to completion ring mapping
Date: Fri, 18 Dec 2026 12:28:16 +0530
Message-ID: <20261218065820.2192534-6-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: NtMF3olgwMkr4b3dwW_3A9kVihX4b1Lp
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24d9b3 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=1i5QM5SVVVyT4VOo3vUA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX783A1VlQMnb0
 i3cBCORN9IENPp7AdVvkgQ6ge8hKswCo5rbvhW3ZnlpdykJVT3oNO3W94IK6csMThcUQXXxX34M
 uZ/B3J+zVO3JD934G1bD/1H5LKKcBxXpUHNPYsYkj8glaWxoHGwb+FYlm3vp+GVBPeG/v0pDCVf
 ZwkI5kw4GljL2OPWIcBoyK5xrzL3KS50zxDeqYdy37mw2I67z7ITDpM3+J5NvtHc54NikMAuCnz
 /7FbpiFDMCRrWse2EfyK0qu7myfLC3GxE/pjlzkuX39cGugcZXm8lFKE+TL/U4RNBoaYOgvuH7D
 RIDNRyz5q8HJCxrEeciAToe3g+dK/LAW9fjUuAmKEUv6fPofHfWb9W568WsF9ij9fkhozMlRRoA
 Lm3RoevmrawcxFKi7R7HKCDL4ead/U5jJfmtwrX8tElvV/rB+BxRhJu+hnyEEoi0pkJBL4FroUx
 1trlwLwHCiMNW8Bk0aQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX8chBFxl8dvWv
 CVAmzwPneOkszlntjhQt6J5p9BZB+2DpaiNeqhf9NN8oz5CfddVffUQuDQMM3E2/oNalDIc2tdQ
 4V9F46qr9Jj4ek/t4oMcQyKyQoMlFNA=
X-Proofpoint-GUID: NtMF3olgwMkr4b3dwW_3A9kVihX4b1Lp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225900_737067_5E42083F 
X-CRM114-Status: GOOD (  18.07  )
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

The shared TCL mapping associates each TCL ring with a TX completion
ring and an RBM ID. Wi-Fi 7 uses WBM2SW rings for TX completions, while
Wi-Fi 8 uses TQM2SW rings, making the mapping's WBM-based naming
inaccurate for the Wi-Fi 8 completion path.

Rename the mapping structure, tables and ring-number field to use comp
for completion. Update all users and preserve the ring numbers, RBM IDs
and runtime behavior.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/ahb.c           |  2 +-
 drivers/net/wireless/ath/ath12k/dp.c            | 12 ++++++------
 drivers/net/wireless/ath/ath12k/hal.h           | 10 +++++-----
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c   |  2 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.c     | 17 +++++++++--------
 .../net/wireless/ath/ath12k/wifi7/hal_qcn9274.c | 12 ++++++------
 .../net/wireless/ath/ath12k/wifi7/hal_qcn9274.h |  4 ++--
 .../net/wireless/ath/ath12k/wifi7/hal_wcn7850.c | 10 +++++-----
 .../net/wireless/ath/ath12k/wifi7/hal_wcn7850.h |  4 ++--
 9 files changed, 37 insertions(+), 36 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/ahb.c b/drivers/net/wireless/ath/ath12k/ahb.c
index 8a3919675134..1c566eb74b9d 100644
--- a/drivers/net/wireless/ath/ath12k/ahb.c
+++ b/drivers/net/wireless/ath/ath12k/ahb.c
@@ -662,7 +662,7 @@ static int ath12k_ahb_config_ext_irq(struct ath12k_base *ab)
 
 		for (j = 0; j < DP_TCL_NUM_RING_MAX; j++) {
 			if (ring_mask->tx[i] &
-			    BIT(ab->hal.tcl_to_wbm_rbm_map[j].wbm_ring_num) &&
+			    BIT(ab->hal.tcl_to_comp_rbm_map[j].comp_ring_num) &&
 			    num_irq < ATH12K_EXT_IRQ_NUM_MAX) {
 				irq_grp->irqs[num_irq++] =
 					wbm2host_tx_completions_ring1 - j;
diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index b9b04dc10873..25f6362f06dd 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -130,7 +130,7 @@ static int ath12k_dp_srng_find_ring_in_mask(int ring_num, const u8 *grp_mask)
 static int ath12k_dp_srng_calculate_msi_group(struct ath12k_base *ab,
 					      enum hal_ring_type type, int ring_num)
 {
-	const struct ath12k_hal_tcl_to_wbm_rbm_map *map;
+	const struct ath12k_hal_tcl_to_comp_rbm_map *map;
 	const u8 *grp_mask;
 	int i;
 
@@ -140,9 +140,9 @@ static int ath12k_dp_srng_calculate_msi_group(struct ath12k_base *ab,
 			grp_mask = &ab->hw_params->ring_mask->rx_wbm_rel[0];
 			ring_num = 0;
 		} else {
-			map = ab->hal.tcl_to_wbm_rbm_map;
+			map = ab->hal.tcl_to_comp_rbm_map;
 			for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
-				if (ring_num == map[i].wbm_ring_num) {
+				if (ring_num == map[i].comp_ring_num) {
 					ring_num = i;
 					break;
 				}
@@ -450,8 +450,8 @@ static void ath12k_dp_srng_common_cleanup(struct ath12k_base *ab)
 static int ath12k_dp_srng_common_setup(struct ath12k_base *ab)
 {
 	const struct ath12k_dp_profile_params *dp_params = &ab->profile_param->dp_params;
+	const struct ath12k_hal_tcl_to_comp_rbm_map *map;
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
-	const struct ath12k_hal_tcl_to_wbm_rbm_map *map;
 	struct hal_srng *srng;
 	int i, ret, tx_comp_ring_num;
 
@@ -465,8 +465,8 @@ static int ath12k_dp_srng_common_setup(struct ath12k_base *ab)
 	}
 
 	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
-		map = ab->hal.tcl_to_wbm_rbm_map;
-		tx_comp_ring_num = map[i].wbm_ring_num;
+		map = ab->hal.tcl_to_comp_rbm_map;
+		tx_comp_ring_num = map[i].comp_ring_num;
 
 		ret = ath12k_dp_srng_setup(ab, &dp->tx_ring[i].tcl_data_ring,
 					   HAL_TCL_DATA, i, 0,
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 042672a80cc8..63d662153b66 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -1226,12 +1226,12 @@ struct ath12k_hal {
 	u32 hal_desc_sz;
 	u32 hal_wbm_release_ring_tx_size;
 
-	const struct ath12k_hal_tcl_to_wbm_rbm_map *tcl_to_wbm_rbm_map;
+	const struct ath12k_hal_tcl_to_comp_rbm_map *tcl_to_comp_rbm_map;
 };
 
-/* Maps WBM ring number and Return Buffer Manager Id per TCL ring */
-struct ath12k_hal_tcl_to_wbm_rbm_map  {
-	u8 wbm_ring_num;
+/* Maps completion ring number and Return Buffer Manager Id per TCL ring */
+struct ath12k_hal_tcl_to_comp_rbm_map  {
+	u8 comp_ring_num;
 	u8 rbm_id;
 };
 
@@ -1336,7 +1336,7 @@ enum nl80211_he_ru_alloc ath12k_he_ru_tones_to_nl80211_he_ru_alloc(u16 ru_tones)
 struct ath12k_hw_version_map {
 	const struct hal_ops *hal_ops;
 	u32 hal_desc_sz;
-	const struct ath12k_hal_tcl_to_wbm_rbm_map *tcl_to_wbm_rbm_map;
+	const struct ath12k_hal_tcl_to_comp_rbm_map *tcl_to_comp_rbm_map;
 	const struct ath12k_hw_hal_params *hal_params;
 	const struct ath12k_hw_regs *hw_regs;
 };
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 26435d7afd39..15d24c998242 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -162,7 +162,7 @@ int ath12k_wifi7_dp_tx(struct ath12k_pdev_dp *dp_pdev, struct ath12k_link_vif *a
 	ti.ring_id = ring_selector % dp->hw_params->max_tx_ring;
 
 	ring_map |= BIT(ti.ring_id);
-	ti.rbm_id = hal->tcl_to_wbm_rbm_map[ti.ring_id].rbm_id;
+	ti.rbm_id = hal->tcl_to_comp_rbm_map[ti.ring_id].rbm_id;
 
 	tx_ring = &dp->tx_ring[ti.ring_id];
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.c b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
index 9801f31acd44..3a44fa3b651e 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.c
@@ -18,49 +18,49 @@ static const struct ath12k_hw_version_map ath12k_wifi7_hw_ver_map[] = {
 	[ATH12K_HW_QCN9274_HW10] = {
 		.hal_ops = &hal_qcn9274_ops,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9274_compact),
-		.tcl_to_wbm_rbm_map = ath12k_hal_tcl_to_wbm_rbm_map_qcn9274,
+		.tcl_to_comp_rbm_map = ath12k_hal_tcl_to_comp_rbm_map_qcn9274,
 		.hal_params = &ath12k_hw_hal_params_qcn9274,
 		.hw_regs = &qcn9274_v1_regs,
 	},
 	[ATH12K_HW_QCN9274_HW20] = {
 		.hal_ops = &hal_qcn9274_ops,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9274_compact),
-		.tcl_to_wbm_rbm_map = ath12k_hal_tcl_to_wbm_rbm_map_qcn9274,
+		.tcl_to_comp_rbm_map = ath12k_hal_tcl_to_comp_rbm_map_qcn9274,
 		.hal_params = &ath12k_hw_hal_params_qcn9274,
 		.hw_regs = &qcn9274_v2_regs,
 	},
 	[ATH12K_HW_WCN7850_HW20] = {
 		.hal_ops = &hal_wcn7850_ops,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_wcn7850),
-		.tcl_to_wbm_rbm_map = ath12k_hal_tcl_to_wbm_rbm_map_wcn7850,
+		.tcl_to_comp_rbm_map = ath12k_hal_tcl_to_comp_rbm_map_wcn7850,
 		.hal_params = &ath12k_hw_hal_params_wcn7850,
 		.hw_regs = &wcn7850_regs,
 	},
 	[ATH12K_HW_IPQ5332_HW10] = {
 		.hal_ops = &hal_qcn9274_ops,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9274_compact),
-		.tcl_to_wbm_rbm_map = ath12k_hal_tcl_to_wbm_rbm_map_qcn9274,
+		.tcl_to_comp_rbm_map = ath12k_hal_tcl_to_comp_rbm_map_qcn9274,
 		.hal_params = &ath12k_hw_hal_params_ipq5332,
 		.hw_regs = &ipq5332_regs,
 	},
 	[ATH12K_HW_QCC2072_HW10] = {
 		.hal_ops = &hal_qcc2072_ops,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcc2072),
-		.tcl_to_wbm_rbm_map = ath12k_hal_tcl_to_wbm_rbm_map_wcn7850,
+		.tcl_to_comp_rbm_map = ath12k_hal_tcl_to_comp_rbm_map_wcn7850,
 		.hal_params = &ath12k_hw_hal_params_wcn7850,
 		.hw_regs = &qcc2072_regs,
 	},
 	[ATH12K_HW_IPQ5424_HW10] = {
 		.hal_ops = &hal_qcn9274_ops,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9274_compact),
-		.tcl_to_wbm_rbm_map = ath12k_hal_tcl_to_wbm_rbm_map_qcn9274,
+		.tcl_to_comp_rbm_map = ath12k_hal_tcl_to_comp_rbm_map_qcn9274,
 		.hal_params = &ath12k_hw_hal_params_ipq5332,
 		.hw_regs = &ipq5424_regs,
 	},
 	[ATH12K_HW_QCN6432_HW10] = {
 		.hal_ops = &hal_qcn9274_ops,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9274_compact),
-		.tcl_to_wbm_rbm_map = ath12k_hal_tcl_to_wbm_rbm_map_qcn9274,
+		.tcl_to_comp_rbm_map = ath12k_hal_tcl_to_comp_rbm_map_qcn9274,
 		.hal_params = &ath12k_hw_hal_params_ipq5332,
 		.hw_regs = &qcn6432_regs,
 	},
@@ -74,7 +74,8 @@ int ath12k_wifi7_hal_init(struct ath12k_base *ab)
 
 	hal->ops = ath12k_wifi7_hw_ver_map[ab->hw_rev].hal_ops;
 	hal->hal_desc_sz = ath12k_wifi7_hw_ver_map[ab->hw_rev].hal_desc_sz;
-	hal->tcl_to_wbm_rbm_map = ath12k_wifi7_hw_ver_map[ab->hw_rev].tcl_to_wbm_rbm_map;
+	hal->tcl_to_comp_rbm_map =
+		ath12k_wifi7_hw_ver_map[ab->hw_rev].tcl_to_comp_rbm_map;
 	hal->regs = ath12k_wifi7_hw_ver_map[ab->hw_rev].hw_regs;
 	hal->hal_params = ath12k_wifi7_hw_ver_map[ab->hw_rev].hal_params;
 	hal->hal_wbm_release_ring_tx_size = sizeof(struct hal_wbm_release_ring_tx);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 9c4f9dd1d3ae..9678d805d3e0 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -1195,22 +1195,22 @@ static int ath12k_hal_srng_create_config_qcn9274(struct ath12k_hal *hal)
 	return 0;
 }
 
-const struct ath12k_hal_tcl_to_wbm_rbm_map
-ath12k_hal_tcl_to_wbm_rbm_map_qcn9274[DP_TCL_NUM_RING_MAX] = {
+const struct ath12k_hal_tcl_to_comp_rbm_map
+ath12k_hal_tcl_to_comp_rbm_map_qcn9274[DP_TCL_NUM_RING_MAX] = {
 	{
-		.wbm_ring_num = 0,
+		.comp_ring_num = 0,
 		.rbm_id = HAL_RX_BUF_RBM_SW0_BM,
 	},
 	{
-		.wbm_ring_num = 1,
+		.comp_ring_num = 1,
 		.rbm_id = HAL_RX_BUF_RBM_SW1_BM,
 	},
 	{
-		.wbm_ring_num = 2,
+		.comp_ring_num = 2,
 		.rbm_id = HAL_RX_BUF_RBM_SW2_BM,
 	},
 	{
-		.wbm_ring_num = 4,
+		.comp_ring_num = 4,
 		.rbm_id = HAL_RX_BUF_RBM_SW4_BM,
 	},
 };
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h
index c92d127746bd..9988386d33cd 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h
@@ -38,8 +38,8 @@ extern const struct ath12k_hw_regs qcn9274_v2_regs;
 extern const struct ath12k_hw_regs ipq5332_regs;
 extern const struct ath12k_hw_regs ipq5424_regs;
 extern const struct ath12k_hw_regs qcn6432_regs;
-extern const struct ath12k_hal_tcl_to_wbm_rbm_map
-ath12k_hal_tcl_to_wbm_rbm_map_qcn9274[DP_TCL_NUM_RING_MAX];
+extern const struct ath12k_hal_tcl_to_comp_rbm_map
+ath12k_hal_tcl_to_comp_rbm_map_qcn9274[DP_TCL_NUM_RING_MAX];
 extern const struct ath12k_hw_hal_params ath12k_hw_hal_params_qcn9274;
 extern const struct ath12k_hw_hal_params ath12k_hw_hal_params_ipq5332;
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 6fcf3b4071e8..4fea79c57437 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -775,18 +775,18 @@ static u16 ath12k_hal_reo_status_dec_tlv_hdr_wcn7850(void *tlv, void **desc)
 	return tag;
 }
 
-const struct ath12k_hal_tcl_to_wbm_rbm_map
-ath12k_hal_tcl_to_wbm_rbm_map_wcn7850[DP_TCL_NUM_RING_MAX] = {
+const struct ath12k_hal_tcl_to_comp_rbm_map
+ath12k_hal_tcl_to_comp_rbm_map_wcn7850[DP_TCL_NUM_RING_MAX] = {
 	{
-		.wbm_ring_num = 0,
+		.comp_ring_num = 0,
 		.rbm_id = HAL_RX_BUF_RBM_SW0_BM,
 	},
 	{
-		.wbm_ring_num = 2,
+		.comp_ring_num = 2,
 		.rbm_id = HAL_RX_BUF_RBM_SW2_BM,
 	},
 	{
-		.wbm_ring_num = 4,
+		.comp_ring_num = 4,
 		.rbm_id = HAL_RX_BUF_RBM_SW4_BM,
 	},
 };
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h
index 6895474b98a8..2352cf9281ec 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h
@@ -30,8 +30,8 @@
 
 extern const struct hal_ops hal_wcn7850_ops;
 extern const struct ath12k_hw_regs wcn7850_regs;
-extern const struct ath12k_hal_tcl_to_wbm_rbm_map
-ath12k_hal_tcl_to_wbm_rbm_map_wcn7850[DP_TCL_NUM_RING_MAX];
+extern const struct ath12k_hal_tcl_to_comp_rbm_map
+ath12k_hal_tcl_to_comp_rbm_map_wcn7850[DP_TCL_NUM_RING_MAX];
 extern const struct ath12k_hw_hal_params ath12k_hw_hal_params_wcn7850;
 
 u8 ath12k_hal_rx_desc_get_l3_pad_bytes_wcn7850(struct hal_rx_desc *desc);

