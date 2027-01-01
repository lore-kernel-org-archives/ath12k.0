Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78EC3606A69C
	for <ath12k@archiver.kernel.org>; Fri,  1 Jan 2027 15:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LIfgj0YW;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=WvVUZtnP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3M931TLJeelkAFSjp8jsHGub6da24LmE+goKH8CUMB4=; b=LIfgj0YWei31u9
	udTZPd6W4ZKrydNh9fCbRCLAwpbNYdYWgncN67/t6bxP+WE7GoqRSw3AvAy6xNFQvkKZZZfDP2b3T
	7Da+TqRwOtJU2FfHnZ3MdZN75YJYjrkTous6P6UfRpEiY4drDO7V03WjMZMIuRkS4NWo6kb6zl2m8
	rOqzr99JPVKYCiJxtovFkIDV4yrp6u45ZeZIXTiEmY2w1qca3qIVjzhRvt5tPmBzL9qyrRIsAPymL
	Uu6TDhaPXJe9mrLa3140Z1I1HtqWkSYrAkAgqrrSw9gsNSkGpxBEp1Aw1419FaLMfcZyuTiSO0IiD
	CsLAndR01ixjhPpY6R5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjerw-00000001dCS-0dJE;
	Fri, 01 Jan 2027 15:48:40 +0000
Received: from azure-sdnproxy.icoremail.net ([52.187.6.220])
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjerr-00000001dBW-2OQG
	for ath12k@lists.infradead.org;
	Fri, 01 Jan 2027 15:48:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=3M931TLJeelkAFSjp8jsHGub6da24LmE+g
	oKH8CUMB4=; b=WvVUZtnPeR90QBZL7KEcH97geHhmR8J7BEt9DA5zMUeNR6vroM
	JYQCvmKSCb2cSnSG/ylTtO+4+jbJT0TThhuq34WjsvFznzhLBlJbYQlIzfys6IPS
	iH+WgnJHmMPK5c0TcUqRIS6QdjmJhCEH22U83+QOCvphzScjM8lLkkZeY=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web4 (Coremail) with UTF8SMTPA id ywQGZQAH1jnHyjdrEKFTAA--.55678S2;
	Fri, 01 Jan 2027 23:48:24 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Keqin Zhang <2024302183046@whu.edu.cn>,
	Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] wifi: ath12k: ag->mutex/core_lock deadlock in ath12k_core_hw_group_create()
Date: Fri,  1 Jan 2027 23:48:23 +0800
Message-ID: <20270101154823.6081-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179788209634.243262.4974251892845813877@whu.edu.cn>
References: <179788209634.243262.4974251892845813877@whu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: ywQGZQAH1jnHyjdrEKFTAA--.55678S2
X-Coremail-Antispam: 1UD129KBjvJXoWxWFy7ZrykXr1DKw13Cr1rZwb_yoW5ZrWrpF
	W8Xrn8tFW8uFs7Wr1jqw1xZa48X3WkGrZ0gr13J3WrCFn8CrnayF1rtF4YvFZ5tF43A3Wj
	kws0vry8AFyjyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBlb7Iv0xC_tr1lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	FIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6ryrMx
	AIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_
	Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwI
	xGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWx
	JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcV
	C2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU8Ma0PUUUUU==
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgITCWs21LB0lwAFsF
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_074835_779960_886CDDA3 
X-CRM114-Status: UNSURE (   9.83  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 07:41:36PM +0000, Keqin Zhang wrote:
> While auditing probe and teardown synchronization in
> drivers/net/wireless/ath/ath12k/core.c and
> drivers/net/wireless/ath/ath12k/qmi.c, we found a deadlock between
> ath12k_core_init() / ath12k_core_hw_group_create() and the asynchronous
> QMI event worker ath12k_qmi_driver_event_work() (verified on v7.4-rc4,
> commit 7cd8495c0f16).

Hi Keqin and ath12k maintainers,

I independently ran into this same teardown deadlock while auditing
ath12k on mainline commit ec4bfec84a86, and wanted to add two pieces of
evidence and a note on an overlapping patch rather than opening a
duplicate report.

1. Earlier QMI events also hit ag->mutex before FW_READY

In addition to ATH12K_QMI_EVENT_FW_READY ->
ath12k_core_qmi_firmware_ready(), two earlier events handled on
ab->qmi.event_work also acquire ag->mutex:
- ATH12K_QMI_EVENT_HOST_CAP -> ath12k_qmi_host_cap_send()
- ATH12K_QMI_EVENT_REQUEST_MEM -> ath12k_qmi_alloc_target_mem_chunk()

Because ath12k_core_soc_create() starts QMI via
ath12k_qmi_init_service() before ath12k_hif_power_up(), a single-device
power-up failure can deadlock in err_qmi_deinit ->
ath12k_qmi_deinit_service() -> cancel_work_sync(&ab->qmi.event_work) as
soon as HOST_CAP or REQUEST_MEM is queued, without needing FW_READY to
have arrived yet.

2. Controlled QEMU reproduction

Since I do not have physical ath12k MLO hardware, I tested this path in
a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86
using an out-of-tree module that simulates an ath12k_hif_power_up()
failure while queuing ATH12K_QMI_EVENT_HOST_CAP on ab->qmi.event_wq
(with an 80 ms synchronization window). This triggered a lockdep
circular locking warning between ag->mutex and
(work_completion)(&ab->qmi.event_work) and blocked both
ath12k_core_init() (in cancel_work_sync()) and
ath12k_qmi_driver_event_work() (on mutex_lock(&ag->mutex)).

3. Overlap with the in-flight recursive core_lock patch

There is also an in-flight patch on linux-wireless targeting the
destroy: rollback loop in ath12k_core_hw_group_create():
  https://lore.kernel.org/r/20261218164746.3544038-1-sashal@kernel.org

That patch removes the outer ab->core_lock around
ath12k_core_soc_destroy() to avoid recursive locking in
ath12k_reg_free(), but ag->mutex remains held across both
err_qmi_deinit (ath12k_core_soc_create()) and the multi-device destroy:
loop, so the ag->mutex <-> ab->qmi.event_work deadlock on HOST_CAP,
REQUEST_MEM, and FW_READY still occurs with that change alone.

When dropping ag->mutex around ath12k_qmi_deinit_service() / rollback,
keeping ath12k_hw_group_mutex held across group creation and rollback,
marking members as tearing down so late QMI events do not start a core
or allocate target memory, and still protecting shared ag->mlo_mem
cleanup in ath12k_qmi_free_target_mem_chunk() under ag->mutex appear to
be needed to avoid races in multi-device MLO groups.

Not tested on real ath12k hardware.

Best regards,
Pei Wang


