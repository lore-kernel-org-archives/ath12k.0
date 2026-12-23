Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FAF606A338
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kCfnnyL9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=hbnweS7+;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZI3qlsjY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=; b=kCfnnyL9NlttU4
	WSwsv6m2/oso+vaqVdAz+hBf0ihPIoBTgccusXKOpg1syIv30lDKHkaQ5UpwSruoytHZtCsMh4N9Z
	ZlFkVIezZR109kQNeCwfHfV3Mzq4VpcppIuWNzpoIg9y1UK0y+haoyG4nNFA+GjqN9Q5NgdVnHZ5B
	RsuJTkG2VUjw5dKpDC1Il0MNVodIUhZRFe2Taak8RtJQk+AZpbYWs99hL1mXaU+04QqQHq7I33AHq
	DaHefbpI/RKu0MHJlYczB0uuzYxxDJ9TGBoyeEDFSpqc21kYCg9ljxaw4zg/40/F/v6I6Ec+EaCTY
	El04x0YpIOG+aPXc3Nsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRS-0000000DEDt-0yID;
	Wed, 23 Dec 2026 12:27:38 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRF-0000000DDsC-1r9E
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:27:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=; b=hbnweS7+hgkZBLFq5tMN6d5zLj
	a7qv/jfJ/mxH4Wa12s2G/Z7QI14P05iVJLOGTHthuObCDfCaKMB73CLSWb2LLB2sS7gbzBlw3kKHa
	eJrwX1UhiAM5suBd8FgbjlRJPi2UoS0tREfrZWjreBeyCNz5vJenpbDq/ItC/xhtsPOSMNcf/JVzY
	AsZMPLzvDeSC1VpUCPC9phiXus2a60L9V/kQTZEb6bYApUHdhdhKIeNLF47zUgCjgFQhLaJZvrghV
	shenSGGl4W16X2kq/loGo9KwYARqLe4mNGokjHRzYF7yTZoYtwQDvNBs1SoGFy+lA2aVE3Zb24MVg
	TmDWzfMQ==;
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR5-0000000CCEv-2qkm
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:23 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c526cd606f0so256366266b.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028834; x=1798633634; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=ZI3qlsjYroKh6vpmRN+DulbK8JLe2dbHAN5ZyTplNRAEo0nqDmz5nk9MTPjTWvD5jg
         3Xpk7yZuB2Cvq0syEgo19cu5cy8z19YR/r5P2P2RwK1g/K/C0G89dlQKi/61Txf2nBFe
         eLybunkxe5VvFnF6nIvZ9mcGzer21puPqba1VLeFJB96sIfBtWBKLPaXaAygtjMYq96F
         Ub4xACwFi2uNw3CCd5yCkQiHjFodIE12SD2JFmAo9TuY17Tv+wVos53WA28SfKcedTMe
         8SuedoeBTMQ9Lj9SZ990FovLnxUl663bLGhMp3RA3gJ5e4k6Vz88W0bdaaHuEBV3NECh
         EkZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028834; x=1798633634;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=f6iFGuZJgjCCZ1s8Eq/mUMY2AhJ+Vb6HCPCO+iZm/igrblyvLXOMPuIztNhpwwPPZa
         4BAMVXwSffoxML4bPuYvXXWsoj2v4oJQDmIriCWRzm+Xe7SAtk/iL9oQrHFnsDJrq+yf
         YmrF6vv7RQ3DDyvNO6CcAlo+GKsFpLN5ayRXg5sI1u1S3+R3QvvwuEBjxaSUulxYxK8f
         /kzbVLKKBQBIhz4YV5qkjTj8Yo8wcBSMdOkqFNg0qKITi8Uu2klLeXauQV8QQnwH2jyN
         RRn5qIUlCl5UUK3+4oZM/gxjqqYczgheSgfO3F2+aQ/xg1RPGdUgLiKF3wEeIX1wrn6G
         DI4Q==
X-Forwarded-Encrypted: i=1; AL+hErEfiuYb6EMC32MtDaEHEyoQ1ceiaVKXKKIzV79XrfoJThPBB10uLDcQKjkMe+z81UjQ03D1ruY=@lists.infradead.org
X-Gm-Message-State: AB4q+uH1zzd8r2mvEJFcSBA79mKNx/ABBHvcP87rLa26uLiNRgNyN6oQ
	xMAns5wdQp2RQJISwMjHLmmQ1jZ/NVfylp1peQABN8F5IysfDOVZ90yd1lwBCu+4vG6hP99++HY
	avfwtNMug
X-Gm-Gg: AZFdTZd3NX3sQWaZuiLKREG6tI27J/1IjifeJwm8fb+JRCi3/FhzNNBZKXNMxYB5oyE
	xyhR7cloZYRNGjw+Gb8NFXcuF8GHnRiubcFRZDctYZ1QkfYKyl5qfQr01Ayg2FjT209Pj4/vjmH
	0rnxIxO9llc2124K/XcPzMR77FPYeILY753z8jnbxqz0i3qhc5mR7KVAfnlf6JQ62oW57D4eZts
	h/9VHy9fO79LnoTFU32A6d/LxGwYNDLqTMVKnT4kAPUSuOLEyZ+qq/zw8E7zb6jYSumNfh3jvE4
	TH+Z1MZwmWRYbPuWZKCHeZr4DsxunPcq9hPENvydtU4h5fWwRs5Q/DTlUa1froUrc+cr6lsnDqQ
	FfR+ewnq06XTaKOiDo3v+jIsvG/++XVpm5dFMAERTz642hRQ0fA8C69Y5wb2Zq7pjtaPPCkc1wZ
	IytCn2VQ3tkDis65UqUcMqhsVxtqJm/b+RhwJBSs9KkW4/CwRMe79cIQNuBMMAYn/TzRxCbVv/e
	Tjrs+AqqEtVitxZhXgodr1v+EZ7MGWGCF5rdw2cO8bEnh7vR6m5PnXd9IbFeQLknr466Gfd5vjQ
	hcBpJJoj9KMBcYbbJFI3rzB9m/sHnEh6B3w9rEKFVx+uciP3EOy9xOM2Q76qO85a9/9PKGM0kED
	35155rUqJVsQN+wFyQ4qD+yn0ODLhZDISmA0XnS7bLFXCzoe4La8uLGqjNk40otzSUpomR0vchg
	2frIMYjgrHPCacA0JEOr6laI9oOD1tR5UGeLFyjVn6Y6RVh60wh3wl0FgszHkH35o0A+elwHa+8
	olEC93RlCgSTo6dyJqZpvQm7t4HUodGNob4DcIJ5xeNV60CPoLalO/vnL9YZkOotwYyvoRTg/4l
	KLtw3UgwB6D78GxFd/UmCosgOJPDp/P/SQ==
X-Received: by 2002:a17:907:1a8a:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c59ea81c4f5mr377067366b.30.1798028834076;
        Wed, 23 Dec 2026 04:27:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:12 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 08/12] wifi: ath12k: print the probing count of the DL OFDMA scheduler
Date: Wed, 23 Dec 2026 13:26:58 +0100
Message-ID: <4ce5568cccb528f06cb4db1e57a574dff197586e.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122720_842912_CD138F59 
X-CRM114-Status: GOOD (  10.22  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The line rate_based_dlofdma_probing_count of HTT statistics type 49 is
filled from the counter of the line above it. It repeats how often rate
based downlink OFDMA was disabled, and the probing count is not shown.

Print the probing count.

Fixes: 9fa60c6d4059 ("wifi: ath12k: Support Pdev Scheduled Algorithm Stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index 0714e444302d1..4a102a028a44f 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -4396,7 +4396,7 @@ ath12k_htt_print_pdev_sched_algo_ofdma_stats_tlv(const void *tag_buf, u16 tag_le
 				  htt_stats_buf->rate_based_dlofdma_disabled_cnt,
 				  ATH12K_HTT_NUM_AC_WMM, "\n");
 	len += print_array_to_buf(buf, len, "rate_based_dlofdma_probing_count",
-				  htt_stats_buf->rate_based_dlofdma_disabled_cnt,
+				  htt_stats_buf->rate_based_dlofdma_probing_cnt,
 				  ATH12K_HTT_NUM_AC_WMM, "\n");
 	len += print_array_to_buf(buf, len, "rate_based_dlofdma_monitoring_count",
 				  htt_stats_buf->rate_based_dlofdma_monitor_cnt,
-- 
2.53.0


