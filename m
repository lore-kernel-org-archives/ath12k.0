Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37167606A323
	for <ath12k@archiver.kernel.org>; Sun, 27 Dec 2026 04:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CwsSmz90;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gsz/Hyhk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uO092hDw/TY7yfBAnnpLVupj4rTrNg3z+QKioLNlhA4=; b=CwsSmz90LHcx0CyIsa3cwuGttF
	m/+gFiK/DUzWYqcXnP+wIONpNIkRX+B0dfRtPDFFBXJIa7IPQiBTCbljCerydX3RmpQjZP/4Dsrdz
	h5AbhKcxzpLHdJaLZt6ZY6EBSYCFvg1rZ7IqtcJkEeEwh3/VcovqCCf7k+ceRSQ9C97Yhp+PnHzdr
	V3P9DGkkVIQTXNCnu5AOMZj05MTwh4mrgd/p1cGGg0iZqF4wq/YTnhjzTOKZK23FyEFk1Mtj4ig5b
	wxsZxyvVbhqu0XTLbPmeF07OCB5EUeJjQKc6hUNZmKayfWqmjkcszLxuZUw16DB5jD5IZ3Q2RQofe
	698rRn8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhfdE-00000000RCw-0Ed9;
	Sun, 27 Dec 2026 04:13:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhfdB-00000000RCO-1Ueb;
	Sun, 27 Dec 2026 04:13:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C5F241753;
	Sun, 27 Dec 2026 04:13:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798344792;
	b=vKAtActtncmtJl0Z2lPUMOkdN7nXdPBcjTm5a8MbXxga1ok+FVK1MQRuzJJNdn93kZ7W
	 j0MbQYxJ6N/mL6ckM9/A619n8jq5Wgo/3Y5wKSmGbYMabv6K7OWqBYuj4C+GWy+U2CzyP
	 H1Ko/fbCtaLegeS72A3QrkZYcdd6t/vLr3gOtwQaAgBNkIt+dqWgXR1cX6bwo7RbRmT8L
	 eKbo9JejZhICrD0cr7gXI4boTF/MNB1uEmt/nhudOnQwm2BRT4FM7fmDttUJCUtutEzmJ
	 EsgZRe2x3FlNbdahhx5L7pZYKa+Gm58IgL2kdFkORaeYneMcKbbJhXKAsKKfJuAgbCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798344792;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uO092hDw/TY7yfBAnnpLVupj4rTrNg3z+QKioLNlhA4=;
	b=qAHBML6GsTWlx5p7/ynCcvzParvlAj+rfyvzxxBAClO+sM84hNgOtLanN1y1wN+u8I+B
	 BZyIk3CB81E1ETDKAK2IYtDnJ8KEeKEHlpe9e7dGxFJgGnDiuB/AxQqVyMMRTUEGqXSK4
	 L7rW3Et8/03erCqzaLOhAZ8BtmL74BoCkqvNzBc5M+FzHlMlN5vpMU/eSV6CNDsEsw4yb
	 frPIl7NYgNO7h4k3y/6aU0cFbBExw2cMYoDXes7OsYtL9Nx4XgLniIryjSpiLTIYgJ2sV
	 j032UvKfYloaY6HWLGX0vOkc5bK4D5sJJHsEBJYzpqX0RBnUsNq2LdZ4vtJGzUrqckw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B4A831F000D9;
	Sun, 27 Dec 2026 04:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344792;
	bh=uO092hDw/TY7yfBAnnpLVupj4rTrNg3z+QKioLNlhA4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gsz/HyhkFc2MtFS+ztdr+h7m4GvZE+PbGeXHJvhohvaNZ8JCMUyhz+hgi7L4c2Fgp
	 XtUdmuC095J4Q3Dji1EkQO7rwVLSvm5mWjtjj8mhXAlu5NCaz9jUPIBkJeLDQm4h17
	 P7b5+XJVH5DiL9L1YevvzvaxJUHTkrMwaU3X5bOfw46mAEpDningtSnOgP0AZnLzfH
	 sYXqT7rUYeGBlQMcRVgpBnbVF/JBtxyPXThhj+L4iyVJbjnF6/vsYaN6ynT4EQ/+wT
	 8zs2MWV9mZWiSJv9E7C/OjV6vzZ0ru4y4MRCLSDrveqv41MT+s2OdkaglNnt4TR0mB
	 n5Lk72JirRzZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4111357F4E;
	Sun, 27 Dec 2026 04:13:11 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 22:13:11 -0600
Subject: [PATCH ath-next 2/2] wifi: ath12k: reconnect the stations of an AP
 after a restart
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-b4-ath-recovery-reconnect-ap-clients-v1-2-4873737b2b2b@gmail.com>
References: <20261226-b4-ath-recovery-reconnect-ap-clients-v1-0-4873737b2b2b@gmail.com>
In-Reply-To: <20261226-b4-ath-recovery-reconnect-ap-clients-v1-0-4873737b2b2b@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
 Chaitanya Tata <chaitanya.mgit@gmail.com>, 
 Florian Maurer <fmaurer@disroot.org>, 
 Julius Bairaktaris <julius@bairaktaris.de>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798344790; l=3007;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=PH9H2xL3PO7I7iYSFPtJXlfmAIqov0IW6S61hucDixk=;
 b=nNb0YmaorFMo16YsGVZ7rWVuS0mhEjCK5WS0QmUpLmGWcFn9/z56R5AuYeau3JF95rKLY+NIL
 sTOWSUP+kK7ASVoNx4zt/+tLAp97jxi+f6NYnPpcw7nqRw8ma5EM0QE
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

After a firmware crash and recovery, mac80211 installs the same keys
again and the stations of an AP stay associated. The restarted firmware
begins at 0 with the sequence number of its data frames and with the
packet number (PN) of the pairwise key. The stations drop the frames as
old or as replays, and an encrypted station that has been connected for
a while gets no more data until it reconnects. It also means that packet
numbers are used twice with one key, which CCMP and GCMP do not allow.

For its own station interfaces the driver already disconnects after a
restart, because of the PN. Do the like for an AP: report every station
with ieee80211_report_low_ack(), as for a kickout by the firmware.
hostapd then disassociates the station, if disassoc_low_ack is set, and
it comes back with a new key and new numbers.

Tested on an access point with an IPQ9574 and three QCN9274 (ath12k from
backports 7.2), with forced firmware crashes on the 2.4 GHz and the
5 GHz radio, one WPA2 client, and 1000 or 3000 pings before the crash.
With this patch the client was associated again by itself after 4 of 4
crashes, and data was back 5 to 8 seconds after the crash. With
disassoc_low_ack=0, 2 of 2 crashes left it without data to the end of
the run, 45 seconds. On ath-next this is compile-tested only.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Link: https://lore.kernel.org/r/20261210113649.3085487-1-fmaurer@disroot.org
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..c6db9889b4246 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -13767,6 +13767,15 @@ ath12k_mac_op_set_bitrate_mask(struct ieee80211_hw *hw,
 }
 EXPORT_SYMBOL(ath12k_mac_op_set_bitrate_mask);
 
+static void ath12k_mac_restart_disconnect_sta(void *data,
+					      struct ieee80211_sta *sta)
+{
+	struct ath12k_sta *ahsta = ath12k_sta_to_ahsta(sta);
+
+	if (ahsta->ahvif->vdev_type == WMI_VDEV_TYPE_AP)
+		ieee80211_report_low_ack(sta, 1);
+}
+
 void
 ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 				enum ieee80211_reconfig_type reconfig_type)
@@ -13847,6 +13856,14 @@ ath12k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 			}
 		}
 	}
+
+	/* The restarted firmware numbers its data frames from 0 again, both the
+	 * sequence number and the PN of the unchanged key, and the stations drop
+	 * them as old. Let user space disconnect the stations of an AP: they come
+	 * back with a new key.
+	 */
+	ieee80211_iterate_stations_atomic(hw, ath12k_mac_restart_disconnect_sta,
+					  NULL);
 }
 EXPORT_SYMBOL(ath12k_mac_op_reconfig_complete);
 

-- 
2.43.0



