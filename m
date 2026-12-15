Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D98B606A31D
	for <ath12k@archiver.kernel.org>; Tue, 15 Dec 2026 16:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2ccQsNgi;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=RIZW5CoB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8gAvAXikEwFFyeICvcdLD3FMgRw/mcngjHPa2o/XsMI=; b=2ccQsNgiMML6gA
	T9u/lNA/2AxQObThvD8lJoEI9U5jdDEz5Pko0wYaqEo7SH70Pe8qvf1zCmiPthCepHTbD5d0f3VR2
	h9FvYgV66DT2DsC/ZCWhlocbIvrDxeqgob3WHI7dQKXXiERXLeQrV5BIAqdHGYPYY/TIQPKOSI51r
	vXWuIkA0vyuOBSKJ1PH7WUzHG50wBjIsF4DqtGZLLbmXyJTCcKXVGad7YgD1NGZbC5K96plfV+Cwk
	UUKS2qMzqQqo+yacTpdlrd6xqZ9QFgCheU+pkpr0V8HHHEupcqGnkQy9cJRVbDM8o9HYDvLlgFy90
	9zea8Fzjo/LJPvv9WDfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUx3-0000000B62U-0NQ8;
	Tue, 15 Dec 2026 16:00:30 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUwc-0000000B5oW-1EFq
	for ath12k@lists.infradead.org;
	Tue, 15 Dec 2026 16:00:15 +0000
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076e879;
	Tue, 15 Dec 2026 23:59:52 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 2/4] wifi: ath12k: check parse->ev before dereferencing in fw stats parser
Date: Tue, 15 Dec 2026 23:59:48 +0800
Message-ID: <20261215155950.95803-3-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
References: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27a6e82a203a1kunm27c7045d1f28ea
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHkoaVh4fGElNTx0fSkNKS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=RIZW5CoBYG0G0WRRD0YuC3gpZGJ+8GKQgb/+mgUg2z8b/2FEBTA00q3nJnEQ/8M/Fw5W+s/DRiwak8uMeUDdGDCPZ/k8rJF8ub/T2rfulwC05nDHV8yiLuk9LdKHHz7RIC3BxyUk84RirTFpy1V/Ro4UbbSv8LO3DTmm+mS/vQA=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=8gAvAXikEwFFyeICvcdLD3FMgRw/mcngjHPa2o/XsMI=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080005_100995_D5C11C00 
X-CRM114-Status: UNSURE (   7.09  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In ath12k_wmi_tlv_fw_stats_parse(), the WMI_TAG_PER_CHAIN_RSSI_STATS
case dereferences parse->ev->stats_id without checking whether
WMI_TAG_STATS_EVENT has previously populated parse->ev.

If a malformed or out-of-order firmware WMI TLV stream delivers
WMI_TAG_PER_CHAIN_RSSI_STATS before WMI_TAG_STATS_EVENT, parse->ev is
NULL and triggers a kernel NULL pointer dereference.

Return -EPROTO when parse->ev is NULL.

Fixes: 6af5bc381b36 ("wifi: ath12k: report station mode per-chain signal strength")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath12k/wmi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 7d41c09ee..80f8c8d71 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -8603,6 +8603,8 @@ static int ath12k_wmi_tlv_fw_stats_parse(struct ath12k_base *ab,
 		ret = ath12k_wmi_tlv_fw_stats_data_parse(ab, parse, ptr, len);
 		break;
 	case WMI_TAG_PER_CHAIN_RSSI_STATS:
+		if (!parse->ev)
+			return -EPROTO;
 		parse->rssi = ptr;
 		if (le32_to_cpu(parse->ev->stats_id) & WMI_REQUEST_RSSI_PER_CHAIN_STAT)
 			parse->rssi_num = le32_to_cpu(parse->rssi->num_per_chain_rssi);
-- 
2.34.1


