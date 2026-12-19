Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E41F606A32F
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 13:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1b3sdDCo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSEs8Lvm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Cc:To:
	Subject:Date:From:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8iGyzAdUXUh6nj6al2jbDx0LU9a0BLXHMjD+bRA1E4g=; b=1b3sdDCo4IRGy3eZ+apvfC08+G
	Js8XCfBZ0K/DCQQavchEioQtOve/0dsoixu/VFlH/1lJ0RH3HhRFXh6rGRL6JNIFwgRxvKo0/LTxb
	V+qoQVEhqPP0jJ5nKzenbi4Mexv8pnQz2kaMlGg6JRnUQMz69kkLKsX+uOF2g4qnJQ0qFLMW1RuQ4
	UpXo5gGTNcJAHvOmCgFZoX8m3xqAwBABJPqFMaMWur+1gu5YtW+DvRj5anVuyYOXnrpw4yw/rob1Z
	GVFQAjGvJu8DbFP53PM3jU4xd6OLe6eJ+JVMzr6kM93rMX1RVMjSz+F6rj5Nk5NAl0ruhU2utqZAW
	s+kwBH5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeuhj-00000004tKp-1eL1;
	Sat, 19 Dec 2026 13:42:31 +0000
Received: from mail-pj2-x01.google.com ([2607:f8b0:4864:39::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeuhg-00000004tJH-0qHZ
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 13:42:29 +0000
Received: by mail-pj2-x01.google.com with SMTP id d9443c01a7336-2f59df37e6bso510505ad.0
        for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 05:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687747; x=1798292547; darn=lists.infradead.org;
        h=message-id:reply-to:cc:to:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8iGyzAdUXUh6nj6al2jbDx0LU9a0BLXHMjD+bRA1E4g=;
        b=fSEs8LvmenJc63fidduLsqUxG6wQsQq8mRry2zUTAuw9AuZWx6VvVHPIjW82oYwPbA
         wELPdV+6eMudacI5QfkbukmPw78IMcsSY3dD71ay17D0ZSDgRIdcoreDq1UuOc/NQS5J
         BoQrGFe02LTClYcR0Nl6jQp2NOU8TlwmxYQTZeytD1vwPy504C7BbAduiPtXJtRPvYiZ
         zh9LkwsnQrwFH4XZzb5rY3W/JxMV15FCEvbpgj5meeU/NFeb98QCVlcaH5Y9yV/8+PRB
         QuBJh5ESqMLYoS6r0rdSfN5a/7Ix1jHNHAPwNZOMkoP92ufnqNbfY34tbFdyFmFAvd+I
         +rvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687747; x=1798292547;
        h=message-id:reply-to:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8iGyzAdUXUh6nj6al2jbDx0LU9a0BLXHMjD+bRA1E4g=;
        b=KFQT+S1bwDckPSJLabuCJkAs2ZMBG4KjTlzhpky+XRkvOaT7wW709moLDOglfCZL31
         OCcFH0Xr9p5s+l5zSOa8Jz50p41rFwRl3nwcMXK5Pwc9ZhzGGPftqEVdHX0sNrbCrkUr
         fA259pBiLclJ9rEOw2Ms3rIOJzdfAGNfgvoq9ZIKOEF3laLlpN6G94D8xaE/uCzXKIcf
         VD/LbKxnpwlfvLaqm98M+fUl4uU7c6eHs114c62Puoyd8qHDNhgLXIuIEoQk6DDQbgLQ
         9xD8OMFNCStaaGuiEoJH26wABAP21YlAkL/tdvpad2AH4iPvXekP0EbxLEzqFT851r7x
         r6ew==
X-Gm-Message-State: AB4q+uHA4p3V757W9k9+MMwWFpN9m70/eU3yqfz7+u/g3EhDqeajVdMs
	ltuT+hjGSO1ZleJkgUPHqQHF1WOuKix2kv0nPK46JursCNXP3qDdqEHU
X-Gm-Gg: AZFdTZdP5XNNbQwzyDreRu1Qf+79gzlNlxTAjnb5v8iUGueKiQ3g1HTpGMXupxQtAmb
	VtArcQWEfeiuCX7IE56PGIHcg31E6/uR7tXW7+XIAXy3pXQubB0df28WZHOaovLZcT3ee+Vv0MX
	BkDGwmJ4Ud/9AzzRw/TUnulhJv/xiEORk0oEFmt9ze/zV/LkcwWjipY+HZxmtlvA5uin2E3EnZS
	BPcqq0NPtBSjb1/JdQ36nWfrTa5FFcCl72/SRFod5qdI6YB7FLfdibu/5MY5YU3f2v/tjPeLwb/
	PCAsPC3UKteaVRKT591cfi7uoPBN7WbqLxpRlNz9sekhyOApG1y53GDXhWWc9/sHxObVnGfhS6i
	UvDfq/1l/d6uJa0aOK6LSZdtE3FwD+2wYxX+8YqQ8TMkV6d6i+K1Bzb+XEQ/d75UZM372y/YM8C
	G2dnfbXN94kZwIO75ln/KMG2FDttvx+BAiZx37uqF5wudR5EtuojQsKEStuV3tTnMZP4xPLQUCm
	rRpukBPGKUTYoYEmpovCc/JyjvkQcgmKiAyL7ZtD7+Mm0G87cwg8d4H7jeB/5lQFj/VNEsvaX24
	l4UavXyB6SikyIpXPp7iErLFVhA7/n/m
X-Received: by 2002:a17:90b:56c3:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3b9b4057f30mr1005704a91.19.1797687746746;
        Sat, 19 Dec 2026 05:42:26 -0800 (PST)
Received: from [10.31.1.2] ([2408:824e:4509:a8f0::34e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afba3asm4135326a91.6.2026.12.19.05.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:42:26 -0800 (PST)
From: Alex Ray <rayalexs@gmail.com>
Date: Sat, 19 Dec 2026 21:39:28 +0800
Subject: [PATCH] wifi: ath12k: dp: allocate the tx_status ring shadow with
 kvzalloc
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org
Message-ID: <d85fce45-5d62-412b-b924-3c34e6e6df6e@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_054228_286593_38006CB4 
X-CRM114-Status: GOOD (  12.94  )
X-Spam-Score: -1.1 (-)
X-BeenThere: ath12k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath12k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath12k/>
List-Post: <mailto:ath12k@lists.infradead.org>
List-Help: <mailto:ath12k-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/ath12k>,
 <mailto:ath12k-request@lists.infradead.org?subject=subscribe>
Reply-To: Alex Ray <knightac@live.com>
Sender: "ath12k" <ath12k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

ath12k_dp_setup() allocates one tx_status shadow array per TX ring
with kmalloc(). On WCN7850 the request is about 1 MB, i.e. an order-8
contiguous allocation. After a suspend/resume cycle under memory
fragmentation the allocation fails with -ENOMEM, DP init aborts and
the radio never comes back:

  ath12k_pci 0000:03:00.0: failed to init DP: -12

The array is plain CPU-side storage with no DMA mapping, so allocate
it with kvzalloc() and free it with kvfree(), letting the allocation
fall back to vmalloc when memory is fragmented.

Tested on WCN7850 (Lenovo TB710FU, SM8650): five suspend/resume
cycles with about 3 GB of user memory in use, no more DP init
failures.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ray <rayalexs@gmail.com>
---

Note: this patch was developed with the assistance of an AI coding
agent (root-cause analysis and patch preparation) under my direction.
I reviewed the code, cross-built it and verified the fix on my own
Lenovo TB710FU (SM8650) hardware as described above.
 drivers/net/wireless/ath/ath12k/dp.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index 83f9edfab..523e45cfd 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -1138,7 +1138,7 @@ static void ath12k_dp_cleanup(struct ath12k_base *ab)
 	ath12k_dp_rx_reo_cmd_list_cleanup(ab);
 
 	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
-		kfree(dp->tx_ring[i].tx_status);
+		kvfree(dp->tx_ring[i].tx_status);
 		dp->tx_ring[i].tx_status = NULL;
 	}
 
@@ -1561,7 +1561,7 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 		dp->tx_ring[i].tx_status_head = 0;
 		dp->tx_ring[i].tx_status_tail =
 			ath12k_dp_tx_comp_ring_size(dp_params) - 1;
-		dp->tx_ring[i].tx_status = kmalloc(size, GFP_KERNEL);
+		dp->tx_ring[i].tx_status = kvzalloc(size, GFP_KERNEL);  /* TB710FU: order-8 ENOMEM on resume reinit */
 		if (!dp->tx_ring[i].tx_status) {
 			ret = -ENOMEM;
 			/* FIXME: The allocated tx status is not freed
-- 
2.56.1


