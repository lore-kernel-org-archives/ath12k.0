Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BD1606A32A
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 00:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rzfFRSRG;
	dkim=pass (2048-bit key) header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hZlOQ/Cp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kUiRnCWmbJt3diSdkrU+6dsUjAegRP7kNErsu1YSEDk=; b=rzfFRSRG9F3drEu6oqsc95orVq
	I0NY4aYPiWjqYPk6nSi5owCTr7vNNh9UFWlDRnlKY5t/SJchZx/mxdh7jS1vScyIfW88SfgXX6Gf2
	cSen2neloeWwodWVO6sUN4xLTaFm+ARnSkmC6S9gO5z+HhH0BAGvJ9Za/cj70Oy0OTARwP/f0if/x
	6M2arKUeI2/2FiQ35tyt/669JyDOYnGFOuxSl1VYz4LklyNEQx2KPS/k2hI0YR4jYvmTMuno2mf9s
	h0+hiep6mQWoZ7rgnKlUNfC7ThfAXCXEsota14p4Ae9i0xddwK5iqnzcFw50sCm/9feBwAEx2GDld
	Ek1meiCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhygo-00000001OGU-2MpU;
	Mon, 28 Dec 2026 00:34:14 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhygl-00000001OG7-128k
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 00:34:12 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so29236045e9.2
        for <ath12k@lists.infradead.org>; Sun, 27 Dec 2026 16:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fireburn-co-uk.20260707.gappssmtp.com; s=20260707; t=1798418049; x=1799022849; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUiRnCWmbJt3diSdkrU+6dsUjAegRP7kNErsu1YSEDk=;
        b=hZlOQ/CpKa+feHZ6YVgNmzpNoZ5ynL27o805+fiKSEcoJoB99n2+QyqkFKTd18RdNZ
         uxi14JDd2n/9FtCpOZuzL2vV4rw+/ZTLR6tY3vH+0qXpmUaWzbDWmaVb5hWzoKNUhzlK
         ywwdhH5ZM/y3AW3ImlrLHhqHg9ctUq9raJaYs99MQA3i/Zs+Lg6AEY5/OvIYxK4X/C1o
         k3EupQIGYYzbpVSeyRTSTqCxFx2+PXL0vmP/KmIxE7IRbR+sETFcY/lu15et5xzY9B+w
         YXYJ4xQJxLoy/eABxNB+PpURrOk9UCwaMxLUpHxNRA/5NPk1gqMg57kVk75z8wTtuFds
         9bDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798418049; x=1799022849;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUiRnCWmbJt3diSdkrU+6dsUjAegRP7kNErsu1YSEDk=;
        b=Q+sTOwMpBURi6dnQacuabcqtLXScTBBjuCH29OfL8VBeMAk5CJ+e/GpJQPXx2Sc8tF
         waN6L6PLC6RCMrAAoC617WWNWF0+2e6smiEO2ItKlVL9ZV3Jnbo6qPEnvGgpJ34O///I
         mcu14kwfRPfaNzlZL67cUz4Gr0kJh+GJa7DrIeUmwVShMTQgnLxdmZldUSyp3/saAoI1
         44RzwCB8ohBiKju97art/PGJBJhEIO+w8VWUKaPlrwzIJzHRuq9mn3PVzuMbPXkwuON9
         9IfshwRwFeHaOg2abdOmM8XHL95SZg7cy/i0+9tRPIun0o0jDBoObGiGFZrG720/NN7w
         shTw==
X-Gm-Message-State: AB4q+uGX1EuYedJcm59v0KtYFBDyaiRHjaKk7oD6h9URSIebuRxOAHH3
	tzh8oGoW3bOH81DxwD5BwpSyaNa2kUg4sEFCo4Xv+IUOTM0uz0o9UgVANMhwpZzYOQ==
X-Gm-Gg: AZFdTZcFSc4TqI8orVI7qUx1gPbz5W9EoQTbrrqVsxrJSlrD7BzaL5oVideu7hgvqCh
	5+fDRtSQ/TcEw3gznkZNLHn/juFO3DoAkqjT2S+kswXLoZsEE8qzvjPPKOj9OLH2W81YUqUEgZE
	ayYPX4ERglj/seKPR4LEm1+qcVwvfEuUcHgAc418D+CtOPCzEKl2FMV9p0wWqKQdeLEBgMfvk03
	YgUjETL64KoggUtj+A5NpzdF2e1gr89IXtv+yWLYacOExhmI//XqbyS4EQpXa10GAwvxUpCmJEL
	pouP9gEdAsEUJxoFEsVwI5GE1oZKVsVdZUIt/L5fdUV4i19wfkEjbwvatzatV9QXgQdFHuI3UPk
	KiNKMX6CqeqTwPoDjnbBXs8J4pqNw6u/yOjYRhehP0s43QKXKrQXSoZ2+MJVrn4bD6UHSqkm8Bz
	ePOF1pL0QdA2++c39sAQFiXXbDjeXENFPj5KFoiRnBgYzRPGzzm8uDRnDP6P+GqZLaAbwfcQlMV
	ooRq++e51AHXeE6+Ax+wSM2i1uE/tCz4G7WWhW8YAMiWmeYX3cK5TZBlBrt3hN3AHbf/QFDNrPi
	IDun3lGxlvflwoy7JaRcyHqxzBHibpobcXKGrWLP43ABDk16i8/AjmSWoYkKOD3wSavv8mj5k8U
	ANHNiHnbSRWP0O3nwv2uGZw==
X-Received: by 2002:a05:600c:c107:b0:4bd:ceae:96c1 with SMTP id 5b1f17b1804b1-4bdcf85bcfamr232023095e9.3.1798418049031;
        Sun, 27 Dec 2026 16:34:09 -0800 (PST)
Received: from axion.fireburn.co.uk ([2a01:4b00:d309:1c00:caf1:6b20:8531:818c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm33662206f8f.52.2026.12.27.16.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:34:07 -0800 (PST)
From: Mike Lothian <mike@fireburn.co.uk>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	baochen.qiang@oss.qualcomm.com,
	tvlad744@gmail.com,
	Mike Lothian <mike@fireburn.co.uk>
Subject: [PATCH ath-next RESEND] wifi: ath12k: wake the UMAC of WCN7850 before accessing its registers
Date: Mon, 28 Dec 2026 00:33:59 +0000
Message-ID: <20261228003359.3135784-1-mike@fireburn.co.uk>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_163411_362279_EB5354E3 
X-CRM114-Status: GOOD (  27.15  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_pci_read32() and ath12k_pci_write32() bring MHI to M0 before an
access, which only wakes the link. The UMAC may still be power collapsed.
An access to it is then a bus error in the target, on which the firmware
asserts:

  NOC_error_patch.c:294 NOC ERROR DETECTED

On a OnePlus 11 (SM8550) this happened in about one boot in 65, at the
first scan. The error registers saved in the firmware dumps hold the
address 0x4408c. That matches the TX bank register at 0xa4408c, which
ath12k_dp_tx_get_bank_profile() writes when the vdev is created.

Request the UMAC through the wake register and wait until the target
reports it awake, as hif_force_wake_request() of the vendor driver does.
That driver reads the state from 0x1e04040 and waits for the value 2. The
driver has had 0x4040 for this register, without using it. Reading that
offset returned all ones and the firmware crashed. The comments of the two
registers were also swapped.

Do this for WCN7850 only. QCC2072 shares its ops so far and may need the
same, but this is not tested there.

To test this, the bank register was written at random intervals, with and
without the wake. Without it the firmware crashed in 4 of 4 runs, within
105 writes once the intervals were up to 2 ms. With it there was no crash
in 41200 writes at intervals of up to 200 ms.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Assisted-by: Claude:claude-opus-5-6
---
Resent as plain text, as the lists rejected the first copy for its HTML.
The patch is unchanged.

The tests ran on a v7.3 based tree with board patches for the phone. On
ath-next this version is only build tested.

Vladyslav: your WCN7880 reports the same "NOC ERROR DETECTED" [1]. This
patch may not help there, as it does nothing before the firmware is up.
The failing address was in the RDDM dump here, in the error registers the
firmware saves, so a dump from your device may show what it accesses.

[1] https://lore.kernel.org/all/20261112110412.1941-1-tvlad744@gmail.com/

 drivers/net/wireless/ath/ath12k/pci.c       | 19 +++++++
 drivers/net/wireless/ath/ath12k/pci.h       | 14 ++++--
 drivers/net/wireless/ath/ath12k/wifi7/pci.c | 56 ++++++++++++++++++++-
 3 files changed, 85 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/pci.c b/drivers/net/wireless/ath/ath12k/pci.c
index d238603f6..4befaa239 100644
--- a/drivers/net/wireless/ath/ath12k/pci.c
+++ b/drivers/net/wireless/ath/ath12k/pci.c
@@ -1213,6 +1213,7 @@ u32 ath12k_pci_read32(struct ath12k_base *ab, u32 offset)
 {
 	struct ath12k_pci *ab_pci = ath12k_pci_priv(ab);
 	u32 val, window_start;
+	bool umac_awake = false;
 	int ret = 0;
 
 	/* for offset beyond BAR + 4K - 32, may
@@ -1222,6 +1223,11 @@ u32 ath12k_pci_read32(struct ath12k_base *ab, u32 offset)
 	    offset >= ACCESS_ALWAYS_OFF && ab_pci->pci_ops->wakeup)
 		ret = ab_pci->pci_ops->wakeup(ab);
 
+	if (test_bit(ATH12K_PCI_FLAG_INIT_DONE, &ab_pci->flags) &&
+	    (offset ^ ab_pci->reg_base->umac_base) < WINDOW_RANGE_MASK &&
+	    ab_pci->pci_ops->umac_wakeup && !ret)
+		umac_awake = ab_pci->pci_ops->umac_wakeup(ab);
+
 	if (offset < WINDOW_START) {
 		val = ioread32(ab->mem + offset);
 	} else {
@@ -1249,6 +1255,9 @@ u32 ath12k_pci_read32(struct ath12k_base *ab, u32 offset)
 		}
 	}
 
+	if (umac_awake)
+		ab_pci->pci_ops->umac_release(ab);
+
 	if (test_bit(ATH12K_PCI_FLAG_INIT_DONE, &ab_pci->flags) &&
 	    offset >= ACCESS_ALWAYS_OFF && ab_pci->pci_ops->release &&
 	    !ret)
@@ -1261,6 +1270,7 @@ void ath12k_pci_write32(struct ath12k_base *ab, u32 offset, u32 value)
 {
 	struct ath12k_pci *ab_pci = ath12k_pci_priv(ab);
 	u32 window_start;
+	bool umac_awake = false;
 	int ret = 0;
 
 	/* for offset beyond BAR + 4K - 32, may
@@ -1270,6 +1280,11 @@ void ath12k_pci_write32(struct ath12k_base *ab, u32 offset, u32 value)
 	    offset >= ACCESS_ALWAYS_OFF && ab_pci->pci_ops->wakeup)
 		ret = ab_pci->pci_ops->wakeup(ab);
 
+	if (test_bit(ATH12K_PCI_FLAG_INIT_DONE, &ab_pci->flags) &&
+	    (offset ^ ab_pci->reg_base->umac_base) < WINDOW_RANGE_MASK &&
+	    ab_pci->pci_ops->umac_wakeup && !ret)
+		umac_awake = ab_pci->pci_ops->umac_wakeup(ab);
+
 	if (offset < WINDOW_START) {
 		iowrite32(value, ab->mem + offset);
 	} else {
@@ -1297,6 +1312,9 @@ void ath12k_pci_write32(struct ath12k_base *ab, u32 offset, u32 value)
 		}
 	}
 
+	if (umac_awake)
+		ab_pci->pci_ops->umac_release(ab);
+
 	if (test_bit(ATH12K_PCI_FLAG_INIT_DONE, &ab_pci->flags) &&
 	    offset >= ACCESS_ALWAYS_OFF && ab_pci->pci_ops->release &&
 	    !ret)
@@ -1609,6 +1627,7 @@ static int ath12k_pci_probe(struct pci_dev *pdev,
 	ab->fw_mode = ATH12K_QMI_FIRMWARE_MODE_NORMAL;
 	pci_set_drvdata(pdev, ab);
 	spin_lock_init(&ab_pci->window_lock);
+	spin_lock_init(&ab_pci->umac_wake_lock);
 
 	ret = ath12k_pci_claim(ab_pci, pdev);
 	if (ret) {
diff --git a/drivers/net/wireless/ath/ath12k/pci.h b/drivers/net/wireless/ath/ath12k/pci.h
index 70952a52a..0cad787a5 100644
--- a/drivers/net/wireless/ath/ath12k/pci.h
+++ b/drivers/net/wireless/ath/ath12k/pci.h
@@ -20,10 +20,11 @@
 #define PCIE_Q6_COOKIE_ADDR			0x01f80500
 #define PCIE_Q6_COOKIE_DATA			0xc0000000
 
-/* register to wake the UMAC from power collapse */
-#define PCIE_SCRATCH_0_SOC_PCIE_REG		0x4040
-
 /* register used for handshake mechanism to validate UMAC is awake */
+#define PCIE_SCRATCH_0_SOC_PCIE_REG		0x01e04040
+#define PCIE_SCRATCH_0_UMAC_AWAKE		2
+
+/* register to wake the UMAC from power collapse */
 #define PCIE_SOC_WAKE_PCIE_LOCAL_REG		0x3004
 
 #define PCIE_PCIE_PARF_LTSSM			0x1e081b0
@@ -105,6 +106,9 @@ enum ath12k_pci_flags {
 struct ath12k_pci_ops {
 	int (*wakeup)(struct ath12k_base *ab);
 	void (*release)(struct ath12k_base *ab);
+	/* true if the UMAC is held awake and has to be released */
+	bool (*umac_wakeup)(struct ath12k_base *ab);
+	void (*umac_release)(struct ath12k_base *ab);
 };
 
 struct ath12k_pci_device_family_ops {
@@ -135,6 +139,10 @@ struct ath12k_pci {
 	/* protects register_window above */
 	spinlock_t window_lock;
 
+	/* protects umac_wake_count and the wake register */
+	spinlock_t umac_wake_lock;
+	unsigned int umac_wake_count;
+
 	/* enum ath12k_pci_flags */
 	unsigned long flags;
 	u16 link_ctl;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/pci.c b/drivers/net/wireless/ath/ath12k/wifi7/pci.c
index 6dc674e04..686721743 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/pci.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/pci.c
@@ -4,11 +4,13 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <linux/iopoll.h>
 #include <linux/pci.h>
 
 #include "../pci.h"
 #include "pci.h"
 #include "../core.h"
+#include "../debug.h"
 #include "../hif.h"
 #include "../mhi.h"
 #include "hw.h"
@@ -28,6 +30,9 @@
 #define TCSR_SOC_HW_VERSION_MAJOR_MASK	GENMASK(11, 8)
 #define TCSR_SOC_HW_VERSION_MINOR_MASK	GENMASK(7, 4)
 
+#define ATH12K_PCI_UMAC_WAKE_POLL_US	50
+#define ATH12K_PCI_UMAC_WAKE_TIMEOUT_US	(60 * USEC_PER_MSEC)
+
 static const struct pci_device_id ath12k_wifi7_pci_id_table[] = {
 	{ PCI_VDEVICE(QCOM, QCN9274_DEVICE_ID) },
 	{ PCI_VDEVICE(QCOM, WCN7850_DEVICE_ID) },
@@ -56,9 +61,58 @@ static void ath12k_wifi7_pci_bus_release(struct ath12k_base *ab)
 	mhi_device_put(ab_pci->mhi_ctrl->mhi_dev);
 }
 
+/* M0 only covers the link. An access to a power collapsed UMAC is a bus error
+ * in the target, on which the firmware asserts.
+ */
+static bool ath12k_wifi7_pci_umac_wake_up(struct ath12k_base *ab)
+{
+	struct ath12k_pci *ab_pci = ath12k_pci_priv(ab);
+	u32 val;
+
+	/* The handshake needs running firmware. */
+	if (!test_bit(ATH12K_FLAG_QMI_FW_READY_COMPLETE, &ab->dev_flags) ||
+	    test_bit(ATH12K_FLAG_RECOVERY, &ab->dev_flags) ||
+	    test_bit(ATH12K_FLAG_CRASH_FLUSH, &ab->dev_flags))
+		return false;
+
+	spin_lock_bh(&ab_pci->umac_wake_lock);
+	if (!ab_pci->umac_wake_count++)
+		iowrite32(1, ab->mem + PCIE_SOC_WAKE_PCIE_LOCAL_REG);
+	spin_unlock_bh(&ab_pci->umac_wake_lock);
+
+	if (read_poll_timeout_atomic(ath12k_pci_read32, val,
+				     val == PCIE_SCRATCH_0_UMAC_AWAKE,
+				     ATH12K_PCI_UMAC_WAKE_POLL_US,
+				     ATH12K_PCI_UMAC_WAKE_TIMEOUT_US, false,
+				     ab, PCIE_SCRATCH_0_SOC_PCIE_REG))
+		ath12k_warn(ab, "timed out waking the UMAC\n");
+
+	return true;
+}
+
+static void ath12k_wifi7_pci_umac_release(struct ath12k_base *ab)
+{
+	struct ath12k_pci *ab_pci = ath12k_pci_priv(ab);
+
+	spin_lock_bh(&ab_pci->umac_wake_lock);
+	if (!--ab_pci->umac_wake_count) {
+		/* flush the posted access before the UMAC may sleep again */
+		ioread32(ab->mem + PCIE_SOC_WAKE_PCIE_LOCAL_REG);
+		iowrite32(0, ab->mem + PCIE_SOC_WAKE_PCIE_LOCAL_REG);
+	}
+	spin_unlock_bh(&ab_pci->umac_wake_lock);
+}
+
 static const struct ath12k_pci_ops ath12k_wifi7_pci_ops_wcn7850 = {
 	.wakeup = ath12k_wifi7_pci_bus_wake_up,
 	.release = ath12k_wifi7_pci_bus_release,
+	.umac_wakeup = ath12k_wifi7_pci_umac_wake_up,
+	.umac_release = ath12k_wifi7_pci_umac_release,
+};
+
+static const struct ath12k_pci_ops ath12k_wifi7_pci_ops_qcc2072 = {
+	.wakeup = ath12k_wifi7_pci_bus_wake_up,
+	.release = ath12k_wifi7_pci_bus_release,
 };
 
 static
@@ -143,7 +197,7 @@ static int ath12k_wifi7_pci_probe(struct pci_dev *pdev,
 		ab->id.bdf_search = ATH12K_BDF_SEARCH_BUS_AND_BOARD;
 		ab->msi.config = &ath12k_msi_config[ATH12K_MSI_CONFIG_PCI];
 		ab->static_window_map = false;
-		ab_pci->pci_ops = &ath12k_wifi7_pci_ops_wcn7850;
+		ab_pci->pci_ops = &ath12k_wifi7_pci_ops_qcc2072;
 		ab_pci->window_reg_addr = WINDOW_REG_ADDRESS_QCC2072;
 		ab->target_mem_mode = ATH12K_QMI_MEMORY_MODE_DEFAULT;
 		/* there is only one version till now */

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.98.0


