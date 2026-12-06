Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD84606A33E
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 21:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u47cLAPB;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dItJ4Z7+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q8KD9p4S3XxzDZB4blH53UHRYg5hEOF+XAdDEbVG378=; b=u47cLAPB/ayED5wcQePVjNHoRI
	bed8ew1Jd1Vcboua7E1LDBvhv4CLgupsuqzU/r2TNn3vD+KQbmulMimA9KYTQDsrCx1QaJnb99s9K
	ZqYS3mOziuWv3aaoPZIqlc39BaQmVklqYy9Giedmwr4YMefWmvF5xr+0KP34vVA1kVNdvw5A/zzKQ
	3iUr5h6hg1JJAhPxl5wkPtPxTOf17sVUs70DR/ZKdsWZ9p2irvwrB8rD5WEMek8+PXRP0ZEGh+/ih
	kVThyL1wKyavHWYfPM4kD80UqnF553OBI3OZYHNeYGyj/1klKFJ/at45q95EV+G/kwSQua63U0DY+
	D6QGBBeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsW-000000045Yz-3L3p;
	Sun, 06 Dec 2026 21:34:40 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsT-000000045Wg-2PpB
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 21:34:39 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2972791a12.1
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 13:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592876; x=1797197676; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q8KD9p4S3XxzDZB4blH53UHRYg5hEOF+XAdDEbVG378=;
        b=dItJ4Z7+iszj3ilYivroy7iBvXbWb9b6sHMm7D8Qou4NFrV4yRVAPNZfRhhsq7/H1+
         oZWCy7+LhDqxYXJKUi0sQ6bTbAxm7r4C8ZoCgN5UWXIVRsiRml1qnhHVBh6Euta0sQ9q
         bRQqfX9Fb2HJE6kSVZgL8HLp2tMHKM4Drvap0XjwkU9xEMsH04SV6lQ0Hx5Vz2C2sHFx
         XKXnuJRxEGp2oJUepZiL3shOc29iaDrhJl6n2642g4wt8Bm0FH6IEAck8O3aipkJ/RA/
         tVbUlwB3Ul5fYgKrC9L54b0CXbVgrXEZ1CybnURqUOV54lXQCzNvV6G4ZpRH2m8P6G+A
         dP1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592876; x=1797197676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8KD9p4S3XxzDZB4blH53UHRYg5hEOF+XAdDEbVG378=;
        b=eba+3teJ6VhOvV7o1zYxTSJ4TVzeTnYyIIqKywBQOebv29SN29XSfactJX9k/aSU0B
         W1mvtXFOIKuq2M9vE4FRLNXEearoDXWTSot2ZGUZYiws0nxCYQ/BVRsf0AkEYow9iZl/
         jjqrncd1zaefkv2y9X+6LTT30KeDbormL3OO48SF+qDhlEkfK95dbUpg1CHaPPoDyHHF
         zezUG80YOJTWtUHh/xLOTz62jgi1CTfzmpddT67wTF6FiMq+snncQHmkBSqLPft7G4Lf
         FnNKG/qKtzEpxF0XeuXsvrR7tk7ZGlpfmwVaAyBFDgYEy3/8yLhImIKhKwsY1DuDvfcs
         nQdA==
X-Forwarded-Encrypted: i=1; AL+hErHg9fUO/GG4ciHqiWG7RgFdvr4ZEnlipx26aqP2vuBkGZWR0LvobmFxcbkLWfLTYjTR4HEvIAI=@lists.infradead.org
X-Gm-Message-State: AB4q+uHlnC4Wx5u9n4oCq5hpqjaW3ilMj2xLbe2lSjJfW1YYf3p5AJuR
	9PArzSwmYNnlFrxfgRng1nMqTiVVqTxkHYK1mofG2X3XR7nwMsYU55QlGbqZycsM+A==
X-Gm-Gg: AZFdTZeCj8sthce8Nv93LowgttomHl5OuE3JJmUIJqWchUd9htTS0ppemK3YtOw3xce
	rc+fr6XCZpYoqv+QqpPqr7HhpqVGNmv8NsihpTAEBUWT37mJtabXTDVpTmJ3mE8wTWPxItyh8nn
	O9u8VeOITvSMPqV84ok7p7noE4or7prqaEp/RPR3nNXZmqcDBu6mVq1IxbtAHDn6+VqCV//3mSL
	b8/9dR0XdEgJVQR5wZXnY3Dwsqv/I5RMXeVckmSXvRTxoXqkZA2wskWWRgupHrUjcEeDupLV+SE
	a62l1nzJunuE9A1Y8huJtQHCMy/y+c5EmrpHZZMnKqsFQERkhechJdCzSplM7mwbOVOqoxfr4QC
	bdxP9RNUVyPNjeRC4oJzEO6KwYVZdkh5liBCKjDxzFl4JrgB3wMpW2N11kPE+0jla0AgIiOolBU
	hCA5+s1s94CSsaa334/ke+1sg76FhONh6vOzJrc48PivR9EDEH7geaZEKY89+hPJs1iOl/ocRwD
	qM73eYcY9MEguSE7iyL9tq1xQuWo4VlTS6RwN/KVXL0HPjpS1ufjNwEs9GcNHgfcfJtwaZX/1wa
	fmWlLapAvxPo15tGwsjMMwYgoOm8yK31hHFFc93d0aO2inCX13/SqKGxk/DzNxyWM0rTe2siq8F
	9PAi6l71XKMvroQtmrxlvxuxYoE/HiithkKG0GuEOcTTDtI16N/w5uyQePeRDVKNTNqUBZAJIhq
	4Q2BQvupMXewZ5u3VHr/JstbMcBUr1WNLFlqkz4cbavlbblXrTlfwcgIjkqv+JBFGiEtp7995HY
	4AduJKgFazc786de7qjt53vQQ38ocS+3TBsEPXeoNACczRu+MucFFS5Hw0GZj2MEJ8jUoJLfW+R
	BP+3IugTjUXKNDBxZeiuoUELE537ivsW+TPrOLm4KA+sz1EAaIEQ7H48/27ykHa6
X-Received: by 2002:a05:6402:249b:b0:6b7:8591:4824 with SMTP id 4fb4d7f45d1cf-6bcc1e1be15mr3922654a12.37.1796592874841;
        Sun, 06 Dec 2026 13:34:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 0/8] wifi: mac80211: TSO and SG for encap offload, and the TID of 802.3 RX frames
Date: Sun,  6 Dec 2026 22:34:25 +0100
Message-ID: <20261206213433.2093409-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_133437_653264_BCFF529E 
X-CRM114-Status: GOOD (  13.68  )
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

Patch 5 lets a driver offer TSO and scatter-gather on the netdevs that
send with 802.3 encap offload, without offering them on the 802.11
path. ath11k uses it in a series for ath-next that lets the TCL segment
TCP batches, which depends on this patch. Patches 1 to 4 fix the AQL
airtime estimate, which patch 5 uses to segment a GSO frame for a slow
station.

Patches 6 to 8 count frames received in 802.3 format on their TID: the
802.3 receive path counted all of them on TID 0. Patch 6 adds the field,
7 and 8 fill it in ath11k and ath12k.

What the fixes for released code change:

- Patch 1: a station that sends at a low rate to an mt76x0, mt76x2 or
  mt7603 radio, which compute RX airtime over a whole A-MPDU, is
  charged a fraction of its airtime and gets more than its share under
  airtime fairness. Found by the hosted Sashiko review of v1.
- Patch 2: every VO frame an AQL driver (mt76, ath10k) sends at an HT
  or later rate is charged less than its airtime, so the VO queue holds
  more than the AQL limit. Found by an LLM review (Claude).
- Patch 3: an estimate of 65536 us or more is charged modulo 65536 us.
  Without patch 5 that takes an A-MSDU of about 8 KB to a station whose
  last rate is 1 Mbit/s. Found by an LLM review (Claude).
- Patch 4: on an MLD vif, AQL estimates with band 0. On a wiphy without
  2.4 GHz a station whose rate the driver reports only as rate_info is
  charged 4 us per frame, and on one with 2.4 GHz a legacy rate index
  is looked up in the 2.4 GHz table. Found by the hosted Sashiko review
  of v2.
- Patch 6: the per-TID RX MSDU counters of a station count every 802.3
  frame on TID 0. Found reading the 802.3 receive path.

None of them touches memory safety.

Tests, on x86_64:
- A KUnit test of airtime.c and of the encap TX path (not part of this
  series), 3 runs each of wireless-next, v2 and v3. wireless-next fails
  8 of its 10 cases (2 more need the fields of patch 5). v2 fails 5 of
  12: an MLD vif on a 5 GHz-only wiphy is charged 4 us for 1500 bytes
  at HE80 MCS7 and at 6 Mbit/s, where a vif on a 5 GHz channel is
  charged 35 us and 2086 us; a TSO frame the features accept still has
  its gso_segs rewritten by tcp_gso_segment(); with AQL a GSO frame
  without a station is not segmented; and GSO_UDP_L4 is accepted in
  encap_netdev_features. v3 passes all 12.
- mac80211_hwsim in QEMU with a local change that sets encap offload
  and encap_netdev_features (not part of this series): a netdev created
  as station, changed to mesh point and joined to a mesh, TCP for 5 s.
  No GSO frame reaches its ndo_start_xmit and nothing warns, in 2 of 2
  runs. A P2P client netdev has TSO and SG.
- W=1 builds of each patch for x86_64 (gcc) and arm64 (clang 21), with
  no warnings.

Changes in v3:
- New patch 4. Found by the hosted Sashiko review of v2.
- Patch 5 (v2 4/7): segment in ieee80211_tx_skb_fixup() only when
  netif_needs_gso() says so. Found by the hosted Sashiko review of v2.
  With AQL, segment a GSO frame without a station (group addressed),
  and accept only TCP segmentation in encap_netdev_features. Found by
  an LLM review (Claude).
- Rebased onto wireless-next 59b2054f5e1d.
Details below the --- of each patch.

v2: https://lore.kernel.org/all/20261128160335.1815537-1-julius@bairaktaris.de/
v1: https://lore.kernel.org/all/20261122134228.956044-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (8):
  wifi: mac80211: compute the airtime estimate in 64 bits
  wifi: mac80211: use the ampdu argument of
    ieee80211_calc_expected_tx_airtime()
  wifi: mac80211: clamp the AQL airtime estimate before narrowing it
  wifi: mac80211: need the band only for a legacy rate in the AQL
    estimate
  wifi: mac80211: advertise TSO and SG for encap offloaded frames
  wifi: mac80211: take the TID of an 802.3 frame from the driver
  wifi: ath11k: pass the TID of a received 802.3 frame to mac80211
  wifi: ath12k: pass the TID of a received 802.3 frame to mac80211

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 14 +++-
 drivers/net/wireless/ath/ath11k/hw.c          | 25 +++++++
 drivers/net/wireless/ath/ath11k/hw.h          |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c       |  2 +
 drivers/net/wireless/ath/ath12k/hal.h         |  1 +
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  8 ++
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  9 +++
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  9 +++
 include/net/mac80211.h                        | 25 ++++++-
 net/mac80211/airtime.c                        | 61 +++++++++++-----
 net/mac80211/iface.c                          | 28 +++++++
 net/mac80211/main.c                           |  8 +-
 net/mac80211/rx.c                             |  3 +
 net/mac80211/tx.c                             | 73 ++++++++++++++++++-
 14 files changed, 243 insertions(+), 24 deletions(-)


base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
-- 
2.53.0


