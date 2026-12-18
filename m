Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2978606A684
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 16:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SAAoQH5M;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjYtlROM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+REFUIZrnaXlJZhujIJdbaI2nIac82wv0kCLbRZnaLk=; b=SAAoQH5MkcXOQkn0aFj6B5Bjhu
	2vGWC/iPNoaUpn2vW731SjCa+BvOyChKcP48nHVeRcsXX+ugWFPsxz2ujGVJQ6CDy7OOgxOZNeO+6
	mY+gA3F4i3RXlVUPq4w2lDo/ASJ77mwzi7vW25yYuktK+PvlPYXNNo9i4Qs3BZMb8LsYkwv40F/Ua
	BmO4A2p6vuBWBA9lFORHXmowKj9SnQJYFoCfGuNxdx8aIz1oRXp+m/KvFwtuprgWSVW5fJ66GND8T
	XKutTVnzgYHCJcXFYC5w28q9q4wW5beG4YxqOEg23yYKWQdsnGR7BSGGNUWJlaeWNh88X4mcy6i+m
	OM6VReIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeb7a-00000003DDo-2eQM;
	Fri, 18 Dec 2026 16:47:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeb7U-00000003DD8-3oTd
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 16:47:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CF10C45A05;
	Fri, 18 Dec 2026 16:47:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 240C21F008B4;
	Fri, 18 Dec 2026 16:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612467;
	bh=+REFUIZrnaXlJZhujIJdbaI2nIac82wv0kCLbRZnaLk=;
	h=From:To:Cc:Subject:Date;
	b=hjYtlROMlcKT5+ezO6/G8RTDdAhKPNenOLEFLThdxk8OfXi1bf2DNF3xpyEMKUylE
	 ZvTHLkD/dEcrVF7snl5gmcU+/Kke0HHWwSktGj/21DxJTpV62YosPewhGcjYlzJPgh
	 mbdtM/KDOpuVwHylA31qtW7ATO6fkKVISdPVm5OFNJ+j4tdhCJq19l9r7FC5sfp8w9
	 I03KKqhZ/F6PCJSsiXZ9clbl/A9nZ9S0UIQPiqsVSmKCs1m9oGZyvp7U7tjlGni1rm
	 lVRm6bPkMjsS8/zTJ7O2lSRp/pa82Xt63KEyn/eqXJMsgibUZmpqFo4VYnUhXRn1wA
	 Qp96B5Z89kNTw==
From: Sasha Levin <sashal@kernel.org>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	linux-wireless@vger.kernel.org,
	ath12k@lists.infradead.org
Subject: [PATCH] wifi: ath12k: fix deadlock in hw group create error path
Date: Fri, 18 Dec 2026 11:47:46 -0500
Message-ID: <20261218164746.3544038-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When ath12k_core_soc_create() fails for a later device of a hardware
group, ath12k_core_hw_group_create() takes ab->core_lock of each earlier
device and calls ath12k_core_soc_destroy() on it. That calls
ath12k_reg_free(), which takes the same ab->core_lock again, so the
probe deadlocks on itself.

Call ath12k_core_soc_destroy() without the lock, as
ath12k_core_hw_group_destroy() already does. ath12k_reg_free() takes it
where it's needed.

Found with slockdep.

Fixes: 088a099690e4 ("wifi: ath12k: fix error handling in creating hardware group")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/ath/ath12k/core.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 353fb9c5a69d6..1fadb2c935bdf 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -2194,9 +2194,7 @@ static int ath12k_core_hw_group_create(struct ath12k_hw_group *ag)
 		if (!ab)
 			continue;
 
-		mutex_lock(&ab->core_lock);
 		ath12k_core_soc_destroy(ab);
-		mutex_unlock(&ab->core_lock);
 	}
 
 	return ret;
-- 
2.53.0


