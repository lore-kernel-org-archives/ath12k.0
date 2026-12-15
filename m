Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80107606A322
	for <ath12k@archiver.kernel.org>; Tue, 15 Dec 2026 16:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Iy5s4LM+;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=L04UqYVh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RlW2DOa2dh+YwzZ3UN3zBg1I0uFfiEB64+GDplTSAAo=; b=Iy5s4LM+gY/su9
	VxPtt5tMlT1AeznpO7wve7vJ6tox86EQHn933aLnV2O7qcJzwXtPVaY+EbY/ZyRfZVlBnhIzO1EQU
	8D8st3k/+wv9EWLC9Q92aAXb8GppJvkt2uhOzp65/bZ7zTNaJou3ihnm8iIFjqeLvG8uUWSjXfMIx
	6hR5MhUCBxLaxQW0KuWFZzmOT13Jpi1pGzV/8/Iw0VyPkcyf7cT95iKvDPmFihTDhW011RLSdfJTP
	tUGgQogwcfS+1W/Olev/H+mu1tFhwPM+32Vq8sdNVd8yrdbGD3Bv46GtfOwh8l9QIR7dqRg5A+UQV
	8NJyBdaryFHphEwTMoAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUx1-0000000B621-2bzV;
	Tue, 15 Dec 2026 16:00:27 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUwc-0000000B5oU-1Auf
	for ath12k@lists.infradead.org;
	Tue, 15 Dec 2026 16:00:16 +0000
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076e882;
	Tue, 15 Dec 2026 23:59:53 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 4/4] wifi: ath12k: return on invalid mem_seg_len in ath12k_qmi_msg_mem_request_cb()
Date: Tue, 15 Dec 2026 23:59:50 +0800
Message-ID: <20261215155950.95803-5-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
References: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27a6e861f03a1kunm27c7045d1f28ed
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTUwdVkpKH0tNH0JLSBgZT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=L04UqYVhithx3QQ0STCj+JegPHUPDHAmX/T3nz3o4uo63/WeVbFtYJKb6SkL9okgc59saRMSVpauDRl+P9wij8T4F0gjKCvzg+OnQUs/p0+CPsTk0b9O7YVpVr9ZQAs9n555ojTE+rtVorKV3HnsXBI5Gbad9MmWHsfUnkB7xcM=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=RlW2DOa2dh+YwzZ3UN3zBg1I0uFfiEB64+GDplTSAAo=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080005_146972_77EA5549 
X-CRM114-Status: UNSURE (   7.42  )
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

In ath12k_qmi_msg_mem_request_cb(), an invalid firmware-supplied
msg->mem_seg_len (zero or exceeding
ATH12K_QMI_WLANFW_MAX_NUM_MEM_SEG_V01) only logs a warning and falls
through to assign ab->qmi.mem_seg_count = msg->mem_seg_len and proceed
with target memory assignment/allocation.

Return immediately after logging the warning so an invalid segment
count cannot propagate into subsequent memory allocation paths or
out-of-bounds array accesses.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath12k/qmi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/qmi.c b/drivers/net/wireless/ath/ath12k/qmi.c
index 817bd8206..870144c8f 100644
--- a/drivers/net/wireless/ath/ath12k/qmi.c
+++ b/drivers/net/wireless/ath/ath12k/qmi.c
@@ -3903,9 +3903,11 @@ static void ath12k_qmi_msg_mem_request_cb(struct qmi_handle *qmi_hdl,
 	ath12k_dbg(ab, ATH12K_DBG_QMI, "qmi firmware request memory request\n");
 
 	if (msg->mem_seg_len == 0 ||
-	    msg->mem_seg_len > ATH12K_QMI_WLANFW_MAX_NUM_MEM_SEG_V01)
+	    msg->mem_seg_len > ATH12K_QMI_WLANFW_MAX_NUM_MEM_SEG_V01) {
 		ath12k_warn(ab, "Invalid memory segment length: %u\n",
 			    msg->mem_seg_len);
+		return;
+	}
 
 	ab->qmi.mem_seg_count = msg->mem_seg_len;
 
-- 
2.34.1


