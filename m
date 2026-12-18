Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77817606A334
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 07:00:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ORhgB2DU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOkNHIqJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HmbLYUNN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AUT85du380ijDdykEDqZbiIU0g6+BLNBBRclQbYdb+A=; b=ORhgB2DULWPSj1
	KyOPgAUbskol2kgjSoTAcUoyxbSb8kQkFpjoJ3T2Rn53C05p/Tnvb7u7GWDO+o+/SKHETjDplQzFi
	qN5wGaAOffWUb4AhJifdLfW6qaZk8ktvrnVlHdkrQpPTWmmkKfE3keRKkbRhzwGO1AboIoGbdfwPw
	5Ie5ZNtIsDtooVV1jVX8Q8UaNtq1it4L5HEsdIpz/DWj2KjFVfweVVPgYr2VVal7C/VBnVvj+uFuL
	vbgoDNsi/4+fMLHXLew4suYx+rnOSLJThubKYb4liJ8CH4TveMXjoBiRcTUHzCRw6Z8ZwoQT7rcTa
	sGIjo77M02WsvnrcUrfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRwq-00000001Pdt-0RZa;
	Fri, 18 Dec 2026 07:00:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRvl-00000001PIl-3Wrd
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 06:59:42 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bM4W1483488
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:59:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=AUT85du380i
	jDdykEDqZbiIU0g6+BLNBBRclQbYdb+A=; b=SOkNHIqJhI92sHZWgJ7QRcxTW63
	ikxGkcF+m/ezsjI18OY2eMh2E50TO15+FjSTmbmp7P3p9UdezD7nhja65mqBRFdq
	COGLXyrDZKYpPau8fE6RF6GJeAn1cBDHmuseCyyfbfQg2mmlpOv9qjmUWBmzLoJH
	lzC3Ss4wvg9TMN/Qxc9l47kQNLK2BzCjR6d6jMRnUPYJFuSCmhBbetItnS0mMcaP
	CcvLlkNSCZlWR/r25x1fSJgvx7yI3Rc7dPFVOxr6BAwfOibs5tuZvfgVVYtrmgDp
	sEXWYHqhiPXVOOOiApLNmaVUSyl5H1n3t45f+/BcIudhaTp3O2KCIcY+vFw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aabmw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:59:04 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso2009981c88.0
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 22:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577144; x=1798181944; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AUT85du380ijDdykEDqZbiIU0g6+BLNBBRclQbYdb+A=;
        b=HmbLYUNNJ/Id+JePODu4Hu4wb/Xfr+1bza+wNwymH0ErJbeYhOIAUxlXdLfHQFp64g
         sur2N6bi6SBVM9oGgzLL19K0rLRKgBqMFj28HP2LM8QN1ALTeK5QdV6Ovt7pu6xNtVPy
         uXi7wJrF1XQSHBR5tAX4nzuTWaetUIOMi0Dsqa1bZYRW0m2E50oQEnAbz6kmJ57RVCwO
         satCRTbBRThc2St+CZYhypnUhdIqeofMwzug+wEHrQtP137UvRae6Dwp/4q7RryG32hU
         yVXDtgiR8UE6Px+a9QOO9ZtutwQa4OQm4c5GBmFMztcL/bIfqLLaTN0HW+ZkgEs9gmaB
         q4/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577144; x=1798181944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AUT85du380ijDdykEDqZbiIU0g6+BLNBBRclQbYdb+A=;
        b=QuWKoyjFupMmCiOfmxZNtwIsQcbgL8B8+6p3h1pah4izpDDWsurv6Lt0nU7pdGKtwZ
         hvV5vLldmOhIQbFoYpic4jQo4t4sGTwXihvoT8u4g4mKOl5p1gCUIvecVqo0HUpOVJ3N
         dcmZq2tgwQ4WiOgNrPUjHxgcbaIP96vI0sUduOr9sLmTO8V2a1kS0j4wp3uvHYe3WQrr
         nOrFghgO7gMi2OJ+Ic02oosiIeIKF/YdCCbrx22qQPLL/W5BbP7Pql8KVteXqbp2cZTp
         4ICpZVGk41tXOWn/9ANs8F4kpFUkF0n29D50ttASGFEssdMmmdGGKBVIOknY2IScYFya
         Frkg==
X-Gm-Message-State: AB4q+uHznThWnVtSGI+rJSC75VLWL7vXCIL9lF5gA/AHBwj7XSiCKuZ7
	rfaKM0yW3fpT6WN5qc37lpXd/MwClz+PPHKgrOTK03Ngg5em/uNQD/LZ8L6oC654ZgZbyhxkqCC
	8psFNNXzz318A2QREPqXscr4dZyv/PJ6qBBD3DXac37logibCzaPfAkJN+dR21z6ogjO6ffdg
X-Gm-Gg: AZFdTZfPjvrFy9n79b3TYMSTjAV60yZ1HqVKFTsMzkH1RJ0s/HCDmHPFJXkufW1YGre
	X/eWyedKFJhFM5VKANNkh3Ch9Tyqs7scqhPDq9lvt4mjWzzaoSQ9vSqVtbwxboqkvJiY8UEgwJn
	CyAp8NuJQ9KcLIJitEwnaurEjcBm29h7fiiddqS/FNvY9IUmDizxMDrX/I0FYwkbxXa9ujr9f7M
	8t9OCMGcloMzpdXnbO4PDJAe9BJ4EJfIw2CVzS7FlE80hupOb3EK/QV+yrXz8kZj31+qJYepXRU
	Zf2zpXoqHFn7U+WpxTDyOhgcfWmq/ptOceyF6/Ptm5HqNQhzTBvF1ColQZ+SOckrdy4AiO7ceKG
	O7iKJSMNDOvSoplMvnyEpeUi3jQl7ND2o55oNqlv4E4NI1oeESrjtGf2qv2aNGgv3kp10m0pMCG
	pUubfsWuWZEwNL5c1EBZwixsN5+lKycO68/0rEYafCSPJalNPMBEfP2KmEdrPYzFIkzMpM3P6KU
	RWfUw==
X-Received: by 2002:a05:7023:d20f:20b0:1b7:8073:c15e with SMTP id a92af1059eb24-1bc0a8e448dmr4193201c88.17.1797577143337;
        Thu, 17 Dec 2026 22:59:03 -0800 (PST)
X-Received: by 2002:a05:7023:d20f:20b0:1b7:8073:c15e with SMTP id a92af1059eb24-1bc0a8e448dmr4193185c88.17.1797577142629;
        Thu, 17 Dec 2026 22:59:02 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.59.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:59:02 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 7/9] wifi: ath12k: abstract pdev lifecycle behind arch ops
Date: Fri, 18 Dec 2026 12:28:18 +0530
Message-ID: <20261218065820.2192534-8-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24d9b8 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=K4UjSxdSS9xBj5_KRcIA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX62k4C1dW7t+/
 E4+sB3v0S2tJDaxCT9UR0mu3WLbXZi21SkLa1svWim12l+5s31C9E5TbikFzRueW4hdN+kxGOFT
 iIESUxvgsGad6SA88X5sqFYLd/3Y/ow=
X-Proofpoint-GUID: lopszPV2xivWtNAY4f6BrSXNDRrBeyPa
X-Proofpoint-ORIG-GUID: lopszPV2xivWtNAY4f6BrSXNDRrBeyPa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX56zwrAk6TXMS
 ylXesvEzUtvWRq1ZnoNaXTK9bOKYD2b//x7je2ekd5pSsJywAyED9IYEzkYda8J/7dEWPANZ+/y
 C8hWfgu0ltXESU4gNYDUCzK3YLNL7RioOUMXcyi9vuh42zvL5AQdkDf3ZdLXwOduf+jb7aOgGLj
 YU8oT6bhOFJsg/TnBAC5hBs6nLKPhKo67u/n+q96fLSDuCuB75DEx7ZTRSvtjtdOtAJ1uON6+vj
 cGRXSntfGnDjA++ofYN3pYl23dK2US/VJNaPim5QLFGjGh7Fi4GV1Wph6JOIgeSTaz/UIwQkbdw
 rJawptVYS27fQDGyS7t5WuXBq39SqaEMehPK+eQHni4/WcefDbj6BgObCfiwtw9s1A466vSvDJC
 O+0DsFqApm25jXAFe0VYoq2052EJ2xlBaeEID1kTEAobtX1NqsWTYLxeyg/DQ0fQQuqoiBp1vr8
 v4QEgcc6KxDx+8Ld9sw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225915_308365_512A8721 
X-CRM114-Status: GOOD (  21.10  )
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

Common pdev and MLO setup directly call Wi-Fi 7 RX HTT configuration
and partner cookie-conversion helpers. These hardware-specific calls
prevent other generations from providing their own setup.

Route RX HTT configuration and DP MLO initialization through architecture
operations. Move RX HTT setup into the Wi-Fi 7 implementation while
preserving the existing pdev allocation and cleanup.
Pass the DP context to the RX HTT operation and derive the base pointer
inside the Wi-Fi 7 implementation for the existing HTT helpers.

Keep partner RX cookie-conversion setup in the Wi-Fi 7 MLO operation.
Expose the shared CMEM programming helper for both device cookie
initialization and Wi-Fi 7 partner mappings, and remove the exported
partner setup helper from common code. Move the descriptor type enum
to the common header with the shared helper declaration.

Remove the stale TODO requesting HTT setup verification for QCN9274.
The RX HTT setup has been verified with working RX traffic on QCN9274.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c        |  3 +-
 drivers/net/wireless/ath/ath12k/dp.c          | 41 ++++-------
 drivers/net/wireless/ath/ath12k/dp.h          | 14 +++-
 drivers/net/wireless/ath/ath12k/dp_htt.c      |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c       | 72 -------------------
 drivers/net/wireless/ath/ath12k/dp_rx.h       |  1 -
 drivers/net/wireless/ath/ath12k/wifi7/dp.c    | 21 ++++++
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 71 ++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h |  1 +
 9 files changed, 123 insertions(+), 102 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 7196d0fae308..3199f4be22f2 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -23,6 +23,7 @@
 #include "wow.h"
 #include "dp_cmn.h"
 #include "peer.h"
+#include "dp.h"
 #include "qmi.h"
 
 unsigned int ath12k_debug_mask;
@@ -1158,7 +1159,7 @@ static int ath12k_core_mlo_setup(struct ath12k_hw_group *ag)
 		return ret;
 
 	for (i = 0; i < ag->num_devices; i++) {
-		ret = ath12k_dp_partner_cc_init(ag->ab[i]);
+		ret = ath12k_dp_arch_mlo_init(ath12k_ab_to_dp(ag->ab[i]));
 		if (ret)
 			goto err_mlo_teardown;
 	}
diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index c2b15e682e9a..7d043366877b 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -12,11 +12,6 @@
 #include "peer.h"
 #include "dp_cmn.h"
 
-enum ath12k_dp_desc_type {
-	ATH12K_DP_TX_DESC,
-	ATH12K_DP_RX_DESC,
-};
-
 int ath12k_dp_arch_device_init(struct ath12k_dp *dp)
 {
 	return dp->ops->device_init(dp);
@@ -27,6 +22,16 @@ void ath12k_dp_arch_device_deinit(struct ath12k_dp *dp)
 	dp->ops->device_deinit(dp);
 }
 
+int ath12k_dp_arch_rx_htt_setup(struct ath12k_dp *dp)
+{
+	return dp->ops->rx_htt_setup(dp);
+}
+
+int ath12k_dp_arch_mlo_init(struct ath12k_dp *dp)
+{
+	return dp->ops->mlo_init(dp);
+}
+
 void ath12k_dp_peer_cleanup(struct ath12k *ar, int vdev_id, const u8 *addr)
 {
 	struct ath12k_base *ab = ar->ab;
@@ -844,7 +849,7 @@ int ath12k_dp_pdev_alloc(struct ath12k_base *ab)
 	int ret;
 	int i;
 
-	ret = ath12k_dp_rx_htt_setup(ab);
+	ret = ath12k_dp_arch_rx_htt_setup(dp);
 	if (ret)
 		goto out;
 
@@ -1279,9 +1284,8 @@ static int ath12k_dp_cc_desc_init(struct ath12k_base *ab)
 	return 0;
 }
 
-static int ath12k_dp_cmem_init(struct ath12k_base *ab,
-			       struct ath12k_dp *dp,
-			       enum ath12k_dp_desc_type type)
+int ath12k_dp_cmem_init(struct ath12k_base *ab, struct ath12k_dp *dp,
+			enum ath12k_dp_desc_type type)
 {
 	const struct ath12k_dp_profile_params *dp_params = &ab->profile_param->dp_params;
 	u32 cmem_base, val, addr;
@@ -1320,24 +1324,7 @@ static int ath12k_dp_cmem_init(struct ath12k_base *ab,
 
 	return 0;
 }
-
-int ath12k_dp_partner_cc_init(struct ath12k_base *ab)
-{
-	struct ath12k_hw_group *ag = ab->ag;
-	int i, ret;
-
-	for (i = 0; i < ag->num_devices; i++) {
-		if (ag->ab[i] == ab)
-			continue;
-
-		ret = ath12k_dp_cmem_init(ab, ath12k_ab_to_dp(ag->ab[i]),
-					  ATH12K_DP_RX_DESC);
-		if (ret)
-			return ret;
-	}
-
-	return 0;
-}
+EXPORT_SYMBOL(ath12k_dp_cmem_init);
 
 static u32 ath12k_dp_get_num_spt_pages(struct ath12k_base *ab)
 {
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index 884f01af844a..54a426010292 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -26,6 +26,11 @@ struct ath12k_dp_rx_tid;
 struct ath12k_dp_rx_tid_rxq;
 struct ath12k_dp_vif;
 
+enum ath12k_dp_desc_type {
+	ATH12K_DP_TX_DESC,
+	ATH12K_DP_RX_DESC,
+};
+
 struct ath12k_dp_profile_params {
 	u32 tx_comp_ring_size;
 	u32 rxdma_monitor_buf_ring_size;
@@ -429,6 +434,8 @@ struct ath12k_dp_arch_ops {
 			     struct ath12k_wmi_peer_assoc_holq_arg *holq_args);
 	int (*device_init)(struct ath12k_dp *dp);
 	void (*device_deinit)(struct ath12k_dp *dp);
+	int (*rx_htt_setup)(struct ath12k_dp *dp);
+	int (*mlo_init)(struct ath12k_dp *dp);
 };
 
 struct ath12k_device_dp_tx_err_stats {
@@ -669,6 +676,10 @@ int ath12k_dp_arch_rx_tid_delete_handler(struct ath12k_dp *dp,
 int ath12k_dp_arch_device_init(struct ath12k_dp *dp);
 void ath12k_dp_arch_device_deinit(struct ath12k_dp *dp);
 
+int ath12k_dp_arch_rx_htt_setup(struct ath12k_dp *dp);
+
+int ath12k_dp_arch_mlo_init(struct ath12k_dp *dp);
+
 static inline void ath12k_dp_get_mac_addr(u32 addr_l32, u16 addr_h16, u8 *addr)
 {
 	memcpy(addr, &addr_l32, 4);
@@ -834,7 +845,6 @@ ath12k_dp_rxdma_buf_ring_size(const struct ath12k_dp_profile_params *p)
 
 u8 ath12k_dp_drv_link_id_to_device_id(struct ath12k_hw_group *ag, u8 drv_link_id);
 void ath12k_dp_vdev_tx_attach(struct ath12k *ar, struct ath12k_link_vif *arvif);
-int ath12k_dp_partner_cc_init(struct ath12k_base *ab);
 int ath12k_dp_pdev_alloc(struct ath12k_base *ab);
 void ath12k_dp_pdev_pre_alloc(struct ath12k *ar);
 void ath12k_dp_pdev_free(struct ath12k_base *ab);
@@ -861,6 +871,8 @@ int ath12k_dp_srng_common_setup(struct ath12k_base *ab);
 void ath12k_dp_reoq_lut_cleanup(struct ath12k_base *ab);
 void ath12k_dp_cc_cleanup(struct ath12k_base *ab);
 int ath12k_dp_cc_init(struct ath12k_base *ab);
+int ath12k_dp_cmem_init(struct ath12k_base *ab, struct ath12k_dp *dp,
+			enum ath12k_dp_desc_type type);
 int ath12k_dp_reoq_lut_setup(struct ath12k_base *ab);
 int ath12k_wbm_idle_ring_setup(struct ath12k_base *ab, u32 *n_link_desc);
 void ath12k_wbm_idle_ring_cleanup(struct ath12k_base *ab);
diff --git a/drivers/net/wireless/ath/ath12k/dp_htt.c b/drivers/net/wireless/ath/ath12k/dp_htt.c
index 25c1f915defd..e320b5b7a38c 100644
--- a/drivers/net/wireless/ath/ath12k/dp_htt.c
+++ b/drivers/net/wireless/ath/ath12k/dp_htt.c
@@ -909,6 +909,7 @@ int ath12k_dp_tx_htt_srng_setup(struct ath12k_base *ab, u32 ring_id,
 
 	return ret;
 }
+EXPORT_SYMBOL(ath12k_dp_tx_htt_srng_setup);
 
 int ath12k_dp_tx_htt_h2t_ver_req_msg(struct ath12k_base *ab)
 {
diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index f9554daa3e4b..f7e4385430cb 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -1613,78 +1613,6 @@ void ath12k_dp_rx_pdev_free(struct ath12k_base *ab, int mac_id)
 	ath12k_dp_rx_pdev_srng_free(ar);
 }
 
-int ath12k_dp_rx_htt_setup(struct ath12k_base *ab)
-{
-	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
-	u32 ring_id;
-	int i, ret;
-
-	/* TODO: Need to verify the HTT setup for QCN9224 */
-	ring_id = dp->rx_refill_buf_ring.refill_buf_ring.ring_id;
-	ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id, 0, HAL_RXDMA_BUF);
-	if (ret) {
-		ath12k_warn(ab, "failed to configure rx_refill_buf_ring %d\n",
-			    ret);
-		return ret;
-	}
-
-	if (ab->hw_params->rx_mac_buf_ring) {
-		for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
-			ring_id = dp->rx_mac_buf_ring[i].ring_id;
-			ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id,
-							  i, HAL_RXDMA_BUF);
-			if (ret) {
-				ath12k_warn(ab, "failed to configure rx_mac_buf_ring%d %d\n",
-					    i, ret);
-				return ret;
-			}
-		}
-	}
-
-	for (i = 0; i < ab->hw_params->num_rxdma_dst_ring; i++) {
-		ring_id = dp->rxdma_err_dst_ring[i].ring_id;
-		ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id,
-						  i, HAL_RXDMA_DST);
-		if (ret) {
-			ath12k_warn(ab, "failed to configure rxdma_err_dest_ring%d %d\n",
-				    i, ret);
-			return ret;
-		}
-	}
-
-	if (ab->hw_params->rxdma1_enable) {
-		ring_id = dp->rxdma_mon_buf_ring.refill_buf_ring.ring_id;
-		ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id,
-						  0, HAL_RXDMA_MONITOR_BUF);
-		if (ret) {
-			ath12k_warn(ab, "failed to configure rxdma_mon_buf_ring %d\n",
-				    ret);
-			return ret;
-		}
-	} else {
-		for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
-			ring_id =
-				dp->rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
-			ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id, i,
-							  HAL_RXDMA_MONITOR_STATUS);
-			if (ret) {
-				ath12k_warn(ab,
-					    "failed to configure mon_status_refill_ring%d %d\n",
-					    i, ret);
-				return ret;
-			}
-		}
-	}
-
-	ret = ab->hw_params->hw_ops->rxdma_ring_sel_config(ab);
-	if (ret) {
-		ath12k_warn(ab, "failed to setup rxdma ring selection config\n");
-		return ret;
-	}
-
-	return 0;
-}
-
 int ath12k_dp_mon_rx_alloc(struct ath12k_base *ab)
 {
 	const struct ath12k_dp_profile_params *dp_params = &ab->profile_param->dp_params;
diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.h b/drivers/net/wireless/ath/ath12k/dp_rx.h
index 011d61b8d447..94b6a6b8ff63 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.h
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.h
@@ -234,7 +234,6 @@ int ath12k_dp_rxdma_ring_buf_setup(struct ath12k_base *ab,
 				   struct dp_rxdma_ring *rx_ring);
 int ath12k_dp_rx_pdev_reo_setup(struct ath12k_base *ab);
 void ath12k_dp_rx_pdev_reo_cleanup(struct ath12k_base *ab);
-int ath12k_dp_rx_htt_setup(struct ath12k_base *ab);
 int ath12k_dp_mon_rx_alloc(struct ath12k_base *ab);
 void ath12k_dp_mon_rx_free(struct ath12k_base *ab);
 int ath12k_dp_rx_pdev_alloc(struct ath12k_base *ab, int pdev_idx);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp.c b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
index 6cc98fe96959..391393c31b59 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
@@ -427,6 +427,25 @@ static int ath12k_wifi7_dp_device_init(struct ath12k_dp *dp)
 	return ret;
 }
 
+static int ath12k_wifi7_dp_mlo_init(struct ath12k_dp *dp)
+{
+	struct ath12k_hw_group *ag = dp->ab->ag;
+	struct ath12k_base *ab = dp->ab;
+	int i, ret;
+
+	for (i = 0; i < ag->num_devices; i++) {
+		if (ag->ab[i] == ab)
+			continue;
+
+		ret = ath12k_dp_cmem_init(ab, ath12k_ab_to_dp(ag->ab[i]),
+					  ATH12K_DP_RX_DESC);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static const struct ath12k_dp_arch_ops ath12k_wifi7_dp_arch_ops = {
 	.service_srng = ath12k_wifi7_dp_service_srng,
 	.tx_get_vdev_bank_config = ath12k_wifi7_dp_tx_get_vdev_bank_config,
@@ -445,6 +464,8 @@ static const struct ath12k_dp_arch_ops ath12k_wifi7_dp_arch_ops = {
 	.peer_delete = ath12k_wifi7_dp_peer_delete,
 	.device_init = ath12k_wifi7_dp_device_init,
 	.device_deinit = ath12k_wifi7_dp_device_deinit,
+	.rx_htt_setup = ath12k_wifi7_dp_rx_htt_setup,
+	.mlo_init = ath12k_wifi7_dp_mlo_init,
 };
 
 struct ath12k_dp *ath12k_wifi7_dp_device_alloc(struct ath12k_base *ab)
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index c7ef797b4ff2..1735273cc3da 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -1646,6 +1646,77 @@ ath12k_wifi7_dp_rx_null_q_desc_sg_drop(struct ath12k_dp *dp, int msdu_len,
 	}
 }
 
+int ath12k_wifi7_dp_rx_htt_setup(struct ath12k_dp *dp)
+{
+	struct ath12k_base *ab = dp->ab;
+	u32 ring_id;
+	int i, ret;
+
+	ring_id = dp->rx_refill_buf_ring.refill_buf_ring.ring_id;
+	ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id, 0, HAL_RXDMA_BUF);
+	if (ret) {
+		ath12k_warn(ab, "failed to configure rx_refill_buf_ring %d\n",
+			    ret);
+		return ret;
+	}
+
+	if (ab->hw_params->rx_mac_buf_ring) {
+		for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
+			ring_id = dp->rx_mac_buf_ring[i].ring_id;
+			ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id,
+							  i, HAL_RXDMA_BUF);
+			if (ret) {
+				ath12k_warn(ab, "failed to configure rx_mac_buf_ring%d %d\n",
+					    i, ret);
+				return ret;
+			}
+		}
+	}
+
+	for (i = 0; i < ab->hw_params->num_rxdma_dst_ring; i++) {
+		ring_id = dp->rxdma_err_dst_ring[i].ring_id;
+		ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id,
+						  i, HAL_RXDMA_DST);
+		if (ret) {
+			ath12k_warn(ab, "failed to configure rxdma_err_dest_ring%d %d\n",
+				    i, ret);
+			return ret;
+		}
+	}
+
+	if (ab->hw_params->rxdma1_enable) {
+		ring_id = dp->rxdma_mon_buf_ring.refill_buf_ring.ring_id;
+		ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id,
+						  0, HAL_RXDMA_MONITOR_BUF);
+		if (ret) {
+			ath12k_warn(ab, "failed to configure rxdma_mon_buf_ring %d\n",
+				    ret);
+			return ret;
+		}
+	} else {
+		for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
+			ring_id =
+				dp->rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
+			ret = ath12k_dp_tx_htt_srng_setup(ab, ring_id, i,
+							  HAL_RXDMA_MONITOR_STATUS);
+			if (ret) {
+				ath12k_warn(ab,
+					    "failed to configure mon_status_refill_ring%d %d\n",
+					    i, ret);
+				return ret;
+			}
+		}
+	}
+
+	ret = ab->hw_params->hw_ops->rxdma_ring_sel_config(ab);
+	if (ret) {
+		ath12k_warn(ab, "failed to setup rxdma ring selection config\n");
+		return ret;
+	}
+
+	return 0;
+}
+
 static int ath12k_wifi7_dp_rx_h_null_q_desc(struct ath12k_pdev_dp *dp_pdev,
 					    struct sk_buff *msdu,
 					    struct hal_rx_desc_data *rx_info,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h
index 3da80da19ced..916e3d0e0a1d 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h
@@ -59,4 +59,5 @@ ath12k_wifi7_dp_rxdesc_mpdu_valid(struct ath12k_base *ab,
 				  struct hal_rx_desc *rx_desc);
 int ath12k_wifi7_dp_rx_tid_delete_handler(struct ath12k_base *ab,
 					  struct ath12k_dp_rx_tid_rxq *rx_tid);
+int ath12k_wifi7_dp_rx_htt_setup(struct ath12k_dp *dp);
 #endif

