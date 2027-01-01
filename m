Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EEF606A683
	for <ath12k@archiver.kernel.org>; Fri,  1 Jan 2027 20:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L7sW/KxI;
	dkim=pass (2048-bit key) header.d=zomp.com header.i=@zomp.com header.a=rsa-sha256 header.s=google header.b=XFmiqwxE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mYmTWsuY2d7ZZFBtGnL3hTrQUe2Yh8usbjV+u0mog44=; b=L7sW/KxI0yK7sE
	Y5FqdhPqnkvG2KtbAD5W+ujodwZZen2mlKB2QTTn5ncklSdm82hLI8xMQkgXPqep+Lwo31bf/rEkv
	NTiEhQVA5EET6PE/i/MIhzbrNDjpr0LgAQGHpPYbRxpKp0WrOkCflReCDDQZR7kSMLao19UpAoyzy
	0gydnBpDX6CnG+l46Dw6MdQFEXGBPwHhRLHf9MY6TgbCHmxiikKVI0hFu8eZREgYcvkf/j/5cuJ1f
	vF9+InhEMrwMIkyyTXe87rhQU8X+/QF+krSiZL8DTLxxk4LUhZliPcBtYTywUlc86jTevY+wOBj3I
	44Wjm/CF58eKVGeU+MCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjjPr-00000001s95-0SOX;
	Fri, 01 Jan 2027 20:39:59 +0000
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjjPn-00000001s8k-4AyW
	for ath12k@lists.infradead.org;
	Fri, 01 Jan 2027 20:39:57 +0000
Received: by mail-qk1-x732.google.com with SMTP id af79cd13be357-95302c86c24so1136645285a.0
        for <ath12k@lists.infradead.org>; Fri, 01 Jan 2027 12:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=zomp.com; s=google; t=1798835994; x=1799440794; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mYmTWsuY2d7ZZFBtGnL3hTrQUe2Yh8usbjV+u0mog44=;
        b=XFmiqwxE9k16yqQTWWllH0mPjtSBCDgDZo0D+YP0EKpnFqwVqvUHDzIb+eU9Cu79VD
         6bhup6kNOe2SmuZQm/GJ4IPUKQ1CYi/MWyHRbcq6ZOUGCZtFA5Fb6USOftANhtn10WUX
         CYkgrsJEbYf6dy6mRb8w1aaLSFGNd4Ffk5/8JptgQdMTswu48ympbgvp6MA7FWK6Vr96
         72Gni3pXBrMqpLtLYO52yVW55rGIzkhfbrFwQrN4mfQ1MbB0c4irTjxesNNwOA23JBml
         fUhs+g5WOeBVmbJS0mR6xR7f+pozIMMvLYp2T5mAI8iqzC4e4Z9R9o3AX6oI2+5chz/l
         a/oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798835994; x=1799440794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mYmTWsuY2d7ZZFBtGnL3hTrQUe2Yh8usbjV+u0mog44=;
        b=fYNNW24kx7tl7aevZlEqRQF4nR8gGNu2nqEcA/0BhjhpTdvF6Y5LKTTDF458lUdi01
         qnOdAvzZLHV5Mt7e+oLO4TPtQO87vCC+4xv1hB+8zp3lfVJ7Z+MpdM/Tpg+yBvfRn/wZ
         8T0yptzGWDiMsAIaRmuVKoXnU8agq+jwHipwknNDrzkve0USpRZnNxUYjZYWpUJBvC2i
         Sgj3ekBYb4EeDy7Jyy+fiA8kMTkWhW1L2kq8wZuOEN9VNdQW9dkU4mea3qYyBwLV7A6q
         BEkUvqhH4HtksHtbjqpnY882tCH+/x4bqWCZNSwCICCWp1yd2yY8ecgCigB12UsgHrXw
         1/7w==
X-Forwarded-Encrypted: i=1; AL+hErF0lBB/RuqPWCg74z9eCyM1RYEGCrrrkTQ962TL6/tcDlVWU37BticRmgUKe2HXx9mphjZFP68=@lists.infradead.org
X-Gm-Message-State: AB4q+uEUSKCBQgCUSoImYnTYPyRhEfpIuzcU+PMb6AFfk3QCHEWkHG8o
	c0jyya1t5bT2nb/l+khe2vtx0DDUcaJVttNavWzHx3//uZ1EO9wqHk6eXB/vlBg9lOI=
X-Gm-Gg: AZFdTZdxTeMszygXSYU9q6ZRoLvUK/8TLR+EpR56vskfg0A7cYqS7XlZIA/V4LSKNOc
	NfS3YYTOWD40c9pVJyJpmJ62EDN/MiielIMO2DpaiU5l6MjV56GL215XeEMLr6q4tRvEEzvzYpj
	xPYkhec2S+aZ+fkyXrT5teq5Z6w4wbOfK7x4lNXAWP6+YAgAKzeP64vk6uIDuVAeKzw3VABBvph
	SmsqI+5jBiKIn43WTFKAtVBqcWO7Gm03VxL6jbMHFjZiYu1MDkKSsk/1MgjpRmq3QuSUv+z850D
	nJ1PkaffyKhm+aVgKk4jhbayR+QJ0IOe0eats3pyGb2lZTqj5URlgCiWEgbWTZ6kVbWJOvaHJ3P
	gAnNOlQRjHenx0NBVYWo9mhfY1xPlUAXot9Qdzw6CaYnjEV2QgLisSOsRmJOTRMyhK50xirgKpQ
	EdUvWEkevCIl1sPs+LKcaWkREGJSFSfzZpCr5TuxguwNohWkGo4JvDgGONOHOhC5qrFrTiJrDjI
	MOx8XhHTdt0MrkpBNeRWdpj7HNZA1Yf/7PqK2adDH+pdqjBaHuldpdrc/fAXyq5i9pg/jnkres2
	nyoriw1G/UVV/D5Ss66fDUENDOqfd4/c/qFcFFBirMNhrHqQr5UxFpkaiEo2CSOV0CBjSSD75ly
	Tk+9ONm1cOc+3aLSveVKwMKDz205mo9Dp/UixrOYtxZToS8bcSrEhQK55LzQ6H4O7GtPK9tx8BK
	gsWc0czqapCRAO
X-Received: by 2002:a05:620a:4456:b0:96a:37fa:75e1 with SMTP id af79cd13be357-96a37fa7998mr1922447185a.27.1798835994219;
        Fri, 01 Jan 2027 12:39:54 -0800 (PST)
Received: from zompbox.tail109f3e.ts.net (bras-base-toroon0648w-grc-95-70-49-188-60.dsl.bell.ca. [70.49.188.60])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42a410sm3094622485a.16.2027.01.01.12.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:39:53 -0800 (PST)
From: Victor Irzak <victor.irzak@zomp.com>
To: Sebastian Salmhofer <sebastian.salmhofer@salmtek.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	jjohnson@kernel.org
Cc: Christopher Griffin <christophergriffin05@gmail.com>,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: ath12k: flush REO queue extension descriptors before freeing the qdesc
Date: Fri,  1 Jan 2027 15:39:31 -0500
Message-ID: <20270101203931.191360-1-victor.irzak@zomp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <376dbf6f-ecda-49ca-a7c0-af2a4077e945@salmtek.com>
References: <376dbf6f-ecda-49ca-a7c0-af2a4077e945@salmtek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_123956_062016_92226699 
X-CRM114-Status: UNSURE (   7.61  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Independent reproduction on a host without an IOMMU, where the late
writes land in freed memory, and a data point on the open question
about FLUSH_QUEUE_1K_DESC.

QCN9274 hw2.0 PCI WLAN.WBE.1.4-01734-QCAHKSWPL_SILICONZ-1 on an
IPQ9574 board (TP-Link Archer GE800), OpenWrt, backports 7.2. After a
few days of normal use we got a kmalloc-2k oops. With
slub_debug=FZPU,kmalloc-2k it was caught as "Poison overwritten" at
0x100-0x1ff of a freed object: "94 ef be bd 00 ..." at 0x100 and
"94 ef be cd 00 ..." at 0x180, the headers qdesc_setup writes for
ext_desc[1] and ext_desc[2].

To measure it, I kept each retired qdesc DMA-mapped for 30 s, filled
with a poison pattern, and logged any 128-byte line that changed.
Load: one station deauthenticated every 20 s, with large ICMP echo
replies in between to generate uplink aggregates.

- stock (single flush with FLUSH_QUEUE_1K_DESC): 2 of ~1500 retired
  qdescs written to, 2.5 s to 12.6 s after the FLUSH_CACHE status.
  One got 0x100 and 0x180, then 0x200 in a later burst; the other got
  0x200-0x300 and 0x400-0x580. Never 0x000 or 0x080.
- this patch as posted (per-line flushes, flag kept on the base
  flush): 0 of ~2000, 135 deauth cycles, no FLUSH_CACHE send failures.
- per-line flushes with the flag dropped from the base flush (the
  pre-b706fb4e580b sequence): 0 of ~2300.

So on WBE.1.4 no late writes were seen with either variant; the flag
made no visible difference.

Christopher's patch [1] looks like the same problem and holds the
buffer for 5 s instead. The latest write here came 12.6 s after the
flush status, so that hold would not have covered it. The per-line
flush may also answer the question there about a sequence that covers
the extension descriptors.

The test code and this report were prepared with Claude, an AI
assistant.

[1] https://lore.kernel.org/r/20261207-b235-reoq-v1-1-464bd0e2ff6a@gmail.com

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.4-01734-QCAHKSWPL_SILICONZ-1
Tested-by: Victor Irzak <victor.irzak@zomp.com>

