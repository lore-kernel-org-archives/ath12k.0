Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371F1606A326
	for <ath12k@archiver.kernel.org>; Sun, 27 Dec 2026 04:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NZG6yRZE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJBgU5Ve
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jEDvLm2Fj7DHBEd5PYDauC0t/4lfkR6xBcstJMSCp8k=; b=NZG6yRZE3tsZNZkop40ywr1x+D
	05AHlEbQZaFF7WLuINhq1XXOegb94u3iFmME6hhxUNouYy8eDv6inmacBf1Ii6FcIvNS22UXcUvM/
	PrUl7PzLQqR7ay4roX1QTqdV7L5BSHBKXrsHuw8iEID+ez4vYBRDL8O3AkykYw2a8FRPI9BH5tqji
	YZtxKoXaQojFOW8YXfSVxIekdpCBFtYoCLqQHxhjedDdPgM4Oug80OQGMoNMMcHnGK30uC1YD71hB
	vcgjzXdhO3MhZNzYKIRWIfMZwpzy6qAAgirjrG8fIOJ/ZS0DJMJP+XZEO1qE8WajNnCdKWb1fvgpr
	IvkD7u+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhfdF-00000000RDQ-1SnX;
	Sun, 27 Dec 2026 04:13:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhfdB-00000000RCN-1UlU;
	Sun, 27 Dec 2026 04:13:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2AABE6053C;
	Sun, 27 Dec 2026 04:13:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798344791;
	b=EubRlk4aA7Sx7LsnDZ/5KXJVBSYjjbtWFEGZrn5jVSskGSSNLT7r0Cch9lJ3h+xyW+t6
	 XgQvF6zoIkuHB17nlx1eCTWatJSXH3kB0J83Hi3LE9FLXsWQGJBpcaBuxMs3xukNKz6+P
	 PMyLjRgcqph46Vv0loQrxdyMxwbjzlbw9KBmoV9oQGigOz7VsB1CYeJoUgQSQXcNAN5w3
	 rY2Zu1RKJdIb/BHRTJHrC66EYkqaOXGmzcLcLbsy9Z5kTwVqmeBbDqZBmHvLXehWo4ILG
	 1inxHOcO1lEkA8+dVel/N2K1Qa+KboRts0cfK/QI7dBB7gMwWeYsVnm9uLnyvYTVrSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798344791;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jEDvLm2Fj7DHBEd5PYDauC0t/4lfkR6xBcstJMSCp8k=;
	b=p0kdDhahd8cFZiiH3qTJiVqRlrHajpBrHjdPF5dV9I+84bkXfZmGGr7zdljJbhgpJzmZ
	 YSVD9sQJCMRlKHQw3l1/51/bEO36MWhxDUJjK0NpcgxtX43K5UySzzTRmOHmNbuClErvh
	 txW+5bLuJmZSQGqAc3TtKVdYHNu6xIlUXt29tAmiZd8FZKQ9v/qLMoPPhPZkLhgdJCZRg
	 kl+ZIhLkICDjqfw6o5lPXakXD7qQnHpgPNoZi7ER9SKxk8WNDrqDlNNKpkFJKaP3S6G5a
	 6DMwT1KcYZ0ZSzp1bKy/MFAVv6gDebsGPEeQpPwTMLIn6LZ+RuqsJnh2XGUi4WfYIxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D1FE1F000DA;
	Sun, 27 Dec 2026 04:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344791;
	bh=jEDvLm2Fj7DHBEd5PYDauC0t/4lfkR6xBcstJMSCp8k=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BJBgU5VepMDA1wRoeQkdw1Bz/1SXJ8iTUqbvI2jlxv65dN8/ewWGKdnXsdrGVY4D/
	 RLwBBJOYQH2L307Hb2vkaNKTD+xuzS2ipJ4gfxXBAIHuoKTzD21vtQx7ko6Dg19PYt
	 gzT36DW1AH1cljOLGJK3ahcTq9FdxcavEDECRh+8rSMFLCKhZ6pjvWmzRiWYEa2L6L
	 8kh9wmMYRFKEKGYDwi1i1SunvG6w0u9QLqbaiAdqQQQMlXWGl54Hj/OQWLrWaVz2QA
	 bemwFZSRT+MGXEXusd8PWDJA816aMUJrtusxKyc+iOySD/4ylb2HHojE/chpEsx/0U
	 ko3BZUZ1JrsyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B18A857F31;
	Sun, 27 Dec 2026 04:13:10 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Subject: [PATCH ath-next 0/2] wifi: ath11k, ath12k: reconnect the stations
 of an AP after a restart
Date: Sat, 26 Dec 2026 22:13:09 -0600
Message-Id: <20261226-b4-ath-recovery-reconnect-ap-clients-v1-0-4873737b2b2b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFWQMGsC/yWNwQrCMBBEf6Xs2YV0lYD+inhI48SuSFqStFRK/
 9203uYxvJmVMpIi061ZKWHWrEOs0J4a8r2LL7A+K5MYsa2I5e7CrvSc4IcZ6XuEGOELu5H9RxF
 L5hCMOYtcLTyoTo0JQZfj5k67HrEUevybPHXv6u8vtG0/YTHog5IAAAA=
X-Change-ID: 20261226-b4-ath-recovery-reconnect-ap-clients-ff0032296ece
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
 Chaitanya Tata <chaitanya.mgit@gmail.com>, 
 Florian Maurer <fmaurer@disroot.org>, 
 Julius Bairaktaris <julius@bairaktaris.de>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798344790; l=1754;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=1Go3CnDjcpB08ALHvB8CrZetLWs5rSPlHHivSsfDxR8=;
 b=t1qZtA14U7xDlLZ8fDFgvJdjeCMgXMOa97j0dfT7bx9cQwa1/GTiCE0VKovoNBXkxBVnC6Zxo
 V93P5vSM6X9BMASylipPP2NKPaYNe66kM40Ud+70W1J+3yVyXe0HqeS
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
X-BeenThere: ath12k@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <ath12k.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/ath12k/>
List-Post: <mailto:ath12k@lists.infradead.org>
List-Help: <mailto:ath12k-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/ath12k>,
 <mailto:ath12k-request@lists.infradead.org?subject=subscribe>
Reply-To: christophergriffin05@gmail.com
Sender: "ath12k" <ath12k-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a firmware crash and recovery, the stations of an ath11k or ath12k
AP stay associated but get no data any more. The new firmware numbers
its data frames from 0 again, and the stations drop them as old.

This is the AP side of what commit eff7ba2cb5fb ("wifi: ath10k:
disconnect stations on every firmware restart") fixed for the station
side. Florian Maurer saw it on ath10k APs while testing that patch [1],
and Chaitanya Tata asked which way to fix it [2].

These two patches take a small way that needs nothing new in mac80211:
the driver reports the stations with ieee80211_report_low_ack(), as it
does for a kickout by the firmware, and hostapd disassociates them. The
limit is that hostapd does so only with disassoc_low_ack=1. OpenWrt sets
that, but it is not the default of hostapd. If a mac80211 function that
drops the stations of an AP in any case is preferred, as in option 1 of
[2], I can test that on the same access points.

Mesh peers have the same problem and are not handled here. ath10k APs
are not either.

[1] https://lore.kernel.org/r/20261210113649.3085487-1-fmaurer@disroot.org
[2] https://lore.kernel.org/r/20261211060655.2098288-1-chaitanya.mgit@gmail.com

---
Christopher Griffin (2):
      wifi: ath11k: reconnect the stations of an AP after a restart
      wifi: ath12k: reconnect the stations of an AP after a restart

 drivers/net/wireless/ath/ath11k/mac.c | 18 ++++++++++++++++++
 drivers/net/wireless/ath/ath12k/mac.c | 17 +++++++++++++++++
 2 files changed, 35 insertions(+)
---
base-commit: 6c17058df51333bde765894cdb421862187d8c9d
change-id: 20261226-b4-ath-recovery-reconnect-ap-clients-ff0032296ece

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>



