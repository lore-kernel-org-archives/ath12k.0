Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A38606A336
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W0rMaCpP;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yf/XHLA6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g90RI17Dk1IDYl8Fk9WyOm7S8V/g5hscWgZb0v+she4=; b=W0rMaCpPhaZMdf
	KdxIlCmvQx40uT8Xp+wKoYzXV5HNybokJu2OhI/BG/Vu55J4vNqjqf4o7exCO1nkA8Yb7Vu3VM/Sz
	Bewml00CQAv5/3QlMN+aVR2YHWL3Jhyzbv7Cufe2kOH77+yL8kcQaD0+9cQlTZSnbUAuAWB649YyF
	m+B3xzinhtZFdvWdipP8N4fS0enwVAXHp/oZCYRRbufzirlxIIDbMmvFadpN9BPsw+Pz5Ze5Wab3U
	iUjhBTNqpj5CjLamil4P6qWOaOsJ6F2hTzymZxMigKUq7pCxC0FsuZxevYmJjIbpYc7krPtq4L5ZX
	ltnk5c4U8bk+TNuvbXiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbC-0000000C065-3aRw;
	Wed, 23 Dec 2026 03:01:06 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbA-0000000C00L-1Y0M
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:05 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c59a3761303so230316166b.3
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 19:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994863; x=1798599663; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g90RI17Dk1IDYl8Fk9WyOm7S8V/g5hscWgZb0v+she4=;
        b=yf/XHLA6Mfyliioka47hM8v1ukHBq2T9rPlmURYTZs3IbKHx4eo5CIf/2IXjxUjHJ5
         byxKOZJOPr/3B2um9kne9ehQe6Q0w4chpYHAyebawR+o+Lqof7PlI7oLRmp85xo7MPJd
         Z1Ql91Qhsr7tS8lK3f4EcvBhWL06VLgCB2/VIWKNpKzUkoNKCQJsBRhsE5Cqor0eb5oy
         0Q7EDlkBOvlWTt2ECKsyYZsA4r7RyK8i4WfFlaknQ7tVCAfvp6yexNYwGd9D5q249vAd
         ZjAVDfmTVjZIvD0n1WLTskGOtGozYJZ78WvKK5xhYzDkbeiKa/BsCmAAK9nwWGDcqSU9
         DEcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994863; x=1798599663;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g90RI17Dk1IDYl8Fk9WyOm7S8V/g5hscWgZb0v+she4=;
        b=ARfzPCSLlLj6yXRynmLdNwCBRRNUWjDjdQyxKF31wI+Aee6sEVlCqH5Ttmmx+hZyI8
         ClxyJhJtw3cRlQPg6rTuK3wz4yUfvV8OfR75hzFEkj17s6tdfuKNJcqMwpHG0NQ6iw9B
         vKKo+58jfnrt/m2qoMjV3NL99VGKppmYF7+9m6By0nKu8icNKBcvGpbggyNicTKYJi/f
         GE6Rk/ThfSIEbeQqIg9d7bE4O/StSi3+TQ3/3qoTlVl+tKgeGVOYcAUXoiDghy9Fa+JD
         OZJO/4p/7ruQ7SfffX740r6ZYCIRaB8D77SF8dnIUMsKTZdsWxsie0TpmdYbgJ7NRaKt
         Hrvg==
X-Forwarded-Encrypted: i=1; AL+hErHUpAIm2FbB6+y3q5ZPvDMu1jdDqGfm6KI5CEy9ajkeZpHviyRX+cvLcQ29BheyyVOql/dQ0Kg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGzEAKJ5DZrHL0VATmYiMS1ywbG1VzgZumm2DS6t9dKsUWR/mKy
	hcH8KPQ6hSkPo007GU1EPWqLogxKUYVxUocYs0zSIOCEsmjYz9aYQv84OJjpHHrgHQ==
X-Gm-Gg: AZFdTZfNjEzHI9cEBzsdV6OhezzhnmBKBpFVgO9N56JtdNVjOygoauhWk4s+pT28a9o
	cd90AALXwM2cYT15a/KURRGxYwQkrbi4jDHFMrBIM4gQlKfnh3ENF7vLdQCw7amhxqSxWvxK7Fz
	4hpW52SV6jegKFmDOdZ26enrJRM1E8wgusOt28+W1vVoWV64+rUqtwjo5UJ4fRLvAFv4zB/Gt4R
	vm/uiktyQO9F/nSOEROFrig45oWZqDPuiw4rzgjP/TVJhLd0GToFZnCuVHP6wLcPS8UM1C+XWxw
	0cP1PM52Iem+cUnoDdIzHydNvjrUGlAYaUCkNYOzoSXdSbkhTUFz8rBCeQ01dHwjhdCCLkz5Omd
	cSrpfOI6pN7c9+/q83IA8l2/mskSsZmUbnA1gfgirw10PMuMTOt4doKxX9fhFGOJO3xN80yDdvV
	ne9O9HLe9zGduiqsgQX8SC/P35kB4t5a1F8rG5WI0t+YYc5CB6ZmTvvw/+ydDuE13Htdg2teNd5
	6p/7PTIQ/OmGEMeqLcTLg89QwvDCO0wTCMaKJxhrY1PSgEyisqLgOXkvM906Skh0kwMs8sTK0ah
	RSBDZtiwCDZWIKaIAV9jyaNL9+hao1AqPp5xf+xnYfjYqQQxKHmechNUjVoF7icAgnyTJ9EBl1A
	6hV+VhjYgv5pGhHxRAXgThPhoQNCIZpFQ2tWyCWstqm7yysWooEovgbDL9dFJbep11Kg+H+Nsab
	3HyWvwoAvZk5psNX/UF+hv9+LEMIi14vp6SBFxlpM4bb4kvy495mwaMbwE5x5o3135crqse3m60
	f+lLrt22MkNGDfhUItmTLiLnvwCdU1iCgSzDz25gE8q1cLMLCjC3SfWe6KrPwcjJT2XgJmpjOJU
	POr6sGajwSo012u9BEdXekkEfhCueEuGbQ==
X-Received: by 2002:a17:907:3f09:b0:c55:416a:a906 with SMTP id a640c23a62f3a-c59ea804372mr242256866b.18.1797994862573;
        Tue, 22 Dec 2026 19:01:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:01 -0800 (PST)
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
Subject: [PATCH ath-next v5 04/15] wifi: ath11k: clear the crypto flags of the receive status for each MSDU
Date: Wed, 23 Dec 2026 04:00:38 +0100
Message-ID: <17dd5d8aa5cba7395b13176c608af28eb057a85c.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190104_426303_5A01A275 
X-CRM114-Status: GOOD (  10.44  )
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

ath11k uses one ieee80211_rx_status for all MSDUs of a REO reap, and does
not clear RX_FLAG_MIC_STRIPPED, RX_FLAG_ICV_STRIPPED and
RX_FLAG_PN_VALIDATED in between. A group-addressed MSDU behind a unicast
one would reach mac80211 with RX_FLAG_PN_VALIDATED, although the hardware
checks the PN of unicast frames only, and mac80211 would skip the replay
check.

IPQ8074 with firmware WLAN.HK.2.12-01460 is not affected: it releases
group-addressed MSDUs through the REO error path, where each of them gets a
status of its own.

Clear the three flags with the others.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index c5ba68a233522..b1d39120b428f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2384,7 +2384,10 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
 			     RX_FLAG_MMIC_ERROR |
 			     RX_FLAG_DECRYPTED |
 			     RX_FLAG_IV_STRIPPED |
-			     RX_FLAG_MMIC_STRIPPED);
+			     RX_FLAG_MMIC_STRIPPED |
+			     RX_FLAG_MIC_STRIPPED |
+			     RX_FLAG_ICV_STRIPPED |
+			     RX_FLAG_PN_VALIDATED);
 
 	if (err_bitmap & DP_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0


