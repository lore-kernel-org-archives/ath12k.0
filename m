Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D27606A31D
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 17:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LsCaKqI9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KyIq87kK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLwgmZvN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tU9URVWJkQIeGufBVxl6R2NUAoNYma3E5KcHF+NqwtA=; b=LsCaKqI9oscsvn
	G9332+7F7dsUbnuY1p++uDmtCkygx/935X2vp7NoHdVjYg2nCnn5oQTjvUGo1svUE95UAe+XYKULr
	0TE+YkXtZW75vDxiugnOUQDcR8t7wWUT318NgjqCh5QBfbb84yMzmMVg7qFRrWrk6Osz9z2g1LJ8P
	wlCIJUgUdeVD9Fg0Iy/tU/uh8xqwlbbM7h3HIyWtHbFyn//d5Mwc15gbes9R8pyaC1puvxwHrSbCu
	HM7Smv8ImY0xRkXykvxhGHISJ0MmGraYFSImGxJWqT0LJXyK+XIH3NLBxNYWXOfma0TFQsKdGES3w
	pjVrr4SJJFDNL40EBhdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Se-00000008K3o-1rY2;
	Mon, 14 Dec 2026 17:03:40 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Sc-00000008K2h-3Bbl
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 17:03:39 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB59o2633195
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 17:03:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=tU9URVWJkQI
	eGufBVxl6R2NUAoNYma3E5KcHF+NqwtA=; b=KyIq87kK9/xANQRjgD/cnNSxF84
	G5eRN8LzDPcbbedKoSnOmbld3Abf/8gKNs5Cm6tA4E6hZimAoYfIZweU485wvmPm
	vpFWMb5djNj14LL894N0RsdMgB2Seq/yp6eRnOF4rWdBLFSrfd8ZwwNqxxAz7oAL
	e5M1KMFJ7K+InYCELDqwrCrFEPIUv4eIj+bUpOQmA9SKjp5C5oMzxToQTq4/QqD3
	VPG1R3tYfX4XB0FelYEZZPHgkA5S2DxQzWzczbnWmE1ZXCeLE4rAsNBrC/NEwuNJ
	BxmBdxSSwzZXCzcE5alwETZN01WNkfTiorZl2vNnfE2Gt6fl2QrmcqL9A3g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9vhv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 17:03:37 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1719271a91.2
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 09:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797267817; x=1797872617; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tU9URVWJkQIeGufBVxl6R2NUAoNYma3E5KcHF+NqwtA=;
        b=FLwgmZvNjfBPB6opBCiJGAER5tJ9qKwnMHrhRZpmNDY31rXo38F6tgadNTYKuvUD1e
         5xLU9yxzwxF1ZQamxIdYgtANqtJLOPKY7evHHP1ySBkhUntH3r61HvNZphf0nfT4syWd
         bB4ukAbOIka2bL2O1ORToGarEDKs1sWGBrZsnVPdhjg8OShD/fhAM5K0zs0lRFAe9KIr
         lLdrKWjr6y7oob4Er/ubJz+uOW4H4RO+kP7RUPwlt7KCUWM+J2RVthmChCHTrDa/pOmQ
         WnVT/KvjUkqTwq1MtHRuhlKrgccpXBoVGh000Ykxn6KACWNvo7OhHwqtXPWBdn1ICIo4
         BKCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267817; x=1797872617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tU9URVWJkQIeGufBVxl6R2NUAoNYma3E5KcHF+NqwtA=;
        b=PVKr7jlAENlsli2qaHKZXqlODEUNaKWP87gZvrKp1oL83gVsYQlGGpP3tu6/L5qudO
         y9OKV6wd5K9MDuAtdbBwT9rt7vxuFvvMSnPCHyHjh7YhH/dvzfnjpFmlGn40C9EQg4uc
         /Hrlk8U1ugTFawoD+aD/iDDYvCqdUrxCzDP6PEQIK5aFxIBzWIXMb0NsKZ6pyElwUVFy
         R6lC/V2uZV0XIVz71selb7ByfW3Fqyr+a2ZQZ71nGE4p3y27oQ6MKOcwAcO6VPdCAFw/
         GkSqKRfKvd9NmYWxsSShOVotWcTikrINmbzwJtE365ERGTLrNF6Eamu44qDUjKiGBCfq
         PLUA==
X-Gm-Message-State: AB4q+uFNlof4dOcn5132Mq01cSrqqtPUCGyG6nXqX7a2vxLwYqlmgN/8
	lP+engCJvPElxfRLhxTc4jSVL+ZQgxHtPsUWyN+4pbKjrTnYXuj+Z12EBfLqP8QqW/8phyGBjZH
	uZDbW0RIljNQM22ygiXzDFD6KQ1f/Oj6sjRkDZEkmrE58pS3L3zS1eGTOemIK/rChWh8N7fOh
X-Gm-Gg: AZFdTZfpDMwA9ldeyKNdSl+0OLL2R+gAyq8gwqYRQ2nywCDo4fJwKPo5URuUpyazfWY
	AZMdvVO2+oYsOxoUAOA/DWu+vtfWuOHy/Emba2epDywVxlOJPNCQRbG1fFCZxL+1JvdFhQggeEN
	91Hu8oWxdRR7j8kA3Th04mn3CDeDq0e8bgk88ma3fQVnDadShdcGXqb7BA64YHKcS834NcFaIg/
	tqQcbcM/KSLFVQe3v6zoQ6mSWS0XeJdUt1DdOLmpY6hyTxYwXcrhyd1Umssd82qv0nSScF7JVDM
	fIaFVdNhDh9/2XBOT3+JE5CgKZhD1O5G5IoL4MkZ8DtpDKyppvMdTt6XObKHwqVzEAj959/LSlD
	FKg59cBNpKfHXbBynkRxG3bkrzpAF75xzEhBzGO80iYHu3JZvsPzh6mUH5ijlv3/NW6ps2CtKuS
	DVl8n2Hx5hQc5vXHBzqvVzXiNTel/QfzjgPkLKolUCTATeeWzlGfs1qaywm/oWOHXjcA==
X-Received: by 2002:a17:90a:c88f:b0:3ab:31e6:12fc with SMTP id 98e67ed59e1d1-3b8e9b8ebecmr5454041a91.0.1797267816697;
        Mon, 14 Dec 2026 09:03:36 -0800 (PST)
X-Received: by 2002:a17:90a:c88f:b0:3ab:31e6:12fc with SMTP id 98e67ed59e1d1-3b8e9b8ebecmr5453968a91.0.1797267815448;
        Mon, 14 Dec 2026 09:03:35 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b55a3c4sm802474a91.1.2026.12.14.09.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:03:35 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 1/4] wifi: ath12k: fail RX setup when no buffers are replenished
Date: Mon, 14 Dec 2026 22:33:05 +0530
Message-ID: <20261214170308.676922-2-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
References: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX443jHr3MX9i3
 tO7SJsay+C5gvXge1UkjbTPrxSnCj+lBJo4xcFSEhes7m/d+FZeMc3KKWv87CkWamxYXtfC/nZo
 Nt/GOrZlgMPfXYzEyKFGk0rBTHRNm8CmAMz7JQvO8a912eL8FMKaroH2EJvyJAk/ktRlCz0Kv4u
 unSLSPhAKESSJUg9dfihSoALUhib2lu76Lz1w5rKAwQwMdeHs+i8CJI+Ywf2V6d+BK2YfTYpywT
 PIi9WD7zj9GTkpD/H47Zlamn4GQwwAxgy6d2hCjOerVa5pv2hmLNLN+gt6C3I7JBqE2UVrzIiDY
 qthHvJXubHzHLLu+mXaAFs2LHYMD+m529WCCbp8Pd1Pz2I2YC44xA2P3fFk+LhvKuPUJUTwvmnb
 I6wsJVMEZGWGqwyDMWAmDIiNOZ1eaMz7pqSfCycsPFs081k7rs9cifubJ511a/bSfqcot+0OBK9
 DNrwBBaO/AugzreAGuw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b202169 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=doLdKHgxkAnkZTrYugAA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 0PVAWDXE2SYj-qLBoFsxZtYQoZYFfUVj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX54bck5FxEIfC
 s3xz/xZv99X5VMQu6Gdq56bg22VJlBhyjeqSLzQ4/2p+UZ0GZjhMsQ8yZIQ8xqm1En1VaiUQdPZ
 YUmpBPkjKdgVEd3/6aaGuYBhBpSoze4=
X-Proofpoint-GUID: 0PVAWDXE2SYj-qLBoFsxZtYQoZYFfUVj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_090338_934907_85F90637 
X-CRM114-Status: GOOD (  12.67  )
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

Initial Rx buffer replenishment can stop before posting any buffers if
SKB allocation or DMA mapping fails. ath12k_dp_rxdma_ring_buf_setup()
ignores the replenished count and returns success, allowing DP
initialization to continue with an empty RX buffer ring.

Check the replenished count and return -ENOMEM when it is zero. The
existing allocation error path frees the Rx rings and propagates the
failure. Keep partial replenishment successful and leave runtime refill
unchanged.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp_rx.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 52838ade1b1d..564087a2bd3c 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -237,11 +237,15 @@ static int ath12k_dp_rxdma_ring_buf_setup(struct ath12k_base *ab,
 					  struct dp_rxdma_ring *rx_ring)
 {
 	LIST_HEAD(list);
+	int num_bufs;
 
 	rx_ring->bufs_max = rx_ring->refill_buf_ring.size /
 			ath12k_hal_srng_get_entrysize(ab, HAL_RXDMA_BUF);
 
-	ath12k_dp_rx_bufs_replenish(ath12k_ab_to_dp(ab), rx_ring, &list, 0);
+	num_bufs = ath12k_dp_rx_bufs_replenish(ath12k_ab_to_dp(ab), rx_ring,
+					       &list, 0);
+	if (!num_bufs)
+		return -ENOMEM;
 
 	return 0;
 }
-- 
2.43.0


