Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622EC606A336
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 04:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mrn3vdPL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVZ40B+u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CPZ2j6Bm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xCfowhG4Kvo+vJBuwnSvLaNWVdo0OtPBmcbdsuTjyN0=; b=Mrn3vdPLp+c3yZ
	5t3mLrXSzeRSNsHtFiOokq644vu+rr8amo6Gm39BnYGisxszMqRckrLNUKmAN3cvNKdvLbXli4+iJ
	QpxMWcOvpbQP/FobVgznVggnkF4usABK8JKyukN7JdIAO7EZHp5u6HWvp3bmNWFRqWsK5TmNlJuK8
	wv9EHb+dz9LL5Gii2zcxEPijADbYct0iAcJOREYNvZUB3MbF3jmyFToQRZjjav1H1g6RDuvNCZAIX
	AYW11NeV8NFHr0MxHDwq+8jpmKW9n48IuiX2d4Dwz/8C3BFDVFAx0B40TbjkoQawhfn11+6rpUITu
	NL+MXlxJXiduOe4CADaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZN-0000000DVoi-0U4d;
	Thu, 03 Dec 2026 04:37:21 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZK-0000000DVmM-09Qe
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 04:37:19 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336EQJ2191199
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 04:37:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=xCfowhG4Kvo
	+vJBuwnSvLaNWVdo0OtPBmcbdsuTjyN0=; b=UVZ40B+u84wcV1ZeI058D0BSgmS
	CiShSA2h015bBXBse+68aQw1vjrzdivdm3SHngs8aeqzPiWXGzIyUdmCUi7bfviC
	CshhI/hvdE9D396hzR2cq3Uinw+7mu0DP4zwb7i9hu8zMzCrs/iEKL2n302nxtZ+
	GDYDL1vyFSokNsk2W3fwxHvE8kCJgpyjHQGzPXbsvMADcxMl880CNgKIE1jOALZs
	XM85V+zRufdgVTZFKkJxp5hhFgtq6vlifhIPsdKcjqpn+Mmp3cXA/MUNGwJTOLDk
	bW1pGeGL7+CRRiQw9+I3u7zO3z74Wu+pSFdbsKjIjbcIYgew9LN2WfO2ZWw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypb70v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 04:37:16 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so18386482eec.0
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 20:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272636; x=1796877436; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCfowhG4Kvo+vJBuwnSvLaNWVdo0OtPBmcbdsuTjyN0=;
        b=CPZ2j6BmMswDzSz+enMYExY+qoAKToiEk1I6n82JQraWv2ccIe8ftwPwJ9HId+7vHI
         3P2vnys8cng0CEDpFx8y7gnE9zcH22EWQb1w9nXaAINMP9CXf8eyTFObxMWGQV18uYK2
         4CdZyGwWhx+l9TuOQhmKOW2ilkU6P8gMY+JZoewSgBfc+82u+9f96du2NQck319BYrFH
         Y/gK/7TUlg2nVoM1EFnBT55SZEw26y9Hy9vFk7byoYPVwe5iak9oB/+YYKgCLxJNHFCF
         bkThNKyIa7mf7gk7Kk0uLykLyBgwEfV/r49SOXYRRBZV2bjuDI9gO5hgpqaO1Us9aoam
         DoNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272636; x=1796877436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCfowhG4Kvo+vJBuwnSvLaNWVdo0OtPBmcbdsuTjyN0=;
        b=10tTppqdK5ZRLIaytrpqG2Oh6gMAdt36Twij6uYT3FHmJdDwbmlnkPu3csmX+BfRXT
         a5+L9TSGVtYq2bex066Pi45HajB2kBWisDHB/7nE4f6AFprYq4nYjKFqXiyN8KdIlPD1
         6VIyVOuW7y4zFp/qmRWD7QEpND/WkAenUwD27gbo1vEWr3h+AWGKBVxXfr0jWyK1LXx5
         NRWZqgByazVUvdZuRcViKBf6cQrXC7B0u3U54v1YQK5ylagVZKYpa//z1yH7HrT/u4dm
         KOfi3OZyHMKgeiWcLYJxqr6Nyg9C1IcGtA0T9i7LGzZe1zAAP5HhzdrkNOv2stmw1+bu
         b9Hw==
X-Gm-Message-State: APuU4Z9b4IQKHpOl4+PWszDGqko56B8Yan55WXih/MjOOmhetSShjHGf
	9dzz2MyF+Utf7TZIp0BRwqOj2HU7yLV3rL+gTfLhwnt45DpeoPkA7JY3AHKf8GThqlkub51uiSl
	TtFyEVXDnqGs92+oSP9uVxPt2xxa+RrhlnP8xkUd9yxSHaYl5pLuK1M8BJCKsFFU5Ds3S+3M4
X-Gm-Gg: AZFdTZcNPNYnxImkaqL92g9eGzqbl3PTnLVFC8VrNa6r3t9bPRgvQYul6ff5WFdi74Q
	GS35nv2azuw+FckhCaBBhW3qktD/zt52C21/jmd2Jt04zS0jj5CR9shim6ZvBq1a4EAI/qL+pxT
	Sy5JHZrCqXrpEt0FD4yIxIaOk0MbyftJ4dbJKQHHO4u+4w315VGz7XjmJnkR2bkM8qSiTKEG32o
	iMVSGFQkKa5OH92j8hkUA2wNbDqJW69LP0lvoM1BtJkzeZaQ1Tne/s2zlXnIXW94D6KFEPCHZdh
	uk2gBwCQL297WKclJ95fQXGprLqBq35CFfyvkuSFt/twqg9q03zB0VH9kDFGtzavP2d7jc6bX+N
	+F7/buhQLxNuXNGr0ZztPrhIvuFfKMcAvuC8xIzA07Qb0WPXP09uwJ4/GvH4NV52OHYARVxmJeH
	7wNywgDIK9vBUOjDUBsho5YAgPwY7gmDCwvf0yc6ICQ6QzCklRSSK7Sdh7WjrFMxFU746mtMS+z
	xbfzOs=
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-386bc42b660mr29725930eec.25.1796272635829;
        Wed, 02 Dec 2026 20:37:15 -0800 (PST)
X-Received: by 2002:a05:693c:42c5:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-386bc42b660mr29725920eec.25.1796272635266;
        Wed, 02 Dec 2026 20:37:15 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:14 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 02/10] wifi: ath12k: update peer index translation and ML peer ID allocation
Date: Thu,  3 Dec 2026 10:06:57 +0530
Message-Id: <20261203043705.2936613-3-sriram.ramachandran@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX+kt6+MJvhJVG
 hpisMXOMsEEaUavRPg8MDHAWO1DGgswyQRdkKw/sLlWTWIQfnQ0DGLx2kYLt0wb9WygmjY4efxb
 066V0zexHQChCBEi0INbgvfho72KM1o=
X-Proofpoint-GUID: 45vPwIcmkAlaXRIWujrs0-6QlviHbKpj
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b10f1fd cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=27RFWaoUESOnitTKfpsA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: 45vPwIcmkAlaXRIWujrs0-6QlviHbKpj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX4Mjkm67XG/71
 U8Wf3e2hVbO9iaiHmHTBuQwigfBZXYS35jOr+VckDAa9+zCTlVS/vbTeDKUSkBJaFp/jSTxVGxr
 gOblBgesZ04u+WX9aIM9h8Hpdwf6zhPve8JBNpwfLYjEtLog1NAnkXfPkPaLv5tow5rppGss4y5
 0nP5Ixfwe+Yzf8aiq0+exWk0ymjHYs/nVkNy6nBzdsYijSVdBEZDOAwKWm/mn56YGNMgmrI4wPm
 yNJVABEZlFLTDEclh10CyB01NJIQFKuBRMqWT0CmBM/267UW/q6lNNiStbgpjayrhizAEUPt2ab
 T/xXh4IicTFK6cpsGlz0Yes/xkOP80wGnirojUIWXTVTLxq/5UvL8pYZmtvKIgKby8wKLq7/lVM
 mjEXg8bxCGEI9DvMXrZ5jbxq/ULXkE5x+aVmTTV2mURP8rtAslC5wYyPnMurDgZtXjwByycN8hZ
 hEgmUqW9P+MjtDZN6hA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1011 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_203718_538502_E08C506B 
X-CRM114-Status: GOOD (  27.69  )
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

In Wi-Fi 7, peer ID assignment is split: the host allocates ML peer IDs
locally (and marks them with ATH12K_PEER_ML_ID_VALID), while firmware
assigns link peer IDs for non-ML and link peers and notifies the host
via the HTT_T2H Peer MAP event. The host must wait for this event before
the dp_peer RCU table entry can be published. The two ID spaces are at
different granularities (hw vs device), requiring a device-ID-based
shift when computing the RCU table index for link/non-ML peers.

Wi-Fi 8 moves to a fully host-managed global peer ID model. A single
unified ID space covers both ML and non-ML peers, and the host assigns
the sw_peer_id before sending the WMI peer create command. HTT Peer
MAP and MLO Peer MAP events are removed; there is no async firmware response
for peer ID assignment. This simplifies the peer create path and
eliminates the HTT event wait.

Introduce a global_peer_id_supported flag on ath12k_dp to distinguish
the two models. Move the peer index to RCU table index translation into
a common inline helper ath12k_dp_peer_get_peerid_index() in dp.h: when
global peer ID is supported the index is the peer_id directly; otherwise
the existing device-ID shift applies.

Also refactor ath12k_peer_ml_alloc() to accept the dp pointer and return
an error code. On devices with global peer IDs, it sets the peer_id to
ATH12K_MLO_PEER_ID_INVALID (the dp layer assigns the real ID during peer
creation) and returns 0. On devices where firmware assigns the ML peer
ID, it sets ATH12K_MLO_PEER_ID_PENDING. On host-allocating Wi-Fi 7
devices it allocates from the bitmap as before.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.h     |  4 ---
 drivers/net/wireless/ath/ath12k/dp.h       | 13 +++++++++
 drivers/net/wireless/ath/ath12k/dp_peer.c  | 17 ------------
 drivers/net/wireless/ath/ath12k/dp_peer.h  | 27 ++++++++++++++++---
 drivers/net/wireless/ath/ath12k/mac.c      | 21 +++++----------
 drivers/net/wireless/ath/ath12k/peer.c     | 31 +++++++++++++++++++---
 drivers/net/wireless/ath/ath12k/peer.h     |  2 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp.c |  1 +
 8 files changed, 73 insertions(+), 43 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 56b509841126..5b9a247b8c40 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -69,10 +69,6 @@
 #define ATH12K_INVALID_GROUP_ID  0xFF
 #define ATH12K_INVALID_DEVICE_ID 0xFF
 
-#define ATH12K_MAX_MLO_PEERS            256
-#define ATH12K_MLO_PEER_ID_INVALID      0xFFFF
-#define ATH12K_MLO_PEER_ID_PENDING      0xFFFE
-
 #define ATH12K_INVALID_RSSI_FULL -1
 #define ATH12K_INVALID_RSSI_EMPTY -128
 
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index d7a1ecd7cb0b..f439f43ed302 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -284,6 +284,12 @@ struct ath12k_pdev_dp {
 #define DP_REO_QREF_NUM		GENMASK(31, 16)
 #define DP_MAX_PEER_ID		2047
 
+#define ATH12K_MAX_MLO_PEERS            256
+#define ATH12K_MLO_PEER_ID_INVALID      0xFFFF
+#define ATH12K_MLO_PEER_ID_PENDING      0xFFFE
+
+#define ATH12K_PEER_ML_ID_VALID  BIT(13)
+
 /* Total size of the LUT is based on 2K peers, each having reference
  * for 17tids, note each entry is of type ath12k_reo_queue_ref
  * hence total size is 2048 * 17 * 8 = 278528
@@ -531,6 +537,13 @@ struct ath12k_dp {
 	struct ath12k_hw_group *ag;
 	u8 device_id;
 
+	/*
+	 * When enabled, the device uses a single peer id allocator
+	 * common for ML and non ML peer in host instead of separate
+	 * ml peer id at host and firmware allocated link peer id/non ML peer ID
+	 */
+	bool global_peer_id_supported;
+
 	/* Lock for protection of peers and rhead_peer_addr */
 	spinlock_t dp_lock;
 
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
index dc3da9e6d38a..7e45aef396a2 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.c
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.c
@@ -458,23 +458,6 @@ ath12k_dp_peer_create_find(struct ath12k_dp_hw *dp_hw,
 }
 EXPORT_SYMBOL(ath12k_dp_peer_create_find);
 
-/*
- * Index of ath12k_dp_peer for MLO client is same as peer id of ath12k_dp_peer,
- * while for ath12k_dp_link_peer(mlo and non-mlo) and ath12k_dp_peer for
- * Non-MLO client it is derived as ((DEVICE_ID << 10) | (10 bits of peer id)).
- *
- * This is done because ml_peer_id and peer_id_table are at hw granularity,
- * while link_peer_id is at device granularity, hence in order to avoid
- * conflict this approach is followed.
- */
-#define ATH12K_DP_PEER_TABLE_DEVICE_ID_SHIFT        10
-
-u16 ath12k_dp_peer_get_peerid_index(struct ath12k_dp *dp, u16 peer_id)
-{
-	return (peer_id & ATH12K_PEER_ML_ID_VALID) ? peer_id :
-		((dp->device_id << ATH12K_DP_PEER_TABLE_DEVICE_ID_SHIFT) | peer_id);
-}
-
 struct ath12k_dp_peer *ath12k_dp_peer_find_by_peerid(struct ath12k_pdev_dp *dp_pdev,
 						     u16 peer_id)
 {
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
index 5357b812959d..3ef0d7f3465b 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.h
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.h
@@ -10,6 +10,7 @@
 #include "dp_rx.h"
 
 #define ATH12K_DP_PEER_ID_INVALID              0x3FFF
+#define ATH12K_DP_PEER_TABLE_DEVICE_ID_SHIFT  10
 
 struct ppdu_user_delayba {
 	u16 sw_peer_id;
@@ -21,8 +22,6 @@ struct ppdu_user_delayba {
 	u32 resp_rate_flags;
 };
 
-#define ATH12K_PEER_ML_ID_VALID         BIT(13)
-
 struct ath12k_rx_peer_rate_stats {
 	u64 ht_mcs_count[HAL_RX_MAX_MCS_HT + 1];
 	u64 vht_mcs_count[HAL_RX_MAX_MCS_VHT + 1];
@@ -189,7 +188,6 @@ struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr(struct ath12k_dp_hw *dp_hw, u
 struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr_and_sta(struct ath12k_dp_hw *dp_hw,
 							   u8 *addr,
 							   struct ieee80211_sta *sta);
-u16 ath12k_dp_peer_get_peerid_index(struct ath12k_dp *dp, u16 peer_id);
 struct ath12k_dp_peer *ath12k_dp_peer_find_by_peerid(struct ath12k_pdev_dp *dp_pdev,
 						     u16 peer_id);
 struct ath12k_dp_link_peer *
@@ -218,4 +216,27 @@ void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
 				   struct ath12k_dp_peer *dp_peer);
 void ath12k_dp_peer_hash_table_delete(struct ath12k_dp_hw *dp_hw,
 				      struct ath12k_dp_peer *dp_peer);
+
+/*
+ * When global_peer_id is supported, the index is same as the peer_id and no
+ * specific ml peer id or peer index per device is used.
+ *
+ * In other cases,
+ * Index of ath12k_dp_peer for MLO client is same as peer id of ath12k_dp_peer,
+ * while for ath12k_dp_link_peer(mlo and non-mlo) and ath12k_dp_peer for
+ * Non-MLO client it is derived as ((DEVICE_ID << 10) | (10 bits of peer id)).
+ *
+ * This is done because ml_peer_id and peer_id_table are at hw granularity,
+ * while link_peer_id is at device granularity, hence in order to avoid
+ * conflict this approach is followed.
+ */
+static inline u16
+ath12k_dp_peer_get_peerid_index(struct ath12k_dp *dp, u16 peer_id)
+{
+	if (dp->global_peer_id_supported)
+		return peer_id;
+
+	return (peer_id & ATH12K_PEER_ML_ID_VALID) ? peer_id
+		: ((dp->device_id << ATH12K_DP_PEER_TABLE_DEVICE_ID_SHIFT) | peer_id);
+}
 #endif
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 4850fb6a77f5..3baf317e375c 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7860,23 +7860,16 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 		/* ML sta */
 		if (sta->mlo && !ahsta->links_map &&
 		    (hweight16(sta->valid_links) == 1)) {
-			if (ah->host_alloc_ml_id) {
-				ahsta->ml_peer_id = ath12k_peer_ml_alloc(ah);
-				if (ahsta->ml_peer_id == ATH12K_MLO_PEER_ID_INVALID) {
-					ath12k_hw_warn(ah, "unable to allocate ML peer id for sta %pM",
-						       sta->addr);
-					goto exit;
-				}
-			} else {
-				/*
-				 * firmware allocates the ML peer ID and notifies
-				 * the host via HTT_T2H_MSG_TYPE_MLO_RX_PEER_MAP
-				 */
-				ahsta->ml_peer_id = ATH12K_MLO_PEER_ID_PENDING;
+			ret = ath12k_peer_ml_alloc(ah, dp,
+						   &dp_params.peer_id);
+			if (ret) {
+				ath12k_hw_warn(ah, "unable to allocate ML peer id for sta %pM",
+					       sta->addr);
+				goto exit;
 			}
 
+			ahsta->ml_peer_id = dp_params.peer_id;
 			dp_params.is_mlo = true;
-			dp_params.peer_id = ahsta->ml_peer_id;
 		}
 
 		dp_params.sta = sta;
diff --git a/drivers/net/wireless/ath/ath12k/peer.c b/drivers/net/wireless/ath/ath12k/peer.c
index 0e894408e97f..a989981dd72c 100644
--- a/drivers/net/wireless/ath/ath12k/peer.c
+++ b/drivers/net/wireless/ath/ath12k/peer.c
@@ -327,12 +327,32 @@ int ath12k_peer_create(struct ath12k *ar, struct ath12k_link_vif *arvif,
 	return ret;
 }
 
-u16 ath12k_peer_ml_alloc(struct ath12k_hw *ah)
+int ath12k_peer_ml_alloc(struct ath12k_hw *ah, struct ath12k_dp *dp, u16 *peer_id)
 {
 	u16 ml_peer_id;
 
 	lockdep_assert_wiphy(ah->hw->wiphy);
 
+	/*
+	 * On devices that use globally unique peer IDs the peer ID is allocated
+	 * at host and is used as a common id to represent ML peer and its link peers
+	 * for MLO cases or just as the link peer id for non ML cases.
+	 */
+	if (dp->global_peer_id_supported) {
+		*peer_id = ATH12K_MLO_PEER_ID_INVALID;
+		return 0;
+	}
+
+	if (!ah->host_alloc_ml_id) {
+		/*
+		 * On devices where firmware assigns the ML peer ID, defer the
+		 * RCU table publish to the HTT_T2H_MSG_TYPE_MLO_RX_PEER_MAP
+		 * handler.
+		 */
+		*peer_id = ATH12K_MLO_PEER_ID_PENDING;
+		return 0;
+	}
+
 	for (ml_peer_id = 0; ml_peer_id < ATH12K_MAX_MLO_PEERS; ml_peer_id++) {
 		if (test_bit(ml_peer_id, ah->free_ml_peer_id_map))
 			continue;
@@ -341,10 +361,13 @@ u16 ath12k_peer_ml_alloc(struct ath12k_hw *ah)
 		break;
 	}
 
-	if (ml_peer_id == ATH12K_MAX_MLO_PEERS)
-		return ATH12K_MLO_PEER_ID_INVALID;
+	if (ml_peer_id == ATH12K_MAX_MLO_PEERS) {
+		*peer_id = ATH12K_MLO_PEER_ID_INVALID;
+		return -ENOMEM;
+	}
 
-	return ml_peer_id | ATH12K_PEER_ML_ID_VALID;
+	*peer_id = ml_peer_id | ATH12K_PEER_ML_ID_VALID;
+	return 0;
 }
 
 void ath12k_peer_ml_free(struct ath12k_hw *ah, struct ath12k_sta *ahsta)
diff --git a/drivers/net/wireless/ath/ath12k/peer.h b/drivers/net/wireless/ath/ath12k/peer.h
index 3f4ac17b9aa6..c08f1e4d800d 100644
--- a/drivers/net/wireless/ath/ath12k/peer.h
+++ b/drivers/net/wireless/ath/ath12k/peer.h
@@ -35,6 +35,6 @@ void ath12k_link_sta_rhash_delete(struct ath12k_base *ab, struct ath12k_link_sta
 int ath12k_link_sta_rhash_add(struct ath12k_base *ab, struct ath12k_link_sta *arsta);
 struct ath12k_link_sta *ath12k_link_sta_find_by_addr(struct ath12k_base *ab,
 						     const u8 *addr);
-u16 ath12k_peer_ml_alloc(struct ath12k_hw *ah);
+int ath12k_peer_ml_alloc(struct ath12k_hw *ah, struct ath12k_dp *dp, u16 *peer_id);
 void ath12k_peer_ml_free(struct ath12k_hw *ah, struct ath12k_sta *ahsta);
 #endif /* _PEER_H_ */
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp.c b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
index b8b915884c7f..fbdcb5bf05ab 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
@@ -174,6 +174,7 @@ struct ath12k_dp *ath12k_wifi7_dp_device_alloc(struct ath12k_base *ab)
 	dp->hal = &ab->hal;
 
 	dp->ops = &ath12k_wifi7_dp_arch_ops;
+	dp->global_peer_id_supported = false;
 
 	return dp;
 }
-- 
2.34.1


