Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630A4606A33B
	for <ath12k@archiver.kernel.org>; Fri, 25 Dec 2026 04:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SFeIo40L;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K7puRFhT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6b2WUks
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v2aql3IjG7qIvo+LWmtndR62Ozzc/dwkvAQlwDtOiyI=; b=SFeIo40LzXqN/L
	YBDFxbEzis6Q8o33pay8hfizE0cX4ekGdjlckTH8kPs90j2W3N1zKYVEbKMw5MME3nakT79X1712o
	M7MgPm40XlJKxc3cYemokzp9cjq+FFpRjtaJQmXZXaGTGamgJlCiLupdkJX250Hw81OvFmI0Qf+fp
	YiyA9aadY93+v8GFpq1eC21quggSf2s0Qa/3vbd2CYDgBnOrHkuA5qPeiii4dzoNMsq9AH1IyDSpu
	H8NbYQynD0UKrhnrFqFKfyURugA2hE/GA04HCwF9GwRJ+7T3cbhaZBmeUEW1YsR7V2msoTzVZpYrG
	Nq3uDJpssGwfpvlo1yYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgx3S-0000000Fyvx-0Qma;
	Fri, 25 Dec 2026 04:37:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgx3P-0000000FyuB-0Ihh
	for ath12k@lists.infradead.org;
	Fri, 25 Dec 2026 04:37:20 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP413Qu2099649
	for <ath12k@lists.infradead.org>; Fri, 25 Dec 2026 04:37:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=v2aql3IjG7q
	Ivo+LWmtndR62Ozzc/dwkvAQlwDtOiyI=; b=K7puRFhTlpandw6QKYCZ47iBH0w
	NxftVvD4J8AYyA9MHIM9llSqWo67SWdJzovblWrHhK+EM3y6bhFqujQhSQS5jyEM
	1a2GgpREuA1ZXJyrqiljxYKE377viB3B0QzV1hPmhRjFZzu4tS7Vj+JoDuODtIX4
	tZlIOtbmq3pCj5Ud3QE69uvETqBdgQKhuCN+aQDPl24MNQgXZM/7Yly8Kb0lqn5X
	PL4KX4RokMBecj+QL6JO4xUyPhn35EgoF45xTdEb6nBbl2dQUZ22LdF6yjYZeYq9
	Tnr9UofciF/OtjOY+PS7JMeuOZDr6ZoiCO6+wtrEOweul/qV1PTBMJSnDag==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfh4ps-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 25 Dec 2026 04:37:18 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb8eb1aac5so2231037a91.0
        for <ath12k@lists.infradead.org>; Thu, 24 Dec 2026 20:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173438; x=1798778238; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v2aql3IjG7qIvo+LWmtndR62Ozzc/dwkvAQlwDtOiyI=;
        b=Y6b2WUks3yd7yWzIA/OHXaqnSFe2O+ZT0Ep97ujjjrNjZ0jiHWjipAcZYRwjhNF75d
         KruXqy+m/jLrJH4Yu6mOlb+Zs3n8XKS8HNLuQO4ZbsBnNFbcjsaxrhQ0sT8gqJRBLPMr
         60Rqg2dDLinYJkUtZtCH2Ek2tkZPEsWwX7NncnPDFdzTuYwxVpzkJMWW+/B/0ShIaXg5
         MRKalFtBTfoSO04jfDJ/FSxDk2eEdyfqzY9mVDPHKXKbfzZKhBgxc8Tt+whLj0WYfI+O
         sH1DH479XKy8Rugazwwor3Ta+PoxIUQHxh4ep7K11hGr/r6R1DoRLXniBLf1BFhFi9I6
         t27w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173438; x=1798778238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v2aql3IjG7qIvo+LWmtndR62Ozzc/dwkvAQlwDtOiyI=;
        b=zz+w8KaTFReZ6bMTb4dveiZ5XuhvJecyXqLsy/LjrZKg4WVXoRmgay2qhdfJ6olzAI
         TG9VGPO+2j4fBeWZZmdZth6e7OvzJynOuWBdRyaFY38HPi75e7JkLOyttD9/w0If4RFa
         fS86IwsIpQlFWoFbHFMIr4ueHMkPEKxFU1om0tMZUhu6mDHMw6+itIFjDEbYxWPaNng0
         GiaQy+7n8uYf8lhn4/Cc2fH9YEAOi0ljm3rS/zOcDBChD/LTfegJMHMLRwmdi9i9+14e
         WDxc+z8G58licuFPtEH2JbAMn6GQMqChtIQYlWW/RJVjMFtkac994rSVr8c1llgFpNJy
         /TSA==
X-Gm-Message-State: AB4q+uERbZCqGhYQcdnnJopNZdS1dwIPHD/Upqg2/AMfYsfDCK+8unMD
	FM5xIsUT96YvYNucvsvlVVISv720SfMMAltrKezkP48cf5H06Xe5Jj8hDxdu9dLKbHrY745q9pU
	LltHRW4+xhTilu07I5kgJ5YcxzR29UhrpxYupip/mqSDRIub+/c9u02R8tfk1dleO
X-Gm-Gg: AZFdTZcgQnrBSMRhve42W2aMKYhO32+8r+lpQp05R7/Y1F6hS9eJ84qQkV4Hrt1PQbs
	UruU8iIwXbwNC9nQAqQFV12mCmiGBkXKcp4WU7W5W9mQuXLOj1kGD9hEv/wPbDuyIAHHEARNuI+
	hJ1K17WGyzeJhpKRUms4CjddsBo+lXWgO1oK/v0CceUFG4vk7EO/0jVDlhTsOWkMuWVayB7Zhsh
	D64acr1GEfh61uUKep/OeQr274c3XfuYExrWl+6fyMs7iiunpZ7UCIiQkstozHZjLk15qPUiEud
	NMqV9Qvju/4BeRz+TqimTyZjMgBV8i7LipiMEhLzwzoVs9MCaNixqSZj1cr8sBZxtymH3XHO549
	WZPp7kpibX7mREFogC6FT3quT+/I2Z5N+FgLrqnEy3jVB4LXSlRQibptt5DiiYQx6ZWM2YZjBee
	veb+NV4Nw79c46GfvfHSECQoju4t2x2TkVXRI1yKQp+Q==
X-Received: by 2002:a17:90b:5543:b0:3bb:8a5a:f7dd with SMTP id 98e67ed59e1d1-3bbbbbcb68fmr8757082a91.64.1798173437705;
        Thu, 24 Dec 2026 20:37:17 -0800 (PST)
X-Received: by 2002:a17:90b:5543:b0:3bb:8a5a:f7dd with SMTP id 98e67ed59e1d1-3bbbbbcb68fmr8757065a91.64.1798173437161;
        Thu, 24 Dec 2026 20:37:17 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:16 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 3/7] wifi: ath12k: fix ath12k_mac_op_change_vif_links() for active-link updates
Date: Fri, 25 Dec 2026 12:37:00 +0800
Message-Id: <20261225043704.3915154-4-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
References: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfXx4wgeu+qTmxp
 95wR39U3vYRnx0HfFA9pQjbYIgQ23E9sXCXAru4y1Belb5mPQlpOtRUymGP/F3EE/GmrIMBrVj+
 aJr67Uu99ksDbcDS+aiabwcKnpEv6rc=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2df2fe cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=iY5KbFySskYotYI1M6cA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: em46BRL4s9DghXPRZPML2Zp_1QLuxjzW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX3LOvYP+Z4/Uu
 2xbTx2CzohU/Cq6ojdYOmSjFVafjBTyVpj2mQ/j1ItvFFV5SWuCCQ7YpGjbQqfgn/v2lBLEH1ux
 VutD267zkh+pT35jJYFIXBRRdwWfRXMDb+QxZuZpb2VYfvhjeaxlsW47PRjwc61sxcaXMw2Cz1Y
 r3Jukklro0zZ8Cj+9efsE1PM99YXOJ9ff/eehuYdcMKWszRATJysThZ0TLHKSElffK9uJy1E2RJ
 5s3+FjI4omEZAUzZX0iYy95iC0CcFAnsQVZHebs5lVGMwB2KsFC7XwjINjn+qvkNZ1ZeH2m/s0H
 7OBdGtv/B/0fmmmGwpLsyb0zoWwazCRQ8s+9Wm9hidXmFPbajtTTKfPAd8qAapFnv5PKu+CDlOJ
 mGScqVfm/4QPLMZazRuqAuF7DsPYsgbRdQikhHrm+5NOtL30Y7s0ChIMw5KHXDZsTtNryjata5M
 Pe/teJ4I7BxNNU/iLPw==
X-Proofpoint-ORIG-GUID: em46BRL4s9DghXPRZPML2Zp_1QLuxjzW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_203719_116944_62465737 
X-CRM114-Status: GOOD (  20.17  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 3facff2b88c8..b018a2c8da36 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4498,9 +4498,8 @@ ath12k_mac_op_change_vif_links(struct ieee80211_hw *hw,
 			       struct ieee80211_bss_conf *ol[IEEE80211_MLD_MAX_NUM_LINKS])
 {
 	struct ath12k_vif *ahvif = ath12k_vif_to_ahvif(vif);
-	unsigned long to_remove = old_links & ~new_links;
-	unsigned long to_add = ~old_links & new_links;
 	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
+	unsigned long to_remove, to_add;
 	struct ath12k_link_vif *arvif;
 	u8 link_id;
 
@@ -4510,14 +4509,20 @@ ath12k_mac_op_change_vif_links(struct ieee80211_hw *hw,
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
@@ -11766,6 +11771,12 @@ ath12k_mac_change_chanctx_cnt_iter(void *data, u8 *mac,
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
@@ -11801,6 +11812,12 @@ ath12k_mac_change_chanctx_fill_iter(void *data, u8 *mac,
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


