Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6AB606A321
	for <ath12k@archiver.kernel.org>; Sat, 26 Dec 2026 20:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qzqhy7AS;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PPt7Z7w+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yDjuRBlXtNS/XIY75HKlAkupTbcr0kBmqIqwPmI2P5I=; b=Qzqhy7ASO19+uA
	N+YKy6jo1rBeYUaCV8l1RV7XQvzGlpIjZUzw7AoPpSva2ypfNqac1vLUIENPR7MIW8Ub2uYekSruV
	hrQX+5JBD/7BWR1rI9ZqWg807zER5+TwZhNEonwoQKOemrM8bGjTyR/27IK+ZnuXJoH2NLXtpWs7e
	2TSY0uASJmjxmbrW5sXmDU6K0u9vap5gE0lKSWnu0EBcmYZI26HUgjxecrZjqeKa4E1O5AkPIurjf
	TNuIoQlBBtmQLlqS4r4lftyj6i5IyQwc5EMH3uE84+WZIpQsKN1M1LHIYvMfVbqEUvkmLAJY7v/ZD
	iZrgD+WJWrjA5DDHrYYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYIP-00000000Acv-2GbP;
	Sat, 26 Dec 2026 20:23:17 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYIM-00000000AcA-3qlt
	for ath12k@lists.infradead.org;
	Sat, 26 Dec 2026 20:23:16 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c521de65d01so589839166b.1
        for <ath12k@lists.infradead.org>; Sat, 26 Dec 2026 12:23:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316593; x=1798921393; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDjuRBlXtNS/XIY75HKlAkupTbcr0kBmqIqwPmI2P5I=;
        b=PPt7Z7w+hxk/vkNUn/ZFpdjSWq9AtrHVPEaupDjwYcsP7cKl6EncPm5XIO7XiuTO8Q
         KrYUGmEnVstlGmm1EVF947LWwOTka9J4acBomcQ7pex9eTAQQI4uzuePI5xfpGtHOJ44
         Cg50kVxSGf/VqpXbUET4ck7S6rgoLoNLE1EWar9a3oUhjiZTmtOtO6vpWy0u0bUo/Rio
         hi257JkZPTg6tfmGsRFRAqFegPd21LRdFsmJchP9bT3OL8GjocTX8+ZqMon+Gn0xuzvb
         LZDUQahiBXp1q9yZREA+BSVTNeJftVUUyXdi5t2baky8i4F6g0wO3EAlLCwEAza8dA5P
         CcEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316593; x=1798921393;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yDjuRBlXtNS/XIY75HKlAkupTbcr0kBmqIqwPmI2P5I=;
        b=Nh4Hpq8nLoVKJUOUwv27KK1Y6ijQ4D8bQxWTTlFrSPITsxh5p7B/gXW+autSxWKhv/
         jy5WXafoL/qj1FBWKQtCYjWd/1CHkxFAqDF8GjYPAu2Ass9butPIzH4G8evAxC1cSo9z
         1jCSjfGeyDGHS55e255jdjGOqd7KqX77LOixWuacecm14nriCdwVuUL/nG5alA6Z40qC
         6ThKO/IsO8ZfuL/4Lf5hLeO07utgZuXQvDWDGW4MnnMdfk8wzZruD1DojQDQX+ThuYyg
         srREAxmflk+Az1HgEkoLJzk1m+rnX2KmuIRxnqxTa/pr2yIYQS5ZPjT+oHITK/SDMcZF
         VMog==
X-Forwarded-Encrypted: i=1; AL+hErF+5uB3no5rMLqY5F4c7ntPfUIiYLvsZ8VQBq9ciMWU3LdViUM9noz8vGFdIl19zHJCkDcptD4=@lists.infradead.org
X-Gm-Message-State: AB4q+uFfPdRHtWQjzav6xT+kN4KtLMglFDZ+42NF+qaovzE0qTeziR3E
	IjXv5rCwbSg5lMwVAy3lOlmpG46QUfehbAICTCGAdfVI1ROQccfivvCHPBjxdV95lvOI5MyBJPd
	hdi8=
X-Gm-Gg: AZFdTZfwksIX9znoMmovoPhJ1OuaKua7Se0Q6aU5jYpv2KKqN256nptS3uJ361kagOm
	Vzl/J263tSiyT+z7pG2wBy/GQgywIrxQo7bL7DmgtomDrLIGaFy7FWajb/VE1dPnSNcfgCLAuDh
	Mgc+naUPC9C9HPc+otEGEeDM6McBZz7zxrtrB8rgcn0N5BsNY5+aB3T/8FuR/rZ6zNN9x/mgla4
	xnwPfhXqFV42DgWr3BYk9vX+htIOFWO4fP7MIcoLRqE3RGuOyOSZgIiXF4qD2sjy6lz5rjYpKti
	BX9UoE2nOHpg99kHZ23GT8B+rLlBTlG9GPjukwmbwVxtLgb2hp0BnHb830XNYnjRmhUAmc5kdMZ
	FOL/JZDuUQrKj4fxduFqSsb5G8P9ef6NcVO4sRZKG7tO7Xi65BUNCHyMG+eLVMBjnYByGjfzh6E
	HsAYNPr1wbuwUCWMwJAcOmWEkap7dmkaG09LSg84+28BAgHV4tSCVyq3IlI2Bc6rcilQcQerDMd
	Z6osIazQXRns9KoZ6yz9l40WCPdHhK0TcGTcddR9EshHC4eCW2gDuQtIn+fpYzHGls4YD1R14rc
	gBlIgmsMaJQb6jPOedUQVpdZQjuycodsI8TI9RYxLxTI1GpEviPZvJSsP95O7KwZXsGe/bHeaM7
	iPYfpptSVyr8zntNnO0gbinv8170dCmeTWXHmmy+C3uyGK25gEtuYn8IyMClXdU8b0ySVtgyShL
	hs11G2UJfLDDEsuZbI37LxyZMK5fzFaVGKfyIWnsBSXTAPbI3VL+bOYgnAywcPFtoKWbB17ojK7
	udsuwOibXiNeSDtgppebsxoDejyrz7nG3siE0Mu+xv5/47Pl1ykj9FvGJB6O6j26VVDt5gvv1bf
	OyEKO53F113XTiIS7DE/ZxYojDfmvR7g7ijNoPNrGLQQwVk8VoqAk9Gynca0PsAyOv6yYkC/qDg
	=
X-Received: by 2002:a17:907:c21:b0:c55:4202:ade0 with SMTP id a640c23a62f3a-c59ea804db0mr929427266b.8.1798316593059;
        Sat, 26 Dec 2026 12:23:13 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f797sm642302566b.7.2026.12.26.12.23.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:23:12 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/6] wifi: ath11k, ath12k: capability fixes
In-Reply-To: <cover.1798010039.git.julius@bairaktaris.de>
References: <cover.1798010039.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:23:12 +0100
Message-ID: <20261224-03-1252276-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_122315_011926_935499CE 
X-CRM114-Status: UNSURE (   4.09  )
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

On Wed, 23 Dec 2026 13:21:32 +0100, Julius Bairaktaris wrote:
> ath11k and ath12k announce some capabilities wrong: the number of streams [...]

I withdraw this series. Too many of my patches are pending. The fixes
will come back as part of one bundle.

Julius

