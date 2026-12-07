Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76790606A32F
	for <ath12k@archiver.kernel.org>; Mon,  7 Dec 2026 21:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XcwAEkrD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CslvbKEV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GINDbpOsTS2DXoi8ohLkz7WDN2LXkpiidG+TP7Nfr9U=; b=XcwAEkrDlAiEnTg7lrP7qCfSuT
	Gf5QBP8di65mj9j4ZJ+xPgt262iUH7vlNwKWDyaHDG+2hpjCi/DAekivcN5oZGKVZPJjtiEg7BalZ
	hlskLJmAxcBDahO8nQ1U9LCaXjMG9m57X9zBZk4y4iXU3rwR+O9o3QgTKnRi89WIDP2AODhTrGUuY
	1AIPazwdYTqI5210bWDO8jeIXnca++MnK4KGGF4ZPRUr0X2gqzcauFi8tFcixKm9oOQPzXoY3z5Zx
	TJc1AOUY7ZyeXezSdhgKYI/bsweZLUs3UqypDER6Cn8viTPUP1O8y2hOmaiU1et7KMS5+HUoXbSQl
	v5JnL9og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagNe-00000007TR5-0yBM;
	Mon, 07 Dec 2026 21:36:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagNX-00000007TQC-2Vik
	for ath12k@lists.infradead.org;
	Mon, 07 Dec 2026 21:36:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 97BCF62385;
	Mon,  7 Dec 2026 21:36:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796679370;
	b=Spc5FsvRfmqy+vm0aT3HvFwTUdwePmUZorGchlo6OeuekxuDqLjPDyj8vktnnl2ngNhC
	 nbpkhTBSKlhBVxob6yjb0XHXoW8ry/JhI5Jdmx7QhN1XZUpMCwhqHzV0Pm0o1rNHTPKND
	 Zcz4x3i+vpw9/WY1WB5o/+K9Tvfs3R8GdWHdMJSM8qGJtQYtI02Fly0vyW21rYwLdap9v
	 j687QhXJpFIEh8YjYDVa6S0ck5BaDSMcKENptg1fd9cLzfzi2LAuM/kh402fnwBqmwM5u
	 bJZGYQyjOj7yn6RLleyyjRUjJhdXc339Yvkk6CEfBWuNDpEayocEelTtYah2LfhlnCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796679370;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GINDbpOsTS2DXoi8ohLkz7WDN2LXkpiidG+TP7Nfr9U=;
	b=uv3zY3jr0RtL+KfojbnuSn9tlNq/j5Gn+m2XQ/83+Bqt94MtX9xQ5xen7uJ8YC7Dd1pp
	 X4iOugsF7r8alRN9+PawJQ9sct+aEzSJkD8C2NhwG7FtKcvvpjHRD2Mkth1vufrGfUXe9
	 LLgZ0XZZxQu/Abo0ga0wh1Wv4R5RlXnzoZm2rbL0sodq+LxS9mHI6Bnp00EeQ8WI7dJ4R
	 t3y/rQiafHK1+jSSjiIbjsIUWEs7t3B5/+9Qf6yVU3Jw5sfoldZ+WXfMowLNkFX6K74PL
	 gKmFjvb72kRZ/h1ZuIyQAfFvNqNnXUHbASplihqWxJ3IKGdzkBTI1FXHpruf64eSy5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C97371F00936;
	Mon,  7 Dec 2026 21:36:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679370;
	bh=GINDbpOsTS2DXoi8ohLkz7WDN2LXkpiidG+TP7Nfr9U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CslvbKEVIShbahqCdBd7jcguFPPe/vKwQBF4YzC1vytj5T5bTPoHuwCC8C0uyCqxg
	 T4tUjITs1sdb3IjiRNyZjMCpl/xGaXB7US3fZFHsuria9jNI63Y+fL8kVgD6aeGUlm
	 xquo8O+hAz0Nd6MSzqVT5i6QsmGKMfye1MF8VFsmFl6mlMSfJ6UMbJFZ48hRs3X4v9
	 1ZIp9imd3jK/ccRuCZysUCPIfbeywH9f2IvkFRIzNSOtzBPpxBPqkclG891Xkyoxz4
	 ebg2b1SKi/N6l3kTA80C8NM1KpK++6xFeUa7CHMTAcP+G9J5uNRKF2t5t7GUbRVsBK
	 FDvwyKAS6+RBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D70350F20;
	Mon,  7 Dec 2026 21:36:09 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 15:36:09 -0600
Subject: [PATCH ath-next] wifi: ath12k: open one WMI endpoint for the
 single-MAC QCN9274 firmware
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-ath12k-single-mac-wmi-ep-v1-1-1b6bc3532aa5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMgmF2sC/yWM0Q6CMBAEf4Xcs5e0NSHirxgfSlngVCppq5IQ/
 p1T922ymVkpIwkynauVEt6S5RkV7KGiMPo4gKVTJmdcbXXsy2jdnbPE4QGefODPJIyZa5jjqW9
 a6xtDqs8JvSy/9IXU4oil0PX/5Fd7QyjfMm3bDtCjvgGGAAAA
X-Change-ID: 20261111-ath12k-single-mac-wmi-ep-6e038f9b1a90
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796679369; l=4594;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=DHbPHmcoVQh8J+71jzmC2Czl1FUfRq+IEaLrX5KbF2I=;
 b=XTfXRnB5JKKb2hmuPBcMdagF7qHTGyA3dlo436wYs6C2InS4rxcc0WxqqER3rhsvNaA78eq7G
 W8+cXIz+6FVCF4u1fWXNTRvwACEvVKctj5nmbTB4i1xXAxRCNTmNZIq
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

ath12k_htc_init() sizes the WMI endpoints from the preferred hardware
mode, which is not known yet when it runs, so QCN9274 hw2.0 falls back to
hw_params->max_radios, which is two. When ath12k_mhi_register() has
loaded the single-MAC firmware image (the OTP board ID is unset, or has
no dual-MAC bit), that firmware offers no WMI MAC1 service and the core
fails to start:

  HTC Service WMI MAC1 connect request failed: 0x1)
  failed to connect to WMI CONTROL service status: -71
  failed to start core: -110

Seen on the Arista C-460, whose three single-band QCN9224 radios
(17cb:1109) have an unset OTP board ID. The same was reported for the
Wallys DR9574.

Remember which image ath12k_mhi_register() chose, and open a single WMI
endpoint when it is the single-MAC one.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.4.1-00199-QCAHKSWPL_SILICONZ-1

Fixes: af9bc78d14fb ("wifi: ath12k: Read board id to support split-PHY QCN9274")
Link: https://bugzilla.kernel.org/show_bug.cgi?id=221550
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
The Arista C-460 (IPQ9574) has three single-band QCN9224 radios whose
OTP board ID is unset. ath12k therefore loads the single-MAC firmware
image, then asks that firmware for a second WMI service it does not
have, and the core fails to start. This opens one WMI endpoint in that
case.

Tested on the C-460 with OpenWrt (Linux 6.18, ath12k from backports
7.2, carrying the same change): with WLAN.WBE.1.4.1-00199 all three
radios start, run APs on 2.4, 5 and 6 GHz that other APs hear, scan,
and come through a simulated radar channel switch. On ath-next the
patch is compile-tested (W=1, x86_64).

A separate problem on the same cards, not addressed here: linux-firmware's
WLAN.WBE.1.6-01243 starts only when the kernel can give it its 28 MiB
HOST_DDR block in one piece (the C-460 reserves 512 MiB of CMA for it). When
the block arrives in pieces the firmware asserts in platform_allocram.c and
drops into its crash-dump state (RDDM) right after WMI init, with or without
this patch, as was also reported for the Wallys DR9574. With the block in
one piece all three radios start with this patch on WBE.1.6-01243 as well.
WLAN.WBE.1.4.1-00199 does not need the contiguous block.

The change, the message and the tests were written with Claude, an AI
coding assistant.
---
 drivers/net/wireless/ath/ath12k/core.h | 2 ++
 drivers/net/wireless/ath/ath12k/htc.c  | 9 ++++++++-
 drivers/net/wireless/ath/ath12k/mhi.c  | 2 ++
 3 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 56b509841126f..4d10e606812c2 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -1154,6 +1154,8 @@ struct ath12k_base {
 	struct ath12k_hw_group *ag;
 	struct ath12k_wsi_info wsi_info;
 	enum ath12k_qmi_firmware_mode fw_mode;
+	/* the MHI firmware image chosen is the dual-MAC one */
+	bool dualmac;
 	struct ath12k_ftm_event_obj ftm_event_obj;
 	bool hw_group_ref;
 
diff --git a/drivers/net/wireless/ath/ath12k/htc.c b/drivers/net/wireless/ath/ath12k/htc.c
index a9241d290534a..56dcfccb4ee53 100644
--- a/drivers/net/wireless/ath/ath12k/htc.c
+++ b/drivers/net/wireless/ath/ath12k/htc.c
@@ -774,7 +774,14 @@ int ath12k_htc_init(struct ath12k_base *ab)
 		htc->wmi_ep_count = 3;
 		break;
 	default:
-		htc->wmi_ep_count = ab->hw_params->max_radios;
+		/* The hardware mode is not known yet. A QCN9274 hw2.0 running
+		 * the single-MAC firmware image offers no WMI MAC1 service, so
+		 * asking for max_radios endpoints fails the whole start-up.
+		 */
+		if (ab->hw_rev == ATH12K_HW_QCN9274_HW20 && !ab->dualmac)
+			htc->wmi_ep_count = 1;
+		else
+			htc->wmi_ep_count = ab->hw_params->max_radios;
 		break;
 	}
 
diff --git a/drivers/net/wireless/ath/ath12k/mhi.c b/drivers/net/wireless/ath/ath12k/mhi.c
index 90b7774ae6e8c..1de8d978c02ea 100644
--- a/drivers/net/wireless/ath/ath12k/mhi.c
+++ b/drivers/net/wireless/ath/ath12k/mhi.c
@@ -220,6 +220,8 @@ int ath12k_mhi_register(struct ath12k_pci *ab_pci)
 		}
 	}
 
+	ab->dualmac = dualmac;
+
 	if (!ab->hw_params->fw.unified_fw_image && dualmac) {
 		if (ab->fw.amss_dualmac_data && ab->fw.amss_dualmac_len > 0) {
 			/* use MHI firmware file from firmware-N.bin */

---
base-commit: 5a8133e555325daad4cb4638887a5dc55e9e7ed8
change-id: 20261111-ath12k-single-mac-wmi-ep-6e038f9b1a90

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>



