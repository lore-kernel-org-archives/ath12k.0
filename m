Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74612606A31A
	for <ath12k@archiver.kernel.org>; Thu, 24 Dec 2026 09:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XZjXvu/I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xNnZE44dLJFckFOS6bxjkvD3AM4UZoNJl/GWhNMV+90=; b=XZjXvu/IKLyete
	VaUsXTewYxipB1sFwUfOY5JmjyD+/lZShRNZnfIlLWyHkUs8sg7m5aBNBFeP/4ZryrJi25c18MW5Y
	r1vpQddj9XOTIA0A+6FGqYni+xhYc1MD8hdlFedVu3aPCcRQbj9ax/N5UleeVlmbkyU9/q6r5f+8B
	M6nBxI2+XEDbyNjVKcxtSo692u4T6JwnI3dwjD/n+oYnEgRZ6BeO/iH7WllUhYjaKMQwmcW3r9/sk
	fGt5n4Fmn1bW7YtHrz39IOLy70G7lUWE++7s+BQKzwhidsv0isOGFXuWbV1kYu+1FLimNCBKLucUs
	VLhOgP1iPX2hraNHVztA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfRa-0000000Epcy-1I3k;
	Thu, 24 Dec 2026 09:49:06 +0000
Received: from mailgw.kylinos.cn ([124.126.103.232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfRW-0000000Epc1-1spK
	for ath12k@lists.infradead.org;
	Thu, 24 Dec 2026 09:49:04 +0000
X-UUID: 38d16d02ff7f11f19a56ed5b684f684d-20261224
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:ca596171-89ff-4efc-be4e-88d36efa6b48,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:1fb40adfe9993034e8603fcf2c6b6bc8,BulkI
	D:nil,BulkQuantity:0,SF:81|82|83|102|850|865|898,TC:nil,Content:0|15|50|99
	,EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,O
	SA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 38d16d02ff7f11f19a56ed5b684f684d-20261224
X-User: zhangyunfei1@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zhangyunfei1@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1097268840; Thu, 24 Dec 2026 17:48:50 +0800
From: Zhang Yunfei <zhangyunfei1@kylinos.cn>
To: 1850029304@qq.com
Cc: jjohnson@kernel.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH] wifi: ath12k: fix TOCTOU use-after-free in ath12k_mac_op_vif_cfg_changed()
Date: Thu, 24 Dec 2026 17:48:46 +0800
Message-Id: <20261224094846.441293-1-zhangyunfei1@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <tencent_B6FFF9D3DF2DA16459CE779CD47563C1A805@qq.com>
References: <tencent_B6FFF9D3DF2DA16459CE779CD47563C1A805@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_014902_792378_1ADAE0FF 
X-CRM114-Status: GOOD (  11.48  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Syh-Xiong,

I could not find a window where the second dereference can go wrong.
Once a sta has been published, every free path I could enumerate ends
in __sta_info_destroy_part2() -> sta_info_free() -> kfree() while
holding the wiphy mutex: the direct __sta_info_destroy(), the deferred
sta_info_destroy_work() queued via cfg80211's wiphy_rcu_work_queue(),
and the flush variants (direct sta_info_free() is limited to
never-inserted allocations, and the insert-failure path passes
synchronize_net() before cleanup).  Lockless RCU readers (RX, TX, NAPI)
are covered by the same protocol - the sta is unhashed and a grace
period passes before the kfree - so they do not rely on the mutex.

Your callback is not a lockless reader: it holds the wiphy mutex for
its whole lifetime, including the sleeping ath12k_dp_arch_peer_assoc()
and ath12k_bss_assoc() calls, and I could not find a wiphy_unlock() or
mutex_unlock() anywhere in that chain (the handful of wiphy_unlock()
sites in ath12k are work/PM/debugfs contexts that take and drop the
mutex themselves).  Both sides use the same mutex, since each
ieee80211_hw has its own wiphy.

The same serialization covers the ABA side: every write to
ahsta->assoc_link_id I could find is inside ath12k_mac_op_sta_state()
under that mutex, so the two reads cannot straddle a change.  I also
checked the driver-side async retention the mac80211 contract leaves to
the driver - dp_peer->sta (readers hold peer_lock or RCU, and its
cleanup runs synchronize_rcu() before kfree), arsta->update_wk (a
wiphy_work cancelled in ath12k_mac_station_remove()), and the key cache
(entries dropped on the matching DEL_KEY or a cache flush) - none of it
outlives the callback-driven teardown.

All of this is static code-path review; lockdep_assert_wiphy() only
fires under CONFIG_LOCKDEP.  If you see a free path or unlock I missed,
please point me at it - that would change the conclusion.  Otherwise
the snapshot and the added NULL checks look fine as defensive
hardening, but the commit message claims a use-after-free ("a station
or link removal concurrent with the sleeping WMI operations can free it
before the second dereference") that this locking appears to exclude,
and the commit message itself marks the finding as static-only and
unbuilt ("Triggered: no").  It may be worth rewording the description
and reconsidering whether Fixes: still applies.

