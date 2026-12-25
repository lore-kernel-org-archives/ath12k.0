Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15ED606A33E
	for <ath12k@archiver.kernel.org>; Fri, 25 Dec 2026 04:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OwSog4Fw;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2YRr8+5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ne0vM7no
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KSqmOBN+XEruwGgQbW1EsfWv8G0achKPSIT96blXrjA=; b=OwSog4Fw/D09H3
	zD/xxVD3chwnSrKm2VulQhYeqpU2QQhQhcEbpNKvVY4+Fe84ef2SRVa3C/sJ45NZEz7xT9m7Go3Lk
	YgrH/hq5fn3RKcZIkBiPI823fKCzcSsS+UnpjWux9YhcnupLWzmDvI9sVfET7PWf3CNI2obJZDIQp
	nkLUIaxfdFWf9FdP8eROwt0LcrZpWUQ4htH3MyOxRhNjrtikGqmLlJM5z6ibxInmzqiH3b3tN6kRR
	RIcsMzUpWRv/EzQEc0RbsaqYh4oGGTqNhttgNmeMxIPvsdYfEfcOUE/phjqBB0tuI85o/cBQ9p3Ub
	E3MsAssDOT16KwjNNVhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgx3Z-0000000Fz2H-2LJZ;
	Fri, 25 Dec 2026 04:37:29 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgx3X-0000000FyzF-0qeS
	for ath12k@lists.infradead.org;
	Fri, 25 Dec 2026 04:37:28 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41G2w3712735
	for <ath12k@lists.infradead.org>; Fri, 25 Dec 2026 04:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KSqmOBN+XEr
	uwGgQbW1EsfWv8G0achKPSIT96blXrjA=; b=R2YRr8+5kae8rkJH+ZlQc/7a5uJ
	kJWqun0wbbP3iukVDWkKJphVwlb53jh3LaCfFROnpDDQwu+bPk0HN/qyEbv3fRUQ
	DYbKeKqOorLHKbgXKBEto1jwfgkZu2tbMffzQsxNvlCVLfqgx0EYwN6IhfSywaGX
	3DE+u/LPu3e9+DsijPhKuGI935vELyvVvcfVl4UZ8XrzgH4D6FZw2mrdbu6+7EiC
	yXYmt6XEolKvzqrYVsAmKA1tG3xOTUW0Oh7u5XTaX8v6Dzg/KZTbU63GAVbG/ZR9
	O2aJk+txBR6rNF8RFf9bFcxc/fuA0ethP+Mdjz20r+JBmjGcsv0J3W/cEtA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js278aaqm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 25 Dec 2026 04:37:26 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce19537cccdso1678974a12.2
        for <ath12k@lists.infradead.org>; Thu, 24 Dec 2026 20:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173445; x=1798778245; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSqmOBN+XEruwGgQbW1EsfWv8G0achKPSIT96blXrjA=;
        b=Ne0vM7noLGNv8D0aHFv3+aOkvzWUz4tPOxZjCQLrWedkLWHXWwGa4p9lZ9Mwa9+yow
         wuKbM6dufVvC2K26nmUZs+rUDS+waD2WG8eKd0EAoVGYJ/zrv6pI4ec1FVJrewUSPp5D
         dEi0NScQXT+RKEu/YOp78ihqDVBsP5Il0AsoWMwB4eDvYm8AC46pEf1GaHH2KRR2c6n3
         N4yTV1xb4lTJhQ1W0s0gwwmYVDZ0Eif80P+hixhcP6qGyCKVpFDtg7CWQKO5aJqyXjQe
         hG8m7GqkaxkH+jea+7jMEu4CnbKuXayIfViOEtWBzS2iTGilSRxNnyBIr42pegHFRRHP
         qqnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173445; x=1798778245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KSqmOBN+XEruwGgQbW1EsfWv8G0achKPSIT96blXrjA=;
        b=Mkpgf8lStgeyNQACz9jB7PkpMCL2eoLFgwAuhsUvVEe1CSTQKDtGa489rZt+oJCboi
         ROX404Jm6cnpHyN3apmeiDK2tsF0qmiEYKZYV1qNbldXJcvs9rQxxvFSLsvBPL60pgFZ
         M504slu7NowZVX9atclvTrt8ROe6urR/avxgzEInkav/CvdCblgQpMV12M+ABUafFG4Q
         YTLCOCTFm5Au3tFoAxajURSqra0ttslWqgSxemya10juY2qp6+IwRE30BPCbeQaMMJaa
         C9mAsn4hqxikHzfGjz860ut1VYspHAbhXQ/+2W76LlUDkBYBfcZBqnozYMn9dx1K4dD5
         qbfg==
X-Gm-Message-State: AB4q+uEL+YD9aZDrVOmCiIiC44zT2uoqakHwUrDux6ZH7AUgJUOuMnXA
	+THdp1gGI5aMLOD0rG1Do/HQE1IXnNfW672JiUywgt+El7zu/kE+mfdqdRTiDO/G8WCJHC0o4j0
	42osBxLshfEm41l6pn5tdUMVnzIN0CSfEDyt9q8/m/yWPPLIVb8rLnCyYhHqmxbxaf5zu4V/k
X-Gm-Gg: AZFdTZe2x5s8rHn02sPDuV0wru1ZDI9A6Ir4JDUdFoerSCFGrvag/JSxMERhPrnJcxw
	f4Y+3T0tTZnNVq7uG/xAOya5hXcZ7CDLfqInHlg1OM7Pq1KpLJpUGrTZUiJMuEVJ0pST/LXJN0D
	69xWdQlWvNn0u2gdQid0ijUKYItPHiakif3IHBjT0oYrFDVksRFajubST9fFQGVL8AvcNmxYeQJ
	R2skssWEnzEAcS60NuoLwk6Kqo3a4HSvc5ssPTOTtcK5tBSjxQsNGIbIH4EEeBlsBSxt0K+aseM
	2dqHastciI61FJoYCBv07rvNoCFBh48DZH5iSALuBtpezOHtWDGeRlvllvlLy9QMhF0Q+avAA+c
	5TuK2gks3TtIxQU4bsNAMUs5DDrNhrNLbnn09FtqNbWkWpsOFwc9hbvkbqQU2BVvm2GmNvxNguE
	3YFmWL3mjWMTV2GPFt0/oms3e1hTor6g1XKOVBhHoZVQ==
X-Received: by 2002:a05:6a21:ed01:b0:42d:2212:c965 with SMTP id adf61e73a8af0-430de6f49e3mr10906384637.62.1798173445276;
        Thu, 24 Dec 2026 20:37:25 -0800 (PST)
X-Received: by 2002:a05:6a21:ed01:b0:42d:2212:c965 with SMTP id adf61e73a8af0-430de6f49e3mr10906362637.62.1798173444792;
        Thu, 24 Dec 2026 20:37:24 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:24 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 6/7] wifi: ath12k: use WMI_MLO_VDEV_BITMAP_SZ for vdev bitmap bounds check
Date: Fri, 25 Dec 2026 12:37:03 +0800
Message-Id: <20261225043704.3915154-7-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
References: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX4+Doo1DDsthq
 TlID0IpoGl6PvQMFN95/RMQw3390qJ5rn21mmBBxO+/HR68LTpy8kBVZ6xSNbEGyLIXwAFmXKbt
 0pJt3dG2LztMktysfNZWKLONSULIAimKXaTyD98PQXGVjn4G4cTbqAwgxttJXaZ3AGE5tkA1L0F
 0d6B0DJhv0yjijLdbCZR/d4LnxMoCAa/kDRJg6Mt/7mPkbPsja453hcV9ejU1jZdl1tdIRP/LKe
 epE5YmzVo1A2fDxruCocV344Y8dsDNTH3iImA7J6vdQk8E8+0xt2e7a9f6MQGqCkWgBbdYkCYAX
 09K3XfolbgnHncBeoHk/hI6gmWVWZgFzrRoj5kqWSzgSfs09Kn5Sibi1AhtaD6TyL7acs8zjg02
 ucjDECIvTpZiEb/zPbx9H5mMWPfNUsmhcM1Ye57pRrFqL83kgjQpFTyozfdwwS0k6LjjLQV6477
 m/x3Mggz17L3T6iCmqA==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2df306 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=LZTIgfvDWzmdvsE2OGQA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX3GX8pn8jhsDw
 mEFlbKG7rLGGJZU6KFnxKPLKM0mZrvrFBekdQY0Ao5vOvxt5e+wi0uYrb2VLFobGpeNYEyz2DZQ
 Re1IPPTiknUJJyG5DxV9VdME258u4Uw=
X-Proofpoint-ORIG-GUID: 2hN1ZsR4nr6iqFbr2FAKL9a4vGi1Gs78
X-Proofpoint-GUID: 2hN1ZsR4nr6iqFbr2FAKL9a4vGi1Gs78
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_203727_362005_84C2164E 
X-CRM114-Status: GOOD (  13.77  )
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

ath12k_mac_mlo_sta_set_link_active() fills the vdev_bitmap and
inactive_vdev_bitmap arrays of struct wmi_mlo_link_set_active_arg, and
both arrays are sized by WMI_MLO_VDEV_BITMAP_SZ. The bounds checks on
entry_idx, however, compared against WMI_MLO_LINK_NUM_SZ, which is the
size of link_num[].

Both constants are 2 today, so nothing changes at runtime. The check
still has to match the array it guards: if the constants ever diverge,
the wrong bound either rejects valid vdev IDs or allows writes past the
end of the bitmap arrays.

Use WMI_MLO_VDEV_BITMAP_SZ in both the active and the inactive vdev
checks.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index dd95007bbbd1..9dc80e824f9f 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7751,7 +7751,7 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 		vdev_id = mlo_vdev_id_lst[vdev_idx];
 		entry_idx = vdev_id / 32;
 		entry_offset = vdev_id % 32;
-		if (entry_idx >= WMI_MLO_LINK_NUM_SZ) {
+		if (entry_idx >= WMI_MLO_VDEV_BITMAP_SZ) {
 			ath12k_warn(ab, "Invalid entry_idx %d num_mlo_vdev %d vdev %d",
 				    entry_idx, num_mlo_vdev, vdev_id);
 			return -EINVAL;
@@ -7771,7 +7771,7 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 			vdev_id = mlo_inactive_vdev_lst[vdev_idx];
 			entry_idx = vdev_id / 32;
 			entry_offset = vdev_id % 32;
-			if (entry_idx >= WMI_MLO_LINK_NUM_SZ) {
+			if (entry_idx >= WMI_MLO_VDEV_BITMAP_SZ) {
 				ath12k_warn(ab, "Invalid entry_idx %d num_mlo_vdev %d vdev %d",
 					    entry_idx, num_mlo_inactive_vdev, vdev_id);
 				return -EINVAL;
-- 
2.34.1


