Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF73606A682
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 22:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JV8BtpQA;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mrrCgE76
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=; b=JV8BtpQAGoCBcqIgG98Ink8Vth
	qAe2FSx2kkrLmX6+FgHwbtSwD7fJAB4MkgbnKedLVzZr1DLmSduIFVpZW+5hCq0Ac7u/IM1tabJ0P
	phKeJQU6lyk8am06u2vd+VWHgkoTqaFfwuBJYLlg/8vQTzGB8yEe56jmrxw+K4hDs9OB3EDMoE5nU
	7oxDfY+XEMEAtWW6N8KwBGhpWflTZ+dPbuLK4nHm9x7W9FDcAZ+44eK+1X/LRDBJvRH2+IZNrapa+
	WE3zNxHtDfmbog0Cjfrz9kTNrr6qnwfZ3jUKz13UifwIT00lpIL0Do9x0gSi0XFcP3Tbj/y7gY5FZ
	tACm7lIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ13-00000002zrf-47NB;
	Mon, 28 Dec 2026 22:16:29 +0000
Received: from mail-yw1-x112d.google.com ([2607:f8b0:4864:20::112d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiJ11-00000002zr2-0Zfg
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 22:16:28 +0000
Received: by mail-yw1-x112d.google.com with SMTP id 00721157ae682-8b7d25a7276so42759917b3.3
        for <ath12k@lists.infradead.org>; Mon, 28 Dec 2026 14:16:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798496186; cv=none;
        d=google.com; s=arc-20260327;
        b=Q3JZ6Cbay+DbuEYrwEOuTArXH09rlw8rio/NQpvbcGkSjIkn5GN2Pw+RcwJLeSax5v
         dDZE48OL2UEqR2fMdU4t4ApXsel4N4Rw0Kah5v74I0IoQ+5MROVJKIvLt57tVwG7B8Gw
         17tr0hDDS/AiXYHhs1RW+/0VUqzsT7dpqLwOfgNl5w3fw13QVsqbdBiktUKGWz9QGf+D
         Q1r7txCxRLU78hfr/rlQld5HWuMjtU28fdcJcKTmoReFh/oGmUqPLJ7hDvmyXUMRJofu
         cPLg/ZqNRw7gMcWNmFgStyLk1dY8zsVr7xrKAYkygLUWOoLd4J+4tJIdYxHyAIzYDsgD
         D5lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=;
        fh=rBO9odEmxE9kzSBkNoZvP/AxtAVK3lgR7xEZPfpDc1A=;
        b=cYDHGmOHzfTYlOSl2+VWUJ3w7A8gh1C5GtjrJGKlqu4xvQw+CBE5bDCntCYaQeIITZ
         3CDKrH2AxkUp/+4iZhNvEji1PNWeDeBBojBMKGLWLI6HkdorQeVdgsWNzQU5efo8G0rP
         N8IemBMDeNb78ZzdX/LZlfZrpdXORJTbBnFkRKrXAyM32Nm0E1ReI9KeikSyih+RtTpW
         Qlrja4AJaqGftrKXPEz1Y2SRISO4VRPM135ibZlxYjQC4s2btVfGiWyhLHC1ogcQTE6e
         nELC9p9ZajsBs1zb230x/RYI7lW6jG3Py/vTpYRFbF6o6XaLcLfucUOaFP++P00kSbxN
         DOsA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798496186; x=1799100986; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=;
        b=mrrCgE76YEnGxHQKFZs9ut3DE9cV9lhDcwqrnfOq5OCqmPoWE2fF+3EN/Xy13F3FGJ
         DmLIwFkPveQcRCR/dT71DYZuyGIs8PiMNOQHWP4vGdOjDoRHeQPM8PO4QZhFoVp4JEUo
         ol5t7WRXptqMZZommErlz4RTXdOaBupUy13910h1MNDGD9ed6en0K6AS0ihR9u5MGkpi
         IficUSg4CJnO2c08/5WbREfdKpEM97flE5RHS8Olvnb3P5kQF2p/QNOHJaznfqrF91s6
         5mhuI1Z1aC+RSqh/+H74CqKwM0WUVLXaBkQfvftzdoKhMWXai4i9fdrph3nxDw/7Ol+c
         nFWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496186; x=1799100986;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nRmCtbYV8J2XwItwBldG4Q6Q9k/T6pzW8Ul03b7SepM=;
        b=mCKWAwAmS8woxRFt5ZF9GeknjIGIU+RpqiDuDcLRpvW42Yr8eWvQ1GLkJAAnSNAXlq
         ToNJJTwDCAL71FiJblT9fvQzlV4Cae5SDfzuJ8Iz3FrtoXiNfoBUrz8AxmPl+GlVjZAx
         W9w+VoZ6zS+vuuLLCNvEg1bNuTZ9/nbglH00Ku8qM+d4bJL0Biyno8367i0Tubw5oz1T
         DQIcq3Cos44DJDf0z998XREq3eylBqifgSiR2Q4a6zhThAT1DehOf6wn70WTV8gDkEhZ
         Sd/oGqs5NpUfk6xXesBOpff5slc4EVACpk4PljZCuQVGxtZYIAaZ06e35gfRwyDVusX6
         XF9A==
X-Forwarded-Encrypted: i=1; AL+hErH4b7nbYzjxinmZCac1NiF2LD3SLiFJMlDuua84WQuH3kmDn29oEeDyel0A8qg6FGtZ2ULWu8I=@lists.infradead.org
X-Gm-Message-State: AB4q+uGW6yjMGhytAtuHbJUgtOvBKf8MiON1OY+H5cdWkhHd7vUABXUm
	I1GNEcLY15EY/ZTzCH3Z2zd/zCAIeKf7wSzeQEEexcXVOgnnTwVvbPl8C6dkdBQDB0rUkkvRAEb
	YsksCuXsdpRU4JfmTzUnRR4+QPJhTKYLpExekpEYe
X-Gm-Gg: AZFdTZcldvWdKq0HAZnZNRuVrIQbpzX/ESF0ayRyK4EF11Ua9dyfxyJYi3Lbbe0EaM6
	kCPiMx8jdWa+nx5Vou/3LjqhA3eLqt9+mZcfva2jMrY0cQdygSKmUM/z8S91KMqHCT75KLQttfE
	jAwlY7YC8UFr6Wl+LmaPiAqp3RbNpZ7r57/75rYpiku7XwqSZ8zoudHySZzHOQVEbsa0WcwRwbg
	/kG8zZF6bZaOWc8JLxUW3jGrby5jwccT5uWbxT3TRKa0MEgrLoDrKBzdxnV1JEj9iBv82r4h/8T
	90NJCO3Bfraio+zf4qG/xlewBHnR4qtdEZeV3kF0kqVr42uX/Co4yAdRaaK7a0nfVV+W8hVUU52
	005lx6nV0CjyFijevrBvPOfSloPZFqFm/B413WKt+zmjYjWoSEz4KU9q6o71z2pjHOnibuXvaNx
	xBuAAWefncoUMsoV/N7gqhdSImmC3lkXY+5dqcIW3YncPN3BmQ5DsYcxXnStXw1eje07ErMeO5u
	cWlpK0mOHrHPCb6oPGJwdkqqkF824X4HIFGVd5FfUyUaYO1GwN+Nc0rDaAF9MIz/mHp+W6MEJgt
	IBalH7tMkbTqjmWY00LqgUUXiqilZh2WQkPgJEW3Gk9J7iKC/xeif0FuB8Xe1zwYmJro3Ak9gHx
	Lc3RwpUJbeFJThgc24L6joQxrdh5NQW1LTFjoSEspPvVNGrfhSu3S
X-Received: by 2002:a05:690c:a846:10b0:8b7:f43a:ccc2 with SMTP id
 00721157ae682-8b9192ba92fmr32930707b3.43.1798496185796; Mon, 28 Dec 2026
 14:16:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222221535.3685834-1-julius@bairaktaris.de>
 <20261222221535.3685834-4-julius@bairaktaris.de> <4dcf1337457cf17a3327213e320bad5bc3b0f628.camel@sipsolutions.net>
In-Reply-To: <4dcf1337457cf17a3327213e320bad5bc3b0f628.camel@sipsolutions.net>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Mon, 28 Dec 2026 23:15:48 +0100
X-Gm-Features: Aa3M54qX3FULedW3H2tLTzwLEoQIG8nq-mwgurYjP_ZQlSDSy4-Wk7rlfcxGXfE
Message-ID: <CAC1t37KUYG9e1Vw+XYVASyWcXLXCo0-Rv41aKzPMWVGMGq_zmQ@mail.gmail.com>
Subject: Re: [PATCH wireless-next v5 3/6] wifi: mac80211: need the band only
 for a legacy rate in the AQL estimate
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org, jjohnson@kernel.org, 
	baochen.qiang@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, 
	nbd@nbd.name, toke@toke.dk, toke@redhat.com, ath11k@lists.infradead.org, 
	ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_141627_220558_B851A4CC 
X-CRM114-Status: UNSURE (   9.73  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-28 at 22:26 +0100, Johannes Berg wrote:
> That now fills stat->band with a random band that happens to match the
> rate?!

The airtime of a legacy rate is the same in every band, so it doesn't
matter which one is picked. stat is only used for this estimate.

> This isn't even the first patch I see that tries to look up things this
> way, I think that whole story needs some thinking, not just throwing an
> LLM at generating code.

I can also pass ri->legacy straight to
ieee80211_calc_legacy_rate_duration(), then no band is needed. CCK is
just 1, 2, 5.5 and 11 Mbit/s.

Which link the rate came from is a separate problem, no driver with AQL
reports it.


Julius

