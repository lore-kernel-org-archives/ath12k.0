Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C1F606A31D
	for <ath12k@archiver.kernel.org>; Tue, 15 Dec 2026 16:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SYYIU0Zs;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=Mve6SxaQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bofClSbmcT2eG2LGWyqXxaGwljUqoTHW6HY388ShQEQ=; b=SYYIU0ZsOFwk9vVtjLptFsLFCz
	4kYnmMX3LGwLOyxnHCMg13ziytUZaNnDJ4M3kyiPbWcmpmKLu6dn0/38vt1ckplVeEq7cGX1olJyr
	ZcIZ8cPsE2m098GW2Fx8MshLI6oFmphoBFMkXqa4ILEQIpkVFFp8l0w7AtjpBNSAY7fYKrN9wzwWf
	y9tC/TeIF9LsLXlvxQC+go50/le6Eh8pYcHzVjLpVxRz9awLCXTJpY0OqH2wY4qXwU7yS41zxohNd
	4XhcJPdnHOPGiPXbCZ54bSAZoUp5oVwOCduI8a4Vc6GRD4FrJKOdFZOrO30ZoMZNWdhT3Ni0zB83v
	UvPMl5Sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUxD-0000000B67u-1Z91;
	Tue, 15 Dec 2026 16:00:39 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUwc-0000000B5oV-0C5c
	for ath12k@lists.infradead.org;
	Tue, 15 Dec 2026 16:00:17 +0000
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076e86f;
	Tue, 15 Dec 2026 23:59:51 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 0/4] wifi: ath12k: harden firmware WMI and QMI input validation
Date: Tue, 15 Dec 2026 23:59:46 +0800
Message-ID: <20261215155950.95803-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27a6e7e3d03a1kunm27c7045d1f28e6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHk4dVhpPQkoeSRlLHh0dHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=Mve6SxaQpFLOCbi55pN6ODVIwXCqIUy0ULVn9teLZLI5WdUd2bUGMA49nIOcJHHbD8FdcwoJVgvZiMTZEoTUuQS0EkVGGj13WB23oFPIPWIUzgnKEXy4hlvP6vxAXhju24+cxB/dOGxk6jlkTiflMfJtW5vnyAA+dGRGmTfpJ3U=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=bofClSbmcT2eG2LGWyqXxaGwljUqoTHW6HY388ShQEQ=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080005_162084_C915954F 
X-CRM114-Status: UNSURE (   4.43  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes four input-validation bugs in ath12k firmware WMI and
QMI response handlers where malformed or truncated firmware messages can
trigger out-of-bounds accesses or NULL pointer dereferences:

  1. Clamp firmware-supplied HE and EHT PPE threshold numss_m1 values to
     WMI_MAX_NUM_SS - 1 during WMI capability parsing so later MAC setup
     cannot read past ppet16_ppet8_ru3_ru0[] or write past the PPE
     threshold arrays.
  2. Check parse->ev before dereferencing it in
     ath12k_wmi_tlv_fw_stats_parse() when handling out-of-order
     WMI_TAG_PER_CHAIN_RSSI_STATS TLVs.
  3. Validate that the received skb holds total_reg_rules entries before
     parsing extended regulatory rules in
     ath12k_pull_reg_chan_list_ext_update_ev().
  4. Return immediately after logging an invalid msg->mem_seg_len in
     ath12k_qmi_msg_mem_request_cb().

All patches were compile-tested for arm64 (W=1) and verified cleanly
against current linux-next.

Juntao Hu (4):
  wifi: ath12k: clamp HE and EHT PPE threshold numss_m1 from firmware
  wifi: ath12k: check parse->ev before dereferencing in fw stats parser
  wifi: ath12k: validate skb length before parsing extended reg rules
  wifi: ath12k: return on invalid mem_seg_len in
    ath12k_qmi_msg_mem_request_cb()

 drivers/net/wireless/ath/ath12k/qmi.c |  4 +++-
 drivers/net/wireless/ath/ath12k/wmi.c | 28 ++++++++++++++++++++++++++--
 2 files changed, 29 insertions(+), 3 deletions(-)

-- 
2.34.1

