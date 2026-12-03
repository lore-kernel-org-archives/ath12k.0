Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8A8606A32D
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 04:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wz3CCJjD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kLf4FgbA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E1cyEMOT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D609VxTv41g6WVvBetprIBFeLdoxt3JEOXvTWbmdIT8=; b=wz3CCJjDmmuEQM
	9L0Orsm3CWSl5OVBRXJoWBW2HhTWIOvXPnEv92I4/go5hqCh2Asvz8JsGcgyBjE0W3Xc+taS+ywHD
	TEYEoSqy3enTprro0tHuFVBTUSUcLC0tIVCkGLifg0k2NJr3AmWQhh0M0T6jiwzHfrTZZZwIztp7V
	AinbaT3Ra9EQ/xwho5Nl2lZBCKHa2IbfO2j2Zs92lpjcPZ1MGgj4ZjCxLAV/UMSDKMTvZP26rg6Vx
	oqSlVTp7hFJlr551ulQEK6jeovIUHEb02oYP/f9jNxR5dGANbRVp1+ShpIxCiWve6CM+hJ88VtSFH
	1ONRBZBeM10ta74ARJ9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZK-0000000DVmi-3vtJ;
	Thu, 03 Dec 2026 04:37:18 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZH-0000000DVll-1KW3
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 04:37:16 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3367LK894000
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 04:37:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=D609VxTv41g
	6WVvBetprIBFeLdoxt3JEOXvTWbmdIT8=; b=kLf4FgbA0orVagdRiaq+sECfQKv
	oz+i3vx6QfKmi6wLEsYfMgn9c+02+nFAoVRJ0SP2O8R/V6gxsmkfL9UgwI8d361J
	9lPa7C9S+XnTm75m9jAiKCcusDo4HU/hSFmaTB4dLn/PHLKeHsSN9Afn+rpBDlMZ
	S1RORhw1c6gcYKBdAB+fbON72EmL85vbBm3pzOx+6Mk35Y5bgdU7++5kozcDatg8
	hh7sC0WlRsyubcy3YgA4pxnRFCMXBm3o9JAHsjz745tQ1Qbrin/hnSz2HBfeU6x2
	zVtkv0Q+H2cLshPupcm/9zUBnErNymNMCvQkmgKdOXvWP42i/Vq+6X7LN0w==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9ekbqg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 04:37:14 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso20391548eec.0
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 20:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272634; x=1796877434; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D609VxTv41g6WVvBetprIBFeLdoxt3JEOXvTWbmdIT8=;
        b=E1cyEMOT8aqGxd3c/nLJxkxBKKzG16x1QU51+e6DprCAZz3SVwGA1askg1bW128/4D
         yaDSOUJRRJyoLujKn82LOMh4zVXFAH3fGIyf5Dhl8IWTcp5xykW9P7ccTAuhuDeOMqMQ
         a5wXLcmpd5r3DXIpLB9d0OSft1Sjw3xOUIShIhNUK5GJW0GgLBegJgIElgJfrt7AtqE+
         idtKyJ++2WxQFQNsQk/8Tk79B7kR+YGod9bwvJn3c/vCw2t4trwGPqcvCvF+nhxWOH6s
         061zsGRfo4lk7XMkX/jgaOkCCxSeADKdMZg+wt6p68OjD5w14AH2ptEgMgyIGXcpOQD9
         R8Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272634; x=1796877434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D609VxTv41g6WVvBetprIBFeLdoxt3JEOXvTWbmdIT8=;
        b=qCUYUEPEXEaJ9XdPaVsYTYnJ/fX5FkvABdJyF8TVDwzM4pPD7CHmx2hYeZ5WdU59ZL
         vGI40hWHM91xa5bXS0zf+x84e2rqdJ+BdIiJIwhv3ALwftMCHm+oFn8ak3skenE37rmX
         TrszNv/ma5hJwLkIVj81kzZX6bBlMDW4dDCxunw1IA+7bSrBCNxvnuxx8poIJ4gTM7+7
         Ztpsh05WS8jqE9wcjCB1Gc9BWP8erulGN7lhTSlS9Ymc7yLnaRl+UheaZD28J3Gj5dTZ
         B0YjKvDWAKl2foJ/f/zL/UwKylm4jMj2i19B4zNCk5BxyP1gDt2BtbIXsZIGlyaFvFP8
         W4wA==
X-Gm-Message-State: APuU4Z/NFiO2bJThQJH0UZ070ihRbqEgsouvNdKn6K+745TX9/uILalo
	KRVmlEz3zbgLqTdaLY0IURgXJlO60Uqc++0GuCGnZWubrXtc3uUC4W/v0WQwmU6CDYW9eWQsRvK
	xdziBI53oTkM8tGp2QATBlVdgSRXuf23SRwVFud40bdDXBBncdQghthbxHQSLuB68L+x8nUNH
X-Gm-Gg: AZFdTZdrP3Zhf50FYLHRO/rv2uNrBdjYxgJp7wLbYbMsQNM7Cdw3/LZwQCAoo/U2pXY
	uKNv+8C9NqCLZ5Jr6jVaTDPDPJI6hzUtrxBG4qSFzkd39LWeRgpsQZ2GdAnUxmONZ3vtPZC7bzD
	c2sqcXV8aYPDaSBVGxR4+hohVSxCZN/nr8tsnRVV8PuIYPxkJ0ASuJCBGZvE3JGEOFpgDuZQMKK
	5n/bYrGIp7GWXjm17Y9h37ms+p06y+QeLD8+kBhkuYGyCK+d9bE6emRv5d8/yorw8pVN1Zc2rPj
	AIUxtITbX4ljiR4m6OHqBvgEth+Belh48m4Ph241x22IV3IVjIZDbyV9attdFnVhiULaoJ4zs6v
	VWJ7JFE4hDOwmcylJgQ7WFEzoh4AKfg1DxgvvmCFzrFWzZ9MIdH3A3Byhq1QRM9PQnPijyQcASH
	qW9tt5meCI1hIMyf/TnejZg7qASll3ClL2PY1pIqNR/fEV/fkh4UtyScSwTqYUjqRGoxFrc8l0r
	ucaQbI=
X-Received: by 2002:a05:693c:8817:20b0:387:312c:1d5f with SMTP id 5a478bee46e88-387312c1dccmr4705651eec.21.1796272633593;
        Wed, 02 Dec 2026 20:37:13 -0800 (PST)
X-Received: by 2002:a05:693c:8817:20b0:387:312c:1d5f with SMTP id 5a478bee46e88-387312c1dccmr4705632eec.21.1796272632876;
        Wed, 02 Dec 2026 20:37:12 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:12 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 01/10] wifi: ath12k: Refactor peer handling for Wi-Fi 8
Date: Thu,  3 Dec 2026 10:06:56 +0530
Message-Id: <20261203043705.2936613-2-sriram.ramachandran@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX28Pdk8zeYFJE
 bQRcWl8sHVC9tMeC4jwd5j6FElVeKFWejOxnHcQvwMkC1Fo+a1aTzXDdu/3JFCqPsHZvMOs0MDZ
 QhaGqMUHzY+GSyaNQZU4kNWXUPXGhqI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX8quUt6RFoSSQ
 dpujlbiEjBc3f1kyV7NzZhBzGOlXI3KppJLTwTaQOcEAxwrhRwuoTxSn/wlsr7L1vvJTg4Ok9dE
 GuZdc6cGAkDWT+L/26Sqphf7LxJ5GtpgxXuUGKcERxMb0+pVLowdy0fs/RsLHU5glqcHJgBJMXj
 kBaNkvT6zMjlfA6Dt/TDCjG2whX6n1ErNPMHgmZGKsj+IQLOQJx3gCTWRN/IVEcrLwjdrxFyPiK
 XGy3/NqK6z1wP+oOXdEyBI43nt0oz+euwCQawvsmhxztEB8vlGyhTEtECymg5RE0C+LMoZ7uxlK
 cBY3DCs1dQ0U2uldEeQYJyecIYX1a2me7vNqKDSmMpXB6vx8xx57Zx+8egZbd4x/fGfHaFAaev0
 1R1T/vu+whDUYwYrd0HmsHmha6Ex5MNvJIjSZfA4w7bpVNaQzdfREk0kh+qXnl8XlflC9Ng0L/T
 YtpAYY51QQqisa4axeA==
X-Proofpoint-GUID: KOZDf8Uq6Vmhc7mbvvixMAgBQUocMAIx
X-Proofpoint-ORIG-GUID: KOZDf8Uq6Vmhc7mbvvixMAgBQUocMAIx
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b10f1fa cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=wFmPK5UXZPrvAw3qw9oA:9 a=PxkB5W3o20Ba91AHUih5:22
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
X-CRM114-CacheID: sfid-20261202_203715_375404_8F702D49 
X-CRM114-Status: GOOD (  21.47  )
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

Wi-Fi 8 requires different peer management from the current common
implementation. Separate peer lifecycle operations by architecture so
each generation can provide its own peer creation and deletion.

Move Wi-Fi 7 peer create and delete implementations into its
architecture-specific layer and route the common peer operations
through architecture callbacks. This enables Wi-Fi 8 to provide
its own peer management without changing the shared peer path.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>
Co-developed-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.h          |  22 ++++
 drivers/net/wireless/ath/ath12k/dp_cmn.h      |   1 +
 drivers/net/wireless/ath/ath12k/dp_peer.c     | 101 ++----------------
 drivers/net/wireless/ath/ath12k/dp_peer.h     |   9 +-
 drivers/net/wireless/ath/ath12k/mac.c         |  30 ++++--
 .../net/wireless/ath/ath12k/wifi7/Makefile    |   3 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp.c    |   3 +
 .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |  97 +++++++++++++++++
 .../net/wireless/ath/ath12k/wifi7/dp_peer.h   |  18 ++++
 9 files changed, 181 insertions(+), 103 deletions(-)
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h

diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index 82724b87733a..d7a1ecd7cb0b 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -16,6 +16,7 @@
 #define MAX_RXDMA_PER_PDEV     2
 
 struct ath12k_base;
+struct ath12k_hw;
 struct ath12k_dp_link_peer;
 struct ath12k_dp;
 struct ath12k_vif;
@@ -405,6 +406,10 @@ struct ath12k_dp_arch_ops {
 	void (*peer_rx_tid_qref_reset)(struct ath12k_base *ab, u16 peer_id, u16 tid);
 	int (*rx_tid_delete_handler)(struct ath12k_base *ab,
 				     struct ath12k_dp_rx_tid_rxq *rx_tid);
+	int (*peer_create)(struct ath12k_hw *ah,
+			   struct ath12k_dp_peer_create_params *params);
+	void (*peer_delete)(struct ath12k_hw *ah, u8 *addr,
+			    struct ieee80211_sta *sta);
 };
 
 struct ath12k_device_dp_tx_err_stats {
@@ -670,6 +675,23 @@ ath12k_dp_to_pdev_dp(struct ath12k_dp *dp, u8 pdev_idx)
 	return rcu_dereference(dp->dp_pdevs[pdev_idx]);
 }
 
+static inline int
+ath12k_dp_arch_peer_create(struct ath12k_dp *dp,
+			   struct ath12k_hw *ah,
+			   struct ath12k_dp_peer_create_params *params)
+{
+	return dp->ops->peer_create(ah, params);
+}
+
+static inline void
+ath12k_dp_arch_peer_delete(struct ath12k_dp *dp,
+			   struct ath12k_hw *ah,
+			   u8 *addr,
+			   struct ieee80211_sta *sta)
+{
+	dp->ops->peer_delete(ah, addr, sta);
+}
+
 static inline u32
 ath12k_dp_tx_comp_ring_size(const struct ath12k_dp_profile_params *p)
 {
diff --git a/drivers/net/wireless/ath/ath12k/dp_cmn.h b/drivers/net/wireless/ath/ath12k/dp_cmn.h
index ff011fafc175..317da91ea92a 100644
--- a/drivers/net/wireless/ath/ath12k/dp_cmn.h
+++ b/drivers/net/wireless/ath/ath12k/dp_cmn.h
@@ -79,6 +79,7 @@ struct ath12k_per_peer_tx_stats {
 };
 
 struct ath12k_dp_peer_create_params {
+	u8 addr[ETH_ALEN];
 	struct ieee80211_sta *sta;
 	bool is_mlo;
 	u16 peer_id;
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
index 5dc7f08e6292..dc3da9e6d38a 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.c
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.c
@@ -394,8 +394,8 @@ struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr(struct ath12k_dp_hw *dp_hw, u
 }
 EXPORT_SYMBOL(ath12k_dp_peer_find_by_addr);
 
-static void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
-					  struct ath12k_dp_peer *dp_peer)
+void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
+				   struct ath12k_dp_peer *dp_peer)
 {
 	u32 hash;
 
@@ -404,6 +404,7 @@ static void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
 	hash = ath12k_dp_peer_addr_hash(dp_peer->addr);
 	hash_add(dp_hw->peer_hash, &dp_peer->hash_node, hash);
 }
+EXPORT_SYMBOL(ath12k_dp_peer_hash_table_add);
 
 void ath12k_dp_peer_hash_table_delete(struct ath12k_dp_hw *dp_hw,
 				      struct ath12k_dp_peer *dp_peer)
@@ -412,6 +413,7 @@ void ath12k_dp_peer_hash_table_delete(struct ath12k_dp_hw *dp_hw,
 
 	hash_del(&dp_peer->hash_node);
 }
+EXPORT_SYMBOL(ath12k_dp_peer_hash_table_delete);
 
 struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr_and_sta(struct ath12k_dp_hw *dp_hw,
 							   u8 *addr,
@@ -430,11 +432,13 @@ struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr_and_sta(struct ath12k_dp_hw *
 
 	return NULL;
 }
+EXPORT_SYMBOL(ath12k_dp_peer_find_by_addr_and_sta);
 
-static struct ath12k_dp_peer *ath12k_dp_peer_create_find(struct ath12k_dp_hw *dp_hw,
-							 u8 *addr,
-							 struct ieee80211_sta *sta,
-							 bool mlo_peer)
+struct ath12k_dp_peer *
+ath12k_dp_peer_create_find(struct ath12k_dp_hw *dp_hw,
+			   u8 *addr,
+			   struct ieee80211_sta *sta,
+			   bool mlo_peer)
 {
 	struct ath12k_dp_peer *dp_peer;
 	u32 hash;
@@ -452,6 +456,7 @@ static struct ath12k_dp_peer *ath12k_dp_peer_create_find(struct ath12k_dp_hw *dp
 
 	return NULL;
 }
+EXPORT_SYMBOL(ath12k_dp_peer_create_find);
 
 /*
  * Index of ath12k_dp_peer for MLO client is same as peer id of ath12k_dp_peer,
@@ -510,90 +515,6 @@ ath12k_dp_link_peer_find_by_peerid(struct ath12k_pdev_dp *dp_pdev, u16 peer_id)
 }
 EXPORT_SYMBOL(ath12k_dp_link_peer_find_by_peerid);
 
-int ath12k_dp_peer_create(struct ath12k_dp_hw *dp_hw, u8 *addr,
-			  struct ath12k_dp_peer_create_params *params)
-{
-	struct ath12k_dp_peer *dp_peer;
-
-	spin_lock_bh(&dp_hw->peer_lock);
-	dp_peer = ath12k_dp_peer_create_find(dp_hw, addr, params->sta, params->is_mlo);
-	if (dp_peer) {
-		spin_unlock_bh(&dp_hw->peer_lock);
-		return -EEXIST;
-	}
-	spin_unlock_bh(&dp_hw->peer_lock);
-
-	dp_peer = kzalloc_obj(*dp_peer, GFP_ATOMIC);
-	if (!dp_peer)
-		return -ENOMEM;
-
-	ether_addr_copy(dp_peer->addr, addr);
-	dp_peer->sta = params->sta;
-	dp_peer->is_mlo = params->is_mlo;
-
-	/*
-	 * For MLO client, the ML peer ID, either known or PENDING, needs to be
-	 * initialized here since the following logic depends on it.
-	 *
-	 * For non-MLO client, host gets link peer ID from firmware and will be
-	 * assigned at the time of link peer creation
-	 */
-	dp_peer->peer_id = params->is_mlo ? params->peer_id : ATH12K_DP_PEER_ID_INVALID;
-	dp_peer->ucast_ra_only = params->ucast_ra_only;
-
-	dp_peer->sec_type = HAL_ENCRYPT_TYPE_OPEN;
-	dp_peer->sec_type_grp = HAL_ENCRYPT_TYPE_OPEN;
-
-	dp_peer->free_slot_map = U16_MAX;
-
-	spin_lock_bh(&dp_hw->peer_lock);
-
-	ath12k_dp_peer_hash_table_add(dp_hw, dp_peer);
-
-	/*
-	 * For an MLO client whose ML peer ID is allocated by the host, the
-	 * peer_id is known here and the dp_peer can be added to the RCU
-	 * table using it. For an MLO client on chips where the firmware
-	 * allocates the ID, peer_id is ATH12K_MLO_PEER_ID_PENDING and the
-	 * RCU table publish is deferred to the
-	 * HTT_T2H_MSG_TYPE_MLO_RX_PEER_MAP handler. For a non-MLO client
-	 * the publish happens later, at the time of assignment of
-	 * ath12k_dp_link_peer to ath12k_dp_peer.
-	 */
-	if (dp_peer->is_mlo &&
-	    dp_peer->peer_id != ATH12K_MLO_PEER_ID_PENDING)
-		rcu_assign_pointer(dp_hw->dp_peers[dp_peer->peer_id], dp_peer);
-
-	spin_unlock_bh(&dp_hw->peer_lock);
-
-	return 0;
-}
-
-void ath12k_dp_peer_delete(struct ath12k_dp_hw *dp_hw, u8 *addr,
-			   struct ieee80211_sta *sta)
-{
-	struct ath12k_dp_peer *dp_peer;
-
-	spin_lock_bh(&dp_hw->peer_lock);
-
-	dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw, addr, sta);
-	if (!dp_peer) {
-		spin_unlock_bh(&dp_hw->peer_lock);
-		return;
-	}
-
-	if (dp_peer->is_mlo &&
-	    dp_peer->peer_id != ATH12K_MLO_PEER_ID_PENDING)
-		rcu_assign_pointer(dp_hw->dp_peers[dp_peer->peer_id], NULL);
-
-	ath12k_dp_peer_hash_table_delete(dp_hw, dp_peer);
-
-	spin_unlock_bh(&dp_hw->peer_lock);
-
-	synchronize_rcu();
-	kfree(dp_peer);
-}
-
 int ath12k_dp_peer_alloc_logical_link_id(struct ath12k_dp *dp,
 					 struct ath12k_dp_link_peer *peer)
 {
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
index 0a2b9d1814a5..5357b812959d 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.h
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.h
@@ -185,10 +185,6 @@ int ath12k_dp_link_peer_rhash_add(struct ath12k_dp *dp,
 				  struct ath12k_dp_link_peer *peer);
 void ath12k_dp_link_peer_rhash_delete(struct ath12k_dp *dp,
 				      struct ath12k_dp_link_peer *peer);
-int ath12k_dp_peer_create(struct ath12k_dp_hw *dp_hw, u8 *addr,
-			  struct ath12k_dp_peer_create_params *params);
-void ath12k_dp_peer_delete(struct ath12k_dp_hw *dp_hw, u8 *addr,
-			   struct ieee80211_sta *sta);
 struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr(struct ath12k_dp_hw *dp_hw, u8 *addr);
 struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr_and_sta(struct ath12k_dp_hw *dp_hw,
 							   u8 *addr,
@@ -201,6 +197,9 @@ ath12k_dp_link_peer_find_by_peerid(struct ath12k_pdev_dp *dp_pdev, u16 peer_id);
 void ath12k_dp_link_peer_free(struct ath12k_dp_link_peer *peer);
 int ath12k_dp_peer_fixup_peer_id(struct ath12k_base *ab, const u8 *peer_addr,
 				 u16 peer_id);
+struct ath12k_dp_peer *ath12k_dp_peer_create_find(struct ath12k_dp_hw *dp_hw, u8 *addr,
+						  struct ieee80211_sta *sta,
+						  bool is_mlo);
 
 static inline struct ieee80211_sta *__must_check
 ath12k_dp_peer_get_sta(const struct ath12k_dp_peer *peer)
@@ -215,6 +214,8 @@ ath12k_dp_link_peer_get_sta(const struct ath12k_dp_link_peer *link_peer)
 		link_peer->dp_peer->sta : NULL;
 }
 
+void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
+				   struct ath12k_dp_peer *dp_peer);
 void ath12k_dp_peer_hash_table_delete(struct ath12k_dp_hw *dp_hw,
 				      struct ath12k_dp_peer *dp_peer);
 #endif
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 51ee44e72abf..4850fb6a77f5 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -16,6 +16,7 @@
 #include "hw.h"
 #include "dp_tx.h"
 #include "dp_rx.h"
+#include "dp_peer.h"
 #include "testmode.h"
 #include "peer.h"
 #include "debugfs.h"
@@ -1269,7 +1270,8 @@ void ath12k_mac_peer_cleanup_all(struct ath12k *ar)
 	list_for_each_entry_safe_reverse(arvif, tmp_vif, &ar->arvifs, list) {
 		if ((arvif->ahvif->vdev_type == WMI_VDEV_TYPE_AP) &&
 		    (arvif->link_id < IEEE80211_MLD_MAX_NUM_LINKS)) {
-			ath12k_dp_peer_delete(dp_hw, arvif->bssid, NULL);
+			ath12k_dp_arch_peer_delete(ar->ab->dp, ar->ah, arvif->bssid,
+						   NULL);
 			arvif->num_stations = 0;
 		}
 	}
@@ -4329,7 +4331,8 @@ static void ath12k_mac_remove_link_interface(struct ieee80211_hw *hw,
 				    arvif->vdev_id, arvif->link_id, ret);
 
 		if (arvif->link_id < IEEE80211_MLD_MAX_NUM_LINKS)
-			ath12k_dp_peer_delete(&ah->dp_hw, arvif->bssid, NULL);
+			ath12k_dp_arch_peer_delete(ar->ab->dp, ah, arvif->bssid,
+						   NULL);
 	}
 	ath12k_mac_vdev_delete(ar, arvif);
 }
@@ -7824,8 +7827,16 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 	u16 selected_links = 0;
 	u8 link_id = 0, i;
 	struct ath12k *ar;
-	int ret = -EINVAL;
+	/*
+	 * Since ath12k driver does not support cross generation Wi-Fi devices
+	 * participating in the same hardware group, all participating links
+	 * belong to the same Wi-Fi generation (Wi-Fi 7 or Wi-Fi 8) and share
+	 * the same dp->ops.
+	 * We use radio[0] to derive 'dp' and use it across this function.
+	 */
+	struct ath12k_dp *dp = ath12k_ah_to_ar(ah, 0)->ab->dp;
 	struct ath12k_dp_peer_create_params dp_params = {};
+	int ret = -EINVAL;
 
 	lockdep_assert_wiphy(hw->wiphy);
 
@@ -7869,11 +7880,12 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 		}
 
 		dp_params.sta = sta;
+		ether_addr_copy(dp_params.addr, sta->addr);
 
 		if (vif->type == NL80211_IFTYPE_AP)
 			dp_params.ucast_ra_only = true;
 
-		ret = ath12k_dp_peer_create(&ah->dp_hw, sta->addr, &dp_params);
+		ret = ath12k_dp_arch_peer_create(dp, ah, &dp_params);
 		if (ret) {
 			ath12k_hw_warn(ah, "unable to create ath12k_dp_peer for sta %pM, ret: %d",
 				       sta->addr, ret);
@@ -7993,7 +8005,7 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 		if (sta->mlo)
 			ath12k_mac_ml_station_remove(ahvif, ahsta);
 
-		ath12k_dp_peer_delete(&ah->dp_hw, sta->addr, sta);
+		ath12k_dp_arch_peer_delete(dp, ah, sta->addr, sta);
 	}
 
 	ret = 0;
@@ -8002,7 +8014,7 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 free_unassign_link:
 	ath12k_mac_free_unassign_link_sta(ah, ahsta, link_id);
 peer_delete:
-	ath12k_dp_peer_delete(&ah->dp_hw, sta->addr, sta);
+	ath12k_dp_arch_peer_delete(dp, ah, sta->addr, sta);
 ml_peer_id_clear:
 	if (sta->mlo)
 		ath12k_peer_ml_free(ah, ahsta);
@@ -10589,7 +10601,8 @@ int ath12k_mac_vdev_create(struct ath12k *ar, struct ath12k_link_vif *arvif)
 		params.ucast_ra_only = true;
 
 		if (arvif->link_id < IEEE80211_MLD_MAX_NUM_LINKS) {
-			ret = ath12k_dp_peer_create(&ah->dp_hw, arvif->bssid, &params);
+			ether_addr_copy(params.addr, arvif->bssid);
+			ret = ath12k_dp_arch_peer_create(ab->dp, ah, &params);
 			if (ret) {
 				ath12k_warn(ab, "failed to vdev %d create dp_peer for AP: %d\n",
 					    arvif->vdev_id, ret);
@@ -10719,7 +10732,8 @@ int ath12k_mac_vdev_create(struct ath12k *ar, struct ath12k_link_vif *arvif)
 
 err_dp_peer_del:
 	if (dp_peer_created)
-		ath12k_dp_peer_delete(&ah->dp_hw, arvif->bssid, NULL);
+		ath12k_dp_arch_peer_delete(ab->dp, ah, arvif->bssid,
+					   NULL);
 
 err_vdev_del:
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/Makefile b/drivers/net/wireless/ath/ath12k/wifi7/Makefile
index 45b561cdba4b..d5ad76da4d3a 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/Makefile
+++ b/drivers/net/wireless/ath/ath12k/wifi7/Makefile
@@ -15,6 +15,7 @@ ath12k_wifi7-y += core.o \
 		  hal.o \
 		  hal_qcn9274.o \
 		  hal_wcn7850.o \
-		  hal_qcc2072.o
+		  hal_qcc2072.o \
+		  dp_peer.o
 
 ath12k_wifi7-$(CONFIG_ATH12K_AHB) += ahb.o
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp.c b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
index 397da016bc78..b8b915884c7f 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
@@ -10,6 +10,7 @@
 #include "hal_desc.h"
 #include "../dp_mon.h"
 #include "dp_mon.h"
+#include "dp_peer.h"
 #include "../dp_cmn.h"
 #include "dp_rx.h"
 #include "dp.h"
@@ -153,6 +154,8 @@ static const struct ath12k_dp_arch_ops ath12k_wifi7_dp_arch_ops = {
 	.peer_rx_tid_qref_setup = ath12k_wifi7_peer_rx_tid_qref_setup,
 	.peer_rx_tid_qref_reset = ath12k_wifi7_peer_rx_tid_qref_reset,
 	.rx_tid_delete_handler = ath12k_wifi7_dp_rx_tid_delete_handler,
+	.peer_create = ath12k_wifi7_dp_peer_create,
+	.peer_delete = ath12k_wifi7_dp_peer_delete,
 };
 
 /* TODO: remove export once this file is built with wifi7 ko */
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
new file mode 100644
index 000000000000..73034ae7d0cd
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
@@ -0,0 +1,97 @@
+// SPDX-License-Identifier: BSD-3-Clause-Clear
+/*
+ * Copyright (c) 2018-2021 The Linux Foundation. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+#include "../core.h"
+#include "../debug.h"
+#include "../dp_cmn.h"
+#include "../dp_peer.h"
+#include "dp_peer.h"
+
+int ath12k_wifi7_dp_peer_create(struct ath12k_hw *ah,
+				struct ath12k_dp_peer_create_params *params)
+{
+	struct ath12k_dp_hw *dp_hw = &ah->dp_hw;
+	struct ath12k_dp_peer *dp_peer;
+
+	spin_lock_bh(&dp_hw->peer_lock);
+	dp_peer = ath12k_dp_peer_create_find(dp_hw, params->addr, params->sta,
+					     params->is_mlo);
+	if (dp_peer) {
+		spin_unlock_bh(&dp_hw->peer_lock);
+		return -EEXIST;
+	}
+	spin_unlock_bh(&dp_hw->peer_lock);
+
+	dp_peer = kzalloc_obj(*dp_peer, GFP_ATOMIC);
+	if (!dp_peer)
+		return -ENOMEM;
+
+	ether_addr_copy(dp_peer->addr, params->addr);
+	dp_peer->sta = params->sta;
+	dp_peer->is_mlo = params->is_mlo;
+
+	/*
+	 * For MLO client, the ML peer ID, either known or PENDING, needs to be
+	 * initialized here since the following logic depends on it.
+	 *
+	 * For non-MLO client, host gets link peer ID from firmware and will be
+	 * assigned at the time of link peer creation
+	 */
+	dp_peer->peer_id = params->is_mlo ? params->peer_id : ATH12K_DP_PEER_ID_INVALID;
+	dp_peer->ucast_ra_only = params->ucast_ra_only;
+
+	dp_peer->sec_type = HAL_ENCRYPT_TYPE_OPEN;
+	dp_peer->sec_type_grp = HAL_ENCRYPT_TYPE_OPEN;
+
+	dp_peer->free_slot_map = U16_MAX;
+
+	spin_lock_bh(&dp_hw->peer_lock);
+
+	ath12k_dp_peer_hash_table_add(dp_hw, dp_peer);
+
+	/*
+	 * For an MLO client whose ML peer ID is allocated by the host, the
+	 * peer_id is known here and the dp_peer can be added to the RCU
+	 * table using it. For an MLO client on chips where the firmware
+	 * allocates the ID, peer_id is ATH12K_MLO_PEER_ID_PENDING and the
+	 * RCU table publish is deferred to the
+	 * HTT_T2H_MSG_TYPE_MLO_RX_PEER_MAP handler. For a non-MLO client
+	 * the publish happens later, at the time of assignment of
+	 * ath12k_dp_link_peer to ath12k_dp_peer.
+	 */
+	if (dp_peer->is_mlo &&
+	    dp_peer->peer_id != ATH12K_MLO_PEER_ID_PENDING)
+		rcu_assign_pointer(dp_hw->dp_peers[dp_peer->peer_id], dp_peer);
+
+	spin_unlock_bh(&dp_hw->peer_lock);
+
+	return 0;
+}
+
+void ath12k_wifi7_dp_peer_delete(struct ath12k_hw *ah,
+				 u8 *addr, struct ieee80211_sta *sta)
+{
+	struct ath12k_dp_hw *dp_hw = &ah->dp_hw;
+	struct ath12k_dp_peer *dp_peer;
+
+	spin_lock_bh(&dp_hw->peer_lock);
+
+	dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw, addr, sta);
+	if (!dp_peer) {
+		spin_unlock_bh(&dp_hw->peer_lock);
+		return;
+	}
+
+	if (dp_peer->is_mlo &&
+	    dp_peer->peer_id != ATH12K_MLO_PEER_ID_PENDING)
+		rcu_assign_pointer(dp_hw->dp_peers[dp_peer->peer_id], NULL);
+
+	ath12k_dp_peer_hash_table_delete(dp_hw, dp_peer);
+
+	spin_unlock_bh(&dp_hw->peer_lock);
+
+	synchronize_rcu();
+	kfree(dp_peer);
+}
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h b/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h
new file mode 100644
index 000000000000..0f152b05d95a
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: BSD-3-Clause-Clear */
+/*
+ * Copyright (c) 2018-2021 The Linux Foundation. All rights reserved.
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef ATH12K_DP_PEER_WIFI7_H
+#define ATH12K_DP_PEER_WIFI7_H
+
+#include "../dp_cmn.h"
+#include "hw.h"
+
+int ath12k_wifi7_dp_peer_create(struct ath12k_hw *ah,
+				struct ath12k_dp_peer_create_params *params);
+void ath12k_wifi7_dp_peer_delete(struct ath12k_hw *ah, u8 *addr,
+				 struct ieee80211_sta *sta);
+
+#endif /* ATH12K_DP_PEER_WIFI7_H */

--
2.34.1


