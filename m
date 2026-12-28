Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA6060A5BD5
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B0FzqY4Z;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OlEUZtzF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ai4B4Au1F1WkKc4i5ZuUzKqRXq0O0vpWW0GcQwwf1FQ=; b=B0FzqY4ZH2RuoW
	4dPWey7zZjXC6tKqlSqrXUQ51QIPbGJTVZOx9a4gOESqSV43mQXydy9mitaKdcl9J/H03CwBeiiRp
	Co6micOGUpitEmnQiwvfjjJq355o8SASEEqJ7g6LlbytNchEXnvgpYqr4pQl1I/LxJHzEz5YAyDDo
	yr+5cU1JX22ODBOBL17EVbTdPk8D5eMwWDutu/wgN9puomlFRWdVeKz/QS+6PP0Frb4QayvI6q6e+
	iNH7iyG8KWA8SevnyzkqYFOnXk/dTUuHUPYREtSrV6xNZ7iEfMByxg+xVUjBGz/wlU7I8cSiPz3dt
	FOGkhmVJjsFAdnN0623w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZm-00000002JYh-3GgB;
	Mon, 28 Dec 2026 13:15:46 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZh-00000002JM7-3gQl
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:43 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so161850766b.0
        for <ath12k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463740; x=1799068540; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ai4B4Au1F1WkKc4i5ZuUzKqRXq0O0vpWW0GcQwwf1FQ=;
        b=OlEUZtzF53P7yxIx4N1W1n3X0U6xP8QNqk4i4woAGG0ufUXqo9q2Hwvry6PY2auylB
         9H0SAKEFNDZ5sFHKKnwdrB661ljIbN2d5JWlaGCIIDUoym9oPtapvUFD7mzmnMhuWKXC
         3eAGgu4y2MZAGpR9SMQeKEZIIj5z/9II5D+k5sPaeXPbdmOEYsJM5oJiuHVFIiYvuqVx
         mZw/kBxQ+8u77Koiucs/EfPKTvRrn5UQl5qdpOY9Oj0wrq3XaDi8yiHO8GtjYg4LH2en
         HehxE9pfHCGXeelrzWWpMToh4LqzhOsiSZk1q0FhDS1F1XNfDati5IPhBSYpCr9Bh4SZ
         09Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463740; x=1799068540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ai4B4Au1F1WkKc4i5ZuUzKqRXq0O0vpWW0GcQwwf1FQ=;
        b=irJU5ghGKGciybEPvmmO24suPZRX3k8OSK/VvaplVDNicQ+jtXOQT/98ezhBM3nNTU
         rLzmSYGg9CuE9yYvRhMEzohwaRE4Q9U4f+G+wNW7n3JwohARjTtzd4DwynEdOHM2IxEk
         njISk7boI0W0KqoHKneKNKwMoXGIkR8y4k4jiiRP/X3TNi3WQ71s/IL9itn3yRL40UnR
         rknjAgCRxBrvZ6YJnXs0Ykg2l5ppAk1x5AzCSzsJlbyLb8tpmH2wgurkLb4AOQM51qwA
         BKY7rR9Nf3WFxsolK8UFn2+g0jrm6tTNozE988wuU1SQiBWOsvUaiRg7FHBAUzdadzbg
         RTMg==
X-Forwarded-Encrypted: i=1; AL+hErFTJXBssMiZ7vYnUKKNhA91rVuz8nfTKfmXdpBGNgqc5bmFYOUtcYhUFjOqfSslFpe4dBmfTd4=@lists.infradead.org
X-Gm-Message-State: AB4q+uELtQXrHYXboS8riJXDjodsNpi6DrLA5IqOHuDGUfIx1xB5/T7d
	HRc5PXeE2Ra0K+WyfOkAuuDJ9gUtAjQIEMEgc6pz1J4XufeCFDWRoeuznsRtA/7xWw==
X-Gm-Gg: AZFdTZcEyzttXCkWWNxYnZza5XHsAMAt999FZFkDvP4QACbvVuKQRUqzOIxuFubj0l7
	swg8pNSErDCFc9JWLuzJDexwH1j67fpfWktm5iBa8mFtPNawh+ygzXDMOdcqcjMgeSyeqc6EaAD
	ERNKlWM3MG5sMtxn3QGs4K57gd8gByTrFS2GjupVxqUD+tA3Lr7px9SnAY0/55nvA0HYshIcteS
	X41gSmFPLbUKir+Avr3HXSO7wh9HctjnUNsKMcKB6G9peGKmTvLm2zqp4POMzMjDuOQJvfosWd6
	wIw237XvOLqxBUlLImo1Qz6UAOSRbN71GCHeCMC9fOi1toYl+EQsRE8K2jZdJx6OZ8xHLYauVyl
	e1yijSez4Ri0vOmLzHZeaSLGATDFcO+k/YL+uqR+4Wk42adVdBkoYVjlav6JqPdxoSrmPPmNH0S
	foP/5Laak3S5YOMvLmWQNxNDZVElm1z1FmMHg+5f7jdCwxosi0hilPctg5mbz8qhkzKpRuOlEh1
	tmXbf2x7MWMYaizp9/MNfwseHBFV7kIaJoqGYVWvO9IeAocrIK0MDkngJNNKH6IYrwGBAS/q2vD
	Zrnln4cMxg35JK//52ydpsUbSzULIouJG8vuu0YTz21WlkoZYgxx7EnQVRjYa5Myu9uC5eAyTSt
	aTNkERHhclqTo6vy/JILh3fFV+BGI/CtaL9WWIPRv1iCkmsl4CVOzbdAK8ivTUzmklNR2G18Oor
	LZiBFqX95rLqzBBqGonE0sqPjZfqqN912cYTlpmf2vq1fOdeUEJO11Kfuar/ow9O80OgoHnTIOL
	ZM/D1pHyB73tclFaFgyuBhLExdNygkjH9QtebWOgeF3Jl0BjuwNVtvrg61NnKfDHzlR8pssV+IZ
	8zlS/D+S4a4RQVVTLxRjDI9r4mETUjrHdtD+9Ez+QAMzz66Yego9gZFhvyxSOkU=
X-Received: by 2002:a17:907:e8f:b0:c59:b602:7c94 with SMTP id a640c23a62f3a-c59ea81622dmr1136361666b.22.1798463740209;
        Mon, 28 Dec 2026 05:15:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:39 -0800 (PST)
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
Subject: [PATCH ath-next 07/12] wifi: ath12k: keep the 4-address mode of a station over a restart
Date: Mon, 28 Dec 2026 14:15:27 +0100
Message-ID: <ee76e58887ba085b44af4390d25858b596c8a53b.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051541_989569_F2684D84 
X-CRM114-Status: GOOD (  15.12  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mac80211 tells the driver once that a station uses the 4-address format,
when the station joins a 4-address AP VLAN or when our own 4-address
interface associates. After a firmware restart it adds the station again
without repeating this, and ath12k clears its copy when the station is
added. The new peer is left in 3-address mode.

Keep the setting when the station is added again and send it for the new
peer. The private data of a new station is zeroed by mac80211, so the
setting survives only for a station that had it.

Fixes: 2f57f737dbf3 ("wifi: ath12k: Add support for 4-address mode")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/core.h | 5 +++--
 drivers/net/wireless/ath/ath12k/mac.c  | 8 +++++++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index cdb464b91dc86..9de271a55f279 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -538,6 +538,9 @@ struct ath12k_link_sta {
 };
 
 struct ath12k_sta {
+	/* mac80211 does not repeat it after a restart, must be first */
+	bool enable_4addr;
+
 	struct ath12k_vif *ahvif;
 	enum hal_pn_type pn_type;
 	struct ath12k_link_sta deflink;
@@ -551,8 +554,6 @@ struct ath12k_sta {
 
 	enum ieee80211_sta_state state;
 
-	bool enable_4addr;
-
 	bool is_authorized;
 };
 
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 5f5b77f07d997..74dba647661e7 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -8010,7 +8010,7 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 	 */
 	if (old_state == IEEE80211_STA_NOTEXIST &&
 	    new_state == IEEE80211_STA_NONE) {
-		memset(ahsta, 0, sizeof(*ahsta));
+		memset_after(ahsta, 0, enable_4addr);
 		ahsta->free_logical_link_idx_map = U16_MAX;
 
 		arsta = &ahsta->deflink;
@@ -8159,6 +8159,12 @@ int ath12k_mac_op_sta_state(struct ieee80211_hw *hw,
 			prev_ab = ab;
 		}
 	}
+
+	/* The station had it before a restart, mac80211 does not repeat it */
+	if (old_state == IEEE80211_STA_AUTH &&
+	    new_state == IEEE80211_STA_ASSOC && ahsta->enable_4addr)
+		ath12k_mac_sta_set_4addr(hw->wiphy, ahsta);
+
 	/* IEEE80211_STA_NONE -> IEEE80211_STA_NOTEXIST:
 	 * Remove the station from driver (handle ML sta here since that
 	 * needs special handling. Normal sta will be handled in generic
-- 
2.53.0


