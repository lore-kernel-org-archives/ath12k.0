Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB3260A382B
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 23:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hpvpQ/kB;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Rg2KqtR6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=c58G3jusOdIfM4fAj2kJJvM8jn2HgQymQ2LPRcHM/HE=; b=hpvpQ/kBoNA5xZ
	GeNMWVgKOuG6jcdcsCS1tfhrgHsMZLslfZZC2TUVf9CblIyQl8/yqQWGh/1NYcR/cwWRFLIaRPvZG
	hbQlq6xck3yRguo9dJMcKiHo7X0E78Hy2x52Ih/gsYAyeV4lePBuTR51HMic7ss0XOM+ATJIlcuvV
	mETtHTqB3BEcOfWm5q1t92jTEX1pibPrGbtkASiow3vji25Yk5RTd0b/oPx8urtM2APFB/jLZTc11
	JlbbT3LU2uIoe+sWkMcd8+4kRwxBMsBo5Ur8cZ5iKCPiIFjQBDCfBQP5pN7jbIw8Wmufoe99mJ2FG
	wRQgm25IRIYHRQDXl3Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHr-00000004C6J-0TBP;
	Sun, 06 Dec 2026 23:04:55 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaLHn-00000004BuV-0UUy
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 23:04:53 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c5329af5fa7so205762466b.0
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 15:04:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598289; x=1797203089; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c58G3jusOdIfM4fAj2kJJvM8jn2HgQymQ2LPRcHM/HE=;
        b=Rg2KqtR6QWwBPpVGSwLcstuYkJOeXYlomiwS/buY4blh8pwX73O4oodlanrMnOZp4f
         5Bjk1I/0JWNLzABEtbo7KWJEJ9O0XAe0n3cDVXASiTShxj+bvwEZ0auPOIxgmlyVGwje
         THLX8msND8WiJsNTxh+EdfYpFlIwoBkBMR1AvnIraTM4ME8zMz1sZHLTuMqQ2wvGmOby
         89OrV6KmXKlBxEwdRaqAlRbLC0ecUYZ1QPZu1qydfqYOjWqVM2cdGmA2plLrUgFKGYH8
         Uybo68VDpEarlmciJ4PnU9C6Lvnlhv6b4IrBPLdpQZWp25dVbmpyJJCWiAmi8+ZTbf6J
         52bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598289; x=1797203089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c58G3jusOdIfM4fAj2kJJvM8jn2HgQymQ2LPRcHM/HE=;
        b=SW9lbDJNCiMk7UEQ6XaWOL6o5TEA88U82t1hbJLEVKnCqFORmeBL6vL7Ito5SWrzXw
         E4XEQZ/8gBxRCjN12E6V9JQz3m+a9IVtmJdc3WsY9W8BAR1zsV8ntQzoMxnQiAwrHs6F
         dNpSYFL83//WdNSyD8aNZloFzkW72tPJpG8wuiYMdUvNn68lp36ZYJw5eYHEKDT4YL3j
         yBuOJ+znX8E6jIZ2atPNwXaTRI5D2V6Y2lJwuXdYVpjrS14huUadkYC2TagUgWJcOFsP
         Mlmr6NIoAMuvT+6FP9py+E7l/o+pAFuI604HEvVlG8MqXvrxGCHXUMhmc2npTM4Vvt6+
         vpNw==
X-Forwarded-Encrypted: i=1; AL+hErGDx2Z+8PW0knezej3loVkFalol0shqu7saf40DaM+8I86ya9YyKa8JUP2XDEYZ9+rOjg/PurQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z+gKB+n9lmwggSgJqVrvSTF/uzT4kEngb3F7trMxclI//Pzo8FY
	3gD5LmXdw5/Tk0mH7z1JQgttmgF53aPRpn1nxH1C8HBcXoKWRqlFYY/QQAJAN7KB7cHBAvst9JF
	QDmvm7P9+
X-Gm-Gg: AZFdTZddktX6yc2G/knbRjl8Q/jT3myvJuhjykR3mIt0B+iwpuQ9pkj+WhPEdr5m041
	7K320piKlnz3jQkf61vP7B6ZMv/3C0SSuu9nHdiZrhERqv/aapCuKDUFYLPsg3p09k///VgX+9J
	CyM1YTiSl3KRJ8yYyFDuhvadG5fKTTrm8tygXfeadNn/Z61SpxyWxhgDtoTNB5J7YE5A8tqyOqN
	rI92jk53LxvRPSHHLWtyIsNHxYhkA5HorIaOLl6nwxWavJXh2iK2vZNsv325wydQ7ngttQPi7Xf
	736VE14RIScDkJp5HOvP4xuvmLbYlZUUOeiWpDxVwP4LUS9u01JZU8WqU1oOfhVgELm20AjK+fX
	lgXGeFGLtHDj0toxoEI9qlEAAy2A0x6/WWAAbC4ugfNW9HLXjPCfovoC1uEHcl157X7FMBvoigr
	wHofBr0rSSmYev7uYGRMf3acMTmE9tWSsHdDeEgHIpgb+0Xm/BWAGaqdFna6kmUE2hkLAezoG8t
	Ir6VwJ9uURDzouTH6ykXMXZ8bEiBkWMf/R+ro+v4dIu6mJSlxBmF4sp1TFN3jBtu/3snH7pz0Wa
	HdwbeitsNevysNhxQDHXyMBtrTUZbhn7E8oQkHH0N98Ed/v2IbRnDQ5klc2APxXvd+dQ67wnxVc
	rOrg36xQAd5OaveVoQLtEsyp8wTDVFLj+HgqWYy7pERiBKcqkLFkLtryKr5xo4/jVi5ycZZNOuT
	akARRTopEWVSNTqwUiw+hSTdMFZJ4JQQix/x1UmQwuKNemHcLAwODC1KS5dh9u7iwR2PPKw5GHk
	cTBl1t3rQgYziWY6/9Pf5PshRVsHAbVZT+jY5ogsN820TrrApBFaFxoEzWYMcBZl3NOBjSH/skH
	kwEyz01iuE+G9uvzMh6lk7hcGpw1zpFeH17HmyZaJdI=
X-Received: by 2002:a17:907:d16:b0:c55:4b52:5116 with SMTP id a640c23a62f3a-c554b526915mr175187766b.26.1796598289434;
        Sun, 06 Dec 2026 15:04:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b75fdsm379513966b.3.2026.12.06.15.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:04:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Subject: [PATCH ath-next 07/13] wifi: ath11k: do not fail a station state change down the list
Date: Mon,  7 Dec 2026 00:04:30 +0100
Message-ID: <20261206230436.620621-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206230436.620621-1-julius@bairaktaris.de>
References: <20261206230436.620621-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_150451_275086_426C0C73 
X-CRM114-Status: GOOD (  15.79  )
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

mac80211 moves a station down its states whatever the driver returns,
and it warns when the driver fails such a change ("Driver is not allowed
to fail if the sta_state is transitioning down the list", and
WARN_ON_ONCE() in __sta_info_destroy_part2()). ath11k_mac_op_sta_state()
returns the error of the peer delete for NONE to NOTEXIST and of the
disassociation for ASSOC to AUTH. These fail whenever the firmware does
not answer, for example with -ESHUTDOWN from the WMI layer while the
firmware is down for a recovery, or after the WMI timeouts of a crashed
firmware that is not being recovered, so a station that leaves then
triggers the warnings.

Both branches tear down the host's state for the station whatever the
firmware returns, except for two early returns. On a vdev_start_delay
device, ath11k_mac_station_remove() returns before it frees the rx tid
queues, deletes the peer and frees the station's stats when the early
vdev stop fails; mac80211 frees the station all the same, so these
leak. ath11k_station_disassoc() returns before it clears the peer's
keys when the RTS/CTS protection update fails. Log both failures and
go on, and return 0 for a change down the list; the warnings still say
what the firmware failed.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index aecdae6db2451..e68389552e7e2 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -4981,7 +4981,8 @@ static int ath11k_station_disassoc(struct ath11k *ar,
 		arvif->num_legacy_stations--;
 		ret = ath11k_recalc_rtscts_prot(arvif);
 		if (ret)
-			return ret;
+			ath11k_warn(ar->ab, "failed to recalculate rts/cts prot for vdev %i: %d\n",
+				    arvif->vdev_id, ret);
 	}
 
 	ret = ath11k_clear_peer_keys(arvif, sta->addr);
@@ -9909,10 +9910,8 @@ static int ath11k_mac_station_remove(struct ath11k *ar,
 	    arvif->is_started &&
 	    arvif->vdev_type != WMI_VDEV_TYPE_AP) {
 		ret = ath11k_mac_stop_vdev_early(ar->hw, vif);
-		if (ret) {
+		if (ret)
 			ath11k_warn(ab, "failed to do early vdev stop: %d\n", ret);
-			return ret;
-		}
 	}
 
 	ath11k_dp_peer_cleanup(ar, arvif->vdev_id, sta->addr);
@@ -10066,6 +10065,14 @@ static int ath11k_mac_op_sta_state(struct ieee80211_hw *hw,
 				    sta->addr);
 	}
 
+	/*
+	 * mac80211 moves the station down whatever is returned, and warns
+	 * if the driver fails such a change. The host side is torn down above
+	 * in any case, and the warning says what the firmware failed.
+	 */
+	if (new_state < old_state)
+		ret = 0;
+
 	mutex_unlock(&ar->conf_mutex);
 	return ret;
 }
-- 
2.53.0


