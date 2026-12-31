Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D76606A68B
	for <ath12k@archiver.kernel.org>; Thu, 31 Dec 2026 11:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P6DmW8hY;
	dkim=pass (2048-bit key) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=N53IYRJ/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RmNCf6pmr9Mn4oxAb92fP+1oEiRBOWl5eedDb8VhWgM=; b=P6DmW8hYpECt5Wnphrq3leV4uM
	D4YvQ9KuDSOGc/VrP9eS1IXnkcDMkrKi9PR792nPWg4aREKxx/0+2KkcnCmWzVK2oH2oM/GQfLYwT
	SOc9cx/xFux6tKACXxq0YXKA3HQ6KTMF+xXyDbgF6Xb3byThztxNdM1zI136VJI33FR3c6GsWOoNw
	c+LHWc9+K1bUaeD1d82+M38uiPvkgQfgl8Q2fygaD0/vE+zizsqTK0lji5YLmtFFOfMQ8wgJswNwF
	ZjulHbA6KlAWcl7uBasuR67OAJIaXVoZmHtqtc81IUdputmVbSihMpSyecRta/NOblqV6srXHTVWb
	spSy2cbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjEiG-000000003ZV-38Hk;
	Thu, 31 Dec 2026 11:52:56 +0000
Received: from layka.disroot.org ([178.21.23.139])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjEiC-000000003XY-16Il;
	Thu, 31 Dec 2026 11:52:54 +0000
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id B429C8348E;
	Thu, 31 Dec 2026 12:52:45 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jAkkdj6Gnfch; Thu, 31 Dec 2026 12:52:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1798717964; bh=fIuMf8n50Ra1mDi4TVrRqm6CQ4sd9a33rq8JFQ+jU2g=;
	h=From:To:Cc:Subject:Date;
	b=N53IYRJ/LAGtIjpZ0/mEkSl8AKUbmyhJgw8i/rWpEGZtB1VP+0uTbh/05hV2mg3DY
	 kSnxfq8MVW9jEukMAclKbalYW8yYQDLxjFpfW6vRBF2EL2IPyJ4UkS7zpW2BDvvKbf
	 qsch228iyGsv9gi2l/xK0SJGXDt4uyjo1QQaOSJYC8gGF5zmPkKlMmzlqsnDaOShpK
	 Yymi2jj+Ka0Vx+LB0NGPMKwb7VXTbqW3dtMJ0S9qwfrnqFgFnZ5bqhw92RqAr+TOIU
	 2+4AXBw2Il6Q2sTfvDsMni3HRHcnr+wgF0oZMoy+Jq27+/A305/mMiCaN0FqdThWxB
	 UrlMyR0HPWLVw==
From: Florian Maurer <fmaurer@disroot.org>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Florian Maurer <fmaurer@disroot.org>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Remi Pommarel <repk@triplefau.lt>,
	Manish Dharanenthiran <manish.dharanenthiran@oss.qualcomm.com>,
	Hari Naraayana Desikan Kannan <hnaraaya@qti.qualcomm.com>,
	Pablo Martin-Gomez <pmartin-gomez@freebox.fr>,
	Andreas Ufert <ath11k@domov.de>,
	Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Ilan Peer <ilan.peer@intel.com>
Subject: [PATCH wireless-next] wifi: mac80211: restart the RX BA session on a repeated ADDBA request
Date: Thu, 31 Dec 2026 11:52:28 +0000
Message-ID: <20261231115241.1862098-1-fmaurer@disroot.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_035252_741360_F4FF9101 
X-CRM114-Status: GOOD (  14.51  )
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An ADDBA request that repeats the dialog token of the running session is
declined when SUPPORTS_REORDERING_BUFFER is set. With software reordering
it is accepted if the timeout is unchanged, but the reorder window stays.

Both break an originator that started over. The IPQ8074 firmware used
token 1 in every request we captured. After it restarted, its mt7996
mesh peer kept the old sessions, and TCP to the peer slowed to one MPDU
per PPDU.

The restarted firmware sends the same request again, SSN 0 included, so
it cannot be distinguished from a retry. We therefore always stop the
session and start a new one, as for a different token. Unchanged
requests are still accepted, as commit 21b7022f13fb ("mac80211: agg-rx:
Accept ADDBA request update if timeout did not change") intended. A
changed timeout is now accepted as well.

Fixes: f89e07d4cf26 ("mac80211: agg-rx: refuse ADDBA Request with timeout update")
Link: https://lore.kernel.org/linux-wireless/5806bab7e46506d3c300ab4eb66989d42936aeb0.1771323902.git.repk@triplefau.lt/
Signed-off-by: Florian Maurer <fmaurer@disroot.org>
---
I looked at accepting unchanged requests, as you suggested in [1]. The
restarted firmware's request is unchanged too, so the old window would
stay.

A successful request behaves as if a DELBA had preceded it (10.25.2,
quoted in [2]), so RX_STOP followed by RX_START is enough; no RX_UPDATE
is needed.
Held frames can be dropped, a BAR arriving while the session is stopped
can draw a DELBA, and if the new start fails the agreement is lost.
ath10k and wfx offloaded sessions (always token 0) now restart too.

Tested with mt7996 as receiver and IPQ8074 as sender, one run each: after
the firmware restart TCP throughput fell from 260-300 to 50 Mbit/s
without this patch, and from 245-272 to 216-237 with it. ath11k as
receiver restarted sessions with new tokens without a stall. In hwsim, a
sender restart lost 100 pings without this patch and none with it, and 40
repeated requests on a session in use lost none.

[1] https://lore.kernel.org/linux-wireless/a5b6798819178dd2995c34ec817457e90985708e.camel@sipsolutions.net/
[2] https://lore.kernel.org/linux-wireless/19061b55-a211-4448-8c49-ca8daa6d9d61@freebox.fr/

 net/mac80211/agg-rx.c | 21 ---------------------
 1 file changed, 21 deletions(-)

diff --git a/net/mac80211/agg-rx.c b/net/mac80211/agg-rx.c
index 01d6703767c6..6c98fc46fa51 100644
--- a/net/mac80211/agg-rx.c
+++ b/net/mac80211/agg-rx.c
@@ -368,27 +368,6 @@ void __ieee80211_start_rx_ba_session(struct sta_info *sta,
 	       buf_size, sta->sta.addr);
 
 	if (test_bit(tid, sta->ampdu_mlme.agg_session_valid)) {
-		if (sta->ampdu_mlme.tid_rx_token[tid] == dialog_token) {
-			struct tid_ampdu_rx *tid_rx;
-
-			ht_dbg_ratelimited(sta->sdata,
-					   "updated AddBA Req from %pM on tid %u\n",
-					   sta->sta.addr, tid);
-			/* We have no API to update the timeout value in the
-			 * driver so reject the timeout update if the timeout
-			 * changed. If it did not change, i.e., no real update,
-			 * just reply with success.
-			 */
-			rcu_read_lock();
-			tid_rx = rcu_dereference(sta->ampdu_mlme.tid_rx[tid]);
-			if (tid_rx && tid_rx->timeout == timeout)
-				status = WLAN_STATUS_SUCCESS;
-			else
-				status = WLAN_STATUS_REQUEST_DECLINED;
-			rcu_read_unlock();
-			goto end;
-		}
-
 		ht_dbg_ratelimited(sta->sdata,
 				   "unexpected AddBA Req from %pM on tid %u\n",
 				   sta->sta.addr, tid);
-- 
2.47.3


