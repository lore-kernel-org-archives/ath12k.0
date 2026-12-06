Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A83F606A321
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WyM6q9qp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=C2P3I4wO;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PTcfFXzc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p2qrEKoNObrrn6x6Z36s0ZzHxdaDNegosVV9wAQ5Mio=; b=WyM6q9qp1tUivI
	v7e4IZWfaPPp2Jo0Y9RXRe01ANsZGn6QLMQGRvSvW9YEGJSFf5pBFrwIQz7YrUXIt5U6UMoKjcbP/
	jHtsi6GeuqMpNf+GLOWU8jNVVQ5f1yTJdLm0VJtsYODN6ZUXXEOZ4qi8MqdMER1IE3SstM5zFWhT3
	LVrsBno2W5VzbLPy3RBsd6d1PqXNVQiF7CqcUuROolaVP/fmuyb7B2x7isbm7FiqvO0I5yPDaBjcB
	X5rVPw+BkSABahEG7TMcEPwPy5XITsc0QMCHWIKr5peeLv1oeY3Rr6An7vC1k18WWYIgvSbm0JHi4
	sJkquztwyzcbAytRlpxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFMA-00000003mp2-0jAQ;
	Sun, 06 Dec 2026 16:44:58 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLx-00000003mDs-27Bg
	for ath12k@bombadil.infradead.org;
	Sun, 06 Dec 2026 16:44:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=p2qrEKoNObrrn6x6Z36s0ZzHxdaDNegosVV9wAQ5Mio=; b=C2P3I4wOuYwbZCk4NrYVCfO0rE
	USMDVPE576RmicgShFRU1E6wJFf4ENGKhZ/eU2tcKzA/JX7/Kp05liPdYbeM4gavL4RRdWMDClgEK
	HIVhRZ98LImrrx/rSdPlpPkFezHYvMO/D3cMrBAxmaGjKgT2qDBys9TEdRh88KzaOS6ashdgV72pU
	8j9wqFxViUqGu6uHxRODhaLPkpWyL2YW6+x5epm9NnS0S9e6vO+C1XbTC8OF0Xh4Q+HhuxKLr43pB
	RvXWKcLQ1/NLpuJ1LvMoQWyN5udboEOq1mQtLo994IQqkSYrA0robdlFAJ5mnciw30jmlyJ8IONJu
	G6efTFXg==;
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLr-00000008xMP-0SJX
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:43 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2764547a12.0
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575475; x=1797180275; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2qrEKoNObrrn6x6Z36s0ZzHxdaDNegosVV9wAQ5Mio=;
        b=PTcfFXzc1s32MYmd+4YTxfs302oLj0fW94imS4x0eV8zC1AYd88AMcVTuqWiSA0Lrd
         HIt7dlH0q49e6RQvhgnWpWcGsdiD//NWi1EgzN4jOtu9/SLtFQ4RsS1N0WIi6iHUvd0C
         i2SqJ8ajXWH6WNx4d1408s96I2t1WQ0YKbhlYAWUPYMngBaaLBtLNc5/U3XqmY5JSdWS
         ejbQRIv9PJlmQLTqVG55gwiDY3XEEgmTytjbBt9rpkyghDo2J5iyXT+rAobUC0odjXuC
         3vKBxkxszLLpWkAgI2dJbyUm2k8/Ue3muKdhJLswE2g1zugX3VnJ2HT+fxBIKtrTjyzu
         f/Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575475; x=1797180275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p2qrEKoNObrrn6x6Z36s0ZzHxdaDNegosVV9wAQ5Mio=;
        b=ooL7MX7H1P9KgrmODGSwXUhNWtTzlLSPgtXOtyKovCDLM6EW4HLP1duBRP0dUUpDgo
         WvMQMqa28e6UBmAU06HgHrlhG5RGg5r9PeUyMFqBuLzUEgXpSahJj9LEJb4MGc/mWaFJ
         6hcw0AdVIekVt8DVi3SGQ/tTXURwCq4PCsscmPz+5O1Xu0Fi89Jf0tpjP8OtCGU4/I2d
         MLFC4uEgewXReV60Q0U4CWHjcTjtGO8rLq5qi/hkU2S8Ai5cGgb2lnGaGRvoxiwGO/OR
         37mrOHF5rvaRAF1gcTqKisL0duNv53qek6RxwcGqkTUWxB8LqXnmxpMoK1m1iolEBm9z
         7ukg==
X-Forwarded-Encrypted: i=1; AL+hErHfxNl5RYAGA2aYJoLr3ocEovrbvNEo9xbpK+scT72Gqf2ku+Jrra1nfJTyotivgyiRW9Mi5q0=@lists.infradead.org
X-Gm-Message-State: AB4q+uFG7tZ9N3q1L4QJYMXrZe58JCw+UJw5D1djFdBjojOCtP/M4021
	M6e5f2Nm3hbBnDcf/BJZvrrOVKBVgZraicIYM5XcjCNyRKN0UXkzJrc+944EWYFe4Q==
X-Gm-Gg: AZFdTZd1E1NZDpLa4+x+X+tZtAvZPmd8v7B9p4fZePKuGhyvcTacruxRkmNa0CwMKCs
	9JHnqnmrxOaDLc6HQk4jlanr0trU+QRJipYfF/C/EMImChmKXYJFDXYpAY9HzLaWYGaZNCcGH1m
	z16xkeikmwZqaYTk8AAuywK2p5hm4Q5LLTsCx7Vf7WdfRqBMg/WXk4ZxqBBihZ6FUTiFl0yYTLI
	ZLkvLLZ94E66hzkDOcBJOCrZNm42W2E6HcOQAAVS1/NtHOgQ59aHdTrpkyS+2Zuf2AxkaYmImKr
	ufK1r4o3/4e8lscAVYRxr8gJxpiqqjIS4UG+glJ6U6U/avw3PKGa+WzI/TxGbn+U8KhIrY6uXyl
	nbthVbP5Ttr8aBRlCPcw0hQzqvQ8UHlh9JhCM1gDtHZ5kLTtw6bLuESRdOn2/HO/0wTKnFhjZrU
	Njv9MS05Al2hFzz1Q+fH0t7EYV+gAMJ2ROrIs93EVm1svyzjKdE84DP2khjwrkk8A8DbojlrqtI
	ULohDL6L9fNTgL172VL+9KasIr+t0UdB5dTLLFXgSc6NT1OLbu8Aw4vSIkKeo8k8DRgxA+eskfr
	2OEqy9NNfc78umo26TKG0u4QcYHVDi8aD6g3BlklG5OmGhTzt1S8RZ9UmAEsLAdZUz5m3PeCZd7
	+qqKWiUZfTK8te9WmDAMQixLZjR/lHtwT3YWPFXlxCSx00/xCgsmKaMR90nV5jq7zsFTb1/q7Ul
	dBxO1viVLNcKuEtpbai/Y34vErhS9xB6iAGfgfCady40qE3QIg4eP2t9YbRq5zZKvnuSZa+JABy
	P3XtotWeFdXAH7VP9v6SLUUNY4mIpPrXSPHErmYH6gNsEo3PWU0DdldX2awNGn5frPO2zOiu+xP
	tBeEr1jtQIkVgdL5SAostorejV+skZQ622duaXSLe24=
X-Received: by 2002:a05:6402:4447:b0:6ba:889a:1d61 with SMTP id 4fb4d7f45d1cf-6bcc1f2fa16mr3827270a12.20.1796575475504;
        Sun, 06 Dec 2026 08:44:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:35 -0800 (PST)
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
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 14/14] wifi: ath11k: set up the monitor reap timer on every target
Date: Sun,  6 Dec 2026 17:44:12 +0100
Message-ID: <20261206164412.2654357-15-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_164439_223836_3E760EDB 
X-CRM114-Status: GOOD (  13.21  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_dp_rx_pdev_srng_alloc() sets up ab->mon_reap_timer only
when hw_params.rxdma1_enable is false, where the timer reaps the monitor
status ring. ath11k_dp_pdev_free() deletes it with timer_delete_sync()
on every target, so on IPQ8074, IPQ6018, IPQ5018 and QCN9074 every
teardown deletes a timer that was never initialised; with
CONFIG_DEBUG_OBJECTS_TIMERS that is reported as an object that is not
known. ath11k_dp_rx_pktlog_start() arms the timer on every target,
where ath11k_dp_tx_htt_monitor_mode_ring_config() and
ath11k_mac_config_mon_status_default() arm it only without rxdma1.

Set the timer up at the start of ath11k_dp_rx_pdev_srng_alloc(), before
the rxdma1_enable test and before a failed ring setup can send
ath11k_dp_pdev_alloc() to ath11k_dp_pdev_free(), and arm it in
ath11k_dp_rx_pktlog_start() only without rxdma1, as the other two
places do. On targets with rxdma1 the monitor rings are reaped from the
interrupt handler, and the timer stays unarmed.

Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 4f2fd68ca4771..cdc7754a65f95 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -586,6 +586,13 @@ static int ath11k_dp_rx_pdev_srng_alloc(struct ath11k *ar)
 	int i;
 	int ret;
 
+	/* The mon status buffer reap timer runs only when rxdma1_enable is
+	 * false (QCA6390), but ath11k_dp_pdev_free() deletes it on every
+	 * target and after a failed ring setup, so set it up on every target
+	 * before the first ring.
+	 */
+	timer_setup(&ar->ab->mon_reap_timer, ath11k_dp_service_mon_ring, 0);
+
 	ret = ath11k_dp_srng_setup(ar->ab,
 				   &dp->rx_refill_buf_ring.refill_buf_ring,
 				   HAL_RXDMA_BUF, 0,
@@ -635,14 +642,9 @@ static int ath11k_dp_rx_pdev_srng_alloc(struct ath11k *ar)
 	/* if rxdma1_enable is false, then it doesn't need
 	 * to setup rxdam_mon_buf_ring, rxdma_mon_dst_ring
 	 * and rxdma_mon_desc_ring.
-	 * init reap timer for QCA6390.
 	 */
-	if (!ar->ab->hw_params.rxdma1_enable) {
-		//init mon status buffer reap timer
-		timer_setup(&ar->ab->mon_reap_timer,
-			    ath11k_dp_service_mon_ring, 0);
+	if (!ar->ab->hw_params.rxdma1_enable)
 		return 0;
-	}
 
 	ret = ath11k_dp_srng_setup(ar->ab,
 				   &dp->rxdma_mon_buf_ring.refill_buf_ring,
@@ -5931,8 +5933,9 @@ int ath11k_dp_rx_pdev_mon_detach(struct ath11k *ar)
 int ath11k_dp_rx_pktlog_start(struct ath11k_base *ab)
 {
 	/* start reap timer */
-	mod_timer(&ab->mon_reap_timer,
-		  jiffies + msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
+	if (!ab->hw_params.rxdma1_enable)
+		mod_timer(&ab->mon_reap_timer,
+			  jiffies + msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
 
 	return 0;
 }
-- 
2.53.0


