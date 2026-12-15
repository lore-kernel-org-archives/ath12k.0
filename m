Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9076E606A31F
	for <ath12k@archiver.kernel.org>; Tue, 15 Dec 2026 16:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xdfATvP7;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=nAMB9FZ3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YbeKqSvfmqiVvscZGKmMerJNetd+z8ptBPwUnWP2yNA=; b=xdfATvP7T1Mr+b
	s4exR7k+kdW2Y/fsu2BSjfAzTv4jxMb0tWRyhkDMybisLIWDAFZ4swNurDzTb0Zn3Wxe2XwxKAuoJ
	OxMfMB3FIYgBFPTuNEXjXc7hw7jlQz4QAQsEluGWLdcq1RH4qYswqSHz6DEoMyJwADp4vSZI+Lx4u
	dUWhBSyVzGbKJ9N3Oe43xKh04T5ehZr+wKDuJ02C/MqATOnY1EkGz2y1S17EDWQDf1/bDWVYxW8MZ
	Ty5JA7GxR9jyiZKS+D8ht3GlijKRQFRZ73f5gRj6UotRC6UNUJk/5s1qjuHs6A7gQIEfK6L6uSXV+
	0Sa4q+8tYruSezjQvu2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUxG-0000000B6Cs-16jg;
	Tue, 15 Dec 2026 16:00:42 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUwc-0000000B5oY-1HmQ
	for ath12k@lists.infradead.org;
	Tue, 15 Dec 2026 16:00:26 +0000
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076e87c;
	Tue, 15 Dec 2026 23:59:52 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 3/4] wifi: ath12k: validate skb length before parsing extended reg rules
Date: Tue, 15 Dec 2026 23:59:49 +0800
Message-ID: <20261215155950.95803-4-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
References: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27a6e846503a1kunm27c7045d1f28ec
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCThpCVkhCQhhCGklCSB9PHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=nAMB9FZ31tmsRW+A+ztPtCiBg7pq/ig//E+Xp63TrxSrZBY1G8O1P1cTVDkJEI6zeOr4+/lORBP7V7ILFTUqEsG+43PFF+M9X2miFXJEIR3rGcFrTah5Fse5DeuhYdJhAvXCyDlJyuOh7aNvyKd2H0IKf5lsWDHjxemVHXb+Nrg=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=YbeKqSvfmqiVvscZGKmMerJNetd+z8ptBPwUnWP2yNA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080005_179050_E3736BC7 
X-CRM114-Status: UNSURE (   7.33  )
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

In ath12k_pull_reg_chan_list_ext_update_ev(), the driver validates each
per-band regulatory rule count against MAX_REG_RULES or
MAX_6GHZ_REG_RULES and sums them into total_reg_rules, but never checks
that the received skb actually contains total_reg_rules entries of
struct ath12k_wmi_reg_rule_ext_params after ev.

A truncated or malformed firmware event reporting more rules than the
skb payload holds causes create_ext_reg_rules_from_wmi() and
ath12k_wmi_ignore_num_extra_rules() to perform slab out-of-bounds reads
past the end of the skb buffer.

Validate that ext_wmi_reg_rule lies within the skb and that the
remaining skb bytes cover total_reg_rules * sizeof(*ext_wmi_reg_rule)
before parsing the rules.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath12k/wmi.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 80f8c8d71..1f09e6762 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -6168,6 +6168,15 @@ static int ath12k_pull_reg_chan_list_ext_update_ev(struct ath12k_base *ab,
 			+ sizeof(*ev)
 			+ sizeof(struct wmi_tlv));
 
+	if ((u8 *)ext_wmi_reg_rule < skb->data ||
+	    (u8 *)ext_wmi_reg_rule > skb_tail_pointer(skb) ||
+	    size_mul(total_reg_rules, sizeof(*ext_wmi_reg_rule)) >
+	    (size_t)(skb_tail_pointer(skb) - (u8 *)ext_wmi_reg_rule)) {
+		ath12k_warn(ab, "Insufficient skb length for %u reg rules\n",
+			    total_reg_rules);
+		return -EINVAL;
+	}
+
 	if (num_2g_reg_rules) {
 		reg_info->reg_rules_2g_ptr =
 			create_ext_reg_rules_from_wmi(num_2g_reg_rules,
-- 
2.34.1


