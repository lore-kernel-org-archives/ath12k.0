Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42F9606A68F
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 13:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hXXJffPK;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=u3OX8IFz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ee/du1oPlRtl8oiZ78/I18GSMPJdTwu7FGvjdFXeSi8=; b=hXXJffPKDw4eBL
	1KAytDunU8J0pbpas+3dIcj4NCfhCwxQndCQ+O30bm7Nj+D7+LVChOJuOpCLXE5nFaqnncnau0CN2
	TG+Ceheng6u8yufJhFk7xNyKG0DVm+e9M/XoRVcQbPgQYkuebFGQRuuJFQq1bMNNYEIkcLSh3E4SV
	N5XoQOBQhza2m8HnqqbnERB9dV6wPixPlzb7DsHa7lAg7fGNII02ui4MJoeXnJMXRwDhUJPILSz8X
	hx3vHbHdpZg/aaEx9AjReJx0lft3oBiXxvVR/+pQDYcUlb0Bv8tApTR6kdObK/loqYBl8TA5QqPRp
	/3XTAQanWtMAcoLUB3Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZv-00000002Jwk-3guz;
	Mon, 28 Dec 2026 13:15:55 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiAZm-00000002JWb-3T9o
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 13:15:49 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c566cf8359cso800863566b.0
        for <ath12k@lists.infradead.org>; Mon, 28 Dec 2026 05:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798463745; x=1799068545; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ee/du1oPlRtl8oiZ78/I18GSMPJdTwu7FGvjdFXeSi8=;
        b=u3OX8IFzwkfhbBsAyktLqViyY151p/mHQ/idi17tXOwb65V3r/knUNa8cJ5eh33FXo
         Gpp7b4ZGmaCxjh+lGDg1Q5WcYYGvGsVd52TMqjvDz3wEQ2IfgQa8ZvLdP/jvgVskIthi
         QvgbVCNY2gWQzYJEtTD7elCKfVvkGnIen/Gmk5QDKL9wjWL7GoycD71QsVv4FiUjcJD9
         nVyux1FICWVng7jBwdtItDso8jvfyxsbtNVLApCkETb/HtIA5+4JMx3zOPiUzGo7CG9q
         KxrXw3yLdJFjnA7jg9G6AoxlM4HYpfNpul5Z1hoHdg8qHolsiZV/7TelvOfZoixkU1oV
         NAWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463745; x=1799068545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ee/du1oPlRtl8oiZ78/I18GSMPJdTwu7FGvjdFXeSi8=;
        b=K3XSAkP8pYA0ZjJyxQrJUL7jmVL+KjMTygAxntxvkFdjSU5yuHJEgwit6HdwLOivzk
         y/B/7IQHyxDs+Rh4/35Agvj4VrVgnT1hRMt7fSXu0wsPVeeqjlzhXWaXgRgsLL7JII1n
         od/lDhpSzTmPe96WXgUIlSt4E+WvjYuusyHIUwlHExClJ4jwR1H//6/bw4AWpfaKsBLA
         hUtUhJDzTtMX/mN82OeeduNvlbUWIq6kuLA/m4NlCr7etThty/3g0EokgwoU3N50bVUN
         inEJEZFGnP4g9pq2bteXhgLM5pxZ2nh9/uYRxwHv41jkdGV0A7ehyGZY4lnVU8xlgeDA
         m45A==
X-Forwarded-Encrypted: i=1; AL+hErHQAHH9Cguxh0JChQ+d+Eg4bm82lyknPtlIbarpXh4XteqGbOxAtYuxfsArjCl0OSBJp1EoaF4=@lists.infradead.org
X-Gm-Message-State: AB4q+uHD688oW6uqIanP79eBzPM0BYdT+gh/RpBSciW9bexEbmVcxfd9
	LHhvLm2KK060GW1/EI6iCGQXysqh2lK5x3j3DFFD71r/z31J6dc1M+KHGs60WywWbw==
X-Gm-Gg: AZFdTZci2Va8OBJoH5qpmehMtEwIncpo9Dgxv7lhvHATE+vc2VNaSo7ZgOY45FVJA1f
	1ONv+Ve2SEr+VokFNCcYdR7H0y3F9UErqjgiNus1ON586JeJfYFgmNYErfgoH3/1Lcrq1OhqWAM
	r7Iiy7DsRi1sgEu3lYrKyL+i1qGLHbvOlaxgYo6BFWKLkyzMEYDmRkUrF10qUghs3gJYLn0c2ru
	2mKIzw+DYGVHQI7qt7OY+3LLt4Yj9Y+e+rWS6MWllIdGvwYyYoqRE4gJflyCVK5EzraUCZUq05h
	VilRdJlqIL7UCVLroeWT2+fyaUxrSsvMw1sAsJqbLAVULl80JV1jv042iTg4pz+gFFOPvf1xpVL
	vHn/fcK5aSMl+lZbd9sYJW+kEPhNefIvtJJiRR0SZOpEaWwKxGWtwyQ7GyQppsRt3ypprWvEF0+
	OUSsPQCOd31HXk8UkRWHR/D44ldlmZGcI9LhKD/HxZ3m39D8ptoLHp3pnikHWJyVTbJRXJKEtX+
	mIzG0P7JNEJVIet/ONedBY595LS4+Bu9P/35nUIohzHByHUuUmElGZ0Q9j9RTc8GXmJVnZG9K7o
	j7S6qpogBmbBhkqsZa6d7mwszvjVOKXfhLYe+5zdKABSc0uFByHTqT5shQXAikSNQqgB8AORs4o
	gJz/Fz89T0zJaa5/fdFfF1oLj41wyQ3TuPfoXEnKuu7aTmvm4aM20K9ZJttHe1dJwZ4jqD6d2sC
	o0K224Q2m5Brb/nKWURYrqU+BORzcH+Vus00fFWIPPB0rLnVXnd6E8h3B4OD4urZZhmc+SCAcZN
	tlGk3KSJozC1LVlittkr/WP/BARplf5WAJ3AoKSWiB7PEL+iFoWurG/RGZt3dscZcV284/Lcit9
	LJp+t8d4I2ebjXunl32WeKmgnrEmC4SJyUP8pKBFhuYgHMGPHUtVWcEfg8R7IJI=
X-Received: by 2002:a17:907:96aa:b0:c3f:153a:865f with SMTP id a640c23a62f3a-c59ea826446mr1204877566b.40.1798463745110;
        Mon, 28 Dec 2026 05:15:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513ab7.dip0.t-ipconnect.de. [217.81.58.183])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm784844066b.1.2026.12.28.05.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:15:44 -0800 (PST)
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
Subject: [PATCH ath-next 12/12] wifi: ath12k: keep TWT on while an interface of the radio uses it
Date: Mon, 28 Dec 2026 14:15:32 +0100
Message-ID: <37213171514894ab53cda5000858f8fb41ac54fe.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798033252.git.julius@bairaktaris.de>
References: <cover.1798033252.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_051546_955249_AA21FB31 
X-CRM114-Status: GOOD (  11.88  )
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

The firmware switches TWT per radio, but the driver sets it from the
interface that changed last. mac80211 raises BSS_CHANGED_TWT for every
AP that starts. An AP without 11ax that starts beside an 11ax AP, or a
station interface that joins an AP without TWT, therefore turns TWT off
for the whole radio. The 11ax AP still announces that it is a TWT
responder, but its stations can no longer use TWT.

Leave TWT on as long as one interface of the radio uses it.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 73b6611b458b7..61db7ddc732f1 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4083,6 +4083,25 @@ static int ath12k_mac_set_sta_txpwr(struct ath12k *ar, struct ath12k_link_vif *a
 	return ret;
 }
 
+static void ath12k_mac_update_twt(struct ath12k *ar)
+{
+	struct ieee80211_bss_conf *info;
+	struct ath12k_link_vif *arvif;
+
+	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		info = ath12k_mac_get_link_bss_conf(arvif);
+
+		if (info && (info->twt_requester || info->twt_responder)) {
+			ath12k_wmi_send_twt_enable_cmd(ar, ar->pdev->pdev_id);
+			return;
+		}
+	}
+
+	ath12k_wmi_send_twt_disable_cmd(ar, ar->pdev->pdev_id);
+}
+
 static void ath12k_bss_assoc(struct ath12k *ar,
 			     struct ath12k_link_vif *arvif,
 			     struct ieee80211_bss_conf *bss_conf)
@@ -5276,12 +5295,8 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 	    !ath12k_mac_vif_link_chan(vif, arvif->link_id, &def))
 		ath12k_recalculate_mgmt_rate(ar, arvif, &def);
 
-	if (changed & BSS_CHANGED_TWT) {
-		if (info->twt_requester || info->twt_responder)
-			ath12k_wmi_send_twt_enable_cmd(ar, ar->pdev->pdev_id);
-		else
-			ath12k_wmi_send_twt_disable_cmd(ar, ar->pdev->pdev_id);
-	}
+	if (changed & BSS_CHANGED_TWT)
+		ath12k_mac_update_twt(ar);
 
 	if (changed & BSS_CHANGED_HE_OBSS_PD) {
 		if (vif->type == NL80211_IFTYPE_AP)
-- 
2.53.0


