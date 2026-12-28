Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C36606A335
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 17:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aw+Wxm29;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fzTyIZTj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RCx3bxKr2X1s4UXUfUTe/FgfMTbySgZ43oKKzUEER2A=; b=aw+Wxm293CzTxu
	AR8T3+4Z060mHIYQOWE8vY5TzpBHQQkUO0NmHsfksBwNBeNks4uQpWhrQO59/AGLOWgNo7RvfdR0n
	4Z5HFXbr8Wp6/Z+zCFXHccwrArSWte10ETeiljeMSnnCXU6YTeF/vdyUoVzt3d+QMbHP8uQ1hNrW+
	qQAaEXBoL67JgZedfVPx+dbakpyzLqVHSNru8mafqKrQ77FopjpRU1uLyfZWKR4igVXaks/jvoQNF
	kAVGuPwOcdos0pyiODe6+hlLmNJy1p01h0nyvuqkI/ZhBGN0jNLz5+M3HnCGo5SK49QwJWZ3i4l0w
	3IIVC3wnefMg3VHRl0ZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEmw-00000002gCW-2Gai;
	Mon, 28 Dec 2026 17:45:38 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEmt-00000002gBp-2nvg
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 17:45:37 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c598afac7ebso696370966b.1
        for <ath12k@lists.infradead.org>; Mon, 28 Dec 2026 09:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798479934; x=1799084734; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCx3bxKr2X1s4UXUfUTe/FgfMTbySgZ43oKKzUEER2A=;
        b=fzTyIZTjaPSWCpy/HXLPwakK5pVi5Dwm772qfntDkgAQBUPmbcszXCltuuE39Fg+Fb
         tLh646wIbpz8B0XUNTYwIjO+K+w3+Ri51dxGX6sZBvUCNmEZM1vudK9mQpUg7tPXl3UJ
         MnScpjvfKtQKIanmO+ApSELtpZg74a5WgFzWyeUNqule3Q+OpIln0SvY+rIkqnRhZRde
         SlmtmYiPTimppLX7uF1OQSjUpJgb4ob6EwptzXaQXz0gE/we4g0IY7i2pMn88Ad35NM9
         3juihf627K7OBwXIuaTKpSLv16Qoc7yG7dcYThUQvOEIvfnDepk9pPm4xXTt1ABLYAKf
         /oyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479934; x=1799084734;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCx3bxKr2X1s4UXUfUTe/FgfMTbySgZ43oKKzUEER2A=;
        b=XK1pb/FJxPqwslhRgHOSWThn32WTv/n8qf+XweEtGkCNEgqZUlVpiLR6ZZIDyHPR3G
         LQU9fAbvfvFCbhEQywwUEeW7RbZphGLr1VBk29/QpnK189LGJX06VbQvuaeU84QB2rJW
         ZjwHm85pi/tn4+5XOdArpP5DJ2FY5ZyF5MScM+v03R7h6oIQHq2cPxrNBMq3D9LEqTJc
         inkNQVNvhXzq0KbOAP6ORb63Hq0EjowfV3pCyKjKZlpwXwn+9S0phQYSFY2g9Emz1g5S
         t/ET9NQVK1WFmqI57ibEEGX6ASPiYnV3CPTJLQIvCRF+27ysKg7vpibu9dUvYvjEyQnT
         ln8g==
X-Forwarded-Encrypted: i=1; AL+hErGiAVEm1bJzfY0Ye9By32MPe2xEIDrz6Et6/AgRpXZXyFy4XTtpfA0b5DoU4bDBW4yKzpMWjjs=@lists.infradead.org
X-Gm-Message-State: AB4q+uFoS8KPodwud0FeEJCRLaD7wQPAEqvHCK8vNybwN3K0TdNU32Dh
	ioh+ifyXPenMKH085dqohTZFNL8D+jm9KaD5SW6OZzV3X8Pdm0YTTEc6ZQqup3tDXg==
X-Gm-Gg: AZFdTZd8aq44PXvb5txP1PX1u1LHZnIXwxd78lgwYhhjazCPL+avWeTT0K1w/qdIVdG
	+5yxPbgVdUC7jxNi05TmEw6A4YNFu8w4T0hNpNUzyvBcfWxPv7JN1/5OhPOuGdK7MsXj6SZtrFp
	eP5YoB3yZtK87hNIdnmNsPc7D4mnpLp2Ow4l8NxPDupv1kxgaOF1GdYrFoOEagm+QGIx8uCuPiW
	KXAeAMb3VyWGOjjgQtz8nhdYH90TfPEHsSZS3ho5yOFpeurqcmxNOdAViTer6T6yQBFqo3uqjua
	e0lPEtPyZjK71S9KISaeSaltOr1WnYnLu6wZNJIoLN3GV9OO1NfdJ6d5qq7h8K09TGtye5MTBQb
	nFqPk436sus6gpeaRmqg0ErzM7gpmELfbGPeryviPiLW+LbUyj7t8F1G3wxwCNNqkRsngjE2bDA
	1T95nx5lYkL+VgLQOBWI9l/19nOBSJOvZk7L2CiS5DU65TkqDmtIbFfHruRiKRoNLy9tVhn3opu
	MDFd+gEmk0xFRRz+x7ayag/kf6yWe+BBbGs0t8mjRPqnsBC5pCU5JnwGJq5Nxc72zDmj2YY8oxz
	Rf/9qp4CppzRG/w9M70wi/a2JqDZniUNByXW/R9jyguKa/ExA9eq9ApnViU/gIhEINSUs++HY9E
	gxwkqm2beOl3fyGqZts9RK4/t97qO8wdIvlOS6FJjvVfv0RioiFd4AM+UckvlwmkwlNjzzR/n9T
	FcXDTNCdbGYDjdcc1DVuh7+tjwyKExE5dQbfHxTI7SnI11QJludLtkGceq+PwMYT9ld9cv7YZyL
	j7zIuu1jG/cw+CAIcyxBIK+DTULZGZCdtqQLT+4KBIzzRMQszA3MPPGeuLER2NrBVSQnoXLful5
	eTQamFTsqwVYmaYbIiqzKRQn4YJXjBGi6NSR0GT1REAQr12EqLgm7JCJc9ML/Q==
X-Received: by 2002:a17:907:94cf:b0:c56:c0e0:900b with SMTP id a640c23a62f3a-c59ea811600mr1211403166b.26.1798479933845;
        Mon, 28 Dec 2026 09:45:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd951383c.dip0.t-ipconnect.de. [217.81.56.60])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637508sm792708266b.57.2026.12.28.09.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:45:33 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: christophergriffin05@gmail.com
Cc: jjohnson@kernel.org,
	johannes@sipsolutions.net,
	chaitanya.mgit@gmail.com,
	fmaurer@disroot.org,
	baochen.qiang@oss.qualcomm.com,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 1/2] wifi: ath11k: reconnect the stations of an AP after a restart
Date: Mon, 28 Dec 2026 18:45:31 +0100
Message-ID: <20261228174531.3511461-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226-b4-ath-recovery-reconnect-ap-clients-v1-1-4873737b2b2b@gmail.com>
References: <20261226-b4-ath-recovery-reconnect-ap-clients-v1-0-4873737b2b2b@gmail.com> <20261226-b4-ath-recovery-reconnect-ap-clients-v1-1-4873737b2b2b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_094535_739135_6CDA349A 
X-CRM114-Status: UNSURE (   6.17  )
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

Christopher Griffin wrote:
> hostapd then disassociates the station, if disassoc_low_ack is set, and
> it comes back with a new key and new numbers.

It does so on my AP too, an AX3600 (IPQ8074 hw2.0,
WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1) with ath11k from backports 7.2
on 7.3.11 and my recovery series [1]. A WPA2 station pinged the AP five
times a second while I crashed the firmware, 3 runs per build:

  without the patch: 0 of 596 pings answered after the crash in each run
  with the patch: 572 of 597, 590 of 596 and 573 of 597, with data back
  after 3.4, 1.2 and 3.4 seconds

Tested-by: Julius Bairaktaris <julius@bairaktaris.de>

[1] https://lore.kernel.org/r/20261222215457.2646267-1-julius@bairaktaris.de

Julius

