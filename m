Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E38606A696
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4ZESJW+J;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WTnCgerL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ANOslX7fxE8eth2zlS5bLMISySMDkO4mMXbhine6qzM=; b=4ZESJW+JE9wW94
	0KqvQJdWT2qasyyNgAYjEepPiY03Aeq4xeNv/c+g41AIYyd5yQiGcLujsiWZOT+z3PM4NDCTIsjML
	AU0GT/xZr16x3iGwSh0F4T61Yam4HOv1dBvmJPMXNj95R5IMffctvq1c5zm/J70kARrrqEAI/Aqa8
	XdZTEARiI2MMmZi+S83/nEJmzqFH9VNNhawtAf0yot83djB/a4SByIzNCO1jhIWidbbSMrGRkDalR
	5r9T6HjbcF+SJMhQtJMFyE5QaNaSf8r8+GzjQuVbfhtgkXTJZOhxY9Tawc0VsMGo/8qnTmT/9dlVu
	jk+NfCqKy2txy3BPHFdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLf-00000003lWz-46cl;
	Sun, 06 Dec 2026 16:44:27 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLa-00000003lME-33ZP
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:25 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2745251a12.1
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575461; x=1797180261; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANOslX7fxE8eth2zlS5bLMISySMDkO4mMXbhine6qzM=;
        b=WTnCgerLZqtgyCs4aHSOMiokswEe6nlS5pmCP1C/ACXGGmky2saM5sVbqE+hdheOZ8
         5odqVDl81eGcDZ92Pr7FJGNk3odGwPRJtfy1+h0I2hPwUpLh0TjtazlAj6FscqahHTOy
         xyimx1N1oxPFD2SIwl50Bb2zi0qt2CnusSvPPivm64xgSlj5MSoteXRsAPXAgUX9+iY+
         GBvWoZJ+EE0eEuQL4YQLWIKfGJFqa8vjYwZKsoc06bS9QkqYsOk1Y956NibnjRC8EWEb
         Vc23lKqfBkEzqmwBa9kb4BWUudIRPnomHGXSuzMvzUlO7VImSZyYMr4JuWXBPpx3v846
         v0bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575461; x=1797180261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ANOslX7fxE8eth2zlS5bLMISySMDkO4mMXbhine6qzM=;
        b=oMW6SsEqF/moTtMwRQ2JayeQ1upPdlcolSunT0TmxOJEthnxuuNwbNp1b3nC/L2cBs
         +mUdOBS1FscQGKr0IzkZi5foC4VrupW1rVodFnBNuJ7kORiaWgbo3cN8VRBs/RYZLZUW
         nmLizDhSTYmFP+8S0H4RHVi04TdLOWERxURYfnq4iY+Zv8BeQHO/iN5ZEcfc+C56tFAp
         SLrZGAnLONRKIg6ono9h2YiaAbDSb/c1F/2B7FE+ZImgygziGlh7WBo7M32Rfo2r0uob
         jIgvzLqAkOsuOE3IV7Swicdn6HEkwZaiIuoFmLp5pJFdQ+X9zLYuI7aX1AHNKEMw5I27
         rnlQ==
X-Forwarded-Encrypted: i=1; AL+hErEH2Rm9TqPxgqPpVBsTD5yiI7y0znHyhESa6FccGjSA79NU8DjOPz6m8uHx7PriP9GMnYQFlkA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFHtTKDo2tTvcYB1Q+u74UVZYFdwV3tBs39jo/GATvwbNx1f2I1
	hDxTV3k5VpgrdFnjQsP4zvXH/yZnrCFmixB2prPEBvFx9n6HfyWmUPQDDo8FOMTuAw==
X-Gm-Gg: AZFdTZdiUHYgy0CYlZmX95WbVz5+TJSv8Db3k1l/yMB4WeHdlipa8AvBVXojexgZe0D
	IN8Eqb3WLJ0FGx4VzuG1yx9jfp06+CaBG5eoYOGcnKv+YKOdd5GPvDcMPoVQTTFomgKZIjsBX2R
	hY+xkC4R/222M+xNs79dhT+sB0SxtbXKa4kXA+ovR76dx4Nn9fVtWTB562lw+EMrNRMlgXuTRNk
	xsvlyF07uW5cdB95qq9SBluF4igP2+h8VuGkb+552i32DcR75XTax0PZIp/yccdXyV4Ca96Xphk
	Kny/JkzVtmSqzRynMunr8D/DYbpEGq70l+k5qvtrjX9LFlLYhVTl0HkCIT9YYfikMKiVjhjfv+D
	SJlYemcAv44lRFo8h6SND85whwPMf+OUgNl+v+yqhPGbpj6TWdwXv0kSN2DM1wbLJO0j64KOQeI
	jQdgIAJhVSGsYGJg/CDa07FMEiI2NsNTpOoEFiVICIq7G+Mqxc2RcwL74Fxm+T6ned0TYl6MQnU
	p8iBm8MbiYb7v37LU12sAZzMSuYHlTMr3RyfMIlzEmlnq0fnUqAO7mLxZ/oaSoxMMx0H3c8qm+6
	49zMyMBMEKJee9sxFm1iCVIV/BerkAVuze3eDsa4IrNUBEil5wqbrI10kza7uHygIDxVnrCGIGR
	xSYTR4TygmriBl8fxcWIh3rcLqbpYKiBAkO7VJXLwhCdGBZY5j87P9g9ryZxgt9M+1bnuZKnJJ+
	FgAYs+XWCOx0NaC5waDvgS0dC5fuTIzN3NY3hAIro9YrY+uohYBW+9R7mAoVM7ALn3I3GKhy/qG
	+/Ag7bBVU1EyuMxd17PAf2yR5D7ziT9ToTkqDl+awkbBmyfGk9lLflfM1XDUqgPIJlRs+Ij9zVz
	/bS3cj2Vu6KJl3JIdtgjAPm23GxEibVh4FpbkzWtOhs=
X-Received: by 2002:a05:6402:1ecb:b0:6b4:2806:b057 with SMTP id 4fb4d7f45d1cf-6bcc22520d8mr4228898a12.35.1796575461011;
        Sun, 06 Dec 2026 08:44:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:19 -0800 (PST)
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
Subject: [PATCH ath-next v4 04/14] wifi: ath11k: clear the crypto flags of the receive status for each MSDU
Date: Sun,  6 Dec 2026 17:44:02 +0100
Message-ID: <20261206164412.2654357-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_084423_028938_9A4B5EF0 
X-CRM114-Status: GOOD (  12.28  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_dp_rx_process_received_packets() keeps one ieee80211_rx_status
for all MSDUs of a radio that a REO reap returns, and
ath11k_dp_rx_h_mpdu() fills it for each of them. It clears
RX_FLAG_DECRYPTED, RX_FLAG_IV_STRIPPED and RX_FLAG_MMIC_STRIPPED of the
MSDU before, but not the other flags it sets for a decrypted MSDU:
RX_FLAG_MIC_STRIPPED and RX_FLAG_ICV_STRIPPED for a group-addressed
one, RX_FLAG_PN_VALIDATED for a unicast one.

A decrypted group-addressed MSDU that follows a decrypted unicast MSDU
of the same radio in one reap would therefore reach mac80211 with
RX_FLAG_PN_VALIDATED, although the hardware checks the PN of unicast
frames only. ieee80211_crypto_ccmp_decrypt() and
ieee80211_crypto_gcmp_decrypt() then skip the replay check of the
group key.

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460 this is not reachable: the
firmware releases group-addressed MSDUs through the REO error path,
with error code DESC_ADDR_ZERO, and ath11k_dp_rx_wbm_err() gives each
of them a receive status of its own, so no reap carries the flags of a
unicast MSDU into a group-addressed one. An ath11k station under
unicast load received 29011 group-addressed MSDUs there, and none of
them entered ath11k_dp_rx_h_mpdu() with RX_FLAG_PN_VALIDATED already
set. If a chip or firmware delivers group-addressed MSDUs through the
REO destination ring, a radio in range that recorded a group-addressed
data frame of the network could send it again, without any key, while
the receiver gets unicast data, and the station or mesh point would
accept the copy.

Clear the three flags with the other per-MPDU flags.

Found by an LLM review (Claude) of the code.

Fixes: 2167fa606c0f ("ath11k: Add support for RX decapsulation offload")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 516856c531a98..9f6872f2c8e1b 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -2376,7 +2376,10 @@ static int ath11k_dp_rx_h_mpdu(struct ath11k *ar,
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


