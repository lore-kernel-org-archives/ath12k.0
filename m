Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0723606A681
	for <ath12k@archiver.kernel.org>; Sat, 26 Dec 2026 20:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SwdmJC2M;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=myFDLpZo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=weyn8IhK3XTA0tJqXcd/ag4K4unNq3N2AFOxDE+gq9A=; b=SwdmJC2MBR0TPH
	fupxln1VGEXGYX5wY7X6A1GwOvf8dc0oTNLtGHUguOPuDNAqlUZX0+tShFyI8W8LrN2F5YSW2w0A+
	9uZDeRWf2Kw1H8OBBI8o+fmsXeTHpWvlsqsNfDk6QTcuS/FNC4yD0oH+AxgU3cf8xreWRU9Lgd6ol
	JjvuB06lchI+tfDUC7biV3PgMdFx4uVBnMeLL4vX2japFqepcHXm4V1fWVW/N+8XaYhHPzSNqsgdW
	sc0IXv65nuHxsu8UPUqIwqoH1XEZfqEy6N7CdKKNN/l82tsRuqhib/Ya+6y5jos3DP+AqnZkjVJgp
	pw8+Gklhw+yswyjxwrTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYLS-00000000B5T-01D6;
	Sat, 26 Dec 2026 20:26:26 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYLP-00000000B4e-2IYc
	for ath12k@lists.infradead.org;
	Sat, 26 Dec 2026 20:26:24 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c59a3761303so651866566b.3
        for <ath12k@lists.infradead.org>; Sat, 26 Dec 2026 12:26:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316782; x=1798921582; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=weyn8IhK3XTA0tJqXcd/ag4K4unNq3N2AFOxDE+gq9A=;
        b=myFDLpZoDBaSBG2FVVRNT0dh1ODSau5rEAt9ElubwTyq84GUPxtg4EirnoPNmewkfN
         3TuPJXATkCO77qY3BUZpsxzXsYOESOf3ajYFIW4MdHW0vp/Zua0lEdi0JmSwJJqAkxVP
         JvIQoSg3uGX1k3SAE1zlPYhqAubmYyZxTI52xxCl6KIxF/RvPAEErTlUmWXGDGBNY1Xm
         vydtcVDyk/L6mQKNQpXhF3OMKDnJ2WFIVruB4Kv+lITAd+YTp2V/n2ywgMfS0pOf/31i
         rwmOq/Z37IJX1Sukn3lHvKUonbccmKGns+7k0tF0gvVL4tZqxPi/cjSFbrlPSKBD7q/L
         jyDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316782; x=1798921582;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=weyn8IhK3XTA0tJqXcd/ag4K4unNq3N2AFOxDE+gq9A=;
        b=bMyvtZUQwaj4sojfyHg75TOuuQagXyOfZ1zC7DhxCgJQEIZJ27AcCUKXBBO/5d3Kji
         OUI/6s5e+CzTU8KDEH27V9lvlj19bv1/DwXdRdtnlu1rK79TORi17MdOrwWMAt7yRBZY
         Q+uv36IUDXWA5Q9S93jI1tvUFhrVrn1C//pyStFfWxWZ5vLPU8TCq87Ci6703DyyCzB7
         rFgwxA+ANMDuPtIw9hekN5XyDCQVQOokQ7Bx0t8N6PmRDfMVxcLzt+NQ7pxKxfz+HcQi
         HlSca0U4ROvNwiR9DoG1g7Zr8f5c+CRIVKDXJqA7A5ZQQoB1vC2lrLYuErGz4gc89+nx
         L7Gg==
X-Forwarded-Encrypted: i=1; AL+hErFHaMwXydlvDdO7BOtewCqhX4uigAGJgbC+IaQ4sfH1xwe1ZDAd05suOyv6fx4LUnT1S1erhwc=@lists.infradead.org
X-Gm-Message-State: AB4q+uEligUiBhPbk+M6gGlmJsu9YKiGaXQwzkd1mL6rsR6u6dBrSn7D
	9wGkHSd/jGqXOnLUObLiDGjJpe7F4SQQYl13buV+8wnV8ZXV6CnEsqONvtiDPvmPObjHigAneNI
	5OI0=
X-Gm-Gg: AZFdTZf24b86SaqZWYp29MzcIYlVNh38K96VYNFYyzzkOVWiMsHbYvbxXfowLtm9pkX
	IsTcXRk/yqCP/+6sedhkR9AUS1xW1wvA71w2J8lod/MX0KdVzGK5DgFH1Kvotz3CuSlC5xxmHba
	5qI+vXvcCktLR+5qtBhnrezjrh2u8j/bxv2V5hciEXXQGzh4oCLEf89SXS6FX74KB8f5N3OhbZ0
	VruJrLyd19jCGWQC/1a394pEr5C/+tmzbGmn67xZGAUhdu2LwP0PuB+GdevJu8pbsfvF968do6Z
	cxxEQni5bheQm0NwczGzySzJvVum8WefsQhCNiLPJxO2jt4m8IKeZgGya5xjRr9oyOgwBc4TfAf
	j8HGoGUFFc3FyFlGRwkAQCQOoAnkxyG43NmgOqsvVLtTzj6TfwHBioNmwD4unqVpTVKUMwq/qMD
	eJY/Ab0s3x5JP8xGOCerCPkbWW9BPQ56aLt/ZKJ8s3tgzeIefcohhmLYsa3BYLCBykCwVyt+MBA
	LuoraXj1OOFsaFEFTLGOcUwZyU49nNJ/nsTa8ieSPSE1JA8TxCrPL77sXhCITf2q6qKYbnEZqCC
	oCUDq2cYMwMU0HUkIU9ggaYxusqJxKK02QgRdK/jnAdfzP1e+yU7b9sA1KixtDpsABVTulvfsv9
	tZj4JWRwz/7kn/1ze6XqhDve4MPrHFy7bYj4GCgOo0kRk7atswjtZXkUuZuPgx7CwyZ2znh3aBE
	aCypBhq6EdOv4Qe4a9rxap26Aa5VsbNfbyqLV1n6xtUAdbnM4Dm5d18TlJipeBn6SZSemC0PgNu
	yDDkj27ctFAFf9NgOGS/ODruiYmf+wIqONTAqxXrNCBCPJiN9lnJLJI/ABQXXPQo6ovhI6PNCAG
	cwnqE7eSL2cCpJ6gNtPe6PAtnkiOXfCaf0u2+clq3LsdlB+WxVzifxTO+3So6oyCvk8ZWr704yY
	=
X-Received: by 2002:a17:906:478c:b0:c56:b12c:c538 with SMTP id a640c23a62f3a-c59ea81a87amr965544866b.29.1798316781607;
        Sat, 26 Dec 2026 12:26:21 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c8eb6sm628778466b.22.2026.12.26.12.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:26:21 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/5] wifi: ath11k, ath12k: RX fixes, part 2
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:26:20 +0100
Message-ID: <20261224-04-1251956-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_122623_597185_3C352C2C 
X-CRM114-Status: UNSURE (   4.46  )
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

On Wed, 23 Dec 2026 07:37:34 +0100, Julius Bairaktaris wrote:
> These are RX fixes for ath11k and ath12k on top of "wifi: ath11k, [...]

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius

