Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCE3606A335
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 18:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gDbR46yO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/qgT6QW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/yW4yWIf2GrkMHaYKZihqtizZVrfoQW6HQp9pQmt3LQ=; b=gDbR46yOtgyagsc7c7E/c/ErV+
	7iCJPgQJu3f6L/MBgubExi9aaFSrdaqGlyD7rDsQ096q9/fStIWSgyHutnQZxWWSqzeBWUAgDWU3u
	G0KdybdBWutKjkpZ2CYuEuLbZ77SeTSbquVThgyM4pHwJxBTme7Zw70WIwZDs7R1blK8pR2bDk7AX
	JnVq5ETdM7RxY8FlB3wdmyDbyf8S667jpS5lYxmdHfAt0YTKS7aJvZkqCzfS4f6Vl27z5IbBtBck/
	7liyw+laZ9AVWs/M6Pyo4pO8n6OaKV6hXGpvmI1vfVgswf+3cKriDpFnQLOONaQHR1zsQjmZcyLTl
	FBEnUOXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiVB-0000000GF4Z-0HIS;
	Thu, 10 Dec 2026 18:04:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiV9-0000000GF1K-2ILT
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 18:04:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 02EC161403;
	Thu, 10 Dec 2026 18:04:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796925858;
	b=Mb1ez0u6vhFRPteSOj5+254iIJ8ldq21mxcCYEY56mG0xUTGovoys9ADkuuAWNHeEs9h
	 cmlmVk4icMV1dApt+64DLbUbnSyugk86Cd52XNIM/H/JswGrdlIpeGF4/OWmXPHI9Wc9f
	 XfFLlr9LfkOpT3s925QORwAqfMldAMMSEfZU5FJSO5ngvZsQuEU/zpcpAVsFyA0jSpRD1
	 XbTOnIbcfCsgaZlu5oQ+7dx8krUT2+Xy59jtQ/g837HLL/x/QUpqktQduYxlzswuHj+z/
	 i6szjUQa23f6F/lAYBoWuGC21ep4kAXfFKNosIzwNRUku5vxBTWAfyqZDa5lUppD39w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925858;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/yW4yWIf2GrkMHaYKZihqtizZVrfoQW6HQp9pQmt3LQ=;
	b=2+lXEKlc2Hf893aznOiTBohMpARUJ7ugNMdZvTIYQu3J+hgSVn5UPJQv8SnSm11LHBny
	 Vda4p6gw6Sl5FeufPrWlf7MupJRs42YNigMVKty4vAxiGUDmIiSkYy78BvYzBkQocUmRh
	 /5J6MWXvZ10osGwOEl2LgEThkCYPCYRHcfrDb4lnhcFUz/rokDAel24JqkXhkiD17RlmZ
	 WzMEdIfUvwaG2MzUFGYSeMwOzQwN6hoP+jy5MavdC8sHLiwUozFFC1WRi9NIacm2OtzEF
	 cAKqzoHa2vyISUDcqRdayIFBWABgd8qDHU0IUfWNrPc2K9gaKEyn0CSIb7pnui2MOtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B5181F00936;
	Thu, 10 Dec 2026 18:04:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925858;
	bh=/yW4yWIf2GrkMHaYKZihqtizZVrfoQW6HQp9pQmt3LQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H/qgT6QWwB5Rrf2FRa0iT812owUPrl4cBvL0ussXr6OQe0apsHM9xvqTFtuUgIEtN
	 GOj89rIcVyliWgU8K/3PWovcYa0dJakUebeD+uACBXP/uH1Mw3Aix8cj/dymTsOJ1l
	 6ZRSrEyYZyKWOp42ZiWYwqJH9Rn/W+hr5aiKxYTqK6WdHgUFRfR/WgDthFcvsCQyge
	 pJq3PW8hh7SDTQiQxFyBsEfvVhkcyJBrF3huAbpQ9Odg5WSqLxr92ju/bBGQZqr2jy
	 MDiugmWm1yOA3ATCqftUjPx0zfHFHKJ9JXSmIBEHtzu8VHiS075wy9sRQ0ADI0exPS
	 u7NDhcyGmcpGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 90ABF52250;
	Thu, 10 Dec 2026 18:04:17 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 12:04:18 -0600
Subject: [PATCH ath-next 2/2] wifi: ath12k: do not reap the CE rings after
 a failed recovery
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-ath12k-failed-recovery-v1-2-397dbb30dd20@gmail.com>
References: <20261210-b4-ath12k-failed-recovery-v1-0-397dbb30dd20@gmail.com>
In-Reply-To: <20261210-b4-ath12k-failed-recovery-v1-0-397dbb30dd20@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796925856; l=3582;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=zFqQGbBI63ILEi8HTGP1IvimTJkeup5err8BZCux+UM=;
 b=qvgswfmz6qhsM73ZFGGuwcvW2Hgwk8/fvGhDTG3rbqdAgtX4VyGkwpWotPuSmbgQSpsuizuUJ
 VHmGpGumYiXBSKLOpjWrLMJdSooPSSGyASRRGRkIweqgI9YdhyeP9ms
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

When a firmware recovery fails, ath12k_core_reconfigure_on_crash()
frees the HAL memory with ath12k_hal_srng_deinit() and returns the
error. Nothing sets the CE rings up again after that, so a CE source
ring keeps the tp_addr that ath12k_hal_srng_setup() gave it, a pointer
into hal->rdp, and that block is freed.

Unloading the driver stops such a device once more.
ath12k_core_hw_group_cleanup() calls ath12k_core_stop() for every
device of the group, and ath12k_hif_stop() ends in
ath12k_ce_cleanup_pipes(), which reaps the completed sends of the
pipes that run without an interrupt. For that it reads the tail
pointer of the ring:

 Unable to handle kernel paging request at virtual address ffffffc095b45110
 pc : ath12k_hal_srng_access_begin+0x8/0x30 [ath12k]
 Call trace:
  ath12k_hal_srng_access_begin+0x8/0x30 [ath12k] (P)
  ath12k_ce_cleanup_pipes+0xd0/0x104 [ath12k]
  ath12k_pci_stop+0xe0/0xf8 [ath12k]
  ath12k_rfkill_work+0x1ac/0x21c [ath12k]
  ath12k_core_hw_group_cleanup+0x7c/0xbc [ath12k]
  ath12k_pci_remove+0x6c/0x130 [ath12k]
  pci_device_remove+0x44/0xbc
  device_remove+0x4c/0x80
  __device_release_driver+0x108/0x1b8
  driver_detach+0xf4/0x15c
  bus_remove_driver+0x68/0xb8
  driver_unregister+0x30/0x60
  pci_unregister_driver+0x20/0xf0
 Kernel panic - not syncing: Oops: Fatal exception in interrupt

The module has no symbols for its static functions here: the fourth
frame is ath12k_core_stop().

The page offset 0x110 is 4 * 68, and ring 68 is
HAL_SRNG_RING_ID_CE4_SRC: the source ring of CE 4, the pipe for HTT
messages to the target and the first one with CE_ATTR_DIS_INTR. Seen
on QCN9274 when the driver was unloaded with one card of three in
that state. The AHB stop function calls ath12k_ce_cleanup_pipes() as
well.

Skip the reap when the HAL memory is not there. The recovery has
reaped the rings itself while their pointers were good, at its start
and in the error path of ath12k_core_start() if it got that far, and
the firmware has been shut down since.

With this change and the previous one the unload went through twice
on that AP, each time about 80 seconds after the recovery of one card
had failed: once after hostapd had removed its interfaces, once with
the interfaces up. Loading the driver again brought all three cards
up both times.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath12k/ce.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/ce.c b/drivers/net/wireless/ath/ath12k/ce.c
index cc8ed8451a2f1..8e7d03a6a8828 100644
--- a/drivers/net/wireless/ath/ath12k/ce.c
+++ b/drivers/net/wireless/ath/ath12k/ce.c
@@ -539,8 +539,12 @@ void ath12k_ce_cleanup_pipes(struct ath12k_base *ab)
 		pipe = &ab->ce.ce_pipe[pipe_num];
 		ath12k_ce_rx_pipe_cleanup(pipe);
 
-		/* Cleanup any src CE's which have interrupts disabled */
-		ath12k_ce_poll_send_completed(ab, pipe_num);
+		/* Cleanup any src CE's which have interrupts disabled. Not
+		 * after a firmware recovery that failed: it has freed the
+		 * HAL memory, and the rings still point into it.
+		 */
+		if (ab->hal.rdp.vaddr)
+			ath12k_ce_poll_send_completed(ab, pipe_num);
 
 		/* NOTE: Should we also clean up tx buffer in all pipes? */
 	}

-- 
2.43.0



