Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D52606A68A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rbUvxSYn;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nP43Ne19
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5k/+FRWqIZCiIRk5k09y4QEX85/nuTZWZvjHXqOf9Lg=; b=rbUvxSYnDmdBO8jb2bHWvlAayE
	A38WCl/5caz1vr0TdR2lcbpIX4k1rav76UCk7v1NV9xgnGFF8GEKRG8wuudi74Vtf5iUtrBta6Dqy
	+y1sD3SUJBOEz61Xi2kJ9gFyGcw3Bo075CUKF0nAq5v6Rp+DZFaXWWsR1xUkAWhm6biS0yigjjX6d
	caDVZCc52ZghhmnM0iHUJ3lbBbokeixcFUZNJyWtGcxIGdr/a6EFu0Osy40yXHcP4775dIMjy6dyA
	1qklO6ehIgRkUYhPZWyQumfbPC2ox+omxJvIKQ6t7WTUPlZqg+73MxFHnJoEuVWrGWWV39bUiTaku
	Lz2VCuPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLQy-0000000DDTx-1rqx;
	Wed, 23 Dec 2026 12:27:08 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLQv-0000000DDS1-3mL3
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:07 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c59f95a796eso133243566b.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028824; x=1798633624; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5k/+FRWqIZCiIRk5k09y4QEX85/nuTZWZvjHXqOf9Lg=;
        b=nP43Ne19MYZL3HS+QEXH6nparR0kX8CDhc1et3gtahhNbiXZA4d4TXcGaVtOE/Kd3z
         eDJrDxeNC2JviIggdWvmtKfTMMrxuo4lNib6cPtPtahQLQbNM/1AZQWlbR4NoPAwP1B+
         W2XDsSFBTSZ/ycswP2hkHafIABJc0WeasYOYqUO8ASVXXxUXiQXTDSVgPOiP/6QIojrb
         hsFtTSymKWHspfz68LocdEpz+2/lAJhy0zjTHA0GtUklFWgIcS9H6lExA3NULhWvIutR
         9v3zG0hahlVUSNI7t/9q2cudb6PGFNYvMi8fNGGOPJZmKxm1NlvefB3Zr0g1W1hw0ZI2
         YGuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028824; x=1798633624;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5k/+FRWqIZCiIRk5k09y4QEX85/nuTZWZvjHXqOf9Lg=;
        b=BipmHCJxa1QsUaRPIuWmW8+p7bRUTLbM1Kn66boOg2yxE0YTmn66Pb/0LOM1P2JUpN
         waDXjzQCTZQ56094bZEofesDbJ6/1ixC4xyCwzvFREcQcMTmZNAOoI906YpKJhdkU9MH
         M7zZ6FwUprbb6ZbCQDHNpN8ZYIRDolkDNDa/9N9+CNjnZ94pQio00ADULDajeytB3UQx
         29sz05LkzpfMeQ10ed+sDPG8gyKgn/mXoNSrZXx1rhvW2kUos4a3zmzuL9+y8KivwOyO
         NHe29GYjhgcFYyQ+14QHYwQGTsYytG7GGBsOumb8VzpXNRRjOahnQMQb6vJGIy4Nv5Tc
         MlUA==
X-Forwarded-Encrypted: i=1; AL+hErEIIDf+dohHb4OoVhEzs7TISlzZxKqDRcNYQBrzVlUEzQR/gbHtzJ651BdWbRKumJppk6sk9ZA=@lists.infradead.org
X-Gm-Message-State: AB4q+uF7zQ9Ft3ugWHlqo0Q6qv7g+ky10TjEWq/5HunFx273uiKjeVQ6
	gaBVNl4y+hw9Ky4uG0mZ28hU3NWoBIeiwbGAhBeKA8NbYhtrkDSSnjx9b8ZyzvQ3/A==
X-Gm-Gg: AZFdTZdXN/dD1BpvjvQEy+p4c6m1yW0ZMmAEJeaehcMFo503KZU055lDFG0q1ikA2/y
	m1dLToKmNEOLKf6i1xnU1xkkFU59KBSb3ildifrRDv/yv5fPgrZ5+iK7HEINGI5U1e3wIv2Muvy
	9a6oGETACUBVaf6FE67N2GPngdysDLV3Hpv0OSNtzTjDC8I73lHJrRapzVQOLJJKzUOssLQd0fY
	C5Zi67mi338ZN4jhKdI//yBB+ExwBGpwtK63CKi9rU/7/sQcY+Dx5VbqRlfivAYeiU80bBv6mru
	4IQx0RvtNevZbeaqP59SecZp6a8DiZGpO51O7obFSi2XV6tVp7rDNmez3mWNuUDOSLs5YWOKb+d
	p0C/KaxXNvc9F1+qzfJEu1BRidPRUL1rWUCYX4Ygzr2/OaZrxvzN2wdHD4ieOKzmJFlxkFiAKKP
	IV7EkyuOfwrhf/kvJ2nxuJ123rjqdTtV9nLT/3lwQ8dA1aATlUpk7QwJfEjnqIx+InrbqUK4my+
	HmZeBOlGlxplpFdT/pLLz+q5Z7W59KmI8RxsIZv8pUS2mnbE66qYHt2zmSnZUKVH/KTS9Clp7SU
	TqmKO7K8KPAHmnLFmm5UALOJVlmL0yUgTAZ9ZS2qD0dgw5h/jKuX2z9MAJBPG6d/YF6buMz75Dy
	XodFAqY61BkRsW/gN9+oqyGDwx3LDPMpPjmq4Za3qJoOdf88al/r8L9zTu2xZ9dObbxHwRMD28J
	RIRvEtaILzNtFKsUXKjEWk9G9Lnbe9FpaSMH5FgSWEpgLSx+b8jtprAGFruXK5KLvdfKE929Tl2
	nJHDaTUYEHAwlLfMiEdgUdRRCnBZxCLy4c8Y/Rltmz2jcatVos+xqBLsfzONtmjxuTPpW5wG3Hb
	fIvr8KOhS/iDg/Mw149MHeIGDbFNJbTUbA==
X-Received: by 2002:a17:907:3f8d:b0:c55:f01a:d12 with SMTP id a640c23a62f3a-c59ea829f2bmr384397966b.30.1798028824006;
        Wed, 23 Dec 2026 04:27:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next RESEND 00/12] wifi: ath11k, ath12k: HTT statistics fixes
Date: Wed, 23 Dec 2026 13:26:50 +0100
Message-ID: <cover.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042705_968756_7CF64D3B 
X-CRM114-Status: GOOD (  10.15  )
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Resent without changes. The first cover letter had the Message-ID of
another series, and patchwork split this one into single patches. Please
ignore the first posting.

Fixes for the statistics and packet log messages of the firmware. I found
them in a code review with an LLM (Claude), while adding more statistics.

3/12 and 4/12 fix a use-after-free when the firmware answers a statistics
request after three seconds. 5/12 to 12/12 correct what is shown.

1/12 and 2/12 check the length the firmware gives. They are hardening: I
know of no firmware that sends a wrong one, except that the one of the
IPQ8074 counts four bytes too many for a control frame, which 1/12 allows.

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, 26 statistics types give an
answer, and none of them trips the new length checks. A reset of type 37
no longer clears type 5.

The ath12k half of 5/12 is posted by Goran Sustek:
https://lore.kernel.org/r/20261111204823.88785-1-gsustek@gmail.com

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (12):
  wifi: ath11k: check the payload length of HTT statistics messages
  wifi: ath12k: count the header in the length check of the HTT stats
  wifi: ath11k: fix use-after-free of the HTT stats request
  wifi: ath12k: fix use-after-free of the HTT stats request
  wifi: ath11k: count the last user of a full MU PPDU
  wifi: ath11k: reset the HTT stats types above 31
  wifi: ath11k: print the sent management frames in the peer stats
  wifi: ath12k: print the probing count of the DL OFDMA scheduler
  wifi: ath11k: trace the whole packet log message
  wifi: ath11k: trace the whole PPDU statistics message
  wifi: ath11k: print vdev and parameter in the right order
  wifi: ath12k: print vdev and parameter in the right order

 drivers/net/wireless/ath/ath11k/debugfs.h     | 10 ---
 .../wireless/ath/ath11k/debugfs_htt_stats.c   | 82 ++++++++++---------
 .../wireless/ath/ath11k/debugfs_htt_stats.h   |  6 +-
 drivers/net/wireless/ath/ath11k/debugfs_sta.c | 11 +--
 drivers/net/wireless/ath/ath11k/dp_rx.c       | 19 +++--
 drivers/net/wireless/ath/ath11k/mac.c         |  2 +-
 .../wireless/ath/ath12k/debugfs_htt_stats.c   | 79 +++++++++---------
 drivers/net/wireless/ath/ath12k/mac.c         |  2 +-
 8 files changed, 102 insertions(+), 109 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


