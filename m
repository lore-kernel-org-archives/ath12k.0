Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1742606A31D
	for <ath12k@archiver.kernel.org>; Wed, 16 Dec 2026 19:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jomgSYCN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xtcawj+D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Scm2XUlw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lipoIEV7UV+ZxRRiLGos2TJiY5GPCRzXwNGgla4HCTI=; b=jomgSYCNBGA5U6
	ozEgjNE92y74Mwk9I4VLtN9FrfwvBz6yzmBeJJc1MJfPnUR7kMwg+X6XErRK9wYUQ1LWMDAuZrPJp
	Ec7tZIGcHW0wd8rJy3H4/74SXYbcwaX3z9j5tUGwNjW2lE+D7z0RACQv7TwZGLeHVzUBtwVa70UiQ
	pZTI38Vgb8L52/bub8PZKI5yhFFnsvmShCcwW9diFAuctHTQWw1LCg7AO/D5K0diKTQWSiuEukzmn
	KMAxHeujDF5P7i+fdxUShyXHpFR6zP19gFZ6SBmxRnVaMaJQOT+zXwxA1UG9jq5nLi1bgFy2BSRck
	87GueJs9brnW+QZ2AG2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduX7-0000000Esfr-2xV9;
	Wed, 16 Dec 2026 19:19:25 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduX0-0000000EseL-2jbH
	for ath12k@lists.infradead.org;
	Wed, 16 Dec 2026 19:19:19 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp36K1970175
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 19:19:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=lipoIEV7UV+
	ZxRRiLGos2TJiY5GPCRzXwNGgla4HCTI=; b=Xtcawj+D6zbcDXLeLdXBKUhB0nk
	DSdKeg856tzZmiQnuR3aY7Fjec9eA9RNkKHvQS+zSR5eOHD+HwSq+ABVpS26Sk8D
	IAIoNixhKhVxtGLcn5qJ+qPOW7ipDM5hfd+PoJEyUHxrDqkpdXeNCj8RFsXJmgEY
	Me5wYOJrSDEGsZ10zk34QeW1EOFoFbp3FToRp1uXFHTQj/0eHvOFLbHHtepmZySS
	JmbBrZwt2QR73xcqfUv93/pixNmevabWVQcSSH3wor/ISia/ch47ij8x79MzrKt2
	zGWEnH02WFpHLMIqaNR2UsSRBdnJo6niIu+SZrBPZttZUXYDJotaLKU8FQg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h1bf3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 19:19:17 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f533b196e9so7383705ad.1
        for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 11:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448757; x=1798053557; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lipoIEV7UV+ZxRRiLGos2TJiY5GPCRzXwNGgla4HCTI=;
        b=Scm2XUlws8rIZ9plZpfhwzqC1gcpxRliOWbFFoixfiRf+da4Jmmh+D9ZqkSGaxufF9
         Qq7fmHDOuAiTq0GEBGDUarCry0gvY80Rv0tl7dS7mmj07Xe1QdeHrbs2yFu51UkfuzvH
         V0FBWHK9p7RVG840VQBCsKY9wm7vvjpouv1KG3ap856RLaggkIvgN6bCg4dBWq8VQFjB
         z5GuxWEutpBA0qqYriOreerpAsXP1Kr0bZgNKIUoEzcszTfIRTDStMBLZj5NhD1nN6Ja
         YvYvF5mIpdhMJURGqJJjTC9KTa6a2YNSULdglLuW6nwa98Nz/sTGFeXlsFwQ2xVW3bqK
         FzxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448757; x=1798053557;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lipoIEV7UV+ZxRRiLGos2TJiY5GPCRzXwNGgla4HCTI=;
        b=cdCZ0SaWOUQsijRLLmBqJgsd48t1ddM3Ex96mRToUZMH6LUH3vpUeEIeyCldM8NFw3
         p+mAIkjLLnFNgi2G45zlXJsXoMk58tmjOq4VPa+UGxDN7w++U88cQ+RH6DwTD8X1CQrJ
         UjC8G8A5dWH1OESfN9miXn32YAkMjWsx4YzT1p35BYu89lAamAY/4d5vSU+NW/qjJ2fC
         3zVWykOe6j/UVxVUjYwnJyhmWDURt3X5D2oT2HKGR1XvAXaUpQuqHoWCA6sT1UxILgwD
         YZGg/9YzcgXbb7TEDoRMLcR0iz5g12dJXH9dgqaMDJ2TAVvvUsV3j6sOLLK735k60RcA
         15yw==
X-Gm-Message-State: AB4q+uETCplfvmHlH8Qa+nKAuIHo0vtWJdxdvqR64Vg3EZZXWDLIFNWF
	+ZKRMKQ+Hm4KC51g6KDu3Fjm7lfbtmSIHWHF37bjAVvV6GS314gw8LVVFYZGzAxZ97LgaOEgwrC
	bW1uMI4m/wGvKUR7HPkTz9M+9xT4KQf0W+mkmJO6IdhHDjwfYYv5sgKIiKYdlW3ejceGGzvL0
X-Gm-Gg: AZFdTZfUfzHV3/Iu2WOfnPiDMJ7+q368LYwLv15HM9Cj7I5k8URlsPfGEx/aFDlG2pv
	qfV8joWmJrdxV99t6m+OnhfSsuWfmzr9zv/jzur1OsZRdjYBH6USgCDNV6zuedWF7AAV23sAUwo
	64Ivc/WzbU9PQRwJ2ehAp7UPmsDQdz16A2qXSGhUmhkRClbAIbonyCAEW8Iko/2tFIWQ4eZSRW7
	6UWDEWawG1ZW6+XbGeaTHiq+LbA4xuW1fIwNmofFp6bKCguyx8DPH+RWxTGAh7av1QH+DtLb2aO
	lkdUGgDJim+QXaMdvuDLSXrvebcKUf5LvSikkl8PPunG1LIxbR1CwJY4vDn510+3gt6lWxLF8E0
	Op4cEWv1/2ChbN9j0pvmFF1R3LsfEVeVvlKmdMo4rIojCQP5/n7sh8KXIm0RQywFVlq/Rk2fzZZ
	8ej9/rydRaqRDzbBWPCq0yYo3KTyBIbdX1ssbtQ/MetihlkioJs8cej3Cmdmhx5NzOVQYcE4oyT
	BbY
X-Received: by 2002:a17:902:c94f:b0:2ef:da10:bea3 with SMTP id d9443c01a7336-2f51ff5c44fmr38249295ad.11.1797448757279;
        Wed, 16 Dec 2026 11:19:17 -0800 (PST)
X-Received: by 2002:a17:902:c94f:b0:2ef:da10:bea3 with SMTP id d9443c01a7336-2f51ff5c44fmr38249135ad.11.1797448756802;
        Wed, 16 Dec 2026 11:19:16 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cac2sm54593575ad.50.2026.12.16.11.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:19:16 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 1/2] wifi: ath12k: free TX status buffers on DP setup failure
Date: Thu, 17 Dec 2026 00:48:57 +0530
Message-ID: <20261216191858.3801329-2-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
References: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX+7vG7CyNoqyA
 X6ZUA2RmT9NaYzN2N1J/9FmMM2Ntu8Kzcc9qxkxTJxprK+QotpH63EfAGHWzo8Xn50EBIYxFNtD
 CwM8TLSifqU1aLuZswC22oLZDPJkTJPWLGhcilwbAYjtBGD+PO7LrV3uev1qi3wYVQCjnvCaqhQ
 +B9pDWpdreUnN9wL7TRhQD8qF4NflxJrVvmp4ACIrifbsl8BEEaHPLkm0dxS7+aWobB4scUeI4x
 FF99m/a4Z0LsmnrRAyuhueL82g1iXVUTB8IUYaGUtGvOCxqbkiiRkQuNywJ0be30MHw4d0CEfa6
 VFh0ZIl3eR5YNTrAdSjToDkRxxmGjx1HtSxZKOsb7rQjhZdZjQZNTfAhqjAd4qcILqvE+QvrJsQ
 iqPjiPmpvEi0Btd8GPbXGtIVajZvx+sxJcaA70+ELWJWFysBruPX+8G1TjFoJLm33GbYWFUXvLX
 lgDLbT2zUMmQy75SwnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX8OQBjjZQq866
 9j6ryyGYSij5RmCZCQIVNK2PgovlIA7y98ztyyMLeYJ5F7Yvuuo+gLo99cjdpVQkHwXIfKBAnMa
 drE4YSt45hbCyxjvFXSfEmJ6y2nCxHQ=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22e436 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=QaOm6-Dv5XPBVlhtJsMA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: OePxCraVtHxPcNOm1XG918EGjAa1P3RI
X-Proofpoint-GUID: OePxCraVtHxPcNOm1XG918EGjAa1P3RI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_111918_703296_B3858972 
X-CRM114-Status: GOOD (  14.51  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_dp_setup() allocates a TX status buffer for each transmit ring.
If an allocation fails after earlier rings have succeeded, the error
path releases the REO and ring resources but leaves their TX status
buffers allocated. A subsequent RX allocation failure also skips these
buffers. The caller does not run DP teardown when setup returns an
error.

Refactor the TX status buffer freeing loop in ath12k_dp_cleanup() into
ath12k_dp_tx_status_free(). Use the helper in both normal teardown and
setup failure handling to free allocated buffers and clear their pointers
after partial TX status setup or RX allocation failure. Run this cleanup
before releasing the remaining DP resources.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index 12df69c69158..b5990c8a78ed 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -1141,10 +1141,20 @@ static void ath12k_dp_reoq_lut_cleanup(struct ath12k_base *ab)
 	}
 }
 
+static void ath12k_dp_tx_status_free(struct ath12k_dp *dp)
+{
+	struct ath12k_base *ab = dp->ab;
+	int i;
+
+	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
+		kfree(dp->tx_ring[i].tx_status);
+		dp->tx_ring[i].tx_status = NULL;
+	}
+}
+
 static void ath12k_dp_cleanup(struct ath12k_base *ab)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
-	int i;
 
 	ath12k_dp_link_peer_rhash_tbl_destroy(dp);
 
@@ -1161,10 +1171,7 @@ static void ath12k_dp_cleanup(struct ath12k_base *ab)
 
 	ath12k_dp_rx_reo_cmd_list_cleanup(ab);
 
-	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
-		kfree(dp->tx_ring[i].tx_status);
-		dp->tx_ring[i].tx_status = NULL;
-	}
+	ath12k_dp_tx_status_free(dp);
 
 	ath12k_dp_rx_free(ab);
 	/* Deinit any SOC level resource */
@@ -1602,10 +1609,7 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 		dp->tx_ring[i].tx_status = kmalloc(size, GFP_KERNEL);
 		if (!dp->tx_ring[i].tx_status) {
 			ret = -ENOMEM;
-			/* FIXME: The allocated tx status is not freed
-			 * properly here
-			 */
-			goto fail_cmn_reoq_cleanup;
+			goto fail_tx_status_free;
 		}
 	}
 
@@ -1623,7 +1627,8 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 fail_dp_rx_free:
 	ath12k_dp_rx_free(ab);
 
-fail_cmn_reoq_cleanup:
+fail_tx_status_free:
+	ath12k_dp_tx_status_free(dp);
 	ath12k_dp_reoq_lut_addr_reset(dp);
 	ath12k_dp_reoq_lut_cleanup(ab);
 

