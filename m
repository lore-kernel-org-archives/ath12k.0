Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC78606A330
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 07:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V9sNS/KD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=UxR7YU9J;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CRpwVTHM;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HCphpbeS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6C0ZWxNGl+HQ0+SKPmhZIgECYqzzXFJxDpzYwktXSvE=; b=V9sNS/KDhiV8PH
	JhvxYj4AMD5wKpHuHDlVo7adINyaMHOE9SL04s4+RtWXHfyCqlgZ/sthwP7cPokzWQBMAmCPU3/z5
	PQ3OVr3mQUxjm0P4pjah1L/QL/EQ+Be+UeUUatgJGJKDYK3PiR15YB7ENyHKV53TWna1XygMoONvl
	9d5wThAVr4uoRQQIktxOyQ+GgO6tT8zRTrS/qYv7uG3daBB7KEEaWPqohONYtqiGBNqIqIIsm0/2U
	4Rq/nFAildRWmj+EV4m6MisPJm9SlPbKg+YgsxzdkNt0GQN45LXA46C6G1HWsB3LiZh4dpBWB2ezI
	nj02fwWJ33qaVFdNdPUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfFM-0000000Ab7n-26wr;
	Wed, 02 Dec 2026 07:59:24 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfFL-0000000Ab56-2FY1
	for ath12k@bombadil.infradead.org;
	Wed, 02 Dec 2026 07:59:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=6C0ZWxNGl+HQ0+SKPmhZIgECYqzzXFJxDpzYwktXSvE=; b=UxR7YU9J7EexKUBuWZ29avP+CH
	Iv3Dv4uumFXwx51kK4NfUnNDfgeEMMVhagRKnHSTI6pHRYVILy1OdfwHYoLwOkrQeMW1iWJagclV9
	Rl+kagvTJYU9eLv67Yji7TB5ZyjcFiV0iJ2/qIsjjxy4oZiHIeAngMFSqfoZewKzpKtjaGnWPnJWe
	jShNOz8khxmEkPn4REyGvLqj6gjLQ2lCcEkggQEKVmpLEAKgvQtbHGB7cKfUAhnoFjZVGPWeIom+f
	h46gsdd+0JsnUq43FnYXxZv5cRM1OPoSVll9aSv+TKuZOPzildZDaPRVtHUOLK2ydpDSWM9Zqk4NT
	PLnIO1uw==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfFE-0000000BxaP-3Kid
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 07:59:18 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p5S82201517
	for <ath12k@lists.infradead.org>; Wed, 2 Dec 2026 07:59:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6C0ZWxNGl+H
	Q0+SKPmhZIgECYqzzXFJxDpzYwktXSvE=; b=CRpwVTHM5LZQl8v2uOhL37IiUNG
	jTbmLUOSfr63jagZH9u7QP2UykLYPj5PsMCEwmpvOaWfNOZpQV1SXtfmr+t9W3tl
	p2VAaCJ2DuY/goxaK13z7qcKgBMl7VjapUQrXmleTk9QeYI1wVySI5AC9p86gj8J
	NPbZgRMbs0MEgGSuKUyeLQwYNsXHG5x59PJMGETHvn1mE4infbRCSMvLCvz5Ah3+
	7hPwN6QXRvHX3LHoztIWiTZdLSl3gacGzVeD1C4rKkJid7BsjChf8OPqHyMocLEK
	2XAdsrAnue7c5iNHdRqDMnVY7s+xYNVJ3rZrtbFHYEKLWwNK/eZq4m8xy4A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3hq04-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 07:59:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso8850371a91.0
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 23:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198354; x=1796803154; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6C0ZWxNGl+HQ0+SKPmhZIgECYqzzXFJxDpzYwktXSvE=;
        b=HCphpbeSN2UPpTKLAINd7x6AoKX/SZ2h7OCR8HbIofueaCgTSeerODRzYWdLD4B4pJ
         i90Hl4G9BYCGN8UyxEzfoWP11c1S3mTk1XWmLLHaXPLU/wbCj644+Fb9X+cwH0NIxyPD
         xtdiUAAsdWFDRuVzDTEaRpQjNEKtOCd5j6f4tAnh8/M76uaoDU+uuL9QflFlWnKfdBYa
         lLWoeoU43sMQh8XJSgYBNEW4uoPUeQ+vCxb4Pwmjid5mnRhDKGxx4atyKxWDVIJt1v+9
         Fu6dOXBefNLjldZtCnxLUOROXNnk6JeAYWkPS2DciU38ZLB124GOsO6so14kjJHHQXRm
         U6GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198354; x=1796803154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6C0ZWxNGl+HQ0+SKPmhZIgECYqzzXFJxDpzYwktXSvE=;
        b=EXG/FSSQm7KoTSV0Y00t8oeQTycs2vP0i76ZywSBvxkiKZUBELW3BP/nLBTK8Uwpn+
         OWw3Qc771h1ZLBKspCLltBYp6Ub9OBfWigN1eVgrBCdGLja2xzz7FyINU17h4UWkzKlE
         2aVF/lyug3eZY/RBHI1kpwtr+EakFt4ztT+brrW8HuswXVnwOLuAHjlPzcx8wq922wcR
         gZ+sISCVNxxjv50cdLbHKjo6Tgi5sI6eqdlhHO4KRIgJ1DXnE0+PwuUwjiN9UBeUhFEx
         KYrEvg2T7+6Z4ChR7GTjiOXWDupYf+njf3bgpn6XelqKZwkinwNE9xZccqBjwCk5YOgE
         z7kQ==
X-Gm-Message-State: APuU4Z9Ix/bTmsrXNtWwmHlLGEGymkU2qa5afsx6KNvg6DQkgAjbHafc
	qsgQoUA7H6QPpJGc0v43wnL4+etCZbqaENWpe0HsMaZnT7VV6SehNAFGoIQMy0ByOb1JMYkPflO
	jIJi06iT9f4lI+1cF20H5QuLgIokshah2VKZGX3XIn6l+F0+5oJl8FIah1+fa3gZu4IgxrnO1Kw
	c=
X-Gm-Gg: AZFdTZfqCk/a4a9VqK9QYWa0cveb23Nf2Uv87XcM7lkoZThNal1pohZt43YhpOyoOqH
	Gt59MYFsi41F22LZ0AC/F3roNyMUDXXfdZd42qoSQ0qrL+tHf8Ol95gIC5fuNj4aqIoiC2PdmPS
	BXs0pIykAomLW9+PxuwSw8aFprcXttEmKBfy3XgZp17O2ZdW4pmDtwtZsmeROw3RVITAapOjMcO
	yMaxmj38d/3X+GY1h4KwCdphu7YqYmUxKQdnL0OhQUvmSJXl6qK1P6KMxQr9KnDHYnIQyXU+Yj8
	qgAgzmsEYTTv1UII3DCppS5eOS30qEDA/eHa6AZGBmQKM1HGfopy6rvEzGn7WqcuAue1WxZCAht
	J1qIbPTZY8U8bPOTL1Ns//5vCjonbq/yxqDuSB/1uHevu1d+2ZK2J5/KMCkR05r0R50b3UY19sL
	9j3zaqEkiCxG4+vDD/uiLTd93mjKFnnPk=
X-Received: by 2002:a17:90b:4d86:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b41c93b0dfmr42770294a91.41.1796198354130;
        Tue, 01 Dec 2026 23:59:14 -0800 (PST)
X-Received: by 2002:a17:90b:4d86:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3b41c93b0dfmr42770290a91.41.1796198353683;
        Tue, 01 Dec 2026 23:59:13 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:13 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 6/7] wifi: ath12k: use WMI_MLO_VDEV_BITMAP_SZ for vdev bitmap bounds check
Date: Wed,  2 Dec 2026 15:58:53 +0800
Message-Id: <20261202075854.709417-7-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
References: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0fcfd3 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=LZTIgfvDWzmdvsE2OGQA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: W2PjzWvWr-NC_igGb0Z8SClFQ8Q5LoVE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX5IjQZefN3zht
 jV/6pPZyMkq7h/sMGPdgTfGauqPyQASHLV3+KQYHEJfxfZ5HBp8HWQ9t7nm+JULfmamPz+rBEVF
 f0JjA556PudCAbhfNxUnH/czGoMdi9I=
X-Proofpoint-ORIG-GUID: W2PjzWvWr-NC_igGb0Z8SClFQ8Q5LoVE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX6AkqyTWYZUvN
 YPn2PXGbApbV53eIM8ZtvegfCUYN1wngwwN8kZI1OWCEwXgdI/zatu7NDoYBwfkAw8FoU+gDPmk
 njhAk9OFjgic1dTL6MfY6q9lmmXgH1qqVJ3ZpZHD7WPjcjzokWfsHGOsGunEgpAVSYoDvQoSyDt
 F0/SbHTc7M/pqwhRvJFHmS9cYZ2seBPxgdqGqy6CsE8RZQHKVZWEh+v1jQsqXpaIoDqDRbE4raV
 /Ppnq3LZg29ICmIa2/BwpcH8uyy4gSMfFhspQOwPRgLnpohWoykaCJyPRMaPlqTHKbRM4Hfz0Je
 SmtpRxBmo2XP2F9nd8RE5923NLyVbt5o5qXlXARsSh85JVsq0VJbRjw3LDsP2HCgSLAlqxhlPyf
 kbuS78Y8NtM4Rknt+JioAHeEdeIp4S2IiAx2Y9APr48a6T9HjFtIgk3CUsD9iGtZAiDoo91JmSO
 uF8E7ZfZ8zV9Xup7MZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_075917_065793_4AEDD843 
X-CRM114-Status: GOOD (  15.33  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index e3189aa96c95..33495564cd4e 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7623,7 +7623,7 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 		vdev_id = mlo_vdev_id_lst[vdev_idx];
 		entry_idx = vdev_id / 32;
 		entry_offset = vdev_id % 32;
-		if (entry_idx >= WMI_MLO_LINK_NUM_SZ) {
+		if (entry_idx >= WMI_MLO_VDEV_BITMAP_SZ) {
 			ath12k_warn(ab, "Invalid entry_idx %d num_mlo_vdev %d vdev %d",
 				    entry_idx, num_mlo_vdev, vdev_id);
 			return -EINVAL;
@@ -7643,7 +7643,7 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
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


