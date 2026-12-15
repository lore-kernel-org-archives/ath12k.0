Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1728E606A31F
	for <ath12k@archiver.kernel.org>; Tue, 15 Dec 2026 16:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Js4umBTB;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=yeowPS3u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8EfmkbIsl5QXETsFmKxHCCWBH9q0vXFHePw3JyJevfs=; b=Js4umBTBCVwCrc
	khn2IHL7JjcI733ubg6Ug+MlD25tTXiTA31IB+itbdgRVlYBGkdw0WgM4gr4P/uo4eAhMjdsAUWqq
	WHOPdLI/khgbcwsGpqVsQEdfFgl0qjLqtwTCZXFvL6fThsvcUcj3Ks1wwvdmx1tOIzG2vvyyZgtXH
	/LhvH/W209rV9mLiteEs6oeMP6Rf3UcXL3VNPNg1BNmonLXD9lzGSw7Uv1ZSqkcfy4XZ9DPjlJ41L
	OzxvaxaBt+CUZbEdFmQCz59MYsGNgWf1xPU3Z+t36Tn9Jpt2Uc9aoyG+cYHkSkxuAkchZ5zXyk1VL
	KVrO1HSCrUnY45rd/uLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUxI-0000000B6Ee-2IH8;
	Tue, 15 Dec 2026 16:00:44 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUwc-0000000B5oT-1CX7
	for ath12k@lists.infradead.org;
	Tue, 15 Dec 2026 16:00:27 +0000
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076e873;
	Tue, 15 Dec 2026 23:59:52 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 1/4] wifi: ath12k: clamp HE and EHT PPE threshold numss_m1 from firmware
Date: Tue, 15 Dec 2026 23:59:47 +0800
Message-ID: <20261215155950.95803-2-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
References: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27a6e80cd03a1kunm27c7045d1f28e9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT0lCVkpIGEgZTU5MTR0ZGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=yeowPS3ut44FdZ1Lit9DsDxs90YEQU0NduRW1kiJLtqd/H6Zug+0g1c4ggrr1ON5XrFOMPDxux1MGM4ONahGMg/3w6OWWwq3D6l3kgzSdSIO7nNdRoInG3ZySJia/zpGO8a/o0l3Ug9NppQ/+VFpIi+uYhMWtqtElxeNb4Rkcgo=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=8EfmkbIsl5QXETsFmKxHCCWBH9q0vXFHePw3JyJevfs=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080005_200128_8B88689F 
X-CRM114-Status: UNSURE (   7.71  )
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

In ath12k_wmi_eht_caps_parse() and ath12k_wmi_mac_phy_caps_parse(),
the firmware-supplied numss_m1 field is copied directly into
cap_band->eht_ppet.numss_m1 and cap_band->he_ppet.numss_m1 without
bounds checking.

Later during MAC band setup, ath12k_mac_copy_eht_ppe_thresh() and
ath12k_gen_ppe_thresh() iterate from nss = 0 through fw_ppet->numss_m1,
indexing fw_ppet->ppet16_ppet8_ru3_ru0[nss] (size WMI_MAX_NUM_SS, 8)
and writing into cap->eht_ppe_thres[bit / 8] (32 bytes) or
he_ppet[bit / 8] (25 bytes). A malformed or malicious firmware message
with numss_m1 >= WMI_MAX_NUM_SS triggers both out-of-bounds slab reads
on ppet16_ppet8_ru3_ru0[] and out-of-bounds writes past the PPE
threshold arrays.

Clamp both he_ppet.numss_m1 and eht_ppet.numss_m1 to WMI_MAX_NUM_SS - 1
when parsing WMI capabilities from firmware.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/net/wireless/ath/ath12k/wmi.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 75b259990..7d41c09ee 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -561,7 +561,9 @@ ath12k_pull_mac_phy_cap_svc_ready_ext(struct ath12k_wmi_pdev *wmi_handle,
 			cap_band->he_cap_phy_info[i] =
 				le32_to_cpu(mac_caps->he_cap_phy_info_2g[i]);
 
-		cap_band->he_ppet.numss_m1 = le32_to_cpu(mac_caps->he_ppet2g.numss_m1);
+		cap_band->he_ppet.numss_m1 =
+			min_t(u32, le32_to_cpu(mac_caps->he_ppet2g.numss_m1),
+			      WMI_MAX_NUM_SS - 1);
 		cap_band->he_ppet.ru_bit_mask = le32_to_cpu(mac_caps->he_ppet2g.ru_info);
 
 		for (i = 0; i < WMI_MAX_NUM_SS; i++)
@@ -582,7 +584,9 @@ ath12k_pull_mac_phy_cap_svc_ready_ext(struct ath12k_wmi_pdev *wmi_handle,
 			cap_band->he_cap_phy_info[i] =
 				le32_to_cpu(mac_caps->he_cap_phy_info_5g[i]);
 
-		cap_band->he_ppet.numss_m1 = le32_to_cpu(mac_caps->he_ppet5g.numss_m1);
+		cap_band->he_ppet.numss_m1 =
+			min_t(u32, le32_to_cpu(mac_caps->he_ppet5g.numss_m1),
+			      WMI_MAX_NUM_SS - 1);
 		cap_band->he_ppet.ru_bit_mask = le32_to_cpu(mac_caps->he_ppet5g.ru_info);
 
 		for (i = 0; i < WMI_MAX_NUM_SS; i++)
@@ -600,7 +604,9 @@ ath12k_pull_mac_phy_cap_svc_ready_ext(struct ath12k_wmi_pdev *wmi_handle,
 			cap_band->he_cap_phy_info[i] =
 				le32_to_cpu(mac_caps->he_cap_phy_info_5g[i]);
 
-		cap_band->he_ppet.numss_m1 = le32_to_cpu(mac_caps->he_ppet5g.numss_m1);
+		cap_band->he_ppet.numss_m1 =
+			min_t(u32, le32_to_cpu(mac_caps->he_ppet5g.numss_m1),
+			      WMI_MAX_NUM_SS - 1);
 		cap_band->he_ppet.ru_bit_mask = le32_to_cpu(mac_caps->he_ppet5g.ru_info);
 
 		for (i = 0; i < WMI_MAX_NUM_SS; i++)
@@ -5234,7 +5240,8 @@ static void ath12k_wmi_eht_caps_parse(struct ath12k_pdev *pdev, u32 band,
 		cap_band->eht_mcs_320 = le32_to_cpu(supp_mcs[3]);
 	}
 
-	cap_band->eht_ppet.numss_m1 = le32_to_cpu(ppet->numss_m1);
+	cap_band->eht_ppet.numss_m1 = min_t(u32, le32_to_cpu(ppet->numss_m1),
+					    WMI_MAX_NUM_SS - 1);
 	cap_band->eht_ppet.ru_bit_mask = le32_to_cpu(ppet->ru_info);
 	for (i = 0; i < WMI_MAX_NUM_SS; i++)
 		cap_band->eht_ppet.ppet16_ppet8_ru3_ru0[i] =
-- 
2.34.1


