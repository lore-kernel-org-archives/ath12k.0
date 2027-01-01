Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93619606A684
	for <ath12k@archiver.kernel.org>; Fri,  1 Jan 2027 00:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KVnWBpDS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UrUqun+M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WmpD0j5Ycu+nDt6prIn5L0azy2edGcoZyziY9WsemeU=; b=KVnWBpDSwMlM/Q
	fms970nh5JpNp2t1NlDbMyOO6+oOJZDVI/U0BjDvXVyDHj1U503UNgBFMeRB82kb+ubaz1oE40UN1
	cTc5/qlxvFSvuWscLIH2z+8pYc4crDq4FJmEV9L9TsRdnaQjCf1GOmxdt0Ejkto8tVcio0Mu/s44H
	v2TLvLltEW5Ngpz9vlLkRSkMufIR6jqAbNjjbBtLnVIDSSX6UCpaOesPjo+jfu1uuSuQeFv84qvC7
	aXyLInc4DPCWvUC0cWkGCHpMnocswm9t1dlp1UV3fEostCLp1h/KmwMuq+9rmegJyN3AnkkkbVRSM
	TFjKQ8yN465qT/otgiwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNk-00000000joa-1RjN;
	Fri, 01 Jan 2027 00:20:32 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQNg-00000000jkl-2QS9
	for ath12k@lists.infradead.org;
	Fri, 01 Jan 2027 00:20:30 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso55276345e9.3
        for <ath12k@lists.infradead.org>; Thu, 31 Dec 2026 16:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762827; x=1799367627; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WmpD0j5Ycu+nDt6prIn5L0azy2edGcoZyziY9WsemeU=;
        b=UrUqun+M0CmehiYVYDdin4KrniaOetvR4VaXsK3n3XRJI4UL/3EvwAxt16QH1jUy2b
         kJs+ka3O17219LmXfwD4vFoAbysiiFE8vcfa42ukseXXW8rwlzdRNLo/1j5i2JpxtZ5C
         OembIFPEd9Cgp+S06YuQ2usxLrpqdswx3NpnT+gnafHHv/0MSrejxUAJGpnJ6+gRYP+z
         rguxrkVWxrnfqvbYxeV+o0nppL/TmEF25sT3qhJaidg7+/viAYyUVUe52cZVl1vt2Gh/
         B6bX4vMQSXI1nkAMl4ijdk9kIwbts1Q+wX2VqSdoepbvTvGe5/fAsXQyhS8j8sDW+j/1
         DQcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762827; x=1799367627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WmpD0j5Ycu+nDt6prIn5L0azy2edGcoZyziY9WsemeU=;
        b=JBVuxnN4S0ogDyILQoIAtp8/AQaJ/vtLNDuSsnL4JC93Fym/c/bMEQyxQ+gC3fJ9sl
         7JBpuUY0o0GBjBNzpxmULfPwNiQ2OAHIEwBhbikXALjB6BoueIjGSxp5Th6xPUL4+X+z
         AYPVMR/GKyTguUH0LGhg7Lq15MrXZIGl2nJwsDI99ubucK98cd9d9lecncuZQYHO9z1K
         b+yqkVWdAutKzxu7kQMQirXj2Gv5k5zs+epDCSn6L6WfUBA8CTXt/oXEQwKlst75l+6o
         Rp5OOrL6xi3DtZQMh9u0ub8kWLE0vMPdMj+ZAnn/QYr6h6GSRdE3+Hm9eraPKsSTwPxE
         M35Q==
X-Forwarded-Encrypted: i=1; AL+hErHLdtQdFqgDAoObVKQala4x2l7WDOHV8e2xv+j7ZkD1NiZG+kVyHsm1Xa9Sysrr1kmIUHqeqpM=@lists.infradead.org
X-Gm-Message-State: AB4q+uEgNVXlbKaZ9Ij9wmnFM/iQ6D3UqokSnb5XMNVxOtL75Dcgzk2P
	MjbVqiWpfsR6Cv+SnIFTpchpREFgzyaFA9uCULezUGJ/u+pth04OPpSa
X-Gm-Gg: AZFdTZfS7PspmSv+xWx7JOTjgFoS59piHeFDvO6QTz2wie/Y71zBKROBs0MKg3JsovJ
	PMjlgM+Th+TbEVpt1Yq8mG+SeFonXg62K6AQEgfHSpJGM10b8De6LJiq53/Wu48/QjOF1F6vvwO
	4dNccXuP/EpdYk2Nit59RxjBv+T7IFQP9HJ0m6F8GKAMtuWsrcUf7QoINpP0Mxe1OYxb44XSyCT
	WvR7vrB2Oi8UuNny+TcHs0//dfimKv8NMxN51VG4401lW7VRtLbpE/7lQ78k5C3yRCDDvEEQIsg
	U/YKF1N41at3a9fZSxFeG75dE2uXFJFJ1V3uKvmDcrEOrJyv9f/An8k1u4rKK6xLEp5iCcdW03r
	eFgX8+KZBuLJx5TA3y8f0z/7po4sWefqJF0e6KJstAP4CkmPfTh0dEz+aRsk4T3No7bZRU1lM6R
	f9hRB+bAMzapvwvoR79dJ4cIvM4UT1/P74Fy+mV68nUyY00zkLLzKPBTQ1ZqNRwckipz8NQq8Jw
	VL2YXhEetaQ9D7XguobRfmu+WkMNMMlRu7NXQ/0sh0o06Y+Dan86Yn1GCQCLCCmAA8JItLu+TI7
	UfjyKqkl/ycHlFrBI7oNRMesJhg7STqWVattAzsd/DesRvfS1NGC+PQ6tw==
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id 5b1f17b1804b1-4bdcf8c0893mr401176065e9.14.1798762826556;
        Thu, 31 Dec 2026 16:20:26 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf47c57cbdsm93255835e9.4.2026.12.31.16.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:26 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:20:19 +0300
Subject: [PATCH 2/2] wifi: ath12k: Fix the tailroom check when reassembling
 RX fragments
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-ath-defrag-tailroom-v1-2-1a5d81b509ec@gmail.com>
References: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
In-Reply-To: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762822; l=2179;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=mBqfbfJ6i82m/LloOlPPcqIWYjDFfUWwVR7WyeYBQYU=;
 b=HUr/bNC1fxU22nOGBG0LzF2Nr17ak9G3PgV3OVeYM2jx0GTeH3MBuH8Ttwz1pOi9nYW5KHV/5
 of4EP2HTtIjBB/oVlk2JI5sTfmz6I+LB5/3dzOWKRxv+1h6783xHPbJ
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_162028_629899_EAF588DF 
X-CRM114-Status: GOOD (  13.09  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_wifi7_dp_rx_h_defrag() expands the first fragment when

	msdu_len > DP_RX_BUFFER_SIZE + skb_tailroom(first_frag)

and then appends the other fragments to it with skb_put_data().
msdu_len is the length of all fragments, the first one included, so
what has to fit in the tailroom is msdu_len - first_frag->len. The
check instead allows for an extra DP_RX_BUFFER_SIZE (2048) bytes that
are not there: below the threshold nothing is expanded, and above it the
expansion is still short by DP_RX_BUFFER_SIZE - first_frag->len.

So once the appended fragments need more than the tailroom of the first
RX buffer, about 2 KB with a short first fragment, skb_put_data() runs
past the end of first_frag and hits skb_over_panic(), unless allocator
rounding happens to leave enough slack. For example, a short first
fragment followed by two fragments of about 1200 bytes each: every
fragment fits in its own RX buffer, but the reassembled MSDU doesn't.
The fragment sizes are chosen by the transmitter, i.e. the associated
station in AP mode or the AP in station mode.

Compute the missing room from what is actually appended.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 473887ed4b..cdc4bf3a88 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -1137,7 +1137,8 @@ static int ath12k_wifi7_dp_rx_h_defrag(struct ath12k_pdev_dp *dp_pdev,
 		msdu_len += skb->len;
 	}
 
-	extra_space = msdu_len - (DP_RX_BUFFER_SIZE + skb_tailroom(first_frag));
+	/* msdu_len includes first_frag, which is already in place */
+	extra_space = msdu_len - first_frag->len - skb_tailroom(first_frag);
 	if (extra_space > 0 &&
 	    (pskb_expand_head(first_frag, 0, extra_space, GFP_ATOMIC) < 0))
 		return -ENOMEM;

-- 
2.98.0


