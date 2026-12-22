Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7076E60A2636
	for <ath12k@archiver.kernel.org>; Tue, 22 Dec 2026 22:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iL8F1FM/;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=nSog5mz2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+SybcR3NOESNyAFAzIjr5W3Zwp3VlI6GiNw6UYhVYvs=; b=iL8F1FM/zO3Ywh
	N9ynHwRWdXrU/Hre5oX0EPYSK85IjF0lrEcr4WY20+FiX5DwpLS8QRKO3BsGbU7SOcbJl19ShP3V3
	7IiM+SRl6L3lz5jIBYh9oXBOwbAEuif05pjr659mf+87llWV0Tc0hiIMV7ZPgX0G6Sz7Rz3w2omas
	ljbpTqseKwqAeemO/tr3xNy7aqqr+kZNwEVkVcqzykCJpkiAm0d+zIY0/b09SgHIhEUet3aiRW4ii
	sbl5VZykGADSBMDFDkVmLNVU/F7KqlVayWP7aQfuwucIs7vDyV0IY5lbuNLkD5RxhJBHuA3kOxi0t
	SDLLf22VrQr0jn7INqKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg895-0000000Bgtg-4BEz;
	Tue, 22 Dec 2026 22:15:48 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg892-0000000BgmI-2qZa
	for ath12k@lists.infradead.org;
	Tue, 22 Dec 2026 22:15:46 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c5690bc00e9so216018466b.3
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 14:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977743; x=1798582543; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+SybcR3NOESNyAFAzIjr5W3Zwp3VlI6GiNw6UYhVYvs=;
        b=nSog5mz2dtxHHNqlkzZo9SzLETots/JN4jKsU/oIvi/tvSjS4J1ZoGJKJgWewaDUP4
         GuV36FHJal88rU3V4mkyNUU0c2lXU7ZnSn4NaWDJdvM+8StXpUFvlD+oEt4aqfLOE7wE
         kUqMoTpq9w6gzU0lQ4Zj84QhlmmZs315tS+kMMjLcpS5BZPvEcROTwX/UhSS7zwrTGv+
         B/SzbuyPP51ItT0+xuEdICPdqMvq54FR01HBdVsNXhl+/EaRlnfRZjpv+ODfTO1JuELs
         OqUanbrb8+B9er6Ptwb+lO4mo4G1Wh7awyvCT81xJf2scLpzWprAleDTHzJfSNmV+0f/
         Y0qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977743; x=1798582543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+SybcR3NOESNyAFAzIjr5W3Zwp3VlI6GiNw6UYhVYvs=;
        b=z1jG2jdILHMDL1kx/7zKcTa/s61AF//brDACfQoRNdzKq+dIymv6Gr3XmVbzsY1+ue
         zzJsLhwV7hlvGBcErYH56MirVjhbEFi/JvHKSVO7JGFHAo4ch5Eo4MEarg9oEEV0c8nQ
         bXzbPxIEzvmM+jAaFVtKcRAAZZAQSxbOD1uzecr6TUxkhEOcgdtZ04Hiil+oyThkSIsT
         ZZHzSB7ABAtoRtcNZzUoUpm80U2C4LzJ/L5fMxasXhyZk+Eu1abKuy1san59TOscaW1n
         vFZtYuiS480PkTJUphmyaRMQi+tRfIQbHH7c6dqEawA+2BYqriMbR1Ee9HgHSav6+Zxf
         LYqw==
X-Forwarded-Encrypted: i=1; AL+hErGnffWnG50BhU5iAnrP+tRUmczHY2OyyXG9CdGbGi3Y8mP3jjpapNhMINGp03ixxd3Lw2n7aYU=@lists.infradead.org
X-Gm-Message-State: AB4q+uHxkzqvpfn1nSEvopmkOmLdW740ZIYabyVQ+KkPe+Ns5h6awJy0
	wKpMZi81iKH99HLS84MSZPgH59uku9oyyPW7Qw1gwH/md0FxQ84eYeeHI3vvEcGH6g==
X-Gm-Gg: AZFdTZeUI6UDzQ0ZLy4znL+LfONVHWPzP017haeQhLXPp17SmNlJ2Sm5uv6FsjdI5TT
	RWwKa9tWwJS3IQrYT8ybGaP9XU1/lct53BaMbBsBXfXsWIVR8M7+c8gNKPPP/5PlJJGLkb3ih0L
	A/r56ZSRw4PbglXhawzKqt0o96mtdVSAAyi73GX4wFSySWsEDV0efHxuo2huVhP95nKjzIWHBro
	iDZU5OnU6+y4DPgcN85VK8WHV3E73nq4sUnpVSRY8bw8GtcGRPESHJIjdTEIYuphOKxKaUHHbGt
	448KG/PXn0Dxmm9TMUznfBCmgazkrzqZf+R8Ot8yzNWn4qFDF3hXwxRExvqtdj1LomzAzLMLpOf
	46mHBDzYNwkC6NVYTrSk9M3+2afeUIRG4aAmmgzCO02zLrdbBjj4GPqBA7T/iV7kz9aZ8ecup4m
	EpMt3tIcsP5J4Iv8lbnQMNaIm9hkKyf2USDR0XnA+/h5AlWhgfemZpyDPdAbPK5/apud7OiLSjl
	2RABXgHaKbd9a7PTx9imY+st2tjzfWf6ywSIfZkif2/tkH/t1UVsEK/nRFcZHwtBH9O0/REc/vl
	Ni4pkbZx6DWB3TgAvA7vQsL+6MyU9B4UNKIw36YGVNpMuBRrftDNPuvn+L40KXHZQzepWOwuM9N
	gn2I5omeInTbpSM1a85K8arJOl8mNxH4wIK76nymTCEFsQDsAmpG4em4uiq78E5dpzGZoNbXaHC
	EXpcc/OLVqK0zsUF8K1pjF8izfN6AhCzE+Cev33HZQw7KWL1SDJ5PlBcBkv0tktYnEjAhanJ8R8
	x42jutMFMnRYxnGt1IIJSX2uvILgKr/YSLzgaDsLVb450jluCsamiyK9I34enHaSi2N6bMTcldF
	/GukjbJ2Jhfd1ceJOPPux9mr3HRMY8M=
X-Received: by 2002:a17:907:2d23:b0:c55:5357:607d with SMTP id a640c23a62f3a-c59ea7c03f8mr227944266b.15.1797977742660;
        Tue, 22 Dec 2026 14:15:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v5 4/6] wifi: mac80211: take the TID of an 802.3 frame from the driver
Date: Tue, 22 Dec 2026 23:15:33 +0100
Message-ID: <20261222221535.3685834-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_141544_747077_DB863B87 
X-CRM114-Status: GOOD (  14.93  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__ieee80211_rx_handle_8023() clears struct ieee80211_rx_data and never
sets seqno_idx, so ieee80211_rx_8023() counts every frame received with
RX_FLAG_8023 in rx_stats.msdu[0], whatever its TID. The native path
takes the TID from the QoS header, which an 802.3 frame no longer has.

ieee80211_parse_qos() also puts the TID into skb->priority (0 for a TID
above 7), and mt76_rx_convert() already sets skb->priority from the QoS
control of every frame it passes up, 802.3 ones included. Take
seqno_idx from skb->priority on the 802.3 path and document that for
RX_FLAG_8023. A value above 7 counts on TID 0. ath11k and ath12k, the
other drivers that set RX_FLAG_8023, leave skb->priority at the 0 of a
new skb until the next two patches, which counts their frames on TID 0
as before.

skb->priority does not tell a non-QoS frame from one of TID 0, so on
this path a non-QoS Data frame counts on TID 0, where the native path
counts it in msdu[IEEE80211_NUM_TIDS].

Fixes: 80a915ec4427 ("mac80211: add rx decapsulation offload support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- Was patch 6. Shorter comment.

v4:
- Take the TID from skb->priority instead of a new field in struct
  ieee80211_rx_status: ieee80211_parse_qos() fills skb->priority on the
  native path, and mt76 already sets it for 802.3 frames. A non-QoS
  Data frame now counts on TID 0.

v3:
- No change.

v2:
- No change.

 include/net/mac80211.h | 4 +++-
 net/mac80211/rx.c      | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50e..8b0aca262e189 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -1645,7 +1645,9 @@ ieee80211_tx_info_clear_status(struct ieee80211_tx_info *info)
  *	in &struct ieee80211_rx_status.  Note that if this value isn't
  *	known the frame shouldn't be reported.
  * @RX_FLAG_8023: the frame has an 802.3 header (decap offload performed by
- *	hardware or driver)
+ *	hardware or driver). The driver sets skb->priority to the TID of a QoS
+ *	Data frame (0 to 7) and to 0 otherwise; mac80211 counts the frame on
+ *	that TID in the station statistics, and on TID 0 for any other value.
  * @RX_FLAG_RADIOTAP_VHT: VHT radiotap data is present
  */
 enum mac80211_rx_flags {
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index fb65a87b63cdb..6cb8ce6c04dd7 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5314,6 +5314,8 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 	rx.skb = skb;
 	rx.local = local;
 	rx.list = list;
+	/* selects the per-TID MSDU counter of the station */
+	rx.seqno_idx = skb->priority < IEEE80211_NUM_UPS ? skb->priority : 0;
 
 	I802_DEBUG_INC(local->dot11ReceivedFragmentCount);
 
-- 
2.53.0


