Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3942606A6BF
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 18:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BVXG02S8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5WVbgGY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nvYL1mTnSJJqTTBWnrQ1SXiVP5PeQxjrO5XA8qJqSL4=; b=BVXG02S8t1BjRzQCyRwpyP2YpM
	X9iSwSjBWTW4qhLiAqYakN81gQaSaiAzqii8Hxz+1uOcxZoudswhC7vWtS7ha42ZSuUXjgy2ZTeut
	A0FventAPUlBbmq1Ix6QRNqFWGxz5I3fziw2CtBXLSiBZGwqijtaU2v2rUJMFc+7nG5fq3SjfnHaM
	PGz7V7LdelkJnhsmNVjDSJq/C8qvLRQeRJ/5tohy5UvTDgtGELXONUDzX/WXYjMPOXdhC7BJN64cd
	cCW1X1KvrHdp8oW4y6UhWpo/sEWj1/JxYc9uklxXoThxC2E2x0jDUbIgs9Q0rzdKVsNXKrgZOS+Oo
	hlSZQyvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiUz-0000000GEkj-1bkq;
	Thu, 10 Dec 2026 18:04:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiUx-0000000GEi2-40s1
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 18:04:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0C97061B71;
	Thu, 10 Dec 2026 18:04:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796925846;
	b=pDU6D8oGwM2VpX0Djq29LO3NfBWAbXKzbe/XarpTF0uh0faX/V3cWboXFhV3XXrxEoYu
	 HTHqHKHCrxKdHiY1gXUZb1x+hgwp6v1/BliEaSoplSYd8wJjBOQMu/Xl7BQIFAo7FAC4C
	 CBF3+WnuvPpoUny2Zfo83W71mQSaMuBdHqiXqJ10DEZ5QdKLC3qcvFgC9bJ9sBWQ6gi8p
	 eAsC1UI6PrhKJaK0gHskk1uplT+YBoy5ZfY9117V0XSfJbWwaeSIlZmLOAJMnqzJ8NjKd
	 3iftIA2LgGd/6jy37+ie0C7xxctfKBsLZoHQ3HqLTO338HYnqgGkgXlID0PR3PLlfrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nvYL1mTnSJJqTTBWnrQ1SXiVP5PeQxjrO5XA8qJqSL4=;
	b=ytnBx0ZYmHGdWsg7aFSCocPonLm0+1xG6nwVlaT5mU80P3HH8MuS5ZVYZxF4LzVwz5FG
	 XqANYC8Dx6dfbVJwnLlo0HpFeUq8yUdwKd4i1zyJnnMtpglEosXbvMXU9D64jx+uZK6dQ
	 9EXStMmB8ziJXYEBbPchP5atEpKo+dqABtGu4XwrCXuo28YPYaZ3VfqqgvYwUjbgZMY62
	 oBrGfc4mf7obakQ8v9Mw+aB9Qk2in7WTSpzufEcw4wGcY6XNZK1cIzf5OZC4/W7B8+z7x
	 tu4FwfOrEhL5AGrHqMoOFC+E8H5cCxvmSPMadpYniTto8Ho/PWGIhVpL6eE5c5ha7GA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0F9F1F00A06;
	Thu, 10 Dec 2026 18:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925846;
	bh=nvYL1mTnSJJqTTBWnrQ1SXiVP5PeQxjrO5XA8qJqSL4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T5WVbgGYzpRuzDwqliodhQbhZMoQ2bFHyU9O6NehkayZCIjBrKtQKAWSK7BofyNLE
	 kuBzRZhrwOwwcd9N0rm8a82TdzFrBC2HK67mz6K9wMYIdg36BTMEW62dLpp0rQWQBm
	 S9hxgZoo8mQz9zQnWEmHpOZw72QfWqGisGgzzL0XqATPgOlJBsaFrh0+dDignCCq0L
	 PlywLR2w/ohYaKsB7TUvWE2mUBTsM/RHi8cXwqaTYnysF3NC8BCBhY/uDtIwyWAaTF
	 RHgTTLy9XdYqEQAxHKpwmXGoiattbd+WrFuzZe+4jOHzL9swTGXn7u4w+bOcRfwDat
	 55rieV1bmQ5ng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C15B52235;
	Thu, 10 Dec 2026 18:04:05 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 12:04:05 -0600
Subject: [PATCH ath-next 1/4] wifi: ath12k: send no WMI command before the
 firmware is ready
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-ath12k-recovery-ce-rings-v1-1-013c29fd2719@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796925844; l=4807;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=XhUWuEIEUI7o5WWGS1v0CgxhZiOkYhH4YfKET7LDxHY=;
 b=Od+mC9lQ8qk03wbBfUMgihAs7qsySdOdmk43QzyKxcB7+ZQltzIs5hyBk4QDC4u0MXnBosSWV
 EpZDotKvi5tDvC+RM6+FB/yNmayIrA8WcFLWMlWPRBw9+BtpqInH6Hb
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

When the firmware crashes, the driver loads it again and sets it up
in ath12k_core_reconfigure_on_crash(). mac80211 learns of the restart
only after that, when ath12k_core_restart() calls
ieee80211_restart_hw(). Until then it keeps calling into the driver,
and nothing holds back the WMI commands of those calls. On an AP
hostapd is enough to send some: with bss_load_update_period set it
reads the channel survey and updates the beacon of each BSS every few
seconds.

Two failures were seen on QCN9274. In the first the command is sent
while the HAL memory is freed and allocated again, through the CE
ring of the WMI pipe, which still points into the freed block:

 Unable to handle kernel paging request at virtual address ffffffc08271510c
 pc : ath12k_hal_srng_access_begin+0x8/0x30 [ath12k]
 lr : ath12k_ce_send+0x10c/0x300 [ath12k]
 Call trace:
  ath12k_hal_srng_access_begin+0x8/0x30 [ath12k] (P)
  ath12k_htc_send+0x178/0x420 [ath12k]
  ath12k_wmi_cmd_send+0x2c/0x184 [ath12k]
  ath12k_wmi_pdev_bss_chan_info_request+0x6c/0x100 [ath12k]
  ath12k_mac_op_get_survey+0x200/0x264 [ath12k]
  ieee80211_dump_survey+0x38/0x5c [mac80211]
  nl80211_dump_survey+0xf0/0x184 [cfg80211]
 Kernel panic - not syncing: Oops: Fatal exception in interrupt

In the second the rings are valid again, and a beacon update comes
while ath12k_core_start() brings the new firmware up. A command that
finds an HTC credit on the WMI endpoint is sent at once, whether the
firmware has reported ready or not. HTC debug shows it on two cards
of one AP: one command on the first and two on the second took the
credits the endpoint had left and went out 18 and 17 ms before the
"Target ready!" of the HTC handshake, ahead of WMI_INIT_CMDID. The
next command waited for a credit and failed after three seconds with
-ESHUTDOWN, so the firmware had crashed again by then. Its ready
event never came:

 failed to receive wmi unified ready event: -110
 failed to start core: -110
 failed to reconfigure driver on crash recovery

Until its ready event the firmware gets one WMI command,
WMI_INIT_CMDID, from ath12k_core_start() itself. Keep that state in a
new device flag, ATH12K_FLAG_WMI_READY: set it when the ready event
arrives and clear it in ath12k_wmi_detach(), which
ath12k_core_reconfigure_on_crash() calls before it frees the HAL
memory. While the flag is clear, ath12k_wmi_cmd_send() fails every
other command with -ESHUTDOWN, the error it already returns for a
command that fails while ATH12K_FLAG_CRASH_FLUSH is set. mac80211
configures the interfaces again once the hardware has been restarted.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath12k/core.h |  1 +
 drivers/net/wireless/ath/ath12k/wmi.c  | 11 +++++++++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..94cfcf1868ea9 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -288,6 +288,7 @@ enum ath12k_dev_flags {
 	ATH12K_FLAG_FTM_SEGMENTED,
 	ATH12K_FLAG_FIXED_MEM_REGION,
 	ATH12K_FLAG_MULTI_MSI_VECTORS,
+	ATH12K_FLAG_WMI_READY,
 };
 
 struct ath12k_tx_conf {
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 561b76b5b6cc8..d1dd491eeba12 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -436,6 +436,14 @@ int ath12k_wmi_cmd_send(struct ath12k_wmi_pdev *wmi, struct sk_buff *skb,
 
 	might_sleep();
 
+	/* Before its ready event the firmware takes the init command only.
+	 * That holds again while the driver sets the firmware up after a
+	 * firmware crash, when mac80211 does not know of the restart yet.
+	 */
+	if (cmd_id != WMI_INIT_CMDID &&
+	    !test_bit(ATH12K_FLAG_WMI_READY, &wmi_ab->ab->dev_flags))
+		return -ESHUTDOWN;
+
 	wait_event_timeout(wmi_ab->tx_credits_wq, ({
 		ret = ath12k_wmi_cmd_send_nowait(wmi, skb, cmd_id);
 
@@ -7398,6 +7406,7 @@ static int ath12k_ready_event(struct ath12k_base *ab, struct sk_buff *skb)
 		return ret;
 	}
 
+	set_bit(ATH12K_FLAG_WMI_READY, &ab->dev_flags);
 	complete(&ab->wmi_ab.unified_ready);
 	return 0;
 }
@@ -11231,6 +11240,8 @@ void ath12k_wmi_detach(struct ath12k_base *ab)
 {
 	int i;
 
+	clear_bit(ATH12K_FLAG_WMI_READY, &ab->dev_flags);
+
 	/* TODO: Deinit wmi resource specific to SOC as required */
 
 	for (i = 0; i < ab->htc.wmi_ep_count; i++)

-- 
2.43.0



