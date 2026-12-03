Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD15606A322
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 04:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lKJ4Hu/B;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmPYzoB2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnUI5Evk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i0uy6iB8aMnOGKkJNFwqd7wnIH9vcn3uU2VwYMV1c9s=; b=lKJ4Hu/BRcw6UB
	TfCi4fSiUCtp5reqmfrjZRj6lnhzoirl/DW9XsOc9UiqsnhA4B5T3AfzsEryglmzzy+a2TRFQn7Ry
	WqkKnTsBnAwvW/QZYlRA7qTRzQr3RV4ZMamuWdh73bRkuiPtv+kJ0qH5k2cHdf1vcjDPAZGx4o/Gg
	0S2W1SS6xb88IuU2wKi9DcDzWMPj8YLVs6eYw5nTPy+Zft+2dsDmhYMHIykbJ+MKG0exajvht6XS1
	T90IVQncRN5XrBQvpGwPgEKOZ5ozJIXaURX3ahwi+mMqy+J91PVmpFbFuC8jGPl88mD8wDHlSoZ0I
	VXNBbSqI0YBLFKH48d8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZt-0000000DWIz-2gyO;
	Thu, 03 Dec 2026 04:37:53 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZd-0000000DW4N-3IM4
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 04:37:51 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3361Em3562997
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 04:37:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=i0uy6iB8aMn
	OGKkJNFwqd7wnIH9vcn3uU2VwYMV1c9s=; b=EmPYzoB2mXKNzabBrlrSUe+mbQ7
	5tAh45FFPWc4SN+LHCFC4FOSwyzKTvXXVnoyP/+2G4KVQw3Aa45Vtl0vW66/Zj6x
	MrsCyTNq/MShU16LGKEJvpToO+68M3XH14XxV9YAV5LXhT5omd3Qn92C8Q4the1/
	RuIP1LCTUlnaC1xt2BVGhMrTRF8hWIsz7JCh7lZq8n3LDcQSEi38VG6chuIPacow
	qKrPU6m7iCbDEEUgL3e9+0xQ4TBdcITHMS+20o/qhO5Ip1z4iwSNFhKN3+A5Q3sc
	A0INepbivqX5iAH8xSJ4iIzy6knG0ef27oTamtgy/E/4QQWdFAIqcFLhtyA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq3sn0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 04:37:37 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3854627c1c8so17991688eec.1
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 20:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272656; x=1796877456; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i0uy6iB8aMnOGKkJNFwqd7wnIH9vcn3uU2VwYMV1c9s=;
        b=FnUI5EvkFhfCG28STMhAYFO1IAGk5m/i9CUndVAnqvrrfvmJYAtmPkMdT2tZxagZIc
         Oelolmddsxr0BDE4JQu73KpDAr9UmzSSzZw1AmhSmSieu+l0hj0X6wtBoNZSqvZf5tr6
         iWhHFZk/AQUXfXkxMNHEKpoCPl7K+nFqAz2Qf3fNTZ4yeJ5l9echs7HQ8PN1Ldz6RfQY
         MjYrDa+PFHNP8J4eURsMqxMvAm52tD8ur49lrSxoEQIgz5nh9QobIqHNj0F12eW3goBL
         6Is7lhUpu4UKtK+bT5dGjhVzjaDvUKbp7W4e+yJze9nwXYoI095KEnfEZwbTsUY+emlr
         Q2YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272656; x=1796877456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i0uy6iB8aMnOGKkJNFwqd7wnIH9vcn3uU2VwYMV1c9s=;
        b=2KIibXvor/s7NRNany6fNyVdYSXJrolD5aPHzkGT47FRzBOapP2tIrhMIP6MYvXFMq
         yEEn0tRqbYgiPkCY8K9vg6hQ0k1d2By9nSwIjVmbYn5+gx+IObQaDxrtyIKalCfUr7mJ
         3yLNvB/jaicgtnyW8b67Q7WJhRuvrOJAwH4TGYjWGsdr1F0G9ZfEShpj57cnAdfSrs8v
         1RMmxGRFVP5DfAxdIp6X+srPwbCpBzm59ENVUsVviNMEdMQtUxfIR9MgACuHvg4HoA+w
         1YJK+KzmWX38olxJ/cPZXkVgLTzC8ZTVVkD4aAtv6/3yYs7oDeBzwmQgwNQrc+gstl3v
         QfJQ==
X-Gm-Message-State: APuU4Z+EXgeUOA/7sggSGy93gYJuaNs5RdbsnYL60hu9DGnd9slKWDBe
	Zoy1IbDe2EBwSLVtohG820ur5fxmMe91ZsQXC4bKSGuuWHatVJPwax3290Y8N6rVYTI3SaA3zrf
	9pBpPM8ZKxd5OFzpRX52Z7RaVUHLT+DffJ75LiLWtXZF1rBYCKo1Jn1BhVO3387Q6WH8TmTXf
X-Gm-Gg: AZFdTZcfRVsc0dxR9BEbLrxsJL9Jh3mFIAxF4iQIyH+J7hDiZpHG6rt+OiWJD/W/HB1
	O4q2CVJyRPvwDcP7RifGvY6O4fIl6TDH5fQMBLKucmtfFom71XGf6a4XtKsur4MNlocBUH/ppgs
	3aOGDEj0s/6UJC8m+pgr6n6QyWzcfKTm7X3kGSHxLX5p80kPuV5jFrlY7T8Tzv0lSwixgjQ1t+7
	CgwVsHBXcTl1+/VGzld3yw5vvACuKu7H6zyYh+KleGvbB+l9P/4pVv1aCxZZIL4cw7bY1WC4ZSL
	EpDgmAaw39x61eMPjHdEJ9AV4zqVuXNVWUa9u7QdDnO+6Kpy8V7ZZUwCe4Vtex35HQWSSSt0PKE
	URAMhceVBp9Ahz5PibeF1yJBW0wjnFFAJjDbmQ51mCDscG3REtnv82d8AnqOlBc+R4rYyHpFKbD
	A78LQYRiUU6b6g2ey5rkM+DEsV52a631S4vFaolpNaISzwjiwinm/y7coQjhVigiTLcIkOGSeeY
	RcUuHU=
X-Received: by 2002:a05:7301:dd83:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-3865adbb03fmr35515513eec.7.1796272656273;
        Wed, 02 Dec 2026 20:37:36 -0800 (PST)
X-Received: by 2002:a05:7301:dd83:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-3865adbb03fmr35515496eec.7.1796272655685;
        Wed, 02 Dec 2026 20:37:35 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:35 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 10/10] wifi: ath12k: Add dp peer assoc arch ops and mac integration
Date: Thu,  3 Dec 2026 10:07:05 +0530
Message-Id: <20261203043705.2936613-11-sriram.ramachandran@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10f211 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=lInoTytrV53eyVBgJgMA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX7ZLTcdOsPm9G
 +QptMd8Jrq5Z6DN2lvaKQY95YiJ+qcN+WW4/0i52g6L6QiRvrm1NCZBJauNQjIG5dg3gjFJ97Z0
 PFlguh6wZnAayP1dfptrmH88b6CTncg=
X-Proofpoint-ORIG-GUID: SLzleK32HRLxmI15Xj7oM8E7UPAVDLdv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX/42WffBvwCrt
 AmhxOXqLUdRcHfFixRWxJiW5uo290/WDcBGK44t3boi4Ph3req7i90ReRfgWsEmObUPDsB1gCEG
 lmLojT1SJP7JOR+ZeK8zEZe049yiL+IgoB7hynGdMWP+3Lfebm1hHPqqFaVZHNPeu3PpxE5VEw5
 BdzhiFE5FApYEMtDC27gfHZRshuVHDhsaHH+51Z3Kx50VN5BtfqLgultIUfL0ebRTQyTCCyVYhq
 cABFNfC0eLHjBGLoTtJVllCThbAjh3xIdwymx5+rUJdXFtPhLkXkR98qBgfwj6aWPSB5UaqXFtM
 O7XfWqUaLhNTVsQvCNorYLafIC81IzGLVcctQeKqRuGXlZQ9RWcxTLtELL7TfpZoh3si7ym37GQ
 HAcEXr0/8sN9hnyqy2pOpGiIwByPMnUhhabivb5cIx2sfIxSP/lip84OcTxGc/AHxnwCmb8vOUY
 vsc3ilczUvkBbnlLp5A==
X-Proofpoint-GUID: SLzleK32HRLxmI15Xj7oM8E7UPAVDLdv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_203739_687228_2D270E3A 
X-CRM114-Status: GOOD (  20.64  )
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

Wi-Fi 8 devices require host-programmed management frame queue addresses in
the WMI PEER_ASSOC command and need the datapath layer to participate in
peer association. Without this, management traffic fails to flow after
association on such devices.

Introduce four new arch ops: peer_assoc, link_peer_assoc,
get_peer_mgmt_flowq, and get_peer_holq so the architecture-specific
datapath can participate in the peer association sequence.

peer_assoc and link_peer_assoc return 0 (treated as success/no-op) when
the op is unregistered, since Wi-Fi 7 has no dp participation in peer
assoc. get_peer_mgmt_flowq and get_peer_holq return -EOPNOTSUPP when
unregistered; ath12k_peer_assoc_h_flowq() and ath12k_peer_assoc_h_holq()
treat -EOPNOTSUPP as disabled and return 0, so peer association is not
aborted, as expected for Wi-Fi 7 devices.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>
Co-developed-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.h  |  57 ++++++++++
 drivers/net/wireless/ath/ath12k/mac.c | 155 ++++++++++++++++++++++++--
 2 files changed, 201 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index f439f43ed302..bac433ad0a7a 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -24,6 +24,7 @@ struct ath12k_link_vif;
 struct ath12k_ext_irq_grp;
 struct ath12k_dp_rx_tid;
 struct ath12k_dp_rx_tid_rxq;
+struct ath12k_dp_vif;
 
 struct ath12k_dp_profile_params {
 	u32 tx_comp_ring_size;
@@ -416,6 +417,16 @@ struct ath12k_dp_arch_ops {
 			   struct ath12k_dp_peer_create_params *params);
 	void (*peer_delete)(struct ath12k_hw *ah, u8 *addr,
 			    struct ieee80211_sta *sta);
+	int (*peer_assoc)(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
+			  struct ath12k_dp_vif *dp_vif, u8 *addr);
+	int (*link_peer_assoc)(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
+			       u8 *addr, u32 hw_link_id);
+	int (*get_peer_mgmt_flowq)(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
+				   u8 *addr,
+				   struct ath12k_wmi_peer_assoc_flowq_arg *flowq_args);
+	int (*get_peer_holq)(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
+			     u8 *addr,
+			     struct ath12k_wmi_peer_assoc_holq_arg *holq_args);
 };
 
 struct ath12k_device_dp_tx_err_stats {
@@ -705,6 +716,52 @@ ath12k_dp_arch_peer_delete(struct ath12k_dp *dp,
 	dp->ops->peer_delete(ah, addr, sta);
 }
 
+static inline int ath12k_dp_arch_peer_assoc(struct ath12k_dp *dp,
+					    struct ath12k_dp_hw *dp_hw,
+					    struct ath12k_dp_vif *dp_vif,
+					    u8 *addr)
+{
+	if (dp->ops && dp->ops->peer_assoc)
+		return dp->ops->peer_assoc(dp, dp_hw, dp_vif, addr);
+
+	return 0;
+}
+
+static inline int
+ath12k_dp_arch_link_peer_assoc(struct ath12k_dp *dp,
+			       struct ath12k_dp_hw *dp_hw,
+			       u8 *addr, u32 hw_link_id)
+{
+	if (dp->ops && dp->ops->link_peer_assoc)
+		return dp->ops->link_peer_assoc(dp, dp_hw, addr, hw_link_id);
+
+	return 0;
+}
+
+static inline int
+ath12k_dp_arch_get_peer_mgmt_flowq(struct ath12k_dp *dp,
+				   struct ath12k_dp_hw *dp_hw,
+				   u8 *addr,
+				   struct ath12k_wmi_peer_assoc_flowq_arg *flowq_args)
+{
+	if (dp->ops && dp->ops->get_peer_mgmt_flowq)
+		return dp->ops->get_peer_mgmt_flowq(dp, dp_hw, addr, flowq_args);
+
+	return -EOPNOTSUPP;
+}
+
+static inline int
+ath12k_dp_arch_get_peer_holq(struct ath12k_dp *dp,
+			     struct ath12k_dp_hw *dp_hw,
+			     u8 *addr,
+			     struct ath12k_wmi_peer_assoc_holq_arg *holq_args)
+{
+	if (dp->ops && dp->ops->get_peer_holq)
+		return dp->ops->get_peer_holq(dp, dp_hw, addr, holq_args);
+
+	return -EOPNOTSUPP;
+}
+
 static inline u32
 ath12k_dp_tx_comp_ring_size(const struct ath12k_dp_profile_params *p)
 {
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index c2e6e9601092..da780895caf1 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -3679,12 +3679,64 @@ static void ath12k_peer_assoc_h_mlo(struct ath12k_link_sta *arsta,
 	rcu_read_unlock();
 }
 
-static void ath12k_peer_assoc_prepare(struct ath12k *ar,
-				      struct ath12k_link_vif *arvif,
-				      struct ath12k_link_sta *arsta,
-				      struct ath12k_wmi_peer_assoc_arg *arg,
-				      bool reassoc)
+static int ath12k_peer_assoc_h_flowq(struct ath12k_link_sta *arsta,
+				     struct ath12k_link_vif *arvif,
+				     struct ath12k_wmi_peer_assoc_arg *arg)
+{
+	struct ieee80211_sta *sta = ath12k_ahsta_to_sta(arsta->ahsta);
+	struct ath12k *ar = arvif->ar;
+	int ret;
+
+	ret = ath12k_dp_arch_get_peer_mgmt_flowq(ar->ab->dp, &ar->ah->dp_hw,
+						 sta->addr,
+						 &arg->flowq_args);
+	if (ret == -EOPNOTSUPP) {
+		arg->flowq_args.enabled = false;
+		return 0;
+	}
+
+	if (ret) {
+		ath12k_warn(ar->ab, "failed to get peer mgmt flowq for %pM: %d\n",
+			    sta->addr, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int ath12k_peer_assoc_h_holq(struct ath12k_link_sta *arsta,
+				    struct ath12k_link_vif *arvif,
+				    struct ath12k_wmi_peer_assoc_arg *arg)
+{
+	struct ieee80211_sta *sta = ath12k_ahsta_to_sta(arsta->ahsta);
+	struct ath12k *ar = arvif->ar;
+	int ret;
+
+	ret = ath12k_dp_arch_get_peer_holq(ar->ab->dp, &ar->ah->dp_hw,
+					   sta->addr,
+					   &arg->holq_args);
+	if (ret == -EOPNOTSUPP) {
+		arg->holq_args.enabled = false;
+		return 0;
+	}
+
+	if (ret) {
+		ath12k_warn(ar->ab, "failed to get peer holq for %pM: %d\n",
+			    sta->addr, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int ath12k_peer_assoc_prepare(struct ath12k *ar,
+				     struct ath12k_link_vif *arvif,
+				     struct ath12k_link_sta *arsta,
+				     struct ath12k_wmi_peer_assoc_arg *arg,
+				     bool reassoc)
 {
+	int ret;
+
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
 	memset(arg, 0, sizeof(*arg));
@@ -3702,9 +3754,19 @@ static void ath12k_peer_assoc_prepare(struct ath12k *ar,
 	ath12k_peer_assoc_h_phymode(ar, arvif, arsta, arg);
 	ath12k_peer_assoc_h_smps(arsta, arg);
 	ath12k_peer_assoc_h_mlo(arsta, arg);
+	ret = ath12k_peer_assoc_h_flowq(arsta, arvif, arg);
+	if (ret)
+		return ret;
+
+	ret = ath12k_peer_assoc_h_holq(arsta, arvif, arg);
+	if (ret)
+		return ret;
 
 	arsta->peer_nss = arg->peer_nss;
+
 	/* TODO: amsdu_disable req? */
+
+	return 0;
 }
 
 static int ath12k_setup_peer_smps(struct ath12k *ar, struct ath12k_link_vif *arvif,
@@ -4078,7 +4140,13 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 		return;
 	}
 
-	ath12k_peer_assoc_prepare(ar, arvif, arsta, peer_arg, false);
+	ret = ath12k_peer_assoc_prepare(ar, arvif, arsta, peer_arg, false);
+	if (ret) {
+		ath12k_warn(ar->ab, "failed to prepare peer assoc for %pM: %d\n",
+			    bss_conf->bssid, ret);
+		rcu_read_unlock();
+		return;
+	}
 
 	/* link_sta->he_cap must be protected by rcu_read_lock */
 	ret = ath12k_mac_vif_recalc_sta_he_txbf(ar, arvif, &link_sta->he_cap, &hemode);
@@ -4106,6 +4174,14 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 	if (ret)
 		return;
 
+	ret = ath12k_dp_arch_link_peer_assoc(ar->ab->dp, &ar->ah->dp_hw,
+					     vif->cfg.ap_addr, ar->hw_link_id);
+	if (ret) {
+		ath12k_warn(ar->ab, "dp link peer assoc failed for %pM: %d\n",
+			    vif->cfg.ap_addr, ret);
+		return;
+	}
+
 	ret = ath12k_setup_peer_smps(ar, arvif, bss_conf->bssid,
 				     &link_sta->ht_cap, &link_sta->he_6ghz_capa);
 	if (ret) {
@@ -4590,6 +4666,13 @@ void ath12k_mac_op_vif_cfg_changed(struct ieee80211_hw *hw,
 			 * bss info does not exist
 			 */
 			info = ath12k_mac_get_link_bss_conf(arvif);
+			if (ath12k_dp_arch_peer_assoc(ar->ab->dp, &ar->ah->dp_hw,
+						      &ahvif->dp_vif,
+						      vif->cfg.ap_addr)) {
+				ath12k_warn(ar->ab, "dp peer assoc failed for %pM\n",
+					    vif->cfg.ap_addr);
+				return;
+			}
 			ath12k_bss_assoc(ar, arvif, info);
 
 			/* exclude assoc link as it is done above */
@@ -5093,10 +5176,18 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 	}
 
 	if (changed & BSS_CHANGED_ASSOC) {
-		if (vif->cfg.assoc)
+		if (vif->cfg.assoc) {
+			if (ath12k_dp_arch_peer_assoc(ar->ab->dp, &ar->ah->dp_hw,
+						      &ahvif->dp_vif,
+						      vif->cfg.ap_addr)) {
+				ath12k_warn(ar->ab, "dp peer assoc failed for %pM\n",
+					    vif->cfg.ap_addr);
+				return;
+			}
 			ath12k_bss_assoc(ar, arvif, info);
-		else
+		} else {
 			ath12k_bss_disassoc(ar, arvif);
+		}
 	}
 
 	if (changed & BSS_CHANGED_TXPOWER) {
@@ -6683,7 +6774,9 @@ static int ath12k_mac_station_assoc(struct ath12k *ar,
 	if (!peer_arg)
 		return -ENOMEM;
 
-	ath12k_peer_assoc_prepare(ar, arvif, arsta, peer_arg, reassoc);
+	ret = ath12k_peer_assoc_prepare(ar, arvif, arsta, peer_arg, reassoc);
+	if (ret)
+		return ret;
 
 	if (peer_arg->peer_nss < 1) {
 		ath12k_warn(ar->ab,
@@ -6735,6 +6828,14 @@ static int ath12k_mac_station_assoc(struct ath12k *ar,
 	if (reassoc)
 		return 0;
 
+	ret = ath12k_dp_arch_link_peer_assoc(ar->ab->dp, &ar->ah->dp_hw,
+					     sta->addr, ar->hw_link_id);
+	if (ret) {
+		ath12k_warn(ar->ab, "dp link peer assoc failed for %pM: %d\n",
+			    sta->addr, ret);
+		return ret;
+	}
+
 	ret = ath12k_setup_peer_smps(ar, arvif, arsta->addr,
 				     &link_sta->ht_cap, &link_sta->he_6ghz_capa);
 	if (ret) {
@@ -7040,8 +7141,14 @@ static void ath12k_sta_rc_update_wk(struct wiphy *wiphy, struct wiphy_work *wk)
 					    "failed to disable peer fixed rate for STA %pM ret %d\n",
 					    arsta->addr, err);
 
-			ath12k_peer_assoc_prepare(ar, arvif, arsta,
-						  peer_arg, true);
+			err = ath12k_peer_assoc_prepare(ar, arvif, arsta,
+							peer_arg, true);
+			if (err) {
+				ath12k_warn(ar->ab,
+					    "failed to prepare peer assoc for STA %pM: %d\n",
+					    arsta->addr, err);
+				return;
+			}
 
 			peer_arg->is_assoc = false;
 
@@ -8005,6 +8112,18 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 		}
 
 		ieee80211_set_active_links(vif, selected_links);
+	} else if (old_state == IEEE80211_STA_AUTH &&
+		   new_state == IEEE80211_STA_ASSOC &&
+		   (vif->type == NL80211_IFTYPE_AP ||
+		    vif->type == NL80211_IFTYPE_MESH_POINT ||
+		    vif->type == NL80211_IFTYPE_ADHOC)) {
+		ret = ath12k_dp_arch_peer_assoc(dp, &ah->dp_hw, &ahvif->dp_vif,
+						sta->addr);
+		if (ret) {
+			ath12k_hw_warn(ah, "unable to do dp assoc for sta %pM\n",
+				       sta->addr);
+			goto exit;
+		}
 	}
 
 	/* Handle all the other state transitions in generic way */
@@ -10683,6 +10802,20 @@ int ath12k_mac_vdev_create(struct ath12k *ar, struct ath12k_link_vif *arvif)
 			goto err_dp_peer_del;
 		}
 
+		ret = ath12k_dp_arch_peer_assoc(ab->dp,
+						&ah->dp_hw,
+						&ahvif->dp_vif,
+						arvif->bssid);
+		if (ret) {
+			ath12k_hw_warn(ah, "dp peer assoc failed for %pM: %d\n",
+				       arvif->bssid, ret);
+			/*
+			 * err_peer_del unwinds ath12k_peer_create() and falls
+			 * through to err_dp_peer_del to release the dp_peer.
+			 */
+			goto err_peer_del;
+		}
+
 		ret = ath12k_mac_set_kickout(arvif);
 		if (ret) {
 			ath12k_warn(ar->ab, "failed to set vdev %i kickout parameters: %d\n",
-- 
2.34.1


