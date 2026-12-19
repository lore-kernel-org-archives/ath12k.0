Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2704E606A68B
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 00:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x8xGXrBu;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jLZwWOga
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ymlOUftuehsyfyMbyhRRmIIohNVY6hgToJ9cv1iyAVE=; b=x8xGXrBuwsr87m
	sgcaabPEOksgB+rlLn+O+T33QoovrrTD62+fjY1CC4PFwoqleUY/5YwbrTXNuzMTPuse6BNYSz6kt
	Ghjv5c3wwX9va5D8IxfKTKu08wZ1aqFg3vLX9Cpyc/n9/mDHsAdQgzO5xe6TZj6ynhUc+8d6GIAng
	gNERwyOd73V5KtkzDlJgDfVvgNulWhcx7WEEkMM7t0VdKZP5c8Rqy0ZH3kIw3CdKV4+qr5xkcYqSS
	QivvEomVDUHskkZnNPlLZYspK2f+qnvlLRQqnom26KI8j3EG8BpPOifkzMSsGeZX4ShvVeNQANrYl
	Q7Z3fwCMs8BBz8fP345A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAa-00000003oSN-3IhP;
	Sat, 19 Dec 2026 00:19:28 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAX-00000003oI4-01jb
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 00:19:26 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c56c8410f28so207529266b.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 16:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639563; x=1798244363; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ymlOUftuehsyfyMbyhRRmIIohNVY6hgToJ9cv1iyAVE=;
        b=jLZwWOgausN4pQ5M7568mCVYA/xSGK8CwOnYl39RfielVs5qLlLHk/22gzgRBeZuQv
         Ey7+UuQO8t4RiwhdN3MXZfsfrG/sH6wBejuc54FCgvGpiEXYk1Hhw+RC39kyRGrICSxo
         mJX1s7j+gjyF/CBrqos/98HtjUSUBWEg0YuXImtzLClJEMcgE6JiplA9F10+w2ZtcNIO
         hVXbzDQdPKXDVNuJFB3dt1XaGoyuCvFTxZgZp12hm043pYLaP7O+k5QTC90qPcGEp13Q
         DG+I0Zpqzg1V0Js5rQpz5oxb+tOn3Ub0S+1otzDC/PoMz8mYnthh2wOJBA6aigkeb2lx
         iv+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639563; x=1798244363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ymlOUftuehsyfyMbyhRRmIIohNVY6hgToJ9cv1iyAVE=;
        b=nvVDKVjdNt+zdOgSk1CqHePHejv4SL5l0chmdZsB5SAUKwy+eTzSTIkGCNpTyz5Pot
         nR9IqoxyMcnDRWr33a5a5NLlWzDuC0nasOaaFMAszxGvpj/2MXE4XfynnQDWdENcWmhT
         aAf6PK7oFz2h506x4mEdmWk4s0tI/6xNWv+0ObXR7eTiK5phqvhZySiNtweQZFCy3o2N
         LuQfK6yw6A/sQ3tLB/Yfc/eVZ+sl2ALx4pBhofdR7Emh4jI+UYvTN0KYdSzXr8CSxf/R
         MGHe9j6+hV3D+2+SESP+88ts/Zuu9qzt7ZIjAlzAVQgFqFfQKIOKaAH/qY7WAaOEk/zi
         mgHg==
X-Forwarded-Encrypted: i=1; AL+hErGvnuoNs3ysE+cShEFfW5ohqv84EkDk4P4i4jEccWRLlkC5zPfLZNaF9N87DVG0tCAWhXZ9kbg=@lists.infradead.org
X-Gm-Message-State: AB4q+uHcu4ncr69Eh0fx0CEvuibRAqaS5GFeczWbnynvi3Qj8V/AwhZS
	8PJKafBVHDNvMMZMnSvElFS9yWFi2xLnjHnFkNzw/PyqUudQGUnKoIw3M0DX1TIjZw==
X-Gm-Gg: AZFdTZdPh9KZ7yg5UU9aaJcWDEojcCNREPQQpt0d8Uug+J39ujvHJ9lAN6aEgE4TIh4
	tE0e7SRxkGZh0k9qFF4ZnWW3xARynHi66zZrUNKDR2F+6z6pzdLXuCPlSqgR+2CZ/K04rZ0xYZW
	AtUR2tDtSWAruDgbkcFoQiNQkpce4W86061i5R8nbypwsQda38tu5ImSU5QeDbcu3kuQBx2JalT
	YE2U3qAkNUxx7ScCspVxyahXRecke48Z0vvHD7Pp4bTvlzH3+sRn0PrELmeMvAP1uyBsvVLgmPT
	6JCBWXRop0GS78ws2MyuX6edu3U1ZS6fqMSWz8v+/D9xT83TjNQyjzQiA1tCmElARAnzAtniKXM
	0RmAzSoobLOk/ssukm2yHvaHBhSz8ZTol03w0f5SepWDFLPkAatAjpdPWnFsw2/QrfmO5Z1ZIve
	E5LHG7cxg8/AlF/3ZiVvlu2Z6xgcyNHeYXUW+4T5urKQfT/j5/hXGe9fgFLSEgSNJz9fZwxC/qU
	cA/GhBCdU1ptV9Gy4tzXZ8lSnz+HC5eszqWej6Yf0EYnrqNxQyQTdd9q7vYyDWvrR9Cu2YQbwIe
	nj09UQiSEsjFUkwDC+Hxn50sxPP+7yLeTD1k65YEr+GNNz39tcBM4NhlCX8BrQJYi3QRv4M0K/o
	jbTNb7AmZt14G1y7qCpq83rWJnBe10W0ym4d95rv6DhhQZENjvBRVobjdThdkpnAe7k73Q90m16
	nwAOQ25RdKoImxGqTcn+EnU2NDZ5e48Bb4RDdgVscmdoqcXdXSCipGDtVoXmykkrTmbh4ZC4enZ
	6cFrqKOwt3CsXfeMBR5g3D/OvX9xbEGA/SociU3dKwehuytzmrqjIPlRedDmoTKxp2GRWLa5ADP
	TntHypZ54o5j5VWNflsvdn7xoaiBncVpcA==
X-Received: by 2002:a17:907:3e0b:b0:c56:79cf:1b11 with SMTP id a640c23a62f3a-c59913be7abmr105446566b.9.1797639562746;
        Fri, 18 Dec 2026 16:19:22 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:21 -0800 (PST)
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
Subject: [PATCH wireless-next v4 6/8] wifi: mac80211: take the TID of an 802.3 frame from the driver
Date: Sat, 19 Dec 2026 01:19:09 +0100
Message-ID: <20261219001911.4120896-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_161925_417070_E7F5D9E7 
X-CRM114-Status: GOOD (  15.02  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
seqno_idx from skb->priority on the 802.3 path, so a driver passes the
TID in the field the native path fills, and document that for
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
 net/mac80211/rx.c      | 5 +++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index b4af72708ef0a..5d50c396bb7ed 100644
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
index fb65a87b63cdb..f639b4b7159ee 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5314,6 +5314,11 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 	rx.skb = skb;
 	rx.local = local;
 	rx.list = list;
+	/*
+	 * The driver puts the TID into skb->priority, as ieee80211_parse_qos()
+	 * does on the native path; the MSDU count of the station is per TID.
+	 */
+	rx.seqno_idx = skb->priority < IEEE80211_NUM_UPS ? skb->priority : 0;
 
 	I802_DEBUG_INC(local->dot11ReceivedFragmentCount);
 
-- 
2.53.0


