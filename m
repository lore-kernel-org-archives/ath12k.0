Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA59F606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 14:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pc+80RxS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PUIvsU0X;
	dkim=pass (2048-bit key) header.d=morsemicro-com.20260707.gappssmtp.com header.i=@morsemicro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H29iyqZD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p23wKk9JYh3BoIuK+DQ5SpqDyPPIeLxF8G3Fs90AduQ=; b=Pc+80RxSE4wm1w3/BfbXTSChtP
	pUe4TeprKCTW7RcJQRaGdQSL639mnioadvI5W8C+7j3aPWB1z8KcM3go2TnPt+nwIj9LJJzlWdwhS
	QPPkxmJxPV4msFeqocyy1Uoh1Gin+Oj+u2gucc/P731cfbIYfmix15C42y9RksSMxR26MYIMTsToW
	Dm4g3KVIx0OdGQ6SBjODGmup8OkboiZ+YcOI3UhK9r6AKoBmfUNDNz8P4YJqjQkeczr8LyR0ANvBf
	zPlZ+ksjr+t/ikuTMbd2hWBqgSYDkp6TeLGo135JPnG1GarN3ysWawSVq8UZkINbRV6Ucw7NKDpRa
	I2bDlWuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN7D-0000000DbVo-15yn;
	Wed, 23 Dec 2026 14:14:51 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN7B-0000000DbVH-1HLM
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 14:14:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=p23wKk9JYh3BoIuK+DQ5SpqDyPPIeLxF8G3Fs90AduQ=; b=PUIvsU0XvmWSCZf01jGPqQF6xf
	Gwa5KL9kLzq1lSjNfs5dVyDwUIjpyTfXNNnRsm0HgIZafvuDoyc2JJjoc7+ltApnaLvqbmc2SDGdL
	FJ6tq9+8iiCquP08t7rQoTsAjMqhiSUGZPUSrdpaECVni9Fe/sJEjjqyrac50KZJi0aGI8JRSzPDN
	uUKpM520WYRAouldmF08w+zym+0z+T/OAi5Ehwh0DeAh6F/BtwjqZiGzbBplA5aV1Yjd1NecQgw/H
	7PMzlmhmYKvGLjsEqOczDnuOaCqLRj20PVm08S2NC+K/4LKZSXFdNTsf9MHVJr9TAlJBk+bbsSFZL
	2aHct0gw==;
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN78-0000000CKOt-15Hg
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 14:14:48 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-38aa699ce1cso3360114eec.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 06:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=morsemicro-com.20260707.gappssmtp.com; s=20260707; t=1798035283; x=1798640083; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p23wKk9JYh3BoIuK+DQ5SpqDyPPIeLxF8G3Fs90AduQ=;
        b=H29iyqZDtEnHnWKnwzCS5SSFO+YUKEpkwMu0NO9pk2gZzdpzX+QRCnKgaaHmfheDa3
         vsM9UzQKn/81rJ5xhKWZX86h9xggwFw3gk5ZA/K6KngwscY5+9UgSsh+rL9LhYwWoSZh
         8MiPSojH06Gt5cw5uhxRR1mnBzxCzmC3nACyFy2wE2pQw7eiYW7V8b1CR/922cNYs7wz
         qiUXaGjbU7VALjiGZCp/Qjx4uZ30Fce6E9tbI+jCaaUB+7AjpXdsBGF8FPajvwhnvkWf
         zLFOs5FaNpHlQr/Ju7TyL0wiynujYRzIckVVrca3quSHHpE0Jk5ySLFlDDxSjSLAGGSF
         yg/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035283; x=1798640083;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p23wKk9JYh3BoIuK+DQ5SpqDyPPIeLxF8G3Fs90AduQ=;
        b=lALTPOPIeCkDhgk7FNPpnhTD8dREwqaiwTDYs1k+1oeBen/m0hIJ8wKhLasypwe7AT
         C5hn4hLGW15h8q8zEeXYR6EVqXRnrbA/g9Dx+1v+cRbZqPEYdtP14+m5b89fzoATeMI9
         1EdIzV4GqItvtByoLjNyRUdEp0ThJsr9SdpMYY8KAGpl3DfX+0pcXiCROf0x1zeLSdJx
         LzuAEvoFRzAKfGfgnD2BiVUMl2C645oJ//z2V9YtoY8eLDLEpTfjzGyVwzgxxeWF0lO+
         /ksPeDDbSZICUkBgaBF2GeIi0h39DoZL3cCz1XAZG4+zYaKAaXvH9H1RsDAu36mn+Fid
         x22Q==
X-Forwarded-Encrypted: i=1; AL+hErGMz79NG1LXUwpNCz226oEkhi9OsNraDyExtnJUQ0hgP+3kEPYDyyQhEeZrzN6mvUqM+Lzl9T4=@lists.infradead.org
X-Gm-Message-State: AB4q+uEHdUyWuQYs122AM6CDY3ZPAjxQU6MtvYH6cVuPuyyePn/r9HGz
	luN9YKJZOxp7KLFC9Yg1PoxtLLJfRJ+Ffleeh3Fw4j6ebm+u+X9RVj/KYg5txtVaFuw=
X-Gm-Gg: AZFdTZenu71hsg/UieJBWzs9NkuTyXAf3CTDAJvQlXaIJqT4wIwAeAjK7OrbTHs/4f7
	hWDB0orqyk6jQcN7E25Ci3MqnOdm35EPC3W/XVk4Dx1bihyUGFZKMh1MMiGmZoP1OXNYUx5NKyk
	wKO8hGVh/i8B7SYP9lWsbcs7HpFyGDlH26mgKZf/vBtVBt3QsncT0BITYoGFUgX9f1w58I75Ztp
	NVR3yGNrC8JWotangoUhAJSmc9BVdDFeRlCNWdEMq/pEin6aapWr8JApTK0FpDqf0H6O7zwaMjf
	B1nGCBUVCFtfP6BMG8FR9WWXflARwwOKW9dhETYI9K0xv3A5Y91D+0SoO1n477CbeeW6p5eWqrz
	o34Q/JBIJnkgGaUUTBz/elHrYhnES30F00X/Ks5uaE8Msb2jUQfnQcjEQsUWsLjp6r/+eiu8gdA
	YA2IPcPB1OqWssh++FH2GRVM9QwD8pir/E8bbTH2DzfqPeQ5WJb1uJKVVPmIQLovWwahUf/1Jwf
	zW7ej1rPkbGS+rCmA7W1jR7KuhU6q6yEI+ropADcA73grRsY7TstjMSU2nkdcJ0GL3jHgCLwKan
	6L/QtI31kV5+J/U7LepyHgyA4FebYIeIBxjK1f9rYB8p/7oSD7HWY0iqhYEP9r0sCkmSdJ/3kQt
	NOtkYU5yY7vmcBQ==
X-Received: by 2002:a05:7300:818d:b0:387:51ce:d2df with SMTP id 5a478bee46e88-38b278fefc4mr8605480eec.26.1798035282994;
        Wed, 23 Dec 2026 06:14:42 -0800 (PST)
Received: from localhost ([60.227.218.91])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm42425351eec.27.2026.12.23.06.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:14:42 -0800 (PST)
Date: Thu, 24 Dec 2026 01:14:38 +1100
From: Lachlan Hodges <lachlan.hodges@morsemicro.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org, 
	ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Muna Sinada <quic_msinada@quicinc.com>, Sven Eckelmann <sven@narfation.org>, 
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>, Shashidhar Lakkavalli <slakkavalli@datto.com>, 
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>, Ramya Gnanasekar <quic_rgnanase@quicinc.com>, 
	Kalle Valo <kvalo@kernel.org>, Dinesh Karthikeyan <quic_dinek@quicinc.com>, 
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>, Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>, 
	Jouni Malinen <quic_jouni@quicinc.com>, Venkateswara Naralasetty <quic_vnaralas@quicinc.com>, 
	Roopni Devanathan <quic_rdevanat@quicinc.com>, Sidhanta Sahu <quic_sidhanta@quicinc.com>, 
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, Sriram R <sriram.ramachandran@oss.qualcomm.com>, 
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>, Goran Sustek <gsustek@gmail.com>, 
	John Crispin <john@phrozen.org>
Subject: Re: [PATCH ath-next RESEND 00/12] wifi: ath11k, ath12k: HTT
 statistics fixes
Message-ID: <p3szpysmmd2cwvlwzbb5s7tocpfvhsbotofcwddweou36qvq2e@rgymlhjewe5t>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_141446_574798_33CF3537 
X-CRM114-Status: UNSURE (   9.99  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.0 (/)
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Julius,

I can't speak for Jeff (or Johannes) but:

On Wed, Dec 23, 2026 at 01:26:50PM +0100, Julius Bairaktaris wrote:
> Resent without changes. The first cover letter had the Message-ID of
> another series, and patchwork split this one into single patches. Please
> ignore the first posting.

You currently have 264 pending patches on patchwork, and 150 > have been
sent in the last ~2 days. Not only that, but it's the end of the year
when people are taking time off and review time (which is already
precious) is even scarcer. I would suggest slowing down, nobody can
review at the rate you are posting and you are spamming the list
daily at this point.

lachlan

