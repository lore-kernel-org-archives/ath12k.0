Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F57606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 09:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f+Ldvbdm;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=M7fXj+9E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Bz0RvKMUQuHkvGL8YASLI+NEz2JqPnb5xk7/Nxr03Z0=; b=f+LdvbdmJ8Mpt1fEpcRWkTvNaF
	jHkEgxfHeSED7GeXjG5Zxz735TzbX6aYyt+8BOihl3PAsZr/sVwro+78naVUpY2TwYIckJlpdNT6c
	F4/eCeFU7bBH68htRUh/iQe/MxpF33LWn6Mm5LnfxLHmkpqaaW9MmEr4YLKijgrhy/Iwhg6vPMSEk
	4WevjzdzyHNFYxuIHEBBKMtAcbXrkzCxGDBebffhoLMt7PMWJkSLIYcp/e/3C82S/vydaW/orK1WV
	w3pXiw7EIqHkGPcCkqM09bZvNOAj2U01Hq/HKvX58e9MQZfFCU7QHN45isLLnAvxC55dgQq2cLbfC
	fXUp5GWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIHJ-0000000Cs25-2C4K;
	Wed, 23 Dec 2026 09:04:57 +0000
Received: from out203-205-221-242.mail.qq.com ([203.205.221.242])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgIHD-0000000Cs0M-29te
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 09:04:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798016687; bh=Bz0RvKMUQuHkvGL8YASLI+NEz2JqPnb5xk7/Nxr03Z0=;
	h=From:To:Cc:Subject:Date;
	b=M7fXj+9Ey1QiEYvqlDM1KajOr5aZ8veS2hJf4lDCP8ctGxBHaqkmgGTLmuUzg69dD
	 xpM9ZS7i36fWxAyGjoHUV3TkeD3n0Wb9Nms9x8MqPTU0Ml6+JXndBo3FhYImHLP9Mx
	 /JcfpxH0UXeZtzo+Zb165hz77y1HwIDg1xbgHZgc=
Received: from server36.. ([2001:da8:b000:6213:a00f:43e9:a344:9fa6])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 12D2EE24; Wed, 23 Dec 2026 17:04:45 +0800
X-QQ-mid: xmsmtpt1798016685ts4v8p6x9
Message-ID: <tencent_900FB8422E80F42B7F42B96597FCCAB18C0A@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznGpV041rEFFkbor/gyPwkeJ5XpSZINnWiwHJpCajLw1g5ekW4gh
	 inzxxy0uBCzFdADpZjEsj8Z6pUgh4s+Pqu5kc6UlSciMRpD/PB+5NSdUyxZRby7UxPV3+acJU3Cx
	 vrdjZpvma63vqFiJN/lVH9EGqO1WVOw6AlZwS7t0QAftWUQNxKfGTujVjMHWlg6EpIUPKxHhqYOQ
	 cGH+CVLQycafyT+BWG+Hu0pDOqt+ySNJY/vLkzMhrngWUpGN14KAlDdKNaf8j9skGyRQ5IxdWV8f
	 fhkZl2IsEQz948zFrg/eJUMH0huAEeQQ92IaD2m0KpAbjkRmFz7iLjEC7bgMcy10d6AN7tyKPnzB
	 f0VqBDb4KtWKviawmZs57e0qxY5/LBPP6WhVa/rOk1XKdf8mN8xyjM/PAuQpobvYS7bKv4idLEqo
	 5+NWFHimVzWUxKgoXZr4ASDMO3IAgqUlfTmzDAlP17Ec71XJH/g49xqO4WSUzH+HOSAKY5h8Cv3Y
	 +C+8yAm1JfOEOfb3HaL/xOZtM9wahU9BdWDnUGANYYbBYB5ijXwzpCh+5rNNntoW8p6ofame8Uhk
	 RhPrtVBcCQdoX35daQsF3CHNjRUI0tmAaE53ZtX4KhW7fLVumOHiUFLOaP/jixVm6rgQ7fljqtBF
	 WH6TXpqYfGKvm/E9NW5qyLT8HwQjvWhFn/+WnOkLJmqftaTVCZwxEPfU3hxMhtozIiELHLdXMjQF
	 EazxzfAnLlYfDf2KaB7PJwbgeLyeUXoaebfbV8AUlr4ot/VIUEUsk5cpNVyzCYVZ/6RvwhqqoT5N
	 BGzdbQtqmxypUA9ZGNYoApZmSoLd6jkGEtxrrsc1XV7dA69Wp99ADs5s/FJKkNgJ5Wm6m3tp2j60
	 kTw+dOP+XpbU1GEh7/ykdxggvXCFpDnHG89ZUHzg4e3BcDTSI77+WsxUr1+35KSCl34PJsMY43tn
	 irL7suY2A4qokaLwO+jLywsSOUmY5FeUOpS+qXQQzaL7JEfH3bv5G2w+lbO8f3epRUCIhYV6ch9m
	 h/XJc/XU6T9N1/IxpihhOJTf4pic0+aE6SKSTAYIB+HGHUfrfbyzjAkpr+mXBUAW6tFvR/mAxs4w
	 SwzFjRz4YpgFeukaw=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Syh-Xiong <1850029304@qq.com>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath12k@lists.infradead.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] wifi: ath12k: fix TOCTOU use-after-free in ath12k_bss_assoc()
Date: Wed, 23 Dec 2026 17:04:42 +0800
X-OQ-MSGID: <20261223090442.2399594-1-1850029304@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_010452_020401_B7EBA554 
X-CRM114-Status: GOOD (  11.63  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_bss_assoc() has a time-of-check-to-time-of-use (TOCTOU) race on
the AP station and link station pointers.  ap_sta is obtained with
ieee80211_find_sta() under rcu_read_lock(), and ahsta, arsta and
link_sta are derived from it while holding the RCU read lock.  The RCU
read lock is then released before several sleeping WMI operations,
including ath12k_mac_peer_assoc(), which waits up to one second for the
peer assoc confirmation event and may wait additional time for peer
extended and MLO peer map events.

ieee80211_find_sta() only guarantees that the returned struct
ieee80211_sta pointer is valid while the RCU read lock is held.  After
rcu_read_unlock(), ath12k_bss_assoc() still dereferences
link_sta->ht_cap and link_sta->he_6ghz_capa when calling
ath12k_setup_peer_smps(), and reads ahsta->is_authorized.  A concurrent
station or link-station removal can free these objects before the use,
resulting in a use-after-free read and potentially feeding stale
capability data into the SMPS peer configuration.

Copy ht_cap, he_6ghz_capa and is_authorized into local variables while
still inside the RCU read-side critical section, mirroring the existing
he_cap handling, and use the local copies after rcu_read_unlock() so
that no station pointer obtained under RCU is dereferenced after the
RCU read lock is dropped.

How discovered: manual code inspection of ath12k_bss_assoc() during an
audit of RCU lifetime handling in the ath12k drivers, with LLM assistance.

Triggered: no.  The issue was found by code inspection and is not known
to have been triggered at runtime; no KASAN report, kernel log or
reproducer is available.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d..61607a94a2b2 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4070,7 +4070,10 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 	struct ath12k_link_sta *arsta;
 	struct ieee80211_sta *ap_sta;
 	struct ath12k_sta *ahsta;
+	struct ieee80211_sta_ht_cap ht_cap;
+	struct ieee80211_he_6ghz_capa he_6ghz_capa;
 	u32 hemode = 0;
+	bool is_authorized;
 	int ret;
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
@@ -4112,6 +4115,10 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 		return;
 	}
 
+	ht_cap = link_sta->ht_cap;
+	he_6ghz_capa = link_sta->he_6ghz_capa;
+	is_authorized = ahsta->is_authorized;
+
 	ret = ath12k_peer_assoc_prepare(ar, arvif, arsta, peer_arg, false);
 	if (ret) {
 		ath12k_warn(ar->ab, "failed to prepare peer assoc for %pM: %d\n",
@@ -4155,7 +4162,7 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 	}
 
 	ret = ath12k_setup_peer_smps(ar, arvif, bss_conf->bssid,
-				     &link_sta->ht_cap, &link_sta->he_6ghz_capa);
+				     &ht_cap, &he_6ghz_capa);
 	if (ret) {
 		ath12k_warn(ar->ab, "failed to setup peer SMPS for vdev %d: %d\n",
 			    arvif->vdev_id, ret);
@@ -4190,7 +4197,7 @@ static void ath12k_bss_assoc(struct ath12k *ar,
 		   arvif->vdev_id, bss_conf->bssid, vif->cfg.aid);
 
 	/* Authorize BSS Peer */
-	if (ahsta->is_authorized) {
+	if (is_authorized) {
 		ret = ath12k_wmi_set_peer_param(ar, arvif->bssid,
 						arvif->vdev_id,
 						WMI_PEER_AUTHORIZE,
-- 
2.34.1


