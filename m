Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA249606A6BA
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 18:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JGR0sj8w;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KG8SjlUI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=67Ln9c8HBmco/R1fWs72WG8egg+DzG6dYLlC4xo7OJs=; b=JGR0sj8wKW/6kGgnovSJYQudEC
	7mlmB6uVKbWLzrpU0ZK+I4AxUVBJWeMKZkwoda1tV7A6rwapwsi+ctNn/LGEjcHqp2VkqYIR2h75E
	gKIrPwSpAQW8ufK9MTo1ETOrFxNjtHHw3GFAdyj+iB4Ml8zOfO1FxYrjWaFV/rY6aVm+2ySmlet5Y
	hsBMucrBUhcnw195Syc3Xn4z8+gaYpramAXbEDkcL6lvccEsoo9HBDiwi996eXkxNjU1iISDqFedt
	fd+wYvu2PFjeMLD9IZf8YAuYGP5XTMKXsi2dKOTFbeo2Bg5BY4k9UIQuSQNkwv24QGunKe5Iic7mX
	upW1cBPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiUz-0000000GEk4-0TZA;
	Thu, 10 Dec 2026 18:04:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiUx-0000000GEhu-1agc
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 18:04:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C1540600F4;
	Thu, 10 Dec 2026 18:04:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796925846;
	b=c60s9deNVHGc4anPzHsVz9VPRuxzYDNK/HNwiGijwDYdnFiMKSUbEPWNzFiv8OK9Tw4O
	 IF5jpl9uDe14945mSrTpVWPDuRdZe2bp/S5LmzmwOz3gVfYvnXX6vggPMk2OeiRJu3mlV
	 A2Wiv7Uxgda/vlsT154NhBULAxnc2QNVyUykT/bqiQzBukmxDPmnWHaix8Tia8OHJjtJg
	 VKShF8Zt1PcKUSsXYKqaFW8gsyjUgbwlpFkiIWuXxSV8Ga3MZBlH+7mpyL5YWI5MElEWa
	 h4/OZgJfy2IJjL9KBieFeG/XVMpJVor5wcCn907dsvl3bfpMflTDrvBxc22Wr6x4MIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925846;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=67Ln9c8HBmco/R1fWs72WG8egg+DzG6dYLlC4xo7OJs=;
	b=DipDK1d8g7DEl9O2I9RH9VNNSHX/zEz8A89+rM4qbcNXBRpUkqqHs0Os4tQaANEVhOQK
	 OQEMQqOhy7autplHdPeA7uoelSbdT2Dm0IkZfvdkDXqT6q/sHPupRQsA07VyAlBQ3Rbas
	 mcTNgLIHgQzMPkEtx3HEiJ9Ovk6Sz7f8pNFVTaV1iyB31GcrB6g7uqr1ZOzVr2IMEMKXS
	 QHiZQbc4XLTvhD5+e4SIfHBLoa+xhUR3Dt4cfmFOMrXdTZLj6xP2x0sHRajz1mayX3prW
	 YANnOZ2ffgboqjswofiV4prA57jbuE7KFG0yVcKBjH+QaiDESN31aV8oqi/djYK3T0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6AF931F00936;
	Thu, 10 Dec 2026 18:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925846;
	bh=67Ln9c8HBmco/R1fWs72WG8egg+DzG6dYLlC4xo7OJs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KG8SjlUIBSirA/9O48KP5MZ6JvtSYDLhRGdiNDSc74+17SJ1sYWxutBYSUT7EtNq2
	 WIHuPgnAIH0ggGvkHsmD8jAM2Nl7xHgsSuWDfnZi6lUdACFlo0WVTD4kbKbfoKaZak
	 5uVq1/AjcfKK6J0SEDL/JhzTksLSDE/i+iKpNWhSLcnwCNOaaAkPJaW+I7ujTod+pE
	 oMOdAmKluOHQQbByVrx/12AFE1cIyjPEkI/yVz0kZXHghhl4saibDL642+RJvLshwM
	 UyiUpa+Onv/87Xss7cIvoGyIGhrJkcWYNTxpUsGOVtflD6oJXNb8/1Ips8a/gx+oGC
	 RK7goRjDFxFwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F058952232;
	Thu, 10 Dec 2026 18:04:04 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Subject: [PATCH ath-next 0/4] wifi: ath12k: stop commands from mac80211
 during firmware recovery
Date: Thu, 10 Dec 2026 12:04:04 -0600
Message-Id: <20261210-b4-ath12k-recovery-ce-rings-v1-0-013c29fd2719@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJTpGmsC/yXMUQrCMBCE4auUfXahCUWrVxEfkji2q5DKbiyV0
 rsb9fFnmG8lgwqMTs1KillMplzD7RpKY8gDWK61ybd+73zbc+w4lNH5ByvSNEPfnMAqeTB24XA
 MXexdjKAqPBU3WX76meqLM5ZCl/9ir3hHKl+ctu0DJkeRtokAAAA=
X-Change-ID: 20261208-b4-ath12k-recovery-ce-rings-1a79a4b81bbe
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796925844; l=8881;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=PGF/2cpL4MukLEHOyZuw/kUI0Jz4M3bdKOHLtzImd3E=;
 b=pAkfyhR54goxSh7mrDGOT3ul3nRqj5oCySzqzTVnLbIZDZrgrW2l06LwcQuJLAPlmTzZjkL3G
 tNQrVL2j2YSD3fbNKQZ6fQYufLE9VP5aWDbtVsNNrnkxPu5w1dztCkZ
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A firmware crash on an ath12k AP radio can take the whole AP down
while the driver recovers. mac80211 learns of the restart only when
the driver calls ieee80211_restart_hw(), and what it asks of the
driver until then is sent. The command goes through a CE ring pointer
into HAL memory that the recovery has freed, and the kernel panics, or
it reaches the new firmware before the WMI ready event, the firmware
crashes again and the recovery fails. hostapd's periodic survey read
and beacon update are enough for both.

e9e094a9734e ("wifi: ath12k: Prevent sending WMI commands to firmware
during firmware crash") set ATH12K_FLAG_CRASH_FLUSH at the crash
notification, for the same call chain. This series is about the other
end of the recovery.

Patch 1 refuses every WMI command but WMI_INIT_CMDID from
ath12k_wmi_detach() until the WMI ready event. Patch 2 keeps
ATH12K_FLAG_CRASH_FLUSH set until the CE rings have their new
pointers, for the senders that do not go through WMI. Patch 3 keeps
the survey request out of the rest of the restart, where it holds the
recovery up for three seconds per radio. Patch 4 is about a recovery
that fails all the same: a reset worker that had waited for it went on
with a device that was already shut down, and the kernel panicked.

Found on two APs with QCN9274 hw2.0 cards, running OpenWrt with Linux
6.18 and ath12k from backports 7.2, where the same four changes run:
an IPQ5332 board with a 2.4 GHz card and a dual-MAC 5 + 6 GHz card,
and an Arista C-460 (IPQ9574, three single-MAC cards). On ath-next the
series applies with line offsets and is compile-tested only (x86_64,
W=1).

Whether a recovery fails the second way is a matter of HTC credits.
The WMI endpoint of a single-MAC card has two. A command from mac80211
that finds none waits in ath12k_wmi_cmd_send(). In a recovery logged
with HTC debug it left 0.9 ms after the firmware's answer to
WMI_INIT_CMDID had come in, two more commands behind it, all before
ieee80211_restart_hw(), and the recovery went on. A command that finds
a credit is sent at once. On the C-460, with patches 2 to 4 and a loop
of beacon updates started one second after the assert, the endpoint
had one credit left on one card and two on another: one and two
commands went out 18 and 17 ms before the "Target ready!" of the HTC
handshake, the firmware crashed again and both recoveries failed. With
the loop running before the assert no credit is left, and twelve
recoveries of twelve passed on the same driver.

Tests, each a forced crash ("echo assert > simulate_fw_crash") with an
AP up on the card:

- Unchanged driver, IPQ5332 board, no load other than hostapd's own
  survey read every 6 s: the panic of patch 1, 3.7 s after the assert.
- Patch 2 alone, IPQ5332 board, with unpaced loops of "iw dev <ap>
  survey dump" and "iw dev <ap> info" and a scan every second: no
  fault in ath12k_ce_send(). A survey request sent about 2 s after the
  firmware was ready again timed out, "failed to receive wmi unified
  ready event: -110" and "failed to reconfigure driver on crash
  recovery" followed, and the next reset ended in the NULL dereference
  of patch 4.
- Patch 2 and an earlier form of patch 3 (a test of
  ATH12K_FLAG_RECOVERY), both boards, the same loops: eight recoveries
  passed.
- Patches 2 and 3, C-460, the same loops: the first recovery failed as
  described in patch 1, with hostapd's beacon update as the sender,
  and the next reset ended in the NULL dereference of patch 4.
- Patches 2 and 3, IPQ5332 board, with an unpaced loop of beacon
  updates on each BSS of the card: one of two recoveries failed. The
  next reset ended in the fault of patch 1, 0.15 s after the firmware
  had reported its version: the FW_READY handler had cleared
  ATH12K_FLAG_CRASH_FLUSH. That clear goes away in patch 2 since.
- Patches 2 to 4 (patch 2 still with the FW_READY handler's clear),
  C-460, the loop of beacon updates running before the assert: twelve
  recoveries of twelve passed. The loop started one second after the
  assert, so that a credit is left: two of two failed, on two cards.
  The cards stayed down, with no second power-up (52 s of log after
  the second failure) and no fault in 740 s and 194 s. Without patch 4
  the power-up had come 15.6 s and the NULL dereference 17.8 s after
  the failed recovery.
- Patches 1 to 3 (patch 2 still with the FW_READY handler's clear),
  IPQ5332 board, all the loops running before the assert, or the loop
  of beacon updates started one second after it. 2.4 GHz card: seven
  recoveries of seven passed. Dual-MAC card: eight of nine; the ninth
  did not fail, it never finished (the scan timeout, below).
- All four patches, C-460, three cards. Per card the loop of beacon
  updates started one second after the assert, twice, and the survey,
  info, scan and beacon loops running before the assert, once: nine
  recoveries of nine passed. With HTC debug on, WMI_INIT_CMDID was the
  only command that took a credit between "Target ready!" and the
  firmware's ready event, on each card.
- All four patches, IPQ5332 board, with the scan timeout patch [2] on
  top. Per card the survey, info, scan and beacon loops running before
  the assert, three times, and the loop of beacon updates started one
  second after the assert, four times: fourteen recoveries of fourteen
  passed. With HTC debug on, WMI_INIT_CMDID was again the only command
  that took a credit between "Target ready!" and the firmware's ready
  event, on both cards.

Not touched here:

- Between the WMI ready event and ieee80211_restart_hw() a beacon
  update still reaches the firmware, for a vdev it does not have yet.
  In the recovery logged with HTC debug these were
  WMI_PDEV_SET_PARAM_CMDID, WMI_BCN_TMPL_CMDID and
  WMI_VDEV_SET_PARAM_CMDID, and the firmware took them. With all four
  patches it was the same on the IPQ5332 board: three commands of a
  beacon update went out in that window on the 2.4 GHz card and two on
  the dual-MAC card, and both recoveries went on.
- A radio whose recovery has failed. When hostapd deleted the AP
  interfaces of such a card on the C-460, ath12k_mac_vdev_delete()
  ended in a NULL dereference in ath12k_dp_tx_put_bank_profile(): the
  failed recovery had freed dp->bank_profiles. Unloading the driver
  with such a card ended in ath12k_ce_cleanup_pipes(), on the ring
  pointer of patch 1: the failed recovery had freed the HAL memory as
  well. Both need patches of their own.
- A scan in flight at the crash. On the IPQ5332 board one recovery
  never finished: the crash notification came 19 s after the assert,
  the scan timeout had fired by then, and ath12k_core_halt() waited in
  cancel_delayed_work_sync() for ath12k_scan_timeout_work(), which
  waited for the wiphy lock that the reset worker held. Runyu Xiao's
  "wifi: ath12k: convert scan timeout to wiphy delayed work" [2]
  changes that cancel. With it on top, twelve more recoveries of the
  dual-MAC card with a scan loop running passed. In two of them the
  notification again came late, 16 s after the assert, and the 20.2 s
  timeout of the scan in flight fell due while the reset worker was
  between its "reset starting" and "waiting recovery start..."
  messages, where ath12k_core_halt() runs. Both recoveries went on.
  That is by the times only: no log line shows the timeout work.

Related: Jose Ignacio Tornos Martinez's "wifi: ath12k: prevent scan
during firmware recovery" [1]. On the IPQ5332 board the fault of patch
1 also came through ath12k_mac_op_hw_scan() (ath12k_wmi_vdev_create()
from ath12k_mac_op_change_vif_links(), address ffffffc08f84510c, same
pc and lr), and it went away with his patch. Patch 1 covers that path
too. His WCN7850 trace is a different fault.

[1] https://lore.kernel.org/all/20260804175004.1761075-3-jtornosm@redhat.com/
[2] https://lore.kernel.org/all/20260915065750.981425-1-runyu.xiao@seu.edu.cn/

---
Christopher Griffin (4):
      wifi: ath12k: send no WMI command before the firmware is ready
      wifi: ath12k: keep CRASH_FLUSH set until the CE rings are set up again
      wifi: ath12k: do not request a channel survey while the hardware restarts
      wifi: ath12k: check the firmware state again after waiting for a reset

 drivers/net/wireless/ath/ath12k/core.c | 19 +++++++++++++++++--
 drivers/net/wireless/ath/ath12k/core.h |  1 +
 drivers/net/wireless/ath/ath12k/mac.c  |  6 ++++++
 drivers/net/wireless/ath/ath12k/qmi.c  |  2 --
 drivers/net/wireless/ath/ath12k/wmi.c  | 11 +++++++++++
 5 files changed, 35 insertions(+), 4 deletions(-)
---
base-commit: 3a63af4482e09a10b0084e6b0d974f3767247e61
change-id: 20261208-b4-ath12k-recovery-ce-rings-1a79a4b81bbe

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>



