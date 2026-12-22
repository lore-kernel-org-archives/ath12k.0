Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615B3606A680
	for <ath12k@archiver.kernel.org>; Tue, 22 Dec 2026 22:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2TfXgTL5;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PoqzWbMn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aHOtY3IsVIe6AiROdvq6lkrnBylZpZZvoZAGwdZFcXg=; b=2TfXgTL5YRZYyt
	wiZGM8mYpNWwckh+di1zfdhheBtI1qQIeuiF4xnGc2JKZJqz5WoZWzhGVih1Wd9+WdizxYTZJrsLg
	C+J3QR3bxYQac0kB2XSeqVhZebsliIRff8w9etqK7X8bzzsZ1OXwsLLH1e7cVbyQuOSLyv7VnGa+l
	4f33ap+2jLfizL1rGASFbhTgOjj0Um6l+CitvZmsMXxrzv+NUhdZ+CpAeOm/dWnnXUg5lEwyL+hnB
	JR8GChmpVPyo/0h7VwBUN+yg+jDBffL4tF/eA+QiQKXikVZDqNgj5F4AvWBeVYRqmqs9GzP34RAyS
	jzxw3qgnFNwMorBvpFsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg894-0000000Bgpd-00pA;
	Tue, 22 Dec 2026 22:15:46 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg890-0000000Bgkw-2lKS
	for ath12k@lists.infradead.org;
	Tue, 22 Dec 2026 22:15:44 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c59a3761303so207268466b.3
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 14:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977741; x=1798582541; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHOtY3IsVIe6AiROdvq6lkrnBylZpZZvoZAGwdZFcXg=;
        b=PoqzWbMn8mlWTaZMkDJDC6u0AQQ+pkCZMUsiQvqU3bufL18xl9xxcmzQI4fKtzhm8i
         IN7DwMLPt3U3rnfvt0tQtz4st+aAToMMU/yIkC3RWP7dg8SD4zObKq2YYsRjsUZhF2tx
         Txg6QOYOfqfMW+e1DFTKzpstRZcwl3B+YfpeZQ//hJ/E87lqVIw1PyOt98TpmRCAjizN
         Lj5QfiDVivpnDX/9B6js1REkCy28DANSutNpp/ddsywZco8SKWuVbBgX6vXg4vYPYeFK
         KITGZGEqcJ4m6UbNV+WVwdjrvjRGtqrsKhClHYoAfXOoN6EYX0SwC026r8isAeVzLv4I
         /uyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977741; x=1798582541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHOtY3IsVIe6AiROdvq6lkrnBylZpZZvoZAGwdZFcXg=;
        b=riCrD+ADsOxDetsWNRzo6chcuO4sxahPhBJdLZw3Xw0RFxsU6t02ylf6a9qGO2707t
         e27TYSW4+e6tGMFWr8m/Qj/OHvUoUimG/HPV0Fzn8ZZ0gqaD13f5/aq+HWU2QWaQ+m6P
         VeDpidXnnX5m9ZGnGTufzwmVcliKBr97jj4ukK2Ipew0gPAn70YPp6xMTeYmOBoKcjIq
         fdj5/LOA6kL/pZ/SrgQ4DeSVyOClyMwUy1ZEiK2ZlT0gbYIHUyeseHqLzrW63+3tBYag
         VH9xmkRj1Sk1d+rHIMRPGf282fbJB+v7fQgA6s3J2Rfwd9j3fpHaCQNyRf9elho8GydK
         ej5w==
X-Forwarded-Encrypted: i=1; AL+hErG53o5oWp7NCDfe7QrglzxGUqpIXRiuOUwsvQ0d8BN/qc+/0+CqvUY+6DOrBhKtDeebgPZ783I=@lists.infradead.org
X-Gm-Message-State: AB4q+uFVBdDFjNLk2u6vU1kdAwTD7lJNz25dooQX+YCaWvX7R3ZiSmF4
	GQuoA/kWQlJnTLdvlDWEfG9SXColX7DHhgYCGSjKH9fL5AEtFuH/i4mZMY8x3oG01w==
X-Gm-Gg: AZFdTZdMfp005MsYS9ZajMN65VFAZwY/I/4FMJ9YTdS91ac1stKY469FBX7EiQkpUUI
	+5zRVZ1nVcaUyu/d53cQEbfjB0MqsiUhtdL7W/yf7gCQ6EKrl02aEjZZlgVvWx0kZsnNcU/EsHX
	rUmJTE9vQEhPismLeS9mQ8BY0rPJfPJbbPnuTmR3ptoIHCX/z6bgIZ0CNRiAD8M/BDFyOZunMnu
	4GMSU/bZveUPRuBncHR/Wx2jdutdBcuCnVSTbH9ta2yP67tXLMGs4z1hYXiTMcL6/8r/CpYCYk/
	MjIqSZ5SrEit313ZXuYrz8DNsNDFUGg73DFpPxrKU07XRXwD7/0Y/pdwPwJ6/vIyxfDDLCCgtio
	fqPgKj8XO9yCOZS7Q7hX4nqzAEnBO2A1zVUPRoEf10DbRyzPjgS+h0zWzdDazhSVIjh0ZEjXr7E
	mpA8hYng4g+Xqn3k2mlBpblfNs+JzMS/TagmLuVYrr7Aq9SPGyydy7azKYXFp3bD7c6iqhuz6Jp
	zRR1N/d4EAo9V9eQUC8eoBvGZvu5Vce41gyUE0UoVFFH6iXY1VJ2VsRXWAU9/+q8UX77w7r+PeQ
	ilRecq9aoMzKpu1F6QCX0r7XB99QELmLLrFQgc6ugwb0Wc7OKhsiF9iXFivj5T91mXiwoK8o6Sl
	UH+TPkSy8JmF+vtFJFGqVdecL8Lj8Ww62oF8MNQTjRmMTp2CKGSX1Xy4FchecNYVvd0vwBPC1DR
	bgTiCdnfcpBzCCjiqPWBA497ituakvL1jro4wPuhakWGAKrEEm/LkWgKbpIXL/dp9fqrDUHfqqH
	QYdnPRWEDagUrdZuQWkWCrdiFG9n+DM2qT+SZo/rFGWaqpMcXsCCN1rp7eN2whwj8ipv7w88YLa
	wxBFMUpjvME2eI4j+3y9xtV3hVwfjFk=
X-Received: by 2002:a17:907:3e99:b0:c3f:c878:7c1d with SMTP id a640c23a62f3a-c59ea7d3b51mr270071366b.9.1797977740717;
        Tue, 22 Dec 2026 14:15:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:40 -0800 (PST)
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
Subject: [PATCH wireless-next v5 2/6] wifi: mac80211: use the ampdu argument of ieee80211_calc_expected_tx_airtime()
Date: Tue, 22 Dec 2026 23:15:31 +0100
Message-ID: <20261222221535.3685834-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_141542_713731_769C012C 
X-CRM114-Status: UNSURE (   9.63  )
X-CRM114-Notice: Please train this message.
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since ieee80211_rate_expected_tx_airtime() was split out,
ieee80211_calc_expected_tx_airtime() passes true to it and ignores its
own ampdu argument. ieee80211_tx_dequeue() passes false for a frame on
the VO queue, which is then charged to AQL as part of an A-MPDU: its PHY
overhead is divided by 2 to 64 instead of charged in full.

Pass ampdu on.

Fixes: 094dc1619cb0 ("wifi: mac80211: factor out part of ieee80211_calc_expected_tx_airtime")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v5:
- No change.

v4:
- No change.

v3:
- No change.

v2:
- New.

 net/mac80211/airtime.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/airtime.c b/net/mac80211/airtime.c
index 55bc451d4a9de..d3b911fb711af 100644
--- a/net/mac80211/airtime.c
+++ b/net/mac80211/airtime.c
@@ -843,7 +843,7 @@ u32 ieee80211_calc_expected_tx_airtime(struct ieee80211_hw *hw,
 		u32 duration;
 
 		duration = ieee80211_rate_expected_tx_airtime(hw, tx_rate, ri,
-							      band, true, len);
+							      band, ampdu, len);
 		duration /= 1024;
 
 		return max_t(u32, duration, 4);
-- 
2.53.0


