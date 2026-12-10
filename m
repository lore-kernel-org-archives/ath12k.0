Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CA0606A32D
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 18:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eT4H1pbS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VmpGdCGk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vxnCkFrXYuTtSOfPzJILJGXvYdCZ4K0A9vX7acZXKIg=; b=eT4H1pbSKxwHgbsSm6sbCDzg4R
	zNNUZvyfQyr5xTwig6DaJnDcLA4cMtMVC3Y30jHEcocStsOKSpv9GSQmm8rqZ5BqzWLcTAle3hBvY
	i+I0J9bVVZNLTakx/cFT4RlKoeCYYZ/dseJt5QHRdQdfVsWtbuprSCUis0XsIhtJx7TGzy8UdJbO/
	XOdWgWmrXvwmz8Vsj2vcjVs4xyOTipRuYRQT2Oo7YqhQ4LaJruQHAF0kUMuZZ5peBuQGR1XHvIgHK
	vdyk4ePqvLpuFkNjRc26ks0TlivtzPFxM19j2L7H6qfFt4Jng2SHjCOEP06739BuwCyBprvDdVs/6
	gxrw/10A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiV9-0000000GF2I-3fz9;
	Thu, 10 Dec 2026 18:04:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiV9-0000000GF0U-0M2p
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 18:04:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 882BB61B76;
	Thu, 10 Dec 2026 18:04:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796925858;
	b=AVxKBXR9EyeasfvQ0DF3dYu/gWdSi74zoXxfccydJVnFTv1CNGNYApgWtrWsCQmVZOKp
	 6+od3lymTneZplLJsCOX32j4bclWKuGZUx9/5XMa7tvgfxWPYei1Z6gzmZp4cJC/+ieP9
	 dBTxYj4ce+doSYigcoQJpdbxcSGwkSg7vFtZ2H9v4PHOzjeXgMCFt3zo/bM/2f79meYLF
	 NKsaqgvM58Yz+PS1mihUzwEA1xQ9+FoHc64Kgf+ZaUzzMTSh8Z056KDzkZv24bl1lN7ib
	 9/JaiAQHTYpTJyS3IH21KWkzoYJhFpMGqql5trUAC2IqMSw+fzYHRHGpWrXlLAaiG+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925858;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vxnCkFrXYuTtSOfPzJILJGXvYdCZ4K0A9vX7acZXKIg=;
	b=pdWcgi0CHSv/rDdbmGJnob9lxjsAljBCOdallfqGRakhr8qd6ALggkuYwCG5zRyqrHnw
	 ltGRjnp7jtwvpzfCcsN4/ekYqt3VqvLcfSOgjDPvzmA464s5QGqCBv6CW0L7JajHLOh/H
	 ztxNd3mX5YLvHYgTgQAJb/HI5G7l2+v+Sj585fOeBh1iKUgd4iuf4A9LijvjyyyvEH3AX
	 9rwXVcjThUyWU8rl1S/7B2/9+kieVxwY/mhTDzW4qjoGlna9WVZoaEoRUqKnKkfAo8OXR
	 ASPt2UWmH1zgnfZnTTjNnuVIhuXpw18fYAfiSpJUO2H255pTzYkt7kv6HSAWJbwiC0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A62AB1F00A10;
	Thu, 10 Dec 2026 18:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925858;
	bh=vxnCkFrXYuTtSOfPzJILJGXvYdCZ4K0A9vX7acZXKIg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VmpGdCGkN2WDtUV9GbNiADL2wNSeXzv+V1Y+ldZg7Sjuy8r78B3vFFOAya97fKLGl
	 +l4fOAPfDtcfNHT6YDU5R1x4LIWRJ97xOGgiA9oYqz7UBO7kO2mVPZSh2l94sVXXJ6
	 OQrFumEZ6Z5mRldsf04dkBEqaad17iMuvHXcgB0tzIlOjdau3/y2ajNs6vq6V7oIRu
	 XiTmuekEgM/Q6M8r7AferB+3VFdTHpNJYadPELQ6fpdGsP3VvkhxyauGeli1F7c4pz
	 rVJ/1nhlRjY6BVuSeJqzmaffV8aqd7yqEnE36E7P5IvgcY+EDSOLHJn90zqcgD5Hnq
	 YDWhDmBQ4U94Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3772F52232;
	Thu, 10 Dec 2026 18:04:17 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Subject: [PATCH ath-next 0/2] wifi: ath12k: two faults on a radio whose
 firmware recovery failed
Date: Thu, 10 Dec 2026 12:04:16 -0600
Message-Id: <20261210-b4-ath12k-failed-recovery-v1-0-397dbb30dd20@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKDpGmsC/yWMywrCMBAAf6Xs2YVkq1L9Fekhj61dlVQ2sVRK/
 92ox2GYWSGzCmc4Nysoz5JlShXsroEwunRllFgZyNDRkunQ79GV0dIdBycPjqgcppn1je2B7Cm
 6tvMmQO2fyoMsv/cFaoOJlwL93+SXv3Eo3zVs2wfN5yNNhwAAAA==
X-Change-ID: 20261208-b4-ath12k-failed-recovery-35219da38b0c
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 P Praneesh <praneesh.p@oss.qualcomm.com>, 
 Sriram R <sriram.ramachandran@oss.qualcomm.com>, 
 Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>, 
 Kalle Valo <kvalo@kernel.org>, linux-wireless@vger.kernel.org, 
 ath12k@lists.infradead.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796925856; l=4354;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=3xUNNk/PHIWWXi1W8TPNhkpxSops1e3XfMYLuScXWYk=;
 b=ZUPyy2RWLE+5aquvMIN1RRg6pXrP6AJTj5Ey4BwvxvstNkYVKStCpC/EqzuuAQWuv/AwjgnBc
 lGPhJSgge0iDMDIsKbUwoiT96EYHJ6Fh52O2nzESLUu0eZnnglL3/dY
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

When a firmware recovery fails, the device is left shut down:
ath12k_core_reconfigure_on_crash() has freed the DP state and the HAL
memory, and mac80211 still has the hardware and its interfaces. Two
things that follow then end in a kernel panic. Removing an interface
of that radio is one, and hostapd does that when it is stopped.
Unloading the driver is the other.

Patch 1: ath12k_mac_vdev_delete() gives a TX bank profile back, and
the profiles are freed. Patch 2: the unload stops the device a second
time, and ath12k_ce_cleanup_pipes() reaps a CE source ring through its
pointer into the freed HAL memory.

Both are as old as the driver and do not depend on "wifi: ath12k: stop
commands from mac80211 during firmware recovery" [1]. They were found
with it: patch 4 of that series keeps a radio alive after a failed
recovery, and these two are what came next.

Found and tested on an Arista C-460 (IPQ9574, three single-MAC QCN9274
hw2.0 cards), running OpenWrt with Linux 6.18 and ath12k from
backports 7.2 with patches 2 to 4 of [1], where the same two changes
run. On ath-next the series applies with line offsets and is
compile-tested only (x86_64, W=1).

A recovery that fails can be had on purpose there: force a crash
("echo assert > simulate_fw_crash") with an AP up on the card and
start an unpaced loop of beacon updates on its BSSes one second later.
Without patch 1 of [1] a command reaches the new firmware before its
ready event, and the recovery fails with "failed to receive wmi
unified ready event: -110". That happened five times of five.

Tests:

- Patches 2 to 4 of [1] only: hostapd removed its interfaces after two
  cards had failed their recoveries, and the kernel panicked as shown
  in patch 1.
- With patch 1: the removal, 39 s after a failed recovery, went
  through. The log had "failed to setup filter for monitor buf -108"
  and "failed to clear rx_filter for monitor status ring: (-108)" from
  the card and nothing else. Bringing the interfaces up again gave the
  other card its BSSes back and "fail to start mac operations in pdev
  idx 0 ret -108" for the dead one. Unloading the driver then
  panicked as shown in patch 2.
- With both patches, two rounds on one card. Its recovery failed; 77 s
  later hostapd's interfaces were removed and the driver was unloaded
  and loaded again. Its recovery failed again; 85 s later the driver
  was unloaded with the interfaces up, which took 3.7 s, and loaded
  again. No fault in either round. From the dead card the unloads
  logged the two monitor lines above and nothing else, and after each
  reload all three cards were up, the failed one included.

Not touched here:

- The radio stays down until the driver is loaded again, and mac80211
  is not told. Its interfaces can be removed, and bringing them up
  fails with -ESHUTDOWN.
- The unload runs the rest of ath12k_core_stop() for such a device
  too, and ath12k_pci_remove() calls ath12k_hal_srng_deinit() for it
  once more. Its frees are guarded, but lockdep_unregister_key() is
  then called for keys that are not registered, which lockdep warns
  about. The test kernel has neither lockdep nor KASAN.
- ath12k_dp_deinit_bank_profiles() frees the profiles without
  tx_bank_lock. An interface that is removed while a recovery is under
  way, between ath12k_dp_cmn_device_deinit() and
  ath12k_dp_cmn_device_init(), finds NULL with patch 1 unless it comes
  in the very moment of the free. Not seen.
- ath11k has the same code in both places
  (ath11k_core_reconfigure_on_crash() frees the HAL memory in its
  error path, ath11k_ce_cleanup_pipes() reaps the source rings). Not
  tested, not changed.

[1] https://lore.kernel.org/linux-wireless/20261210-b4-ath12k-recovery-ce-rings-v1-0-013c29fd2719@gmail.com/

---
Christopher Griffin (2):
      wifi: ath12k: do not put a bank profile after a failed recovery
      wifi: ath12k: do not reap the CE rings after a failed recovery

 drivers/net/wireless/ath/ath12k/ce.c | 8 ++++++--
 drivers/net/wireless/ath/ath12k/dp.c | 6 +++++-
 2 files changed, 11 insertions(+), 3 deletions(-)
---
base-commit: 3a63af4482e09a10b0084e6b0d974f3767247e61
change-id: 20261208-b4-ath12k-failed-recovery-35219da38b0c

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>



