Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF413606A680
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 06:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dus3gNDI;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=e2eeS9I4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8tTDb1j2bhvZeZbE6xTtr9sHg0QX4r/A6qQdQUk55t4=; b=dus3gNDIHR0bZ+ftAkHmpDe+Yb
	7zj3N84DXhvxZa2xdpLjDaB6rweXMmF2K+omj613eu1fekz2HO8gnxkxKZ98xobIVm9UC/spj+tiK
	CJ2m6hG53MxlEWR6VzGWEu/ahfLIntecues2k+lJW2QK35DUwP8+/K5w43Gwi8o9yZ2v/cxVx2QAt
	ZJF3n2+2Vi/eDsTHzFDhqXKbH5lbVivlWzR6EKb8kXPY7v1vqVVZxT1UOAnDK5Nf7YYwKKgU9LdNJ
	5ntpykv2I+BYoYaNn0Jf5HPOaxIoHiloV9WZMNesEBOG3j9VsRYmHk6HgyAMW8F2updEhR9ZPrdJz
	Vdp7KFjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenUH-000000048IQ-2aLV;
	Sat, 19 Dec 2026 06:00:09 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenU7-000000048CM-3k3P
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 06:00:05 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c530a7692bcso382182266b.2
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 21:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797659998; x=1798264798; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8tTDb1j2bhvZeZbE6xTtr9sHg0QX4r/A6qQdQUk55t4=;
        b=e2eeS9I4IVHuqFIH/OhTZWhiY/WnAXogNxTOxE7FYYhWt8pGcWIHXb57QI3UP8ia1X
         hWrAWVTDAuP2yiCh1kQJO5+O/mpb/RLp4t//akcq3CSD8z4q8rdU+h0QC3ei7+0aHw1Z
         QspFrxA15gjaPQrd0HGi3/6AaZRmd9w940R0oywIakQ9KvOmbcBG3NHS8NrYsnzaZX5H
         hBRjqfUXPhJmVe0LSMF/PUKEXsVAFJUBZhqwwpKgFvUx866GvBpVTuOUR73H0lrwsJKH
         /d4XgYz/kG1vyv+jVgZtEleixNJ9Tv3FP3jG60030rGJ9q3qd5Nwwvh8IW2/NLTIUaIf
         0pdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797659998; x=1798264798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8tTDb1j2bhvZeZbE6xTtr9sHg0QX4r/A6qQdQUk55t4=;
        b=LcOxlcNqr5giov90aZBKINt1ZNOS/5Tx4FvpCF9wY5k3lF1XvS1ONGgLewXJlcCDoz
         ZO1CvEwIoWid7WiN6H74SwKDVkqN4FpImDcWQvztZheXgxJrHP9/XNRUyQgsWfbAY8+f
         E8IIbLEjemqWXBdZrUtxk8D7SSsku/n7cnZALcgHKWEXuckn0vvZTs41SsqPQCqMR96b
         WeCERAND5Ysdg7/v03McsG87ztRLvazOZMD0hmNZNwnfowW+Cw9D9E0N9b8Bmt0SwMgt
         nDbS5l5rBDpQl/S2X6rCa7fH/3NAE/RS7O5hbdbv/cycnjMxHl1qYlj/ZpOCTJC/Hd1m
         1JGA==
X-Forwarded-Encrypted: i=1; AL+hErHgahNkvTL5r0Jn1PcFU57oQXMJSZWkTK4S9GDjDExvuSIdkQtzPGOcrZzsViZgLdZW0f/Ldug=@lists.infradead.org
X-Gm-Message-State: AB4q+uGN81hRg87SOOafrRncjrdn9i4Q6tr42A4c/9hRGzjxNDvLbxRI
	P7TNzP1l4N0BTBtgBAP4sc3p+Q9jKOg57EsdmOlmX7UpeaqUK6497HsGLaViShM0LQ==
X-Gm-Gg: AZFdTZftdIn3TnKcONoUqcfaT50YgbPli2cQ+SzPys1Z2ZY1asevkCR2r5eGIPq9TEN
	8vzdj/y7okWHxDIw5x0IY33Rxe1boqMAzBCLPfBuIVvc9bPgzw3OJH8j/gGLeW6cgNh+8LFwMwR
	rMhB6UIL74VVOV5ME/KeJDbSOs5W5LtNwyV5S2/ED0F561hUAkQHXD8hpTZejg1OD6/E8uxBTZl
	K2zp3e/M5TWdAHtT8QpVgyv7CVk+wgLNHgFUidM13C7gzczwsKPpUyGU3cb1q6CHQWzLQb61pZS
	WTlSBZtI1vafLJsO+pdDGmW/MDdeM136TChDYb+5g8bnwzMvvUgVhNWbeWBG9K1/JCST1Pj3GHX
	CZfDXuX1bTcb0O7s9aNkTCoOaetDtfTl/MnNvx3b49W9N2MiloNg8w0MxPu9/ih5CJvAsQsbWpm
	QauLSj4D7LJVBGdFt1a4+zba5YtdGuYVLO9XpMuGjlqfWg96EYs6Nr0zW6hbiyXjeK+2Tio9+9e
	6aM2mp6sQ1zyjU0MvWd7mvGLn46W+NpJl0HzY1e0SwSBgIaEMLe6+4yo+YzsTTVYnNwRYeSZyT6
	tystU4Is5qYpvIYMfFLIMo2BZtui8RGbndGndGQ3fLXtZ3yvJloPIAqhwE494eCdTlyy7I073oj
	HLOAuWQBQ83S4noCO2tOkv8j8areU8GoiJMIfPhaU1SlOrcpqR4DTiAAsTDTy5Skkft4yQ1hLa9
	6EHVx65eDawU4R0sssBJnXgKsRR5aAHeZ+osp4QLyyfWolIKrDyQnv6Yt3Dx6scbkv4sEHjNyq7
	qaDXmrIhvXokleNb29+AFx77fhtZPrOLVaOtt6XIOXxuE43hFfag+XH4c5La8pIJhaCSdoOLdOp
	CuQXLHLEnFhRjpjEA+y37kqjuoj87dxk6SqL6I9BTmDjFXZKpuVR/Qo=
X-Received: by 2002:a17:907:6093:b0:c56:c2ac:cd0e with SMTP id a640c23a62f3a-c599c655619mr29066266b.17.1797659997648;
        Fri, 18 Dec 2026 21:59:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.21.59.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:59:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 00/15] wifi: ath11k/ath12k: reset and teardown fixes
Date: Sat, 19 Dec 2026 06:59:41 +0100
Message-ID: <20261219055956.3803827-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_220003_562091_998CB95A 
X-CRM114-Status: GOOD (  25.98  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reset and teardown fixes for ath11k, mostly for PCI devices and
WCN6750, and the matching fixes for ath12k, found by an LLM review of
the code. They were written with the firmware crash recovery fixes [1]
and are sent apart because of that series' size.

I used Claude (Anthropic) to help write these patches.

1/15: the IRQs requested before a failure in the PCI IRQ setup stay
attached after the probe has failed. 2/15: WCN6750 leaves its wake CE
interrupt enabled across a firmware recovery, which then enables it a
second time. 3/15, 4/15: the RX replenish timer survives the CE cleanup
in the PCI stop and in a firmware recovery, and the restart work
survives the PCI removal and shutdown.

5/15, 12/15: a reset ends by decrementing reset_count before it clears
is_reset, so a reset that starts in between runs with is_reset cleared.

6/15: ath11k_core_reset() waits for every radio to reach
ath11k_mac_op_start() before it power cycles the device, but each
mac80211 restart holds the RTNL there, so with two radios the first one
gives up after 10 s and reconfigures a firmware that was not reset yet.

7/15: a reset ends only once every radio has reported from
reconfig_complete(), so a reset with a radio that is down, or whose
mac80211 restart does not complete, never ends; is_reset stays set and
every later reset waits and counts as failed. The reset now counts the
radios it restarts, and every end of a reset is under base_lock.

8/15: ath11k fails station state changes down the list when the
firmware does not answer, and mac80211 warns on each; two early returns
leak the host's state for the station. 9/15: mac80211 frees a station
as soon as drv_sta_state() for NONE -> NOTEXIST returns, after its
grace period, and ath11k deletes the peer that holds the station
pointer inside that call, so an RX or TX completion that read the
pointer just before can pass a freed station to mac80211. 9/15 clears
the pointer in ->sta_pre_rcu_remove(), as ath10k does.

10/15: when the firmware crashes again while mac80211 restarts a radio
for an earlier crash that the QMI SERVER_EXIT handler recovers (AHB
devices such as IPQ8074), ath11k does not tell mac80211, which goes on
against the dead firmware and warns; a radio still in
ATH11K_STATE_RESTARTED when the firmware is back is marked wedged and
never restarted. 10/15 requests another restart at once and keeps the
superseded one away from the firmware. That mac80211 then ends the
running restart without warnings or shutting the interfaces down is
the mac80211 patch "wifi: mac80211: let a restart supersede a running
reconfig" [2].

11/15: on PCI devices, a crash while mac80211 restarts a radio for a
reset waits for that reset, whose restart goes on against the crashed
firmware, reports the radio recovered and ends the reset; the new reset
then skips itself and the firmware stays crashed. With 11/15, a crash
reported after the firmware of the previous reset is back ends that
reset as failed and runs, and a restart during which the firmware
crashed no longer ends the reset; on AHB the SERVER_EXIT handler ends
such a reset the same way. 13/15 does the same for ath12k, whose reset
also waits for each mac80211 restart it requested to reach
ath12k_mac_op_start() before it halts the radios.

14/15: as 7/15 for ath11k, an ath12k reset with a hw that is down
never ends; every later crash then counts as a failed recovery, and
after ATH12K_RESET_MAX_FAIL_COUNT_FINAL of them no reset runs until the
driver is reloaded. With several devices in a group, the hw are
restarted once, by the restart work of the last device whose firmware
is back.

15/15: ath12k_mac_op_sta_state() stops at the first link that fails a
change down the list, so for NONE -> NOTEXIST it skips the removal of
the station's peers, which keep the station pointer after mac80211 has
freed the station. This is the ath12k side of 8/15.

Changes in v2:
- 9/15 (new): it changes the NONE -> NOTEXIST branch of
  ath11k_mac_op_sta_state() that 8/15 changes, and its fallback skips
  the peer that 8/15 keeps for the delete after the vdev stop.
- 15/15 (new): found while checking whether ath12k needs 9/15.
- v1 9/13 (now 5/15) moved ahead of 7/15, whose locked end of a reset
  replaces its barrier, and applies to ath-next's end of a reset in
  ath11k_mac_op_reconfig_complete(). v1 5/13-8/13 are now 6/15-8/15
  and 10/15, v1 10/13-13/13 are 11/15-14/15.
- 1/15: the affinity hint is set only after the IRQs are requested, as
  __free_irq() warns on an IRQ whose hint is set, and one helper frees
  a DP group (Sashiko); a failure to set the affinity no longer fails
  the probe.
- 2/15: WoW suspend and resume use hif ops of their own instead of
  reading ATH11K_FLAG_CRASH_FLUSH, which the QMI event work sets
  asynchronously (Sashiko).
- 2/15, 3/15: Fixes tags corrected (Sashiko): 2/15 blames d455e805de70,
  which added the CE IRQ disable of a recovery; 3/15 blames 7f4beda2ba03
  and d455e805de70, as ath11k_ahb_stop() deleted the timer from the
  start.
- 7/15: a reset flushes the restart work before it sets is_reset
  (Sashiko); radios report from op_start() failure and op_stop() too; a
  starting reset ends an unended one as failed, so reset_count no longer
  leaks after a timeout; a failed firmware setup ends the reset.
- 8/15: when the early vdev stop fails with the firmware up, the peer
  is deleted after the vdev stop, and the duplicate warning is gone
  (Sashiko); a failed deferred delete drops the host's peer entry.
- 10/15: firmware stops are counted under base_lock in place of the
  driver_recovery completion; the superseded radio is halted in
  ath11k_core_post_reconfigure_recovery(), not in op_start(), where
  ath11k_mac_peer_cleanup_all() freed the peers of a running radio; its
  WMI commands fail except the firmware setup; op_start() returns 0 for
  a superseded restart; the restart is queued in the data_lock section
  that sets restart_again (all Sashiko).
- 11/15: the RDDM callback requests the restart before it sets
  CRASH_FLUSH, op_start() waits for the reset outside conf_mutex,
  reconfigure_complete is reinitialised before the restart is
  requested, and the CRASH_FLUSH path no longer wakes the queues
  (Sashiko); a crash on AHB during a debugfs reset is recovered.
- 13/15: the reset waits for each mac80211 restart it requested and
  flushes the restart work in every case (Sashiko); ends of a reset are
  locked as in 7/15; a failed firmware setup ends the resets of the
  group; a waiting reset skips itself only if the previous one did not
  fail.
- 14/15: the restart is requested once per MLO group, under ag->mutex
  (Sashiko).
- 1/15, 11/15, 13/15: lines rewrapped to 80 columns (NIPA checkpatch).
- Cc: Sven Eckelmann and lkp@intel.com (NIPA cc_maintainers), and the
  authors of the commits 9/15 and 15/15 fix.
- v1: https://lore.kernel.org/r/20261206230436.620621-1-julius@bairaktaris.de

Tested on an IPQ8074 (AHB, two radios) with the series and [2] ported to
OpenWrt's 7.3 kernel: 14 runs of a second firmware assert sent 0 to
20000 ms into the mac80211 restart for a first one, a plain assert, a
debugfs hw-restart, and three hw-restarts with an AP taken down during
the restart. After each, ath11k reported both radios recovered, with
no reboot and no kernel warning, and the next assert and hw-restart
recovered at once, so no reset was left open. Each patch was built
with W=1 for x86_64 (gcc) and arm64 (clang).

[1] https://lore.kernel.org/r/20261121230731.1206043-1-julius@bairaktaris.de
[2] https://lore.kernel.org/r/20261206230433.619549-1-julius@bairaktaris.de

Julius Bairaktaris (15):
  wifi: ath11k: free the IRQs requested before a failure in PCI IRQ
    setup
  wifi: ath11k: disable the wake CE interrupt for a firmware recovery
  wifi: ath11k: stop the RX replenish retry timer in the CE cleanup
  wifi: ath11k: cancel the restart work on PCI removal and shutdown
  wifi: ath11k: clear is_reset before a reset ends
  wifi: ath11k: power cycle on a reset once the first radio waits
  wifi: ath11k: end a reset when the radios it restarted are back
  wifi: ath11k: do not fail a station state change down the list
  wifi: ath11k: clear a station's peer before mac80211's grace period
  wifi: ath11k: restart a radio whose firmware crashes during its
    restart
  wifi: ath11k: do not skip the reset for a crash during a restart
  wifi: ath12k: clear is_reset before a reset ends
  wifi: ath12k: do not skip the reset for a crash during a restart
  wifi: ath12k: end a reset when the radios it restarted are back
  wifi: ath12k: remove a station even when one of its links fails

 drivers/net/wireless/ath/ath11k/ahb.c  |  16 +-
 drivers/net/wireless/ath/ath11k/ce.c   |   1 +
 drivers/net/wireless/ath/ath11k/core.c | 445 +++++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/core.h |  47 ++-
 drivers/net/wireless/ath/ath11k/hif.h  |  19 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 304 ++++++++++++++---
 drivers/net/wireless/ath/ath11k/mhi.c  |   9 +-
 drivers/net/wireless/ath/ath11k/pci.c  |  37 +-
 drivers/net/wireless/ath/ath11k/pcic.c |  50 +--
 drivers/net/wireless/ath/ath11k/qmi.c  |  11 +
 drivers/net/wireless/ath/ath11k/wmi.c  |  39 ++-
 drivers/net/wireless/ath/ath11k/wow.c  |   4 +-
 drivers/net/wireless/ath/ath12k/core.c | 248 ++++++++++++--
 drivers/net/wireless/ath/ath12k/core.h |  14 +
 drivers/net/wireless/ath/ath12k/mac.c  |  38 ++-
 15 files changed, 1135 insertions(+), 147 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


