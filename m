Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD4F606A321
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 22:11:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gqy7h41o;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Spkqj8G5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sYTI3HUEf4n45/dol3xFZ8f34LLcFg0aTJnqPrATk1Q=; b=Gqy7h41ohOEcHKjWGF0/MZ2FSf
	3ejBzfpwg64nkRpGbo5hJzDL65FyUgvUlB0T79pQq4Dx2y8+2OjkGU+fLv68WiP5mVsfPDjUXEN2s
	zvBJu1FQP1PK1nlZ1fX6DPjJGzr/XN6RYooZXY2fyXGxFBgqDCT8Ns7onJASTkHnzWpW1UnS1iS9u
	3E5DS0vEH5BK4Egt7hlel3CYKbNCQP55nnzWRmcKuNppzq0BAQ9P/AUCSLlDqvYRwLeYpUb2ditl6
	rqCpeFgt+rgIbtowejwJJjwW/8Xua79bGkgNExJceGGRAnALMiAVCX+OtjURu+ZXUawlsAKcE0iHn
	GO/5DN7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEGa-000000091SI-0k2G;
	Mon, 14 Dec 2026 22:11:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEGZ-000000091Rm-2E0q
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 22:11:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B0046601C4;
	Mon, 14 Dec 2026 22:11:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797286290;
	b=hOtVy49aRMruiFEvzoTHoip1dbi2ZAcb8xa4wnecko7ApJ7AwztvakTnDvj6n+iGCd+I
	 p+LRoTpUQd4c40vLhz1bvL8FdYX6MohKTYCFOvWS+c1NbShWZX8En/L/1W8lCHHZ6ibsO
	 smYRziAXVN5jUMFYvBMTmz6t97XOZj/qPxJCJ3x3P9ngxm4j99aL799tHNohlaOZAYgu5
	 QFp7X8uQewY20432+K+XR+ECpvcahRejMonKbGFP2mCoMU6BYcGUQjlj69B4Xs7E4W6Oi
	 hH9JmUqooH8pLUBygWgkaI4Gwtc3J6l1O5NQmS6prbcBcTAeWyhMCrYwdUw4LOmaJcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797286290;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sYTI3HUEf4n45/dol3xFZ8f34LLcFg0aTJnqPrATk1Q=;
	b=y2qp9EMZQBZm33kSrAr1QF4GYCEvAmhqHjOpAq4WNEc43U6OLSHVQIcsJaMHUFcw6TjZ
	 /+jktP+B/vHcUiexIcK3PEOhyX6a40C2hpVSc4bdX/onLhjH7STH4+x9OB25EzJNy1t3c
	 i+KbiFJckH8kZI9yn3aWZ0HmpNOO3EDisNvsGR8uwIYC/nsrohjxXdkOUE36s7wQwqcq/
	 BMM1YKAbQC8rxFACzORunQCFzlZQSlhmu88CWf0qmDVRUs7GUTxzCKlCybCUmb9fsOOI/
	 YtwcLfTM8I6BEsXi7OqN1o97JLpe2KBtsIWMaJK4y++pvgnnsWCRQVDkI6GRwOhc8Jw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B1B9C1F01564;
	Mon, 14 Dec 2026 22:11:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797286290;
	bh=sYTI3HUEf4n45/dol3xFZ8f34LLcFg0aTJnqPrATk1Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Spkqj8G5i6R7XpWMsXOiF2p4PKO4lpJZT/cniPIZ+QrOfhdO8tJFEM7B2hVK9TFfC
	 SHwOM+STYEojt+mYAFz50LwP+P/llqACzKCPbQFor8mbq+o3wIcCf+4sCBWe8qPvcR
	 3pHncGIRXQVlHTWxOLgriJxsA/gODLOAOZPSVRgD/bA/n2oRKntqx7b/ytGBvQ6BtL
	 G7p25dPTL+RhUwqs8t9xkToXVdsANAL3mlf04e9Hu+pKgNDG4k6em+0xPs67iJE30m
	 MJFeIVE6taO+FmDi4FdcHdDTh4PNkPynpKmIreRm5Y48TkZysAC7gybPjFj8w67Ot2
	 jrO0jtt3pVPTA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F13E53D6B;
	Mon, 14 Dec 2026 22:11:29 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 16:11:29 -0600
Subject: [PATCH ath-next] wifi: ath12k: stop every AP vdev before a channel
 switch starts them
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-ath12k-csa-stop-ap-vdevs-v1-1-d33eeffc1eba@gmail.com>
X-B4-Tracking: v=1; b=H4sIAJBpIGsC/yXMQQrCMBCF4auUWTtgYoziVaSLNJnaUUhDJoZC6
 d2b6vLn8b4VhDKTwKNbIVNl4Tm2UKcO/OTii5BDa9BnbZVWBgeDrkxKf9CLQylzQpewBqqCNN7
 s3XpzvYQATUiZRl5++hPaCyMtBfr/It/hTb4cOGzbDsfkY+2JAAAA
X-Change-ID: 20261214-b4-ath12k-csa-stop-ap-vdevs-ef7686c453dd
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797286288; l=7541;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=Ycbw35GVNd87LkFmjhuyb/chvNELSqnNZIs9zK5sAFM=;
 b=bUJxSafO0tjGNMh/pExpXB/BcjMltthPJbyfxhhnq1pufoHd349VModeSxwGvnz0DXKbHP4dW
 yuiNKKtbpUFCASfp29tp+NTrQfJiCRnFiFRDbGRoJNkATbiWa6oyn8y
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

On a channel switch, ath12k_mac_update_vif_chan() restarts each vdev
that is up on the new channel (WMI_VDEV_RESTART_REQUEST). With several
AP vdevs on one QCN9274 radio, the firmware sends no beacon on any of
them after the switch. Every restart and vdev up succeeds, but the
beacon counters in fw_stats/beacon_stats stop after the countdown
beacons and stay there until the radio is stopped and started. Probe
responses still go out. A radio with a single AP vdev switches fine.

Seen with four AP vdevs (no MBSSID) on 2.4 GHz, moved from channel 11
to 6 by hostapd: after the ten countdown beacons, vdev 0 only counts
beacon failures and the others make no attempt. In the WMI trace, the
switch count event for four vdevs is followed by the four restarts,
with a second switch count event for the three vdevs not restarted yet
right after the first restart, then the templates and vdev up for all
four, with no error. Bringing each vdev up right after its own
restart, instead of after CSA finalize as
commit 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA
finalize to avoid stale beacon") does, makes no difference, nor does a
beacon update.

Take every AP vdev that is up down and stop it before any of them
starts on the new channel, as a fresh start of the radio does. Then
start them instead of restarting them, and set the HE and EHT
beamforming modes again, as enabling the beacon does after the first
start. A vdev that cannot be stopped is restarted as before. MLD links
keep the restart, as this was not tested with MLO.

With this, on 2.4 GHz (11 to 6 and back, twice) and on 5 GHz (36 to
149 and back, 40 MHz), all four vdevs kept sending about 98 beacons in
10 seconds after every switch, a station associated to one of them
followed each switch and stayed associated, and the second switch
count event is gone. On 2.4 GHz the four downs and stops take about
7 ms and the four starts and ups about 125 ms.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
Seen on an access point with an IPQ9574 and three QCN9274 radios
running OpenWrt with Linux 6.18 and ath12k from backports 7.2, which
has 6917e268c433. On ath-next this is compile-tested only (x86_64,
W=1).

The radios ran four AP vdevs on 2.4 GHz, four on 5 GHz (no MBSSID) and
one on 6 GHz. After a channel switch made by the access point's
channel planner, the 2.4 and 5 GHz radios sent no beacons on any of
their vdevs, while the 6 GHz radio kept beaconing. The test switches
were made with hostapd's switch_chan, count 10, and read with the
fw_stats beacon counters every 10 seconds and a WMI trace (debug_mask
0x12).

With the unchanged driver (the planner's switch) and with a form that
brought each vdev up right after its own restart (switch_chan from 11
to 6), the beacons stopped at the switch on all four vdevs. A down and
up of the radio brought them back.

With the down and stop of every AP vdev first, in an earlier form
without the AP and MLD condition and without setting the beamforming
modes again: four vdevs at about 98 beacons in 10 seconds each, before
and after a switch from 11 to 6 and one from 6 to 11, with no beacon
failure.

With this exact form, built into the OpenWrt image and installed, a
station on the access point's QCN9074 scan radio (ath11k) was
associated to one of the four vdevs of the band under test:

- 2.4 GHz, 20 MHz: 11 to 6 and back, twice.
- 5 GHz, 40 MHz: 36 to 149 and back.

After every switch all four vdevs sent about 98 beacons in 10 seconds,
and the station followed the switch (wpa_supplicant
CTRL-EVENT-CHANNEL-SWITCH) and stayed associated. The trace showed one
switch count event per switch, then the four downs and stops, then
the four starts and ups: about 130 ms from the event to the last vdev
up on 2.4 GHz. One vdev counted one beacon failure at each switch of
the first 2.4 GHz pair; it also counted three between the tests with
no switch, and none at the other switches.

Not touched:

- MLD links: there is no MLO setup here, so they keep the in-place
  restart.
- Whether the firmware should take several in-place restarts on one
  radio is for the firmware side to say. The patch only avoids them
  for AP vdevs.
---
 drivers/net/wireless/ath/ath12k/mac.c | 57 ++++++++++++++++++++++++++++++++++-
 1 file changed, 56 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index fc0e30c5162aa..fe5a8978cbe3b 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -11886,9 +11886,46 @@ ath12k_mac_update_vif_chan(struct ath12k *ar,
 	int ret;
 	int i;
 	bool monitor_vif = false;
+	unsigned long stopped = 0;
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
+	/* Take every AP vdev that is up down and stop it before any of them
+	 * starts on the new channel, as a fresh start of the radio does.
+	 * When several AP vdevs of one radio are restarted in place, QCN9274
+	 * firmware sends no beacon on any of them after the switch. MLD
+	 * links keep the restart, as this was not tested with MLO.
+	 */
+	for (i = 0; i < n_vifs && i < BITS_PER_LONG; i++) {
+		vif = vifs[i].vif;
+		ahvif = ath12k_vif_to_ahvif(vif);
+		if (ahvif->vdev_type != WMI_VDEV_TYPE_AP ||
+		    ieee80211_vif_is_mld(vif))
+			continue;
+
+		link_id = vifs[i].link_conf->link_id;
+		arvif = wiphy_dereference(ath12k_ar_to_hw(ar)->wiphy,
+					  ahvif->link[link_id]);
+		if (!arvif || !arvif->is_started || !arvif->is_up)
+			continue;
+
+		ret = ath12k_wmi_vdev_down(ar, arvif->vdev_id);
+		if (ret) {
+			ath12k_warn(ab, "failed to down vdev %d: %d\n",
+				    arvif->vdev_id, ret);
+			continue;
+		}
+
+		ret = ath12k_mac_vdev_stop(arvif);
+		if (ret) {
+			ath12k_warn(ab, "failed to stop vdev %d: %d\n",
+				    arvif->vdev_id, ret);
+			continue;
+		}
+
+		stopped |= BIT(i);
+	}
+
 	for (i = 0; i < n_vifs; i++) {
 		vif = vifs[i].vif;
 		ahvif = ath12k_vif_to_ahvif(vif);
@@ -11921,7 +11958,25 @@ ath12k_mac_update_vif_chan(struct ath12k *ar,
 		/* Firmware expect vdev_restart only if vdev is up.
 		 * If vdev is down then it expect vdev_stop->vdev_start.
 		 */
-		if (arvif->is_up) {
+		if (i < BITS_PER_LONG && (stopped & BIT(i))) {
+			ret = ath12k_mac_vdev_start(arvif, vifs[i].new_ctx);
+			if (ret) {
+				ath12k_warn(ab, "failed to start vdev %d: %d\n",
+					    arvif->vdev_id, ret);
+				continue;
+			}
+
+			/* as enabling the beacon does after the first start */
+			ret = ath12k_mac_set_he_txbf_conf(arvif);
+			if (ret)
+				ath12k_warn(ab, "failed to set HE TXBF config for vdev %d: %d\n",
+					    arvif->vdev_id, ret);
+
+			ret = ath12k_mac_set_eht_txbf_conf(arvif);
+			if (ret)
+				ath12k_warn(ab, "failed to set EHT TXBF config for vdev %d: %d\n",
+					    arvif->vdev_id, ret);
+		} else if (arvif->is_up) {
 			ret = ath12k_mac_vdev_restart(arvif, vifs[i].new_ctx);
 			if (ret) {
 				ath12k_warn(ab, "failed to restart vdev %d: %d\n",

---
base-commit: 08b74cea6b1234f1bd23f02424322b2c23ea2bcf
change-id: 20261214-b4-ath12k-csa-stop-ap-vdevs-ef7686c453dd

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>



