Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F90360A262A
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EnW8eKkg;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YI63/Czg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ur5hiocYKXNgKvRH9BeAPMdAnaEn84qEX3ERYDY5Uag=; b=EnW8eKkg2p6kaE
	qZxheqV9xCkdXrqtetCKnE74/SITb3qfKSb8PmykjShVK/asi9eZAPQ6y6piW7jx2oOnRr8yvxyGS
	tU0mIzRdTZs+Dos405OYJAHPn/6yJTAOmnrthEAolnT2CJ61hL04th2rDSfLSLLf8oEWmgwCaCvq1
	kQrSnXbYIHJSYlrzGO+ai4jLxkqlmtqMfpgxzlCN+gmmv1wElkXfEhYDqXNXT04U9xfWtpdIesSsG
	tdFOS2sliDFDxbtXffojSQ5Lsjtg15ccslsOfQZuaywQYRSf7FkVAmhhTOhsN+L4Ey3xunUswFISK
	g+bHdlknL1Xf+ndSul3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLg-00000003lZZ-3Z8Y;
	Sun, 06 Dec 2026 16:44:28 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLb-00000003lNq-48Pi
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:25 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2780611a12.3
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575462; x=1797180262; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ur5hiocYKXNgKvRH9BeAPMdAnaEn84qEX3ERYDY5Uag=;
        b=YI63/CzgNOdEOyd7i/XMQXevrWOiMICZP+kMAxMPRgwIKMgBCCdzXidfxvggv3F0+u
         KL6N0ujuukS7Jz4+ITemC/He2z14A6X5V/ta/gJshZPcXA8bhRo+sYUOGMrHamcku2Zq
         13vItjsxvUdJ//oGdprkBLI8fUU68yc4HavtzeZc+FasDgja5zCih9b0eYjMBe2Zmk5y
         pOVDrs6hswCmf8LSk2pOGvTS5CDMynqEPyAwDpTU2aZ+ecXZVbNLbre3q7BrxPO9RQKR
         E1qI8Z2Wfb8qE2u698i4aG83/H+l1vJOSaLPdduJy5nM+Y3RP5JYUdMES8WKtTpAEM5P
         xjeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575462; x=1797180262;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ur5hiocYKXNgKvRH9BeAPMdAnaEn84qEX3ERYDY5Uag=;
        b=TVlIzENxfx3cTarVaZ1qGPe859WR+PoVsNtDobDwmvFULqvxMgvYfHe3jcxZiLSVA9
         lgudtF03nVQh8gDXwCFpYKqvTshbstPQ+XNkNDeeZ/o/DAU1x49ZrQk9UPrApajfd6Qn
         8PFLnRgtbbRqPbif+co9+6zW6GsfXPZYjh4v9ELsQmmM+yJzyh0N6IrX2+P11OVoDuYY
         +bv6KVlH3nwlqJxZ1/I5dzd5b/LLge7yZc6XM6mLHEF71AtCQLuws52UAIaGi4VZtykJ
         69thicMpvUiLg9WxjWYGvfm5YRjSRs2f33D+0smsdIl6fqZC0f72UAfsBN8bSFZlYGtT
         Tq9Q==
X-Forwarded-Encrypted: i=1; AL+hErG1SdNppMQEqyMmVyg52FazF/M4r9K5U/JGEIdb1r7JaOqplYQ0j8aXaX0xNKT7zX4bpi58jUI=@lists.infradead.org
X-Gm-Message-State: AB4q+uHQ3mrevqBUphdQ6FBt+MYbmdpnlM7hbUyBDujPHrAP/wzDi6xt
	qRdbdUtY1J3TPwnh3oB4RfmZUI3f5QSbgrzD8ps5WVqZqbTYF5VOP34syEqFf5zcUg==
X-Gm-Gg: AZFdTZdhVXl+J7J13do705qQaJL3OrDOrZq+/kR/RdSOJG+pelcKc7y1ZtmkvYHGbeI
	wa3UnTbF/9GYz+xZGtKsnLckYYulRE1SeoKDt5KaGJl7RuI9NzEGsS8hRwEnHyPk5CI1QrkGuhl
	0F07nBB/jDLeNJcTEBzamlpHpBn9RzzT7nAIJ5v09AGiDIPJScbcXsEdquwJhojvKDzYCuHMjXX
	nChMZhH9PwPcJa1GJk+rIDCYxLfcN9icZaG2hxTBNPzeXWYedFOkvydqsSQBN7tXWjUoKW5EFze
	Id0sFls/Nbekkr/Gy+9azVpdrHa35qBNXMpdLxF3QUT/8Z+E/GfeGTcZ/3lOAYoNA2HWzxhyXOc
	JtoS93Akk++2woc32SYIVDGrhYhufEHME/XkMcjqMCdILcNbq70LLl+xNfjZ36om3avBDqurRL1
	FDbzVD2mUSRQSku/IV8syU+rhftoYt6Vns86XTcHT53HJQHZvOSr0pfGwyD9i94YqjhrPBloKpd
	Ijl696Oi8KnQDWDD5oM5sGIsHu0iDA+irmdOFMNbhPPhzXHchWA/pDUE4GIS3cNWGN1eMZLz55k
	u0hwrAewZa9XeMpmjQ72cJ+f5Ej9lVRsEYRkIVSBnfDIf7RxxMJgpsPfBaZj/v/ORk2O1y56SX7
	/GBUKCxvYA2gEyYna/sX1jbEgWD6SZnRhlnu7iEZvRFf3AOmll219cWkVyyTJcTsCbnAQ/+S7Ig
	oQz5/c+O0ywMqJMtRaI7xYlsBtj03/DwHgDlcGVcNW6cR218b0Qbn7YYUdWWscPrj1gNgA3oF6d
	Oyp6DQMdA/3tNsPke4bvnFAHvexCXMVum8jjpSzDUXzWXzeXMjDNdqgttPaaPGsqi9xjINHui6H
	s7Bpn3TAQkbC06GTlQ+Dy/Bd27uvmp/0Hzd/x33ZWoI/45HieXouvxmSwi4aOXXF
X-Received: by 2002:a05:6402:249b:b0:6ba:b20f:60ef with SMTP id 4fb4d7f45d1cf-6bcc1643d34mr4110412a12.14.1796575461919;
        Sun, 06 Dec 2026 08:44:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:21 -0800 (PST)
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
Subject: [PATCH ath-next v4 05/14] wifi: ath12k: clear the crypto flags of the receive status for each MSDU
Date: Sun,  6 Dec 2026 17:44:03 +0100
Message-ID: <20261206164412.2654357-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_084424_140551_465FD9D5 
X-CRM114-Status: GOOD (  10.32  )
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

ath12k_wifi7_dp_rx_process_received_packets() keeps one
ieee80211_rx_status for all MSDUs that a REO reap returns, and
ath12k_wifi7_dp_rx_h_mpdu() fills it for each of them. As in ath11k, it
clears RX_FLAG_DECRYPTED, RX_FLAG_IV_STRIPPED and RX_FLAG_MMIC_STRIPPED
of the MSDU before, but not RX_FLAG_MIC_STRIPPED, RX_FLAG_ICV_STRIPPED
and RX_FLAG_PN_VALIDATED, which it also sets for a decrypted MSDU.

ath12k_get_dot11_hdr_from_rx_desc() drops RX_FLAG_PN_VALIDATED from a
group-addressed MSDU that was decapped to Ethernet, but a decrypted
group-addressed MSDU in native Wi-Fi decap that follows a decrypted
unicast MSDU in one reap would reach mac80211 with
RX_FLAG_PN_VALIDATED, and ieee80211_crypto_ccmp_decrypt() and
ieee80211_crypto_gcmp_decrypt() then skip the replay check of the
group key. Whether a reap holds such a pair depends, as in ath11k, on
whether the firmware delivers group-addressed MSDUs through the REO
destination ring.

Clear the three flags with the other per-MPDU flags.

Found by an LLM review (Claude) of the code.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index fa591a03ecefb..e373534457496 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -414,7 +414,10 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 			     RX_FLAG_MMIC_ERROR |
 			     RX_FLAG_DECRYPTED |
 			     RX_FLAG_IV_STRIPPED |
-			     RX_FLAG_MMIC_STRIPPED);
+			     RX_FLAG_MMIC_STRIPPED |
+			     RX_FLAG_MIC_STRIPPED |
+			     RX_FLAG_ICV_STRIPPED |
+			     RX_FLAG_PN_VALIDATED);
 
 	if (err_bitmap & HAL_RX_MPDU_ERR_FCS)
 		rx_status->flag |= RX_FLAG_FAILED_FCS_CRC;
-- 
2.53.0


