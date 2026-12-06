Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ADA606A6BB
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4EYdw37N;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=S+ZaLmmX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZRt/h3Um5+q5Oy1iXz3LD9Id+GbU1YcjC51tj48rblU=; b=4EYdw37NfnRamT
	Q52fR/PIuqo+mE53EWQGMf1csFL/LAHRbV9ZF+6YMg5Tug0u9ueosDIZNYtnJ55Q1mVwFnm48tohh
	nNwMSuHCJ8khhl0/teU+XsWKHIJG19yJNBIe8u2N2ULa8eDQWlcaQ/bjIGAWT8GNXpGGtCkxspe7a
	b52J1rv6DoV2FJiVruqFxArdXq+a/0344SxEXzX0E9SwVO9+MkaVgzFAX8CNQmUqptM6ATk2Ap5Gg
	g5KRDszfx0oTgPxwPxqgZyO+JaZ0i8g8ApDcCBWe9U3NPKrJZSfp3YB4PkWkXqOoezNrY3yOXP+Nq
	/nEZzSRpFuUr1o/4Gp4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLh-00000003lbi-2Tjc;
	Sun, 06 Dec 2026 16:44:29 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLc-00000003lP7-3nrm
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:26 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so3560381a12.2
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575463; x=1797180263; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZRt/h3Um5+q5Oy1iXz3LD9Id+GbU1YcjC51tj48rblU=;
        b=S+ZaLmmXgQKCNFc+INInqKJAH/ZmmgYOd8ylpw2p+JMljBbDBgr61QANgEgHdo9MpN
         8ZxxMzWV3KriwRBfmxhlH5swcPzT6GG+eNzOe8HhEi+J6c1BsKpGaBt2CrDhRmxvo5IP
         4Yvvt9hZND1SyVinTFeX4qlKpkrJFbX4igQU7WdUKTx17SRGOzHMLqmy38wkQjfNx6GW
         XENAy3PdzPjTlvCayuq6KSLVS5flOBM9TjJtWiWrRXVGXseUnilf6KTbs3MOvkESz2M2
         zy2QUqMW2/DqMuNJ3kHtuq5k8kyKuwgt5QAXzx0u5RkYJfr7096JAR5nG8BVejvTiZlx
         1cwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575463; x=1797180263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZRt/h3Um5+q5Oy1iXz3LD9Id+GbU1YcjC51tj48rblU=;
        b=S0kR8sq9VBEfIyB4+25ZCu/jmSQ7RuJ56lGLrHVnbra1XvtcFSkc8B6+CJO3krYMlh
         o7n/A7yOeWSRVJUTfcVu3kqI/B/ohY0XLj/kIdM2+xiroMEESHuGKYgznx5YXdDhryXS
         jGxN+Z+yYWelyG/atllzuCEsQsfxo8KLWR0kt4Wc3r/HdB51sBz3DaR27e3zB0BUirt5
         UPttL8YUDnNCZLrcg1jhKvl714hOP2FPnskW1+s/OOudKIT3KuP7wxoiVvFz9827+O/S
         0KpEXAQHnS6h5w2FRBnNGdy/Ebo3Q1QvwZ6DDC497KGdufEVoMJFxLq9xKUaQOIVRSHe
         IeIg==
X-Forwarded-Encrypted: i=1; AL+hErHHRl2ULR5bjR/jukTFl7EEVxMT/ABwjJNqDWXmda1L5PBzMvJFcb6EZzBMQSKREARpZVKT06o=@lists.infradead.org
X-Gm-Message-State: AB4q+uEwIfgZ3O4LxUg7Z6CzLKxXFUX2QpLiKIIJu/xyACxwwRlta5O4
	18SGow+j25tiuDLOWtPXqxKsnq1qtW52y2yXOPmO6rCJ/CabcG81cctiPz+kzuQfkQ==
X-Gm-Gg: AZFdTZc5ht1+2hF45L5ppIcZkWIfsXy9aiLRdSe7kkKtI7bsQmGJLV5+pSNXWwiTKe2
	a2ERSHrq2vU9vi3/nwDFLhAIheNln7Bjs8QHC7Z3fDgMYVVhhNrkWj/ph1VZTp5ueUxjsPgEl0n
	gGxFty23yFVQ6tFDy0VR/P6yjp5gnrnQsHRUbtaK8SFCqGA1YHLpbcOGslHiEscCxEh6nbeRvGJ
	vAQeAWxct2Y0juzqUEu6IrCMl0evLBM/mDnlVzy7WuAFKp+6sHFgHAeLHcuzepADs/0rBUIhUe7
	PAJ38Ydx/NXHFSzoG7gXpmDVyx5Kkjxfz4ufTdyEivsO7v9w7WMs77mrtHz9zAJDMfoDsp6zGj3
	VaL19xWEObH7+mBbHk5YozOn3QOMJTPMShgc8dBOjUYO9sQLrrrrth2nUCqVcuMEnwJ/GYUFZ/V
	/GSQhlav49mbA67EsDiVd+4yfSDHrRtjezLa5S6k7LlwEnWl1dUd4WR3F25TQxCXpfu24Fs7odN
	HOZVM0Yaa1HskTzsRKif7Uml7qxMGavbwGPkbf2EFYrDBxkx8G6CbUJX8I178vkwrFfkWRdY9LW
	A2SGqQRhQSi5w+Y+JfkVH8IYR+rsFqLjWU1bpPI6pNA0HTrXqa7NqFoo/usZWptCF82MMuwiDZZ
	ueIzZy1RbzqYC7ahn7vEE5LdzCaSVFZda12wBgPKFm2tlEdxtFNtGfjldS7d6vgLlhspxIWvKsZ
	Ao6G8dnUHNU8lhvwBFv8NvfTPbwvzuqPUv5HOZdyuz1/MjNkHITfmJuHMvVGk4ydrpNKp44GCcR
	WrjOW4CcHzlOZdJXxkWP2Ixe5I1/VKLpU7ORtQ79UzcdJkO4oBQAioiIdKNcE5M5Qe24AoKrRc8
	omH/eWAuawnFzhvqV3Bx1DY1NvUIeP1MdXeMOHbOgFFZUs1KHAqPWZiGkBRCTsBc
X-Received: by 2002:a05:6402:909:b0:6ba:8541:e530 with SMTP id 4fb4d7f45d1cf-6bcc213d29cmr4173199a12.45.1796575462813;
        Sun, 06 Dec 2026 08:44:22 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:22 -0800 (PST)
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
Subject: [PATCH ath-next v4 06/14] wifi: ath12k: clear RX_FLAG_8023 of the receive status for each MSDU
Date: Sun,  6 Dec 2026 17:44:04 +0100
Message-ID: <20261206164412.2654357-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_084424_999004_4645147B 
X-CRM114-Status: GOOD (  10.25  )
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

Since commit c4aa897fe234 ("wifi: ath12k: Handle DP_RX_DECAP_TYPE_8023
type in Rx path"), ath12k_dp_rx_h_undecap() sets RX_FLAG_8023 in the
receive status that ath12k_wifi7_dp_rx_process_received_packets()
keeps for all MSDUs of a REO reap. Before, ath12k_dp_rx_deliver_msdu()
set it in the copy it hands to mac80211. Nothing clears it, so every
MSDU after the first one delivered as 802.3 reaches mac80211 with
RX_FLAG_8023, including those that carry an 802.11 header:
ath12k_dp_rx_h_undecap() rebuilds one for EAPOL frames, for decrypted
group-addressed frames and for frames from a 3-address peer with both
DS bits set, and native Wi-Fi decap delivers one.

mac80211 hands such a frame to __ieee80211_rx_handle_8023(), which
drops it when the station has no fast-RX state, as before its 4-way
handshake completes, and otherwise handles it as an Ethernet frame
whose addresses and EtherType are bytes of the 802.11 header. An EAPOL
frame that follows a data frame of any station in the same reap is lost
this way, and so is a decrypted group-addressed frame.

Clear RX_FLAG_8023 with the other per-MPDU flags in
ath12k_wifi7_dp_rx_h_mpdu(), before ath12k_dp_rx_h_undecap() sets it.

Found by an LLM review (Claude) of the code.

Fixes: c4aa897fe234 ("wifi: ath12k: Handle DP_RX_DECAP_TYPE_8023 type in Rx path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index e373534457496..b74ffcd94a876 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -417,7 +417,8 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 			     RX_FLAG_MMIC_STRIPPED |
 			     RX_FLAG_MIC_STRIPPED |
 			     RX_FLAG_ICV_STRIPPED |
-			     RX_FLAG_PN_VALIDATED);
+			     RX_FLAG_PN_VALIDATED |
+			     RX_FLAG_8023);
 
 	if (err_bitmap & HAL_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0


