Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDB0606A31D
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 18:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p453408k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eL/l5lHI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oSPFsMfZpC/SKSXXa/eQVDHWXyPuoLZdp+MVXYeASFw=; b=p453408kXSUq2FKgVrH4i+zR2h
	+UE5H/q0XzDjy8ke64P2Mdn8zee3gvkEvorQSRV7qW70L2T/vkPO+Web5rGXERNe3nyD2EMWyADcR
	zhj7aP59xwM+C//w5kdKMzBqymk8mWud5e12mpZjE2QuUjaTvTOS4nD37M2md41uAA9EIUA9o/3F7
	ZSpnivLhwoPeEP/P8DsqDR4K9hTUD451mwuImrsxlec9KIJXY/sPb2ShyC5wfCccEUhQvakmOj9c1
	IGtaiUMXA0XR/Ng9Hova1IMV0St/7eA9IqtXlCSeZJ7ZN4mr6zA7wxwY09/G7m8cmGxw68fobFhIa
	+vyboqjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiV4-0000000GErq-09Hu;
	Thu, 10 Dec 2026 18:04:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiV2-0000000GEpx-2WAT
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 18:04:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C86845F89;
	Thu, 10 Dec 2026 18:04:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796925852;
	b=k1U8iDgGpDZXpFgO7adhfeO/I9wc8dzWDw/4ma6G3ZCvDuwP+/ePpgirqHppnlAVcF7h
	 4vQka9DHRrdB5UrtnipXrBKnW8YNDpxVVol/xkvaPLgO3+QRfq2TDDQX+ntBpsFPRcz33
	 pDkQsD/DeJWyvY5wp6lIW3CVM1tJ1WZPJPBmB4m22/+gClJAJFOUdQW/uXUIfrPB6Ntc/
	 pOSQ64iS5k0cau2PRamaIw5oy1JelWt+NSoGFzF/PqD5QSsyboFr8w9t0qOG4yAnFe09E
	 5VNo9MoBS8A36xf+OZFhg9aGz/KPGroLy8dxw4yzOrBLpDwMQ9n4r1ZsM4tXz9SFdiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925852;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oSPFsMfZpC/SKSXXa/eQVDHWXyPuoLZdp+MVXYeASFw=;
	b=WuOu4WrGPXgOx4p9oVC0lh6JYkGSvUDaf9zxlLZjK+DuHPQ1F4T6VG4ChmyeDuJEgwyF
	 93GrZ6xS3XfO3qIbkG/4vTrbL6Bw8lWKA3v8FEe6Kx+IzzAk6OinJ9yUAUAbtKaOLTGaZ
	 OFXXSik4Y2nQeg6LUDWRxO3AEgBh0NDcAtiMjHQwteuaOOov+PiXlsgV49orjRUujZ3yh
	 CILgoOqsJMOcm/2EzfiOT5KQqYNIqupjHkflPsYV4+5gKX9M/hbJPhMOybyMYxshOF5pe
	 /vUXUA+iWCa8peJX3nWksfqS0ekcKKLk/uUU5oGV87tsGuOH2ovVh0Nc4QrBHUj2Hxg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 670741F00A12;
	Thu, 10 Dec 2026 18:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925852;
	bh=oSPFsMfZpC/SKSXXa/eQVDHWXyPuoLZdp+MVXYeASFw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eL/l5lHIXXIr7wOuWsmMLzYgHIFPTNpHwAU5+DCHi7PSf3z4xP83LWeZ8QAK1lXvw
	 ToLVSl3WpyJLM+DXHjx5oYmHT+CWwut/EIk08ky4eFTgA5DhVGGyYEuNDj5B9uPIoI
	 5Hr44PvfTjjbM2cII0rd9x2mD0SB7GnIJlnZC68wuxG8JD1unMl5TJX/KB5C2pZxm8
	 ee0CcbegjHuVOJ16X1FfEMgiGq90+L8roEyFulZbDVyC+eVpGyG3AFwq6n8v2pjUeg
	 rhxehRBKlCIKN9agKGZ0w4fzcSiGZ0IWxNTe8TE6wIIIwaRrXkZOHTVY2MmfpnSSAM
	 hEqcfhtYYbHQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBAA95224C;
	Thu, 10 Dec 2026 18:04:10 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 12:04:12 -0600
Subject: [PATCH RFC ath-next 3/3] wifi: ath12k: do not register a band
 without a usable channel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-ath12k-of-freq-limit-v1-3-c20839fbc8f5@gmail.com>
References: <20261210-b4-ath12k-of-freq-limit-v1-0-c20839fbc8f5@gmail.com>
In-Reply-To: <20261210-b4-ath12k-of-freq-limit-v1-0-c20839fbc8f5@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 devicetree@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796925849; l=3261;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=PCQVGfCoP64YYUejRYBm7t2u1nn3cD28YPuy1N5M5T0=;
 b=Rkx+Ce64v15VB07aGXbCza7a2/VTuBHWgZ13piMFa9gK0jK0YWeS5Ogb76sFtnZfka9f+rMPB
 G+g5eFn8gXSBREGHmXPJ5CGHVvysymKJx2gRAZHAU8xIfQBQ7nOBoVU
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

A band can have every channel disabled when the wiphy is registered:
with the previous patch, when the ieee80211-freq-limit of the device
excludes the band. Channels that are disabled at registration keep
IEEE80211_CHAN_DISABLED in orig_flags, so no regulatory update brings
them back, but the band is still announced, and user space works with
it. On an IPQ5332 access point, OpenWrt's first-boot setup takes the
highest band a radio lists, and it configured the card that the DT
limits to 2.4 GHz for 6 GHz.

Leave such a band out of the wiphy, as mt76 does in
mt76_check_sband(). The channel array stays in ar->mac.sbands, which
is where it is freed from. The readers of wiphy->bands[] in ath12k
either check for NULL (the survey dump, freq_to_idx(), the scan
channel list, the RX status paths) or take the band from the channel
of a vif, which cannot be in a band that is not registered.

This is done before the driver decides on SINGLE_SCAN_ON_ALL_BANDS, so
a single radio whose firmware announces three bands and whose DT
leaves it one no longer sets that flag.

Tested on that access point with the previous patch. The card with
ieee80211-freq-limit = <2400000 2500000> registers the 2.4 GHz band
and no other, also after a change of the country and after a firmware
recovery. The dual-MAC card, without the property, registers its two
bands with the same channels as before. An AP came up on each of the
three radios, and 20 scans on each returned results.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 80f60ff94dc9d..c54d8ec2ed507 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -15148,6 +15148,32 @@ static int ath12k_mac_setup_register(struct ath12k *ar,
 	return 0;
 }
 
+/* A band can be left without a usable channel, as when the device's
+ * ieee80211-freq-limit excludes it. Channels that are disabled at
+ * registration stay disabled, so do not register such a band.
+ */
+static void ath12k_mac_drop_unusable_bands(struct wiphy *wiphy)
+{
+	struct ieee80211_supported_band *sband;
+	enum nl80211_band band;
+	int i;
+
+	for (band = 0; band < NUM_NL80211_BANDS; band++) {
+		sband = wiphy->bands[band];
+		if (!sband)
+			continue;
+
+		for (i = 0; i < sband->n_channels; i++) {
+			if (!(sband->channels[i].flags &
+			      IEEE80211_CHAN_DISABLED))
+				break;
+		}
+
+		if (i == sband->n_channels)
+			wiphy->bands[band] = NULL;
+	}
+}
+
 static int ath12k_mac_hw_register(struct ath12k_hw *ah)
 {
 	struct ieee80211_hw *hw = ah->hw;
@@ -15222,6 +15248,8 @@ static int ath12k_mac_hw_register(struct ath12k_hw *ah)
 		mbssid_max_interfaces += TARGET_NUM_VDEVS(ar->ab);
 	}
 
+	ath12k_mac_drop_unusable_bands(wiphy);
+
 	wiphy->available_antennas_rx = antennas_rx;
 	wiphy->available_antennas_tx = antennas_tx;
 

-- 
2.43.0



