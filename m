Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE81560A262E
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 23:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AtpBJ9Vw;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pW0qWu7U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Njt0NDBgplh3bt23G6LdvxD4iHMFx96j1BQ/j0jGY2g=; b=AtpBJ9VwMwKofYyCwx7qPr8CQM
	XtdrKMcWSLw7aCBDfRBvwpFCtIZyfIW1h9P8PGiQIIChDIcm/3gQvR/d5HwwetxITD/SXTI3ZwffB
	1Ets/MeqxuVGaEj7SxsfzxPsh3ErNYnSYCKFHQfEDzJV1SmQOZqG113Ttp1nBe4EjxS7AF+Zp1DFG
	HuDhHdSeNa71DEjhmoJPvQpvTnYrI9MOZA7PnrQSEABPOmCbyXjexedIDaA0TavKxAKHwZ6I1iins
	AZiyxIGYbvfvLB2CJeYiscTdra6WLys2EfYHXgwKSS3x/VJgLHRZTwEBm8BkWkKjCo4KZ6pslJYxR
	BjGTofcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHi-00000004Bp5-2bRg;
	Sun, 06 Dec 2026 23:04:46 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHc-00000004Bly-30Sp
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 23:04:42 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c5545be03dcso123196566b.2
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598278; x=1797203078; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Njt0NDBgplh3bt23G6LdvxD4iHMFx96j1BQ/j0jGY2g=;
        b=pW0qWu7U0e/2qlLKfrP/2leLeYvOWJNjFNm2yDrasmyvS2JCQpUU1lh9vST3iC01wf
         ZUT0QxOsOlwUPLdz1osm/hDgVy1LpQ3iG0CMpil3WWWL7NMuzcY/0w84I9ZVFR4j/R3L
         /bvBGK/bqDSiFsycLyYWo+7Wkjz+QIgQAVOflReIi3j6k9NdntLlDRvyTdvAsJ0r4+OE
         LFSyvs0WTx9GMF1ZVlTM6afwWWCLRK4i4tf62su7n+yi/yQnjP/KZKrb6Omh72+JxFjX
         IvEMHPkWmgortwAuStB+1PPawhu1/oya4iXxjLwAsK2owEf/KtWCgDzAr/PZeZz1UKLR
         nGJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598278; x=1797203078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Njt0NDBgplh3bt23G6LdvxD4iHMFx96j1BQ/j0jGY2g=;
        b=hosPKUOt1mtZiJMNiTaamTkXfnlTy/id3y2DJDbYa8pkEmCO1b3tb3EaxBoRUgFKRH
         EuCHSH9ef0Kty53Gs8UR2SJ1SXAcJ3J1dU8WY7Kx9h35StYgJEz8IUUoqGKEco9ackYi
         s547/fsr2YdAo77ylVPx7pgf6znXmbPvAHUKFom0/d4GV9i4jVj4BcgyDcBLU1Od3ivL
         2tYr/gsPrDzH7ckosGjappzkDr5hyGWjftyErBAIMAasqleWM/GtXE5rNP0VQlPRp16Y
         16rlK/krBZChPpj/cMLrcEGwQMepmUgFWd/VhUxHX6rMZ/U47sdcQAy9Y4y3hdrQ9Na7
         ln7Q==
X-Forwarded-Encrypted: i=1; AL+hErEWuxL1q/YHi4tpFSBM1hTt3CWPwasuKuAkXBHq3hTDWB3FAevLODtH/2IocEKGr1QkbExHTqI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEolwj0u4706PurTZmkrRae8Fav8mx3PTgaXw5UPmrzHy2Bph+v
	6L5nyv9Svec7oLymDe8fFWwkgezb8sKcUM1p6V6TDjwOXxUeVaG+gvH6o+3GfQQo3g==
X-Gm-Gg: AZFdTZeiHEfdWea5RthZiE+28eL39gmT+3umIzJPUwaHGfOR3hl16VFofz8mJ2YcK58
	TGOhIaKUFnCFL7J0xyjoqrzzBJpgTjfzRUyHcUIuDOs2DxFvE50wdQuIoX/TgKsdxVdz1d4ialM
	+Obdap4QUEdENYliqd8+9UoMvfhKMrXTTaF44oy0XkJHGhB6koOjq/LMAWyMYaX0Rmq4w0bAp1J
	yK5ySD5LhJgslGvlt65A+FOJQmZuXjQVBskaKfBVqVWgsLRWc5/b0J7gyg2FfrTuFibH5qGDo3R
	Pgoln5yBbJX5NEL5bX8cynDCRJsprM2Qnzj5woPo6M6aY2HjNpc6gPtCHUcVW/CYYeLhEiiLZ/q
	x0q5pVY5exn+jlDlRl8HLgcXg8IzkZlqn3VJEhfuvITZCNZan3qLNLUv7j4ITdKW6s2dZY56nb7
	jYeq0Ks8sMfwZsoQdEgX7P5NXKbebCmXp71hdVe6fRkGVplfV07HJAS6kveAg3W5bci/3dsFHb0
	lRJniLnuXYBSiL0W2EHIFDj5v9ulYUhsxC5kOtvchL1twVJbMOPkrLyxGE79k0ZAGD3vM0dmfiW
	TYDjTXoJE8xKrgRSHuESh43dzuIvfTb2BrDpVn0wXdeW/7T99Db0GZRjjCo29ZCZHL15KaCoCin
	brU4VWOCnXhyt5GsI+rXPXSQOYqBb7EAwGmAR4zRkOqd0kwE8bNBhBgneKkToTFr3k01eR97wJf
	qODNfVaJd0smFS/qBCVM7Qj29RMQvL2fwh/Mzcv43K31n+86jG5BHlxAnTeIsnlBe3oJEPhx+Cq
	ll1hNofNVoUkBZQ4GGU8RVprxRm+dDjP3/o182AKyLUdj7ohZise32oF68o85TkCHP2Gwhq+pDk
	E2DXjzAwdQOBoKLrUSQIh8u14U5TY2Izi9q5onWgc90=
X-Received: by 2002:a17:906:c110:b0:c55:61d3:383 with SMTP id a640c23a62f3a-c5561d30531mr44570366b.33.1796598277852;
        Sun, 06 Dec 2026 15:04:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:36 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 00/13] wifi: ath11k/ath12k: reset and teardown fixes
Date: Mon,  7 Dec 2026 00:04:23 +0100
Message-ID: <20261206230436.620621-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150440_831879_0D209D79 
X-CRM114-Status: GOOD (  17.83  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reset and teardown fixes for ath11k, mostly for PCI devices and
WCN6750, and the matching reset fixes for ath12k, found by an LLM
review (Claude) of the code. They were written with the firmware crash
recovery fixes [1] and are sent apart because of that series' size;
5/13 and 6/13 change ath11k_core_reset() next to the lines that 15/15
of its v5 changes.

1/13: the IRQs requested before a failure in the PCI IRQ setup are not
freed. 2/13: WCN6750 leaves its wake CE interrupt enabled across a
firmware recovery, which then enables it a second time. 3/13, 4/13: the
RX replenish timer survives the CE cleanup in the PCI stop and in a
firmware recovery, and the restart work survives the PCI removal and
shutdown.

5/13, 6/13: ath11k_core_reset() waits for every radio to reach
ath11k_mac_op_start() before it power cycles the device, but each
mac80211 restart holds the RTNL there, so with two radios the first
one gives up after 10 s and reconfigures a firmware that was not reset
yet; and a reset with a radio that is not started never ends.

7/13: ath11k fails station state changes down the list when the
firmware does not answer, and mac80211 warns on each.

8/13: when the firmware crashes again while mac80211 restarts a radio
for an earlier crash that the QMI SERVER_EXIT handler recovers (AHB
devices such as IPQ8074), ath11k does not tell mac80211, which goes on
against the dead firmware, warns, and on a failing start or interface
add shuts the interfaces down; if the firmware is back before that
restart ends, the radio is marked wedged and never restarted. 8/13
requests another restart at once. That mac80211 then ends the running
one without warnings or failure handling is the mac80211 patch "wifi:
mac80211: let a restart supersede a running reconfig", sent to
linux-wireless with this series.

9/13, 11/13: a reset ends by decrementing reset_count before it
clears is_reset, so a reset that starts in between has its is_reset
cleared and runs as if none were in progress. Both drivers now clear
it first and order the stores before the decrement.

10/13: PCI devices recover from a crash with ath11k_core_reset(). When
the firmware crashes again while mac80211 restarts a radio for that
reset, the new reset waits for the one in progress, whose restart goes
on against the crashed firmware, reports the radio recovered and ends
that reset; the new reset then skips itself and the firmware stays
crashed. With 10/13, a crash reported after the firmware of the
previous reset is back starts a new reset in place of that one, and a
restart during which the firmware crashed no longer ends the reset.
12/13 does the same for ath12k. ath12k asks mac80211 for a restart
only once the firmware is back, and its reset waits for a running
restart on the wiphy lock before it halts the radios. In both drivers,
a crash that makes the restart's ->start() or an interface add fail
still has mac80211 shut the interfaces down, as before; 10/13 and
12/13 cover a crash after that point.

13/13: as 6/13 for ath11k, an ath12k reset with a hw that is down
never ends; every later crash then counts as a failed recovery, and
after five of them no reset runs until the driver is reloaded.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/r/20261121230731.1206043-1-julius@bairaktaris.de

Julius Bairaktaris (13):
  wifi: ath11k: free the IRQs requested before a failure in PCI IRQ
    setup
  wifi: ath11k: disable the wake CE interrupt for a firmware recovery
  wifi: ath11k: stop the RX replenish retry timer in the CE cleanup
  wifi: ath11k: cancel the restart work on PCI removal and shutdown
  wifi: ath11k: power cycle on a reset once the first radio waits
  wifi: ath11k: end a reset when the radios it restarted are back
  wifi: ath11k: do not fail a station state change down the list
  wifi: ath11k: restart a radio whose firmware crashes during its
    restart
  wifi: ath11k: clear is_reset before a reset ends
  wifi: ath11k: do not skip the reset for a crash during a restart
  wifi: ath12k: clear is_reset before a reset ends
  wifi: ath12k: do not skip the reset for a crash during a restart
  wifi: ath12k: end a reset when the radios it restarted are back

 drivers/net/wireless/ath/ath11k/ahb.c  |   1 -
 drivers/net/wireless/ath/ath11k/ce.c   |   1 +
 drivers/net/wireless/ath/ath11k/core.c | 158 ++++++++++++++++++++++---
 drivers/net/wireless/ath/ath11k/core.h |  13 +-
 drivers/net/wireless/ath/ath11k/mac.c  | 146 +++++++++++++++++++----
 drivers/net/wireless/ath/ath11k/mhi.c  |   5 +-
 drivers/net/wireless/ath/ath11k/pci.c  |   8 ++
 drivers/net/wireless/ath/ath11k/pcic.c |  47 ++++++--
 drivers/net/wireless/ath/ath11k/qmi.c  |   4 +
 drivers/net/wireless/ath/ath12k/core.c |  91 +++++++++++---
 drivers/net/wireless/ath/ath12k/core.h |   5 +
 drivers/net/wireless/ath/ath12k/mac.c  |  23 ++--
 12 files changed, 425 insertions(+), 77 deletions(-)


base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
-- 
2.53.0


