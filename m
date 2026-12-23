Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C25606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dRHaCSIQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=pmTAQ7+5;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=HbivHFr4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=J+ANDi7mOW/JIV+v0PcF5FGCQQdACWnXpaCyabQd8Vw=; b=dRHaCSIQbrrtpfBxGGZTjyaDs8
	On4hFxF4jETBA3Z4M4tAoNVnyQmPXIgYL97NZO2nNRPr/MIQBM1Yjdmq6IHFrD6Un7SoVGK3fFeiP
	K0NfTgPZPvKtxi9eAfy9DzQccCFPp8J7KF2iFkCp1H2UGTAx5dAC3xby1Af7SJM/3V/8WH9FgTp/Y
	yqgaaGFVZkMQ7e3fWYtzlVr2TIqL+3NoaC66w/GiZowViNZ8EdHXF0fuxyKVYVLwmnWso1gUB1nw5
	4vP16Cxw6W7mJy5j+AdBYQAo6fQwWnPrhZahxP1Uywc3/gokmD24Rar9ZlzVAaPM6N1hmDvZYqdf1
	SlB8mYSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLm9-0000000DMuw-30vw;
	Wed, 23 Dec 2026 12:49:01 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLm8-0000000DMup-37XR
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:49:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Date:Subject:Cc:To:From:Message-ID:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=J+ANDi7mOW/JIV+v0PcF5FGCQQdACWnXpaCyabQd8Vw=; b=pmTAQ7+5/5XSvD7XMKErnRlGAt
	fEX11R1klO0MlgUUT7CBtRePDBGIqU0RK0WHfNl/SUKHzGqLSJ5WXwHBzoQzPDCtnIuCsgNqSTSlI
	4m14/hFu73jg8kilfl0yVHiL5UCrMBDOWcIOzKcjE3qNX9AMXA6ANdQxrxEhf+juol4/VD+1PMmCH
	g9CedPQq3+YezJFbUmzgF7GfxYGqhskN2m8l7fE6CDdxvomPg1J4ynJ5RKenjquqv3TiFfT8K9c6b
	UEV+TRXVnpMgHwJaorIq7im65MVQ4MGv2WHMgdDyKn2pi9HU8EQhM9FmhAz9iwo6DxAsdlkyA7Lgg
	F7iThnaA==;
Received: from xmbgsz5.mail.qq.com ([113.108.92.46])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLm3-0000000CEh6-2k5i
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:48:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798030125; bh=J+ANDi7mOW/JIV+v0PcF5FGCQQdACWnXpaCyabQd8Vw=;
	h=From:To:Cc:Subject:Date;
	b=HbivHFr4YJ3Vaw3iTWoLqdo57c3oSBhDrrLcINhfo3jcPu9RbeN6pTlWJNzEMB1HY
	 HZICll0e9oKEQAQy7JDPp35nKU0yqCKgprNud0yBNbRBEM42AWqj3rciZlywFGFD5B
	 IhgbZBm6Mpao3k66+AuITEZ2s5ut8Uq7t2wkB+PM=
Received: from server36.. ([2001:da8:b000:6213:c16a:61d5:7386:1bd2])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id BE03A29B; Wed, 23 Dec 2026 20:47:32 +0800
X-QQ-mid: xmsmtpt1798030052t492fziww
Message-ID: <tencent_B6FFF9D3DF2DA16459CE779CD47563C1A805@qq.com>
X-QQ-XMAILINFO: MQAOa38Yz/8/+GGjVJhfNnfrdcj1OZUJnj+ZHz6VVzcmaj2gVTdHEI+4ZJH32N
	 vbREGo4BVrgF6ycrkZecraU0lHk+SU5P1rmlNnuU0ZtK7VNW6iImBnQYR5slCyGG2k9xlFC6dMF4
	 00/FwOitFpKFGrzM7YsnvKAZWvH2bPNYm7WdtQcXxXsq0feRAOmI+WzlXJrKh/eSWc/WSBrEqUrb
	 rW57aPUj38Zo7x+eoLol1xNF3RFw08zDBJkUC1l45aDUvUR/3VQTytT7AD5fj4+s8OWGHmY4xtpo
	 X/YNCY/AzcPhuaKclMyt7WllACvcqhBGHDzqLN4jHFeA/GVyRdWY66FNgP5a43PnOiXlAlDzznUz
	 0+vwGbJEJqx6JbK6t5aAlGn0q1TjHN00yLI80O7b++KEPGK27PiA1pEje5ODMB1d2r70FoSVwT84
	 AT30Y0vRUVVhW2Fzo4dhc/6FONQ0VQ6/luVBqr9bOHsKf/FydDyEfZD4a6g9DT7Lk7tKcAkmg8tt
	 iYzElHdAqkEekb1fxXTog24hI/KTWYI8MuYfWJ8g7ED6tqL3QC5Bq1PpWffxaOwDWkFFlVQo9E08
	 61iaqopqf+v8dyVWIEoLofDdlpMg+gg+IPfEIQOB9y9Aa9sA2c/cpQ9TkNBgfRJ5G7QWK1S+79dP
	 DiwMWSPqnsj2A1yeOZJidTsNLFjWPqvqz25LNoSlC9BpCo0CbS+Uh/YIl5naxiKt7JFsFreTIYCK
	 6YsKejF9zu/cxNdozb9V3cSAkK1GX8o4+26qS1uSDNExWtGPc+6gCMiUcZuOnW5/xUn0LmmSmyx1
	 UOkXLXq3RfzahRw1TnebFCVSfBTh2tX0cJRVjYyaqymoC/1ZYUKelfa1rhUC6kdmZ+03pMTgSraz
	 yzw2iX1bZwMFm2OZHKcDECW3WxXcTT9lH+S9wzeYVLZxUOEFbkwzyTwf7heMwcR+QzuDtR55vBvO
	 4GLrlKyTY0cueC4kwx0hagq3UtW39PSAUhgTAFjZUxKBTGmc9QKBm8QVHv1MH6984HvTpD8AQZgG
	 L00ockvf223Pg5ZSBVGiWwRH1WLEuNRM7Ab8E5sjSQ+V5kb/jXZh4EBuSgpszl0cmIB+tQge+CDd
	 4zzmKJgS9FoZlPj0SAsmmalFLIJg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Syh-Xiong <1850029304@qq.com>
To: jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org,
	ath12k@lists.infradead.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] wifi: ath12k: fix TOCTOU use-after-free in ath12k_mac_op_vif_cfg_changed()
Date: Wed, 23 Dec 2026 20:47:29 +0800
X-OQ-MSGID: <20261223124729.2532107-1-1850029304@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_124856_850988_1D6215FB 
X-CRM114-Status: GOOD (  14.98  )
X-Spam-Score: 0.1 (/)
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

ath12k_mac_op_vif_cfg_changed() looks up the AP station with
ieee80211_find_sta() under rcu_read_lock(), derives ahsta from it, and
uses ahsta->assoc_link_id to resolve the assoc link arvif.  It then
drops the RCU read lock and, after ath12k_dp_arch_peer_assoc() and
ath12k_bss_assoc() (which blocks waiting for WMI peer assoc
completion), reads ahsta->assoc_link_id again to clear the assoc link
from the links bitmap.

ieee80211_find_sta() only guarantees that the returned struct
ieee80211_sta pointer is valid while the RCU read lock is held.  The
embedded struct ath12k_sta is freed together with the station, so a
station or link removal concurrent with the sleeping WMI operations can
free it before the second dereference, resulting in a use-after-free
read.  Even without a free, the field is read twice across a long
sleeping window; if it changes in between, the link ID used to resolve
arvif and the link ID cleared from the bitmap can differ, causing the
assoc link to be associated twice or another link to be skipped.

Copy assoc_link_id into a local variable while still under the RCU read
lock, validate it before indexing ahvif->link[], and use the local copy
after rcu_read_unlock().  Also add missing NULL checks for arvif,
arvif->ar and the link bss_conf, matching the loop that follows.

-How discovered: manual code inspection of ath12k_mac_op_vif_cfg_changed()
 during an audit of RCU lifetime handling in the ath12k driver,
 with LLM assistance.
-Triggered: no.  This is a theoretical issue found by static code
 analysis; it is not known to have been triggered at runtime.  No KASAN
 report, kernel log or reproducer is available, and the patch was not
 built or runtime tested.

Fixes: ead6d41116b8 ("wifi: ath12k: make assoc link associate first")
Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d..063b274a7ae8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4604,6 +4604,7 @@ void ath12k_mac_op_vif_cfg_changed(struct ieee80211_hw *hw,
 	struct ieee80211_sta *sta;
 	struct ath12k_sta *ahsta;
 	struct ath12k *ar;
+	u8 assoc_link_id;
 	u8 link_id;
 
 	lockdep_assert_wiphy(hw->wiphy);
@@ -4629,15 +4630,36 @@ void ath12k_mac_op_vif_cfg_changed(struct ieee80211_hw *hw,
 			}
 
 			ahsta = ath12k_sta_to_ahsta(sta);
+			assoc_link_id = ahsta->assoc_link_id;
+			if (assoc_link_id >= IEEE80211_MLD_MAX_NUM_LINKS) {
+				rcu_read_unlock();
+				ath12k_hw_warn(ahvif->ah,
+					       "invalid assoc link id %u\n",
+					       assoc_link_id);
+				return;
+			}
 			arvif = wiphy_dereference(hw->wiphy,
-						  ahvif->link[ahsta->assoc_link_id]);
+						  ahvif->link[assoc_link_id]);
 			rcu_read_unlock();
 
+			if (!arvif || !arvif->ar) {
+				ath12k_hw_warn(ahvif->ah,
+					       "failed to find assoc link vif for link %u\n",
+					       assoc_link_id);
+				return;
+			}
+
 			ar = arvif->ar;
 			/* there is no reason for which an assoc link's
 			 * bss info does not exist
 			 */
 			info = ath12k_mac_get_link_bss_conf(arvif);
+			if (!info) {
+				ath12k_hw_warn(ahvif->ah,
+					       "failed to get bss info for assoc link %u\n",
+					       assoc_link_id);
+				return;
+			}
 			if (ath12k_dp_arch_peer_assoc(ar->ab->dp, &ar->ah->dp_hw,
 						      &ahvif->dp_vif,
 						      vif->cfg.ap_addr)) {
@@ -4648,7 +4670,7 @@ void ath12k_mac_op_vif_cfg_changed(struct ieee80211_hw *hw,
 			ath12k_bss_assoc(ar, arvif, info);
 
 			/* exclude assoc link as it is done above */
-			links &= ~BIT(ahsta->assoc_link_id);
+			links &= ~BIT(assoc_link_id);
 		}
 
 		for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
-- 
2.34.1


