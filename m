Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2887606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 06:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BK+amXky;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QHxB5gRl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MfpJB3Ct
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ty0zPMPGj+B9Zgw2PStlFjoXEwtt411dSLf07wo4ty0=; b=BK+amXkycZlHrM
	W2wC+Cuyx1zBnG+YTQcdcS8+Q1YhNZC9psx1SvNHaNvTIRINcgN5QqbIlM0jWBaIOLut1zElI0t9u
	BKCL7VJNQ7APCkg0YXmebLTinb/LM/TMj/7rkt2/9zz4uBka+B0X/jYqWQu6I+kM2ow4RqcvGfLG0
	pAMPz+Nn667M8dk6L5ewhXKa8jkfcVYCkYYxTq7Yp0Iz81rzSSl+pZJLBmeI0pnCB4CPyT87koY1i
	xHTLuMhmvdA5Bi06/2bXEHmW/SlYFQTI2FOOcfeHvUk1XS0IYE4MX6CNXm0Z5KD8MvwPemrivGu5b
	clfiIb+V45ROwCvcBiPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRwN-00000001PPk-1nuT;
	Fri, 18 Dec 2026 06:59:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRvb-00000001PFI-1PQJ
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 06:59:21 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3boxS4144870
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:58:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Ty0zPMPGj+B
	9Zgw2PStlFjoXEwtt411dSLf07wo4ty0=; b=QHxB5gRlLIpFvPHL/B1BLPvg/Ck
	0OJOal/ilkYxwMpUEM8De8MIed8cHQI/NplCibsRPCxFeupPuZay+MGaeE55Actu
	HDc/FLmyToZvml0ro+EEeK0uAtu+soMQEDWFoK52AfrIa+EGqbZlrP2PZsg6bGwh
	4JNYqxMtRMJl5DdgdEeWzFN2EWSJw3+yR9kqIZVftq/BaTg5gtJld61uSoPG51dc
	o7nz2H/cLObDWwwY57aC6KiCu2PtVqkE6NH7/dbhA2Cn+9CztreVdANqNiyqT/Oi
	FZ4hMC7pdNevMWMjo+95nUnZEDP8qMbYlwFOofevZteQppeWSkEfLZOGJmw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hab2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:58:54 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso2009699c88.0
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 22:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577133; x=1798181933; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ty0zPMPGj+B9Zgw2PStlFjoXEwtt411dSLf07wo4ty0=;
        b=MfpJB3CtrcgrT/EtE4l1mScDSzeOndHPd5yEPo5yPNxT6+Su1/nY8B4FXuQhknQrRP
         fDMCrPNF66bRk4bRnDibjEy8q/lc+wqTZq0DhqqILKttDY9tyalai98TnkEf8S1v6N/F
         S3vH7qfZ0cw2Pg3S51iEc3vXJPoCzDzr1yuVSzhSXLj+b85JUmWMgiCur3sZrfr1YJhC
         QfSX19HoEEY0iZyDfOCvJndqEx7lBcQY7XY2bZh5kdMCW7560bpG7uxYZg0HfNa/jvG+
         cBAcWdpW4Qn5eRmal9VlDB+Y9zEKiKt6ZUUOlunjz20ErT4GY35r5Fic4DGrTAWNJIhM
         gGEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577133; x=1798181933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ty0zPMPGj+B9Zgw2PStlFjoXEwtt411dSLf07wo4ty0=;
        b=iqNkrjsiJt2ctGyYPew8mOElt2hCHfdT5wGkUFO25ZJJAU03hy/inv+PrFxSJlTus4
         S0QVQtBS1D6I3838H+dmv5HDM5574MZXILiQBniHAEqulVHXSchQ7XtAYOQ8tcbWl3Ny
         czS7lLLDUnMlGv9WYwzPdiLruO9umlq9knH1YVPxKVCFLhonDm5OuoiDeqOXpW0jj1tD
         E2Rf6SgIDewWkVdCQLQ1wUKYflVClQVaBpXn6MQ5VLLC9klSjwflsAGLyvLBxu7MJrac
         ET1zUDM/6AwZev8Zrw/mSSOsmG/zYpiHDmbZK+C2VG5W5wsOi6RyAtNJ9yR2fdVyfugS
         MrxA==
X-Gm-Message-State: AB4q+uFWmE/zyFdtcI2+UPWPuX6558UwEe51vpgTrTxtKiFUe85zEx40
	CRyMiuinnPtpcmWOcGFRCamNOLrjG6oFcVLJgO/gLnyZgiM4ayU3wCxqQTn4GbVn3siEwZOmf62
	ULMp4w2RQxQQZXOgLYaAF0K6twIhZvMixkjfxhqgecpdMTIRgEb4+Smhubz+duxu3ajfAMos+
X-Gm-Gg: AZFdTZeBWLWOYQJBuSGxKTpB2AlsbKUS1yliniAZKwK0Ippfz8VLkOJXrtsQlyWiv7h
	37CnuwhHyKlMJtBq6sxYvKWqzp4GabwJMki6uZsZreYu1bKfjBsQ5gxLZyGUWnkUtKLpc2Kub2L
	mjVm6SCAFhq5zylbL80qjIfYeUvb6A42XEjPl7V3DDpKOfZbk7JdjrwkreqYgu1Qvk3Q+10ZFI9
	v+zi8CH3RQzrv0tVFRLrWTvlbu6hBjoVt3oGMgdIuN7rDW7Hm5u45GkWlOrYMFZnrn8pDYq0x5M
	kPCw1NwyYTZz21KJp6ObweVXsEtqosMAqOsKAfMN4RE2EbJJQSmz+lvxkru9/32sRtJKnTPAIIS
	C+Xv8mOIrlb/XIHDVE4R7pw/ND9NwOt8IgGfYhc2HQ1Bsa9g1sMKpExPkBqVjTp6Wcm2R4GgYs1
	hvhCYNpdEGqoaP5zPkr19K6ELlBExNHk7IPMOGN4pDdXAEvTEyn+Kgx2OoJZH1GHqDN9vvQnKAx
	iW/zQ==
X-Received: by 2002:a05:701a:6946:20b0:1b7:ef66:feca with SMTP id a92af1059eb24-1bc09e42396mr3926198c88.7.1797577133144;
        Thu, 17 Dec 2026 22:58:53 -0800 (PST)
X-Received: by 2002:a05:701a:6946:20b0:1b7:ef66:feca with SMTP id a92af1059eb24-1bc09e42396mr3926178c88.7.1797577132514;
        Thu, 17 Dec 2026 22:58:52 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.58.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:58:51 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 3/9] wifi: ath12k: make link descriptor geometry configurable per chipset
Date: Fri, 18 Dec 2026 12:28:14 +0530
Message-ID: <20261218065820.2192534-4-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX7sFaHFOp0Jel
 tFIGaUBbnR7pDBJ8HHpdKvAVZLP2s5CzoVNPZSWPb85gfO5QW7zGfhk9I+k4KedrY+tbP8r2EmG
 0pUYiAwSn3sKwoSGe/F/bUlXxLzfqbgnK3dHgRxKTIpzBKiQDZGx1FzKxgvOoa4CWElDXNwBtEX
 6EmzvSpHEZ6fkWgARYWKO2VlM3nyW5qp0cVfpK7itxULRsMDPp8rZ5aQW2yBaWJLubgbLmn+pIZ
 8ZQvQR7mfIHp80ghg6nYz2wezypswfszBQneTJC3eftQJYJLRBL8LCsBcoNuFLW1lkrojDL3vxM
 wqsiE98OMR98YjBM/oHCeEbulXc16HTcZGRCtIsN5j+PP9VM1Ll0vTpBcr8jDxTTZcPjWUTW8FM
 GtmBVOHjIGg0ssGsfX2OYSzoOhNjwyRKxHZnTUEFNOgTJEDS3ZM0WG9J3EQ+hC4mFByGlDC8cwG
 932HHwUwvE4knb7DA7Q==
X-Proofpoint-ORIG-GUID: seSlWNZ6vkft6jMd7FXzByHQxGgY_c73
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24d9ae cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=zsRKbSVwQThwMyUiejsA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX+IPqzh4WbiwN
 b06Yw8ndWlKpx/zAWkwfEoIjR4bZX+plXutiDA+0xnvS2DELNTd4CdY5dNxf3hl/dD6hdW3eGzb
 bJcm1pBZxDyOaVMps7/fgB4luIrH38I=
X-Proofpoint-GUID: seSlWNZ6vkft6jMd7FXzByHQxGgY_c73
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225857_125744_0F4D3FDD 
X-CRM114-Status: GOOD (  16.79  )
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

Common DP code uses fixed Wi-Fi 7 link descriptor geometry and programs
32 DSCP-to-TID tables on every chipset. The fixed geometry cannot
represent other hardware generations, and the table count ignores
chipset-specific limits.

Move descriptor geometry and DSCP table counts into ath12k_hw_hal_params
and use them in common DP setup. Preserve the Wi-Fi 7 descriptor values
and correct the programmed table counts to 48 for QCN9274, 24 for
IPQ5332 and 8 for WCN7850. Keep the Wi-Fi 7 constants in its headers.

The existing HAL parameter sharing also applies the 24-table limit to
IPQ5424 and QCN6432, which reuse ath12k_hw_hal_params_ipq5332, and the
8-table limit to QCC2072, which reuses ath12k_hw_hal_params_wcn7850.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.c          | 23 ++++++++++---------
 drivers/net/wireless/ath/ath12k/hal.h         | 13 +++++------
 drivers/net/wireless/ath/ath12k/wifi7/hal.h   |  6 +++++
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   | 12 ++++++++++
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.h   | 19 +++++++++++++++
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  6 +++++
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.h   | 17 ++++++++++++++
 7 files changed, 78 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index a8ef7b21c88b..b7fb1a4b8002 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -576,6 +576,7 @@ static int ath12k_dp_scatter_idle_link_desc_setup(struct ath12k_base *ab,
 						  u32 n_link_desc,
 						  u32 last_bank_sz)
 {
+	u16 link_desc_size = ab->hal.hal_params->link_desc_size;
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	struct dp_link_desc_bank *link_desc_banks = dp->link_desc_banks;
 	struct hal_wbm_idle_scatter_list *slist = dp->scatter_list;
@@ -614,14 +615,14 @@ static int ath12k_dp_scatter_idle_link_desc_setup(struct ath12k_base *ab,
 		align_bytes = link_desc_banks[i].vaddr -
 			      link_desc_banks[i].vaddr_unaligned;
 		n_entries = (DP_LINK_DESC_ALLOC_SIZE_THRESH - align_bytes) /
-			     HAL_LINK_DESC_SIZE;
+			     link_desc_size;
 		paddr = link_desc_banks[i].paddr;
 		while (n_entries) {
 			cookie = DP_LINK_DESC_COOKIE_SET(n_entries, i);
 			ath12k_hal_set_link_desc_addr(dp->hal, scatter_buf, cookie,
 						      paddr);
 			n_entries--;
-			paddr += HAL_LINK_DESC_SIZE;
+			paddr += link_desc_size;
 			if (rem_entries) {
 				rem_entries--;
 				scatter_buf++;
@@ -726,18 +727,18 @@ static int ath12k_wbm_idle_ring_setup(struct ath12k_base *ab, u32 *n_link_desc)
 	int ret = 0;
 
 	n_mpdu_link_desc = (DP_NUM_TIDS_MAX * DP_AVG_MPDUS_PER_TID_MAX) /
-			   HAL_NUM_MPDUS_PER_LINK_DESC;
+			    ab->hal.hal_params->num_mpdus_per_link_desc;
 
 	n_mpdu_queue_desc = n_mpdu_link_desc /
-			    HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC;
+			    ab->hal.hal_params->num_mpdu_links_per_queue_desc;
 
 	n_tx_msdu_link_desc = (DP_NUM_TIDS_MAX * DP_AVG_FLOWS_PER_TID *
 			       DP_AVG_MSDUS_PER_FLOW) /
-			      HAL_NUM_TX_MSDUS_PER_LINK_DESC;
+			       ab->hal.hal_params->num_tx_msdus_per_link_desc;
 
 	n_rx_msdu_link_desc = (DP_NUM_TIDS_MAX * DP_AVG_MPDUS_PER_TID_MAX *
 			       DP_AVG_MSDUS_PER_MPDU) /
-			      HAL_NUM_RX_MSDUS_PER_LINK_DESC;
+			       ab->hal.hal_params->num_rx_msdus_per_link_desc;
 
 	*n_link_desc = n_mpdu_link_desc + n_mpdu_queue_desc +
 		      n_tx_msdu_link_desc + n_rx_msdu_link_desc;
@@ -758,6 +759,7 @@ int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 			      struct dp_link_desc_bank *link_desc_banks,
 			      struct hal_srng *srng, u32 n_link_desc)
 {
+	u16 link_desc_size = ab->hal.hal_params->link_desc_size;
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	u32 tot_mem_sz;
 	u32 n_link_desc_bank, last_bank_sz;
@@ -767,7 +769,7 @@ int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 	int i, ret;
 	u32 cookie;
 
-	tot_mem_sz = n_link_desc * HAL_LINK_DESC_SIZE;
+	tot_mem_sz = n_link_desc * link_desc_size;
 	tot_mem_sz += HAL_LINK_DESC_ALIGN;
 
 	if (tot_mem_sz <= DP_LINK_DESC_ALLOC_SIZE_THRESH) {
@@ -819,15 +821,14 @@ int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 	for (i = 0; i < n_link_desc_bank; i++) {
 		align_bytes = link_desc_banks[i].vaddr -
 			      link_desc_banks[i].vaddr_unaligned;
-		n_entries = (link_desc_banks[i].size - align_bytes) /
-			    HAL_LINK_DESC_SIZE;
+		n_entries = (link_desc_banks[i].size - align_bytes) / link_desc_size;
 		paddr = link_desc_banks[i].paddr;
 		while (n_entries &&
 		       (desc = ath12k_hal_srng_src_get_next_entry(ab, srng))) {
 			cookie = DP_LINK_DESC_COOKIE_SET(n_entries, i);
 			ath12k_hal_set_link_desc_addr(dp->hal, desc, cookie, paddr);
 			n_entries--;
-			paddr += HAL_LINK_DESC_SIZE;
+			paddr += link_desc_size;
 		}
 	}
 
@@ -1613,7 +1614,7 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 		}
 	}
 
-	for (i = 0; i < HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX; i++)
+	for (i = 0; i < ab->hal.hal_params->dscp_tid_map_tbl_max_entries; i++)
 		ath12k_hal_tx_set_dscp_tid_map(ab, i);
 
 	ret = ath12k_dp_rx_alloc(ab);
diff --git a/drivers/net/wireless/ath/ath12k/hal.h b/drivers/net/wireless/ath/ath12k/hal.h
index 3219a6d403d0..9ed204727f41 100644
--- a/drivers/net/wireless/ath/ath12k/hal.h
+++ b/drivers/net/wireless/ath/ath12k/hal.h
@@ -27,8 +27,6 @@ struct ath12k_base;
 #define HAL_RX_MAX_MPDU		256
 #define HAL_RX_NUM_WORDS_PER_PPDU_BITMAP	(HAL_RX_MAX_MPDU >> 5)
 
-/* TODO: 16 entries per radio times MAX_VAPS_SUPPORTED */
-#define HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX	32
 #define HAL_DSCP_TID_TBL_SIZE			24
 
 #define EHT_MAX_USER_INFO	4
@@ -42,12 +40,7 @@ struct ath12k_base;
 
 #define HAL_CE_REMAP_REG_BASE	(ab->ce_remap_base_addr)
 
-#define HAL_LINK_DESC_SIZE			(32 << 2)
 #define HAL_LINK_DESC_ALIGN			128
-#define HAL_NUM_MPDUS_PER_LINK_DESC		6
-#define HAL_NUM_TX_MSDUS_PER_LINK_DESC		7
-#define HAL_NUM_RX_MSDUS_PER_LINK_DESC		6
-#define HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC	12
 #define HAL_MAX_AVAIL_BLK_RES			3
 
 #define HAL_RING_BASE_ALIGN	8
@@ -1102,6 +1095,12 @@ struct hal_reo_status_header {
 struct ath12k_hw_hal_params {
 	u8 rx_buf_rbm;
 	u32 wbm2sw_cc_enable;
+	u16 link_desc_size;
+	u16 num_mpdus_per_link_desc;
+	u16 num_mpdu_links_per_queue_desc;
+	u16 num_tx_msdus_per_link_desc;
+	u16 num_rx_msdus_per_link_desc;
+	u16 dscp_tid_map_tbl_max_entries;
 };
 
 #define ATH12K_HW_REG_UNDEFINED	0xdeadbeaf
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal.h b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
index 949d67fe2030..eb0755ad3a73 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal.h
@@ -14,6 +14,12 @@
 #include "hal_rx.h"
 #include "hal_rx_desc.h"
 
+#define HAL_LINK_DESC_SIZE			(32 << 2)
+#define HAL_NUM_MPDUS_PER_LINK_DESC		6
+#define HAL_NUM_TX_MSDUS_PER_LINK_DESC		7
+#define HAL_NUM_RX_MSDUS_PER_LINK_DESC		6
+#define HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC	12
+
 #define HAL_REO_QDESC_MAX_PEERID		8191
 
 /* WCSS Relative address */
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
index 1645cc3e5c9d..9c4f9dd1d3ae 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.c
@@ -1062,6 +1062,12 @@ const struct ath12k_hw_hal_params ath12k_hw_hal_params_qcn9274 = {
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW2_EN |
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW3_EN |
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW4_EN,
+	.link_desc_size = HAL_LINK_DESC_SIZE,
+	.num_mpdus_per_link_desc = HAL_NUM_MPDUS_PER_LINK_DESC,
+	.num_tx_msdus_per_link_desc = HAL_NUM_TX_MSDUS_PER_LINK_DESC,
+	.num_rx_msdus_per_link_desc = HAL_NUM_RX_MSDUS_PER_LINK_DESC,
+	.num_mpdu_links_per_queue_desc = HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC,
+	.dscp_tid_map_tbl_max_entries = HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX_QCN9274,
 };
 
 const struct ath12k_hw_hal_params ath12k_hw_hal_params_ipq5332 = {
@@ -1071,6 +1077,12 @@ const struct ath12k_hw_hal_params ath12k_hw_hal_params_ipq5332 = {
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW2_EN |
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW3_EN |
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW4_EN,
+	.link_desc_size = HAL_LINK_DESC_SIZE,
+	.num_mpdus_per_link_desc = HAL_NUM_MPDUS_PER_LINK_DESC,
+	.num_tx_msdus_per_link_desc = HAL_NUM_TX_MSDUS_PER_LINK_DESC,
+	.num_rx_msdus_per_link_desc = HAL_NUM_RX_MSDUS_PER_LINK_DESC,
+	.num_mpdu_links_per_queue_desc = HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC,
+	.dscp_tid_map_tbl_max_entries = HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX_IPQ5332,
 };
 
 static int ath12k_hal_srng_create_config_qcn9274(struct ath12k_hal *hal)
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h
index b9c2b97105fe..c92d127746bd 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_qcn9274.h
@@ -13,6 +13,25 @@
 #include "hal_rx.h"
 #include "hal.h"
 
+/*
+ * Each DSCP-to-TID mapping table maps all 64 DSCP values (0-63) to a
+ * 3-bit TID:
+ *
+ *     64 DSCP values x 3 bits = 192 bits = 24 bytes
+ *
+ * Each TCL DSCP-to-TID map register is 32 bits (4 bytes):
+ *
+ *     24 bytes per table / 4 bytes per register = 6 registers per table
+ *
+ * QCN9274 provides 288 map registers (n = 0..287), while IPQ5332 provides
+ * 144 map registers (n = 0..143):
+ *
+ *     QCN9274: 288 registers / 6 registers per table = 48 tables
+ *     IPQ5332: 144 registers / 6 registers per table = 24 tables
+ */
+#define HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX_QCN9274	48
+#define HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX_IPQ5332	24
+
 extern const struct hal_ops hal_qcn9274_ops;
 extern const struct ath12k_hw_regs qcn9274_v1_regs;
 extern const struct ath12k_hw_regs qcn9274_v2_regs;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
index 3aac7fd5c02a..6fcf3b4071e8 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.c
@@ -797,6 +797,12 @@ const struct ath12k_hw_hal_params ath12k_hw_hal_params_wcn7850 = {
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW2_EN |
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW3_EN |
 			    HAL_WBM_SW_COOKIE_CONV_CFG_WBM2SW4_EN,
+	.link_desc_size = HAL_LINK_DESC_SIZE,
+	.num_mpdus_per_link_desc = HAL_NUM_MPDUS_PER_LINK_DESC,
+	.num_tx_msdus_per_link_desc = HAL_NUM_TX_MSDUS_PER_LINK_DESC,
+	.num_rx_msdus_per_link_desc = HAL_NUM_RX_MSDUS_PER_LINK_DESC,
+	.num_mpdu_links_per_queue_desc = HAL_NUM_MPDU_LINKS_PER_QUEUE_DESC,
+	.dscp_tid_map_tbl_max_entries = HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX_WCN7850,
 };
 
 const struct hal_ops hal_wcn7850_ops = {
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h
index 3fa919352686..6895474b98a8 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hal_wcn7850.h
@@ -11,6 +11,23 @@
 #include "hal_rx.h"
 #include "hal.h"
 
+/*
+ * WCN7850 supports 8 DSCP-to-TID mapping tables.
+ *
+ * One table maps all 64 DSCP values (0-63) to a 3-bit TID:
+ *
+ *     64 DSCP values x 3 bits = 192 bits = 24 bytes
+ *
+ * Each TCL DSCP-to-TID map register is 32 bits (4 bytes):
+ *
+ *     24 bytes per table / 4 bytes per register = 6 registers per table
+ *
+ * WCN7850 provides 48 DSCP-to-TID map registers (n = 0..47):
+ *
+ *     48 registers / 6 registers per table = 8 tables
+ */
+#define HAL_DSCP_TID_MAP_TBL_NUM_ENTRIES_MAX_WCN7850	8
+
 extern const struct hal_ops hal_wcn7850_ops;
 extern const struct ath12k_hw_regs wcn7850_regs;
 extern const struct ath12k_hal_tcl_to_wbm_rbm_map

