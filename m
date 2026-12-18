Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A6F60A2615
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3UOejBln;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oBbkHtHB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DV6aufvC/yb27iLZfCpcPeKsfTpcRBVFHREPzd5PKl4=; b=3UOejBln8pCe+V
	60+f9hfaRt8Mma/hgveLhIP5+UdKSQv3OkeWZhVcJE8VPdNyDxS7AV/jua/byd2aDBUGH44kNXBq/
	TfXLKRj1icbt1t9jbvQEJrAItHfZgAcYACs9M3JOvYxLEPg6Yrr3Ehpi9gzw5q9AMMXhK0ehTTwxh
	akiAWHvHys6y2vFu5VOK5+WO0wBQnnCHZnRqlcZbyUdFOGU1URxm3bpC0LLXlpLFCbkRs+rNY/o3r
	lv2x5yRyhq6KDf8l/8rfxG2bQQhMH+B4vLTDJqyC1py1ct2FApfJRB767NQwmoEu1h7ScZSAcQQc1
	vPagBYMwBcSJ4S4QL6lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWB-00000002Gq2-47rd;
	Fri, 18 Dec 2026 11:52:59 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWW8-00000002GiO-3QHq
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:52:58 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso2374735a12.2
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594775; x=1798199575; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DV6aufvC/yb27iLZfCpcPeKsfTpcRBVFHREPzd5PKl4=;
        b=oBbkHtHBmBghpxzOFerAeG/nXU0j3olfeCgK/+dq5ra3A17De/lrpVcUeyQ80arwXq
         A2FocBkuPTqHXurURFi2FDWrkPtWh8he8Xww12hgbPacNro0mKxZhzrtRwZDyhQihmlP
         b5tbT7llgPALkdF8UiUKpTI2fb/XtdM1dnUiOQXVeI9C0MsC2ilg2TN6ZN5RLYeGt5ys
         erlli76VsXfhKH5XKTQfZ+afqO8LIz4iC7P5AmZ3AcPd6zFrMXAOv1pCIzgAi6fiaJVY
         xnkU9HcCiywF+83GmzxvnNJoa58RqK9oYbHN659jvNryeDHDxFRxne++s4hZ856EN4uo
         7ZSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594775; x=1798199575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DV6aufvC/yb27iLZfCpcPeKsfTpcRBVFHREPzd5PKl4=;
        b=2szIG43rvhd2q19iJIdI/d+tOcjjFWev0gDXhI5YJVtgHRz97OhEpUT6K/QFRq6Rr3
         XIm4NEOsgW/NDCgg8IPffSO/DBKYlYE57X3IAunTqe0azCWF9zcg+A48eK/1G3G+gp4w
         aIX4Xn1BL/TuZnLNJvaqnbEyE00RcR36u4LK4s8u1V8Jyn7tSjnqsaJQr2CHpntAny/O
         /9+TYZB/RV5qBaig9MyTO2SMySs2uydVbyDPuplz4QFFbTRSUwMz8QXpz4MHPKDSRTun
         nLS+9/CGP37lgcTgKjsJ5Riq+nbGeKsSLN99AxBYCHFUO94b4bWcmg5F2WOW+Vk7qr9M
         mNFQ==
X-Forwarded-Encrypted: i=1; AL+hErGvXBgNtzJf3kvNf7xMjUVozLZSUqN7FOPv2/GsBvZx1Gt15+FZCLdjtU/DiBs2xDxxKQYm3bQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uFALb5G7rEq7rT6QB+vywdhkXWbuaTXPbK2xrL7QlDPhTlNmM4Y
	LYsOStjJw/ZMUfezc8HaFneSewVZ/+2oZOaauibcgmPyNFyrtFb56RNkD/clNMPVWA==
X-Gm-Gg: AZFdTZfBM7SpkWpCiGZhUtzKMgRE2Szd0zynkDe5wEJxqPl6P0TRvplm7CJHACYGlKt
	bz9m4Q2DysIOErA4MsmRGdosLkS6/snjYREnk4Q8iTgyS2er0/lcV0mQaClZVW206bmGntD5Flz
	x9wYhNdHsa7NIKqL97fTRLZfreuPU3xZfC+joyrC2uaJ7NVwhjZXKPu2psgH07xe8Qr0rghZamY
	U+Y9DZkGSlqsIwBNPN+QTvWH3/1axI+RaBxl3IpZwlC7fGwO1ZVVuDkTbuXcatrvI4vlfIp836z
	6LY3SMjCUGZzqmwscEFwAjRENcTdRx1u2H3ZzlW8R8FUZp8q2YvflnIFaOLhdrlXwRZjVrNuuaW
	tHGFOmZ783Cu9D2Xzl3miSiJMvcX3lJu+XJvD6YeFfmfv8P/EM8uEtEVKzV1Q3xO36rREHFo30c
	3zy8O0mqTcS/83v4O4UVUOCIOqQ1wZU01jDJeGqQFG+wipUgL3D32jarZrMUfjA9nnLLNbuxp6n
	5TBRdIvZ0wi/+MIlLsHDaBvVEUtoo32zJuiD1nkWy8PP5WTFS0MZW5m93Id/dsFVeE1st0Jalv/
	0qFV7HQUeSfYWnMCmuK4UucgCuP7mO/MRD7ItV5Y88iyKc7lHRN9lEGoXrAEEwSWtQtEKOEw1t5
	veXO6VpzLb+3W+YUYtGHYoYXLw299S1RCXHJFocYuZYZCHq7URp2qFTU8jNVXVYfX63Q5I9f3q3
	fDzTH+z4/CHaY3gKF8AWG9e8Hm31ofYLn7ckzfu4+yNYAPKMH6T0hRub/YdMXcH8JvfbKQBqnVr
	O7ataICzqMT4+GrLkMBfagm9mgxvFQAH1gEJg0UnVC45SCWl2vizDHEuc1JRPUo8E+UZawN4LU2
	gTqJbGQRtBOusZQr88yPYDaOwOWko4FAWNs=
X-Received: by 2002:a17:907:96aa:b0:c55:8f9e:ad15 with SMTP id a640c23a62f3a-c56a376aedcmr375039666b.43.1797594774771;
        Fri, 18 Dec 2026 03:52:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:54 -0800 (PST)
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
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 3/8] wifi: ath11k: free the TX buffer of an unknown HTT completion status
Date: Fri, 18 Dec 2026 12:52:46 +0100
Message-ID: <20261218115251.1475297-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035256_899844_4F2A3228 
X-CRM114-Status: GOOD (  11.76  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_dp_tx_process_htt_tx_complete() warns about a completion status
it does not know and leaves the frame in the TX IDR. Nothing completes
it later: the frame stays DMA mapped, keeps its IDR slot and its count
in num_tx_pending until the IDR is torn down, so
ath11k_mac_flush_tx_complete() waits for it until its timeout.

The firmware releases the buffer with such a status as it does with
REINJ and INSPECT. Qualcomm's open source host driver for this
hardware generation (the WLAN host common tree on CodeLinaro,
dp_tx_process_htt_completion_li()) frees the descriptor for every
status other than the ones it handles, and treats MEC_NOTIFY alone as a
notification that does not release the buffer.
Free the buffer as for REINJ and INSPECT, and say on MEC_NOTIFY why it
is left alone.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 75330b6c5725f..f4da38fd773f9 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -422,11 +422,13 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_MEC_NOTIFY:
 		/* This event is to be handled only when the driver decides to
-		 * use WDS offload functionality.
+		 * use WDS offload functionality. It does not release the
+		 * buffer; the frame completes through the TQM.
 		 */
 		break;
 	default:
 		ath11k_warn(ab, "Unknown htt tx status %d\n", wbm_status);
+		ath11k_dp_tx_free_txbuf(ab, msdu_id, tx_ring);
 		break;
 	}
 }
-- 
2.53.0


