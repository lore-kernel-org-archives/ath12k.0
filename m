Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B06606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 06:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QBQI+g1l;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NEBA1ixb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mls4sJj6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H0Sbj0NjoREXUV07oSKcBCsoT7ZrRPQDQ/CzgrDya7c=; b=QBQI+g1lo4+0OCqfXBUuMjL3EB
	krML1/Y4xcqcACLQNj2U0Gqk8j1F4UE6jlWXI+FSlxZZoY8x1hYEgMue2sG2ttDSPBuWgWp9aUO4f
	ZJaVKQq8soeJ+kJki9UYTa3dN1RXJCGvcXV8f7rpVu8N+38y6HOherSCzgoiF6kTUvBFrKFi7NJb2
	2t/r0kf8x0LcXAdFMeM+NDRHS3IsCtQ8erjfp695kSWQ9XKi/Sj/nHeghriRfNGVRAOMZg6eA17uC
	Ocug0c4YwxOIyl8i8orAXCHg/cXV8qnc/F0mW24lJ2p34uvz9Nz1C8lx49Xpae5J/QJX19bUDZVym
	qOxbOdCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRIB-00000001JJ3-46EN;
	Fri, 18 Dec 2026 06:18:11 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRHw-00000001J8M-30XX
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 06:17:59 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bHhP2660800
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:17:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=H0Sbj0NjoREXUV07oSKcBCsoT7ZrRPQDQ/C
	zgrDya7c=; b=NEBA1ixbqa5uLSySrBVdhOo2jhEsAYYzWH7vT6FKir2Q/RlSKdA
	MtRiL61x0/PHpjcNa8nWv1uVgLGkwhHZJCXRZ6Zc34HLaTM7Kt6ghX1kye1Fq1Ai
	L/7WegYSpVAktSGwE/EqrNWDnEaCeNhUODW0Wwiv7BHnQnmo/BLjr2d5ng50E2ZM
	2Xo4EeEuey7BPkaKnnVAnBuMXBiLNgF11W/NbRu2qMozbt6gcXqornsysjgiUvFG
	KFrhfvCHNEOOn+UXgc3NFNIySEmReKFpYp/+PpEJY4lng6Iz+IesCgXYsE4q93lD
	iXoWhOvLdue+gjjLFT2LcrBJh04afWX3ZVw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm312sau-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:17:50 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so1952357a91.0
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 22:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574669; x=1798179469; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H0Sbj0NjoREXUV07oSKcBCsoT7ZrRPQDQ/CzgrDya7c=;
        b=Mls4sJj6bng/fjh5B8+VySoXuMa+dLFCBk2gcUZM9T/u4uwCSs7N2YjhwdJB6oN2Wv
         ttdw0m3BXS5OkU3FixPUJScXpSZXtXY8nWjYws75pwOU76E1jQy6890LGYOnvSxKYgNm
         6Y11l444O2P5KxBRjEsoa/cSMMA7BTdefU60dsjfQVi9Wtqllv1bdqlJ3TVOvFW0Vbjd
         BIm0NEW6Xc3pysPCLpkCcE5hsAUx/rUIdUThYP2VNOYwBoYd5hJ60tymfDW8AyoQR2hq
         k204w7GobAgE3bUvx5uVSHQazQVFBfrhfsHJxEkah5QkE4KGz/P1e3XE/l6ulolFRK1s
         GBLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574669; x=1798179469;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H0Sbj0NjoREXUV07oSKcBCsoT7ZrRPQDQ/CzgrDya7c=;
        b=Ryf19Wfoxi6V4wTTxu1tPY2dVat3YrRJDEEbcU/yXMc6MJbau3BCeszR2KsJQOHwDO
         FaYJAWzcNWP2Ngch1u8bKF0cHjd5th670NK38r/HvwYguJXGWZMfLuBFyuiLdJfUNcRn
         NMbpKwB4otK9ivHDqcgkIJOTt5YcE8KIJOw+7d0oVDfresw5uQvyMWim6BcsLzPiPdXH
         qlDFYrTIKRz6LNqqGQJEeZ4G/CzFM4QdOSNexzgP5RuQaVQUQS7WptGwOh6fxjGYT2Sf
         z3Pju+FgSAIsTqPwcJDNmEXHcScXAtSYWhkZE7fbeBFQHOMG2A/IhJzPVgzXh6wfV4Fm
         HeVA==
X-Gm-Message-State: AB4q+uHeYfpISVnnTXHZSblPcjBo2UQW5Et+EQp7Nw6CKOGpPwskmTP9
	PwXGjHLKiYM11Ls3RxY4nza3vDh+52Py+Y9lVVEt4TheHIq46/9lRe8yQG6fpjqN/nEurH/OPx8
	+YUzbKhq44/hXypV4xtNHqMJPAw7ZJ/A3g+TU2i857QM8CEMt2i5zL81AaHkKy9i2xRTP2/tJ
X-Gm-Gg: AZFdTZdHXhUPvFETyDjBufUM7Cm2EtoXwTIFkpjAcnVEhy8xQX/D5eupvzQEE4qk3tO
	H8ZdJ0G4x0KmB6zEWNcpPKAZk8JRolDNMpJ8sULEyZ11INvGFLjLKgI/25fJFvCPH1rAM+XiPDd
	AW8c1RhvT5oKUTRX0w9D43ATUVNNezvXSL8kvIqFn0ueGCz19J1XxiNZymTbuNuH2WOqDgaVDK3
	eNI+aQ/ichPwllImorZKs1XE2gdPed4K2XlZu5G8bD2wrkS4B96bRRTIOILgZP4VJ1aZMhwhEtK
	xbP7v0So1oBLvCZctlwlTRipHd3gqL3d3FmmGoSWUVsdUb2a9WEG1/32uWASuXWu0+PanmLMB3f
	IUZ/mh5gU16OCIWa6qOd0CjHuthZqT0S588iSYQEV0eMM/Csmw9+DuQkesZr3VapiMFpVOXiAd4
	oFpVcVl2GF0O75owHhIap4Wdxi3FuFGzVpCaPhbv7POowlN6UiUcUZOx5HXj8ecgnX6ruTQr9m0
	1mE/A==
X-Received: by 2002:a17:90b:580d:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3b9701fbfc4mr3125108a91.30.1797574669106;
        Thu, 17 Dec 2026 22:17:49 -0800 (PST)
X-Received: by 2002:a17:90b:580d:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3b9701fbfc4mr3125082a91.30.1797574668313;
        Thu, 17 Dec 2026 22:17:48 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm9988120b3a.5.2026.12.17.22.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:17:47 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next] wifi: ath12k: clear group registration state on CUMAC setup failure
Date: Fri, 18 Dec 2026 11:47:33 +0530
Message-ID: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXykf9DkzC/zNW
 3X7ox342ygtQWMeHj0oxM/PpvznRrtes1eJ0o4n0Y9wY+TQVIGOz6j4+T5DCNV8YBEFEdDpgxLS
 ijGI95lQTrKiECHNvXuyQUGBeRSvAiE=
X-Proofpoint-GUID: 9IhTiHhEzUSEzYJr7Whz5jX-1oh-_9g1
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24d00e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=5eMbuMZNq-drTRX4ZiYA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX+bVGIlMMLcam
 KTXSdzQ6vR3d8PX2NUSxvwxvgNkVk805R8BzX6yvBpvb7NRYeYJ+LIwb5J0IrfVmleOuqPvuI6n
 v5APvmb7ABVp2xgIIuD6SN4XgKB8Vwuv0l3GJOL1/L5pLxExoU0SRlHrpfRpBCrWmMjqm3bf83C
 7YZ/aIS7kzzufBnD8/Sgii4HS/PqS+q+tgbRiTsrtz+8WEtejQZIJXEoFGID07LxgS22veNOqvV
 WmXBCDKtzGV+XIdXqeP2nZlXfc7dAM7yQRb19Tn2Z2bwcYK3+QNU/LcMQIkCgsGoz6ULSCji+st
 zNtFvE78GQzpKu23Ggpzla8nQEeq0Q7qHaDwO+5hF7UPUJkzOm1eWUC2vWC0EVIKZhLsc6rPIz+
 1YjrvqD09ZP8kkD1dErjuq8zJoX632/nZ+tqGXRNdkqao4V1BMH86+1bqn88TTJ/0QQFTGELDe2
 10zpmez775pEAh1x3KA==
X-Proofpoint-ORIG-GUID: 9IhTiHhEzUSEzYJr7Whz5jX-1oh-_9g1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_221757_406420_53E1E93F 
X-CRM114-Status: GOOD (  12.16  )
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

During recovery, ath12k_core_hw_group_start() reuses the registered MAC
hardware. If CUMAC configuration fails, it unregisters and destroys the
MAC hardware but leaves ATH12K_GROUP_FLAG_REGISTERED set. A later group
startup can then incorrectly skip MAC allocation and registration.

Route CUMAC and MAC MLO recovery failures through a shared cleanup label.
The MAC MLO recovery failure path already clears the registration flag;
reuse the same cleanup for it without changing that behavior. Use
test_and_clear_bit() to clear the flag and unregister MAC hardware only
when it was registered, then follow the existing destruction path.
Preserve initial-startup cleanup and the original setup error.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: d38f1af852dc ("wifi: ath12k: Add CUMAC device configuration command support")
Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
Note: This change is rebased on the master pending branch.

 drivers/net/wireless/ath/ath12k/core.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 291c2be0c8a7..26ebbfb3f7ed 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1254,17 +1254,12 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 
 	if (test_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags)) {
 		ret = ath12k_core_send_cumac_config(ag);
-		if (WARN_ON(ret)) {
-			ath12k_mac_unregister(ag);
-			goto err_mac_destroy;
-		}
+		if (WARN_ON(ret))
+			goto err_mac_unregister;
 
 		ret = ath12k_core_mlo_setup(ag);
-		if (WARN_ON(ret)) {
-			clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags);
-			ath12k_mac_unregister(ag);
-			goto err_mac_destroy;
-		}
+		if (WARN_ON(ret))
+			goto err_mac_unregister;
 		goto core_pdev_create;
 	}
 
@@ -1308,6 +1303,10 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 err_mlo_teardown:
 	ath12k_mac_mlo_teardown(ag);
 
+err_mac_unregister:
+	if (test_and_clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags))
+		ath12k_mac_unregister(ag);
+
 err_mac_destroy:
 	ath12k_mac_destroy(ag);
 

base-commit: b23861d78e950564e593b39a42cfded93d87a1b1

