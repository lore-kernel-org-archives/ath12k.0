Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320B5606A31A
	for <ath12k@archiver.kernel.org>; Sun, 27 Dec 2026 04:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iXLzhaQB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=En4sxONR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ijYLkgq3DgJ8dm/gKf1dBe7FVutYZ/qZ35P+gHNApuE=; b=iXLzhaQBd7owciun6Zkt17G2WE
	DFEgsIehZD6oa3W4A8Z9yB4iHmYHcg7eLE246IhNnpI7n63nPFqqOXBzg7YsLs7ube41lBk6frLHY
	p2DtF+nHcjLtYfQcas5+RkOI1OcDhW31hT3WBhJcnVdEHAnPnrtkbXwKLv39GsAWVoUwcrc8a+cwU
	IlOSohqw5QA31ohj1o3IXdA7c1+VwZUUdTjoKH2ZhK//LmENcvQmbV5VDPgOUQCZ4vOJrFEIJsvix
	pXRx9hQD/eBnEaxc/Rh+soW3Agg/kwJaNuIlTW0tf8aGPeCpo5mM4UWmIdyPZ0g8ZsNmcHSaWZtbi
	icvA/+7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhfdE-00000000RD2-0djq;
	Sun, 27 Dec 2026 04:13:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhfdB-00000000RCP-1Ud4;
	Sun, 27 Dec 2026 04:13:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56CEE61222;
	Sun, 27 Dec 2026 04:13:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798344792;
	b=UWabWm803xO5S1/UPVBgAgqeHuonK3Oq6njH9ObSCgYZebkBN4zB20MWdDdf6vnyJW/6
	 aNWMbaxevgWVnLwSSblnmtNuxMUuMzKsE50XFQTdD7Wobupwb9roJ+iUlUJbc5kLtyNf3
	 bOEc8+G/lP0c+H0jJvl1PWsxp7PbK+7ffWnVmjzg4KxFjFWTDNYs8Vw0rfm6GVAO2F+wT
	 g0S9KJ3skZ1cpAR5pyRXtEeTgM6Ve03l/oIDgF5TdjpwHAhc0jYeT6woUVjMBlvntVpTE
	 tqE7lihpbwZDdJ5OBUS1jep8RmeT0fD5i6TB240Tobqovx1aK3vxRm2fvPxSJEHtgEg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798344792;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ijYLkgq3DgJ8dm/gKf1dBe7FVutYZ/qZ35P+gHNApuE=;
	b=WAI+4iFYBF7V4SJyEoB6J/eTP22R1mHuKtFnxkK9xQIwBEJlyWFE4F95FD6pAJJpg8Vr
	 WAjOLKBw1HArscvK4C3C3zr+p7NnZdkjqr585gXR338aIkVxpWLR5oM7HGcyZU2zKmgOi
	 wymzp9b4RajhN/QgzNHYXuqzDxR4mZqPh95gTzNist17kEwulq4jw1uV/NK6Qr9N9nEJW
	 LrUv3dNi2IX0xOB/N5DAhDPIXEXUzoHr5VuS7BMpfRMBNXHhhl0curVZ9VOu5yr0dOGXz
	 xQHJ4prCm1ptW4zrta91mD44gFsSjpGqdhKhX4zAreDmOCfa8kL0KnHHxXBLkZl8RNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 762621F000DB;
	Sun, 27 Dec 2026 04:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344792;
	bh=ijYLkgq3DgJ8dm/gKf1dBe7FVutYZ/qZ35P+gHNApuE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=En4sxONRWWBYQqa9O9gs7tB14vfNZuFYcob4Z7sFkMTHNJCGK6uEJbLzB+RaqcRPD
	 fQ5fjKWQzbol+AZDL8jYfFjwloU6a/5YY06uBoGam2qp+LjVQW19uMOEvH+czD3K4C
	 4MTx9VOUWfVbEJ44V8EveS0wdwGmJKR3x+v4VldhrRF4j6C7y1tpXyeOsJVmKvIYIX
	 tvWuFgsIV7aTGT9ky9PyX3PRcFD02yQjfsiwsm2ZAdDRnIea+UmVjtUaAKiD5+bRba
	 5mCSDVlBk0uPMVNQpgAFF6+inUZ94906bKj/kgrG4ghIK6HYQzroDj6QE/Pi2x9Xtp
	 l/T1a1QOrSh0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 01B1757F3F;
	Sun, 27 Dec 2026 04:13:11 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 22:13:10 -0600
Subject: [PATCH ath-next 1/2] wifi: ath11k: reconnect the stations of an AP
 after a restart
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-b4-ath-recovery-reconnect-ap-clients-v1-1-4873737b2b2b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798344790; l=3242;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=djIXOEyLAsKDgv2fmd61Kx6zNYeCsmJGv7k+0BBAzek=;
 b=8NhW7DaozToZpCKYBJ4drVp2NRy8wGaC8OKn01yVcJUDGtjPher3yErP54AyKMSSkCL4UHwtq
 n7zyMjfkoMIA37XDNaBi/IZtoyIgAHACYZWYBL/tS8zhCPDIQEtd7sF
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
begins at 0 with two numbers of the data frames it sends:

- the sequence number, so that a station drops the frames as older than
  its receive window until the number has caught up
- the packet number (PN) of the pairwise key, so that a station drops
  the frames as replays, for as many frames as it got before the crash

An encrypted station that has been connected for a while gets no more
data until it reconnects. It also means that packet numbers are used
twice with one key, which CCMP and GCMP do not allow.

For its own station interfaces the driver already disconnects after a
restart. Do the like for an AP: report every station with
ieee80211_report_low_ack(), as for a kickout by the firmware. hostapd
then disassociates the station, if disassoc_low_ack is set, and it comes
back with a new key and new numbers.

Tested on an IPQ8074 access point (ath11k from backports 7.2) with
forced firmware crashes, one client, and pings from it:

  network  frames before  pings lost after the crash
  WPA2             3012   3201 of 3600
  open              210    205
  open             3010      0 (the sequence number wraps at 4096)

With this patch the client was associated again by itself after 5 of 5
crashes, on WPA2 and open networks, and data was back after about 8
seconds. With disassoc_low_ack=0 it was not. On ath-next this is
compile-tested only.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Link: https://lore.kernel.org/r/20261210113649.3085487-1-fmaurer@disroot.org
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..e2685f738754a 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -9256,6 +9256,15 @@ ath11k_mac_op_set_bitrate_mask(struct ieee80211_hw *hw,
 	return ret;
 }
 
+static void ath11k_mac_restart_disconnect_sta(void *data,
+					      struct ieee80211_sta *sta)
+{
+	struct ath11k_sta *arsta = ath11k_sta_to_arsta(sta);
+
+	if (arsta->arvif->vdev_type == WMI_VDEV_TYPE_AP)
+		ieee80211_report_low_ack(sta, 1);
+}
+
 static void
 ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 				enum ieee80211_reconfig_type reconfig_type)
@@ -9301,6 +9310,15 @@ ath11k_mac_op_reconfig_complete(struct ieee80211_hw *hw,
 					ieee80211_hw_restart_disconnect(arvif->vif);
 			}
 		}
+
+		/* The restarted firmware numbers its data frames from 0 again,
+		 * both the sequence number and the PN of the unchanged key, and
+		 * the stations drop them as old. Let user space disconnect the
+		 * stations of an AP: they come back with a new key.
+		 */
+		ieee80211_iterate_stations_atomic(hw,
+						  ath11k_mac_restart_disconnect_sta,
+						  NULL);
 	}
 
 	mutex_unlock(&ar->conf_mutex);

-- 
2.43.0



