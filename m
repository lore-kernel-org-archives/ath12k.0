Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDE3606A69C
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 02:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1p3s6lRU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzCkup4N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3rcVEYkpvtt1aDH62FFESUyxFdlrzxduLd56mAIh3QE=; b=1p3s6lRUprYqEfWsXHXNSrr2Zf
	zXwuPyxIqP/5FEjmFiM9QECpElLMXyRta5IvGEAbGTQbm8mFfX3ZtUqFgt4kPfzvxUKaOQVwVkayO
	AdUtW/SSHoXfUHDxLuzl7ggxxYzotlYwS4WpVPhWBLHiu/JUcoHZwBFDbNH3ksWCqIUdHaIerkoaR
	TvmtcuE03nBGVWXxh7zQ/Uuj+vx+Z6gndy9U01t2CeJPK60yJqbg2A5oS0iH8CY7PC4oC8X9g3cro
	NPqhs2tft+FRImL5DsrR69jz5b+nrvE9g3HMiiTV0FRPwM67J4gQ7Ca7xdp4QnSnmiDt9w/5TTQHE
	9pR2xbzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBoB-0000000Bwtr-3kr0;
	Wed, 23 Dec 2026 02:10:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBo9-0000000Bwth-3WVt
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 02:10:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 31F8461906;
	Wed, 23 Dec 2026 02:10:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797991823;
	b=EbGohE1mUk0IufDc0q5YtOoHKOdR9RD1xYTbPcxgA1ZhBczhvwV/C4oMg9QBWXtssChY
	 vBp06Xdkryq4goGoo8m3tBYU/r6LztKOg1FuyFLGeajh6Fd3l47Hnx8E0whbOh3aPCTWk
	 A680dPfKCv6u/DkqwNj4ZLOGCa0t+XiOH1jpn1n1kTi0Vkth92a7e9n+SEubTBnXUxNXw
	 CL3wFnxTWkClO4Uw+uZQJwfXQqoGAnlOdjWj6+5z5cDlp3wlXWlP1RrQqm6VZn7NueEpI
	 AoNwKbvtQxGKGK1qNIHwtSHgh5N3AEC/aLXGLayHPomJl3yBZTOMzZBzwQhI0Y+mQmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797991823;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3rcVEYkpvtt1aDH62FFESUyxFdlrzxduLd56mAIh3QE=;
	b=dYyGcjYlWUoKK9/kO3EiZ+GmUk2E91ysYyu8y0D27d6mmpwlx29vbyZizMPzNr9/u6+n
	 RrltRrQRng3tqv8jah0Jd5owbEEJiTuUIAeYV0wWEqyin20IK21AOSK+feUSbv+SK5tZR
	 XlVyquKRHGAokjDMNd3UlUCL+OuX5w656Qm7gkLCIUTw8WPOtEpic5Toph4Rh7Iop0sh8
	 v1xHQTLhdc4ERCAwNPqYQUSH9xw+Sxh3HGiruVD1BIoVXEfhwzUAebmOZqUvdX3IVMw0+
	 a8Ovj2SBLPYgNwcav60Uvg9OvzPnXJPXC05sueaql6oTlnWQbDxjcSpHHw+OufA1Jzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 336351F000D9;
	Wed, 23 Dec 2026 02:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991823;
	bh=3rcVEYkpvtt1aDH62FFESUyxFdlrzxduLd56mAIh3QE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lzCkup4NolKOZdQ9Sxjw766XCA6hktnhJmLcr7dtc3gIkUslPS5FiL1x06ILogg+F
	 Yw/K68QYThzJLl/d65c6OlRT1HydLte3Oua0vjLFXOXFKAd2VLmJNP3KO09YVwuizy
	 cUhkJR2Fwp7do7AJwmvCROe67gf5uhRur3k/mUCe0bzqJJFQV6XjdwmZOXYmwcHUO/
	 xu+CpUt6xyZtk6TZcSKuxPWp05EHKCfC1YeC7ZkZQ3WPZpa6TiZLvgrBWfgBz2dDoz
	 A9wjUumvv4+x4HbdBKnAlZ/1LcgZpDYsnDmFigKleCqkBHNs/9jKjJ2qVOgJydVHEZ
	 mT1UkXEAt6yZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 87CE056CCA;
	Wed, 23 Dec 2026 02:10:22 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 20:10:22 -0600
Subject: [PATCH ath-next] wifi: ath12k: spread the PCI DP ring interrupts
 over the CPUs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-b4-ath12k-pci-dp-irq-affinity-v1-1-5bb24dd566cb@gmail.com>
X-B4-Tracking: v=1; b=H4sIAI4tK2sC/yXMSw4CIRCE4atMem0nAz4WXsW4gKZwWhNEQDNmM
 ncXdfmnUt9CFUVR6TgsVPDSqvfUw2wGksmlC1hDb7KjPRhrR/Y7dm0y9sZZlENmLQ92MWrS9mb
 sRYLzW0AidSMXRJ1//on6jxPmRuf/Up/+Cmlfntb1A00OTKiLAAAA
X-Change-ID: 20261220-b4-ath12k-pci-dp-irq-affinity-e5ccdab3eecf
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Julius Bairaktaris <julius@bairaktaris.de>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797991822; l=7286;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=TXZPPsvoE3VjLkincF02MKjxcR6udaifbbYm+0W0I/E=;
 b=G3Ezcn9Ul7a5dkAX7NC7Owhy1990u7D55G8/KUUOHuzaH5J2MNH3enjpgwGOc6PL0/D8Aw2/w
 r1nhFJxiJvHCATaU1xZHgzhGxrCKcrHmfSiENF9ui2BAlXNEEl5p+rC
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
X-Spam-Status: No, score=-23.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

When a PCI device gets its full set of MSI vectors, ath12k gives each
of the first DP interrupt groups a vector of its own (8 DP vectors in
ath12k_msi_config[]), but leaves their affinity at the default. Where
the MSI controller can move them, every REO destination ring and TX
completion ring interrupt, with the NAPI poll behind it, then runs on
one CPU, and the spread the hardware gives received frames over the
four REO rings is lost before the stack sees them.

Place each REO destination ring interrupt on its own CPU and each TX
completion ring interrupt on the CPU after its ring number. Only the
groups with a vector of their own are placed: the monitor destination
groups share the vectors of the first TX completion groups and follow
them, and with a single shared MSI vector nothing changes. The
affinity hint is cleared before the interrupt is freed, as free_irq()
expects; see
commit b43b1e2c52db ("wifi: ath12k: Clear affinity hint before calling
ath12k_pci_free_irq() in error path").

This is for MSI controllers that can set the affinity. Those that
cannot are covered by
commit 74e1a4762c79 ("wifi: ath12k: enable threaded NAPI when DP IRQ
affinity is unavailable").

On an IPQ9574 board (four CPUs) with three QCN9274, all 24 DP vectors
counted on CPU0 before. With this, each card's eight vectors sit on
CPUs 1, 2, 3, 0 (TX completion rings 0-3) and 0, 1, 2, 3 (REO rings
0-3). A 2-stream 320 MHz station sending TCP to the AP itself went
from 2.79 Gbit/s, with one CPU saturated, to 3.02-3.67 Gbit/s (median
3.12 of seven runs), and the AP's transmit from 1.33 to 1.45-1.89
Gbit/s (median 1.75 of six).

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.4.1-00199-QCAHKSWPL_SILICONZ-1
Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
This has been public since 2026-11-14 as an OpenWrt mac80211 patch,
https://github.com/openwrt/openwrt/pull/26707, and the test board has
run it since that day. It is the ath12k twin of Julius Bairaktaris's
ath11k patch in OpenWrt, https://github.com/openwrt/openwrt/pull/26253,
with the same placement. I found his ath11k patch nowhere on the list;
his ath10k one is there, "wifi: ath10k: spread the PCI copy engine
interrupts over the CPUs" (ath-next v2 2/2, 2026-11-21).

The test board is an IPQ9574 (four Cortex-A73) with three QCN9274
hw2.0 on PCIe, running OpenWrt with Linux 6.18 and ath12k from
backports 7.2. There the multi-MSI flag still sits in ab_pci->flags;
on ath-next it is ATH12K_FLAG_MULTI_MSI_VECTORS in ab->dev_flags, and
ab->irq_num[] is set after request_irq(), so the placement call comes
after that line. Otherwise the code is the tested one. On ath-next it
is compile-tested only (x86_64, W=1).

Placement with the patch, from /proc/irq/*/smp_affinity_list (DP
vector and CPU; the same on all three cards, and after a reboot):

  8:1  9:2  10:3  11:0  12:0  13:1  14:2  15:3

Interrupts on the 6 GHz card over one 12 s upload (deltas):

  vector   cpu0   cpu1   cpu2   cpu3
       8      8  46274      0      4
       9      0      0    688      0
      10      0      0      0   1142
      11   1586     21      0      0
      12   2256    422      1      0
      13      0   1637      0      0
      14      0     91   1097      0
      15      0     55      0    871

Throughput: 6 GHz, 320 MHz, a 2-stream Wi-Fi 7 station about 1.5 m
away, iperf3 TCP with 4 streams against the AP itself, in Gbit/s.

                  AP receive                AP transmit
  before          2.79, one CPU saturated   1.33
  with the patch  3.02-3.67, median 3.12    1.45-1.89, median 1.75
                  of 7 runs                 of 6 runs

Run-to-run spread on this bench is about 15%. At 80 MHz, where the
CPU is not the limit, nothing changes (about 0.65 Gbit/s down and
1.05 up, before and after). Two other placements of the TX
completion rings, set at runtime (ring n on CPU n, and on CPU n+2),
measured no better.

Those figures are from firmware WLAN.WBE.1.4.1-00199. The board has
run the patch with WLAN.WBE.1.6-01243 since late November; read on
2026-12-20 after 30 hours in service, every card's vectors had the
placement above, with nearly all of their interrupts on the CPU it
gives.

Julius's ath11k patch places the vectors of the access point chips
only, through a hw_params flag, and leaves the client chips at the
default so that battery-powered devices wake fewer CPUs. This one
places them on every PCI device that gets the full MSI set, which
includes WCN7850 and QCC2072; I could test only the QCN9274. If the
client chips should keep the default, I will add a flag like his in a
v2. The IPCI path in pcic.c (QCN6432) is not changed; it shares
ath12k_pci_free_ext_irq(), where clearing a hint that was never set
does nothing.

The change, this message and the test were written with Claude, an AI
coding assistant.
---
 drivers/net/wireless/ath/ath12k/pci.c | 33 +++++++++++++++++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/pci.c b/drivers/net/wireless/ath/ath12k/pci.c
index d238603f60753..c948ff7d0af04 100644
--- a/drivers/net/wireless/ath/ath12k/pci.c
+++ b/drivers/net/wireless/ath/ath12k/pci.c
@@ -354,8 +354,12 @@ void ath12k_pci_free_ext_irq(struct ath12k_base *ab, int num_ext_irq_grp)
 		if (!irq_grp->napi_ndev)
 			continue;
 
-		for (j = 0; j < irq_grp->num_irq; j++)
-			free_irq(ab->irq_num[irq_grp->irqs[j]], irq_grp);
+		for (j = 0; j < irq_grp->num_irq; j++) {
+			int irq = ab->irq_num[irq_grp->irqs[j]];
+
+			irq_update_affinity_hint(irq, NULL);
+			free_irq(irq, irq_grp);
+		}
 
 		netif_napi_del(&irq_grp->napi);
 		free_netdev(irq_grp->napi_ndev);
@@ -562,6 +566,27 @@ irqreturn_t ath12k_pci_ext_interrupt_handler(int irq, void *arg)
 	return IRQ_HANDLED;
 }
 
+static void ath12k_pci_ext_irq_set_affinity(struct ath12k_base *ab,
+					    int grp_id, int irq)
+{
+	const struct ath12k_hw_ring_mask *ring_mask = ab->hw_params->ring_mask;
+	unsigned int cpu;
+
+	/* Put each REO destination ring, over which the hardware hashes
+	 * the received frames, on its own CPU, and each TX completion ring
+	 * on the CPU after its number.
+	 */
+	if (ring_mask->rx[grp_id])
+		cpu = __ffs(ring_mask->rx[grp_id]);
+	else if (ring_mask->tx[grp_id])
+		cpu = __ffs(ring_mask->tx[grp_id]) + 1;
+	else
+		return;
+
+	cpu = cpumask_local_spread(cpu, dev_to_node(ab->dev));
+	irq_set_affinity_and_hint(irq, cpumask_of(cpu));
+}
+
 static int ath12k_pci_ext_irq_config(struct ath12k_base *ab)
 {
 	struct ath12k_pci *ab_pci = ath12k_pci_priv(ab);
@@ -640,6 +665,10 @@ static int ath12k_pci_ext_irq_config(struct ath12k_base *ab)
 			}
 
 			ab->irq_num[irq_idx] = irq;
+
+			if (test_bit(ATH12K_FLAG_MULTI_MSI_VECTORS,
+				     &ab->dev_flags) && i < num_vectors)
+				ath12k_pci_ext_irq_set_affinity(ab, i, irq);
 		}
 		ath12k_pci_ext_grp_disable(irq_grp);
 	}

---
base-commit: 6c17058df51333bde765894cdb421862187d8c9d
change-id: 20261220-b4-ath12k-pci-dp-irq-affinity-e5ccdab3eecf

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>



