Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED425606A6B2
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s5IpPVzm;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=gXvhsMH7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ORRtqb0kuKy/vrq6J//1ZzlkchhRQy2rZENTUmc1b5o=; b=s5IpPVzmeGRiOnBcyvt34jVraC
	tF08buN0rxtYX3NFaF8VvGMoM0s5jS7QVlqHFh98yBoBV/lWDrGWBc2YUHTu6KMkiduWG3x9/qPDi
	TY5rVRZ+6X2QMrqSWuk+HAFZJSIWffzhOxmANequV7jtFHQ+MDLyODYQYUKw1+TpyJwgmBqdzdVKX
	rG7OAhl+Dz3mTTev0N1sscN7D8IbUFyQO/FNYOfBPf98bkjUI37c6E9++bz6PgjOC4iaJsbExHLyU
	dsNY0F4vepYY2BjAP05rJetxgepsK0oWN9q2U/DT6nT6jdufi/UB7GF1vA+jHTn5HyWjotRBPCVmr
	MT1/VRMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCb5-0000000BzvV-2aK0;
	Wed, 23 Dec 2026 03:00:59 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCb2-0000000Bzu7-0sGD
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 03:00:57 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c5552e47aa3so197214266b.3
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 19:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994854; x=1798599654; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ORRtqb0kuKy/vrq6J//1ZzlkchhRQy2rZENTUmc1b5o=;
        b=gXvhsMH7PzvUgIkDjnaojGHrUSFtZHTZcVZsGc4NAaRNS8L3e3BEeNFrQfzEsFv4hp
         XXw7ryYrHbEeSTvtwnzQaWASnmiglbS/6PY11ZuacCASfRukHefvgv/m0a+qyXHedTtO
         3WZWpnpMdkSA19ZH8MxkWEyPgqNQnfHxbtvf+23QoiKEZRnlatoHtP1rQtf0dB7FydoA
         Ozf72cO1echWTP9cFyKEA0va6X+PsYMOLmq8/3YYssZeltm8l8TBgjaS1yJ6ztK856ps
         35JDx2XGlBl8CqL5SHQjHfBDSAMBtBrJ6+yNYKfwdBriyA3SMd2aJ40AmY6E2ph1HCUu
         k/oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994854; x=1798599654;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ORRtqb0kuKy/vrq6J//1ZzlkchhRQy2rZENTUmc1b5o=;
        b=NjnJ1W7vvX60+qyPLHtTXtk+48BMJoV1oasCCHGkcvfmauxQIbWo4Tf2fmu0B8ii+Q
         GrYbcymjA5WXkbkZQ9xuXQt+wZlwS9+3ujoRzHCT8qTK7P6PPQhHJeNztOy5OE5ebfYC
         f01vNGwTHtVf/FbwdrWXdIplb+2NkcOVsi+BqFkCAgz1c9vm7ZAxW8GISNh1rYLklxO/
         W/OBURcmrvq+Yrkueeesach3xqqeZ2+RE0aOvCOsSeCzcpTvK1A/ESRzyfmftJDCkFBo
         xanL1655kLgLaEVnIgcdFzSGwz65/E+NhYKRPlr1vTQJbj8j3BN4fZHyKV/UY+cF0iaS
         ri9w==
X-Forwarded-Encrypted: i=1; AL+hErFwW96jsdgwtFfAbrP8kI2vCznN/zVKLYXzsaj5AFnDPYoIkykUM2s8a7sQ77yFV2ZkHiCrXM8=@lists.infradead.org
X-Gm-Message-State: AB4q+uGlcLifBO3cYpPJvGCnlja2WRgNI74VXDCotGNRH00QcJJO6+1n
	Rjuxi2ARNgkuFPMaCwQR8qnodwm+e9vN7fxnUVBVx11WZu2p+A8THniiw+CN1FnMHA==
X-Gm-Gg: AZFdTZeFIvhWDesuFw0OzXcXd3n7kYmPBklHa6+r3Me35oSqzPcy+kmspBPs/1wB/wJ
	9kDtMnL304ekweWNO3fGTws49oCGfUgikk5FAk67YOZTaWEm3lB61QI+1rjsGB9ViMJcaAa3aHs
	oAj4INx7wzstIRQdR+Qb6B57pn3cRVXn2NjoKKcJvdLDSfRp7o2+CbWf0sQoHXNfKC/Zmhx9vGW
	DpQ0UyZSJR6dRW869YyyXB5qat4RYSZ6tplR65fod2ca0cvnJANAoJiRpAX6P4STl0hgfXTth2k
	VB87YBkMCb/M/A6yrEK+iifbe5UE/BRv2bbCQGwnP2xU5cG8suHHULGH5vhNdfmknTz3lfShbqq
	gcnsBQwfIOGV3VSTV8YRWekFlx6WTCuTs/uVbiKOXhrfcu/CPO9J7g2pjnqp8AHsOgcUQZF1DcE
	xd8wDiCI4UNk2QyTAAdTP07k5IfooDVAJTYj+s6xTY5lcoJTpdtctfcYVmE4CifFkT2YmR49ilO
	wzEWh80kbH6BoQRaVka8tQlbFWwK+GJHhyWQwsHPp37+KhYPISO7lTv7A9O8ipm3oLC32Ze+tLf
	jsKqkP40mMMJlFwoB89lxq1T8Gl9ODoX02RJ1MKUnZI6dHDhFUMr53Cqrf6vr+9NIY1BGXFiE4O
	nyGVop+fhYlgcyJiPhSFPU1doQUZU5CRcUcuZpnb8LXUU3scG9AUZNCMAAj3HrhHYz0MU9USeWe
	ASBfXhLO4cZR8VaIs+blqAa5NzYgB1JBcKpfVXInGBHKWO0lwWrMJVApyiDWizLAMJRfMsXV/Zn
	u1lAs+H/mNhGuqjePKLfhNzq3QPk9A8c4mlLfn4npLxT9k1SCODovQcKLDMGwooLAdUMUN9J/xe
	nIfhm75AVUd7+yx45IOkAU7iNC0KVlb/Rw==
X-Received: by 2002:a17:907:1ca4:b0:c54:9fc0:dfc9 with SMTP id a640c23a62f3a-c59ea80262fmr298826066b.13.1797994853683;
        Tue, 22 Dec 2026 19:00:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:00:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 00/15] wifi: ath11k, ath12k: RX fixes
Date: Wed, 23 Dec 2026 04:00:34 +0100
Message-ID: <cover.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190056_306789_CBF9F77E 
X-CRM114-Status: GOOD (  11.93  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RX fixes for ath11k and ath12k. I found them in a code review with an LLM
(Claude).

1/15 and 2/15: the drivers took a frame with a wrong checksum as good when
the hardware does not look at that checksum. An IPQ8074 access point
answered 50 of 50 ICMP echo requests and 50 of 50 fragmented UDP datagrams
with a wrong checksum, and none with 1/15.

3/15: with frame_mode=2 a station can send under any source address. An
ath10k station in 4-address mode sent 200 broadcasts with a forged
source, and all 200 reached the bridge of the IPQ8074 access point. With
3/15, 0 of 32 did.

4/15 to 6/15: flags of one MSDU stayed set for the next one of the same
reap.

7/15 to 9/15: RX buffers and link descriptors leaked. 8/15 and 9/15 need
a fragment behind an entry with an error, or one that is received during
a CAC.

10/15 to 15/15: missing checks of what the descriptors say (10/15, 11/15,
13/15, 15/15), a wrong DMA direction, and a debug message that reads a
freed peer. I know of no firmware that delivers the descriptors the four
checks are for.

I tested 3/15 and 8/15 to 10/15 with KUnit tests around the driver's own
dp_rx.c, in QEMU with KASAN and lockdep. The cases for these bugs fail on
v4 and pass on v5.

I used Claude (Anthropic) to help write these patches.

Changes in v5:
- 3/15: v4 also dropped the 4-address frames from which hostapd learns
  that a station wants WDS, and such a station could stay without its
  interface. They go to mac80211 now.
- 3/15: compare the address after base_lock is dropped, and access
  use_4addr_set with READ_ONCE() and WRITE_ONCE() (Sashiko).
- 8/15, 9/15: new. 10/15 returns the link descriptor too (Sashiko).
- 13/15: corrected the message, 14/15: corrected the Fixes tag (Sashiko).
- v4 14/14 (monitor reap timer) is gone, Gaole Zhang has posted a fix:
  https://lore.kernel.org/r/20261216093803.696747-1-gaole.zhang@oss.qualcomm.com
- Shorter commit messages, rebased.
- v4: https://lore.kernel.org/r/20261206164412.2654357-1-julius@bairaktaris.de
- v2: https://lore.kernel.org/r/20261128172220.922376-1-julius@bairaktaris.de
- v1: https://lore.kernel.org/r/20261122210525.2076058-1-julius@bairaktaris.de

Julius Bairaktaris (15):
  wifi: ath11k: only trust the RX checksum of a frame the hardware
    checked
  wifi: ath12k: only trust the RX checksum of a frame the hardware
    checked
  wifi: ath11k: drop decapped frames with a source other than the
    station
  wifi: ath11k: clear the crypto flags of the receive status for each
    MSDU
  wifi: ath12k: clear the crypto flags of the receive status for each
    MSDU
  wifi: ath12k: clear RX_FLAG_8023 of the receive status for each MSDU
  wifi: ath11k: refill the RX buffers of a reap that completed no MSDU
  wifi: ath11k: decide for each REO exception entry whether it is
    dropped
  wifi: ath11k: return the link descriptor of a dropped RX fragment
  wifi: ath11k: check the pdev id of an RX buffer cookie
  wifi: ath11k: free the rest of an MSDU whose length ends early
  wifi: ath11k: fix the DMA direction of a reinjected RX buffer
  wifi: ath11k: check the RX error codes before counting them
  wifi: ath11k: copy the peer address for the RX debug message
  wifi: ath11k: drop a raw MPDU that comes in several MSDUs

 drivers/net/wireless/ath/ath11k/core.h        |   2 +
 drivers/net/wireless/ath/ath11k/dp_rx.c       | 367 +++++++++++++-----
 drivers/net/wireless/ath/ath11k/dp_tx.c       |   2 +-
 drivers/net/wireless/ath/ath11k/hal_rx.c      |   3 +-
 drivers/net/wireless/ath/ath11k/hw.c          |  22 ++
 drivers/net/wireless/ath/ath11k/hw.h          |   1 +
 drivers/net/wireless/ath/ath11k/mac.c         |   2 +-
 drivers/net/wireless/ath/ath12k/hal.h         |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  10 +-
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  11 +
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  12 +
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  12 +
 12 files changed, 333 insertions(+), 112 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


