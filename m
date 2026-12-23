Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687E9606A691
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WDOwGZTV;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hbXkfCnc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZsMK56dk/dAm6tX03RRl5t4TSgAU3LuiKwbaEzmJDVk=; b=WDOwGZTVCT3Gg1
	2RXf11FcdpUnxo/Ds+v5JRLb9lwuUi9ZYUtcNTUnOgEQ5osENUYl1eK0OZiIAetmBSQNRD44Rg9dU
	SodF813xli8Q2XbKrvkNvCDkA6ozOlhj0O3guaKcURLP0Qmc151yHDt7BbwXT7q7K7mmUyHCNo3Dn
	CdFeHMnBoEonM/I4n09PG4alry4w51P/HdAzicF4ZthoFPEdM52n+jT6rABdfh25aaNjhcCAMqHKb
	7qUJw0s6zXX+13W9sBbhhzntBVMTs7LdedZ0aBqqSM9/2bwIvtn6D84ULBYqy++ISXajQPkT/A88C
	bQB4rSYaGFugsHB3aT/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLt-0000000D9jI-3cbT;
	Wed, 23 Dec 2026 12:21:53 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLb-0000000D8uK-35PJ
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:44 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c56bf0629c1so348781566b.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028493; x=1798633293; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsMK56dk/dAm6tX03RRl5t4TSgAU3LuiKwbaEzmJDVk=;
        b=hbXkfCnceaj88d7N+OWRK/5o3lA0Y/Cahja9lhdabbjIn5PVXXH8zYPDVMjHZMeXJE
         RLyhy9QxyvKoZJ2943mcIK8j96IFkLL5/UU2bZjpv2r7G5j6+UFB9ej/K+aJIUlbxlgP
         XbF0zrvV4uC4XASvM69hSQbUtWIds6M62eVUBgS1II2/VRnzuVP17pVZRt8SFOMZm6uw
         FGRCBXHexm3cTiR0Mp9eE+lrUB5qjQFkYgYI3kObS49r/4wMWzwUdZFj33f+L0ruwYjY
         Wv1mODzMUSmShDCMb8Sa42MrYlDeQzc5iHeyfeqZy0u6PZ3fkRMBttZVVkJ0A9FXXmFw
         k4GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028493; x=1798633293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsMK56dk/dAm6tX03RRl5t4TSgAU3LuiKwbaEzmJDVk=;
        b=vYPnY+I/iDbDYuhDLzvCcAeTu1zlNVZnRXZ+96+fm6qiPz/Cjs/7Q0oZ88k8XMVPz2
         AuY5KjJDKDyGtKHHb4fYXX0BWddCKE2bTpSK5UO5VimYdpM/gr2alKO04uLNkLrnuO6a
         Smzy629NA5+oViFnPuLORfeJIDNE6GiAq1/vel+tAyPML+OzK5bMqg4CTOiKugr/esSA
         XxbaFIfswqCPkMw7poUQRdMYOV9Z+k16KO+mm3ERnTaBZzXxk46j6a6klqo/oheICI+e
         ck06otMmS9DmBo9OB9hI68qEkTDZ6ICd7kji/moVDxSzqMl7HfrERjo07iiRwZj5YxL1
         2NAQ==
X-Forwarded-Encrypted: i=1; AL+hErFtU3GQsvBTkbWezQhUeOqq+5DOeNf97ENu8i3AAFoxLfp+a/335PeHeBNSTtldkBZZa98bxcc=@lists.infradead.org
X-Gm-Message-State: AB4q+uGjmLuZ5Z/bcr4fp7rhSzwxSk45JZfDUyjGebI9zwVpIhH+TIpZ
	3/1UKp8D36AQC9KKZhpJJBqIZq1V9RHfi4j9fJwuolBii47Qs+pquhIXo8uqTKYTug==
X-Gm-Gg: AZFdTZfW16I5hbSPAbs+Ug8eZBK6IsQCVAbec3cjSrcv15hDdIcaVMeoirY2L/cMdRI
	X7bLp0snkve66Yi2yob1H2VxEDv6oCne+hZplxhWOtq4TIl4Ksiu/Q6NFzOWhVskpF2oBI+Et/y
	tfjkTPUvTBO6UB6srhglWJaC2lXMex3ctA8vI4N5ntzCB9+KgS6H8DroVHuEPo8ZsGrtYfo2XYN
	1tU2ZP6u0lCBnQUxdSTZo12uz5eammbd+n1oHAlwwOImHDrtCb2pFxjXIesnqlHb/uuxavR+KWJ
	8BCFqT1Cls7Vs5ujOhb6e1Vz8qh01WQrUCUhWYau1e2xhD/CeRdqCqVUjJsOnjHM84NIzOXbg5x
	5AkO0wjH5vIUv5OociT5ZyepGtRgp25TIQ8o0SWImh8qfouy9XCvLSda2T9CV/fy5B+LcSOVfQm
	+oW7+0Mx+TFlDcmytpSpnb72NIGH9E+U1IDVms3e7qLahIX1U0zEOk/ywScVZ9bBru6VWc0ZXQE
	ip3dV4MnzURZRDJMNgG4yRHCDuw/XI8W3EkBWn2XhC0cNQmC2Pl+poihsGP9QsUDMmhiG/uaaIj
	6Q/LgFR4Z/5x+5gdiK9n5q8NZ7oSOzMhX03f4a8moGyjs08NkKlgFtQgyxhrgWh4eGL2S/x7u4m
	peUcVJs0xJc7pHp7PuGzDFWgbigGywgg7lNq/wyXECVf3YZVrh8ZXvsfyyoyVqRcXl8lNR3aX/j
	06m4TCOTcFQ5VNVViyxV69v9DPxP6lIDZ5DiUCeTqCAqCKN1e+IYs/zSO+1LpbjDKM1fV9AjVJ+
	wCkncf5J68n29/Sp/YkM6buYa8Km1MlZve7o2vm3Iqi4xflojc7cdIATU712ozDkPff/lFkkCwp
	VfgtN76uNh49G36fMWySsBdc3xj8aa4uAQ==
X-Received: by 2002:a17:907:3e85:b0:c59:b221:e1ed with SMTP id a640c23a62f3a-c59e126d823mr480410266b.10.1798028493480;
        Wed, 23 Dec 2026 04:21:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:33 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 06/11] wifi: ath12k: keep the monitor filter when ext_rx_stats is written
Date: Wed, 23 Dec 2026 13:21:21 +0100
Message-ID: <76413be433ac2329494a1212c17ecd9c09c97002.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042137_924363_2CF73799 
X-CRM114-Status: GOOD (  10.46  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The extended RX statistics and a monitor interface share the monitor
destination ring. Writing ext_rx_stats replaces the filter of the ring,
also while a monitor runs. The monitor then gets neither the frames of
other networks nor the TLVs with the data.

Only note the filter in this case. The one of the monitor includes all
TLVs of the statistics, and ath12k_mac_monitor_stop() sets the noted one.

Fixes: 2c4c3aff7362 ("wifi: ath12k: add monitor interface support on QCN9274")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs.c b/drivers/net/wireless/ath/ath12k/debugfs.c
index 12791e267d1a8..10b5382d7113b 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs.c
@@ -862,6 +862,10 @@ static ssize_t ath12k_write_extd_rx_stats(struct file *file,
 
 	ar->debug.rx_filter = tlv_filter.rx_filter;
 
+	/* A monitor asks for these TLVs too, and its stop sets rx_filter */
+	if (ar->monitor_started)
+		goto out;
+
 	for (i = 0; i < ar->ab->hw_params->num_rxdma_per_pdev; i++) {
 		ring_id = ar->dp.rxdma_mon_dst_ring[i].ring_id;
 		ret = ath12k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id, ar->dp.mac_id + i,
@@ -874,6 +878,7 @@ static ssize_t ath12k_write_extd_rx_stats(struct file *file,
 		}
 	}
 
+out:
 	ar->debug.extd_rx_stats = !!enable;
 	ret = count;
 exit:
-- 
2.53.0


