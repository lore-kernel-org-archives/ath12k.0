Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8403606A32C
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 10:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LeTKUk4W;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I/Y8aJMZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJ4TWuBs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4nOo5botjqjsjmJzxm6nUycIAjtboxLS+Me4YuN/6QY=; b=LeTKUk4WweuoKK/XNs7EiFW9wS
	iW1TcbEBTEqe5eqlfi6SWuL313Nnu4Wns6OcTUYlRqJ0j4zCWXef40o9VX8E6gBlV5m4L6bXVuBeV
	z/U3HNGbFd14P9LghJRIQvchaxZgl+sXDjve3oD1z9c9bYnVl7zU7HXFH1llKzhUSTKgZblC1Bl/e
	5pMV8Akk48/6jdSYJmwwr2qLFtuBclTjs2dfQwqNc9bGzi8rUvoumYm6NY8BqnKqJWQc8P9XSWTnm
	CNjQVuqBcKAtoyXF7bAn2mJnM7UULH34BFIj/sv9sAv3Qy8FUxnhdwVsHjZWwx4dGSDRm1XiwQOnH
	XcgU7USw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3dT-00000007BIW-3ojE;
	Mon, 14 Dec 2026 10:50:27 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3dR-00000007BHo-26M9
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 10:50:26 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh7gJ1889789
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 10:50:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=4nOo5botjqjsjmJzxm6nUycIAjtboxLS+Me
	4YuN/6QY=; b=I/Y8aJMZIqIpAVhg9MZySYvts2RSpVs/2Uf9fnB76QUBkDpPqD5
	JEIfUFS+xsWYtfVtsczlp90OEko9/WMSr8zO7cCSR+UAh1ok8rMpyvbFYNc5PP1L
	WAflHF5HOGIkpt+tufYvT/aVBgt5fLPHIGU9VPjtyRAUPQr7ztxm/5uoLA7Yj7BL
	D4zfjoHlyqotMs5MOOK7zefwLZhgdqKWC0lfIkoV8E47Od+9jYhhKzwCuM2xxm9e
	vBRSbCgwwWTN+g284M+wefvMKb3rRU8v/2V+zRWp4DAXffNVmTVUP/6rJ7SgFCnD
	KqNyPITfDiAoDGK/T+3O9HjD1+S8+pxF6OQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8bvd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 10:50:22 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4d184de76so1604805ad.3
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 02:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245422; x=1797850222; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4nOo5botjqjsjmJzxm6nUycIAjtboxLS+Me4YuN/6QY=;
        b=UJ4TWuBsx9kg7S9Qj0AJtGYe1yFVqgJlACyA7siADnm98rkI0dUuGakzarsrbBn2gk
         v0hkpGn1PfESwTrIBmsYIJk2NvFFNjYpRah8gMTuOFzkqDcUk3EVAYiyv+lEZW02Ut9x
         C9N/fF5olTCHmrXLHkqvdN/ncfrMAt81o8s+8G0+BEb1QP693WrL1f6mK9RxMoIY2Ag4
         jFdoidRJy/FtGC4WcCXPTLhXx9fMajVpgm0kkS0N3qjnlwGbGyJCiqPeN2A62gVzDMLB
         TUHEOyw3ZnZrU99e0KnefEJaeWvLVwVxjn3HQWyRlG4e1f3duQSRcnQ78mLVCOJ6sl2x
         Z2vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245422; x=1797850222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4nOo5botjqjsjmJzxm6nUycIAjtboxLS+Me4YuN/6QY=;
        b=eUzxh9zGWOlTx8y9t7gHtmNyy5F/PeCKe48ziBuMaslQJSPqJsCcXlYANJ/q/lWCho
         j5ZhPgHKtK+Ut4T+5rEWfxsHHz3LNX0OVBoU2T94CFDp2RO1KBJxYCHcaY/+dvmqLP1d
         P2zr5mfI6f/RwL//YmwiO/7501l14wC3y9pATRapbYie3SL2LjZtImOLvmZN7mGg4tQP
         M6/fvFdMzh7p7xM6xs4ENcr+Y5Z/6sh7H2mkbSF+9JkQzFbJ+/C2xFmZxVa8xA0w6eyF
         3OHDKI9LicLYXKnOuwyGPL8OsVibgeVrYXAj42Zguhr0QK/NbFK+VCa8thuxONg5SZ6a
         Xi9Q==
X-Gm-Message-State: AB4q+uGzL5ObtHa83jrTSCmuHliJHYPdoENgN44hHARGCsK17BNKIJ1V
	F0Wv5KiZBdEaOkAmLnAql4W5VAFQIGP/cID2cSYEQ+6nW96O6JLsFTtmAXFjxBCGq4gc0X3EBAG
	UsV0mZKVYYkJJduqWy+cbckNsqWf6+3+yUBlJQ1n1h6/foILL+mVbmLdM/+geS7wWadJBeCPY
X-Gm-Gg: AZFdTZepm1HTUPJP7zLULbbjLw+EwM7NnWvYS30ykyGQDx1QkaCxeCNidb4LyglKEhD
	C36Jzs1znE2QQYtsWVvKLVWsf9rcIlp1SflK9VPEVRueAF+PALLZExG0+MbQafoKjzTnUeDKyMD
	Ei3afYYOpYvOiTTNv+TUSv13nIFKrdkOmgUPtPaACWaLinnGTfI2lGBm0R6SYEb4puR9JtnyQXM
	jKFxu+0FdbfR9ZQMqvrMM4g9sJWOrpVcv4y15T4YJX1ZtN0W5hR3lRoMq3YCLFYul3XZl1KX02u
	eAUOdxBZYmkYoFR4YVULuZ/+payw/XaVV6r885xza8HcABmb2fG+f7ePpQY6B1BinGIwMqmY1ha
	lqWUUpzzv24q1wOZPvErZlxMXvEt1XYvrvIsf4ndeFgvRnfZHPu+ilPkw/5NQEATmGYTEkjYfgx
	L/9cbOKotRNffsWF+6KK2xeU1K2b4n52v2PS8wz0X81UmNn24PYkapPr0ZFS+wC1I=
X-Received: by 2002:a17:90a:104f:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b90fad120emr1138692a91.38.1797245421643;
        Mon, 14 Dec 2026 02:50:21 -0800 (PST)
X-Received: by 2002:a17:90a:104f:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b90fad120emr1138682a91.38.1797245420944;
        Mon, 14 Dec 2026 02:50:20 -0800 (PST)
Received: from hu-aisr-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b926ca34sm10181947a91.1.2026.12.14.02.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:50:20 -0800 (PST)
From: Aishwarya R <aishwarya.r@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next v4] wifi: ath12k: protect DP peer key cache with RCU
Date: Mon, 14 Dec 2026 16:20:15 +0530
Message-Id: <20261214105015.1170918-1-aishwarya.r@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX6FoTGbJDnKAk
 rQWbUb7nSmdd5Egh3G9uZB8hRWMDChlvbnhrbd5aCrM0GXqCl61rp6bTaNa6xNHcI/veigfa0Nt
 6L5z8rrBLGB3LHbYqOElunR5Yk2iU6MMUJK0pBm0FcVtmdguft7/T3xLdvojraJMh+FW/5uyoEb
 f4l26dei3U8EODP+Ps9K4EkFZXOY9ogRfZoVKlSRIokBMhbiRHeGXMxr9KozJv5NBcPStMI9tnJ
 eeEfd98foQ21ftfCsa2vpxcR0yyVUYEViNH3++y/BC7VHWjYrFpXnWTUR8wSi4WA80/ogtoWZEw
 mC6kmwUQvy4kehG35YuvHDTUgLqSa9nFyUIotI2oE63bOqVzXD8y6W3oIeS9RyL0v7y2ljd5/dD
 5HMG2zE2uWD/QWSA528uDwEuBZR6G1I5wchecgxkQBANREf+QdK4FzyOchWHuF+GdDghiGky08h
 9wut4870wvumLqhkiHg==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fc9ef cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=7vOX30R0kcpPTSyLrsoA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: NIJWqGwMwSRITHOKTH_B5uTgqGMHC1mg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfXwDVeK5bWfDDX
 wzxNgtFlXVeBdJaSayAVsEC9T5PHtuEilldWi2LtFmBExKYIeCje1qwcMalmnkQmtBiGsRMYq4R
 dgIVEEI/+KFTpnja6VmhvZHAGWOXv/E=
X-Proofpoint-GUID: NIJWqGwMwSRITHOKTH_B5uTgqGMHC1mg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_025025_679890_7C347B97 
X-CRM114-Status: GOOD (  24.90  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dp_peer->keys[] caches ieee80211_key_conf pointers for use in the
data path. These pointers are updated by ath12k_mac_set_key() and
ath12k_mac_clear_peer_keys(), while RX and TX processing access them
concurrently.

RX processing dereferences cached keys during TKIP MIC verification,
and TX processing uses the cached multicast key to determine the cipher
type for transmitted frames. The existing peer lookup locking only
protects retrieval of dp_peer and provides no synchronization for
subsequent accesses to dp_peer->keys[].

This creates a potential use-after-free window. During key replacement
or removal, RX or TX processing may continue using a cached
ieee80211_key_conf pointer concurrently with the cache update,
resulting in the dereference of a stale pointer.

Protect dp_peer->keys[] with RCU. Use rcu_assign_pointer() when
publishing or removing cached key entries and use rcu_dereference()
when accessing them from RX and TX paths. This provides proper
synchronization between readers and updaters of the cached key
references.

Also remove the cached sec_type and sec_type_grp fields from dp_peer.
These fields duplicate information already available through the cached
key configuration and may become inconsistent with dp_peer->keys[].
Derive the encryption type directly from the key configuration so that
the cached key entry remains the single source of truth.

Move cache invalidation to sta_pre_rcu_remove(), which fires before the
RCU grace period in station teardown, ensuring no stale pointer remains
visible to the data path when mac80211 frees the keys in
__sta_info_destroy_part2().

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Signed-off-by: Aishwarya R <aishwarya.r@oss.qualcomm.com>
---
Changes in v4:
- Changed ath12k_mac_clear_peer_keys() to return void and added warn
when peer is missing
Changes in v3:
- fixed redundant dp_peer key clearing in sta_pre_rcu_remove
- rebased the changes
Changes in v2:
- Rebased the changes
---
 drivers/net/wireless/ath/ath12k/dp_peer.c     |  49 +++++
 drivers/net/wireless/ath/ath12k/dp_peer.h     |  11 +-
 drivers/net/wireless/ath/ath12k/mac.c         | 182 +++++++-----------
 drivers/net/wireless/ath/ath12k/mac.h         |   3 +
 .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |   4 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  23 ++-
 drivers/net/wireless/ath/ath12k/wifi7/hw.c    |   7 +-
 drivers/net/wireless/ath/ath12k/wmi.h         |   5 +-
 8 files changed, 157 insertions(+), 127 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
index e945e4fc7b59..ac61088476e2 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.c
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.c
@@ -394,6 +394,55 @@ struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr(struct ath12k_dp_hw *dp_hw, u
 }
 EXPORT_SYMBOL(ath12k_dp_peer_find_by_addr);
 
+int ath12k_dp_peer_set_key_config(struct ath12k_dp_hw *dp_hw,
+				  const u8 *peer_addr,
+				  enum set_key_cmd cmd,
+				  struct ieee80211_key_conf *key,
+				  struct ieee80211_sta *sta)
+{
+	struct ath12k_dp_peer *dp_peer;
+
+	guard(spinlock_bh)(&dp_hw->peer_lock);
+
+	if (sta)
+		dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw, (u8 *)peer_addr,
+							      sta);
+	else
+		dp_peer = ath12k_dp_peer_find_by_addr(dp_hw, (u8 *)peer_addr);
+
+	if (!dp_peer) {
+		/* No peer means no key to disable. */
+		if (cmd == DISABLE_KEY)
+			return 0;
+
+		return -ENOENT;
+	}
+
+	switch (cmd) {
+	case SET_KEY:
+		rcu_assign_pointer(dp_peer->keys[key->keyidx], key);
+		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
+			WRITE_ONCE(dp_peer->ucast_keyidx, key->keyidx);
+		else
+			WRITE_ONCE(dp_peer->mcast_keyidx, key->keyidx);
+		return 0;
+	case DISABLE_KEY:
+		rcu_assign_pointer(dp_peer->keys[key->keyidx], NULL);
+		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE) {
+			if (READ_ONCE(dp_peer->ucast_keyidx) == key->keyidx)
+				WRITE_ONCE(dp_peer->ucast_keyidx,
+					   WMI_INVALID_KEY_INDEX);
+		} else {
+			if (READ_ONCE(dp_peer->mcast_keyidx) == key->keyidx)
+				WRITE_ONCE(dp_peer->mcast_keyidx,
+					   WMI_INVALID_KEY_INDEX);
+		}
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
 void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
 				   struct ath12k_dp_peer *dp_peer)
 {
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
index f43c3337aa37..f44fef204554 100644
--- a/drivers/net/wireless/ath/ath12k/dp_peer.h
+++ b/drivers/net/wireless/ath/ath12k/dp_peer.h
@@ -153,11 +153,8 @@ struct ath12k_dp_peer {
 	 */
 	u16 free_slot_map;
 
-	u16 sec_type_grp;
-	u16 sec_type;
-
 	/* Info used in MMIC verification of * RX fragments */
-	struct ieee80211_key_conf *keys[WMI_MAX_KEY_INDEX + 1];
+	struct ieee80211_key_conf __rcu *keys[WMI_MAX_KEY_INDEX + 1];
 	struct ath12k_dp_link_peer __rcu *link_peers[ATH12K_NUM_MAX_LINKS];
 	struct ath12k_reoq_buf reoq_bufs[IEEE80211_NUM_TIDS + 1];
 	struct ath12k_dp_rx_tid rx_tid[IEEE80211_NUM_TIDS + 1];
@@ -240,4 +237,10 @@ ath12k_dp_peer_get_peerid_index(struct ath12k_dp *dp, u16 peer_id)
 	return (peer_id & ATH12K_PEER_ML_ID_VALID) ? peer_id
 		: ((dp->device_id << ATH12K_DP_PEER_TABLE_DEVICE_ID_SHIFT) | peer_id);
 }
+
+int ath12k_dp_peer_set_key_config(struct ath12k_dp_hw *dp_hw,
+				  const u8 *peer_addr,
+				  enum set_key_cmd cmd,
+				  struct ieee80211_key_conf *key,
+				  struct ieee80211_sta *sta);
 #endif
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index fc0e30c5162a..84a84accc751 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -6215,55 +6215,32 @@ static int ath12k_install_key(struct ath12k_link_vif *arvif,
 	return ret;
 }
 
-static int ath12k_clear_peer_keys(struct ath12k_link_vif *arvif,
-				  const u8 *addr)
+static void ath12k_mac_clear_peer_keys(struct ath12k_hw *ah,
+				       struct ieee80211_sta *sta)
 {
-	struct ath12k *ar = arvif->ar;
-	struct ath12k_base *ab = ar->ab;
-	struct ath12k_dp_link_peer *peer;
-	int first_errno = 0;
-	int ret;
-	int i, len;
-	u32 flags = 0;
-	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
-	struct ieee80211_key_conf *keys[WMI_MAX_KEY_INDEX + 1] = {};
-
-	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
-
-	spin_lock_bh(&dp->dp_lock);
-	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id, addr);
-	if (!peer || !peer->dp_peer) {
-		spin_unlock_bh(&dp->dp_lock);
-		return -ENOENT;
-	}
+	struct ath12k_dp_hw *dp_hw = &ah->dp_hw;
+	struct ath12k_dp_peer *dp_peer;
+	int i;
 
-	len = ARRAY_SIZE(peer->dp_peer->keys);
-	for (i = 0; i < len; i++) {
-		if (!peer->dp_peer->keys[i])
-			continue;
+	lockdep_assert_wiphy(ah->hw->wiphy);
 
-		keys[i] = peer->dp_peer->keys[i];
-		peer->dp_peer->keys[i] = NULL;
+	spin_lock_bh(&dp_hw->peer_lock);
+	dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw,
+						      (u8 *)sta->addr, sta);
+	if (!dp_peer) {
+		spin_unlock_bh(&dp_hw->peer_lock);
+		ath12k_warn(ah->radio[0].ab,
+			    "failed to find peer %pM while clearing keys\n",
+			    sta->addr);
+		return;
 	}
 
-	spin_unlock_bh(&dp->dp_lock);
+	for (i = 0; i < ARRAY_SIZE(dp_peer->keys); i++)
+		rcu_assign_pointer(dp_peer->keys[i], NULL);
 
-	for (i = 0; i < len; i++) {
-		if (!keys[i])
-			continue;
-
-		/* key flags are not required to delete the key */
-		ret = ath12k_install_key(arvif, keys[i],
-					 DISABLE_KEY, addr, flags);
-		if (ret < 0 && first_errno == 0)
-			first_errno = ret;
-
-		if (ret < 0)
-			ath12k_warn(ab, "failed to remove peer key %d: %d\n",
-				    i, ret);
-	}
-
-	return first_errno;
+	WRITE_ONCE(dp_peer->ucast_keyidx, WMI_INVALID_KEY_INDEX);
+	WRITE_ONCE(dp_peer->mcast_keyidx, WMI_INVALID_KEY_INDEX);
+	spin_unlock_bh(&dp_hw->peer_lock);
 }
 
 static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
@@ -6273,12 +6250,12 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
 {
 	struct ieee80211_sta *sta = NULL;
 	struct ath12k_base *ab = ar->ab;
-	struct ath12k_dp_link_peer *peer;
 	struct ath12k_sta *ahsta;
+	const u8 *dp_peer_addr;
 	const u8 *peer_addr;
+	struct ath12k_dp_peer *dp_peer;
 	int ret;
 	u32 flags = 0;
-	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
@@ -6288,41 +6265,46 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
 	if (test_bit(ATH12K_FLAG_HW_CRYPTO_DISABLED, &ab->dev_flags))
 		return 1;
 
-	if (sta)
+	if (sta) {
 		peer_addr = arsta->addr;
-	else
+		dp_peer_addr = sta->addr;
+	} else {
 		peer_addr = arvif->bssid;
+		/*
+		 * For STA vifs the dp_peer is indexed by the AP MLD address
+		 * (vif->cfg.ap_addr), not the per-link BSSID in arvif->bssid.
+		 */
+		if (arvif->ahvif->vdev_type == WMI_VDEV_TYPE_STA)
+			dp_peer_addr = arvif->ahvif->vif->cfg.ap_addr;
+		else
+			dp_peer_addr = peer_addr;
+	}
 
 	key->hw_key_idx = key->keyidx;
 
-	/* the peer should not disappear in mid-way (unless FW goes awry) since
-	 * we already hold wiphy lock. we just make sure its there now.
-	 */
-	spin_lock_bh(&dp->dp_lock);
-	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id,
-							 peer_addr);
-	if (!peer || !peer->dp_peer) {
-		spin_unlock_bh(&dp->dp_lock);
+	if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
+		flags = WMI_KEY_PAIRWISE;
+	else
+		flags = WMI_KEY_GROUP;
 
+	/* Avoid sending DISABLE_KEY for an already deleted peer. */
+	spin_lock_bh(&ar->ah->dp_hw.peer_lock);
+	if (sta)
+		dp_peer = ath12k_dp_peer_find_by_addr_and_sta(&ar->ah->dp_hw,
+							      (u8 *)dp_peer_addr, sta);
+	else
+		dp_peer = ath12k_dp_peer_find_by_addr(&ar->ah->dp_hw,
+						      (u8 *)dp_peer_addr);
+	spin_unlock_bh(&ar->ah->dp_hw.peer_lock);
+	if (!dp_peer) {
 		if (cmd == SET_KEY) {
 			ath12k_warn(ab, "cannot install key for non-existent peer %pM\n",
 				    peer_addr);
 			return -EOPNOTSUPP;
 		}
-
-		/* if the peer doesn't exist there is no key to disable
-		 * anymore
-		 */
 		return 0;
 	}
 
-	spin_unlock_bh(&dp->dp_lock);
-
-	if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
-		flags = WMI_KEY_PAIRWISE;
-	else
-		flags = WMI_KEY_GROUP;
-
 	ret = ath12k_install_key(arvif, key, cmd, peer_addr, flags);
 	if (ret) {
 		ath12k_warn(ab, "ath12k_install_key failed (%d)\n", ret);
@@ -6335,29 +6317,10 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
 		return ret;
 	}
 
-	spin_lock_bh(&dp->dp_lock);
-	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id,
-							 peer_addr);
-	if (peer && peer->dp_peer && cmd == SET_KEY) {
-		peer->dp_peer->keys[key->keyidx] = key;
-		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE) {
-			peer->dp_peer->ucast_keyidx = key->keyidx;
-			peer->dp_peer->sec_type =
-					ath12k_dp_tx_get_encrypt_type(key->cipher);
-		} else {
-			peer->dp_peer->mcast_keyidx = key->keyidx;
-			peer->dp_peer->sec_type_grp =
-					ath12k_dp_tx_get_encrypt_type(key->cipher);
-		}
-	} else if (peer && peer->dp_peer && cmd == DISABLE_KEY) {
-		peer->dp_peer->keys[key->keyidx] = NULL;
-		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
-			peer->dp_peer->ucast_keyidx = 0;
-		else
-			peer->dp_peer->mcast_keyidx = 0;
-	} else if (!peer)
-		/* impossible unless FW goes crazy */
-		ath12k_warn(ab, "peer %pM disappeared!\n", peer_addr);
+	ret = ath12k_dp_peer_set_key_config(&ar->ah->dp_hw, dp_peer_addr,
+					    cmd, key, sta);
+	if (ret)
+		return ret;
 
 	if (sta) {
 		ahsta = ath12k_sta_to_ahsta(sta);
@@ -6379,8 +6342,6 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
 		}
 	}
 
-	spin_unlock_bh(&dp->dp_lock);
-
 	return 0;
 }
 
@@ -7237,30 +7198,13 @@ static void ath12k_mac_station_post_remove(struct ath12k *ar,
 	spin_unlock_bh(&dp->dp_lock);
 }
 
-static int ath12k_mac_station_unauthorize(struct ath12k *ar,
-					  struct ath12k_link_vif *arvif,
-					  struct ath12k_link_sta *arsta)
+static void ath12k_mac_station_unauthorize(struct ath12k *ar,
+					   struct ath12k_link_vif *arvif,
+					   struct ath12k_link_sta *arsta)
 {
-	int ret;
-
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
 	arsta->ahsta->is_authorized = false;
-
-	/* Driver must clear the keys during the state change from
-	 * IEEE80211_STA_AUTHORIZED to IEEE80211_STA_ASSOC, since after
-	 * returning from here, mac80211 is going to delete the keys
-	 * in __sta_info_destroy_part2(). This will ensure that the driver does
-	 * not retain stale key references after mac80211 deletes the keys.
-	 */
-	ret = ath12k_clear_peer_keys(arvif, arsta->addr);
-	if (ret) {
-		ath12k_warn(ar->ab, "failed to clear all peer keys for vdev %i: %d\n",
-			    arvif->vdev_id, ret);
-		return ret;
-	}
-
-	return 0;
 }
 
 static int ath12k_mac_station_authorize(struct ath12k *ar,
@@ -7936,6 +7880,22 @@ static int ath12k_mac_select_links(struct ath12k_base *ab,
 	return 0;
 }
 
+/*
+ * Clear cached key references before mac80211's station-removal grace
+ * period, so it also protects readers until ieee80211_free_sta_keys().
+ */
+void ath12k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
+				      struct ieee80211_vif *vif,
+				      struct ieee80211_sta *sta)
+{
+	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
+
+	lockdep_assert_wiphy(hw->wiphy);
+
+	ath12k_mac_clear_peer_keys(ah, sta);
+}
+EXPORT_SYMBOL(ath12k_mac_op_sta_pre_rcu_remove);
+
 int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 			    struct ieee80211_vif *vif,
 			    struct ieee80211_sta *sta,
diff --git a/drivers/net/wireless/ath/ath12k/mac.h b/drivers/net/wireless/ath/ath12k/mac.h
index 61c2ec8865a3..4bb845284838 100644
--- a/drivers/net/wireless/ath/ath12k/mac.h
+++ b/drivers/net/wireless/ath/ath12k/mac.h
@@ -251,6 +251,9 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 			    struct ieee80211_sta *sta,
 			    enum ieee80211_sta_state old_state,
 			    enum ieee80211_sta_state new_state);
+void ath12k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
+				      struct ieee80211_vif *vif,
+				      struct ieee80211_sta *sta);
 int ath12k_mac_op_sta_set_txpwr(struct ieee80211_hw *hw,
 				struct ieee80211_vif *vif,
 				struct ieee80211_sta *sta);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
index c2636e87b4c2..f0a44ee05983 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
@@ -43,8 +43,8 @@ int ath12k_wifi7_dp_peer_create(struct ath12k_hw *ah,
 	dp_peer->sta_id = ATH12K_STA_ID_INVALID;
 	dp_peer->ucast_ra_only = params->ucast_ra_only;
 
-	dp_peer->sec_type = HAL_ENCRYPT_TYPE_OPEN;
-	dp_peer->sec_type_grp = HAL_ENCRYPT_TYPE_OPEN;
+	dp_peer->ucast_keyidx = WMI_INVALID_KEY_INDEX;
+	dp_peer->mcast_keyidx = WMI_INVALID_KEY_INDEX;
 
 	dp_peer->free_slot_map = U16_MAX;
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 473887ed4bb1..9f6eb5c64498 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -357,8 +357,10 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 	bool is_decrypted = false;
 	struct ieee80211_hdr *hdr;
 	struct ath12k_dp_peer *peer;
+	struct ieee80211_key_conf *key_conf = NULL;
 	struct ieee80211_rx_status *rx_status = rx_info->rx_status;
 	u32 err_bitmap = rx_info->err_bitmap;
+	u8 key_idx;
 
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
 			 "dp_rx_h_mpdu called without rcu lock");
@@ -389,10 +391,12 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 		 */
 		rxcb->is_mcbc = rxcb->is_mcbc && !peer->ucast_ra_only;
 
-		if (rxcb->is_mcbc)
-			enctype = peer->sec_type_grp;
-		else
-			enctype = peer->sec_type;
+		key_idx = rxcb->is_mcbc ? READ_ONCE(peer->mcast_keyidx) :
+				 READ_ONCE(peer->ucast_keyidx);
+		if (key_idx <= WMI_MAX_KEY_INDEX)
+			key_conf = rcu_dereference(peer->keys[key_idx]);
+		enctype = key_conf ? ath12k_dp_tx_get_encrypt_type(key_conf->cipher)
+				: HAL_ENCRYPT_TYPE_OPEN;
 	} else {
 		enctype = HAL_ENCRYPT_TYPE_OPEN;
 	}
@@ -1053,11 +1057,16 @@ static int ath12k_wifi7_dp_rx_h_verify_tkip_mic(struct ath12k_pdev_dp *dp_pdev,
 	tail_len = IEEE80211_CCMP_MIC_LEN + IEEE80211_TKIP_ICV_LEN + FCS_LEN;
 
 	if (!is_multicast_ether_addr(hdr->addr1))
-		key_idx = peer->ucast_keyidx;
+		key_idx = READ_ONCE(peer->ucast_keyidx);
 	else
-		key_idx = peer->mcast_keyidx;
+		key_idx = READ_ONCE(peer->mcast_keyidx);
 
-	key_conf = peer->keys[key_idx];
+	if (key_idx > WMI_MAX_KEY_INDEX)
+		goto mic_fail;
+
+	key_conf = rcu_dereference(peer->keys[key_idx]);
+	if (!key_conf)
+		goto mic_fail;
 
 	data = msdu->data + head_len;
 	data_len = msdu->len - head_len - tail_len;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index 05cdb8e88827..df4378cfd627 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -1117,6 +1117,7 @@ static void ath12k_wifi7_mac_op_tx(struct ieee80211_hw *hw,
 	u8 link_id;
 	int ret;
 	struct ath12k_dp *tmp_dp;
+	u8 keyidx;
 
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
 		ieee80211_free_txskb(hw, skb);
@@ -1307,7 +1308,10 @@ static void ath12k_wifi7_mac_op_tx(struct ieee80211_hw *hw,
 				continue;
 			}
 
-			key = peer->dp_peer->keys[peer->dp_peer->mcast_keyidx];
+			keyidx = READ_ONCE(peer->dp_peer->mcast_keyidx);
+			key = (keyidx <= WMI_MAX_KEY_INDEX) ?
+				rcu_dereference(peer->dp_peer->keys[keyidx]) :
+				NULL;
 			if (key) {
 				skb_cb->cipher = key->cipher;
 				skb_cb->flags |= ATH12K_SKB_CIPHER_SET;
@@ -1367,6 +1371,7 @@ static const struct ieee80211_ops ath12k_ops_wifi7 = {
 	.set_key                        = ath12k_mac_op_set_key,
 	.set_rekey_data	                = ath12k_mac_op_set_rekey_data,
 	.sta_state                      = ath12k_mac_op_sta_state,
+	.sta_pre_rcu_remove             = ath12k_mac_op_sta_pre_rcu_remove,
 	.sta_set_txpwr			= ath12k_mac_op_sta_set_txpwr,
 	.link_sta_rc_update		= ath12k_mac_op_link_sta_rc_update,
 	.sta_set_4addr                  = ath12k_mac_op_sta_set_4addr,
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index d629db97baf2..0fc99b0dd13a 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -5064,8 +5064,9 @@ enum wmi_ap_ps_peer_param {
 
 #define DISABLE_SIFS_RESPONSE_TRIGGER 0
 
-#define WMI_MAX_KEY_INDEX   7
-#define WMI_MAX_KEY_LEN     32
+#define WMI_MAX_KEY_INDEX     7
+#define WMI_INVALID_KEY_INDEX (WMI_MAX_KEY_INDEX + 1)
+#define WMI_MAX_KEY_LEN       32
 
 enum wmi_key_type {
 	WMI_KEY_PAIRWISE = 0,

base-commit: bff4c99b8928e89321fe00aa157ce70a8402f2ff
-- 
2.34.1


