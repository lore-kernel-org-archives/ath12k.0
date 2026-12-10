Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04C7606A325
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 18:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uDM86iU5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6wC8cX3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5nKDgSCaASJ5LbZfmS43vUuc/G1/sIr6/xwTSqO5IA4=; b=uDM86iU5+N2uqV8o9b+bli1arT
	h+44/qECX/SdePXGJAM2rAn9AhZFpDPj2H4vCvHrxg5JX5asdU3svAQwtpHDxobL/rzH7aGqQ7hYG
	zCqcqQWaxGRfkquZe1PXsOEAXn60A/iNSfUM+j0f6vkvZw3aR5prjuVrkXb5JfEwnTOAddNKg/qpL
	2mLF5UCw4jjgr+hxShp6vR7B9lzozJxQDkBODppATxGB/PpMhWW/3kfGWHlQDC18lO/J7RmrYpmeQ
	c9xrGLE/DckGw8FwGX64od+sWQQlfYYJ9QxShyW/9UrUc4NqCb/40v3+GlEkwD4UO0UDLgeJEyYdR
	u3Kmv0PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiV5-0000000GEu3-1fOr;
	Thu, 10 Dec 2026 18:04:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiV3-0000000GEqp-18TE
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 18:04:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0990845ED7;
	Thu, 10 Dec 2026 18:04:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796925852;
	b=mfVn5qss4P+E8V4PEa4HKoKT8mO5l88djRaA3vc+8eVq51EBi9GAeK/zSWcJlNXnCHeX
	 OExz6u2Dg3tr46afB9gTq+pfqFQJBbeAuYGZzB6rAQzqDl9r8U4mkTFzpnBcV7EmvMZMH
	 +6ToMvMeyXvYTlxzLgPZB209J6ASAt2Mj/DqdqgpthLPTx58nhtwKdjsDRBy+NdCPjOC6
	 tKNr0JTl1zNMWEAhEgIKfxq/29UwymfKYS7Vj4uyG5lhi6q0g+46eK7C+8s0lD+gou5t4
	 LhjuO5TJZ2vW74Zy9k1QZvYGriiWYfOkrUAE5i6NmL/cYtSd3DbDLXzt2ltc9ZLB0tA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925852;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5nKDgSCaASJ5LbZfmS43vUuc/G1/sIr6/xwTSqO5IA4=;
	b=rH2aphT6NZoZyWvL4cg7xg0ncw3ZrbSiwRtYaHS6X+1K2EDcsBCZuNNZ+MupRzApDwEb
	 I8Xcd2Oyr0oSPDiSgYrc15bjlkFa+HumeJOcfPQmlQYsRdTd1q9AAvf/XqRSgM2lzXMk5
	 uqL34bxeV1scTz+hhZjo6oVUBwnGxpnQnhiMeGv8Pt2EloqoQk6SlQuN+nJch1drevo62
	 wLIo75hAFqtajqChxEH0Iv2E8Z5i59B+Qf10TvNtnpSYNiG2ocYLnj98X5FONk/GeTcGv
	 bBRF9yRYQN1cdCSaspvB4Z9IYZ8foTCn/l2Jn75ThuLW6skAU5QKt5Km7f0VyquLK1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 38A551F00A07;
	Thu, 10 Dec 2026 18:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925852;
	bh=5nKDgSCaASJ5LbZfmS43vUuc/G1/sIr6/xwTSqO5IA4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=g6wC8cX39SB+KoPUnhEepv8XNakjkCcrSXQpMHJLGC7PD4NSkKbKexT45PSdcGotr
	 5ASrMhv1D9wzmNfLxCfD34ebg54BFbvSdl+dzVNtsqnzHEcm/+C5+jd2M2wye0C8z7
	 Zs1xYUo78/J70rtTBqKb8CfuFUB+JNKy07P9wImOOiFwJDVdJPBgg+o01mcKAUvwkr
	 vuV6Ei3mOjWE2kEiDsNivKjvhioTl06oEn4lIxzay5ZrGT7yTqtCDenSqPK6/rFp4g
	 Yj3mylC2IchGYbMj3Gc0pjIt+ypv5kHXsWtZ2ywwN23wKIL2x3aNCZGkXpUtNFM071
	 E1SugUDBHyqHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD45752241;
	Thu, 10 Dec 2026 18:04:10 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 12:04:11 -0600
Subject: [PATCH RFC ath-next 2/3] wifi: ath12k: support the DT
 ieee80211-freq-limit property
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-ath12k-of-freq-limit-v1-2-c20839fbc8f5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796925849; l=8400;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=xNQOZ1ZWlaEwdvC+64AGFZhQMUEE2lXemGP2RwS4Yn4=;
 b=cppF1TGn4C+SVnSoqE7mn8sYWvZmQrp09YKBmhYTNwlmDbpvgd+P9WJf4+hurPfLUuGj8A2Hr
 LL6qAMXgfOwCg8b7AX5dVCT/bgoC06dQpNCpzh7XOZbQD9c8ozRPAL5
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

ath9k, ath10k and ath11k call wiphy_read_of_freq_limits(), so that the
DT node of a device can limit it to the frequencies its front end
serves. ath12k does not, and the property is ignored there.

It is needed on an IPQ5332 access point with two QCN9274 hw2.0 cards.
One of them is the 2.4 GHz radio and runs as a single MAC, and its
board data announces 2.4, 5 and 6 GHz for it. The card has no path for
5 GHz: it never receives a 5 GHz BSS, and a scan that includes 5 GHz
channels makes the firmware (WLAN.WBE.1.6-01243) assert on about every
second run. Scans of 2.4 GHz alone are clean.

wiphy_read_of_freq_limits() does not fit ath12k as it is. It reads the
node of the wiphy's device and limits every band of the wiphy, and an
ath12k wiphy can hold the radios of several devices, each with a node
of its own. So read the property once per device, in
ath12k_core_init(), and apply it where the channels and the frequency
range of a radio are set up:

- ath12k_mac_update_ch_list() disables the channels of the radio's
  band that no range of the property holds, by the rule of cfg80211:
  the 20 MHz channel has to fit in one range. It works on the radio's
  own copy of the band, before that becomes the band of the wiphy or
  is merged into it, so the radio of another device in the same band
  keeps its channels. A channel that is disabled before registration
  stays disabled across regulatory updates.

- ath12k_mac_update_freq_range() clips the range it is given to the
  property. ar->freq_range is what the wiphy reports for the radio and
  what picks the radio for a channel, and it is computed again after
  each regulatory update. With it clipped, two radios that a board
  limits to the lower and the upper part of 5 GHz are told apart.

A malformed property is ignored with a warning, as cfg80211 does it.
Without the property nothing changes.

Tested on that access point together with the next patch, with
OpenWrt (Linux 6.18, ath12k from backports 7.2, where the same change
runs). With ieee80211-freq-limit = <2400000 2500000> on the 2.4 GHz
card, 20 scans on each of the three radios ran without a firmware
assert, and the other card, which has no property, lists the channels
it listed before. A change of the country and back and a firmware
recovery left the limit in place. With <5170000 5330000>, <5925000
7125000> on the dual-MAC card, its 5 GHz channels 100 to 177 are
disabled, 36 to 64 and the 6 GHz band are as before, and the wiphy
reports 5170 to 5330 MHz as the frequency range of the 5 GHz radio
(5170 to 5835 MHz without the property).

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath12k/core.c | 48 +++++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/core.h |  7 ++++
 drivers/net/wireless/ath/ath12k/mac.c  | 70 ++++++++++++++++++++++++++++++++++
 3 files changed, 125 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 65cc8ba2342c5..5db29d3780e6a 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -2313,11 +2313,58 @@ void ath12k_core_hw_group_set_mlo_capable(struct ath12k_hw_group *ag)
 	}
 }
 
+static int ath12k_core_read_of_freq_limits(struct ath12k_base *ab)
+{
+	const char *prop = "ieee80211-freq-limit";
+	struct device_node *np = ab->dev->of_node;
+	struct ieee80211_freq_range *limits;
+	int n, i;
+
+	if (!of_property_present(np, prop))
+		return 0;
+
+	n = of_property_count_u32_elems(np, prop);
+	if (n <= 0 || n % 2)
+		goto err_format;
+
+	n /= 2;
+	limits = kzalloc_objs(*limits, n);
+	if (!limits)
+		return -ENOMEM;
+
+	for (i = 0; i < n; i++) {
+		of_property_read_u32_index(np, prop, 2 * i,
+					   &limits[i].start_freq_khz);
+		of_property_read_u32_index(np, prop, 2 * i + 1,
+					   &limits[i].end_freq_khz);
+
+		if (!limits[i].start_freq_khz ||
+		    limits[i].start_freq_khz >= limits[i].end_freq_khz) {
+			kfree(limits);
+			goto err_format;
+		}
+	}
+
+	ab->of_freq_limits = limits;
+	ab->n_of_freq_limits = n;
+
+	return 0;
+
+err_format:
+	ath12k_warn(ab, "ignoring the %s property: wrong format\n", prop);
+
+	return 0;
+}
+
 int ath12k_core_init(struct ath12k_base *ab)
 {
 	struct ath12k_hw_group *ag;
 	int ret;
 
+	ret = ath12k_core_read_of_freq_limits(ab);
+	if (ret)
+		return ret;
+
 	mutex_lock(&ath12k_hw_group_mutex);
 
 	ag = ath12k_core_hw_group_assign(ab);
@@ -2365,6 +2412,7 @@ void ath12k_core_free(struct ath12k_base *ab)
 	ath12k_wmi_free();
 	destroy_workqueue(ab->workqueue_aux);
 	destroy_workqueue(ab->workqueue);
+	kfree(ab->of_freq_limits);
 	kfree(ab);
 }
 
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 172a02dd24e1e..3cd284e633807 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1178,6 +1178,13 @@ struct ath12k_base {
 	struct ath12k_reg_freq reg_freq_2ghz;
 	struct ath12k_reg_freq reg_freq_5ghz;
 	struct ath12k_reg_freq reg_freq_6ghz;
+
+	/* The ranges of the ieee80211-freq-limit property of the device's
+	 * DT node, if it has one
+	 */
+	struct ieee80211_freq_range *of_freq_limits;
+	int n_of_freq_limits;
+
 	const struct ath12k_mem_profile_based_param *profile_param;
 	enum ath12k_qmi_mem_mode target_mem_mode;
 
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index fc0e30c5162aa..80f60ff94dc9d 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -14356,12 +14356,76 @@ void ath12k_mac_op_set_rekey_data(struct ieee80211_hw *hw,
 }
 EXPORT_SYMBOL(ath12k_mac_op_set_rekey_data);
 
+/* The DT node of a device can limit it to the frequencies its front end
+ * serves, with ieee80211-freq-limit. wiphy_read_of_freq_limits() is not
+ * used for that: it reads the node of the wiphy's device and limits every
+ * band of the wiphy, and a wiphy can hold the radios of several devices.
+ */
+static bool ath12k_mac_of_freq_limit_chan(struct ath12k_base *ab,
+					  u32 center_freq)
+{
+	const struct ieee80211_freq_range *limit;
+	u32 start = MHZ_TO_KHZ(center_freq - 10);
+	u32 end = MHZ_TO_KHZ(center_freq + 10);
+	int i;
+
+	if (!ab->n_of_freq_limits)
+		return true;
+
+	/* As in cfg80211: the 20 MHz channel has to fit in one range */
+	for (i = 0; i < ab->n_of_freq_limits; i++) {
+		limit = &ab->of_freq_limits[i];
+
+		if (start >= limit->start_freq_khz &&
+		    end <= limit->end_freq_khz)
+			return true;
+	}
+
+	return false;
+}
+
+/* Clip freq_low..freq_high (MHz) to what the limit leaves of it. Returns
+ * false if that is nothing.
+ */
+static bool ath12k_mac_of_freq_limit_range(struct ath12k_base *ab,
+					   u32 *freq_low, u32 *freq_high)
+{
+	const struct ieee80211_freq_range *limit;
+	u32 low = U32_MAX, high = 0, start, end;
+	int i;
+
+	if (!ab->n_of_freq_limits)
+		return true;
+
+	for (i = 0; i < ab->n_of_freq_limits; i++) {
+		limit = &ab->of_freq_limits[i];
+		start = max(*freq_low, KHZ_TO_MHZ(limit->start_freq_khz));
+		end = min(*freq_high, KHZ_TO_MHZ(limit->end_freq_khz));
+		if (start >= end)
+			continue;
+
+		low = min(low, start);
+		high = max(high, end);
+	}
+
+	if (low >= high)
+		return false;
+
+	*freq_low = low;
+	*freq_high = high;
+
+	return true;
+}
+
 void ath12k_mac_update_freq_range(struct ath12k *ar,
 				  u32 freq_low, u32 freq_high)
 {
 	if (!(freq_low && freq_high))
 		return;
 
+	if (!ath12k_mac_of_freq_limit_range(ar->ab, &freq_low, &freq_high))
+		return;
+
 	if (ar->freq_range.start_freq || ar->freq_range.end_freq) {
 		ar->freq_range.start_freq = min(ar->freq_range.start_freq,
 						MHZ_TO_KHZ(freq_low));
@@ -14384,6 +14448,12 @@ static void ath12k_mac_update_ch_list(struct ath12k *ar,
 {
 	int i;
 
+	for (i = 0; i < band->n_channels; i++) {
+		if (!ath12k_mac_of_freq_limit_chan(ar->ab,
+						   band->channels[i].center_freq))
+			band->channels[i].flags |= IEEE80211_CHAN_DISABLED;
+	}
+
 	if (!(freq_low && freq_high))
 		return;
 

-- 
2.43.0



