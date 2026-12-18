Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A01860A2623
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YLEAqScH;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ubgCxzS5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WCemcOPO27cctg/4lfOHfPoB8qHY2tG4oItI0MIe85A=; b=YLEAqScHQVdfdg
	2ozlb5YPXQgc/l5qRkFvrmuXOmMx0vCUNeDvIKL8KAVbMFWy7LCYVb1H8aXsSy4O/l3/SVWpBkVUK
	rHVOfwOTMSuFK9DtkXjM/qO2tgaQbhGG3jeasf197Ba5AOJDw4PRiMCwdK4vW951yWrYjQwD6M0qW
	Tiv02KP7meiJRgPmCfZ2F7FU9h4ukZbXpWnHIwALDRmBkFq4u+ooQlwZ8Oqy6eYKgxGvYnqzaQgAt
	Nj3SbWX9hqFEB2nerEiV8zDiMyaz35x92hFHG8OS4k/WnonJimNsmSZmJNbxnD1GMVW10ydEY0Kkd
	cgQ6UK25PRnqoPCk23nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWE-00000002GuF-0cKq;
	Fri, 18 Dec 2026 11:53:02 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWA-00000002Gj9-0OQ5
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:52:59 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so2054770a12.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594776; x=1798199576; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCemcOPO27cctg/4lfOHfPoB8qHY2tG4oItI0MIe85A=;
        b=ubgCxzS5RgxFMXyGoRZmcsngy/8VYuwir+jBx+zCb1z2Q/mElvbfYP05AadlbbvuVH
         QWLgz5ufD0hpKrRQgJjfPHSbPZuE+jOV69Q00IxsQ+2j5eoYVW8ax/3nbvTTORlCxHmA
         4PkP/c1DJ/grZApgyY0rTTyOqJkgt/Yr6IBTnJVMAqqjoYqkveB7ynCNkPQCUrvAu9qb
         KrHMv+AtRqH7NkpI2bskC8X7PqncCq+w5/1i26lZyKs9BMMnoDXWj55POo1o9yeTbm67
         A8VRp+ULUirwHhyrkSKMagRTgo00x86v5ljehwkO1+ocsh542W4gerogYLQQAouz+riF
         Goww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594776; x=1798199576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WCemcOPO27cctg/4lfOHfPoB8qHY2tG4oItI0MIe85A=;
        b=gt0qe+yDe0VM0WoDqj/Y9Kb2oIG4fxcsZ9+iF5xV1VwLB2QSdaRphVMoD+NjdrXDef
         BFeYhD7cMNMjCtAmLUs/yhXrd2dtpkGH72ka78fgwUcIv7MJjATbZHt5Su6FvABAzsBq
         vtzymrJb5Mjz5Pf9vCo+QDoFdkvp4SNupo0MXlcOefgnsCsZHBzma7AynUV+EDzJ6YD2
         /AmtrdMumX+yzVUWwc58p9PSjuOZ//N4gSrwnxWZ/d58KxRhzFEArIGS55zErlnr7a4+
         RBVQ7Zfe8y2+03zoD+5Tkmz1yNIwjqgAQoDWzoqreulo419RxbEk3WVTzAges6dRJQ1S
         74VQ==
X-Forwarded-Encrypted: i=1; AL+hErGiGR3PLbNDwCIdTx+fIlvKuJvYOvca1zOKohN+CBAhcF2IeYpaogiKotdO22/lbnIppy33ufY=@lists.infradead.org
X-Gm-Message-State: AB4q+uGWuNS1zHOFT6u355feZCnWwuY2o9aDoE3M8EsI1nWYNed+QXjx
	ZMNEEtWbeyFQsFTk/HZZdoRLh3RsCLQc2p5BLG89VSYMXtM9oEferyTwfBxuDoa8GQ==
X-Gm-Gg: AZFdTZdRjzsdXp1T7kAsAkdokwmVlRyqX0kS4wpvBYbDs9g3evmcIOM08Xm57vAvjzI
	4+Ruo/MtQzRFwgMG3uyd6wsuVv2ten/IBroUxjrhtQSLaPe4kV9kHZZ5/InCUO0imJa06mi6f4y
	2we3ZfdJ2n8OCEMzZf+kCMUebbvw73IyBsndWWxW6NVKNVO7fn1nPKrQs44MvrbE8RgaPPz4EVv
	5Zw5l/yDUQeK3XJzto0IFJ35sGGQ/khGLASXsTDc+TFn2v/sDtouP74QxegKl+5dd6LJqmB93Od
	9taNMIuGtmgynFLEQ4pmvzBH+YNuyojXNodDVThdktArV7J2Q/dRwex5WH5fvSN+9HDKBAguUsb
	DGQMBT3eakZc7QZV8dMirnXSSvgEVLgXwyyIAnHQ8DTT5/QikLL4POE4ljDyOuSqU6A8UlXSpad
	pFDIMcchTgAjAiPYKeDPx6aR+BT4v/+I3A3FLCyQJYTLQKuZy6ZwpktQlasWpGFNXXdcnCcTbhb
	75h1TaxLZMDtSzB1OINIO2BxV7kRLLIypQSRICqUBRbXAs7LREDJs64UONuPDkU78GkQ5NWsCwq
	BwqaDdgFogRLMo9rHXTUMSrnZuYPeO8gy89XE9LMak1Q5AprGwKHDfdXsdXTtO2xBY4Ntg8D59v
	VZthi12/yip7oagYNEFIMw4mQ0DauPLe7qImfAY4kRLXT/wt2W0s7QVR3d0WeLP0TgQUFfDgKgJ
	AXVBKr9WKh0e2psVsuTp14MUfnYq6q3G1MHWtrh80tZsCpNGJns4gEE1305k5BgO6SYjbzRs7TB
	9xDzs85KhycZPaofE7Vnqm+C1wJ9kT7jBXcWdYGov3HZc1jxEOeh96yjNwbWt2/lDsTn8mBB6WG
	Nhf9Whuqq9TzREFd12eBPmUasm0cYa6ofQI=
X-Received: by 2002:a17:907:fd8a:b0:c50:475d:980e with SMTP id a640c23a62f3a-c56a36f77f7mr361692066b.38.1797594775924;
        Fri, 18 Dec 2026 03:52:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:55 -0800 (PST)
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
Subject: [PATCH ath-next 4/8] wifi: ath11k: wait for the data path before a station is freed
Date: Fri, 18 Dec 2026 12:52:47 +0100
Message-ID: <20261218115251.1475297-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035258_159706_C2694E63 
X-CRM114-Status: UNSURE (   9.95  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RX and TX completion paths take the station of a frame from
peer->sta under base_lock and use it after the unlock:
ath11k_dp_rx_deliver_msdu() passes it to ieee80211_rx_napi(),
ath11k_dp_tx_htt_tx_complete_buf() and ath11k_dp_tx_complete_msdu() to
ieee80211_tx_status_ext(). Nothing holds the station between the unlock
and that call.

mac80211 frees the station right after the driver's NONE -> NOTEXIST
transition returns (__sta_info_destroy_part2() -> cleanup_single_sta()
-> sta_info_free()); its synchronize_net() comes before that
transition, while ath11k still has the station in its peer. So a frame
whose peer lookup finds the station while ath11k_mac_station_remove()
runs on another CPU can reach mac80211 with a freed station.

These paths run in softirq context, which is an RCU read-side critical
section. Call synchronize_net() at the end of the NOTEXIST transition,
after the peer is gone, so every user that found the station through
the peer has finished before mac80211 frees it.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..09fc64755154d 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10005,6 +10005,13 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 		spin_unlock_bh(&ar->ab->base_lock);
 		mutex_unlock(&ar->ab->tbl_mtx_lock);
 
+		/* The data path takes the station from peer->sta under
+		 * base_lock and passes it to mac80211 after the unlock, in
+		 * softirq context. mac80211 frees the station when this
+		 * returns, so wait until those users are done with it.
+		 */
+		synchronize_net();
+
 		ath11k_cfr_decrement_peer_count(ar, arsta);
 	} else if (old_state == IEEE80211_STA_AUTH &&
 		   new_state == IEEE80211_STA_ASSOC &&
-- 
2.53.0


