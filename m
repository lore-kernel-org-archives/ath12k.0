Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C82C606A6AA
	for <ath12k@archiver.kernel.org>; Fri, 25 Dec 2026 04:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pIPBuCx7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aHLQTqNS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BVJS8Kbe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rOn5RcDoPjzmdtsrfNrREgQF+hv0Mo6hCjZwcV2kjKE=; b=pIPBuCx7z/xIxS
	ZDMS11PvONSLTX0xlcvkRbehVRmtAR27O+JWhFBSIW+luNafxNSMQ+SUfq9Qsw68UhDYTm+6xVnzb
	/MzLmuYefixnl5WhLpJpb8aJOD17mG88esQM2kP6mJwezeFnXjIMjFHIQ8W3WqTU1vHum9JbnHH1n
	jtg/FCdRQrYqf1Bw9dj8lBcqy8swgS4kAJzFMGC7T6EgFrbAnSwUEcl0BN8Mn8sNmEGRc+74+lkPA
	5nm7/LCcCfeR1c2wTlAF1YCpBeiORtVC9/vd9jh4PRQG38sr6hxCGg6ZjCcEWiAtksIj9OWYNAuPu
	Z5E3kn/4wlOQpJViUgmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgx3V-0000000FyyJ-10xK;
	Fri, 25 Dec 2026 04:37:25 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgx3S-0000000Fyvj-1g34
	for ath12k@lists.infradead.org;
	Fri, 25 Dec 2026 04:37:23 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41a4K3195144
	for <ath12k@lists.infradead.org>; Fri, 25 Dec 2026 04:37:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rOn5RcDoPjz
	mdtsrfNrREgQF+hv0Mo6hCjZwcV2kjKE=; b=aHLQTqNS+Jids82qSe8cYnZ3Q5F
	y5Yt6oSCxlgP0H0B6CaE4IsO/4Q7ZJB3wdHUgm1hCCzwmlp0PwBYcaHzM9QhdVxh
	qP0pPOwjJu/4RyxffmDjMFgC4q3IqH0VfhYGZ+Mw0IQEWBM75r4OJXnEg6Yo3dD7
	kXiYhdLnF/XmdKJpmoogVd0csKuzie/wAgtUTSNv/C9GHJFQg4+7n/6IQgLnRsQz
	muZFuJ3vPBkUnZ0NZw3p512C96GwyyTIAnVVdMIDDTZZ+f7tzkAR50SupD5mzjPe
	FPFVTLOpRFKbh1ktWhIoWwljwP0JJHP9A8l8MrtR4EvD9WmQWk+LgzynNXw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26wa7qk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 25 Dec 2026 04:37:21 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce18f535d81so1644417a12.3
        for <ath12k@lists.infradead.org>; Thu, 24 Dec 2026 20:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173440; x=1798778240; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rOn5RcDoPjzmdtsrfNrREgQF+hv0Mo6hCjZwcV2kjKE=;
        b=BVJS8KbegbeQ36dVksNJc0RmMo4Em2axlgc82CAQt59+hGZsysUKIRqAsjgUqu3nfH
         ouvkQ4dsfTZRVv9uGWn+BkPETSEEhC0Bab3FGgAQ+zs3KmnnQDVTydXPxB5ZqcaAND6G
         cd9SH3JA6S5vk0H8duVOWE3kFlq198/56ECljN/i2Geb9cOdRVSXe9kcjUOJf83SEaQk
         w0zCwNUKG+DQ4XL74JmBFsVPMFpbl+ztVaCgVnaKGnhDyE8WYotcR2zhDvaaS2PX1F8J
         W33MKBSpw0/ACGRWiarxyBfTcTUuZzTAkCacQvbvS28jwel0XL6J6md/N5TzdjOGYjc+
         dxrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173440; x=1798778240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rOn5RcDoPjzmdtsrfNrREgQF+hv0Mo6hCjZwcV2kjKE=;
        b=v2Ofc+AhUSyUFLkLX5xA+3SKGa4gIr6A4XadBurOEmJqFC/bzUzwuthQUvkGAckM4j
         r0xrLL5ZQ1klF5NZ/G/YqwbipAQv9U8ujsUUYPQsjUgN36xQP238hktzL7zX7m7kJLvt
         W7uMkHKreWHx8RJtjV3zQIqbe4zc/bxHjq556xPT2meltO+q9O7y0jgCjAj/VLB57m9m
         TCsRZJR4QQ+3yZl2m5tk3GmaufD9wna7q07qWdb82e84KUx6bCU9eFtp3ASSzXeOPspQ
         gz5dV8ZPnZctnI6ooC5GU1c6PdhirTphbxB/t6RVbS/S/MAMUbbv+FjY2iv00cTltvKo
         kOZg==
X-Gm-Message-State: AB4q+uGWUb0L2ueAPSOzEaDqfRSRXXoTYpyY+jQAB7qFU2MKY3m4Ytt9
	gwCizVnQ7xYj4XEU5YAqSgOeXJsZ7wv6YoJMFof8BeVu1jret63a516C1CO70LO4bW1nRzMuZSB
	1xkFLKVT5cKtvqD+nwd7LxP92iilJzPPgLkZB7CEqk8DvyuJVz9rAVBixZn43A3sgFrRHiPaC
X-Gm-Gg: AZFdTZd/PPfe6btYGyXemdSRuu6Ta5rqMeu/8u41m0GXpoi0Fe9lBqPrJfOSMhvzKFj
	RT7rIjT5WM4cZJEqG/QREARy90Pzb9awyKZM2dzIuzxV/HZv9MShNHr6AtT75RvLluU9KMnDG3v
	gcbdkmizs3ooide2PiyNmf8zsfJFzAe1s+SNAFxY3PMIU9wepruEBGjGfYKZFEaP9qD28ZdjvTz
	CMKp7sYYmkmgpNUQlseAe9GT7+9qZsVq/MJet0eHV55MNxK6Tby+/Pz/jqdP1WOlwnvNEHK98is
	X8jkdK52PDx5sWw0gEvFI6IvyfAn/PhtsQRhdspA6wWos+EBZxfskjSfG2tQYMFKT2QE7D//sc5
	CDGAzJM86A8p8MBYORj2JJWJbAstpN7B6/F7Wt5uDGnPdfwtO5bwWRswEUjhVBBAg2q+deFHkFz
	4z1rI2h2r6VZ/c7JFw4WUCaz8ijig0t4XhxviD4ymRzg==
X-Received: by 2002:a05:6a20:7343:b0:425:b82d:812c with SMTP id adf61e73a8af0-430daddc417mr9376721637.11.1798173440280;
        Thu, 24 Dec 2026 20:37:20 -0800 (PST)
X-Received: by 2002:a05:6a20:7343:b0:425:b82d:812c with SMTP id adf61e73a8af0-430daddc417mr9376706637.11.1798173439814;
        Thu, 24 Dec 2026 20:37:19 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:19 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 4/7] wifi: ath12k: skip links without channel context in ath12k_mac_get_vif_up()
Date: Fri, 25 Dec 2026 12:37:01 +0800
Message-Id: <20261225043704.3915154-5-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
References: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: xJd_tJ8Of3xmwscNen88-0y-VqsPupVO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfXxDP+YhLMUjWQ
 D/dya00Axq3R3gKQzaQvPyRl0rEqK38HxnV/OOjGDsH55sDACH3/7jh7nKQ1ydtH4Dd83SzLos9
 fDginRyx5wfFwkkHAiJ8fvkvTzn9hpA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX2fGna86PhBFn
 /Drneg/uGryXqAoIqYzoPVeXbfkL6oVzjOuVhH9BCRqbPVZlEV8DeZol33te9036D1H7Ezsgizr
 6WoSAlqlgQKERgHLmPS5JyDsL7LPeu7S4sj6iDPGRVhLP5FjY34e4mXjvYUlgk6vKLhbV3PxvXY
 gIf/zH7IQi1NFHAK9VNYPJWQUl/3YJMjrp+J/Wkl5pfy56dTRTlx5yiZzYUTQMr7460omly79ho
 Q97Qc8HX3MWr/1NEg+CMCtGoaEqx6KunbUpTZUsw+As9I2YIolXh4n8G8r0b+fyjRqVo2G5YsCZ
 gaMFPcgNOHyvfgxuTvqo+eY3v4+28X84iEmOh8mZVAk+47u/63YlspMMqqtHUQB1kgg7jEOVCso
 2Z//GWj95nNSTznYo7QzSKBDOq0oxPC1BMFhmHzogeqmCbOoPmQSF3KJtC0JCiXmPUVOcr6ehl1
 clwSx4SLyoj9TyesWyw==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2df301 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=gfZQdUK8Rj-w2-3WJ4IA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: xJd_tJ8Of3xmwscNen88-0y-VqsPupVO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_203722_561739_90980811 
X-CRM114-Status: GOOD (  13.95  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Active-link deactivation releases the channel context of a link while its
vdev stays up in firmware. ath12k_mac_get_vif_up() returns the first vdev
that is up, and that vdev is used to derive the target pdev. It could pick
such a deactivated link, and ath12k_mac_get_target_pdev_id_from_vif() would
then find no channel for it.

Skip links without a channel context in ath12k_mac_get_vif_up(). The
WARN_ON() in ath12k_mac_get_target_pdev_id_from_vif() is kept, since
callers reaching it are expected to have a channel context.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index b018a2c8da36..69d0d147f20b 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -954,12 +954,23 @@ void ath12k_mac_get_any_chanctx_conf_iter(struct ieee80211_hw *hw,
 static struct ath12k_link_vif *ath12k_mac_get_vif_up(struct ath12k *ar)
 {
 	struct ath12k_link_vif *arvif;
+	struct cfg80211_chan_def def;
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
 	list_for_each_entry(arvif, &ar->arvifs, list) {
-		if (arvif->is_up)
-			return arvif;
+		if (!arvif->is_up)
+			continue;
+
+		/*
+		 * A deactivated MLO link keeps its vdev up in firmware but has
+		 * released its channel context, so it cannot be used to pick
+		 * the target pdev.
+		 */
+		if (ath12k_mac_vif_link_chan(arvif->ahvif->vif, arvif->link_id, &def))
+			continue;
+
+		return arvif;
 	}
 
 	return NULL;
-- 
2.34.1


