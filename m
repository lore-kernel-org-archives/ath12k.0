Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB40606A31F
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 22:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O+dv04gd;
	dkim=pass (2048-bit key) header.d=candelatech.com header.i=@candelatech.com header.a=rsa-sha256 header.s=selector-2026-11-03-0 header.b=JvPUM4Aq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YaxvISA6A2lmJTDCnuDohD5t1wEAZjdDYQ7UYnfAuIs=; b=O+dv04gdHh7JzRE6Mse8DMW+bq
	1iukUP3RkIUyErH/d5+iY/bi884Z/6XDdKEJcbicD3S+3LCOEEXfCx7kzLjRg8gIpEj+Tx7sOKS2m
	pNTiB/bSO+RVyjXi1bnRMEVRnEEtbJN2nBAI0LI4cLRiMRXV/U20zbUzbbM08g42uhLrbY7eedLl6
	HxIMywi4kQLCmH4wjD0JgH0tutJV1qfsW9RegnA9xG/G+F1nOhGozXest9tv1qPz24S36S7nU0OwT
	qFQ4AlzpUkXLSIugF7oChwz+h3V/aFpCKfMS3pORm0gc27TzA+IhqgaRhC7GZvoBrz8BhA/FGPzfn
	Lq1x5dpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKYE-000000049G6-0gnJ;
	Sun, 06 Dec 2026 22:17:46 +0000
Received: from dispatch1-us1.ppe-hosted.com ([67.231.154.164])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKY3-000000049FA-3M5U
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 22:17:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candelatech.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:date:date:from:from:message-id:message-id:mime-version:mime-version:subject:subject:to:to;
 s=selector-2026-11-03-0; bh=YaxvISA6A2lmJTDCnuDohD5t1wEAZjdDYQ7UYnfAuIs=;
 b=JvPUM4AqJe6pS2IetXNSwuDhi3EhwmwXVZWSUK3Si1f7gUjQqqKqXIadNFXhS6iCBqPeHH4aIK4iZXpMA23dcgkZi8LQ6av3NOI5Nh5l+RVlfayJMuzXZxEKQcoeXf0MR7VKUQ3i7DKemDcRo0NcmiEHHI3kAE17m2rJfNhvc2I/JN2JqQESvEGyyK4uhpRf1xrkqTNIzk3OkJg06XBbGYsoZ8vTdV5iTuajQBDXgkPuIM6vT1pZjRJ35bbJcIMueZEfzvX3DSarC6ps5bYrg62da51gDHirFTZzcgf28QbQvLlQcD5/AhQf806andZN9fVxNUs4hUyn/1fqD34ccA==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from mail.candelatech.com (mail5.candelatech.com [208.74.158.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id B3FEF940071;
	Sun,  6 Dec 2026 22:17:33 +0000 (UTC)
Received: from ben-dt5.candelatech.com (firewall.candelatech.com [50.251.239.81])
	by mail.candelatech.com (Postfix) with ESMTP id EE97160310;
	Sun,  6 Dec 2026 14:17:32 -0800 (PST)
From: greearb@candelatech.com
To: linux-wireless@vger.kernel.org
Cc: ath12k@lists.infradead.org,
	Ben Greear <greearb@candelatech.com>,
	Prashant Gupta <pgupta@hindutool.com>
Subject: [PATCH] wifi: ath12k: fix QCN9274 single-band radios ep_count
Date: Sun,  6 Dec 2026 14:17:24 -0800
Message-ID: <20261206221724.2333229-1-greearb@candelatech.com>
X-Mailer: git-send-email 2.42.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MDID: 1796595454-hZmymbA2eOfw
X-PPE-STACK: {"stack":"us5"}
X-MDID-O: us5;at1;1796595454;hZmymbA2eOfw;<greearb@candelatech.com>;f5823de5d7384467c019f5b3fe34eba0
X-PPE-TRUSTED: V=1;DIR=OUT;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_141736_150535_55414F0A 
X-CRM114-Status: UNSURE (   8.16  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ben Greear <greearb@candelatech.com>

QCN9274 single-band radios (such as Compex WLTE7000E2/5/6)
have only a single endpoint, and radio instance will fail
to load if it tries and fails to load the additional endpoints.

Limit to single endpoint in this case.

Tested-on: Compex WLTE7000E2/5/6 with QCN9274 chipset, x86-64
Signed-off-by: Prashant Gupta <pgupta@hindutool.com>
Signed-off-by: Ben Greear <greearb@candelatech.com>
---
 drivers/net/wireless/ath/ath12k/htc.c | 7 +++++++
 1 file changed, 7 insertions(+)

NOTE:  Prashant did the hard work on this.
I do not have any non pcie based qca wifi-7 radios to test on.

diff --git a/drivers/net/wireless/ath/ath12k/htc.c b/drivers/net/wireless/ath/ath12k/htc.c
index a9241d290534..e57c1d181382 100644
--- a/drivers/net/wireless/ath/ath12k/htc.c
+++ b/drivers/net/wireless/ath/ath12k/htc.c
@@ -775,6 +775,13 @@ int ath12k_htc_init(struct ath12k_base *ab)
 		break;
 	default:
 		htc->wmi_ep_count = ab->hw_params->max_radios;
+		/* QCN9274 single-band radios need to cap to
+		 * the fw reported count.
+		 */
+		if (ab->qmi.num_radios != U8_MAX &&
+		    ab->qmi.num_radios >= 1 &&
+		    ab->qmi.num_radios < htc->wmi_ep_count)
+			htc->wmi_ep_count = ab->qmi.num_radios;
 		break;
 	}
 
-- 
2.42.0


