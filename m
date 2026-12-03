Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4545606A32D
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 04:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3fcPEV79;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gpTpWXy6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YmrCzyCi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QIvaJRQ77eGjT3L74SDcPmRrTWIqp4XGioouSiXxWTE=; b=3fcPEV797F0Kkp
	4w+gGThhpBC87a//G9QXo5kSwW0zeaQv1Jum1RJ9DuEuD9df4AOP0DlZnsIbExnRv/fGLmPc2vHcB
	ZKMk/PzDqcBw8p31UUtXTvgfyREqjFL1K9s9SdNxKkLYCo7iCa6fGLFlNhMt2/LrAj5GiZMPn8DGB
	O4ChEUkHXpL1gBdF3tsswOSeGV9gkdg3fqvbyUup+/9YRMVSWMGCcE/ksPsRcV5vdpjse7fWfKCD8
	QO2WyRXP9NH0mvbAYBgsMI46NAkNJd8cSVpZv5x2HpbW0Hbh5wPnA/Rpi4JV5xwZ126DyrHOsea+y
	hIwxW9NmfCOVvcLucp4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZb-0000000DW1I-1rB0;
	Thu, 03 Dec 2026 04:37:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZV-0000000DVvh-2gGa
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 04:37:33 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3368vQ2090202
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 04:37:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QIvaJRQ77eG
	jT3L74SDcPmRrTWIqp4XGioouSiXxWTE=; b=gpTpWXy6oVPR9G2dWEFb/eiiQSA
	2mowXYKs3UB1BmHmcGddiiUm4BeZMGz5sdy4y39tFqzUbdyF4vLkTe/cD2vwJwkP
	0eQ3CqAOB66P9wC7MVPME86db3bNgEfoZPnCKc03Jj6fwLmfpNuLZ4qrVSK6hnT8
	CEqshwuP68y3HUZ0FGdMJSPtEMMk54G9CGsZs7ZTfHC149ABXh9H4JLlRPru4fy7
	C5r7a2kBYGtZRE4rgrDhmkEHFO5mpvdNA4mS+TAmO3z52DLKAV4RMahmdCya1VEx
	CAuIVmXMZ4C4h6nh/Wg8WkIgSpVNS6hkhS37j8MrGDxCKjtCigoo1J0w+uw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a3va3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 04:37:29 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386ad819860so12834856eec.0
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 20:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272648; x=1796877448; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIvaJRQ77eGjT3L74SDcPmRrTWIqp4XGioouSiXxWTE=;
        b=YmrCzyCiP10S7tzU8zpqvCvJ2TdFJP778Cm6T6Ma/g8De03ass2T6gGqEyO7103eva
         jMh4Cb0p+Oi7/VfiEA/M/Oi4mHeSyV3G3jjwRt5wsVNSEPWtzD8Bmy0cpH2lPoUydp3/
         Kxhr+/m+UAKl0Qh4S497rxSVLL7n5kA3AG5p5AE2j9vY8jpvA8KKCqBkLmgs4WOAqm1s
         YNtE0p1Qv6jqzveAzOANHntyFtlW8LSdm0eEqFC2IwNJAdZQjKrxw9Dcc5QvVwiKXyuF
         or74K8slxuWtYR9kqYREfiQBapZ7UhTcdTl7k20lG/GbRLcPLvYrABFIVfttduqC0ume
         brJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272648; x=1796877448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QIvaJRQ77eGjT3L74SDcPmRrTWIqp4XGioouSiXxWTE=;
        b=XXUSRXXlD0hmfPMhoEdRMeh2xS5xV+KifoeY9r41TfOGngXMNkP4VsRLRX8BtHQizB
         7zxus/WjHYugvel6Bc++hVVsA1c9ohRYxwP3H8v7olsRO03uYEPulwo9T35szm27msV9
         vr9CTrKMqcJhgVdMuo85kdiaw1k0TfIt4ZYk/d+F5ZCgIpRBtggO2/3irOTsk2A8E4Yh
         aGWKH0Vh8G/sXJnt+gi8503WWlKQieLt4QaSF+PZva+gXym1AoA0YS+zPJBY5dR2Vk+/
         FtMVPJaItzAa/7u/e/IH5PcC+1pJdTM+CuoYgHFPwcAXODB9ZO8qPeB2fZrppmYho420
         Hf5A==
X-Gm-Message-State: APuU4Z8EeKwXEm7mkKRJzjjQuukvTs6dw2bInwPnIsHhBgqr15i2E/1H
	185+5/l+8y7ODPemjTRR1CypclCfml9fqjnislLPgEXpXxMqmgTTOfvfHog25dRALrpX5hrrbE8
	0mAf9Hnh8CHW4ArLZnMSl8xktF5W10ADbIoDAAleT6nO2gYj82AYNlxe1pAfTylq7G+yFp4/I
X-Gm-Gg: AZFdTZfN3kiOAIvqKzP8NoO2UuYdoZrpc931l/MlPiB+BpX+PbPkQFpmGTkufo/KDoL
	6tqeWBDr6efXnNtREAp78mH2MxtZ21O6WbIwST+ozr/f8MN03HyihFoaYF7okZ5O1DRLM9fwpSP
	C1Z+rO5Opfg8BpvkRL49eNxTd3xzqbep59ayxBtWJa7jxmSDNlYG2Kre24dYWWwqjq19/r4PhPd
	TipKGNGgw0pZf9t4thS2yho7ZB908JsyCEkPyjsll6H4Ofmno/eYgwDaAuH9B6qAdb6h7aI97Ic
	RH+1gEie1lYt+JINEmFdVa7y1G39r03ZGMxpPdhmfFSSs5X/sNTMDQYtuecuILgAdDb1KtQv6re
	VwMT9gUJISjRMyedcT8E9FBhxXiGX4XV3m68HfHw0uXkeOo5CssZ2j3YJPx9+xCUqx6mijQSr9r
	z8f+8bA4Zo8gFR60szHTBOioN/S5SUh3fooRz2lqzUt5bZA1P2TUF/hbPHVk6resj0u+RU3LG5Q
	PDfM9k=
X-Received: by 2002:a05:7301:4209:b0:369:fc93:eda5 with SMTP id 5a478bee46e88-3857054b988mr45189713eec.39.1796272648462;
        Wed, 02 Dec 2026 20:37:28 -0800 (PST)
X-Received: by 2002:a05:7301:4209:b0:369:fc93:eda5 with SMTP id 5a478bee46e88-3857054b988mr45189692eec.39.1796272647894;
        Wed, 02 Dec 2026 20:37:27 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:27 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Madhavan Ganesan <madhavan.ganesan@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 07/10] wifi: ath12k: Refactor NSS handling to support firmware-advertised capabilities
Date: Thu,  3 Dec 2026 10:07:02 +0530
Message-Id: <20261203043705.2936613-8-sriram.ramachandran@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: sKI3QjrCjc_vGJgxUU6DVOHQlfPq2GOK
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b10f209 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=E32m6u4PYQRSZDhcC5oA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfXwYxi+hEPCKAR
 hlGug0MzhqOEam0aShbFIGtQXJpjj9Cta0fEFmhRVf6EQ2F4BsSHBr6scZDsjkLHkrar8xbxJ3D
 e//qPp/p14RTf7/gHsGqNQcAqubqQl5CD1uR0G52WmKOskBQtwFmhdcpyHD7EvlBE9xrpGWSdGV
 GRUuZCqxE0zBKU8IfTntel9gz0z0tdZTx0PqpmseFgvswLHJVzC6ydvOZW/MZQD+2Rrlko44QI2
 5cr+F3u4zbkANi9/qVAkifR1fix5aRkHiygyPJYt99jJhI2l10V1lT28HjUD1UNuVX5+Tyr+184
 nswQY8nQGUyj6ys6d5SHISaCHfA1pRKwnJb6PW5ZPR4XlHRt0Zbc6xyrtJeiriwSpicHqjqCkcn
 bdpbnJ/o7+Z9Js2x6yhEoHFOE/jwH5QOq/qcouUWaAEO+JOvPKPQkq4z/nL9S9jSbs6c1ZcAtxG
 TxdR+28GOH/iCJRag2w==
X-Proofpoint-GUID: sKI3QjrCjc_vGJgxUU6DVOHQlfPq2GOK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX+jVYvlgQNRys
 bCIlvKwUt9tAgR0kETUvannp43HjRjIyKBpoTmw50x5G1AeYucYk0R0tqLaQrVcCZgM6Mb4d9LW
 963x1OAQ2yfAOi0mDD9egNn3yVQRxBE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_203729_711904_0D22D7A0 
X-CRM114-Status: GOOD (  22.46  )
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

From: Madhavan Ganesan <madhavan.ganesan@oss.qualcomm.com>

The maximum number of spatial streams (NSS) supported by firmware may
differ from the hardware chain count. For example, QCN9575 5x5 hardware
supports a maximum of 4 spatial streams in single PHY mode despite
having 5 physical chains.

Wi-Fi 8 Firmware advertises maximum TX/RX NSS capabilities via the
WMI_MAC_PHY_CAPABILITIES_EXT2 structure to address this issue
and uses new nss_info field for max_tx_nss and max_rx_nss provides this
information. A value of zero means the capability was not advertised and
the driver falls back to the chainmask count.

This capability is currently only advertised by QCN9575 firmware and
existing devices that do not send WMI_TAG_MAC_PHY_CAPABILITIES_EXT2
are unaffected.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Madhavan Ganesan <madhavan.ganesan@oss.qualcomm.com>
Co-developed-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.h |   2 +
 drivers/net/wireless/ath/ath12k/mac.c  |  32 ++++++--
 drivers/net/wireless/ath/ath12k/wmi.c  | 108 +++++++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wmi.h  |  33 ++++++++
 4 files changed, 170 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 359fda7e9eab..04faee8ac057 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -858,6 +858,8 @@ struct ath12k_pdev_cap {
 	u32 mld_cap;
 	bool nss_ratio_enabled;
 	u8 nss_ratio_info;
+	u8 max_tx_nss;
+	u8 max_rx_nss;
 };
 
 struct mlo_timestamp {
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index d97cb9877ecb..e9d337b54316 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -2361,6 +2361,28 @@ ath12k_peer_assoc_h_vht_limit(u16 tx_mcs_set,
 	return tx_mcs_set;
 }
 
+static u32 ath12k_effective_tx_chains(struct ath12k *ar, u32 chainmask)
+{
+	u32 chains = hweight32(chainmask);
+
+	/* max_tx_nss == 0 means firmware did not advertise a cap; use chainmask */
+	if (ar->pdev->cap.max_tx_nss)
+		return min_t(u32, chains, ar->pdev->cap.max_tx_nss);
+
+	return chains;
+}
+
+static u32 ath12k_effective_rx_chains(struct ath12k *ar, u32 chainmask)
+{
+	u32 chains = hweight32(chainmask);
+
+	/* max_rx_nss == 0 means firmware did not advertise a cap; use chainmask */
+	if (ar->pdev->cap.max_rx_nss)
+		return min_t(u32, chains, ar->pdev->cap.max_rx_nss);
+
+	return chains;
+}
+
 static u8 ath12k_get_nss_160mhz(struct ath12k *ar,
 				u8 max_nss)
 {
@@ -9208,7 +9230,7 @@ static int __ath12k_set_antenna(struct ath12k *ar, u32 tx_ant, u32 rx_ant)
 		return ret;
 	}
 
-	ar->num_tx_chains = hweight32(tx_ant);
+	ar->num_tx_chains = ath12k_effective_tx_chains(ar, tx_ant);
 
 	ret = ath12k_wmi_pdev_set_param(ar, WMI_PDEV_PARAM_RX_CHAIN_MASK,
 					rx_ant, ar->pdev->pdev_id);
@@ -9218,7 +9240,7 @@ static int __ath12k_set_antenna(struct ath12k *ar, u32 tx_ant, u32 rx_ant)
 		return ret;
 	}
 
-	ar->num_rx_chains = hweight32(rx_ant);
+	ar->num_rx_chains = ath12k_effective_rx_chains(ar, rx_ant);
 
 	/* Reload HT/VHT/HE capability */
 	ath12k_mac_setup_ht_vht_cap(ar, &ar->pdev->cap, NULL);
@@ -10586,7 +10608,7 @@ int ath12k_mac_vdev_create(struct ath12k *ar, struct ath12k_link_vif *arvif)
 
 	ath12k_mac_update_vif_offload(arvif);
 
-	nss = hweight32(ar->cfg_tx_chainmask) ? : 1;
+	nss = ath12k_effective_tx_chains(ar, ar->cfg_tx_chainmask) ? : 1;
 	ret = ath12k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
 					    WMI_VDEV_PARAM_NSS, nss);
 	if (ret) {
@@ -15287,8 +15309,8 @@ static void ath12k_mac_setup(struct ath12k *ar)
 
 	ar->cfg_tx_chainmask = pdev->cap.tx_chain_mask;
 	ar->cfg_rx_chainmask = pdev->cap.rx_chain_mask;
-	ar->num_tx_chains = hweight32(pdev->cap.tx_chain_mask);
-	ar->num_rx_chains = hweight32(pdev->cap.rx_chain_mask);
+	ar->num_tx_chains = ath12k_effective_tx_chains(ar, pdev->cap.tx_chain_mask);
+	ar->num_rx_chains = ath12k_effective_rx_chains(ar, pdev->cap.rx_chain_mask);
 	ar->scan.arvif = NULL;
 	ar->vdev_id_11d_scan = ATH12K_11D_INVALID_VDEV_ID;
 
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 0bf199bc5b05..c07fa37d1c0c 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -102,6 +102,18 @@ struct ath12k_wmi_svc_rdy_ext2_parse {
 	bool twt_caps_done;
 	bool htt_msdu_idx_to_qtype_map_done;
 	bool dbs_or_sbs_cap_ext_done;
+	bool cus_bdf_ver_cap;
+	bool soft_calib_support;
+	bool wmi_coex_fix_channel_cap;
+	bool wmi_aux_dev_cap;
+	bool aoa_caps_exchange;
+	bool aoa_per_band_caps;
+	bool wmi_sar_flag_tlv_param;
+	bool wmi_power_boost_cap;
+	bool wmi_rssi_accuracy_improvement_cap;
+	bool ltf_cap;
+	bool chain_cap;
+	bool mac_phy_caps_ext2_done;
 };
 
 struct ath12k_wmi_rdy_parse {
@@ -157,6 +169,8 @@ static const struct ath12k_wmi_tlv_policy ath12k_wmi_tlv_policies[] = {
 		.min_len = sizeof(struct wmi_peer_delete_resp_event) },
 	[WMI_TAG_PEER_CREATE_RESP_EVENT] = {
 		.min_len = sizeof(struct ath12k_wmi_peer_create_conf_event) },
+	[WMI_TAG_MAC_PHY_CAPABILITIES_EXT2] = {
+		.min_len = sizeof(struct ath12k_wmi_caps_ext2_params) },
 	[WMI_TAG_PDEV_SET_CUMAC_COMPLETE] = {
 		.min_len = sizeof(struct wmi_mlo_send_cumac_complete_event) },
 	[WMI_TAG_OFFLOAD_BCN_TX_STATUS_EVENT] = {
@@ -5412,6 +5426,66 @@ static int ath12k_wmi_tlv_mac_phy_caps_ext(struct ath12k_base *ab, u16 tag,
 	return 0;
 }
 
+static int
+ath12k_wmi_tlv_mac_phy_caps_ext2_parse(struct ath12k_base *ab,
+				       const struct ath12k_wmi_caps_ext2_params *caps,
+				       struct ath12k_pdev *pdev)
+{
+	u32 nss_info;
+
+	nss_info = le32_to_cpu(caps->nss_info);
+	pdev->cap.max_tx_nss =
+		u32_get_bits(nss_info, WMI_MAC_PHY_CAPABILITIES_EXT2_MAX_TX_NSS_MASK);
+	pdev->cap.max_rx_nss =
+		u32_get_bits(nss_info, WMI_MAC_PHY_CAPABILITIES_EXT2_MAX_RX_NSS_MASK);
+
+	ath12k_dbg(ab, ATH12K_DBG_WMI,
+		   "wmi mac_phy_caps_ext2 pdev %d phy %d hw_mode %d wireless_modes_ext 0x%x max_tx_nss %d max_rx_nss %d\n",
+		   ath12k_wmi_caps_ext2_get_pdev_id(caps),
+		   le32_to_cpu(caps->phy_id),
+		   le32_to_cpu(caps->hw_mode_id),
+		   le32_to_cpu(caps->wireless_modes_ext),
+		   pdev->cap.max_tx_nss,
+		   pdev->cap.max_rx_nss);
+
+	return 0;
+}
+
+static int ath12k_wmi_tlv_mac_phy_caps_ext2(struct ath12k_base *ab, u16 tag,
+					    u16 len, const void *ptr,
+					    void *data)
+{
+	const struct ath12k_wmi_caps_ext2_params *caps = ptr;
+	int i = 0, ret;
+
+	if (tag != WMI_TAG_MAC_PHY_CAPABILITIES_EXT2)
+		return -EPROTO;
+
+	if (ab->hw_params->single_pdev_only) {
+		if (ab->wmi_ab.preferred_hw_mode != le32_to_cpu(caps->hw_mode_id))
+			return 0;
+	} else {
+		for (i = 0; i < ab->num_radios; i++) {
+			if (ab->pdevs[i].pdev_id ==
+			    ath12k_wmi_caps_ext2_get_pdev_id(caps))
+				break;
+		}
+
+		if (i == ab->num_radios)
+			return -EINVAL;
+	}
+
+	ret = ath12k_wmi_tlv_mac_phy_caps_ext2_parse(ab, caps, &ab->pdevs[i]);
+	if (ret) {
+		ath12k_warn(ab,
+			    "failed to parse extended 2 MAC PHY capabilities for pdev %d: %d\n",
+			    ab->pdevs[i].pdev_id, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 static void
 ath12k_wmi_update_freq_info(struct ath12k_base *ab,
 			    struct ath12k_svc_ext_mac_phy_info *mac_cap,
@@ -5924,6 +5998,40 @@ static int ath12k_wmi_svc_rdy_ext2_parse(struct ath12k_base *ab,
 			}
 
 			parse->dbs_or_sbs_cap_ext_done = true;
+		} else if (!parse->cus_bdf_ver_cap) {
+			parse->cus_bdf_ver_cap = true;
+		} else if (!parse->soft_calib_support) {
+			parse->soft_calib_support = true;
+		} else if (!parse->wmi_coex_fix_channel_cap) {
+			parse->wmi_coex_fix_channel_cap = true;
+		} else if (!parse->wmi_aux_dev_cap) {
+			parse->wmi_aux_dev_cap = true;
+		} else if (!parse->aoa_caps_exchange) {
+			parse->aoa_caps_exchange = true;
+		} else if (!parse->aoa_per_band_caps) {
+			parse->aoa_per_band_caps = true;
+		} else if (!parse->wmi_sar_flag_tlv_param) {
+			parse->wmi_sar_flag_tlv_param = true;
+		} else if (!parse->wmi_power_boost_cap) {
+			parse->wmi_power_boost_cap = true;
+		} else if (!parse->wmi_rssi_accuracy_improvement_cap) {
+			parse->wmi_rssi_accuracy_improvement_cap = true;
+		} else if (!parse->ltf_cap) {
+			parse->ltf_cap = true;
+		} else if (!parse->chain_cap) {
+			parse->chain_cap = true;
+		} else if (!parse->mac_phy_caps_ext2_done) {
+			ret = ath12k_wmi_tlv_iter(ab, ptr, len,
+						  ath12k_wmi_tlv_mac_phy_caps_ext2,
+						  parse);
+			if (ret) {
+				ath12k_warn(ab,
+					    "failed to parse EXT2 MAC PHY cap WMI TLV: %d\n",
+					    ret);
+				return ret;
+			}
+
+			parse->mac_phy_caps_ext2_done = true;
 		}
 
 		break;
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index dd14bda5d191..5fad7749cd5f 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -2042,6 +2042,7 @@ enum wmi_tlv_tag {
 	WMI_TAG_RSSI_DBM_CONVERSION_TEMP_OFFSET_INFO,
 	WMI_TAG_HALPHY_CTRL_PATH_CMD_FIXED_PARAM = 0x442,
 	WMI_TAG_HALPHY_CTRL_PATH_EVENT_FIXED_PARAM,
+	WMI_TAG_MAC_PHY_CAPABILITIES_EXT2 = 0x526,
 	WMI_TAG_PDEV_SET_CUMAC_DEVICE = 0x57A,
 	WMI_TAG_PDEV_SET_CUMAC_COMPLETE = 0x57B,
 	WMI_TAG_MAX
@@ -2820,6 +2821,8 @@ enum wmi_channel_width {
 
 #define WMI_MAX_EHTCAP_MAC_SIZE  2
 #define WMI_MAX_EHTCAP_PHY_SIZE  3
+#define WMI_MAX_UHRCAP_MAC_SIZE  4
+#define WMI_MAX_UHRCAP_PHY_SIZE  8
 #define WMI_MAX_EHTCAP_RATE_SET  3
 
 /* Used for EHT MCS-NSS array. Data at each array index follows the format given
@@ -2884,6 +2887,30 @@ struct ath12k_wmi_caps_ext_params {
 	__le32 mld_capability;
 } __packed;
 
+struct ath12k_wmi_caps_ext2_params {
+	__le32 hw_mode_id;
+	__le32 pdev_and_hw_link_ids;
+	__le32 phy_id;
+	__le32 wireless_modes_ext;
+	__le32 uhr_cap_mac_info_2ghz[WMI_MAX_UHRCAP_MAC_SIZE];
+	__le32 uhr_cap_mac_info_5ghz[WMI_MAX_UHRCAP_MAC_SIZE];
+	__le32 uhr_cap_phy_info_2ghz[WMI_MAX_UHRCAP_PHY_SIZE];
+	__le32 uhr_cap_phy_info_5ghz[WMI_MAX_UHRCAP_PHY_SIZE];
+	__le32 npca_capability;
+	struct ath12k_wmi_ppe_threshold_params uhr_ppet_2ghz;
+	struct ath12k_wmi_ppe_threshold_params uhr_ppet_5ghz;
+	/*
+	 * nss_info:
+	 * Bits  3:0  - Maximum supported Tx NSS
+	 * Bits  7:4  - Maximum supported Rx NSS
+	 * Bits 31:8  - Reserved
+	 */
+	__le32 nss_info;
+} __packed;
+
+#define WMI_MAC_PHY_CAPABILITIES_EXT2_MAX_TX_NSS_MASK	GENMASK(3, 0)
+#define WMI_MAC_PHY_CAPABILITIES_EXT2_MAX_RX_NSS_MASK	GENMASK(7, 4)
+
 /* 2 word representation of MAC addr */
 struct ath12k_wmi_mac_addr_params {
 	u8 addr[ETH_ALEN];
@@ -6749,6 +6776,12 @@ ath12k_wmi_caps_ext_get_hw_link_id(const struct ath12k_wmi_caps_ext_params *para
 	return le32_get_bits(param->pdev_and_hw_link_ids, WMI_CAPS_PARAMS_HW_LINK_ID);
 }
 
+static inline u32
+ath12k_wmi_caps_ext2_get_pdev_id(const struct ath12k_wmi_caps_ext2_params *param)
+{
+	return le32_get_bits(param->pdev_and_hw_link_ids, WMI_CAPS_PARAMS_PDEV_ID);
+}
+
 static inline u32
 ath12k_wmi_mac_phy_get_pdev_id(const struct ath12k_wmi_mac_phy_caps_params *param)
 {
-- 
2.34.1


