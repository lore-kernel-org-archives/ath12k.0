Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8106606A338
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 07:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jhnq4eeX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yb2FFUa6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aBuyp3vA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6Te0Qf4IisJAdsxwYIhWfgdbjZ3UorfT7YP3nSKG/z0=; b=Jhnq4eeX2uxZyO
	WGE6L/2ATzJSZiNQvBG8U5X5Z+gSjFCxg8o3PnXbCVEuVSVTtaE5+baX8FZft7+p5AyKFzuiWKOHf
	aiNVKRDgiZyH8pY/EDoTCINk27phLsy59AN5UKKuaBOUm0PB+Fvqomm+LQSC98M5SmkkKFNl2dcYX
	gbvOPyY3pLO8tuAkYdYUnHygf7O1r3+thsbmseaIb+HEN3xcFonLEC3JDyqwYJX9924Jb+ao+P/C2
	fpkxf0pmAJkXvqK3b/bUyg/62+Ea2nNflNf9yInMm+ikJKKQhLBE9F77tXGCXv4nHuuwoFArKtpnm
	F2EYGTIry0qQxJiA7mNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRwq-00000001PeB-1Xc3;
	Fri, 18 Dec 2026 07:00:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRvq-00000001PIo-12v3
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 06:59:43 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3ccf22107338
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:59:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6Te0Qf4IisJ
	AdsxwYIhWfgdbjZ3UorfT7YP3nSKG/z0=; b=Yb2FFUa6YTvRIgMirewSuTmEwrI
	HmOb+t46iVmJhUiH51FtEIdlVdJ1tQRqgbNaQ9rAfLQ4ZmbCj7l9/0wz5s2V1LDt
	Fh+cq7WI0DMNLrM8gtLR8Nq7rEU9dO73Un2pwPToStEd775oBKJopzLHjSRwFkIp
	hd+Azuan5kpMfxlsiZuuKPHpz5F6E20lxjskN0WD2Z3dFYZTEdpfgNyd18Pykc9v
	3z3cedrvKt/m2WyfSG6iUgHfrD8qNb++EqQ3htuNK/JY0nSeSm7vwE/tusP3wa6N
	kMJ2K1xnykXTfvnF2nITaGIvT6HVquUGHTRho8BV636FpdZkT6W+3NK52fw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882a57-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:59:09 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1383723dfddso2010078c88.0
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 22:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577148; x=1798181948; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Te0Qf4IisJAdsxwYIhWfgdbjZ3UorfT7YP3nSKG/z0=;
        b=aBuyp3vA83k9j/a4N3WeCC0nhqXvjpZDZbNbOTBtAcdgx/nIrHfmDhXllhA31OBtzf
         iiFuhpaovpMTP80jd55nhymjWxQMsvRzwnkyHc8ojGwO8LpDWAmMIn4KhLVj1zaR8fxw
         JV8JE2AaVTlaul343TjwrIayWDxkaE3ZVrcXuMlVUazy/1US0iLvtRpS86oH2hmDrsFj
         5APIg9+SwczwU91KZx6VJpC5wvcPrcR+DeoL1UJoNEaHe+cA4UhUxO9QRS69bU/l6rHv
         u4vavO3UEyjfdeSSMadcxZUrT29NUGH/m27kHav49D+3POpJRUR9zMU8oWwyNaIuYMFo
         0Ldg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577148; x=1798181948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Te0Qf4IisJAdsxwYIhWfgdbjZ3UorfT7YP3nSKG/z0=;
        b=N18Bo8LvmubYdLEc6y3ARJ/iURY+71vkP/vs0pXMr+KTkQgdj8uTjyLLnaP6VCv7zt
         yqXLkY6goEHVSreYsQBYXUVD/+7JviBkhaUr7NTfbdlXiGe41Y7g/FqJljYIsQEIRAxS
         GC42M6yf20Xicttc1dmxhiBsizkmWzxCsCoqA8G6Q9SQ4vRPxezVa8as9MuRVUiVxjVT
         sTgJ1Ya0ICKWdAiN1vVWwFGVwNWIushtxF/KDz2pzN52Grd3krvKCnfS3PMmpl0zFUX2
         BZPbHijFyriB9RGnRWnLhJack0AmMtyV/RdSHY+ZMzXDOsY+zc0gmXYE0I5PuW7SpfpF
         96nQ==
X-Gm-Message-State: AB4q+uFhgyKgrfnMBvaIwkCtUhOwKWik3hwCDkKKbzrIXRNDJt3Ak4Xg
	A2Y/oEC93+r7i1qoEWA+10NOAGXkNDzre4taYYWocAhfUwMMldfJjGiQVXyja/dME/KK9jxnedA
	YEZlDl5cuYSnBHj6VUMM6lXt1+1myymJQTXqDcgHzW5FeSMT2cNYTNhT/ZTwE7oVv7i4HnRA6
X-Gm-Gg: AZFdTZdxtjut56Z11+sJjYQcTNARs4UVIWRAhr0+nqV/9dSfwTAWfvEchsB8BI9PBGD
	Z6rL+z7MVWtThsTkf7WlWlWALvJjPMN4hK3vgux+M5QFuC7KkxGEm5s/WT9iPD1wbTlXavsbUNd
	KZM0Ywash09YzfhEawKJq6O4iL8ks7SqSz8vfAT6lAe4IC1IB1qm6HlKsaauUZR6DeRvdnlL0/x
	GiB9ZdEZ3Z/mQWMZROZT3VArSsoasmROGYCWG3h+JXLMu6ZL/LSj5PECGcXLw9qfs8MPwJ6BTaC
	ThOug3hUOfo3oTWWQ68kt/a0Set18Y0S5g8+5YefKy201PKKVPQXGkrvc7ZgrVFUDQ4IzVCdZ/O
	hsVWKLxnfXgM7T51s4mWapZh97v70Kep1+PohWyPtw5vHxgchSJZ0zN06RhbAopG2HuzyvOfUXN
	hrbIfRIBJXOOTcSRQbQfVXGTTYgKNZ9lMZlhzYcKCX8pxwA/ZOMRsMbAebpeqe1rGTLfEyD68yp
	WeA8A==
X-Received: by 2002:a05:7023:e58:20b0:1b7:fa12:62b1 with SMTP id a92af1059eb24-1bc09e4636dmr3874548c88.6.1797577148112;
        Thu, 17 Dec 2026 22:59:08 -0800 (PST)
X-Received: by 2002:a05:7023:e58:20b0:1b7:fa12:62b1 with SMTP id a92af1059eb24-1bc09e4636dmr3874522c88.6.1797577147565;
        Thu, 17 Dec 2026 22:59:07 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:59:06 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 9/9] wifi: ath12k: allocate DP hardware-group storage in common code
Date: Fri, 18 Dec 2026 12:28:20 +0530
Message-ID: <20261218065820.2192534-10-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: c6zkWDk3e54wA-I0zTC4aUQGL4thdhf6
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24d9bd cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=W9KJuuIsif3T41Ir3Z4A:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX/XfBlPR9Nyqb
 cPhiv5CHWnSwPFe6vh95NZ9R2QpImIX6WQAjK7DH7iD92CVRik3zdKf+d2CAtkhsSqeuAya4Tgq
 Yu8ay1BBqf/4WpyS+15NqkjHa9Kul+6Il0AlU+negC2/1KZLAFo29rFY4CllO4i23gOudL2+cCq
 5O2vLyNgndOx7nGqAna1SHup84MkD7N8MrjJc6gnughTjYIPLyiuAnyBN2vn/TUAsL5SgZHZ2qz
 2uO8dhe57/Pu+qOtO6rUUDI74wfzayg1hOkz+QMmFRM9lSgFWjHbvaJVZd1vX3PjTeJ49IV9/B9
 AIvd4p9NwL/FJhmp1yE+8t0Tyit5oXKtl6wHHyOx+N3+BGxojJGwXmwI23LT2rFaVCQ24exVmU1
 ax/hPuWc4QTCE5BhrWKHE9J3NvTUxnz/Z3RCEup6x7TViRQ+pcxRzXUYnySOrqQFjNgfljlOe8A
 T5D1kjUZPk51bLhaA5Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfXzraDmptDz4kQ
 Ysr4EBwQFJMsSf1Fsu4hSncmVmveAQ4vrBflriUvujfoSoH9iLzqKivUJ131gU1IqlDihjpX+Kp
 oZTiGEbxO+cD4vONVV/M+Ou+fGiDHSA=
X-Proofpoint-GUID: c6zkWDk3e54wA-I0zTC4aUQGL4thdhf6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225921_753269_1C944842 
X-CRM114-Status: GOOD (  18.87  )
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

Embedding DP group state in the hardware group fixes its size for all
generations. Wi-Fi 8 needs additional private state, which the embedded
structure cannot accommodate.

Let each architecture report its private DP hardware-group storage size
through an optional callback. Allocate the common structure and private
storage together in common code, and free the allocation through its
hardware-group owner. Without the callback, allocate only the common
storage, as required by Wi-Fi 7. Give DP instances a direct pointer to
the shared group state and keep its lifetime tied to the hardware group.

Release referenced resources during architecture teardown before freeing
the group allocation.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c        |  7 +++++
 drivers/net/wireless/ath/ath12k/core.h        |  5 +---
 drivers/net/wireless/ath/ath12k/dp.c          | 28 +++++++++++++++++--
 drivers/net/wireless/ath/ath12k/dp.h          |  7 +++++
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  8 +++---
 5 files changed, 45 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 7546d7de5b1a..c2efe535e44b 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1937,6 +1937,12 @@ static struct ath12k_hw_group *ath12k_core_hw_group_alloc(struct ath12k_base *ab
 	if (!ag)
 		return NULL;
 
+	ag->dp_hw_grp = ath12k_dp_hw_group_alloc(ath12k_ab_to_dp(ab));
+	if (!ag->dp_hw_grp) {
+		kfree(ag);
+		return NULL;
+	}
+
 	ag->id = count;
 	list_add(&ag->list, &ath12k_hw_group_list);
 	mutex_init(&ag->mutex);
@@ -1962,6 +1968,7 @@ static void ath12k_core_hw_group_free(struct ath12k_hw_group *ag)
 
 	ath12k_core_free_wsi_info(ag);
 	list_del(&ag->list);
+	ath12k_dp_hw_group_free(ag->dp_hw_grp);
 	kfree(ag);
 
 	mutex_unlock(&ath12k_hw_group_mutex);
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1..df428954e4d6 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -925,10 +925,7 @@ struct ath12k_hw_link {
  * wiphy, protected with struct ath12k_hw_group::mutex.
  */
 struct ath12k_hw_group {
-	/* Keep dp_hw_grp as the first member to allow efficient
-	 * usage of cache lines for DP fields
-	 */
-	struct ath12k_dp_hw_group dp_hw_grp;
+	struct ath12k_dp_hw_group *dp_hw_grp;
 	struct ath12k_hw_link hw_links[ATH12K_GROUP_MAX_RADIO];
 	struct list_head list;
 	u8 id;
diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index 7d043366877b..9b7bfc8857c0 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -4,6 +4,7 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <linux/overflow.h>
 #include "core.h"
 #include "dp_tx.h"
 #include "hif.h"
@@ -22,6 +23,27 @@ void ath12k_dp_arch_device_deinit(struct ath12k_dp *dp)
 	dp->ops->device_deinit(dp);
 }
 
+size_t ath12k_dp_arch_get_hw_grp_priv_size(struct ath12k_dp *dp)
+{
+	if (!dp->ops->get_hw_grp_priv_size)
+		return 0;
+
+	return dp->ops->get_hw_grp_priv_size();
+}
+
+struct ath12k_dp_hw_group *ath12k_dp_hw_group_alloc(struct ath12k_dp *dp)
+{
+	size_t priv_size = ath12k_dp_arch_get_hw_grp_priv_size(dp);
+
+	return kzalloc(size_add(sizeof(struct ath12k_dp_hw_group), priv_size),
+		       GFP_KERNEL);
+}
+
+void ath12k_dp_hw_group_free(struct ath12k_dp_hw_group *dp_hw_grp)
+{
+	kfree(dp_hw_grp);
+}
+
 int ath12k_dp_arch_rx_htt_setup(struct ath12k_dp *dp)
 {
 	return dp->ops->rx_htt_setup(dp);
@@ -1510,13 +1532,14 @@ int ath12k_dp_cmn_device_init(struct ath12k_dp *dp)
 void ath12k_dp_cmn_hw_group_unassign(struct ath12k_dp *dp,
 				     struct ath12k_hw_group *ag)
 {
-	struct ath12k_dp_hw_group *dp_hw_grp = &ag->dp_hw_grp;
+	struct ath12k_dp_hw_group *dp_hw_grp = ag->dp_hw_grp;
 
 	lockdep_assert_held(&ag->mutex);
 
 	dp_hw_grp->dp[dp->device_id] = NULL;
 
 	dp->ag = NULL;
+	dp->dp_hw_grp = NULL;
 	dp->device_id = ATH12K_INVALID_DEVICE_ID;
 }
 
@@ -1524,11 +1547,12 @@ void ath12k_dp_cmn_hw_group_assign(struct ath12k_dp *dp,
 				   struct ath12k_hw_group *ag)
 {
 	struct ath12k_base *ab = dp->ab;
-	struct ath12k_dp_hw_group *dp_hw_grp = &ag->dp_hw_grp;
+	struct ath12k_dp_hw_group *dp_hw_grp = ag->dp_hw_grp;
 
 	dp->ag = ag;
 	dp->device_id = ab->device_id;
 	dp_hw_grp->dp[dp->device_id] = dp;
+	dp->dp_hw_grp = dp_hw_grp;
 }
 
 void ath12k_dp_reoq_lut_addr_reset(struct ath12k_dp *dp)
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index 54a426010292..9066e8f63d9e 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -434,6 +434,7 @@ struct ath12k_dp_arch_ops {
 			     struct ath12k_wmi_peer_assoc_holq_arg *holq_args);
 	int (*device_init)(struct ath12k_dp *dp);
 	void (*device_deinit)(struct ath12k_dp *dp);
+	size_t (*get_hw_grp_priv_size)(void);
 	int (*rx_htt_setup)(struct ath12k_dp *dp);
 	int (*mlo_init)(struct ath12k_dp *dp);
 };
@@ -475,6 +476,7 @@ struct ath12k_device_dp_stats {
 
 struct ath12k_dp {
 	struct ath12k_base *ab;
+	struct ath12k_dp_hw_group *dp_hw_grp;
 	u32 mon_dest_ring_stuck_cnt;
 	u8 num_bank_profiles;
 	/* protects the access and update of bank_profiles */
@@ -676,6 +678,11 @@ int ath12k_dp_arch_rx_tid_delete_handler(struct ath12k_dp *dp,
 int ath12k_dp_arch_device_init(struct ath12k_dp *dp);
 void ath12k_dp_arch_device_deinit(struct ath12k_dp *dp);
 
+size_t ath12k_dp_arch_get_hw_grp_priv_size(struct ath12k_dp *dp);
+
+struct ath12k_dp_hw_group *ath12k_dp_hw_group_alloc(struct ath12k_dp *dp);
+void ath12k_dp_hw_group_free(struct ath12k_dp_hw_group *dp_hw_grp);
+
 int ath12k_dp_arch_rx_htt_setup(struct ath12k_dp *dp);
 
 int ath12k_dp_arch_mlo_init(struct ath12k_dp *dp);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 1735273cc3da..82fd868245a6 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -618,7 +618,7 @@ ath12k_wifi7_dp_rx_process_received_packets(struct ath12k_dp *dp,
 					    int ring_id)
 {
 	struct ath12k_hw_group *ag = dp->ag;
-	struct ath12k_dp_hw_group *dp_hw_grp = &ag->dp_hw_grp;
+	struct ath12k_dp_hw_group *dp_hw_grp = dp->dp_hw_grp;
 	struct ieee80211_rx_status rx_status = {};
 	struct ath12k_skb_rxcb *rxcb;
 	struct sk_buff *msdu;
@@ -687,7 +687,7 @@ int ath12k_wifi7_dp_rx_process(struct ath12k_dp *dp, int ring_id,
 	struct ath12k_hw_group *ag = dp->ag;
 	struct ath12k_base *ab = dp->ab;
 	struct ath12k_hal *hal = dp->hal;
-	struct ath12k_dp_hw_group *dp_hw_grp = &ag->dp_hw_grp;
+	struct ath12k_dp_hw_group *dp_hw_grp = dp->dp_hw_grp;
 	struct list_head rx_desc_used_list[ATH12K_MAX_DEVICES];
 	int num_buffs_reaped[ATH12K_MAX_DEVICES] = {};
 	struct ath12k_rx_desc_info *desc_info;
@@ -1457,7 +1457,7 @@ int ath12k_wifi7_dp_rx_process_err(struct ath12k_dp *dp, struct napi_struct *nap
 	struct ath12k_base *ab = dp->ab;
 	struct ath12k_hal *hal = dp->hal;
 	struct ath12k_hw_group *ag = dp->ag;
-	struct ath12k_dp_hw_group *dp_hw_grp = &ag->dp_hw_grp;
+	struct ath12k_dp_hw_group *dp_hw_grp = dp->dp_hw_grp;
 	struct ath12k_dp *partner_dp;
 	struct list_head rx_desc_used_list[ATH12K_MAX_DEVICES];
 	u32 msdu_cookies[HAL_NUM_RX_MSDUS_PER_LINK_DESC];
@@ -2029,7 +2029,7 @@ int ath12k_wifi7_dp_rx_process_wbm_err(struct ath12k_dp *dp,
 	struct ath12k *ar;
 	struct ath12k_pdev_dp *dp_pdev;
 	struct ath12k_hw_group *ag = dp->ag;
-	struct ath12k_dp_hw_group *dp_hw_grp = &ag->dp_hw_grp;
+	struct ath12k_dp_hw_group *dp_hw_grp = dp->dp_hw_grp;
 	struct ath12k_dp *partner_dp;
 	struct dp_rxdma_ring *rx_ring;
 	struct hal_rx_wbm_rel_info err_info;

