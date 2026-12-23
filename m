Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87393606A68B
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sIZepNru;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oHTT8F5P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=; b=sIZepNrudFzaFq
	ijJc+iVgYKT1u1rWCMH9BlC6JudE1HdX0xQsJgXY4ttARVMfquRo2EwwWtK9QT3bXwSu71Ia3w+wB
	LdxhmAKDXbluOiaP628xvLiJw29pU+3K3aQdB9rlh2/pEpkUl4ncsqNF7Xu+a/bbLYxd69fl5raoX
	MU3TlIepw0iht+nMCN673sFR+VffB2/f/5UgJRVjsK/6d65mgcof/sCLIv6L7+fltHu+s8FcLXhQd
	8k7cifaboZFH1KEpv/RoEThRz+r2Eus+FNBV6k7CrnDEj123zT8JVNdPrJD1BrwhpQYPNANIYKIzQ
	H34O7+9Bkq3C1cnP0YQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLMM-0000000DB9Q-0MG6;
	Wed, 23 Dec 2026 12:22:22 +0000
Received: from mail-ej1-f52.google.com ([209.85.218.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM7-0000000DAFx-1Vd3
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:22:17 +0000
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c566eb60272so296217966b.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028525; x=1798633325; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=oHTT8F5Pj67++Cux4sVw2j6gdy1ZMAhL595dyaqK8eO3GxALxtTlPoXqqvidq4oX9+
         vdchO+9f5cmpZPsWkFVBV9fO7XwX85894Tz6kIACk1Hr0m3iQAbWcVSNaS6SAE9GdiAa
         aKhlHY5aLIOt3sEboqbAGvUidfpEYFXOfkP0vNIRy+Z0d/OhKQ2T6X66fdDeb1C8jZXM
         gbez43sEGMruvGTqjlcoHnHvX8uDk0CisHAOlMsSl3tg7Vmk7G9Zd0bThz3dJsEk7tpS
         TeM8y7pw+ln9hiwma/necsMvvPL75nxuLYgyvZFZmgMI92Rl+atcFtiCupttxnDPTUV0
         4FvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028525; x=1798633325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jduPV3A5EGYbqFxvKmwOR/D/Q2FtZULAuIEcQFx4BT0=;
        b=OYnwfum5WPDwIiUwNsID/TAmpXjE9++f4G8rt0G9ViMP6y5Vdbj2HlTLIPsxHVqrl8
         BZaAHlefzwsOhp2nyncNrdlh01YgVgw09N8qyBax71whSKDETP6KVRZOpeAmvMOD4wfB
         4wsvhJLkaDID4goqryoo0AtAUut7drgHxtbBAif8Lx+0WqumMh0Nrs57fA74lUw6JR8+
         fpdQ3rkrmTaxWju5oQapfKMy67SjqPZPdKrKpaDTafOguLEPnFqzmc8W2R1VN0cssxY+
         yUH4XhU++V0/XxyZeSPr5mV4zJSUXo3KJigcAZqnpFw9ybLvPlrLWXqnNGz8scXGkP3x
         NK3A==
X-Forwarded-Encrypted: i=1; AL+hErHJhN/nRxXFLEx9BwKKur3bcU5uDcvX5QThv8+1C+dfWbZzxjsmRK4wp3iqj4iBNLmI5WPw3zM=@lists.infradead.org
X-Gm-Message-State: AB4q+uELb8Au1mTtzreJLBZrE8vMwSWEpSKRSJcGU4NIgXtb65lu0Rgi
	lPesH+5deFj2sG7ygHO4GeiwzBA0We5+msrez1Hso9NKNidlfH8V6ps4nhC53qiT2Q==
X-Gm-Gg: AZFdTZcTX/IIIFpeP+Y2ySsXxDkXoIyeRCRmw4mKcFCC50USlRBA+7shUyTv9UkqFM0
	Sl7pF4zfw8dcRm6myZh+Cucu4RZKKCQDo0VrOG0T6e7gnLRhEYKw+UUjAqLVkKXberPvTbbRwkd
	mhdW0G6iKG/hEm5W6iA7mZ2ioy4QiVFRwZ6wBrza9AuU51Ajs8MsyYKwvmz/6ASGJ83b1ArjBJU
	kB97DJhqIIRZmozR90gErAAM/ptwQLI0s6/g73y1o7GRQz45O15b5beT07yvJXSN7/tBKvBi+eG
	OIOBcfPfZlso2RwpoaZ64l0guzgRpZvo3i8Dbj8E4HoJe5q6uFc8n0aItDBiLQqAxLI5bKLTVvW
	HIb8dVoI0GB1wydoq8PnxReVtjtdfMgLvxY1ECiyOOeq9iQlyQxr397uPusncSZ+SV5vSS+rEvf
	dBsbCN3bPtdmnxT1IOMVE/evIXbznVJfHWMuP13tlGTwjqBvrrJS5PpBxPhGSxIORGCzjaJVG4d
	nklEj71NfKXTwr5gq4cF6l6LZucjZwt6AxDY9z+6YG7m6uKPwGexFL2FsM7scouZqpHJFrmwDA4
	LSCYfUogT3bWZMAmw3zb0o6QTZx+tBy/y8IKXSXEsnPiZAFdUlddTCq0e5BeOHn/rhyF8wRFGyS
	PWq47LhByKKIYFlC7Pa5F8PhTcvNr7z55kRyzkR6T+IH+O2aRJ2YPo3SRRRsw0NcBk4XvIREEdv
	TJjAWKmTOaPrcU0hjvf6LTCFI4sb0agr0P8bflTK1MB7gWHL82DyU5xw5JTu6FVJyYbV2wh9Xp7
	YgPWMaj74FUiukLAqI1dRTsFP+ZGVo5dWntkeUaHu4fAJyiWMPkpX+8gk/J4vothsX2QGwGyAst
	KLcPq6ln0/94um7nvxkLY2NH732gUX5KbA==
X-Received: by 2002:a17:907:7b8e:b0:c55:822b:18c9 with SMTP id a640c23a62f3a-c59ea805c37mr447088366b.27.1798028524786;
        Wed, 23 Dec 2026 04:22:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:04 -0800 (PST)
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
Subject: [PATCH ath-next 08/12] wifi: ath12k: print the probing count of the DL OFDMA scheduler
Date: Wed, 23 Dec 2026 13:21:48 +0100
Message-ID: <4ce5568cccb528f06cb4db1e57a574dff197586e.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042207_540534_73F4B815 
X-CRM114-Status: UNSURE (   9.21  )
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


