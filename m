Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DE6606A32C
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 04:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pfUnwWvB;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DWcJrQw7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fpe0xSkW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B/HxcDU1yUcfACo1O46IG7wxpj0Xwui/RkgYQUFtljo=; b=pfUnwWvBwk2hxz
	MaaagrvyZNu/XHWGBAUseBR39BKEAWPTOk+uoqwvD/ftJ0XF9DO9zl/Ncg4Rn4QWU+0jjzDf5jpEN
	0T5suC+sa+e2Pe+yBqRPpB+tR9Gr6FQ2cY0fc2KEAiUNfLrf0QNnA0+WwIVsGNeOu1YSQjD4pb92f
	6lThvlj0wsVsshHDxKocKtNfcrhOA1lIQy75kpyKxCOOdi0xSjqZ73WpTtYqD4JQTswyx3zyAl3AV
	14/A3MQNeixwpcMikHgjccx+G9aGHqgoQEVxnh/Itup3ft5cVgIMNtGdBif64j+vYlt/EWGt+CYNL
	lc7VM1I2aXgafRZrWnfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZQ-0000000DVrF-1baO;
	Thu, 03 Dec 2026 04:37:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZO-0000000DVpU-0EmS
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 04:37:23 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3368vK2090202
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 04:37:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=B/HxcDU1yUc
	fACo1O46IG7wxpj0Xwui/RkgYQUFtljo=; b=DWcJrQw7s3qf3aQXDIMNKaOlkv0
	zzC4tANVmCvnMtHidapBndbsyubUAH8xYFQoBfamunoqZ5f6xWWlJeT7XmghW2nU
	Wtbc4ZFG1HN22QaAiQ7zR6oEvdcz1ABEOtnb02m7lrPncRszDF8ZmpsNiEgyXYQx
	rM7a9iyR3b7S3sEFVG2d8kYsbmC5WHbxhqFAe8x7ug8ZcpuQHv/5eIotwXvy+i+X
	/z0rcQpCB9r657wGmnGq6+q9sykymsn+SF4g2diKVC1ZJYApFkh7xq4WpMlARxWy
	mWr/cvAi/pzuPco2VeEnTc2PtkXvAzw3Qj9HjA4xx3JiCQMtyWAQDfnwAqw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a3v99-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 04:37:21 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-375bac6bd21so668982eec.0
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 20:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272641; x=1796877441; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B/HxcDU1yUcfACo1O46IG7wxpj0Xwui/RkgYQUFtljo=;
        b=fpe0xSkW5sti0EwPXcizftGFAcCID/jtDxIrlZJrmj7sONOW59K8Pc5zoidS3Ls5n+
         zNqMqMhDEAV+6ugBNs1P3KImFJj5oxE/T9wYIF99IfYQgxWugxUXvbA7l5tLze5JcYp1
         Khy4oVhCkvPbYw+niLOwYL/62Cs1W/1HPHWKcW8EHjTuw+UrDPUNGq4I6JtZHI1Rpxea
         +rSoq1v1kFCJ7uJRm77W+P2ZTnKKX8N9JYDZSE+hK0N5igLqkqrEwfJEagGHDYISGDOi
         74qZOLT8DFmV2PXqaJ7aX8Zdr0Ux+TCNHJ40+r2p6t6uDn7no1kOnu/KjXdQcGa5zFQ7
         laYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272641; x=1796877441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B/HxcDU1yUcfACo1O46IG7wxpj0Xwui/RkgYQUFtljo=;
        b=ftGYSsIMnZDCbNJM1lKGeY1Y4/CGCvk1wFPWaQsAz33DQ+JGQgxoqjDThq+wNdGJa0
         nebWj/Qg9DHEXsqpwVJIQjkeFLBVT4PZ4xsKiNddV7v7v3QN746ZDzUFAshrLT3efyQG
         Csz938BOZ4uEZVa7IGjO6XlfSTX+6MOquMlVA51khRH6+zyeh3plpFteJbyay9CcTyw0
         4j9SHbWKpvgavHe8pnaoLYnej2B4wdF4c59ayAU4g81Q29mq2JuKFBEGfhPY3yzS7yDa
         3ksmrVmf7NBZ8r2N0eCv+oiNj7ASBIzU5R/uoCPwEneYw9kjZivS8o64E3lyamBMFTpV
         U3gg==
X-Gm-Message-State: APuU4Z+94nOhFy7+0WAtG3te93VuXwku1E2iZtYjVq4U27nuCU8GnmzE
	DuWCUugwZaotDJH5wQic7PGersVGULffmxPbHV7jtDQ2Y6Y/hkUD7Xj61YxzPkLnXm/N2BVZP2J
	2pUjxz1PugXNuhGB6862h4Yd9HREKLZ7E3C6ypm6HiBycjOLThGIwwH2b4W8QiVMcT5mOxb6/
X-Gm-Gg: AZFdTZeLkuctnCG9D5jn4bCfTcAFhB/sQ4sIeiSLCQ4JVTJNhbRt/xL/+/Q4PfLvcyx
	hnbzqnxidTbvCOMuk9YfJeAZpHLFI4nUbZLY/ZTCieHMgsuUvDxAdoXqSLVzYHR+2jfFKamrCKo
	0vPpaSsJlFH3k1eyx7Dktq5KEZYcoW4iHF5R5BXBAExafqVlF5F2Pd1kvfWrWfskWG9gkfvnEWu
	3K0R49/WQFQp80DUPSs+f981SOhsmQu7N+ZGJSBYUS9K39T9+9tOoXngJOH3kuOVWlgnbH1ECJn
	dwJDkTgFlql2oBTjwI9bi+Zk5ef6RTBRhp37URgO+xT8k2+Xh71ORyNkcC+yc/CG5a8dPy/F8CW
	3LvyNhnPaEPGon7BonfNFwF/YXEkcU29UEkIK3zlJms/nB3Paw/eS/pQDmjcFYnRA+5Hmx9ljLJ
	GVi3gzwLrPxYN36sz9BFzNXw+hNwtdceXAfAwEE+JmKB3szEtjzXJKx0MsnTLnQfhrTpmnO+Pkf
	gHwuYo=
X-Received: by 2002:a05:7300:8812:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38742cf7d31mr936303eec.7.1796272640776;
        Wed, 02 Dec 2026 20:37:20 -0800 (PST)
X-Received: by 2002:a05:7300:8812:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38742cf7d31mr936284eec.7.1796272640179;
        Wed, 02 Dec 2026 20:37:20 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:19 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 04/10] wifi: ath12k: Introduce ml_ready flag for ML peer ID registration tracking
Date: Thu,  3 Dec 2026 10:06:59 +0530
Message-Id: <20261203043705.2936613-5-sriram.ramachandran@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Mcmq04q5KgdaX7QL4dWVF_NgEkBLegqn
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b10f201 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=MLhnoK1rgViGvFeMoKUA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfXxLldTHE1i/XD
 JHgslPKScXDTutaXg4fh+fr0fM9AQU5f1L3IfMWFZT0peD5NVL+5kcqDYVum+oTXkeb+H7xTOIL
 qbUmDEeAmrrd7IqRv77OKIvw9rn+rc0kgdYQ4ZkcBxQmtZVwme9whvJTSoxORmHd6fQswO0inuL
 NO9xs49XI4j2dBwIFBNBFgOQFxICvSoKhLcIa0P00dpc61yGitI1oUSVeX/gS5ocWYxLdojN+7L
 gG/q/THQgVjDHExwcQcicvTmkQjUj0up8KFTe8OgNqDu6IANezvVUNeZhfvaBUQeoRmWc6Cs9LJ
 7tumglNgNxPD9qNX8/ClHd2YsJrk3Hw/SZ6Kog4EGXFMx/6U22nSluBXlGx6AEhLtz1DagV9BUo
 ap3PumAqp4SZIdUndA2WIN323YKlGrUMvy52Zb4MIQUwt7j+bVs8sWvO/RbsnNcNRNskFxylSR7
 36Yj9rzhugaC3ogmfTw==
X-Proofpoint-GUID: Mcmq04q5KgdaX7QL4dWVF_NgEkBLegqn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX/OfeNNJ6/AK2
 fmXKOpFVy0+yGPZONUlc+PH1jNcsy4AbA13+1dfAwWqKrK6RkYtKGoGbDBZ6nCh3nhhIQ3b4ZJE
 cHGsWhOhXFPy8yv7cKKl6vQ1B6H3TIE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_203722_113322_2B0B1312 
X-CRM114-Status: GOOD (  18.55  )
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

Using ATH12K_MLO_PEER_ID_INVALID as a sentinel to check whether a
station is MLO is fragile since ml_peer_id can remain unset on
Wi-Fi 8 devices as it uses a global peer id mechanism and hence
ATH12K_MLO_PEER_ID_INVALID check becomes unreliable to check if
ahsta is a ML peer or not.

Introduce an explicit ml_ready flag in ath12k_sta and set it once
ml_peer_id has been initialized. On chips that use host_alloc_ml_id,
ml_peer_id holds the host-allocated ID; on chips where firmware assigns
the ML peer ID, ml_peer_id is set to ATH12K_MLO_PEER_ID_PENDING and
on Wi-Fi 8 devices that use a global peer ID, ml_peer_id is set to
ATH12K_MLO_PEER_ID_INVALID as no ML peer ID allocation is needed.
Replace the ml_peer_id invalid sentinel checks with this flag.

Also, since the Wi-Fi 8 firmware doesn't support peer map events for link peer
id allocation and expect to use this global peer id allocated at host,
the dp peer uses this common peer id, leaving the link peer id to be
unused/invalid. Hence, add a common guard for RCU table updates in
dp_link_peer_assign/unassign with an ATH12K_MLO_PEER_ID_INVALID check.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Ramya Gnanasekar <ramya.gnanasekar@oss.qualcomm.com>
Co-developed-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.h    |  1 +
 drivers/net/wireless/ath/ath12k/dp_peer.c | 23 ++++++++++-------------
 drivers/net/wireless/ath/ath12k/mac.c     | 17 +++++++++--------
 drivers/net/wireless/ath/ath12k/peer.c    |  1 +
 4 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index ffe686f95864..e1602236c3c1 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -535,6 +535,7 @@ struct ath12k_sta {
 	u16 links_map;
 	u8 assoc_link_id;
 	u16 ml_peer_id;
+	bool ml_ready;
 	u16 free_logical_link_idx_map;
 
 	enum ieee80211_sta_state state;
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
index 7e45aef396a2..79fc8416a59f 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.c
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.c
@@ -570,13 +570,6 @@ int ath12k_dp_link_peer_assign(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
 		goto err_dp_peer;
 	}
 
-	/*
-	 * Set peer_id in dp_peer for non-mlo client, peer_id for mlo client is
-	 * set during dp_peer create
-	 */
-	if (!dp_peer->is_mlo)
-		dp_peer->peer_id = peer->peer_id;
-
 	peer->dp_peer = dp_peer;
 
 	/*
@@ -590,12 +583,15 @@ int ath12k_dp_link_peer_assign(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
 		dp_peer->link_id_map[peer->drv_link_id] = link_id;
 	}
 
-	peerid_index = ath12k_dp_peer_get_peerid_index(dp, peer->peer_id);
+	if (peer->peer_id != ATH12K_MLO_PEER_ID_INVALID) {
+		if (!dp_peer->is_mlo)
+			dp_peer->peer_id = peer->peer_id;
+		peerid_index = ath12k_dp_peer_get_peerid_index(dp, peer->peer_id);
+		rcu_assign_pointer(dp_hw->dp_peers[peerid_index], dp_peer);
+	}
 
 	rcu_assign_pointer(dp_peer->link_peers[peer->link_id], peer);
 
-	rcu_assign_pointer(dp_hw->dp_peers[peerid_index], dp_peer);
-
 	spin_unlock_bh(&dp_hw->peer_lock);
 
 	if (dp->hw_params->support_hw_link_id) {
@@ -658,11 +654,12 @@ void ath12k_dp_link_peer_unassign(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_
 
 	ath12k_dp_peer_free_logical_link_id(dp, peer);
 
-	peerid_index = ath12k_dp_peer_get_peerid_index(dp, peer->peer_id);
-
 	rcu_assign_pointer(dp_peer->link_peers[peer->link_id], NULL);
 
-	rcu_assign_pointer(dp_hw->dp_peers[peerid_index], NULL);
+	if (peer->peer_id != ATH12K_MLO_PEER_ID_INVALID) {
+		peerid_index = ath12k_dp_peer_get_peerid_index(dp, peer->peer_id);
+		rcu_assign_pointer(dp_hw->dp_peers[peerid_index], NULL);
+	}
 
 	spin_unlock_bh(&dp_hw->peer_lock);
 
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index f494684d7eaf..d61dd251eeef 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -1241,9 +1241,13 @@ void ath12k_mac_peer_cleanup_all(struct ath12k *ar)
 		spin_lock_bh(&dp_hw->peer_lock);
 		dp_peer = peer->dp_peer;
 		if (dp_peer) {
-			peerid_index = ath12k_dp_peer_get_peerid_index(dp, peer->peer_id);
 			rcu_assign_pointer(dp_peer->link_peers[peer->link_id], NULL);
-			rcu_assign_pointer(dp_hw->dp_peers[peerid_index], NULL);
+			if (peer->peer_id != ATH12K_MLO_PEER_ID_INVALID) {
+				peerid_index =
+					ath12k_dp_peer_get_peerid_index(dp,
+									peer->peer_id);
+				rcu_assign_pointer(dp_hw->dp_peers[peerid_index], NULL);
+			}
 		}
 		spin_unlock_bh(&dp_hw->peer_lock);
 
@@ -3555,11 +3559,7 @@ static void ath12k_peer_assoc_h_mlo(struct ath12k_link_sta *arsta,
 	u8 link_id;
 	int i;
 
-	if (!sta->mlo)
-		return;
-
-	if (ah->host_alloc_ml_id &&
-	    ahsta->ml_peer_id == ATH12K_MLO_PEER_ID_INVALID)
+	if (!sta->mlo || !ahsta->ml_ready)
 		return;
 
 	ml->enabled = true;
@@ -7869,6 +7869,7 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 			}
 
 			ahsta->ml_peer_id = dp_params.peer_id;
+			ahsta->ml_ready = true;
 			dp_params.is_mlo = true;
 		}
 
@@ -8262,7 +8263,7 @@ int ath12k_mac_op_change_sta_links(struct ieee80211_hw *hw,
 	if (new_links < old_links)
 		return 0;
 
-	if (ahsta->ml_peer_id == ATH12K_MLO_PEER_ID_INVALID) {
+	if (!ahsta->ml_ready) {
 		ath12k_hw_warn(ah, "unable to add link for ml sta %pM", sta->addr);
 		return -EINVAL;
 	}
diff --git a/drivers/net/wireless/ath/ath12k/peer.c b/drivers/net/wireless/ath/ath12k/peer.c
index 982c62a208a3..b11a7c38def6 100644
--- a/drivers/net/wireless/ath/ath12k/peer.c
+++ b/drivers/net/wireless/ath/ath12k/peer.c
@@ -411,6 +411,7 @@ void ath12k_peer_ml_free(struct ath12k_hw *ah, struct ath12k_sta *ahsta)
 		clear_bit(ahsta->ml_peer_id & ~ATH12K_PEER_ML_ID_VALID,
 			  ah->free_ml_peer_id_map);
 	ahsta->ml_peer_id = ATH12K_MLO_PEER_ID_INVALID;
+	ahsta->ml_ready = false;
 }
 
 int ath12k_peer_mlo_link_peers_delete(struct ath12k_vif *ahvif, struct ath12k_sta *ahsta)
-- 
2.34.1


