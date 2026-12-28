Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A8B60A2601
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WMd9hbvO;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ABFbdHkP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ekVa/yLpq6m1EGBdIUAVXyxiP1VJwmKMkAsRYsrRNFY=; b=WMd9hbvOOEhTO+
	j++fe0G81gyj6TXBqUpq43iIse8nuymWAw/6BTtVNm31m8ZGgM8JgxjJKlm22vKp0kIiG2o2CJZi4
	j/BWtkZCojku52aKt/dP3Rfvp4BTVEMNUvp4cVvUXrb5t5LIWUHwordIySGli38iG+HyaAZ0Syf91
	7+zU6u58Zye8ZPxH8OIcqCN9p+vm1inciXV8dqUOjvuuaKeVbBPHhxiNpm/Fpkn8r/MIa+fAy6F5r
	McLs6mP9bVWKO2wS0x3MVMHG3vQ7wAAQ+QM6K582ij32EWwJTLTYl2qaojiWFfA/pKAudXJ2DcOmG
	P/WqM0fgMuWdpsIVokwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZf-00000002JKp-3qkt;
	Mon, 28 Dec 2026 13:15:39 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZd-00000002JJ2-2OSV
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:38 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c55ca0025c1so821967466b.0
        for <ath12k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463735; x=1799068535; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekVa/yLpq6m1EGBdIUAVXyxiP1VJwmKMkAsRYsrRNFY=;
        b=ABFbdHkPBTgoqzjqYJi3My4aVStwLp9enVpk6/v66LZmb1Y7bQA5szKAMYTha6QHea
         H97cYOODKmL8DpIPZQxK44lP6vy7YSBXLjUFhSeykTHCcaEt6/mcWLV4DqaTD4D0EDZY
         CmpYXyFCJpeXJ6kKc/GS88o9nfCw8bM9E4omFvClDSMyT2M9v8lXblntNtM8av1xbW+4
         TOR1SnF/nxo2fjlqOZQijXoJyE1E1OxEAGiq572KoUL1dwhpyAtpAPrAOgthkVkuNX9i
         AfF6YCeG2tfTJht/U2HL9LHwU6E0lSldMCcqRV4+VgOW+AAPWXhrTaqPhlEhMJlYPOh5
         kEMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463735; x=1799068535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekVa/yLpq6m1EGBdIUAVXyxiP1VJwmKMkAsRYsrRNFY=;
        b=btMMFHgpDSPpaXmgqZj1sfO9GjbH9/FkCU5JBMZvfJ4JRnEcl8J9jfEym1+SJW8DMI
         +ZBwhXKyl3PiS4EDpV03pG6lHiyfO2Tox5wR5A+9NZT1bR7dtCKxuajojWjNl66MT2Su
         MxK4ci91Di9Ab4WCefdGBdDg4piim6ZFA3Pt7rDAwRLRXTywS1h+lcmtBp6nVp8RITWk
         4lWV5DgyvQvFr6KcLgNkpLvZzqdrBJ4cdrXzWLDfk+TIK6mqAxhtc8AWcZh7qlCXrdlg
         MV8c/HKu0mCVtY2qFR2V6/F2n45cZBP6yCb++R/eTHOhdEN6UfHLIGa62afOnL0ImsrL
         PHYw==
X-Forwarded-Encrypted: i=1; AL+hErHDUpyK0PACASGBwMAgcHs8pKNGnshmzA7vr00NapDa2oOF3KTGo/WcqOWRZYQaeUGpEcT3Ang=@lists.infradead.org
X-Gm-Message-State: AB4q+uEi3Y+/kXZm1urm8J9f9LUeBHRkedQme0DJAQJ2YuAGJXGHMFrC
	X2kqXpWRSwE4SbxrWdlbdJnyG0bH6VGr1mQBKy3Itk4wbEOl+eYyuJQeAmp274XrNQ==
X-Gm-Gg: AZFdTZcya6380ER5ND4ZPNShjp3/KnVrbt3istv0EFFntMBfArDM4WFFkoWPh5F5Iqf
	WjgKpR1WSrMdVNmdm112IWn+5v59i+lG1asJ8Ke8U1nsGl+5bVu3BVpiy7IGKvWdOB0IqBY06V9
	qBCOQSwxedlm+eltCV5zQMKHFvjLW94TPtSpn20ZIhAfwmhr9PSkLmyvGcu1RbH4SpywQ4c//qs
	nCI4dcYqjRaehd3/AfMGxUTm6ozUzu7xANt8fTZnPvgIJVkxaK9iRhomWIr/f1lvTcppfR7p5Bi
	NOGm+Ijwe9dc7iJXG4hI4n1vF6A/OU3Mv2CCCu0gOjHTK3eHL5HbJ3grD3moIER78r8lRuGSV/o
	TPze9EAVV9FhwUhEldkmZa9X/uFFCqiYofCp8F+uY7jSPLfWWnzAjGhYOYdWsSFujdB6Id04zTz
	8bvhXLXCjw/O0xTFbPfRzFs+Ge26CFadKI70PTwXhli0LQP0pbskQGwVfTfqYEEi6BYIymqiLkf
	97i0FBpYtw0liGz9zzFm+3TS8xkkX/w6ZmTSyb2cdBBHimhJ+xPobU08IVR8lfsv0qlwg+YCffu
	k3Dzpjim8VCA6hGocuLV/TXqy7TL73jRTBBP8fE5PqSNtK7z1rHXEVuJs6EyuoBz8gROly/jSmm
	/2PQzalNeW0XNOUhllHCTRU8tHzTXoGA99/grjL527Mq0MRomPK7yKit+3tGHg9z++clxGrqWu2
	675CPwbH/DzSHYyhMqQQxYPQVXtbOunGJ/m13JPfROLsr/R9qRruOriGjypwSmr7TnE1aGiSvuU
	O9D6UlIfjnIspVUMp5+nkX7Osl8CEp0sfRr1bEO/x9romTusuO9T4zpJXGh7tsLgw6CJu5I6Src
	kwmggxxdl8g7iorTnu/7W2oP6wKWdmm2kpuO3o/IFVtpbjm8Sx20iPIfE9fFf3k=
X-Received: by 2002:a17:906:478f:b0:c52:5e86:a973 with SMTP id a640c23a62f3a-c59ea7d3b6dmr1204456866b.16.1798463735088;
        Mon, 28 Dec 2026 05:15:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 01/12] wifi: ath11k: keep the TX power over a restart
Date: Mon, 28 Dec 2026 14:15:21 +0100
Message-ID: <6ba26c4785c0a93a7dd321dfe5059a49fd689e2e.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051537_633286_618F191A 
X-CRM114-Status: GOOD (  12.80  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver sends the TX power of the radio only when it differs from
the value it sent last. After a firmware restart the firmware is back
at its maximum, but the driver still has the old value and skips the
command when mac80211 adds the interfaces again. The radio then
transmits at the maximum the channel allows, whatever user space has
set.

Forget the value whenever the radio starts.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..e2948463cd595 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -727,8 +727,6 @@ static void ath11k_pdev_caps_update(struct ath11k *ar)
 	 */
 	ar->min_tx_power = 0;
 
-	ar->txpower_limit_2g = ar->max_tx_power;
-	ar->txpower_limit_5g = ar->max_tx_power;
 	ar->txpower_scale = WMI_HOST_TP_SCALE_MAX;
 }
 
@@ -6715,6 +6713,8 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 
 	ath11k_reg_update_chan_list(ar, false);
 
+	ar->txpower_limit_2g = 0;
+	ar->txpower_limit_5g = 0;
 	ar->num_started_vdevs = 0;
 	ar->num_created_vdevs = 0;
 	ar->num_peers = 0;
-- 
2.53.0


