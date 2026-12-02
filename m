Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9EB606A699
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 07:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RiXvyHgg;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FfoudEap;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AUiB377M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QK080KtEmKxSzXdGodtXq/PtoJkFLe5yFqvdQfGdKX0=; b=RiXvyHggKLecrU
	blKBdCFz1pcOvXUi6XEQkik3zAsp1a6rC6cfRmD351RvUfnyvsskHvZTSm/59b/sirzbAp32/LDtL
	MWIyHwNG5DYcjDOFZ84m0NkxskXl3t49m9ue7FYacYsw8TRLGD+3QDGMTafBplP034L8VQN3mPp63
	UwbAvP6vxtJxzDhcIplseu4WaMST1TwY8NgDvSOoUm4I7oXJykR6zw4lTH1kETsN95ng0/YHHIRdY
	1kXnELvCDDG4lA24xaI9VDIUzZJaPNZrA5vQGBCq+7xxetCp2F6aviVTjsJpxh9tIfVmEBQ0Ammj6
	FhHFJnJa8BaIwLMcjGtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfF7-0000000AauQ-3bFk;
	Wed, 02 Dec 2026 07:59:09 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfF6-0000000AasU-11yb
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 07:59:09 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pLb63193156
	for <ath12k@lists.infradead.org>; Wed, 2 Dec 2026 07:59:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QK080KtEmKx
	SzXdGodtXq/PtoJkFLe5yFqvdQfGdKX0=; b=FfoudEapTVzfwYWS2sx10IXJFgk
	5ObpUJuv8AsydT9Ds1cUdYZx7oxABDaD6tj2Rotzblq4dwxrZd8DaKVfYz/0ljqe
	4GcEpAueAIaFFidme3OziN/+x0yZeTBIyFL9ruS2lCPsoNlcTOk8PeH68ZSEmu9M
	48dEf174ZqgRNDH04+rSBA8tDEG8Iwe0BYR9LfiXenPSN/i51R9yzgblnALKFDhf
	PLSAARgCfu87zqcZhPj0m9M3MGgVkFdrNtxvht7f/wOm1jnCcfqtpTF17gtfp/KO
	7+5AG6lidSBngIhMGTUFa5D+aXUcmiq0NK/FmfdvwTPn+BQfNSgOWpmN4gg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m92f7a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 07:59:07 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd652c0385bso9667226a12.2
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 23:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198347; x=1796803147; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QK080KtEmKxSzXdGodtXq/PtoJkFLe5yFqvdQfGdKX0=;
        b=AUiB377MMqUoNnlQtWpoNq5e4ZAGF2wdURW0P9TdWZ1eCcwhE2pOqlojO5WgBPh5Mi
         4QcxKQAdVjLHKHkJyhyzvafRpWOTVBcsMXpSjfSepk6FSK58CDf+D1hs98whXG4fS/79
         RTx3CH2gFjvlmZRuhlFIhVXIcH750K4qtsLG8LtZ2ZYOAqCGvZhn8/5gQtZtjnncTu17
         3hALzT9MApPb9fUJmEFvhA0p17PVn7z5hYFxyDdLdjE6tevUuc2QvVXQYDsb63eyp1K6
         EXFazu+8woqp1lZRmMJDnvmD1hrSQPBQPz/j1+McXtkgY04/xWTvZ/RVHSD1lvD52dL7
         70fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198347; x=1796803147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QK080KtEmKxSzXdGodtXq/PtoJkFLe5yFqvdQfGdKX0=;
        b=Z23cUvzFTgQjO5MwAA3dOKlWqaf6vSMEqCGLT1RAbntEpz9rpwmktY0rhhj4DNHwXQ
         H3aF90zQrUr63pkuv3Y9DlwrfdE2JU4yGsKTRSHNYi4hR+6QlzcH78bCEMf7Rb9VK3Wj
         rDNqeLN76X4bv1dJm+S93c1OdypzQLhLhPMdDAMsRW9G10jDarWwt7/wfr+onwh7mFgs
         bprSLyKNA6gpsCRetircZyxmno0x9w2AcINTMN5JOrbcSPyCWPyWtSfsXplGXkC81MjR
         o3BvC7E4Ax8vt7I+5k12DjCrjbotsvTVPleoskq6ptM5cCof0hZm6GuBpQkKEnv+GmNQ
         YplA==
X-Gm-Message-State: APuU4Z9URNPOEugYN/MTYWydYfgYJVzJNOXp7frkgE6hi+Z2PBKfE5FQ
	ga8csUXcnmmGG1ks9rwi3a7j+H4UXG51wHWT92nCgoEPIJVCL5sugLcOABO262frLiOVBJQu5Dn
	VrK5uiULhlAR63Qmc+MWYLZr3yoSkqLnX/nQcNv83EjWTIfwBQf3PQLWmXW5QIGjA
X-Gm-Gg: AZFdTZd3ySwSR43AiT6laNBxJ+LREUoj3t6Oldu5ehpyQEqDolVawojw7/mgt8L7sUA
	o+/W7NBozY4FuVngXATlT1m7jlvCLeSnMv0cFcEetS1pkzVpk0yVDZklOGaaes86Qs1ggc7MnE7
	kVR+Vdt1tzVNi8EFc6Je49aq3JvES6pDXlmnu56rR4abGEnT759z5+dwM3JBsfApLugJ+x2b7Uc
	SzlZTlvxWvih1UYzE2tlk99wTlu6MnvVnzpHGhicU2rJbrpkzJ9XWJ5/e+Dps2ry9iwCaPRGKbD
	/YXAXDco6MBLiK6GL3uDQnwzHf51Yk5zWXKEp+S9Qr51mAqtrf40KuZ835bexgbEnJg8NMdt2R3
	yNuiMAIl41QU1Y51Vc+1rfDbOim+R+kgDd05YNURbmy+PV5WdyqwyydU05gsLxCT8s35oetAtOT
	lSD9nV5LLT98mSdc6ynwqkDXSYeGKqF14=
X-Received: by 2002:a05:6a21:170f:b0:3e2:b295:7678 with SMTP id adf61e73a8af0-4014c258979mr41418161637.50.1796198347048;
        Tue, 01 Dec 2026 23:59:07 -0800 (PST)
X-Received: by 2002:a05:6a21:170f:b0:3e2:b295:7678 with SMTP id adf61e73a8af0-4014c258979mr41418143637.50.1796198346571;
        Tue, 01 Dec 2026 23:59:06 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:06 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 3/7] wifi: ath12k: fix ath12k_mac_op_change_vif_links() for active-link updates
Date: Wed,  2 Dec 2026 15:58:50 +0800
Message-Id: <20261202075854.709417-4-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
References: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfXy2xJx8Tanms/
 LLvJJ3SSzI4oxs7peA7fyVGTLEg/gyBBHk4hjomk1uxbPj76I9MpnuXKB/hSg93/KmhdnGBXfc+
 UNgqDpEhcWZpgez0sjp/nhl0AAaBVgWl1dcydaH6SCLk+N9Hf60pK9UC6gMdP4jlVeKAz/FHX/r
 H/VZG+4Tj7xL4xQ8lCen2JpL8x6iJjIoI++EXOn3KI2/qIagG8Vm7XKaTWMnBs7/JYdTstoUmLE
 sDWWEvxLfA5cW4Gt3e/k+c3gREFiI05417kB4aj4CSckOPoIMFiQ4yffE+bYC1+9U/zEk2oSYNX
 Dz4Tdks9uHNqJjooLlF1vW3MlgGWc5izkHYg9aNr6+O4CtQOOfEks3IroiDMmcCWiU6UNf3Cv3u
 fsHQ6GWGutG7u5OWwr1oHzRnNvbRl+GdqVIVcomZD9D04T8gr3onqnTco0ukEXwb4RGXMbwLY+s
 x1wyKyd4w+Fn/erxOpQ==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fcfcb cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=iY5KbFySskYotYI1M6cA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX5wpnyUY1xImw
 n9phDxZlZOc6dt+lGbWcmvERYthnYFrqbO94soVS+coCADcKd6FZiayiiRJoCu6wtdIYW7IiAy9
 ObV3KTooo/GfUsfL2jQor6YTu/FpsZE=
X-Proofpoint-ORIG-GUID: zL_841WYNb6XNxJR9EFD6bm1Gb01bcqo
X-Proofpoint-GUID: zL_841WYNb6XNxJR9EFD6bm1Gb01bcqo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_235908_293523_8C009EFC 
X-CRM114-Status: GOOD (  21.65  )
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

Currently, ath12k_mac_op_change_vif_links() derives the links to add and
remove from the old_links/new_links arguments: it creates a link vif
(arvif) for each link in ~old_links & new_links and frees the arvif of
each link in old_links & ~new_links.

However, mac80211 invokes drv_change_vif_links() both when the valid
links change and when the active links change. In both cases
old_links/new_links are only the active links, and for an active-link
change vif->valid_links is not modified. A link that is deactivated is
therefore reported as removed, although it is still a valid link of the
MLD.

To fix this, derive the arvif lifetime from vif->valid_links, which
mac80211 updates before calling the driver and which an active-link
change leaves untouched. Create an arvif for each link in
valid_links & ~links_map and remove those in links_map & ~valid_links.
A link that is only deactivated keeps its arvif. For a station, a link
removed from valid_links keeps its arvif as well: ML reconfiguration
deactivates the link first, so the removal is not reported to the
driver, and the firmware does not support deleting the vdev of a single
link while the ML association is up. On disconnect (valid_links == 0)
every remaining arvif is removed.

A removed link has no bss_conf anymore, so skip links that are not in
vif->valid_links in the change_chanctx iterators.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: 315d80be304a ("wifi: ath12k: allocate new links in change_vif_links()")
Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 35 ++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 0411e8a4e309..d454031a231d 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4390,9 +4390,8 @@ ath12k_mac_op_change_vif_links(struct ieee80211_hw *hw,
 			       struct ieee80211_bss_conf *ol[IEEE80211_MLD_MAX_NUM_LINKS])
 {
 	struct ath12k_vif *ahvif = ath12k_vif_to_ahvif(vif);
-	unsigned long to_remove = old_links & ~new_links;
-	unsigned long to_add = ~old_links & new_links;
 	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
+	unsigned long to_remove, to_add;
 	struct ath12k_link_vif *arvif;
 	u8 link_id;
 
@@ -4402,14 +4401,20 @@ ath12k_mac_op_change_vif_links(struct ieee80211_hw *hw,
 			   "mac vif link changed for MLD %pM old_links 0x%x new_links 0x%x\n",
 			   vif->addr, old_links, new_links);
 
-	for_each_set_bit(link_id, &to_add, IEEE80211_MLD_MAX_NUM_LINKS) {
-		arvif = wiphy_dereference(hw->wiphy, ahvif->link[link_id]);
-		/* mac80211 wants to add link but driver already has the
-		 * link. This should not happen ideally.
-		 */
-		if (WARN_ON(arvif))
-			return -EINVAL;
+	/*
+	 * old_links/new_links only describe the active links, so link vifs
+	 * follow vif->valid_links. A link that leaves valid_links while it is
+	 * inactive (ML reconfiguration deactivates it first) is not reported
+	 * through this callback, and firmware can't delete the vdev/peer of a
+	 * single link of an ML association. So an associated STA MLD keeps
+	 * all link vifs until valid_links becomes 0.
+	 */
+	to_add = vif->valid_links & ~ahvif->links_map;
+	to_remove = ahvif->links_map & ~vif->valid_links;
+	if (vif->type == NL80211_IFTYPE_STATION && vif->valid_links)
+		to_remove = 0;
 
+	for_each_set_bit(link_id, &to_add, IEEE80211_MLD_MAX_NUM_LINKS) {
 		arvif = ath12k_mac_assign_link_vif(ah, vif, link_id);
 		if (WARN_ON(!arvif))
 			return -EINVAL;
@@ -11601,6 +11606,12 @@ ath12k_mac_change_chanctx_cnt_iter(void *data, u8 *mac,
 	lockdep_assert_wiphy(ahvif->ah->hw->wiphy);
 
 	links_map = ahvif->links_map;
+	/*
+	 * skip links removed by the AP but kept until disconnect
+	 */
+	if (ieee80211_vif_is_mld(vif))
+		links_map &= vif->valid_links;
+
 	for_each_set_bit(link_id, &links_map, IEEE80211_MLD_MAX_NUM_LINKS) {
 		arvif = wiphy_dereference(ahvif->ah->hw->wiphy, ahvif->link[link_id]);
 		if (WARN_ON(!arvif))
@@ -11636,6 +11647,12 @@ ath12k_mac_change_chanctx_fill_iter(void *data, u8 *mac,
 	lockdep_assert_wiphy(ahvif->ah->hw->wiphy);
 
 	links_map = ahvif->links_map;
+	/*
+	 * skip links removed by the AP but kept until disconnect
+	 */
+	if (ieee80211_vif_is_mld(vif))
+		links_map &= vif->valid_links;
+
 	for_each_set_bit(link_id, &links_map, IEEE80211_MLD_MAX_NUM_LINKS) {
 		arvif = wiphy_dereference(ahvif->ah->hw->wiphy, ahvif->link[link_id]);
 		if (WARN_ON(!arvif))
-- 
2.34.1


