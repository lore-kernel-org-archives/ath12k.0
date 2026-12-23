Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE68606A337
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZZMb4NQW;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OuhiZ+0x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=papphc+g4k1Ds3er1gNyzQkpuoHpbkbmvE8cZzGS52I=; b=ZZMb4NQW8fWT6yXb9yI83sCVgr
	M1UTjbgEVlFCFOOKXPpyWB0Oh48MitnKgjYO6EGg4RzfU8Sje5uTqQArvmSLtbIhyODc/tERts0ni
	xmS/IMzKWEtsffrCPiQNIXa3l+gAQbRFeLKILPuHyW4LTsJRyAuyK1VHIEOpC9LJqNpVkioLcbrio
	Z4v/QjcauN/pD+hfVaKAjPBsfQBKzuyW/69IF68nholFBpfuycQWRwlao5dRIabYzgE2PBNUdmn8n
	GXOi+M6l6WGBsvZJ1K58+4NHrCZ4WQr3YQ6WK+AToxd8euXECw7x3PCfSvp5ZqI2nhfWDr0hzhJsD
	T7/C/7sA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTz-0000000DH3J-2XvL;
	Wed, 23 Dec 2026 12:30:15 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTn-0000000DGrh-3Mah
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:30:13 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c56c8410f28so364032066b.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798029002; x=1798633802; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=papphc+g4k1Ds3er1gNyzQkpuoHpbkbmvE8cZzGS52I=;
        b=OuhiZ+0xyL2OTHOTUlscJ+BWH1u/PrwS1qSi5hYZKy2P98hDjaTfUqgRqtOXKRifrv
         Vg4dQzPpj2PaCs465fdioKzT4BUJXmUe5/xq/AadPJTg8pRP4JJ7Tvg8cyCwNPhQgCUs
         Jr1vB1e/6VQZdgesJiKdPyelYwnJ5SGbAEh6Vc0cOGJxy6xZB+F6+m5AuqQ6gx3KKqF6
         yISVnwPMGIa3F0WzF5FvemHit+Q+h2h5qR+RUOEeXTFRWYo0N0z5quyicyPXpqKoUqHP
         AwgUeq0nsx8Yqm0MJW7OQOOwxekuxSAh2LmSX4YlOi8/Z0/Ua/X7DanqrazEKZFX42vj
         8fHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798029002; x=1798633802;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=papphc+g4k1Ds3er1gNyzQkpuoHpbkbmvE8cZzGS52I=;
        b=G7TTos5WJCt6tz0VM22zddo+VJGcuQRgLV1VeqZMRQsSwv5pTIt/B/5o5TAJJGAQIJ
         o5gzV9hT8fI+6xuzltm73cY0rg70IwLyzd0OK9tEMe0Y2asdTREPaakk/F7TBVa1UQcU
         dZEfEUOhzOPiJ5GNKAbjJP73VGiAeHukr1Lk4vlUtsZDMoLTcvTxBcdkspfUc3+mcgWq
         kOE33EJLZOoG5tOUH1fyVEr2gnc2jmFhlLoHHBMOsG8rfKnLBpC7ADfVj0Ma9GvJyLoG
         hx+MPABxy8wWJPZ+7dd5Qexy0XsMkTC57M6gKhGqLgD3t6aQL3TdBLkJTHs6XN2XfdLj
         DVeg==
X-Forwarded-Encrypted: i=1; AL+hErFykIMphT1jnSbsPcxdlLYTnrt4+3hb1/4ZOqxmJXcvhOlc/3Yn6/KBUJgU/CLjkvm+yqUmy/g=@lists.infradead.org
X-Gm-Message-State: AB4q+uEkISOxNEQ7G/rZgg0JJur0wSra6Xm5wMLC18v0XnErCCHV1bN0
	yF60/vC0KXUXZhivqyAxCj9c6uWFDQlGXrgdWfJdCOd+ChXpAWc6DflxMs1hk2Qe6Q1QYhCiWsH
	hUJWSI5Ss
X-Gm-Gg: AZFdTZdndeKz1E4IokGl3usFLfP0IJPNd6UnfYZxXciVDyxvz2oqIJ33K2GW+swIa6m
	u9rANh1mPilyYkl50l2ywbWQaI0D+dqAQK1wKYfw2sOy7QhkYCc5+His23iP5+0E3oPG7M+KtOc
	Z/2hp6NuZYKuZAoU/frVaKYZCgX9SUyMdc8bL85gJ32w3lCHBwMFC+M7Sq1yt8Fd142T1QiLY/e
	AvVngQoUspeovenmby/6s5cKivKqGSpm9LGGKg0g0AIqceUFFLMzh4bZiUJpA8SWA82RC0WeN8I
	7qpfDtVjM329FyatefTox+tnDy1Dy3R6dtDjH0rmAKHhpQ38vfEenIRuS9tMmDo42tYO4ag6Fmb
	Tu7Gvfe+QsqZOlQ8xLgRs32orkhyZ0gTfuTQu3/NcnaZgSXXgNpcZ8sSQ37RdZ1TWW8kdK1pN8c
	P1ODwfWDu4K7eBNC3VwkbjKkJY1Mu3W+P0R4doVvezyeUTxCiL9lOdx15gLC17QhAIxZmiKTIOm
	IeYSECipkaepD3OpRmHdjhYjMHjBr+MkPjNGOyeAyc1faGrLmh2aBPeWxmsU0oTyM1W/KMv4Qc/
	fY9gBoeRjKHaav5IlsrzDmycF18QbJX/v2PTk8mFudHDpjCBmP3G988ipMhTF7Pjwi3rGaAYHtE
	7WsBdkpozZHsfIauUsiqWtzSTDG37xIaeamLdDfeLstnoGJvfV/wkeI6+WCMXTZLZ/ivgsq1sqa
	WEyeVPeKTD2v7emt+mIdkTVR7Wtsi32AxAm5tQaBQnp3dvZxpiGySg9clsdTvb7V2VtFMrf41Xk
	o5idzPFZeiu8jHL/VttswhFraQpPXO7smbthg+LQ6DRAOpmYH6hLBzmBklqhQ4bWZPAh7w212rD
	jb1SVT0x9fEWRRyws16L3VCCkE5ZHW/dpQ==
X-Received: by 2002:a17:907:9495:b0:c59:9c9d:56c with SMTP id a640c23a62f3a-c59ea825a4emr401562766b.19.1798028515877;
        Wed, 23 Dec 2026 04:21:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:55 -0800 (PST)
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
Subject: [PATCH ath-next 00/12] wifi: ath11k, ath12k: HTT statistics fixes
Date: Wed, 23 Dec 2026 13:21:40 +0100
Message-ID: <cover.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_043004_308097_204844E5 
X-CRM114-Status: UNSURE (   9.98  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
Message-ID: <20261223122140.YiyXtqF6LxuunxquWCbrdwYzSbtXtb8fNwn0MLhvMW0@z>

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


