Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF635606A6B0
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 18:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N2gNdwWZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJ82KVfx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+DgvWxuaaaVzW0eaEAnL6m/2nyns6P1i9G6nEHy3eAc=; b=N2gNdwWZUqOyEluxFBiiuhPKbp
	/mTiXqmrlkYnxvSvmzgQmMxatUXmMPEcOkzoUaPghGSn2QSVmjvgqLnhJAAPjTHyEEqn04trdWvl4
	u/sW7K01wNRF+MDq8+VVFiy1OfTc+cZYgbKWKbQkq+i2/7Hfmdmq3NCx/4Kmb5/3qo9vwAKQ4ayrm
	+qSCGUQwqyuhJAWjr6YrT3g9QyhxQrDd5muwqjGosCjyIWVnLErHDgrEOj/u8/cnkxKbPxzS6V0B9
	nUJPuUPDzudbnTE0PKGQ60IG3JlKvgelTh5uAEotey3w5nvWbMFlMyY6s7IYDqLCjhFZhxHdRoirK
	Z1HP3qSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiUy-0000000GEjJ-2mj4;
	Thu, 10 Dec 2026 18:04:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiUx-0000000GEht-0hX5
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 18:04:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E88E745D3F;
	Thu, 10 Dec 2026 18:04:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796925846;
	b=ZkBTes2j0TW7pviEGn41U/WSehHBjaeQaUH8k8LuBeUE8tGCYJFQaT0sKZiTmWwXWdyt
	 2VpZC9r9Leg903tWLsmOx6HbnvPnEstCIrbdzTYrM0K4kyE7zPYslJTeM3C9WRbGaId01
	 ZyC7HaW1Cvrc23ZmpYjP0hA3o68qvOuWQT12yIPz8URuJsMl9/vsPLJtge8042ZXpDIX3
	 CQZWtwkJuGN+oN19RDtQwJ4xCHJOHuROLX8MPNcp6hmVmdKK6g84mbMrBz0HhbhNFCmGi
	 24PD8WGRzAMl5KOJgjcj7C4F4kMbefKdu+gCn4K7SZ5MgSjxrAC0W41KOApGytK+X0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+DgvWxuaaaVzW0eaEAnL6m/2nyns6P1i9G6nEHy3eAc=;
	b=eN3hR17+MLndIPwwaWPHXuiMbORLXAbPD+GF1ZerGTTLe7sPbRvFvmQiBana6Xiw/Zx2
	 pHMPJ7pM0d1ixDOwfEuZNcWXJ/crWQMK9s9JmM5V+g0ITeKSuHqBiqd47XBZ+Vfng5DZP
	 d7rXVSRJW00t9sW7TVyTL8HAcciOhRRDOahE7NRSr+cscZZkk71i2dKvWoOWFCRVnfa+K
	 qY/geHcx10zHll8ICYSQPTLRoHa00VUXbMymFoVuyBK0zs2Du0l+ohtK7GuIM+5dFSIYG
	 3WnkbnkTRTjyzlmJYchVTS3UvaVMZn+u051+khVfcpJToFJ9QINRXP3v9oJJL04iwYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 019971F00A10;
	Thu, 10 Dec 2026 18:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925846;
	bh=+DgvWxuaaaVzW0eaEAnL6m/2nyns6P1i9G6nEHy3eAc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QJ82KVfxwyKYzz1DxfE2kbu868GdTd59rQNgyYCxsJeb5VQbwL6FZvR0zy1sTMzXl
	 HIJ3fa1GD6VIkO3DHg0vb7QL2UMY1dq+Rtx0kDnCpI8rmeo3Xr8YuivyQGKKzG/g5Y
	 fNHpt3zzylssJV9XObxmGgtkf1nXP3BkBy+DKdxWgx9Y7Q2rIHxtL2nSroUDBQ8uiq
	 9eGD1PnKOYzPrIJowEIRqflmsUuBVvhcGzgtKvj+3JC0N8r5ORqHqVM12SpatqlLce
	 EcQHq6xQ2P4NkTVAOZgSq7H6X3p8HuzpJ3u3qxAhu1XzGUkM9fLaOJswZovdUOOxtq
	 bzuG25mW7avYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 827FE5223D;
	Thu, 10 Dec 2026 18:04:05 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 12:04:07 -0600
Subject: [PATCH ath-next 3/4] wifi: ath12k: do not request a channel survey
 while the hardware restarts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-ath12k-recovery-ce-rings-v1-3-013c29fd2719@gmail.com>
References: <20261210-b4-ath12k-recovery-ce-rings-v1-0-013c29fd2719@gmail.com>
In-Reply-To: <20261210-b4-ath12k-recovery-ce-rings-v1-0-013c29fd2719@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 Jose Ignacio Tornos Martinez <jtornosm@redhat.com>, 
 Runyu Xiao <runyu.xiao@seu.edu.cn>, 
 P Praneesh <praneesh.p@oss.qualcomm.com>, 
 Sriram R <sriram.ramachandran@oss.qualcomm.com>, 
 Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>, 
 Kalle Valo <kvalo@kernel.org>, linux-wireless@vger.kernel.org, 
 ath12k@lists.infradead.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796925844; l=2493;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=op7uy2uVHbHW3uuTa3eo9FKcDf0o1/mf9DOy60AsbU0=;
 b=CD6iiUvdDfWM1+0Q/y/jdX4RWSpnDQeh6bQPlUq9yrbch8DNsmSDtuCABVv119iXY+7IloaB3
 E8PmnZo5x+BAfroRWoLses/tiPOd+nmlmuIEFak8V3Ujimfq6BQyKwx
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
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
Reply-To: christophergriffin05@gmail.com
Sender: "ath12k" <ath12k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

ath12k_mac_op_get_survey() sends WMI_PDEV_BSS_CHAN_INFO_REQUEST_CMDID
and waits up to three seconds for the answer. hostapd reads the
survey every few seconds when it reports the channel load
(bss_load_update_period), so on an AP a request falls into the
recovery from a firmware crash sooner or later.

While the firmware is not ready, the request is refused since the
first patch of this series. One window is left. When
ath12k_core_reconfigure_on_crash() is done, the firmware takes
commands again and the driver calls ieee80211_restart_hw(). Until
mac80211 has started the hardware again the pdev is not active, and
the answer to a request sent then is dropped:

 invalid pdev id 1 in bss_chan_info event
 bss channel survey timed out

The request waits its three seconds with the wiphy lock held, and the
restart needs that lock: "pdev 1 successfully recovered" came 0.2 s
after the timeout in each recovery tested with a check of
ATH12K_FLAG_RECOVERY in this place. That flag is cleared before
ieee80211_restart_hw() is called.

Skip the request unless the hardware state is ATH12K_HW_STATE_ON, as
ath12k_mac_get_fw_stats() does. The state leaves ON in
ath12k_core_post_reconfigure_recovery(), before the firmware is loaded
again, and returns to it in ath12k_mac_op_reconfig_complete(), so the
check covers the whole recovery. It is written with the wiphy lock
held, which this function holds too. While the request is skipped the
survey reports the values of the last answer.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index fc0e30c5162aa..b251c3bdf55b5 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13868,6 +13868,12 @@ ath12k_mac_update_bss_chan_survey(struct ath12k *ar,
 		return;
 	}
 
+	/* The firmware cannot answer while the hardware is restarted after a
+	 * firmware crash. Keep the last survey data until it is on again.
+	 */
+	if (ath12k_ar_to_ah(ar)->state != ATH12K_HW_STATE_ON)
+		return;
+
 	reinit_completion(&ar->bss_survey_done);
 
 	ret = ath12k_wmi_pdev_bss_chan_info_request(ar, type);

-- 
2.43.0



