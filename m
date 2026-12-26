Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84DC606A322
	for <ath12k@archiver.kernel.org>; Sat, 26 Dec 2026 20:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w/rWLjtV;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xxq19JH3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aCGmLgRIDTTDTr1aR+KDHF57Kfybez9BjHgKEncPuE8=; b=w/rWLjtV0NruRM
	tdHuKS/IKS5wgoH75xRcF7UBlCoT1PtYUr9j7uOGq1Bu7XIVjBiuo0941a1M33uxUHY/3NzjdKA7L
	tZqElxANBNo+u413qzdMjXovIoV4Go0zaVjfT1pJOyrqwIQe4W6xCB0Jf3vJpTC+I+BeHbxDiHSOM
	8aMyRR6eqO7dea8tHzaeXyowNrVYlXjg8DGgrn7+Q1Tm5axDGLuFelITJrNsrumm+ag3ifzq6MIcx
	rOMPXN0Q1LtXNOYOf8ArPJnbaczYzFAwR6iV2qZ1XDKbVmCjpaGc7D9rufKePkNR+xfkr+8Ot4biv
	J5O5wWajuO5ieWQ5IWow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYCG-00000000A3g-2nUM;
	Sat, 26 Dec 2026 20:16:56 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYCD-00000000A36-1P8I
	for ath12k@lists.infradead.org;
	Sat, 26 Dec 2026 20:16:54 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c521de65d01so589486966b.1
        for <ath12k@lists.infradead.org>; Sat, 26 Dec 2026 12:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316211; x=1798921011; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aCGmLgRIDTTDTr1aR+KDHF57Kfybez9BjHgKEncPuE8=;
        b=xxq19JH38b8wWu72Di16AGcBRlZsf2MfGF21x3/nj3EaTYIWbkdsM/zhYTS4VIUU5E
         qymWUtOtyIFYqU9HN/hVnDDY7wXgZrIwAeKUAR/1npsw3MgZ5DZXuShX5TT3k24dVU5I
         kevBmVLsN91HW6H1hfVwlrkj9LlqCH1d+BuAOJ4t587Di05qYKCV8Mpm1ykCGgzKn1//
         CJ7i7KlNGAZ2uzn/DTOEuH9/IWlmc5PrbZvrYb+WA4HbnWQRLyaiMd01nfjQCaASUAbq
         dAS2HV5p2UVQXZ/7u+EsOkE2Q52NTq+RopMrSpVWsCfko0/+rqLB2yo/dhmHH1t/gGpf
         zIrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316211; x=1798921011;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aCGmLgRIDTTDTr1aR+KDHF57Kfybez9BjHgKEncPuE8=;
        b=vA2TgRmbqe3d0605CFolBPVQzS5VF0TZseE+xmXZKEay6hISbInqSbz/EVfR9PxI6W
         xJwmHrOt/MBVB7c/Fntegx/Jf8JLUWSAdAGaqqP38CCRBrkU1vHCIj4X2ENvF6M7IY8X
         4oHYhRS1/7GqUlSCG1DLvSjpe61OfmsjqX9A2b7gQ7703eR2/2wlwIVKO7cqZqHQ9XiU
         Ah08dLcDeJ5kaZDu5GVROxClMwBZYy/h7I4e6p+x3/zUotMwAldzjiAeGrB80oftSoqi
         3kJ7E7bQo7N/JZ3Y3ZpkaoFmqwuDhXaxMHNN5XoAubUrTSC9uLcZLaIKKkW5BSUCh/cG
         0Nmg==
X-Forwarded-Encrypted: i=1; AL+hErG2p3nUpRc3/C1mgLyw6WoO/qcGO9hUcn7r0Gk+as0Iwp0TD27Tvs7TvP69wPwskUHJm8trv0E=@lists.infradead.org
X-Gm-Message-State: AB4q+uEY6ko8+1gKD+/O015BlYe2N6dsxDrHXW8m4BuxxIme4KJCAfsk
	WxsIVQGEvSFJYQTL/SpXzoeYJ/ZqTtMX2QAkbbZMc6+9jGqCE/quPEUlvGpNXWuc4Z+ZpsHCjo/
	iDAmrpQ==
X-Gm-Gg: AZFdTZeLBb/C4eTkBufomZ2r2z7akghKImrp4T+H1VN9Bt6wNyl8DwNdDkgSTgF1yyp
	lu8ZrTPOwfTN9lGfWc7QOHyUA6oRKS+T4nI9v1n/Yj6a0gmnU/QMDk5tQyDQ7LR6Qjtp6S4MSQK
	DbNeAmo4kHDeJS149EjfwISX4wyv9FPaY+akdfgnDGEp1mYOvxBv43BzfGTMuHbu8MVhD2MjK0M
	rJgvzktzazBeh5rjWKJurKL4h7DJUEziE1yPcLp9vm92avZBd3HjVp5TWrGHilSurH6PSj88Q7+
	8AVT3QD5IzkSgI3G+W6DMKg2EgsywLkAl57G0ZUSQ93ggueCy5VpBJHhbMiYg3ZODNOinshRxDX
	Dhm1Ewq3xFLVWubJmKnD22bFaTurCqh5Iw1zWU0e6kA+Z1IYewBtko1Oy1xL2dCj+3ChBIKj+By
	qYHHVhsv84G1BLKkT2htFkUz/mKlW4I35LPNxj00mJdThgjqpV/mXulQV6iO9wo0Cr6oWO7+T5H
	zww72Pdh4r3LhvnO5NoF97nLkV1lOnJkgxFjtWrlIIBxg7t5Dv4Gn8OBKRkPb4zDq1gxoUWmbiR
	lC5dNFZhDCj4Tl0QU0FfImy2FzyqMcXXgmQKD+REkueIoflcQe9Zx6iE6jDyn8BHf98bEsN60bo
	ABsaESJ4eugn/4qJvVYbsy+FLJh2Qi7M1yrfxAU5ITnWv7wbq+xdeK2i7tbg17sFfs7aTM2kQaK
	q2t1zlZnRMPWAE6iX+ABe2f+x8hmhMw6hDil33aAtBWF0na8cnk8XrkgKDNhzO1tEVincLoxwz5
	tJdg0LDvKTkkjPpJFC2VUZ6ZePGSKKQ2zAUcbFN/DQL+EH+XQqWtsmQfSPRk5E1Q7+A4JPbzb2o
	vcNlGtolWtVX/Wqn2l2HEZdBV/TTGOfmpUWZdLvOzadTEYaMVlSoO0FBztdKb9OABwGsAI5+1nA
	=
X-Received: by 2002:a17:907:940f:b0:c56:5714:9b79 with SMTP id a640c23a62f3a-c59ea82bfd7mr930538566b.29.1798316211255;
        Sat, 26 Dec 2026 12:16:51 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec05sm633983366b.76.2026.12.26.12.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:16:50 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: lachlan.hodges@morsemicro.com, linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next RESEND 00/12] wifi: ath11k, ath12k: HTT statistics fixes
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:16:49 +0100
Message-ID: <20261224-01-1252289-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_121653_397373_AC128E2D 
X-CRM114-Status: UNSURE (   4.14  )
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

On Wed, 23 Dec 2026 13:26:50 +0100, Julius Bairaktaris wrote:
> Resent without changes.

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius

