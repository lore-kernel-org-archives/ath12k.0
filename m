Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74460606A31D
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 00:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eue4Nhqi;
	dkim=pass (2048-bit key) header.d=candelatech.com header.i=@candelatech.com header.a=rsa-sha256 header.s=selector-2026-11-03-0 header.b=Y3c7xXxQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r7jayucg6A1WWTkrmGZw62y141rvyTYIqLIognPxn8g=; b=eue4Nhqinvj8RxGmt1NL9h8DU2
	75NeIVSGsg9bQ0KghWpKpuT/w9KY8ew49LWIgGyLMrGUS0wVDTUZHzqk2zqjzyXwrBkFc/tFoWXaB
	dfBUifYIn8fj+kntUgh2qz24xI+v0QYJn9CSEj70qHNx7DuuizbdZFaMEpHwnh0PHWtIBuYX3MI63
	fpVpMOvvq2YIAefgMO1e2dCXTKmmr/J8GQe0zPU8S4gxCyFYu4OttSUPtNX5K1/NihjbGDU9MJ6mQ
	BQ70UzQvM0BaMM3q8DfDmOamfx4eLuDSrhKjUzrV/JuKjG9/aw4KLqOLWfC9IEcoqTyhHsBjE72XA
	hKiEgRpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRfg-0000000DTrV-3OCc;
	Thu, 10 Dec 2026 00:06:04 +0000
Received: from dispatch1-us1.ppe-hosted.com ([67.231.154.164])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRfd-0000000DTqP-2iv3
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 00:06:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=candelatech.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:date:date:from:from:message-id:message-id:mime-version:mime-version:subject:subject:to:to;
 s=selector-2026-11-03-0; bh=r7jayucg6A1WWTkrmGZw62y141rvyTYIqLIognPxn8g=;
 b=Y3c7xXxQldV97NhNWxlyRdmm3Ha+TDaHgk1kXivr6+oj1Pa5QC6KmHSVdP6Ob002bM6z5nE4BfBSmnxP3tHA+GWUpeZkRXz4qkjM82dx4nh/hUjmUne4/gKA8V8g6NLAGekSal4/B1U9jWMcK1u5MRp3WscQRxjDJ1gZiTEWlsDIEKxMsRD2EeYkuobt2/L3vIdMNcG/3mJNvcubBkoXNdzpB0NZjlS/mqpskBPWLLjsjMbiPWQP+y4UPfrvmtsbDRm4YcQtHmsoZbGPPOTuRX5qX1cC9ljHhJlwSejRO/oqx/K+FGSFlf6s7qTKx0jH5LdzzkrkiAGk3Kq3UTzzVQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from mail.candelatech.com (mail5.candelatech.com [208.74.158.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 6F7FB900089;
	Thu, 10 Dec 2026 00:05:59 +0000 (UTC)
Received: from ben-dt5.candelatech.com (firewall.candelatech.com [50.251.239.81])
	by mail.candelatech.com (Postfix) with ESMTP id 42BB760370;
	Wed,  9 Dec 2026 16:05:58 -0800 (PST)
From: greearb@candelatech.com
To: linux-wireless@vger.kernel.org
Cc: ath12k@lists.infradead.org,
	Ben Greear <greearb@candelatech.com>
Subject: [PATCH 1/2] wifi: ath12k:  Make debug macro easier to use.
Date: Wed,  9 Dec 2026 16:05:54 -0800
Message-ID: <20261210000555.3758892-1-greearb@candelatech.com>
X-Mailer: git-send-email 2.42.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MDID: 1796861160-WzrW4obcvl5E
X-PPE-STACK: {"stack":"us5"}
X-MDID-O: us5;at1;1796861160;WzrW4obcvl5E;<greearb@candelatech.com>;1d261a5eb7ce79ff7748be14410c5123
X-PPE-TRUSTED: V=1;DIR=OUT;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_160601_774462_872A99DA 
X-CRM114-Status: UNSURE (   8.59  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ben Greear <greearb@candelatech.com>

Change the 'mask' variable to __mask so that one can pass a variable
called 'mask' into the debug macro.

Tested-on: Compex WLTE7000E2 with QCN9274 chipset, x86-64
Signed-off-by: Ben Greear <greearb@candelatech.com>
---
 drivers/net/wireless/ath/ath12k/debug.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/debug.h b/drivers/net/wireless/ath/ath12k/debug.h
index 658b8083c9c3..fe7287444cfa 100644
--- a/drivers/net/wireless/ath/ath12k/debug.h
+++ b/drivers/net/wireless/ath/ath12k/debug.h
@@ -65,9 +65,9 @@ static inline void ath12k_dbg_dump(struct ath12k_base *ab,
 
 #define ath12k_dbg(ab, dbg_mask, fmt, ...)			\
 do {								\
-	typeof(dbg_mask) mask = (dbg_mask);			\
-	if (ath12k_debug_mask & mask)				\
-		__ath12k_dbg(ab, mask, fmt, ##__VA_ARGS__);	\
+	typeof(dbg_mask) __mask = (dbg_mask);			\
+	if (ath12k_debug_mask & __mask)				\
+		__ath12k_dbg(ab, __mask, fmt, ##__VA_ARGS__);	\
 } while (0)
 
 #define ath12k_generic_dbg(dbg_mask, fmt, ...)			\
-- 
2.42.0


