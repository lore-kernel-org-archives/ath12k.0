Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D9D1606A33B
	for <ath12k@archiver.kernel.org>; Wed, 16 Dec 2026 13:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yb2v8LwW;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=n2hCZsIR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/dNT4L/j3mDkLs2GQQ+ViWRQSUhWvAhykCD75kZqK+o=; b=yb2v8LwWhoDkLi
	IS+wzM/+UYC+Of1DpMD7NpNW5RQsW5johcgLkpRTYZ+8sUwhQ5Frek7a/lyK/QOtiENr7c45tm1t4
	rkoC4eotRkH0vsalO6QkxW9K/1/J12wprmDulhltBvdtPKgEZmcQKlEFBKiLxQ8gRv+rmkbS+FdOt
	gFlk7hS+SPES+WPOnqVfrkKztR3wrivT4nAaVaDw/byafNPrIKiL20hOXipNiTivDCKgmt3tkqSjE
	JdaUZ+4eD3IVj6D3RfV6mTz6qvKq12JYIztwJOJHgqOpgc39jasPaAp7ct0BT/IvyLUpA0pwq8fZf
	G3SB+83bAY3j/cVXy0Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWQ-0000000Dwmq-41oo;
	Wed, 16 Dec 2026 13:58:22 +0000
Received: from mail-106121.protonmail.ch ([79.135.106.121])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWO-0000000Dwlk-3jOX
	for ath12k@lists.infradead.org;
	Wed, 16 Dec 2026 13:58:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797429496; x=1797688696;
	bh=/dNT4L/j3mDkLs2GQQ+ViWRQSUhWvAhykCD75kZqK+o=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=n2hCZsIRoc2VyvjvlMdAUvvpXRxqMCFAinaLSw08qj/A/j/szm1dGkd2vc1h4LgGj
	 44nPM5kNT9M3VbIC6MgkNf/9LRizVbSEavo5EHXOM633tNoUsCz/8B4nIAE60Je6Lw
	 7ISNWhZEUnPVryyWEi1k0t/W0pZwRv0txIw04Dog/2HSuwhkPsMfSiTX3fuRIk4BMV
	 yOeEqPondJwzg5c7t4782D3TApD2/guRwkRQgo+x6s1VEBQIxUyri+TUKr2m4AOZ7C
	 KFvn4vgaD2Qay7DxxeO8giWzrpJVhcFRixUW0RMqurN23tvpxzE4Bfp9WnQdQ2gnEo
	 82s10auaqayog==
Date: Wed, 16 Dec 2026 13:58:11 +0000
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
From: Birk Skyum <birk.skyum@pm.me>
Cc: ath12k@lists.infradead.org
Subject: Re: [BUG] wifi: ath12k: WCN7850 uplink stalls with MLO despite EHT-MCS15 masking
Message-ID: <179742949032.94846.4231846572289430187@pm.me>
In-Reply-To: <dc8155f2-2c34-4749-9771-3c1f3f8284d3@oss.qualcomm.com>
References: <179710919348.14285.14055689815248648869@pm.me> <dc8155f2-2c34-4749-9771-3c1f3f8284d3@oss.qualcomm.com>
Feedback-ID: 21326998:user:proton
X-Pm-Message-ID: a944bf3822c69fcc131f0b6b193b3fffa6524456
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055821_088787_E6382C5F 
X-CRM114-Status: GOOD (  10.84  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Baochen,

On Mon, Dec 14, 2026 at 11:22:16AM +0800, Baochen Qiang wrote:
> so please try to reproduce it with vanilla kernel, either ath.git tree
[...]
> or Linux's tree.

I haven't been able to test a fully vanilla kernel yet. The HP
OmniBook Ultra 14-kg0xxx uses a downstream Glymur device tree
that was missing from my mainline checkout at 03b7d7c064.

I did run unmodified Linux 7.3.8 cfg80211, mac80211, ath12k and
ath12k_wifi7 modules on the 7.3.8-8-omarchy kernel. All six dual-link
and four single-link replays completed without a stall or any aged
releases. The 5 GHz channel was 160 MHz in those tests. I've seen
stalls at both 80 and 160 MHz with downstream changes.

> Can you file a Bugzilla ticket so this can be tracked?

The reporting guide asks for an upstream kernel. Would a reproduction
with an upstream kernel and the HP device tree supplied separately
be suitable for Bugzilla?

In the meantime I found a repeated pattern in ath12k_wmi_diag on
WCN7850 hw2.0, firmware 0x1103006c. In records starting 00 00 00 07,
bytes +8..+11 are 0c 45 33 53 followed by three little-endian u32s
[X, 0, 1]. A nearby record has 10 45 32 53 and [1, X, 0, 1].

The middle word of the first record tracked first use of TIDs 2, 5
and 1 on a single UDP socket. The last word was 4 in those tests.
[X, 0, 1] appeared in all 11 captures with a ring 2 stall and none
of 39 others, including two preflights, across several builds.

In the original trace [4, 0, 1] arrived at 19918.682313 s, just after
the first sample showing 231 aged releases at 19918.615. In five
outages that required a Wi-Fi toggle, the pattern appeared repeatedly
while the queue was still stalled. Firmware logs can be batched.

For example, ring 2 completions stayed flat from 311466.637 to
311471.270 s. The records arrived at 311467.928739 and 311470.160468
with [0, 0, 1]. The LAN peer received 21/21 marked probes and 0/21
ordinary ones. The next sample showed 169 aged releases.

Could you check what the final value 1 means and whether it reflects
a change in scheduling or Block ACK state for TID 0? I can provide
the synchronized traces privately.

Best regards,
Birk Skyum


