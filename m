Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74C4606A31D
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 17:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kZsaGlNc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pu2vN9T1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZ5SQKri
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KRT2BbJbCvSGd0++TUBO7qFmt/cC2HuzBtS6oNUPs5g=; b=kZsaGlNcI0uQnL
	/pgmBwN8L1iZBsLVKNhmPhRWa4igONmbxhindojMzRtqFhg7cpbCBLqEwyl6JSVUsxMN8Wf8e1fYd
	XtOYO0rh4FIruYHJCST2u6XMu5b60ZgEiIrCcL8NLeHUZr2+uWqtJdu8ARrTlud5imZmQGnmH63iR
	oxt60gy6zaX0USkWvYfjRLdW5cnyyC2KhLukPSbvdYDYlsJPR0onmxEM13lHqR69GNuJqgPXur4kU
	IN7cDN2VAWMaDKHERSKP7xJDCjkUPZrI/7D8XMxS2QZXsWBl7K2W4T3jGR2sfkMX2w5bMZcwAJ7JN
	snZrxmQc9EdmWWaZsSxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Sg-00000008K5v-2KpN;
	Mon, 14 Dec 2026 17:03:42 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Se-00000008K3S-1455
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 17:03:41 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBViq4010590
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 17:03:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KRT2BbJbCvS
	Gd0++TUBO7qFmt/cC2HuzBtS6oNUPs5g=; b=Pu2vN9T1vQHXBQdAbJ/UQjN4a4B
	xbNPGVdCy+MmgateDN5Vc/ZmrCcs+UJf+HTENt/sxP8JYGhFqznCSfPrvfpl263u
	19o0DCYjpx6B3BSQU8YUSCR1gWdCjjLXJNA4zEF3O/OPq+GOw8BVmV0hZtmb3TJ1
	Uer0atG0Qz3yz2E4wGtBLLOemC61RJysRcW/RriYQhfPsllZdNpa3N5bIBtMs9gV
	MdcpZK5sOQGxcyhWuUQ+r4RHf4DXn4kGGiuYPSkiafHSOSBjeaqqG1KKTfd5gEYo
	srG+xzfeD7/qKk6lJ2kQCEQBmUe+82tSzYXKAT3iyukrL+SLKe9+oijqUag==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ksfsn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 17:03:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso2958126a91.0
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 09:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797267818; x=1797872618; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KRT2BbJbCvSGd0++TUBO7qFmt/cC2HuzBtS6oNUPs5g=;
        b=gZ5SQKrikLO5wnHAiNEcLnUaYcHS39uUCAdkqCurEA7sxpww72Bz8Y0xfAkIfgP4uH
         zikwRMhyLKQiJtCX8dZ9QSKF/50K+FrkCs6l4yA6+/lHGqra6oe3476KHusAtpOSq6A0
         fEsndjMId5/WgofXi1tKeNiK0Y6dGpna+GvXzfxspy6XhOK7//zesZQ9dS4EhXGU6Rln
         FHYPXx8HoW+eaj+yZEKpMK46ZoVhdFpNYcmeiAYE34QVBkyTLOeEUgsf68lkoz1l5j2+
         DIh5S9QzqyWWgcZKCOwazXWY2AI45tUsPKvh6ZHqqLbqOEtwGGwboLeRtpPKGQqOPfSl
         V3yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267818; x=1797872618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KRT2BbJbCvSGd0++TUBO7qFmt/cC2HuzBtS6oNUPs5g=;
        b=h8Wm9tqOFz3PYnse3z1oxcItcQliIti3iDQ+2CiuXzHIbAFBhrTJwT1JdaA9syqDGP
         ApbXLGRVkwI8Om3NqSJG6gtXGCM3Sy0+6B5YPVAuni78/4CMQspmGhBUwteNJd0dkNjw
         gHoVnzmFT+zpBdY2iKzY73MolL12wUK9wXgh113VafKf0FsGHOqyZ7EVS2w2hcRkrgb7
         yPiSiXgM53T06ZVpOMVCfF9gvjYqXRVQpOOCIJrzEV0yldkqFpk7eRT055QoaN88Tevu
         0dQ6wRE6ZDWFlvwiNno2fFmDk1fqeVeb1HN37X2x0trBAkv9ece3lT3NqNBu7pmb0ZC0
         Puiw==
X-Gm-Message-State: AB4q+uHTpgbTOZrhetdPZZTONUln6Uh4Z6NfO3DNo7SoKW/OYzc4l6QT
	nweFASCXl9d7IoZ8HbGySgWeYRLmwIV4J/0EdhfsEhCHx1oGcTrwxe1+4FGAsvK3YTqyIz75H6D
	2zbS2IxRSdTMVXRaUxRQE/GyEfL+Kn2rYPLsfNzZXCpPIX02lqAbkRMroJ9tvOoGtKn9vyZuv
X-Gm-Gg: AZFdTZfPudODd/rlB7KsIpCkaLsSy0ObpnyUbsop/JZxwcavAe+SztxUA3auni8s62p
	fSJJw/qK8wpbOReYd1zGPFn7P9AxZKeMs/nk3Isy3cLDq/D9fgiF6mkhuKcPTFDWpU+uLtQuRaC
	acPJx6WV9ao4eMhh5DcWUZiTD+rCIrrGTSkRAak2L1ImS3Qq7pxyHULd3PYayzES7jY9j1JkWN8
	Ne442t+VpaR0Knf/PffN+0Y/o4IpFtGDYcSUkKXq4oN8rSP0PMz7zlpQhcV7zl2grkPhlRtRC4p
	j1EnuhViV8gCKyG3QImpcF9jOVZ11p6BRoxMFMBoaWkv4uzIZT7QGTa5ovCxj8AfBA07opEdFDc
	kxzg09tUTO2Vi/3UK/OQZ7rNKSK6wPD+qAFtMLi7qyNaVRtRt53yatY0PRDaK3toGLktgJ2WkuM
	d5M24eyh057EkiOc3wSLytAlRc36aUUbTbilUR/5147i/XgtNp7eqSBXYbk8Tuhvupvg==
X-Received: by 2002:a17:90a:c88b:b0:3a8:92a3:8baa with SMTP id 98e67ed59e1d1-3b8e9fecd1cmr4964066a91.27.1797267817937;
        Mon, 14 Dec 2026 09:03:37 -0800 (PST)
X-Received: by 2002:a17:90a:c88b:b0:3a8:92a3:8baa with SMTP id 98e67ed59e1d1-3b8e9fecd1cmr4964031a91.27.1797267817395;
        Mon, 14 Dec 2026 09:03:37 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b55a3c4sm802474a91.1.2026.12.14.09.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:03:37 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 2/4] wifi: ath12k: simplify WBM link descriptor helpers
Date: Mon, 14 Dec 2026 22:33:06 +0530
Message-ID: <20261214170308.676922-3-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
References: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX0nSiYtCk5GLh
 sqxBo9AIyOl6c2F0WOLmFthknTptOyctMI3Lp+6LVvC5C8BBghh5h96dEbdGMJtIQg/Y/pcB0hU
 4RP/fy9WDCBy5U2WLO5wSLFAhwghGCSQWh5buhH4F0ZSuaHqbBEeS6Ocsy+NuVKK/J2yPo3UeOy
 hXRXSH+I0yoBWAK+Gotshu9Cn4V5tsP1erKvcs2/mMkitGPU247pr4wTkaZfka9uNoeqchCMpOj
 fKQepblQbM3s0z8qh5y3C2d2gBH7fmQLTskqWTAT1hxrPusUYl7S1OQJjUMhOZ3Y0WHxgXQePpU
 EDudVUphdvPUarbXwx5xztq+bze6uwp+FqKlmv+wLydAL3bwf3Igxnk3khitR3cmd3YIXRFzGKt
 FA8ZvygqrbbxpOeZbHGYHpkZ+5SP2g6kCyJZusV837Skp6gvUdm8uJNclJr4jUN3iCnAyyepIju
 yIboPQJqdbdk7Z/wQBw==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b20216b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=8wF7iV_mWXUwP5hBs3wA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: q4NuZoPZ4XF5WJv3We6QuyzLTmn1iJ9C
X-Proofpoint-ORIG-GUID: q4NuZoPZ4XF5WJv3We6QuyzLTmn1iJ9C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX1EBeBBIJt07P
 ujl5hGt5cO+QV8RocM7P74sNHbKxRkGJBwUNI+8q25CdkKg7UEQisyETsiV7WQtwh0zIly2pGAQ
 0nuEwbvQAK5ZN0u396ddxCy/BQuv12U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_090340_404003_49F4FD5F 
X-CRM114-Status: GOOD (  14.60  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

All callers of ath12k_dp_link_desc_setup() and
ath12k_dp_link_desc_cleanup() use HAL_WBM_IDLE_LINK.

Remove ring_type from both helpers and their callers. Use
HAL_WBM_IDLE_LINK directly for the entry-size lookup and remove the
monitor-ring conditions. Preserve the scatter allocation-size threshold
and the existing cleanup order.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.c | 22 +++++++++-------------
 drivers/net/wireless/ath/ath12k/dp.h |  5 ++---
 2 files changed, 11 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index d49576d29da9..b50aed66f7af 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -701,14 +701,12 @@ static int ath12k_dp_link_desc_bank_alloc(struct ath12k_base *ab,
 
 void ath12k_dp_link_desc_cleanup(struct ath12k_base *ab,
 				 struct dp_link_desc_bank *desc_bank,
-				 u32 ring_type, struct dp_srng *ring)
+				 struct dp_srng *ring)
 {
 	ath12k_dp_link_desc_bank_free(ab, desc_bank);
 
-	if (ring_type != HAL_RXDMA_MONITOR_DESC) {
-		ath12k_dp_srng_cleanup(ab, ring);
-		ath12k_dp_scatter_idle_link_desc_cleanup(ab);
-	}
+	ath12k_dp_srng_cleanup(ab, ring);
+	ath12k_dp_scatter_idle_link_desc_cleanup(ab);
 }
 
 static int ath12k_wbm_idle_ring_setup(struct ath12k_base *ab, u32 *n_link_desc)
@@ -749,8 +747,7 @@ static int ath12k_wbm_idle_ring_setup(struct ath12k_base *ab, u32 *n_link_desc)
 
 int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 			      struct dp_link_desc_bank *link_desc_banks,
-			      u32 ring_type, struct hal_srng *srng,
-			      u32 n_link_desc)
+			      struct hal_srng *srng, u32 n_link_desc)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	u32 tot_mem_sz;
@@ -789,12 +786,11 @@ int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 		return ret;
 
 	/* Setup link desc idle list for HW internal usage */
-	entry_sz = ath12k_hal_srng_get_entrysize(ab, ring_type);
+	entry_sz = ath12k_hal_srng_get_entrysize(ab, HAL_WBM_IDLE_LINK);
 	tot_mem_sz = entry_sz * n_link_desc;
 
 	/* Setup scatter desc list when the total memory requirement is more */
-	if (tot_mem_sz > DP_LINK_DESC_ALLOC_SIZE_THRESH &&
-	    ring_type != HAL_RXDMA_MONITOR_DESC) {
+	if (tot_mem_sz > DP_LINK_DESC_ALLOC_SIZE_THRESH) {
 		ret = ath12k_dp_scatter_idle_link_desc_setup(ab, tot_mem_sz,
 							     n_link_desc_bank,
 							     n_link_desc,
@@ -1151,7 +1147,7 @@ static void ath12k_dp_cleanup(struct ath12k_base *ab)
 		return;
 
 	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks,
-				    HAL_WBM_IDLE_LINK, &dp->wbm_idle_ring);
+				    &dp->wbm_idle_ring);
 
 	ath12k_dp_cc_cleanup(ab);
 	ath12k_dp_reoq_lut_cleanup(ab);
@@ -1561,7 +1557,7 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 	srng = &ab->hal.srng_list[dp->wbm_idle_ring.ring_id];
 
 	ret = ath12k_dp_link_desc_setup(ab, dp->link_desc_banks,
-					HAL_WBM_IDLE_LINK, srng, n_link_desc);
+					srng, n_link_desc);
 	if (ret) {
 		ath12k_warn(ab, "failed to setup link desc: %d\n", ret);
 		goto rhash_destroy;
@@ -1637,7 +1633,7 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 
 fail_link_desc_cleanup:
 	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks,
-				    HAL_WBM_IDLE_LINK, &dp->wbm_idle_ring);
+				    &dp->wbm_idle_ring);
 rhash_destroy:
 	ath12k_dp_link_peer_rhash_tbl_destroy(dp);
 
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index bac433ad0a7a..0e7e722f8b11 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -842,11 +842,10 @@ int ath12k_dp_srng_setup(struct ath12k_base *ab, struct dp_srng *ring,
 			 int mac_id, int num_entries);
 void ath12k_dp_link_desc_cleanup(struct ath12k_base *ab,
 				 struct dp_link_desc_bank *desc_bank,
-				 u32 ring_type, struct dp_srng *ring);
+				 struct dp_srng *ring);
 int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 			      struct dp_link_desc_bank *link_desc_banks,
-			      u32 ring_type, struct hal_srng *srng,
-			      u32 n_link_desc);
+			      struct hal_srng *srng, u32 n_link_desc);
 struct ath12k_rx_desc_info *ath12k_dp_get_rx_desc(struct ath12k_dp *dp,
 						  u32 cookie);
 struct ath12k_tx_desc_info *ath12k_dp_get_tx_desc(struct ath12k_dp *dp,
-- 
2.43.0


