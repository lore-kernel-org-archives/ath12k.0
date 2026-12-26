Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3787B606A329
	for <ath12k@archiver.kernel.org>; Sat, 26 Dec 2026 20:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zQeiKTkG;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PTZ3acfW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=; b=zQeiKTkGKVdXnG
	G4ieLsyaYLNw6fdGzdCDQ+DCpqpwtiaG54vBnL8CAUuCvyN4uym9/yTkDt1a3VgWfJSjI9mCaI+7Y
	R4Nb+ZU/3f4coS7faiW4znAMKVLuvYE+SoCsKHoXcj5V3TOD+bx7x4K9yua0lJxPe+AdkCDd2YDK9
	WrXntPmtt/tTiCdDGdBlhCrV8CLEZG1dLDXDmTHJSBFS6GVaTSi4e/wMQ8JG9dsM8JGYaDXJeEgIT
	UxkOvO91SBA9zuA+VaHNwLuquR0LNP7BP6YQdMfZxiIqosQlaICQGcG+Yegd9Zmw9mW9RRk8UL+sy
	wYQ+J9eQ4z54oiNx4yeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYFL-00000000AKr-0hiN;
	Sat, 26 Dec 2026 20:20:07 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYFJ-00000000AKL-1CNK
	for ath12k@lists.infradead.org;
	Sat, 26 Dec 2026 20:20:06 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c4d28f75d62so571049766b.0
        for <ath12k@lists.infradead.org>; Sat, 26 Dec 2026 12:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316403; x=1798921203; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=;
        b=PTZ3acfW3R+CNyG3xZD3380OtvDd9c2ECdDBArPrOqOThexJ08LMUmBYLYjizkJnEy
         qabCyzWz5VcDYkIPgA/LXCQPPgbnitkEbdpUYZF9lcXZsk4Hm0W+1yFP6gaaHcEOvZl1
         jnnIkuFN+HLrGocqM+d5sDF2DvM0xJ4j5c0Cn8HYr+T2k0YFhqw4LK+HcGm94Kum+zoP
         TgeAvi07Ym8b151Ma+LSptuKrc8FklPFpG9Pnq3mBh2rKlj+qzAHsuH+fnq5KKEqPJMA
         19QfZh6eJOn9FxSYqd8qa7RkxOXRtoyPUhSHvG5uxAhUHvxMmBdc0RQoysyPrYmWm8aa
         NsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316403; x=1798921203;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=;
        b=gAv/aFi/tAwTH165NzmsfLpexk2c3To7DZ7Z3D8JBcOuyeDu7fCU64sqAnzGAj5a4m
         T5ZYa8JUzxt4NpcQ4dGTd3sTPzd7x+DN3KJJP169qrm0k4cjkduOWVDF6mCbbAMDqWuT
         JJLaVZ9oXqMarQZigVXdE/56GPCQDrCSptb8EHvDANws43JVfuKAvw7asZtMCl7nMlsc
         QudewnbXEG3HqIh56mAp4qX5TvWaA284dbTTX7GW6WCDYwzAwMyJohKlXh+52AJWdkwe
         Q4qNPjnWFHM+hYq1B7Jz7NYs9koYDJRKQrzGZJiGnXOdXe9OhCP5HkEdF/L1f2UScUZ2
         pNYg==
X-Forwarded-Encrypted: i=1; AL+hErG/LqddZfNOh6n+/lNPwngELsrILsgawwZj7Hd19dCMSNHRPUDddFd2c8TnhUZboxszSlR4Q2s=@lists.infradead.org
X-Gm-Message-State: AB4q+uGcOwPKtsbKrFOfu9HLD3/qOvNPSCXnHG9VYuJrxQiUFxNX1IU0
	+yccPZLjJGFSGvWvU6ikAZRutIQQW2pM1+8t+TyHz7qKuDN6D+d1z+5/Wc2QV22IRw==
X-Gm-Gg: AZFdTZdnn2B3b6GyqVXZ4IfT9jGzhKSKA+PHF8eumcovLsXbM252OIlAs0UKqq6pKCB
	NU1wLl8I5dHNA+hTh7zfIjmWL9114t72XoZs2rlI6vjZrMEqy8NtxQRUAb+oU91SrIGCruKzvhZ
	vWG4xG0Q9mlmXi8Gjrueqyp0mMFsvdFpoflywsACEUmSmxKzYoiXtAZVmglqQopXuzcupBxaqTO
	sZtW8KEh1Wd5pce6INDwJXvDUcpFkVNPPELR/aPvVRK4NLerBk8rO617FMf7hNcYLc0XLd2hqHB
	KdN4gFwEhhPWbyiyBroQ+4XdrGZeAVoF20THkSC9dGFKTcTzcIqTI0qfxKsMmy3xiC6jDXhZ+i3
	cwlaxOATpgdv26B3q8ljNnAUijmyx7JmcYFxJXgyBokkQjm4fuU32FB/sHRNhwVW9OOmMwA8U7T
	sMoyYwicME9CMcTG3h2LRptMiA3VEiAGy2FCS1IdxvQ43yoKRrnoq5aqNexoUzMdhcKcghA81f7
	cSeDdYJLKA3Q0WEKDFLf5xccw1+laiUjkEU8w6Fs66gOq/86DmR2fVerZjFjF6b79vngYzpEX1M
	R8mdtu5+7ACyd+BWFn7YhHYvMsQ8wC11JG3raWiKOrPAzcU1gPDQO1FBEtVSH9nCX6CYXl8itJ3
	cQFn8aWnJri6G5H1nrheujMUOJHmGwaikbkEIGSuIVzlOTTJPsQdZlDKLAMRZeA+r4PDomCTmEn
	icbgHx81O8XV378Nc5xsKKXPXJJnEXHpp/3IFaTaJTKYzsVjZBocFWrbs68kAAlKqxdoHpSKFX1
	0BgU6LWqm/30Hd/CcYn3ayBJMipSwaiG/sHPzWVSv3sLr3T6E0E8chR2DbQRwzn8pCe7m58mcoC
	tTP+HXIJ/zpUrp0j/e9/yIpsOWwvprYkp/egbqG1i9aYwUfh0qfw6o2hofQjHey6Hypl47SXea4
	=
X-Received: by 2002:a17:906:c10b:b0:c55:ce7f:e2f7 with SMTP id a640c23a62f3a-c59ea7ef541mr933051466b.13.1798316403509;
        Sat, 26 Dec 2026 12:20:03 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec4fsm629176866b.74.2026.12.26.12.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:20:02 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/7] wifi: ath11k, ath12k: channel switch, radar and cooling device fixes
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:20:01 +0100
Message-ID: <20261224-02-1252274-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_122005_419798_94E90289 
X-CRM114-Status: UNSURE (   5.43  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 13:21:08 +0100, Julius Bairaktaris wrote:
> 1/7 and 2/7: a radar hit that the firmware reports during a channel switch [...]

I withdraw this series. Too many of my patches are pending. The radar
fixes will come back first, the others as part of one bundle.

Julius

