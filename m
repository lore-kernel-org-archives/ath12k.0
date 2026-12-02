Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C30606A31A
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 05:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HrRMRrK7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U0mFUd65;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VU3U0CfC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2MkeAIYhLuyVF31CD99bAKmI/r2RGQjqx4y3jrJRj/4=; b=HrRMRrK7EryfxzrdNpid5j4ERq
	mGWYwULu0OwCgbTTg3FImuVpNon59YWaY+XIoUGJJ4mLy7FYY1N1F8YYbKwUFiDZ/LIypX6+VTUic
	rIYB0Oohr0ZEYzNfMPKwGflavoSxTK5r8yqkirfgImd+BfD+YB1+G8WkD/8AVKfDCTUNl0m6QI3PQ
	OyME70vD2uVwH9VAashCn3tt8DZ9mOUjpLXNKs8ICn5vS5WH1X7cRykGperlUHiVVTo5JEp/Q92Jj
	VJLYFZxM+uQqW0nHpliMJnd3n5sKGMXz8uBB20TH9iOjNzMeb+zdJHbECJqbnZ3ruCHNcR2qeUMbi
	PbaBFWgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdLx-0000000AKk3-2gaF;
	Wed, 02 Dec 2026 05:58:05 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdLv-0000000AKjQ-20kI
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 05:58:04 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uLpU142255
	for <ath12k@lists.infradead.org>; Wed, 2 Dec 2026 05:58:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=2MkeAIYhLuyVF31CD99bAKmI/r2RGQjqx4y
	3jrJRj/4=; b=U0mFUd65oI6mGXe1WmriaE4kj2hYu4HzUx2Tu97US8McDBUwsay
	WnTOjAXeXuNRnRTd2qMyaWdMdwmdsDz7y7p9ncSDPaO73IiRTBmLZ3PeSt67VLo/
	a/sWeVE16J/2DH/lT10RMTIPS2K1jTHiXROJANiOVRWTMv0DS0G+9uR5nKFokGX/
	JUNdOcQupVb+jWWURBuZtJR34o8ZA9vIl0fes4kz36lwbTxgYnnm55HVPeToy6mM
	fOxI/zgobVgVWEE6GukL9J9XhATnGwyjhFVoAu/ysmr070KwQRZe5i3k9OoPWAYD
	xCTHXuahAPeuiv6+aioxXl3LHRL7n4h0/4w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm1y3k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 05:58:02 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so10052551a91.1
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 21:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191081; x=1796795881; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2MkeAIYhLuyVF31CD99bAKmI/r2RGQjqx4y3jrJRj/4=;
        b=VU3U0CfCs9PZUxISfBXhco6VQl19C6De5NNCYNyqZreFNMRUJCtIGAp1DNjXZLNqoY
         +S0xNZ3gcmv03Wl2i5dPiqzjEYI+4+T1+awoDpDSQkua6x6Znbhhq6IocuaiJxgc9SO5
         /GVkTcL4G0ZpYmv/LxshFN4D/3CBkf9wBJBhEyqo2/+cMLtB4xm99NkWccS0nDgKEc86
         dVnJaEMjzO9cwkcItPeRa3k0ZIHE2SLcTCg7t4crc/1u1xbGt4pLiy86KmqGHA2bZfxi
         RyCmGnwjAkK6H4khZRuoKqOzj1JMuYjI/eTDyCHYnWcbIUQkQbAKoAk6DzPWqaxWTtwb
         6lUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191081; x=1796795881;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2MkeAIYhLuyVF31CD99bAKmI/r2RGQjqx4y3jrJRj/4=;
        b=Wkhfc/NnCoDlrIrDMCkx1gLcun7MH9n+C78xo1Ox//lQCRj0fbzU65rnY01FoeU0dg
         t/E6J+Od6C0efI5T8tRW1ZOuPw6MmKEVC5QeN05kuSikrjk3HcgX1C9MKNw7/GeGgc1n
         ULVBqi9xHjwGBrwpk2Bs4fB3dmpB0eat4r+0xXaydxZ7lbfIamTlNICsseW6Njoj873B
         Q7WiVM2fwT3cmoI3Ht5WkQBjiWRPsvDo+ZOjAniJ/do4wVtyUZATkleibXqOIc9JPy/v
         1qtLo31J2mN4iQSkm00vwTNhL9Nyx9D6EbYsiSBSAYu0rWr3P0EC7xnupQF7DDma0tsO
         OQUw==
X-Gm-Message-State: APuU4Z/6kldDePVm/P6Gcn/9va9cuNPZbn7of5GouewAgY02CqpugQ8A
	N0ef4ps7zNYL7wTq6yQl7Z9GWXKOYCaQS9euCuSYey4KCqQrrXmwt4ci7JttgzNNZdmgr741IDh
	InSlcrcO6YCx0lisoHThZH2WyY8cCqpMlDGeuiUBmzaQDhGJ84NXwovuA4gEUI3OU/Ij7Thm3
X-Gm-Gg: AZFdTZfFTUBCRj2M1q2k7shJ8m9EIHXjTebxdi/viHbB/sB4ciIXGA6YlbFYqqEtUUM
	nvvw2NkszHFkeRKb2aU9x6PsHS6ju0Yqr7zys2QA7Ksma/O7kOuui828juR9YrdftpEr6RoOZqp
	y7j7/EStFGOctKXluekVfraCHTxYqCSqUSMAFW6Y2WApCivVzenhYcOdBgs3GUjcFYEGoKO8Ttd
	1rHXniasPFLEOtYBwvgAtjgIe2eo5LBWjjxgX1327m4XmWWf+TX9n+zKE8rCCQZfZ4siPfsZA4R
	MSwRFpwomEA0xDhg0GCN4vZPg0eP1qxS1p9PcV9Wv/gAEb6JfnJE9Vrjd+jwxZo6uWNg6gjL3BG
	i3k7ZpnM38k0za0FGHEJ3+4LVuX3em9LfpWGOudOmsBtLmu7fwWtI198yFfL8cMzrMSoWFUrmXe
	GZj0pH3dSXIGKz87VRP7HOcH6ERoP0yTwRHIRtTftcvsEKpM31H/w+p0KO37jQaf4=
X-Received: by 2002:a17:90b:1d03:b0:3ab:7031:d962 with SMTP id 98e67ed59e1d1-3b41caecd21mr38190158a91.41.1796191080699;
        Tue, 01 Dec 2026 21:58:00 -0800 (PST)
X-Received: by 2002:a17:90b:1d03:b0:3ab:7031:d962 with SMTP id 98e67ed59e1d1-3b41caecd21mr38190143a91.41.1796191080117;
        Tue, 01 Dec 2026 21:58:00 -0800 (PST)
Received: from hu-aisr-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b6fc28asm30473338a91.1.2026.12.01.21.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:57:59 -0800 (PST)
From: Aishwarya R <aishwarya.r@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next v2] wifi: ath12k: protect DP peer key cache with RCU
Date: Wed,  2 Dec 2026 11:27:53 +0530
Message-Id: <20261202055753.339220-1-aishwarya.r@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyMyBTYWx0ZWRfX7Cf6mivRvu7A
 R8qN0oHFmOhl4dZ1Jm0vtpfbSzRJAxARtVrsFpFti6WF21NiOp96ifxEsOz7iEG2N1NWP6v/XKU
 janKazkwIUUXO1EZb5cTNI535x5wICg=
X-Proofpoint-ORIG-GUID: FaCZBPCxQ0DLOjbQU0TwfAv6Be7-3wIA
X-Proofpoint-GUID: FaCZBPCxQ0DLOjbQU0TwfAv6Be7-3wIA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyMyBTYWx0ZWRfX28y72EpmZmTi
 Ojyrb4MjcKfV/+UZYc6BpkrhUUX25STh4kv6fwOSrPWB8NwwBTE79mU8igpVdJSgk8PCnE4E6hj
 SxNKFBVzKvKS0uVJi5TbdCEn+szm2OrxSYHWeBC/Hbx+xAjIpWzRZXfupotm16+3MPLirn8KQWF
 7b5nNaV7cLWesK7DnoV2FpnlEwJppXQYrdLfXTH0K/NPuhf4RqfFsmbUMlR09MTJAG5b6cEuv5b
 v7rkpZ4qXjEviQPGCNZ63uNGWKREjnurJ3SDoFGhW12tPRLJLDhiX7ULR2aziAd4j0zHOA/IWA9
 k808oHGAMmnPXxTBkJH1phsWbhw7gIMxeHhhcdQQrfta55HXpH4fDRHHNmWvlMFBqfqpEqWxc1Q
 4GKqjzbi2cfzbu9e2Irl20AO29HHfRVwpcQx8SzXDconA7cx7DpdF9+8TxuTqKcj6HsNS5jzeAF
 421G/WmH79df8oRSF3A==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fb36a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=7vOX30R0kcpPTSyLrsoA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020023
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_215803_653457_610EE5A9 
X-CRM114-Status: GOOD (  24.83  )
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
Changes in v2:
- Rebased the changes
---
 drivers/net/wireless/ath/ath12k/dp_peer.c     |  53 ++++-
 drivers/net/wireless/ath/ath12k/dp_peer.h     |  10 +-
 drivers/net/wireless/ath/ath12k/mac.c         | 192 ++++++++----------
 drivers/net/wireless/ath/ath12k/mac.h         |   3 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  23 ++-
 drivers/net/wireless/ath/ath12k/wifi7/hw.c    |   7 +-
 drivers/net/wireless/ath/ath12k/wmi.h         |   5 +-
 7 files changed, 170 insertions(+), 123 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
index 5dc7f08e6292..76462731e60c 100644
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
 static void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
 					  struct ath12k_dp_peer *dp_peer)
 {
@@ -541,8 +590,8 @@ int ath12k_dp_peer_create(struct ath12k_dp_hw *dp_hw, u8 *addr,
 	dp_peer->peer_id = params->is_mlo ? params->peer_id : ATH12K_DP_PEER_ID_INVALID;
 	dp_peer->ucast_ra_only = params->ucast_ra_only;
 
-	dp_peer->sec_type = HAL_ENCRYPT_TYPE_OPEN;
-	dp_peer->sec_type_grp = HAL_ENCRYPT_TYPE_OPEN;
+	dp_peer->ucast_keyidx = WMI_INVALID_KEY_INDEX;
+	dp_peer->mcast_keyidx = WMI_INVALID_KEY_INDEX;
 
 	dp_peer->free_slot_map = U16_MAX;
 
diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
index 0a2b9d1814a5..d861d08c8108 100644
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
@@ -217,4 +214,9 @@ ath12k_dp_link_peer_get_sta(const struct ath12k_dp_link_peer *link_peer)
 
 void ath12k_dp_peer_hash_table_delete(struct ath12k_dp_hw *dp_hw,
 				      struct ath12k_dp_peer *dp_peer);
+int ath12k_dp_peer_set_key_config(struct ath12k_dp_hw *dp_hw,
+				  const u8 *peer_addr,
+				  enum set_key_cmd cmd,
+				  struct ieee80211_key_conf *key,
+				  struct ieee80211_sta *sta);
 #endif
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 51ee44e72abf..dcbbec9ca247 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -6092,55 +6092,32 @@ static int ath12k_install_key(struct ath12k_link_vif *arvif,
 	return ret;
 }
 
-static int ath12k_clear_peer_keys(struct ath12k_link_vif *arvif,
-				  const u8 *addr)
+static int ath12k_mac_clear_peer_keys(struct ath12k_link_vif *arvif,
+				      struct ieee80211_sta *sta)
 {
 	struct ath12k *ar = arvif->ar;
-	struct ath12k_base *ab = ar->ab;
-	struct ath12k_dp_link_peer *peer;
-	int first_errno = 0;
-	int ret;
-	int i, len;
-	u32 flags = 0;
-	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
-	struct ieee80211_key_conf *keys[WMI_MAX_KEY_INDEX + 1] = {};
+	struct ath12k_dp_hw *dp_hw = &ar->ah->dp_hw;
+	struct ath12k_dp_peer *dp_peer;
+	int i;
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
-	spin_lock_bh(&dp->dp_lock);
-	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id, addr);
-	if (!peer || !peer->dp_peer) {
-		spin_unlock_bh(&dp->dp_lock);
+	spin_lock_bh(&dp_hw->peer_lock);
+	dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw,
+						      (u8 *)sta->addr, sta);
+	if (!dp_peer) {
+		spin_unlock_bh(&dp_hw->peer_lock);
 		return -ENOENT;
 	}
 
-	len = ARRAY_SIZE(peer->dp_peer->keys);
-	for (i = 0; i < len; i++) {
-		if (!peer->dp_peer->keys[i])
-			continue;
+	for (i = 0; i < ARRAY_SIZE(dp_peer->keys); i++)
+		rcu_assign_pointer(dp_peer->keys[i], NULL);
 
-		keys[i] = peer->dp_peer->keys[i];
-		peer->dp_peer->keys[i] = NULL;
-	}
-
-	spin_unlock_bh(&dp->dp_lock);
-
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
+	WRITE_ONCE(dp_peer->ucast_keyidx, WMI_INVALID_KEY_INDEX);
+	WRITE_ONCE(dp_peer->mcast_keyidx, WMI_INVALID_KEY_INDEX);
+	spin_unlock_bh(&dp_hw->peer_lock);
 
-	return first_errno;
+	return 0;
 }
 
 static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
@@ -6150,12 +6127,12 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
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
 
@@ -6165,41 +6142,46 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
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
@@ -6212,29 +6194,10 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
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
@@ -6256,8 +6219,6 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
 		}
 	}
 
-	spin_unlock_bh(&dp->dp_lock);
-
 	return 0;
 }
 
@@ -7098,30 +7059,13 @@ static void ath12k_mac_station_post_remove(struct ath12k *ar,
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
@@ -7808,6 +7752,40 @@ static int ath12k_mac_select_links(struct ath12k_base *ab,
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
+	struct ath12k_vif *ahvif = ath12k_vif_to_ahvif(vif);
+	struct ath12k_sta *ahsta = ath12k_sta_to_ahsta(sta);
+	unsigned long links = ahsta->links_map;
+	struct ath12k_link_vif *arvif;
+	struct ath12k_link_sta *arsta;
+	u8 link_id;
+	int ret;
+
+	lockdep_assert_wiphy(hw->wiphy);
+
+	for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
+		arvif = wiphy_dereference(hw->wiphy, ahvif->link[link_id]);
+		arsta = wiphy_dereference(hw->wiphy, ahsta->link[link_id]);
+
+		if (WARN_ON(!arvif || !arsta || !arvif->ar))
+			continue;
+
+		ret = ath12k_mac_clear_peer_keys(arvif, sta);
+		if (ret && ret != -ENOENT)
+			ath12k_warn(arvif->ar->ab,
+				    "failed to clear peer keys for %pM link %u: %d\n",
+				    arsta->addr, link_id, ret);
+	}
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
index 2c036ac503e5..0547f404b460 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -1096,6 +1096,7 @@ static void ath12k_wifi7_mac_op_tx(struct ieee80211_hw *hw,
 	u8 link_id;
 	int ret;
 	struct ath12k_dp *tmp_dp;
+	u8 keyidx;
 
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
 		ieee80211_free_txskb(hw, skb);
@@ -1286,7 +1287,10 @@ static void ath12k_wifi7_mac_op_tx(struct ieee80211_hw *hw,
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
@@ -1346,6 +1350,7 @@ static const struct ieee80211_ops ath12k_ops_wifi7 = {
 	.set_key                        = ath12k_mac_op_set_key,
 	.set_rekey_data	                = ath12k_mac_op_set_rekey_data,
 	.sta_state                      = ath12k_mac_op_sta_state,
+	.sta_pre_rcu_remove             = ath12k_mac_op_sta_pre_rcu_remove,
 	.sta_set_txpwr			= ath12k_mac_op_sta_set_txpwr,
 	.link_sta_rc_update		= ath12k_mac_op_link_sta_rc_update,
 	.sta_set_4addr                  = ath12k_mac_op_sta_set_4addr,
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index 843f1d11f9c8..c0345d439854 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -4950,8 +4950,9 @@ enum wmi_ap_ps_peer_param {
 
 #define DISABLE_SIFS_RESPONSE_TRIGGER 0
 
-#define WMI_MAX_KEY_INDEX   7
-#define WMI_MAX_KEY_LEN     32
+#define WMI_MAX_KEY_INDEX     7
+#define WMI_INVALID_KEY_INDEX (WMI_MAX_KEY_INDEX + 1)
+#define WMI_MAX_KEY_LEN       32
 
 enum wmi_key_type {
 	WMI_KEY_PAIRWISE = 0,

base-commit: 851c0117ee50b0e5c417cb9f85f14b43c369fb70
-- 
2.34.1


