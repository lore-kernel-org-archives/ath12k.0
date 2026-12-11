Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9EE606A32F
	for <ath12k@archiver.kernel.org>; Fri, 11 Dec 2026 19:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ojT8+94V;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CUJKtov9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PG+pE1FZqLhPCXMoxYsKYuBog1BVyPWQyQzVEsHF69I=; b=ojT8+94V2/DMuXu4Vavj5unX9s
	7OtkVV+WiIlkmoMoFITSZvtoiQlhXVDT4w1r4neqzIV7wJxpQgFo+KWNZ7RC85F4bI9WDFNNRbh49
	1vCYAF9WxxmmyLEbYZIT1sqmjZ35rFc4yEVGR/c6XU6CP7utmlw+YPHBZOjbxGG1lxhu7Nv8n32gJ
	hy1A/nvuDhx+q4F1fWR4N5owiccqW3Mw/fEDVCRSYZYfdz+9aEMJg0sNCsHB6Ia+i67vEit+78T7A
	5qpCexFcY3hbSOzN/VZy3QiGXNfsBcl3XHqTz4gO7o6yaxzVlrEFF3wZ9RkgtCkL4iPwzZz0DAfAc
	WT6n8DMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6AJ-00000001mkq-3UH2;
	Fri, 11 Dec 2026 19:20:23 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc6AG-00000001mjf-13UG
	for ath12k@lists.infradead.org;
	Fri, 11 Dec 2026 19:20:22 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70a2bfeb2;
	Sat, 12 Dec 2026 03:20:17 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>,
	linux-wireless@vger.kernel.org,
	ath12k@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: ath12k: init userpd completions before enabling IRQs
Date: Sat, 12 Dec 2026 03:20:14 +0800
Message-ID: <20261211192015.2236521-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2668c8d7e03a1kunm985640ddec722
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGU9DVksaQ01NSxpLSh1JS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=CUJKtov9FvvWgsQWZUxSB+NW2rJKkqSuPPrvp0go1XcJzix8JjPuO75REQ9WjUKpyra9jef4sdGODU1fxrP8rJBt4P09DD4NJ27k/IgQGybzGA5bUrNr8SU4GsvvJAREcdv5L4IBzyr9ljUdytS4Ef3fCazC6IqKVJTOCm1Sr8U=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=PG+pE1FZqLhPCXMoxYsKYuBog1BVyPWQyQzVEsHF69I=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_112020_460917_040D54BF 
X-CRM114-Status: GOOD (  10.34  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_ahb_config_rproc_irq() requests the three UserPD threaded
interrupts in a loop and initializes ab_ahb->userpd_spawned,
userpd_ready and userpd_stopped only after the loop. The interrupt is
enabled from inside devm_request_threaded_irq(), before it returns, and
ath12k_userpd_irq_handler() calls complete() on these completions. The
ath12k_ahb object is zeroed by kzalloc(), so an interrupt that arrives in
that window calls complete() on a completion whose wait.lock and
task_list have not been initialized. That reports a non-static lockdep
key and then dereferences an invalid list entry through
swake_up_locked().

Move the three init_completion() calls ahead of the request loop so the
completions are initialized before the handler can run.

A reproducer is available privately on request.

Fixes: f73e089745a000b6eb99457f71b47dc862ab221a ("wifi: ath12k: Register various userPD interrupts and save SMEM entries")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested on v7.3 (x86_64, KASAN and lockdep) with the v7.3 ath12k
sources built out of tree. The window was widened with a kretprobe
that holds each devm_request_threaded_irq() return for one second,
and the interrupt was injected with generic_handle_irq(): the
unmodified module then reports a non-static lockdep key and a KASAN
out-of-bounds read in complete(); with this patch applied, the same
run shows neither. The changed object builds with no new warnings
(default and W=1) and checkpatch --strict is clean. On master the
patch applies and passes checkpatch; it was not built there.

 drivers/net/wireless/ath/ath12k/ahb.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/ahb.c b/drivers/net/wireless/ath/ath12k/ahb.c
index e5bbfca2b2ac..5c8989825dc6 100644
--- a/drivers/net/wireless/ath/ath12k/ahb.c
+++ b/drivers/net/wireless/ath/ath12k/ahb.c
@@ -816,6 +816,10 @@ static int ath12k_ahb_config_rproc_irq(struct ath12k_base *ab)
 	int i, ret;
 	char *upd_irq_name;
 
+	init_completion(&ab_ahb->userpd_spawned);
+	init_completion(&ab_ahb->userpd_ready);
+	init_completion(&ab_ahb->userpd_stopped);
+
 	for (i = 0; i < ATH12K_USERPD_MAX_IRQ; i++) {
 		ab_ahb->userpd_irq_num[i] = platform_get_irq_byname(ab->pdev,
 								    ath12k_userpd_irq[i]);
@@ -851,9 +855,6 @@ static int ath12k_ahb_config_rproc_irq(struct ath12k_base *ab)
 		return dev_err_probe(&ab->pdev->dev, PTR_ERR(ab_ahb->stop_state),
 				     "Failed to acquire stop state\n");
 
-	init_completion(&ab_ahb->userpd_spawned);
-	init_completion(&ab_ahb->userpd_ready);
-	init_completion(&ab_ahb->userpd_stopped);
 	return 0;
 }
 
-- 
2.43.0


