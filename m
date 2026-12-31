Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0B9606A31F
	for <ath12k@archiver.kernel.org>; Thu, 31 Dec 2026 17:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W8GFFgcI;
	dkim=pass (2048-bit key) header.d=freebox-fr.20260707.gappssmtp.com header.i=@freebox-fr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uL+fvJGS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ztbm0YugO9Ddx4VYpV7uczkjvYQ2g1dXBVJ9LKJkn28=; b=W8GFFgcI4Jk8Gg
	NuF91bRz2OHweLoO3zCf2hKu0YsIll4rsR10fAo/jBy5ARDPwX76VW5tnM9PPvqM6HSDDF9pyxa7H
	c1schbiwmC5ycUSl2SzgCuuggOjGfelxndoX1TG93P3stT6dqZs1F7M/pxXtSGrO0sw/9OCJirdaO
	66AXCsC+kHWqkIK+PshPzT9CEAjx1KmUbPB9QO8OgoGqe1PBaEwQsRMFcU+5l0u/NXZC0YYT1Lyln
	hEulDJ3qRVhFwcEt6wAlUF9Lg/SLKyTA/A9tCWBFO8tWAOQ7X9I7+K/VkSTbqOopBXgMVQxdNUUhV
	tAybqqfam4GiVKX4X10g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJhc-00000000L3q-1y6c;
	Thu, 31 Dec 2026 17:12:36 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjJhY-00000000L2T-4BCt
	for ath12k@lists.infradead.org;
	Thu, 31 Dec 2026 17:12:35 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so5406993f8f.0
        for <ath12k@lists.infradead.org>; Thu, 31 Dec 2026 09:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=freebox-fr.20260707.gappssmtp.com; s=20260707; t=1798737150; x=1799341950; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ztbm0YugO9Ddx4VYpV7uczkjvYQ2g1dXBVJ9LKJkn28=;
        b=uL+fvJGSh2/ukUpZ2cTvho9l6VK2w5qxoVbWRdcwDfkpDrNOkp3vSowrrfHWXV5pif
         WTqph50HxS+Dff2ZI2QboLW0dZIew1wlaesdEel8eLT6PWzkZV//I80MuL8QxUoIAs/x
         wlQySHUv4mSaUhPIOcCnGoH4HOKVmWPgh+uxSBGKMrt2P8Mg6YMj5YesPLyBGUdQKPXM
         UzPLYZ9U3mGQfrLXc1TXL3ZN3WUChQJQDEMalABvjJVxgrT45+OlsS1IrdSI9pwr/+5A
         E/tbIbrb2yZlDc4pxB8KV826RSGtLv0BzgNOQ2O1w0K4zuszlswbLTcL1/LwWElHcVvV
         qsmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798737150; x=1799341950;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ztbm0YugO9Ddx4VYpV7uczkjvYQ2g1dXBVJ9LKJkn28=;
        b=OlT9TduEk7wqfzcD58RDdJ5f+Zi4BNkEIQl6ahwYQLvJWEDNLarc0DKt7Dr9sC6jsE
         yNE0TIrcunnNOb+wbeYeuhBApWCegV5T9NhT3onW27Fs12j85oEG5r7b3sIbl66DPR9c
         7gZsyhvhshYTxN4p9ZeYyKSr1k417mRABxzJ9xrQH6G1lk1T0fDxUousM67UA23l/WBJ
         QEv+E8MdiweJuDI8bTtkVj47EZstvkcC1jMDrkAS51xh4fQAfse0SxqoY6+Km91Pz2nV
         kxY7NJAh00E7ZIAlndt9aBfqlGR98z5E0FiMVeE50hKt7apXlIsrfb6UEKW+4jpfahZP
         pHQQ==
X-Forwarded-Encrypted: i=1; AL+hErEZ0Opra8C5swj2bXSzdRJxApSTss+PlHNf7RBRewPrFEZDbJEkR0dWAB6v9ByRdWevSRmj44I=@lists.infradead.org
X-Gm-Message-State: AB4q+uHDqN31NTuVbxXlISO93nrqQjgqw5XNhMAH9Rh8E58x+sBON7Jx
	KPM1HxaXXdu0SEho42HRnCuJA6VOQvdI7zS4abpiA9ZyKu9ALeWX0Ss/aOFoMDpQcR8=
X-Gm-Gg: AZFdTZen+T8lUQXjUwV4oI2OQR4F9ppB9uk4TzXxfhph+0OW1/o92t0wl6IjaN4vfb4
	oMkDVXm8JCavKgoeEnI7s69qHbjEXRjhyknlOpXKlnSGtpRkpVDn71oItZ/Ih55tuJxaQOJHIjl
	PUDr8RwA+7j41tGW9GlhjUTPgmI+z9ZJqEZNFcNsGr0Exdhm2cWUn1SRMR4QUAaMf9OQ2ONonWB
	wpZmFPSPa1gb61TKBaCPMo5lekkWaiJQ8uK66Jjnh2CgEnq7feSNKVHMRhdrMr/5pF4EUBAwM9i
	lgbQiC29Pl/mDQNCuf57EApu0WF8dkPAKG8S6EFqczfJkMt663qgtpT26qFEvj4ug0hWajZL4s2
	L9nRsYYE9OXxC4j8pTz1du29v1QhofJpDs0KYpvmpfXA/h+slateu7wLtbNbz0chtGVWgEt79ag
	znxuaFVax2Y3vwX+r3gQlco9lCUX38dNh6xf+MKcVCkcvU/PZONzhALpPdNXTU98r3Y+U7tghLY
	6T+VhIZ8ex6DXoak6inp7tPpuCrBR55MYymq8Qkjd7fBLv68N+sKai+CxzO8UjBcIW34azgyxvB
	YgQeakvmOomkwj12LwmA2zisYV1X8u6tgD2HV8Nn4/zQrVoBN8SwCxd7KvBKQ/6FfQdpOC8QUVA
	jQ6MD5bY=
X-Received: by 2002:a05:6000:420c:b0:4ef:a59f:69b with SMTP id ffacd0b85a97d-4f00e0e0c51mr44741326f8f.45.1798737150453;
        Thu, 31 Dec 2026 09:12:30 -0800 (PST)
Received: from [192.168.108.113] (freebox.vlq16.iliad.fr. [213.36.7.13])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm76236756f8f.50.2026.12.31.09.12.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:12:30 -0800 (PST)
Message-ID: <32d4e4ab-5d66-43a3-bae8-95d7e0f09538@freebox.fr>
Date: Thu, 31 Dec 2026 18:12:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH wireless-next] wifi: mac80211: restart the RX BA session
 on a repeated ADDBA request
To: Johannes Berg <johannes@sipsolutions.net>,
 Florian Maurer <fmaurer@disroot.org>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
 ath11k@lists.infradead.org, ath12k@lists.infradead.org,
 Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Remi Pommarel <repk@triplefau.lt>,
 Manish Dharanenthiran <manish.dharanenthiran@oss.qualcomm.com>,
 Hari Naraayana Desikan Kannan <hnaraaya@qti.qualcomm.com>,
 Andreas Ufert <ath11k@domov.de>,
 Miri Korenblit <miriam.rachel.korenblit@intel.com>,
 Ilan Peer <ilan.peer@intel.com>
References: <20261231115241.1862098-1-fmaurer@disroot.org>
 <66e28f45523309dbfda4d9e127e250793a7b15b7.camel@sipsolutions.net>
Content-Language: en-US
From: Pablo MARTIN-GOMEZ <pmartin-gomez@freebox.fr>
In-Reply-To: <66e28f45523309dbfda4d9e127e250793a7b15b7.camel@sipsolutions.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_091233_094688_C821571B 
X-CRM114-Status: GOOD (  12.16  )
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31/12/2026 13:24, Johannes Berg wrote:
> On Thu, 2026-12-31 at 11:52 +0000, Florian Maurer wrote:
>> We therefore always stop the
>> session and start a new one, as for a different token.
> 
> I don't see how this is acceptable to the spec.
> 
> pw-bot: rejected
I agree that this statement per se is not compliant regarding the spec.
But I'm not sure we agree on the why.

The issue I have with the statement is that it's only compliant in case
of success. In case of failure, an ADDBA request must be a no-op so the
previous session must be kept in place; so if you fail to start a new
session but you already stopped the old one and end up with no session
at all, you are not compliant. So the way to do it would be create
successfully the new session, have a infallible switch operation from
the old session to the new one, and then stop the old one.
Unfortunately, you will not achieve that by simply removing some lines
of code.

Pablo MG


