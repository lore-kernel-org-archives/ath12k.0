Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D6C606A32F
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 04:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ga2nymUk;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LBzrtF5S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VM3r6XRI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T1Jx35JJsJay7Cy0d/WsJgtMXzxFjPSWeoUTKMPAivY=; b=Ga2nymUkeT7Whl
	nCN2IrLKTDSsQuBMBVTQgNzvj5eh4OK/y1f0R869p8uQSud/y5eybJK79FnAwzCFbDBybHUqcDATr
	+THekvLQOnWB0N+jqM3/XoFr1z6eBVxc6LT5eWgXLn0SyX127o6BaOTDj/y518GpsNdUWfzs9+VQS
	tUtWe5TByNbrGuY/57vKGtyMW48qDDw7lienYwUlIMDR9CYHtqhRnll5oj7XmzSSnVgpZGqMieJBf
	TGCo82MYvLgzKGKtjvvSt2k0W/oWeuRBvtqIH2+oOrPwfadHDqNuTAM0gAZTbNchbFsP6IKDCH6h3
	mOQbRl16gw7Qc6kEq8CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZj-0000000DWA4-1ZhK;
	Thu, 03 Dec 2026 04:37:43 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZb-0000000DW0u-19Em
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 04:37:42 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3367E0893993
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 04:37:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=T1Jx35JJsJa
	y7Cy0d/WsJgtMXzxFjPSWeoUTKMPAivY=; b=LBzrtF5S+pZj5P4CJBi63B6zswE
	2ldVzJdZ/t/YEvsHpARgLzhZj5dVYgCiJwUXRRUFGJjJyNK08P21l4VGmmmhf0f9
	waXmjzpTXYjCQgIVv3XeJniDG9YgA46wZbOr5HyClLPVFK3IyFE09+73+mx0y5eF
	EVA4Xnsb2T6uPuvm+TlUvtiQtw+v7v4LRPvnof1Eb6wZfw67HXGG8kh1AJVY+S0i
	FACiLuS/2fGWQc6k9zilmbvkfVKNOlhd8R8qZ2h5nPJ7rOve9pnE74g2hcsK898T
	E7wjxMYt9eKcdVtp/pVVEN32drnBMfNgvBOqV+LEJXVV8ttoeLGlq0ZyOHA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9ekbsy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 04:37:34 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso16686835eec.1
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 20:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272654; x=1796877454; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T1Jx35JJsJay7Cy0d/WsJgtMXzxFjPSWeoUTKMPAivY=;
        b=VM3r6XRIDLFQMTQgUzvIXrrXaKQOt2YYGO8VDCzWGGbZGwgvUS97ZZ8GzweY//dK1f
         0JnlHGMTkhRdMUgELGaux+lTodKHA9BxjH9n+wlVGf0UvtfBw+gNypgcW14bi3oUYj0Q
         ObnY2cYPm1V+sS/NZRxv2FhQjGrFLz0GLGLZO33ytE9Fr0smN9ZA3lSN2girHgDvXe1w
         GGMvQW11wOiHdlBc/E1tBnZz59Z9M6Kx2NsUNKk9kICPluLW/EaV0ztKyg4vZ2RhjZFw
         AO+rCKyFa17JWZfldP0/pocUy7RHElS/+C4E3xJM1rc8n7CIjWdnfAa8K0VEX5rgi48z
         aBsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272654; x=1796877454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T1Jx35JJsJay7Cy0d/WsJgtMXzxFjPSWeoUTKMPAivY=;
        b=n9k8wrnzIRz9zXLUbmzG6ieAadurcQBgYBZsiatGnDsaY9pxdnINxiS0qBmM9Ghz9a
         POrkFg/JyfSCzn85RPSEII9a6coQS6AebhTKVXmqReh+Id+5mOgT0lCAV9SBhYFgZwtL
         iCNYo59CWu85U0FXySBK8VrozI3hsaSh4jFPh1xmJaaBZgaMIQkKumBFhTmUzwTC1/gc
         /Nz2iD559PMklH5jvIXjepMvEBYwpfW2J7DqhO6+dnM+Q4egX0gNq7Fu/z9SMDeuJ7xq
         5zLlldJ3FvAbEuFWjGP5vjkJ/U0O9ZEu+jH/b3dDkA71V3cx0wpJIO+tcNl6muaOWnCR
         nzfA==
X-Gm-Message-State: APuU4Z+90StH95WZVNG1T4riHVPwmEN+1M8RCttHVQRhHbkNYfiRjBMr
	2gA5aTnfb5SbNgLD8LaMd4vd8xYE5rvZYheg96MQySRYHj/I2Z9WNkMcCJQcD2R+lFNpZ5l81iM
	pUFHG4f0Qqgpe9Gqv+8h15jIJem8CmiJAjnixu5+B1qcWTeLD04yBIA8854YVbFEMWQOsCt1X
X-Gm-Gg: AZFdTZeLqKjlyTkrc4ADxSNeItwAq7xV9bsIO1dhHt/2UuTu+KxmXcsKBJ+n1IkVQKX
	SQj1FUGd+Vx8VdgLAp+LLGaEhHLja1shnWthc2x/1jMqtlBhRj+jnlOTIC5d02SMEx16xthIM3W
	hVdCEHle36bYbtW2F5yRErQ+hhoB5WuKOjzpFQxybPytfp67lDv6yHsruYDcEX9p0AH/pG4S06M
	6iT/xh1aEylvPI1UuJllCFIjvZ/MAwtMwpJc3vKclPfY8Clcqdql2xcgQNoO1p4QJQM34PYaAIy
	l/wlUx0kSvV638uRlPypblQSCH2ud4NOwYGPYc0NtXe+5RNrR70U14+z9mOR94p6yhjpAfrKTeK
	RYBpVCZu9GYyEy5vPPDzrxbjed55gP1vbfXIGrHqZra3ccQXUhoNumm301zPUkqesqoymsvygnT
	Z0hNyP+gJ9YwyEVNOF6THRLkFm/2j2bonc66jO++1U82OEYdkFkHvvfoZL6mB9/u3liCb9Rz084
	HTzgsI=
X-Received: by 2002:a05:7300:51d3:b0:387:217d:98d with SMTP id 5a478bee46e88-387217d0b6fmr7518706eec.32.1796272653676;
        Wed, 02 Dec 2026 20:37:33 -0800 (PST)
X-Received: by 2002:a05:7300:51d3:b0:387:217d:98d with SMTP id 5a478bee46e88-387217d0b6fmr7518688eec.32.1796272653076;
        Wed, 02 Dec 2026 20:37:33 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:32 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 09/10] wifi: ath12k: Add WMI peer assoc queue parameter support for Wi-Fi 8
Date: Thu,  3 Dec 2026 10:07:04 +0530
Message-Id: <20261203043705.2936613-10-sriram.ramachandran@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX9CFZwPcPRDw5
 DRFMb1HJQPVdYBVjzBAw6hzmKFcPEvk6J6q0FMALSuPjNsCidBGsSzYyTfGRYVfuvYsqZEnNRXE
 /xpjgTOEUB4UFcVJgGAeSy35uY27pZg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfXwkygpeCgJVI5
 GhFDCo1ek6pRP9+d0pUPnaoReKbEoPaBBux7L5NRoWul7j7okbMos2ixSr4pPBv23bwEextv3S6
 fU+zm1d3nyjXn+iFN8GJHss3DXEtmAKn2lM1Cg08xl8vAS9wlJ5IUUB8xXIIHwQAde0hPTFAjh7
 777EQzZDnQlatmf1a0KzGW8bLNkZ107bSv10HNRbVVj6ZqxlPh1QsdiPct35ykWVMWAMvokiAB4
 KibeEZfP+5/wPSs7j/BbmGSo4LxMvXE8uAbEaOeSGZLfxcEq2ExF5sv4aN5L6AUiVIgLKrirZV/
 6Mzy0oNyWi5kAFg9Zo8NRc3bo7SfCbDcwFCyI/PHLGwmFOwjEFXpu2s1wV8j25mEH/qjKwRXGK7
 RE1UEw/ZEQkV5zx1EVWF5xTA6m+sEsOVeJptuz3jTIQvswVcySF3jXqND1VdoSMnheVGXi/ofpy
 r7dvfdzjNsTUuT6gsmg==
X-Proofpoint-GUID: jZwt0mdHRzM28q9Zf8SBlyY6UsEXRV57
X-Proofpoint-ORIG-GUID: jZwt0mdHRzM28q9Zf8SBlyY6UsEXRV57
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b10f20e cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=sEqp7CLeXi014N-kRNgA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_203735_386702_66CFB437 
X-CRM114-Status: GOOD (  17.34  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>

In the Wi-Fi 8 architecture, firmware no longer self-allocates
management frame flow queues. The host driver is responsible
for allocating these queues and providing their details
to firmware through new TLVs appended to WMI_PEER_ASSOC_CMDID.

Add support for passing the following queue parameters during peer
association:

  - management MPDUQ parameters containing the queue address and PN
    counter address
  - management MSDUQ parameters containing the queue address, link ID
    and management flow type (one per MLO link)
  - HOL (Head-of-Line) queue parameters containing the dedicated HOL
    TID, peer ID, MSDU and MPDU queue types, corresponding queue
    addresses and PN counter address

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>
Co-developed-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wmi.c | 151 +++++++++++++++++++++-----
 drivers/net/wireless/ath/ath12k/wmi.h |  66 +++++++++++
 2 files changed, 190 insertions(+), 27 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index c07fa37d1c0c..3c160e41c110 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -2319,6 +2319,9 @@ int ath12k_wmi_send_peer_assoc_cmd(struct ath12k *ar,
 	struct ath12k_wmi_eht_rate_set_params *eht_mcs;
 	struct wmi_peer_assoc_mlo_params *ml_params;
 	struct wmi_peer_assoc_mlo_partner_info_params *partner_info;
+	struct wmi_peer_assoc_msduq_params *msduq_params;
+	struct wmi_peer_assoc_mpduq_params *mpduq_params;
+	struct wmi_peer_assoc_holq_params *holq_params;
 	struct sk_buff *skb;
 	struct wmi_tlv *tlv;
 	void *ptr;
@@ -2346,6 +2349,23 @@ int ath12k_wmi_send_peer_assoc_cmd(struct ath12k *ar,
 	else
 		len += (2 * TLV_HDR_SIZE);
 
+	/* TTLM placeholder TLV (zero-length; non-MLO has no TTLM entries) */
+	len += TLV_HDR_SIZE;
+
+	/* Operating mode dummy TLV */
+	len += TLV_HDR_SIZE;
+
+	if (arg->flowq_args.enabled)
+		len += TLV_HDR_SIZE + sizeof(*mpduq_params) + TLV_HDR_SIZE +
+		       (arg->flowq_args.num_links * sizeof(*msduq_params));
+	else
+		len += (2 * TLV_HDR_SIZE);
+
+	if (arg->holq_args.enabled)
+		len += TLV_HDR_SIZE + sizeof(*holq_params);
+	else
+		len += TLV_HDR_SIZE;
+
 	skb = ath12k_wmi_alloc_skb(wmi->wmi_ab, len);
 	if (!skb)
 		return -ENOMEM;
@@ -2548,39 +2568,116 @@ int ath12k_wmi_send_peer_assoc_cmd(struct ath12k *ar,
 	tlv->header = ath12k_wmi_tlv_hdr(WMI_TAG_ARRAY_STRUCT, len);
 	ptr += TLV_HDR_SIZE;
 
-	if (len == 0)
-		goto send;
+	if (len) {
+		for (i = 0; i < arg->ml.num_partner_links; i++) {
+			u32 cmd = WMI_TAG_MLO_PARTNER_LINK_PARAMS_PEER_ASSOC;
 
-	for (i = 0; i < arg->ml.num_partner_links; i++) {
-		u32 cmd = WMI_TAG_MLO_PARTNER_LINK_PARAMS_PEER_ASSOC;
+			partner_info = ptr;
+			partner_info->tlv_header =
+				ath12k_wmi_tlv_cmd_hdr(cmd, sizeof(*partner_info));
+			partner_info->vdev_id =
+				cpu_to_le32(arg->ml.partner_info[i].vdev_id);
+			partner_info->hw_link_id =
+				cpu_to_le32(arg->ml.partner_info[i].hw_link_id);
+			partner_info->flags = cpu_to_le32(ATH12K_WMI_FLAG_MLO_ENABLED);
+
+			if (arg->ml.partner_info[i].assoc_link)
+				partner_info->flags |=
+					cpu_to_le32(ATH12K_WMI_FLAG_MLO_ASSOC_LINK);
+
+			if (arg->ml.partner_info[i].primary_umac)
+				partner_info->flags |=
+					cpu_to_le32(ATH12K_WMI_FLAG_MLO_PRIMARY_UMAC);
+
+			if (arg->ml.partner_info[i].logical_link_idx_valid) {
+				v = cpu_to_le32(ATH12K_WMI_FLAG_MLO_LINK_ID_VALID);
+				partner_info->flags |= v;
+			}
 
-		partner_info = ptr;
-		partner_info->tlv_header = ath12k_wmi_tlv_cmd_hdr(cmd,
-								  sizeof(*partner_info));
-		partner_info->vdev_id = cpu_to_le32(arg->ml.partner_info[i].vdev_id);
-		partner_info->hw_link_id =
-			cpu_to_le32(arg->ml.partner_info[i].hw_link_id);
-		partner_info->flags = cpu_to_le32(ATH12K_WMI_FLAG_MLO_ENABLED);
-
-		if (arg->ml.partner_info[i].assoc_link)
-			partner_info->flags |=
-				cpu_to_le32(ATH12K_WMI_FLAG_MLO_ASSOC_LINK);
-
-		if (arg->ml.partner_info[i].primary_umac)
-			partner_info->flags |=
-				cpu_to_le32(ATH12K_WMI_FLAG_MLO_PRIMARY_UMAC);
-
-		if (arg->ml.partner_info[i].logical_link_idx_valid) {
-			v = cpu_to_le32(ATH12K_WMI_FLAG_MLO_LINK_ID_VALID);
-			partner_info->flags |= v;
+			partner_info->logical_link_idx =
+				cpu_to_le32(arg->ml.partner_info[i].logical_link_idx);
+			ptr += sizeof(*partner_info);
+		}
+	}
+
+	/* TTLM placeholder (zero-length ARRAY_STRUCT; non-MLO has no TTLM entries) */
+	tlv = ptr;
+	tlv->header = ath12k_wmi_tlv_hdr(WMI_TAG_ARRAY_STRUCT, 0);
+	ptr += TLV_HDR_SIZE;
+
+	/* Operating mode dummy TLV */
+	tlv = ptr;
+	tlv->header = ath12k_wmi_tlv_hdr(WMI_TAG_ARRAY_STRUCT, 0);
+	ptr += TLV_HDR_SIZE;
+
+	len = arg->flowq_args.enabled ? sizeof(*mpduq_params) : 0;
+	tlv = ptr;
+	tlv->header = ath12k_wmi_tlv_hdr(WMI_TAG_ARRAY_STRUCT, len);
+	ptr += TLV_HDR_SIZE;
+	if (arg->flowq_args.enabled) {
+		mpduq_params = ptr;
+		mpduq_params->tlv_header =
+			ath12k_wmi_tlv_cmd_hdr(WMI_TAG_MGMT_MPDU_FLOWQ_PARAMS, len);
+		mpduq_params->mgmt_mpduq_address =
+			cpu_to_le32(arg->flowq_args.mpduq_args.mgmt_mpduq_address);
+		mpduq_params->pn_addr_39_32 =
+			cpu_to_le32(arg->flowq_args.mpduq_args.pn_addr_39_32);
+		mpduq_params->pn_addr_31_0 =
+			cpu_to_le32(arg->flowq_args.mpduq_args.pn_addr_31_0);
+		ptr += sizeof(*mpduq_params);
+	}
+
+	len = arg->flowq_args.enabled ?
+				(arg->flowq_args.num_links * sizeof(*msduq_params)) : 0;
+	tlv = ptr;
+	tlv->header = ath12k_wmi_tlv_hdr(WMI_TAG_ARRAY_STRUCT, len);
+	ptr += TLV_HDR_SIZE;
+	if (arg->flowq_args.enabled) {
+		for (i = 0; i < arg->flowq_args.num_links; i++) {
+			struct ath12k_wmi_peer_assoc_msduq_arg *msduq;
+			u32 cmd_tag = WMI_TAG_MGMT_MSDU_FLOWQ_PARAMS;
+
+			msduq = &arg->flowq_args.msduq_args[i];
+			msduq_params = ptr;
+			msduq_params->tlv_header =
+				ath12k_wmi_tlv_cmd_hdr(cmd_tag, sizeof(*msduq_params));
+			msduq_params->mgmt_msduq_address =
+				cpu_to_le32(msduq->mgmt_msduq_address);
+			msduq_params->msdu_type =
+				le32_encode_bits(msduq->link_id, WMI_MGMTQ_LINK_ID);
+			msduq_params->msdu_type |=
+				le32_encode_bits(msduq->flow_type, WMI_MGMTQ_MSDU_TYPE);
+			ptr += sizeof(*msduq_params);
 		}
+	}
 
-		partner_info->logical_link_idx =
-			cpu_to_le32(arg->ml.partner_info[i].logical_link_idx);
-		ptr += sizeof(*partner_info);
+	len = arg->holq_args.enabled ? sizeof(*holq_params) : 0;
+	tlv = ptr;
+	tlv->header = ath12k_wmi_tlv_hdr(WMI_TAG_ARRAY_STRUCT, len);
+	ptr += TLV_HDR_SIZE;
+	if (arg->holq_args.enabled) {
+		holq_params = ptr;
+		holq_params->tlv_header =
+			ath12k_wmi_tlv_cmd_hdr(WMI_TAG_HOL_MSDU_FLOWQ_PARAMS, len);
+		holq_params->mpduq_msduq_number =
+			le32_encode_bits(arg->holq_args.peer_id, WMI_HOLQ_PEER_ID);
+		holq_params->mpduq_msduq_number |=
+			le32_encode_bits(arg->holq_args.tid, WMI_HOLQ_TID);
+		holq_params->mpduq_msduq_number |=
+			le32_encode_bits(arg->holq_args.mpdu_type, WMI_HOLQ_MPDU_TYPE);
+		holq_params->mpduq_msduq_number |=
+			le32_encode_bits(arg->holq_args.msdu_type, WMI_HOLQ_MSDU_TYPE);
+		holq_params->mpduq_address =
+			cpu_to_le32(arg->holq_args.mpduq_address);
+		holq_params->msduq_address =
+			cpu_to_le32(arg->holq_args.msduq_address);
+		holq_params->pn_addr_39_32 =
+			cpu_to_le32(arg->holq_args.pn_addr_39_32);
+		holq_params->pn_addr_31_0 =
+			cpu_to_le32(arg->holq_args.pn_addr_31_0);
+		ptr += sizeof(*holq_params);
 	}
 
-send:
 	ath12k_dbg(ar->ab, ATH12K_DBG_WMI,
 		   "wmi peer assoc vdev id %d assoc id %d peer mac %pM peer_flags %x rate_caps %x peer_caps %x listen_intval %d ht_caps %x max_mpdu %d nss %d phymode %d peer_mpdu_density %d vht_caps %x he cap_info %x he ops %x he cap_info_ext %x he phy %x %x %x peer_bw_rxnss_override %x peer_flags_ext %x eht mac_cap %x %x eht phy_cap %x %x %x peer_eht_ops %x\n",
 		   cmd->vdev_id, cmd->peer_associd, arg->peer_mac,
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index e8c9717ecfbb..d629db97baf2 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -2042,6 +2042,9 @@ enum wmi_tlv_tag {
 	WMI_TAG_RSSI_DBM_CONVERSION_TEMP_OFFSET_INFO,
 	WMI_TAG_HALPHY_CTRL_PATH_CMD_FIXED_PARAM = 0x442,
 	WMI_TAG_HALPHY_CTRL_PATH_EVENT_FIXED_PARAM,
+	WMI_TAG_MGMT_MPDU_FLOWQ_PARAMS = 0x514,
+	WMI_TAG_MGMT_MSDU_FLOWQ_PARAMS,
+	WMI_TAG_HOL_MSDU_FLOWQ_PARAMS,
 	WMI_TAG_MAC_PHY_CAPABILITIES_EXT2 = 0x526,
 	WMI_TAG_PDEV_SET_CUMAC_DEVICE = 0x57A,
 	WMI_TAG_PDEV_SET_CUMAC_COMPLETE = 0x57B,
@@ -2996,6 +2999,36 @@ struct wmi_vdev_create_mlo_params {
 	struct ath12k_wmi_mac_addr_params mld_macaddr;
 } __packed;
 
+#define WMI_MGMTQ_LINK_ID	GENMASK(2, 0)
+#define WMI_MGMTQ_MSDU_TYPE	GENMASK(7, 3)
+
+struct wmi_peer_assoc_msduq_params {
+	__le32 tlv_header;
+	__le32 msdu_type;
+	__le32 mgmt_msduq_address;
+} __packed;
+
+struct wmi_peer_assoc_mpduq_params {
+	__le32 tlv_header;
+	__le32 mgmt_mpduq_address;
+	__le32 pn_addr_31_0;
+	__le32 pn_addr_39_32;
+} __packed;
+
+#define WMI_HOLQ_PEER_ID	GENMASK(11, 0)
+#define WMI_HOLQ_TID		GENMASK(16, 12)
+#define WMI_HOLQ_MPDU_TYPE	GENMASK(21, 17)
+#define WMI_HOLQ_MSDU_TYPE	GENMASK(26, 22)
+
+struct wmi_peer_assoc_holq_params {
+	__le32 tlv_header;
+	__le32 mpduq_msduq_number;
+	__le32 mpduq_address;
+	__le32 msduq_address;
+	__le32 pn_addr_31_0;
+	__le32 pn_addr_39_32;
+} __packed;
+
 #define ATH12K_WMI_FLAG_MLO_ENABLED			BIT(0)
 #define ATH12K_WMI_FLAG_MLO_ASSOC_LINK			BIT(1)
 #define ATH12K_WMI_FLAG_MLO_PRIMARY_UMAC		BIT(2)
@@ -3981,6 +4014,37 @@ struct wmi_rate_set_arg {
 	u8 rates[WMI_MAX_SUPPORTED_RATES];
 };
 
+struct ath12k_wmi_peer_assoc_msduq_arg {
+	u32 link_id;
+	u32 flow_type;
+	u32 mgmt_msduq_address;
+};
+
+struct ath12k_wmi_peer_assoc_mpduq_arg {
+	u32 mgmt_mpduq_address;
+	u32 pn_addr_31_0;
+	u32 pn_addr_39_32;
+};
+
+struct ath12k_wmi_peer_assoc_flowq_arg {
+	bool enabled;
+	u8 num_links;
+	struct ath12k_wmi_peer_assoc_msduq_arg msduq_args[ATH12K_WMI_MLO_MAX_LINKS + 1];
+	struct ath12k_wmi_peer_assoc_mpduq_arg mpduq_args;
+};
+
+struct ath12k_wmi_peer_assoc_holq_arg {
+	bool enabled;
+	u32 peer_id;
+	u32 tid;
+	u32 mpdu_type;
+	u32 msdu_type;
+	u32 mpduq_address;
+	u32 msduq_address;
+	u32 pn_addr_31_0;
+	u32 pn_addr_39_32;
+};
+
 struct ath12k_wmi_peer_assoc_arg {
 	u32 vdev_id;
 	u32 peer_new_assoc;
@@ -4053,6 +4117,8 @@ struct ath12k_wmi_peer_assoc_arg {
 	bool is_assoc;
 	struct peer_assoc_mlo_params ml;
 	bool eht_disable_mcs15;
+	struct ath12k_wmi_peer_assoc_flowq_arg flowq_args;
+	struct ath12k_wmi_peer_assoc_holq_arg holq_args;
 };
 
 #define ATH12K_WMI_FLAG_MLO_ENABLED			BIT(0)
-- 
2.34.1


