Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1097E60A5BFE
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u5UbbC5V;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VzMxhtW5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qn+luHf0YDmWW9Ytcb2pupTaIC7UNTKeIYQyFb1016U=; b=u5UbbC5V7jFlEhQ6ByTk1fy3jQ
	rhTYadswYdAqL/EQI9Yla8t0Uo+H/I9F2/onW43MQl9hnaMca0tsJTQZwkMJ2AOg6LHWkXWu/V97O
	vBfy9LBtgjxZlFOcHQEgq9qsfTLoFQbZxnxFjabCFsHSuH8qRckirXpNI4oc82hNazFFUW25FEq0A
	t+M3CUIFlucoXWuPNrWdtIJJjbMfqd2/Gr8QBXcrFUUfltxB/g7SE59cC4RBTBij64Og7+eg96trY
	o+htQ1lMPD0a3lOgioBUUICpV5ZZL6lT6QIIKAhzbzeIYynm4Y5k4fHwMr1VBpPhIVYcP8AbA2OrK
	mauhm2dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLe-0000000D91y-2o81;
	Wed, 23 Dec 2026 12:21:38 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLV-0000000D8hC-1fPu
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:32 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c5588e01920so333190666b.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028488; x=1798633288; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qn+luHf0YDmWW9Ytcb2pupTaIC7UNTKeIYQyFb1016U=;
        b=VzMxhtW55BESf5uEAj6fqt/LrFuma0sJcxdC/AsppqSqTBCHIjvvm4uPT/leHvyYl9
         SRLmeEottDGsS2OOCLRWix+AeF9tc8wkmI5lW/NkWGngB+ZIOCWnllon1CwHO+/ZcBgQ
         5sxeR2xH6ZHGJZFWd8IzGcAdr7WDWUneR5bjrmbtqIr3gzZJKSS3NGIf4P6szK4jUTnW
         cv2AbkVA7d22R+Qd7H7dqjX7rwe/sJQOeii1mPCfP9Wmh2WPrsCV+dgwnYXGKULZacx+
         F1aOvy50mp1TKYY+QVKEBfqGTc6GkzxZUusJbPEsRq3VapJBcq9jX9hCWNDx8Qt3R+qJ
         mKPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028488; x=1798633288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qn+luHf0YDmWW9Ytcb2pupTaIC7UNTKeIYQyFb1016U=;
        b=ye2d/yhXxOCsMf9ysnfW0smmgn8mrL2qr4ZkH1qjV7sWT8iFS4K2DGDYdwJtDHbD9a
         K0rOWdSAsCjcDPE/fxIuxsmqtacrzTCvKft3eu1830lrPgrXI0OpGwwi8JjJLZV7wbDG
         TSNypEpjPCG1dIdNCnSnsIHZ7DcUwptACkQPSlj+LfmqWj+HSPccMRXsiPBHC0gB7GhA
         rT5qtP9YRIOAEk6qJXUCl4jqDg823pFutl7YHG7r7u+NFNBbrCy4GXGfORXFZYlozuqc
         fOjNpSqkhLUXGHop1TqRPgJ9o1s1W14oe38hPX/efMC6QAwt2LbSzrhsvsO9zk8hWUtp
         fDwA==
X-Forwarded-Encrypted: i=1; AL+hErFX/usBtBjhTacbXgntySO9kc61EbzydwJ+ltAfI23cnmzrdYSJ4CRXYd3O/JTVfmVfRsGb05o=@lists.infradead.org
X-Gm-Message-State: AB4q+uGbAIvXFuIElcLgbU67neRpb/HSZe0wu41NFcOXgPmiR6YrzReo
	RDcFvAA9q2SPeE3wGdVN5DgOlgnWbeasaQShsOsy5nQJSGHWBhKNRTm2wDfUmjrGdQ==
X-Gm-Gg: AZFdTZe9T5wh1d/RWVpy0HfNdVGXF58p1gf7hgMDgipANtSJtHIztkBT9ban6n07eSg
	nt8GdGg++eZFLD1WEoptNBbp3HRKLPszjX+wXiAMZ98hqIjdDbm3+Dj63Z/qYTw+cL67NsBgrs5
	ACYUfUo9cP3TpG1w6j/amH65uF1Xd/PV5ku5qp5C27fNJA80VpSkTr8GwjEHcKqQTBILZGeo+bb
	5Q7zE6zKqnmTavuyith5uo59fpJ9HwNuk/Afh/MeEeFl5a+TvnxDuGUvXOJh8zhz7MdXqMzN0YM
	Erv4PGO6hjV8VJrEe0ego3ugigGKfT45QGkNsCaf3CZhz7UiB59c1+6cJ9pFkvdnZPGijwYDs4o
	6Pz+p8FycdbRh2qinrExB/E44NB66zmK7X4Bn4hDVn9sQw8MgVQonVOBhdeMV0SivuxBtCaNyMe
	OBl7YEsqU5XKpfP+giuvfhFMoEpKVOz3Qgx9WQVFh/54sXWHdyYiRsMSUdZ0947/kl1GDyrGLgz
	1AkxGMIz9TqK3Gka/jDuLr4nkGr81DEg6pLjU2NVtd2x3D8NyYfW44B5kB+Q+Rj+6kuBIYGU7kJ
	kXot6rp/jHPTMYeRP5jvoqVUmnmgdJWAP73jgTQW8EzCBz3tD0FzWHe1zETjGOHbHiCoikIJPDy
	24YjxoLABQGCZZQCVnnZZ4h5/8jMDDnSgwMYfsPMWjUq0BtB7ElHyFTlPH49QGzNPiwp9fPejb1
	VbUpOyTaXQmdTPo0u3JNYJ77+SNVZFJd06pukwlEuuj2X0kI5Y/6A6tjNrWFeXWzrkerlEwZ2DX
	HUHcjLNz0ddf8elukkYqIne1WZuM/xhXzg6uVIKvwGpKPA2BaMDjCTXxkEuU+mz1XqjImXjaLDp
	NKgQP2KpXJM0Q+M6BxmLYxYHQzJd1LAblA==
X-Received: by 2002:a17:907:d310:b0:c3e:2224:1b86 with SMTP id a640c23a62f3a-c59ea5d4c59mr387343266b.2.1798028487747;
        Wed, 23 Dec 2026 04:21:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:27 -0800 (PST)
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
Subject: [PATCH ath-next 00/11] wifi: ath11k, ath12k: monitor mode fixes and filter flags
Date: Wed, 23 Dec 2026 13:21:15 +0100
Message-ID: <cover.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042129_506388_B3654B33 
X-CRM114-Status: GOOD (  11.41  )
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

1/11 to 8/11 are fixes. The users of the monitor status ring overwrite
each other's filter, and the chips that receive a monitor's frames through
the data ring keep the filter of the monitor after it stops. When an AP
switches its channel, the monitor beside it stays on the old one, and the
radio divides its time between the two (7/11, 8/11).

9/11 and 10/11 let the hardware leave out what the flags of a monitor
interface exclude. 11/11 shows a monitor on an ath11k access point the
frames that the firmware sends by itself, such as beacons.

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, an AP with a monitor that goes
from channel 36 to 44 sends its beacons every 102 ms after the switch, and
every 204.8 ms without 7/11. A monitor without flags captures 87 frames in
the time in which one with otherbss captures 88, control 111, and both
together 347.

I found the bugs in a code review with an LLM (Claude), except the one of
7/11 and 8/11, which I saw in a capture.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (11):
  wifi: ath11k: do not warn about a vdev without an interface
  wifi: ath11k: tell the firmware the real size of the RX buffers in
    monitor mode
  wifi: ath11k: restore the filter of the data ring after monitor mode
  wifi: ath12k: restore the filter of the data ring after monitor mode
  wifi: ath11k: set the filter of the status ring for all its users
    together
  wifi: ath12k: keep the monitor filter when ext_rx_stats is written
  wifi: ath11k: move the monitor to the new channel on a channel switch
  wifi: ath12k: move the monitor to the new channel on a channel switch
  wifi: ath11k: give a monitor only the frames it asked for
  wifi: ath12k: give a monitor only the frames it asked for
  wifi: ath11k: show a monitor the frames of the firmware

 drivers/net/wireless/ath/ath11k/core.h        |   1 -
 drivers/net/wireless/ath/ath11k/debugfs.c     | 133 +++----------
 drivers/net/wireless/ath/ath11k/debugfs.h     |  18 +-
 drivers/net/wireless/ath/ath11k/dp.h          |  17 ++
 drivers/net/wireless/ath/ath11k/dp_rx.c       |  76 ++++++++
 drivers/net/wireless/ath/ath11k/dp_tx.c       | 177 +++++++++++++-----
 drivers/net/wireless/ath/ath11k/dp_tx.h       |   4 +-
 drivers/net/wireless/ath/ath11k/mac.c         |  82 ++++----
 drivers/net/wireless/ath/ath12k/debugfs.c     |   5 +
 drivers/net/wireless/ath/ath12k/dp_htt.c      |  56 ++++--
 drivers/net/wireless/ath/ath12k/mac.c         |  48 +++--
 .../net/wireless/ath/ath12k/wifi7/dp_mon.c    |   7 +
 12 files changed, 378 insertions(+), 246 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


