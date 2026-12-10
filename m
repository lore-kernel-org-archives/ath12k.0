Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C636560A2604
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 18:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ITQK0fth;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUMop6js
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oXdU3YHfcn1eZjSsIxH+lt6liH45VuBjQFx7M7fWjhw=; b=ITQK0fthdeWRN1ynofXwxE2eyd
	tYi8SreWgTIsfQBCHcGS53PTFBuhzbR8cFe1e95KrvZzAuSkR5vK3Qd2Md7PcFqQvuy7ngvw1w5a1
	zyjhK89pQM1p54LqTbyAObkZpvhlleHNUV4UNENA+2rjYxCS+bLn4tRANRUYn11Ylv9umC8+ULHp5
	bBj6pATFvVqNZsPyN5YU5JDkUaKgUYFmG3CvKTitPc2FOhJt3KAr/dzUYYe+qN7xoItyRzaTgPYSo
	SZPaB5TaQD+gV79cphcRy2VzBkiWP62knEobJPPong/BDRsCimxKfYut0aNRV2s2HpF25llwck5dl
	r+hdELlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiUy-0000000GEjY-3lBs;
	Thu, 10 Dec 2026 18:04:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiUx-0000000GEi4-1euP
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 18:04:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2935A44873;
	Thu, 10 Dec 2026 18:04:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796925847;
	b=yshF/Bv8mVkvB9Nchly0l0KMoXPCE1k4DvKDJQgzprYzJ9TjY/XIQsM/4pvJpsg0L82e
	 BRcqVA67FWRQCJ1zz05scYAr2Cq3V9W0iMmjHW+JX/So02jELit69j5IVKJsw19ZL8nXz
	 zakXc9zQoEIFF0dbL2fyucU2pIYlchZ9j7dPsI8Axv+OpGrIlTmTl7v9cWt+b3rgBk28D
	 700AmI5jt5y0MKcmWPdm51ZpNZqModUeV28DuJDA1NfZqoFvDrtdYTIJVnQX0m+i407o0
	 z8MH5f4yxtWMfHHk+JGjmGpwAhwU4MqULGim2Q2FwTvMVdLbbSW0o7L15DPhh61ohMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925847;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oXdU3YHfcn1eZjSsIxH+lt6liH45VuBjQFx7M7fWjhw=;
	b=JPQZCDJc5dJoSftlebqWyDo8+85ALzMh6VC9e4PUbNBHAmvV6JYhpN9veLyhtMDeahcm
	 mgJk0J66VFw5DnfEJzs9/DLGAjS/ta+vo/g3ApG97GpBvrSTJC4l+SwX+W7yiufA4lM/3
	 hDFxQhOEjJo0xXjqKiBRRKuweV7+5g2HBd6XXAXuYAt12dmzgvRSTBZBkPUWyDHCGoic9
	 8HYAE1BRNVaUxMcNsDeX+VDSvyeP1diQC+wlmbgD0VL/lcJARwzIneVTffK3PiBmTrVTP
	 rEm2oc2ljt1HLE2j5F0y92CPxv3A3bFGztolyub3xcEl4HkDSG5OQKJq0SQswPg+87Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A1921F00A04;
	Thu, 10 Dec 2026 18:04:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925847;
	bh=oXdU3YHfcn1eZjSsIxH+lt6liH45VuBjQFx7M7fWjhw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hUMop6jsel0xlhNGSCo4GFIFNrfa7+YqeeXg29DLP59ukNCgJX+gB+uf1hXsu0zCO
	 SaryqgK3YtBAGZL/yc/BGtwg1jHmQO+DyUiJ45ucU21k2jDAp6zkIZToV4/Bqc62OB
	 tD9LDVWnmJpd2cb2l23bMryIrP8nADG57xANNGLFKVFkFMw5T7YeBgvhpnzmyRMd2n
	 PzcDplzLZaP6I5ARnNqTExe0SZAG1nFGhFlzyyPbzSj4dccstR7LbwtgEQEFkZDofs
	 ZeITPHVt8SuYBaNxMNxFcbnx/hfMlgYMoCZFvH+mi96qh1THlAdEsOHw4VNxbHFhHX
	 lSs+HIRI2Dfaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AAF0152241;
	Thu, 10 Dec 2026 18:04:05 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 12:04:08 -0600
Subject: [PATCH ath-next 4/4] wifi: ath12k: check the firmware state again
 after waiting for a reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-ath12k-recovery-ce-rings-v1-4-013c29fd2719@gmail.com>
References: <20261210-b4-ath12k-recovery-ce-rings-v1-0-013c29fd2719@gmail.com>
In-Reply-To: <20261210-b4-ath12k-recovery-ce-rings-v1-0-013c29fd2719@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 Jose Ignacio Tornos Martinez <jtornosm@redhat.com>, 
 Runyu Xiao <runyu.xiao@seu.edu.cn>, 
 P Praneesh <praneesh.p@oss.qualcomm.com>, 
 Sriram R <sriram.ramachandran@oss.qualcomm.com>, 
 Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>, 
 Kalle Valo <kvalo@kernel.org>, linux-wireless@vger.kernel.org, 
 ath12k@lists.infradead.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796925844; l=3248;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=rugxT9ryFxlKRgrsBqT7x3/NyYXPq6/ixtoF7LaCIDM=;
 b=MbIIKMlunlRilz8lJnQKBsXjF/+M3ael3qjlQzdvkrYdFbx4lj6gvInb5J2e+qXpuVwJ1Ramb
 AFQKNpoiRaoBWr5M3XHIZe1TOGZe24r4WIVywnDrb4+h101VaPObiPb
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

ath12k_core_reset() does nothing unless
ATH12K_FLAG_QMI_FW_READY_COMPLETE is set. If another reset is still in
progress, it then waits up to 20 seconds for that one to complete and
goes on with its own reset when it does not.

The recovery it waits for can fail in that time. When
ath12k_core_qmi_firmware_ready() returns an error to
ath12k_core_reconfigure_on_crash(), ath12k_qmi_firmware_stop() has
cleared the flag and ath12k_hal_srng_deinit() frees the HAL memory.
The waiting worker runs into its timeout, resets the device and powers
it up. The FW_READY event that follows finds the flag clear and takes
the path of a first start, which calls
ath12k_core_qmi_firmware_ready() without ath12k_hal_srng_init(), and
ath12k_hal_srng_setup() reads hal->srng_config, which is NULL (fault
address 0x104):

 pc : ath12k_wifi7_hal_srng_get_ring_id+0x10/0x80 [ath12k_wifi7]
 lr : ath12k_hal_srng_setup+0x5c/0x28c [ath12k]
 Call trace:
  ath12k_wifi7_hal_srng_get_ring_id+0x10/0x80 [ath12k_wifi7] (P)
  ath12k_ce_init_pipes+0x5c/0x1b8 [ath12k]
  ath12k_core_qmi_firmware_ready+0x50/0x784 [ath12k]
  ath12k_qmi_driver_event_work+0x26c/0x2b8 [ath12k]
  process_one_work+0x170/0x300
 Kernel panic - not syncing: Oops: Fatal exception

Seen on QCN9274 each time the firmware crashed again while
ath12k_core_start() was bringing it up after a crash: the second crash
queues the second reset worker while the flag is still set, and the
recovery fails a few seconds into its wait. Once the same sequence
ended in ath12k_ce_send() instead, on the stale ring pointer of the
first patch: a beacon update came between the FW_READY event and
ath12k_ce_init_pipes().

Test the flag again after the wait and leave the device alone when it
is clear, as the function does for a reset that is queued later. The
radio stays down, like after any other failed recovery.

The change and this message were written with Claude, an AI coding
assistant.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/net/wireless/ath/ath12k/core.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index e4f78a8edf5a0..f74222a03ace3 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1829,6 +1829,17 @@ static void ath12k_core_reset(struct work_struct *work)
 			return;
 		}
 
+		/* The recovery this worker waited for may have failed in the
+		 * meantime. Then it has shut the firmware down and freed the
+		 * HAL memory, and the device cannot be reset from that state.
+		 */
+		if (!test_bit(ATH12K_FLAG_QMI_FW_READY_COMPLETE, &ab->dev_flags)) {
+			ath12k_warn(ab, "ignore reset dev flags 0x%lx\n",
+				    ab->dev_flags);
+			atomic_dec(&ab->reset_count);
+			return;
+		}
+
 		ab->reset_fail_timeout = jiffies + ATH12K_RESET_FAIL_TIMEOUT_HZ;
 		/* Record the continuous recovery fail count when recovery failed*/
 		fail_cont_count = atomic_inc_return(&ab->fail_cont_count);

-- 
2.43.0



