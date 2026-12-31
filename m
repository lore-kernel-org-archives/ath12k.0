Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B782606A31F
	for <ath12k@archiver.kernel.org>; Thu, 31 Dec 2026 11:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZBly8MgN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pJNoNdgB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hFydvtuxUbywhNNDGaCVCRqLK7A4lFEvXGm4gtv3K1E=; b=ZBly8MgNB7IQ7zuosGf1zZhdo1
	onWsU2S7DcuBDBtfaEd7lYha+hZoW27n7+2k21B7l75ByZCGDAmFadaxqbZMiVXgR6rFZLDbABIUY
	aHvKjzuxVrimjmVKOc4MewWTQqRmbDWLCB2SuWAo/xAKOnp7P9DPAmUY0WgKOdezCa8bHxvh7uRIA
	HX5WXkv0FfZfXuL2A/hTUSmZyJUvkzUToiUrfkEOcgeHNtpV1MYjE6qbI/knR35+4ZJyPXWe4g7Ix
	3gahQvfK0Oxv0XU3JRRIVzxdTg7yX3+AE8Y+cCBkQk6tHtiTW7FoYgj968YNVJbHr6kdlY43yCzmU
	YgrbXcNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjEi8-000000003Xe-3Y6X;
	Thu, 31 Dec 2026 11:52:48 +0000
Received: from mail-yw1-x112a.google.com ([2607:f8b0:4864:20::112a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjEi5-000000003XI-3iul
	for ath12k@lists.infradead.org;
	Thu, 31 Dec 2026 11:52:47 +0000
Received: by mail-yw1-x112a.google.com with SMTP id 00721157ae682-8b8f37c79b2so79108067b3.1
        for <ath12k@lists.infradead.org>; Thu, 31 Dec 2026 03:52:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798717964; cv=none;
        d=google.com; s=arc-20260327;
        b=ccs5HRjGIZ4UCg3ODII/v+J1SXo9AOlmgL0VgX0RFCoIpx6BvyguIjDp31jbEkDmMq
         4VwQ72lihVpirX+Z9Po3ZlJH4JOZl4j6hQ4WcIY1HdsjkrkuIC5CL9VhwglxFKnoTbYA
         JBVgBrHpHqWww+7JFL0OXDpALiLIj2jOFk51da5uiHQzWLan4hNVojjhyRZr/hvKxUPq
         1TaKGN3AuWkHFCzzfft4PehAMDR+cwLoA53pNHrPyCdidus52DRSItRI3Kv24ksZI1WO
         AUUdxM0a8T5c3uoM5DE4ETmTXI8TaXGzzCIump3qGFJKmz5mtvqdH6DuQjDR12UNXY3w
         vECA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=hFydvtuxUbywhNNDGaCVCRqLK7A4lFEvXGm4gtv3K1E=;
        fh=unOd+iR/s4g3ccNRscfqoIvCvfbfQt24cpkffWnNbx8=;
        b=e0DTwsR48TEcmXRnYPhrPJRtevz2lgl8H8wNbrk4YpM0DhSlL8eogyX3+jZMvkzWx7
         e0FttPRIhyx0sKdRdE6RehGPSPdb7I7Q0yOBr5egBDuBiKD+eSprY1SfjmnOqXI7DSTm
         HftdzOcb3lkuc9SLFPuutn7upHHZVw6uNLkTzsDKMJOnNuA33grx2kiMv4cdxzT5BZoX
         3EEZgyxj4CaaW+WZZIcqmghjYClUuKUDMHLtju3OvSIvZrvDhhqmzem0VW6usYRr+r3S
         XvDU5LPA+2dEZOYAhnSpNWVF4lahebdDuZJhDnouWNlbYY+QwasJ2wV0ysLnxL3S6gdK
         JE8w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798717964; x=1799322764; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hFydvtuxUbywhNNDGaCVCRqLK7A4lFEvXGm4gtv3K1E=;
        b=pJNoNdgBj/AQwDSrP1PHIQpBwvvz/KbPAiVX9mesoDNvIHjKkv64bd6ug5jjIU1OxF
         uYpHyemjUVj3Hf1V9DduFm3nbpbuVoI/gvhM2XA+N8zjKLT+r7zytkY75sbN6NV4xSyM
         DmjSR1pgstB72vTxxAgX3qlRJWMcQBrnF+7f0ioRSOHbXEI6Lo6Ex1re9ZV/86T33qct
         Pi26hGjFDzXQWwDZaVBDTCC8Xb+/4SGgcjsh55xADOjJJVUpmJ2/3s7J3t5F/MQJ9Smd
         MIzQ8jBsXld+Z599swrwOGWM5LbX9uDXwnRyXytd/frULk9PelBrRPQ7U0ryzOwx5Uwv
         e/SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717964; x=1799322764;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hFydvtuxUbywhNNDGaCVCRqLK7A4lFEvXGm4gtv3K1E=;
        b=hV4lNwiGN2y6LM/dsymx+G37F7unZhWcqkYmZkwgaRlEGHrinAWSoIrujZJ5NqkiOl
         U8b32QdGO3x8Y9CsRBOI9Xgz86zE/UPQ78N+iEzkPqZwBE1K6Yc8CL6/vTOdIorHNRXT
         zQpIqPT7RJEL6xYqlCZ1dyjAeAJAzqhUqikTU5lIHKkxeOfydkELByzJ6shHDCaLMHyA
         Nfdd3ALkkTZ2xsmzBNjRO0tWKTsh7rqGV/6YvU3zPGJRUG9dmhGhqh+P2jdY2wN/eu57
         8Y95E+nczePedb3G9x2H5e8zpJmtrKRmoxwoVh7LvuftP3mqIj2tujEExag+IWQW6/XE
         /k9g==
X-Gm-Message-State: AB4q+uGYFzaJErM0Oj0ovtUPCpR4AWKUq0hNqhPdbzJqpsrS6zAMmnJ4
	JJNs4RLoI6bqX3hbzQG0IZeZ1UsnVIYVZtrtZTPkgJ0w9RoN0o2R9+DxttT7/3RouLGFo1OENh4
	6QlF9tML+0pTzrOBc7YeiT9mq06HW94p0718Z
X-Gm-Gg: AZFdTZcmU7HYL/b5cjGHr3XutCUVuA9nQ5MUZhPN789X8PxfSPtBkqLy55olJRlX2qj
	1zp7zE29hBpBaI59lP6ZQNRIPP15Hh0FV7w/jC+0FODDLviSsuEUw+CuLwmdCQ3m+Z65tTtnqEk
	giwcRAYhrPAYr4Ls+mO+bqzZk+YymAhUJCOKb7MYuWhKm5qYTl4oagq7SvrtGyZ41XN5UNasjO/
	pfFmb++n/zVx1/grhkRTDlXeh37xX+SK/00dzDchxT51B8nzhKRvhjN8+RBZ2eMEk0UNEsgpeOu
	1rBhVZ1kPdeZXVasMHlg1jgy8agXBt/oOhAfP0PZXFpB8Rd24N8ApOAKz0KdZQZh/ko6MPaDJnz
	HVUq/oAYY9GNX6xvUdCalTIoBbku5l94W3H/8WRqJuKD/IrUTJ/PgoYHU0qo=
X-Received: by 2002:a05:690c:b98:b0:8b7:def1:3728 with SMTP id
 00721157ae682-8b9114bbe62mr112614337b3.3.1798717964358; Thu, 31 Dec 2026
 03:52:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?Q?Martin_Kvas=C5=88ovsk=C3=BD?= <matusik.matko@gmail.com>
Date: Thu, 31 Dec 2026 12:52:32 +0100
X-Gm-Features: Aa3M54o8mubcrX3oY_qDEkosar49gORZ78fZMj-pjPCv9ccSmhntsdc3IAU5iW8
Message-ID: <CAM63wNYtiZo2_0Fui0LviRnw74Acn5GwESEPrWGP0g6FzyixVA@mail.gmail.com>
Subject: ath12k: WCN7850: DMAR write faults to freed REO queue buffers after
 802.11r roaming
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_035245_976980_33DCE3BB 
X-CRM114-Status: UNSURE (   5.15  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,LOCALPART_IN_SUBJECT,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

we see two problems with WCN7850 in client mode on kernel 7.3.10, both
after 802.11r roams:

1. The card writes to REO queue buffers that the driver has already
freed. We traced 10 DMAR write
   faults. All 10 were in freed buffers, 0.26 to 10.29 seconds after the free.
2. "BUG: Bad page state" with refcount -1: 4 times in 1203 good roams,
also with iommu.strict=1.

We do not know if the first problem causes the second one. Kernel
7.4.0 has the DMAR faults too.

All details and logs are here:
https://bugzilla.kernel.org/show_bug.cgi?id=222507

The first problem looks similar to the REO queue patches of 31 August
and 7 December 2026. In our
trace, 5 of 10 writes came more than 5 seconds after the free, so a
wait of 5 seconds may be too
short for WCN7850.

We can test patches on real hardware.

Thank you,
Martin

