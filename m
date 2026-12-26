Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CB2606A31F
	for <ath12k@archiver.kernel.org>; Sat, 26 Dec 2026 20:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2di4beCT;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=eQYVXSrV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pDBc0GVQ1mLS/Hb4JlCX6A0/qpT5R/TO6hgo3SS1+IY=; b=2di4beCTmWd6dP
	b6IX/EjeUbmc5WZy39mu2HOC3Xiovng/zET7p8VZZN5n5LMfIhN3hfM5U12MMmLDv5kAuuzzUgDek
	jHtGPIFoWSmEVTYfkgTE1e2qZly+8SN2kIqAr6oTMxF5pUbNyQawcw6GPx758mczdIEsjmFJZ8yId
	nz+DmB1BEo9SgO2IbLhK6pEMLsR4GyqDDD8vD43OoaQZzZDdKn17GY3p4iWV6NwLDiEauNPvHTf7v
	0cxoN7v1q6c0HeLPSmsk3FhYf3Hk4xqEsN8JYawx2pjHg0GOAQ2obDUkggwbsogepeuoGlfjJZjcC
	ZycqYWDCZCHJvqcA8Y9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhY2J-000000009iV-0dAN;
	Sat, 26 Dec 2026 20:06:39 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhY2F-000000009ho-0KbF
	for ath12k@lists.infradead.org;
	Sat, 26 Dec 2026 20:06:36 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so4664724a12.1
        for <ath12k@lists.infradead.org>; Sat, 26 Dec 2026 12:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798315593; x=1798920393; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pDBc0GVQ1mLS/Hb4JlCX6A0/qpT5R/TO6hgo3SS1+IY=;
        b=eQYVXSrV38zE4GHIqRfA4+e1VNZp8FnxpwwJ7o1vNXwKo5Hv82gH+2hnv7K4E0iDm/
         TN/PqWZQepvv5TMFS3bCg0KwRczMg/4FL5mDeCayYK8woEgon5MKuPdyKqVEmNdY0wSr
         NPJVRDWdNnf4Q2rXAr1fs1uzFFpW6z6o4TFK8rH1udrVgdJHgrRMcMEqLIfVdYiZ0XW9
         LQkC6zO4oIiZXxzQgvSEjD/OWRmj37P3eVM4b1VO6qan90yYUUHOYcSroXwcgzySnkGG
         rOsY4fB3PlBmLvghnzaFmEe0K0A2fnO1WvuKqErVd30qF95TotUBydIQK8FPgjszZ+DQ
         9P/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798315593; x=1798920393;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pDBc0GVQ1mLS/Hb4JlCX6A0/qpT5R/TO6hgo3SS1+IY=;
        b=Hkg52J5/kwaohg1siEteIgVxx77PyZpsxZJklW8aDbtM/Zz743Dvzd8TDMr3RiSh9m
         gIAwSyO8BHk2vJbXrbugsza9d4e+R0v6RJGrZHlND3jsGkwqb4DouUYummYYlDKhLuwY
         k/HIyeP8MI0bOqXM62pxrG9GO1B/Euq3tfHeq1siVfaSHY0yk6OHslGcjrMP7A0ks/gX
         k0usoaUpH3endnKMZn693Bki/JSJeKfWQGvbwjXNnk6VKGn5ykepYIB0FSQkcmmKhjVW
         BD1OIjih68b2rpQhxTcIBXadRTgqJDEhOH6zOGy0zGkWQT4wOfFSHY/33edAD4BeeI4O
         3hDg==
X-Forwarded-Encrypted: i=1; AL+hErE/j0Lz5IvDiZqKGXdjeZVgKGWopyiPcMoZSuCIOpV69unL259v1UzYfkoTq4bzQ7iJD3KWVus=@lists.infradead.org
X-Gm-Message-State: AB4q+uHjRvKbwk8tJ/DNonr+NXq05qdlUVzzYWWuXalYZzLsLk/F7OUN
	DQZeJRAJvQ2rQEgm/nvSNElIODhoR0+pg//7wOhaKOSJ+vSUvjStLMTrA8fm3iYptQ==
X-Gm-Gg: AZFdTZfquPAs/4pMylB9IHZjtXVyITpx0DPpiYHtvn9BHB0SIzrGp9m8D1tcH9sX0q2
	pgoLzX/KI49C3vGLKaLE9L7nCTr2wiw4br2/3UDAekvgtynmYKwqG0JdEE5AitmNJRDdy2Cs5Q7
	EW4klLTuvvofqm6dH0rNmy/HPt0+EPnflS1LNywyi1lvfNMDImeSWB8jwO7Nk/ZduF+UbxNsHFQ
	FQk+D0VST1TjGnOmde9sgG0qQ9PigE747RSsfE7XxGv7ELJUZb70tFgU9TjJywAHEDTko2kPim2
	wUuwrXg60M1aDMvQV317B03F0gsNjoWPcgjj9vJGmiL5mC6YyeFC5Tw2+DGgMUeiAeH1RmPSNPu
	T/ANIWygRwABxGEa9a9//Y0BoUTapucaJv2xBKNzPbb/9OTP9j7CgxoFTp8WlgyldiuIe0I5xjd
	Yy+thVzajj4PBGwrH1qg7YUTliLN4vDpJieezUCslSqOxiXCCae3yCmCBcByJbuyYN7Vvwehsjz
	BkjYcN+vdnbGOR7tcw+eJ2qmW93IycSDZRzxeMp031mGH++0MARTnjsphQ88s+ztsc10Honfcc2
	keTN67cNd4mXkUIQcQCHFYDeqkfFkX1f8O64n0jEsM3k5J/Sbo0TcAYXE4f0Ha+fIDrH6EGeNHV
	DWco+XNB8V9SVGIYodeDbGDr8rr6+b9Li2XUZMNtyiWzrm1V38RhT+T5Oq59wCrYtwqNwZ6t/K6
	AM/JME41UI51Tj/zIT4Blg4WVOETKfoenVVD48/7U1/WYGswLY1gw6B/ZFQpy8BJcoXmmPudqXw
	G69CFbwt2AXZk5m0vZPJxbL8MCdw+KJ6BLcIyQ73Xm7QWaJZt6AfzA+hiGkYeWBPtf0NH/PMGz2
	qTLwk8NtO6855vfhDE/KObGjqDjBFCgfUO2ucso0/hmIwB9xChCspNlch7HRJvpZ2bhdn9KmL03
	e
X-Received: by 2002:a05:6402:1ece:b0:6d0:b84e:2dd2 with SMTP id 4fb4d7f45d1cf-6d2fff908a4mr8571381a12.33.1798315592732;
        Sat, 26 Dec 2026 12:06:32 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2f20eaff2sm4584347a12.31.2026.12.26.12.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:06:31 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Lachlan Hodges <lachlan.hodges@morsemicro.com>
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, quic_msinada@quicinc.com, sven@narfation.org, quic_murugana@quicinc.com, slakkavalli@datto.com, karthikeyan.periyasamy@oss.qualcomm.com, quic_rgnanase@quicinc.com, kvalo@kernel.org, quic_mpubbise@quicinc.com, quic_pradeepc@quicinc.com, quic_jouni@quicinc.com, quic_vnaralas@quicinc.com, quic_rdevanat@quicinc.com, quic_sidhanta@quicinc.com, vasanthakumar.thiagarajan@oss.qualcomm.com, sriram.ramachandran@oss.qualcomm.com, baochen.qiang@oss.qualcomm.com, gsustek@gmail.com, john@phrozen.org
Subject: Re: [PATCH ath-next RESEND 00/12] wifi: ath11k, ath12k: HTT statistics fixes
In-Reply-To: <p3szpysmmd2cwvlwzbb5s7tocpfvhsbotofcwddweou36qvq2e@rgymlhjewe5t>
References: <cover.1798028779.git.julius@bairaktaris.de> <p3szpysmmd2cwvlwzbb5s7tocpfvhsbotofcwddweou36qvq2e@rgymlhjewe5t>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:06:23 +0100
Message-ID: <20261224-00-lachlan-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_120635_146926_801A9A7F 
X-CRM114-Status: UNSURE (   9.64  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lachlan,

> You currently have 264 pending patches on patchwork, and 150 have been
> sent in the last ~2 days. [...] I would suggest slowing down, nobody can
> review at the rate you are posting and you are spamming the list
> daily at this point.

Some background on where they come from: I maintain an OpenWrt fork,
ppe-nss [1], for Qualcomm IPQ807x routers. The fixes and improvements
that come out of that work I send upstream instead of keeping them in
the fork.

The new series of the last two days came out of adding AP_VLAN support
to ath11k:

- the feature itself: "wifi: ath11k: support AP_VLAN, and encapsulation
offload beyond it" and "wifi: mac80211: hardware group keys for AP_VLAN
interfaces"
- bugs I found while working on it: "RX fixes, part 2", "HTT statistics
fixes", "monitor mode fixes and filter flags", "capability fixes",
"channel switch, radar and cooling device fixes", "keep settings over a
firmware restart" and "wifi: cfg80211: fix the per-TID rate and a
background CAC race"

Most of the others are new versions of series that were already on the
list. Answering Sashiko accounts for a lot of that traffic.

To shorten the queue I am withdrawing about 80 of the pending patches
today.

I know that this is a lot to review, and nobody needs to look at it over
the holidays.

[1] https://github.com/JuliusBairaktaris/openwrt-ppe-nss

Julius

