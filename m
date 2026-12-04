Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D93606A322
	for <ath12k@archiver.kernel.org>; Fri,  4 Dec 2026 16:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OCeAfmFP;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TFdcz6Bi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IE6y5tGX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GLENRrhKEtOyWzDUznPyHzycIwM3i/mNwxDoVoM0hbU=; b=OCeAfmFPwKcXq+hzrDHG7wCY0i
	mtG9LC8/OlHY/GR7jDXOgpMEZvLp60OlWe8NlrbZr6hqr7GRgz9VwHpsRZ4k2ZAPBPvbAqx35Rk2U
	orm/lv2L7nrWd64iTJ6by3Nlg4Cr4G8BEpNKvtMHwgI2cYX9L8rxRBOEPOWy08R/b9telzNK8S8Q5
	iDmsiXPh5pLLLR0AjcH/jKRjrYr8vE0tP/a4vFv/+UBiwt/MeiXXc4jEYjFcwJIUERdwnzs+7ZE9X
	IoqPa/tP2OBj+qWoFsG1+RpcgUUA+khLFzxdD3AobbbbjZy1ym2ERhjlJiJnTwLLB9dJ6h3tz5Y1U
	oDhuDeqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWbG-00000000zYi-1REj;
	Fri, 04 Dec 2026 16:57:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWb6-00000000zVa-0IB2
	for ath12k@lists.infradead.org;
	Fri, 04 Dec 2026 16:57:32 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQqb02871554
	for <ath12k@lists.infradead.org>; Fri, 4 Dec 2026 16:57:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GLENRrhKEtOyWzDUznPyHz
	ycIwM3i/mNwxDoVoM0hbU=; b=TFdcz6BizPUmDGYav+B+NSVVypWVQVzkSnAhld
	md7RIctrxvNkgqSi/QTYuyUYv+xnI0A1lnYgQYmMXSH31C06JFQLvsTNtLkd1gFv
	a9q2kA3t8i5M5tUEtUbTLqrJ5Pim4h5LMRdb7Y91pV9RJ6kGmyl3DyGjyos4DtFQ
	RDGTwrnRQcocw10kukR/BZubskWJJJQteaY3MYLjKROC0enCy1Ve75C2wTMSrjL8
	fOK+5cugK/A1fX71EyFQT2YnuBXF0fs3IPMaLI1gkAOM3xICy5hX3WB5up3gfeYl
	GLdFdrP7eUs+HM2AI9R5fSEpWVPc4najkRpvTdyioGxW63kA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xt6n2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 16:57:22 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-990835cec5aso767777241.0
        for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 08:57:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796403442; x=1797008242; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GLENRrhKEtOyWzDUznPyHzycIwM3i/mNwxDoVoM0hbU=;
        b=IE6y5tGXk3kANhE1llP+BOgyVVHo81c9RmCAHwrGFjykwb+JSG5ltIFNoCd9+H7y+q
         ypSp/CwU9XSGwGELMtBVnddkW0EgTSlvIuUKkU84B0wHmmVqOyahtkXaSQ4AWCdS0Z+k
         QRqMMgeOr7QkQkooOMccaN571D21ARa8YToeQ9ivOpLZnkdRBWGVfHLTGbDXDoWK9IfK
         8kuOkSCsHcCORMIgkFfbPsT7HSVJi/OcgUCOmWWSgmf35grej6ZuhFvfMGLDJAB1qZ8W
         xM0LAxqOApOK5pcmbndkKCZV/LlSgqIIeQMhO+PceIFrTp+gzGkdMIYwF4ZggyY/mz2Y
         HBQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403442; x=1797008242;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GLENRrhKEtOyWzDUznPyHzycIwM3i/mNwxDoVoM0hbU=;
        b=u+C5e7rLbnN2C2zTP+WtHdH+a2BVeQCkvPY7yWQEmUkHC5ADbIWqlzZliEHyAA4I5O
         5L3aw9g1zat06MYd6vwnSJlTJhw6jnd4pGkQMkhl6EvtwXIFQ3HPQ8miIhshUYQxtDIk
         j7s/YU6C3/jfLxq3ygWfoIUAiQjR94rOlyxVkksth+NG8idn6bpqFIrkKEQ6rmReca51
         1kJZQKJf4JyA+px+R99S9D/ymzM9cJQVC/0+lsgCFg3Kn66rAo10ErOfceJAni64O6B+
         fXgtSGVN1btjxfwYT/HalDwmlpU55ZwaPB1LfIUtmgZOqnD1qi6kS35z9pju4zdXKQCy
         j+BQ==
X-Forwarded-Encrypted: i=1; AL+hErG3FXbNhCXQyWPW+DTMoYlbd7GSKvqJv4IEfttDcjdz9k6Re/lol7sSLyhnrLMab86b/QFKLQw=@lists.infradead.org
X-Gm-Message-State: APuU4Z80LN8Nt8lFpE3KiNs7+SmSORVFBsFbfTemp+F89mrb4lEQWTdv
	rbTXFbk8/9LIW2QeLd+/M7X6KXhd596uOO4n2Mez05EHw/yV1RwcSmibzWOJw/CHJQtmrOYlh37
	pXPaxsns1V7DKIU4Uq+TYTvAAiOXkzVP1QDfZSSvmdMUv93H+zlB0AaJIr/aMjYBZ
X-Gm-Gg: AZFdTZcTcf5fibEu7LwplvxZIxQdv88skSV6uHkVLju1sxyFiwDNyYT21k1vthDNLMP
	r4JS/W1hnQiXnKfEx1IftF6elHSAe6VS4QLTcdIhe2POZ4MM0AEkMsaOgWclCsgxfk6k4Mu56hP
	xAR6nIfsIoEoFM2nUEYBfqfxd8ZK23kmHh1y2eIq75pcpLcCKWQOfG8niUsPBNLNvuyn3ky1vKw
	kXQ8ALX2Tb51x7kbifD7fYrKsI8R92sRzXokGhJVbAePcOsnN0jG3HM//6pQb9zGMr4J04MtXGJ
	PcEy7nOSo/zcY0xF2Sk/z2ZsRuyjdFVbhrlsZRMqQ7MFL6/5Hss8H3I1iDqfSA/9GYt0XPKYXjT
	CaDrxxCIz7/fpTK/4Z+VWdleb0lcaAlrAWLhv4lEby5vXkOS3LY7ja48XzXAdaP4=
X-Received: by 2002:a05:6102:41a3:b0:7d6:a8d7:fd6f with SMTP id ada2fe7eead31-7dad6a1c257mr4698803137.21.1796403442173;
        Fri, 04 Dec 2026 08:57:22 -0800 (PST)
X-Received: by 2002:a05:6102:41a3:b0:7d6:a8d7:fd6f with SMTP id ada2fe7eead31-7dad6a1c257mr4698777137.21.1796403441639;
        Fri, 04 Dec 2026 08:57:21 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm6146952f8f.43.2026.12.04.08.57.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:57:20 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 17:57:08 +0100
Subject: [PATCH ath-current] wifi: ath12k: reset rx-status flags in
 ath12k_wifi7_dp_rx_h_mpdu()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ath12k-fix-rx-status-v1-1-1c6d7dd4c604@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQrDIBAF0KvIX2dAJRT0KqULG8c6FGwZTRFC7
 h7oO8A70FmFO6I5oPyTLp+GaNxisNXUXkySEQ289Tfn7UppVOffVGSSTuojjb1TLvYZQl45ZMZ
 i8FUuMv/tHWlU2nZVbgOP87wAYnege3MAAAA=
X-Change-ID: 20261204-ath12k-fix-rx-status-df0b99d4e9de
To: Jeff Johnson <jjohnson@kernel.org>,
        Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
        Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Sriram R <sriram.ramachandran@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12f0f2 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Jzp5y8E_7IvLzI26OsoA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: q6lNgvgio03or-VrpsM7pND6YUTrJmj5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NyBTYWx0ZWRfX1XitN8BDPJaS
 ir4FjvVA0GLrfUEQhdPIsNn0DbD1AaWnCceZaOyUo/AvSfDllZ7wLJTh36D8xfB3P8/F/crd8AQ
 dR7DkY3G7WvPQm+giukBDofAaPAjgTLRKuq1vRKkJ8E8/nS1sszbo5E1vQ+JdLyNWUffbQRHze7
 RTtWZ8CVrie4RnPXOgSycd5s6qLeQUdSyYn5+TJ2R30uC1FvEC/MvGUGpv7Pvqrm5ZLDBTTUy+p
 ZTYVETzecXKqFZ79D5zfKABoXQqrz0YimR+aU0SQTAC3Qm2Fi0o0OUWZevBvINN++VsRvtGVgEp
 lx+wm/xvSS+beJPQXVQoHXK4L1bINW4CRgOd4CIr+Dc0a9B4woS8ERfby9J6/8Z+UjqjtCFM4CE
 Yoqggr+rWjwG/mvTEDnnj4Reej6YrI0aN7iOGGVY9XYUKwopw29sAgDZ/CYqvIv1HKGqMAGCSAI
 F3DQCK21fTXnw6PjfGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NyBTYWx0ZWRfX2HQ7weR7umg2
 SnvSXaXero5x7Dtd414ht3RPqfM2dO2QpT1/3aGvwEpLU/JCcskfGbHCfSsbrZo8q/vmZABDByj
 ZGKmXZatTV07nzHbg07aOVmgVt7CYLg=
X-Proofpoint-GUID: q6lNgvgio03or-VrpsM7pND6YUTrJmj5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_085726_276821_D35FA7E9 
X-CRM114-Status: GOOD (  15.37  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_wifi7_dp_rx_process_received_packets() keeps one
ieee80211_rx_status for all the MSDUs returned by a REO destination
ring reap, and ath12k_dp_rx_deliver_msdu() copies it to the skb of each
of them. ath12k_wifi7_dp_rx_h_mpdu() clears only some of the per-MPDU
flags before filling the status again, but it also sets
RX_FLAG_MIC_STRIPPED, RX_FLAG_ICV_STRIPPED and RX_FLAG_PN_VALIDATED,
and ath12k_dp_rx_h_undecap() sets RX_FLAG_8023. Since none of these are
cleared, they are inherited by the following MSDUs of the same reap.

A group-addressed MSDU that follows a decrypted unicast MSDU can then
reach mac80211 with RX_FLAG_PN_VALIDATED and make it skip the replay
check of the group key.

If an MSDU delivered as 802.3 is followed by an EAPOL or decrypted
group-addressed MSDU, for which ath12k_dp_rx_h_undecap() rebuilds an
802.11 header, the stale RX_FLAG_8023 makes mac80211 handle it as an
Ethernet frame: the frame is dropped, or its 802.11 header is parsed as
an Ethernet header. This can stall 4-way handshakes and group rekeys,
and lose decrypted broadcast traffic such as ARP, ND and DHCP.

Clear these flags together with the other per-MPDU flags so that every
MSDU starts with a clean receive status. RX_FLAG_8023 is set again by
ath12k_dp_rx_h_undecap() when the frame is actually kept in 802.3
format.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Fixes: c4aa897fe234 ("wifi: ath12k: Handle DP_RX_DECAP_TYPE_8023 type in Rx path")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index a32c804403e8..12a3e6847d59 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -386,11 +386,11 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 		is_decrypted = rx_info->is_decrypted;
 
 	/* Clear per-MPDU flags while leaving per-PPDU flags intact */
-	rx_status->flag &= ~(RX_FLAG_FAILED_FCS_CRC |
-			     RX_FLAG_MMIC_ERROR |
-			     RX_FLAG_DECRYPTED |
-			     RX_FLAG_IV_STRIPPED |
-			     RX_FLAG_MMIC_STRIPPED);
+	rx_status->flag &= ~(RX_FLAG_FAILED_FCS_CRC | RX_FLAG_MMIC_ERROR |
+			     RX_FLAG_DECRYPTED | RX_FLAG_IV_STRIPPED |
+			     RX_FLAG_MIC_STRIPPED | RX_FLAG_ICV_STRIPPED |
+			     RX_FLAG_MMIC_STRIPPED | RX_FLAG_PN_VALIDATED |
+			     RX_FLAG_8023);
 
 	if (err_bitmap & HAL_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;

---
base-commit: 0ccc0a1ac5af4f7c3398c6130930235839ac4d10
change-id: 20261204-ath12k-fix-rx-status-df0b99d4e9de

Best regards,
-- 
Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>


