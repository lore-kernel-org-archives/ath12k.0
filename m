Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D231606A31F
	for <ath12k@archiver.kernel.org>; Wed, 30 Dec 2026 08:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hzIwZOOU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L9HcdfHJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RZT2O/f9ecbzy5mVt/6CLNUpU+6ZrktCxnusG9z4cdA=; b=hzIwZOOUm1BDw4rSnRqbDrmL76
	AQ9CPZYdgtjUwzvRKIBCz8ho2xUgl8sZ7WqvCx6wpge6kr0t2/TbMm4qO09zCCU03LuR0yctThbOR
	Numzco3qxcwrOUuB8gJIeG3nIX6rd36pNWmuAV8Bdm8ISZ45MI9eRZGx9awv6qN4bhz+LHD0d7c9y
	wCKWlU5Tzf4xyGUy/84gd5SI98uyzbmO/gfjvitVhxqyKq7CgKTsf21BWWsFTSv+70hVGJTHmjnVi
	cNuACNNjMcG4Uw0xLOD1HkKsRTR04ZlE98J52NzaQK7kmToPxhUy/sf0NuUqeH98eUjojbZQwr/bo
	TH/jUgEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipHq-00000005G7w-0FwS;
	Wed, 30 Dec 2026 08:43:58 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipHo-00000005G7o-2MEv
	for ath12k@lists.infradead.org;
	Wed, 30 Dec 2026 08:43:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4EBF940A5B;
	Wed, 30 Dec 2026 08:43:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798620236;
	b=2y0TDV6iG1i/fQV8oySvkNUETRXAbxzvHwcbf4KV6QS1KoE2DYqEGujfoN0PsaUgGUfo
	 BqV2qupGNtUwMOBZmDXuQA4FaWQzVdPq/xwHqZa7WAYX8nMXl7bBFFfYqjvLfjGd/5Uf3
	 5CHVBswNtXThaCiWTIbYEFTnsahmVcIwZ5YNKuh/huTqHE8V0jKilJacq6E3J5KIZQwTJ
	 2DMPGYtJWxnUlQCHlQxONQwqe75c3s966jzCBGCBL5p7cKa5cHmxGK/VUAlKT3ur2jo47
	 9kz2sfq1hWiLmm67o9RF4ugVr1Y56zgoOk3PTUDM/dAjX8ED3t4JVo4zBRXDdWG1rHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798620236;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RZT2O/f9ecbzy5mVt/6CLNUpU+6ZrktCxnusG9z4cdA=;
	b=vzLTyG4TuDgWPX21TrdTGphH38OdYLyq1VDnbjsXRERNSFb5Sfocm2pEi2PmshAbuBBJ
	 J3VAX3SSdug2czRmgT8SqYbRt2y1xdQL1BSmEDezS0y65dhawNnhPS/gJUq5xEpSn1jrW
	 CLFemmQhiZ9H/p4Zq7IDcN3807V42Cg/VHUUHwdVJc0guPlNll9BohdEOQ/x+zEArD5mG
	 Vsw6FmPL2klHBhgh5v6Vathp36xGyMR7inoctQTMklT2cnJWXbq0MtWVUVHuk11CCH7fW
	 klr1QQTpwnNwvDXd4r1zO9VyzNnIQOuUfrqGDXePYkuJsfpvz/cmbWrIAtpZA98vIZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B9AC21F000D9;
	Wed, 30 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620236;
	bh=RZT2O/f9ecbzy5mVt/6CLNUpU+6ZrktCxnusG9z4cdA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=L9HcdfHJPTYgTTEM2naCGkStUeojkPJVe7CugbBim6uzQ0KpumcDswNY1GVZh0Qzw
	 fpKk9HefnnoeFCzRPPf+zeg2Oi5BbKzF7T4ax8uPVPA465KjyUunv77tdYqB64ATjk
	 nDHG03qhTbEjDBC4xvNWyxJHOk/Hn/KQKUzr/z/7tFaeVdQ3PDPQsb9oli/CsPiO1x
	 eWtUr9TCCGR0QwuPqHoQycN9fPa/tFZxCxTwSQzmMOkNOkic+LTnB+vYfiK8cNk2K3
	 Gw3yK7KVgyZX4E+mbFJ3dDBO4EIrDpe6Z0E4qWiNuPk9fWzxwfL5eK13bk3b/RsXPi
	 cIFxXJjITRjVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1990758A54;
	Wed, 30 Dec 2026 08:43:55 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 15:43:55 +0700
Subject: [PATCH ath-current] wifi: ath12k: Add P2P NoA attribute to probe
 responses, not data frames
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-kbug-l1972-v1-1-61d9dc39210f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAErENGsC/yWMQQqDMBAAvyJ77oJJsUG/UnpY46rbllg2SSmIf
 2/U4zDMrBBZhSN01QrKX4myhALmUoGfKUyMMhQGW9ubsdcaX32e8G1aZ3FoPDVMxK1zUIKP8ii
 /Y3YHSjP6rMohweOUMfdP9mnfwbb9AQ6Ejb57AAAA
X-Change-ID: 20261230-kbug-l1972-d5ca5eaae977
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Kang Yang <quic_kangyang@quicinc.com>, Kalle Valo <kvalo@kernel.org>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620234; l=2862;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=gxknxtCbgP234DCNIEpA7Z65KuBJSUtM23KtHtnabXg=;
 b=HLVHMghuakdKNNg0I2gMfkI+a0Pj5CIVCLgmt9zR6GKuoZ3GZjHAFUWFc2hOvoHdWtntJa+KV
 ZtN4cQsLfqfBCsoBKWPypnCSbibOJEe0XrWQaIjFZsUH0oEA/CIx5cL
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: ath12k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath12k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath12k/>
List-Post: <mailto:ath12k@lists.infradead.org>
List-Help: <mailto:ath12k-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/ath12k>,
 <mailto:ath12k-request@lists.infradead.org?subject=subscribe>
Reply-To: anhnh.4work@gmail.com
Sender: "ath12k" <ath12k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

ath12k_wifi7_mac_op_tx() returns after queueing a management frame, so
the probe responses of a P2P GO never get the NoA attribute. With an
active NoA schedule, the attribute is instead appended to Ethernet
frames whose destination address starts with 0x50-0x53, as is_prb_rsp is
read from the MAC address.

Add the attribute in the management branch, before the frame is queued.

Found by a static analysis tool.

Fixes: 9411eecb60cb ("wifi: ath12k: implement handling of P2P NoA event")
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
Tested in QEMU with simulated firmware, not ath12k hardware or firmware.
Please confirm firmware does not already add NoA to probe responses from
the host. As before, noa_data is not cleared on a GO restart on the same
interface, so without a new NoA event they could carry the old schedule.

This patch was drafted with AI assistance (Claude, claude-opus-5-6).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/wireless/ath/ath12k/wifi7/hw.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/wireless/ath/ath12k/wifi7/hw.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index b1c17cc197df..00eac70454ea 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -986,7 +986,6 @@ static void ath12k_wifi7_mac_op_tx(struct ieee80211_hw *hw,
 	 * set this in the common mac op tx function.
 	 */
 	skb_cb->ar = ar;
-	is_prb_rsp = ieee80211_is_probe_resp(hdr->frame_control);
 
 	if (info_flags & IEEE80211_TX_CTL_HW_80211_ENCAP) {
 		eth = (struct ethhdr *)skb->data;
@@ -997,6 +996,12 @@ static void ath12k_wifi7_mac_op_tx(struct ieee80211_hw *hw,
 		if (sta && sta->mlo)
 			skb_cb->flags |= ATH12K_SKB_MLO_STA;
 
+		is_prb_rsp = ieee80211_is_probe_resp(hdr->frame_control);
+
+		/* This is case only for P2P_GO */
+		if (vif->type == NL80211_IFTYPE_AP && vif->p2p)
+			ath12k_mac_add_p2p_noa_ie(ar, vif, skb, is_prb_rsp);
+
 		ret = ath12k_mac_mgmt_tx(ar, skb, is_prb_rsp);
 		if (ret) {
 			ath12k_warn(ar->ab, "failed to queue management frame %d\n",
@@ -1015,10 +1020,6 @@ static void ath12k_wifi7_mac_op_tx(struct ieee80211_hw *hw,
 			arsta = rcu_dereference(ahsta->link[link_id]);
 	}
 
-	/* This is case only for P2P_GO */
-	if (vif->type == NL80211_IFTYPE_AP && vif->p2p)
-		ath12k_mac_add_p2p_noa_ie(ar, vif, skb, is_prb_rsp);
-
 	dp_pdev = ath12k_dp_to_pdev_dp(ar->ab->dp, ar->pdev_idx);
 	if (!dp_pdev) {
 		ieee80211_free_txskb(hw, skb);

---
base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
change-id: 20261230-kbug-l1972-d5ca5eaae977

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>



