Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42528606A31D
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 13:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w26pHboQ;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=C3eSLYbp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=; b=w26pHboQkI7EU+
	8sUmWUjqh+sTubgzARBcNt0rgVEe3Vo8kwI3lu7LEMCsgGakaaxyiBd1XN+fTuYaxTs6ticitNdzc
	1MM/35eEi7c7sYOkMu0Yq16XVEi7qIUILY1GbK5qGiMPpCpIeMBc+BHyIZUG8c5tGTKLU+KXNZ5tr
	z7FCbo4Toz6EgkFU9ZG04+BgFF8Dnj+TwozXED1yd5G/s3SSfcqkazKj5fc88Nw3NvqS1rnERpUc3
	QFeDiiQ3TZuSVLWgGdrXQrF2STeDzUmJtkycwQWrDKoEXwC92iheNw8C4QpMtOykLZ7j4CQ8naGJ+
	6L9wb+lhyY8LesTfNq+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbe4v-0000000FE9z-2mZa;
	Thu, 10 Dec 2026 13:20:57 +0000
Received: from mail-oa1-x35.google.com ([2001:4860:4864:20::35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbe4r-0000000FE9R-3hiy
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 13:20:55 +0000
Received: by mail-oa1-x35.google.com with SMTP id 586e51a60fabf-4d3dc583029so393001fac.0
        for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 05:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796908852; x=1797513652; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
        b=C3eSLYbpuRBSAhJYsFVaTP9MetJdny2dJOMaQ61CBoOm4SuVgfKytqlEw/hlpdXfzQ
         JA99KURCpC1CJc9vS66MrOBtOwyIli9HIPr+ofPAct1R2Z5aAYBUpt0BXYU1PmGeGYsP
         cLpJJsNwlqwxATuYMDdkx7zM8pBCiNqkqlcsVXaZZMLr0Ftx4SEK4esZPNdtsYdz3Qsp
         xfZeAvOS1Lf8NAbBejjRECqN+lrzDrqk9QqzfWmBTTclj/AvlGbhg4mRKJxyuiZND1gJ
         YCZJzJYfwEI14tj1Th2+emEKOulFm48UgsfRYxX0ffn0tbJAlGotKg16u0N+7olcKVJD
         jK5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908852; x=1797513652;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eDMeIGuZMd0vTHakhoBcZ2Uauv11CfWp4sCnKN7BH4k=;
        b=TeseoQv1KUg2nt8yGxCxNRm5rPgVHxr8hzn9FoL7HzDd24Dzy8qbLbNWfNG4OZ/O7H
         mN1YbXg1010wzy8IJI+Rd4loEK3Q/bTrqbDJ+XdGHA0L6gnU3MYtUAgiHCSavJGWNIdH
         57w4hunIrd9gfrlzazw2KPjAik6ci4+MUo133btU54jvITP/M1pgJ4A/GWqRapQyr2AW
         rdl3v3F1QYQXy5Rki0jLIQ5YnCx62ZJJ8MsiAhP+GNcBU8LMYkiNB+r4wLE2RLdY7kJR
         DREpnIwC/VQAjcUTD5RZsTctEFeTcZ0aAqBcRLZC/bPnBp2IXq3XYVpvtXzLtV1Eta2g
         24gQ==
X-Forwarded-Encrypted: i=1; AL+hErEHmAsP8wlAuFl3QUSx4FuaCwR67PJBMPDyLpHUfj3jlGqVfwEfK715Db0chDd2lg0TxuJJAgk=@lists.infradead.org
X-Gm-Message-State: APuU4Z8a3nscyiV0xDAg1BPAE7XkDjMilIwBvBG4HKPV3gTJZ0EUiy5H
	OAsOVA7jro6jxlHGGVGpxDyb4S+41xpS0xtdMEwRUe3XWbieGQHoYEwq3lXGSemhqj8=
X-Gm-Gg: AZFdTZfpXNVgYi6duo7rpGr6cMiMIvUn6K6bnaIFpLubSBYTYI2zqr8dw9VI8QnJCVZ
	sMJH3r+VTCCmjRQ3cHnC6zU+oH4k60zwn97DqmSgRnNU0maLTUfvqzDG/z/DIExfGT+sUsdjWrl
	jlyj3Lfh3mCIqgjWJQZMXzZDsNQn6YIDL7f08IEhncGexqLpaA2wyhClPZ2+0QFLppN/OfTTH3J
	E5JIZ9/KynIpEmuBtbce4bLDSuNgyQIoOmZ3EzO1OkhoO9PhBzGWcmr9QSKUZ1TuxjaH8XMCCJA
	4d88fradnvgaiydPlB7WOpgWDN7oPJGQS0CgA/whfNrcMZvu6hF6j/ks+c8hKm+U2dKWIrpmSJk
	XRF974tkrfil7hRkq0TVtl7DeoQCF1Qgu+2T/xVouw7EIya29fn+gvWaDjDj2ahVfPz4ezVw6I4
	UC1uGKw9IcXlCHGAFkU/FnvFx8QNdLn77xouSoyoa3hD+FteL1AOsbVXwX/VnuFsij/NYseUwEZ
	6ABHFk3aDIUysjIt0lWL55xs6q+6LDclkOv0o89JRubNRUXq2uegHeW+emFkyd14A0pF1iKufTb
	IwMxxENlwqC/ayymVKTCNRmp1XdySi3/
X-Received: by 2002:a05:6808:50ac:b0:577:28d8:2882 with SMTP id 5614622812f47-57f93ebeb7amr4976363b6e.48.1796908852392;
        Thu, 10 Dec 2026 05:20:52 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c064da7esm4302799fac.9.2026.12.10.05.20.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 05:20:52 -0800 (PST)
Message-ID: <9025bd05-1f54-4f6d-a1a4-561c947e8201@riscstar.com>
Date: Thu, 10 Dec 2026 07:20:49 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/9] firmware: qcom: pas: add qcom_pas_context_init()
 for pre-allocated context
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>, Mauro Carvalho Chehab
 <mchehab@kernel.org>, Alex Elder <elder@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Jeff Johnson <jjohnson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_052053_938846_1B6E4767 
X-CRM114-Status: UNSURE (   4.74  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 1:24 PM, Mukesh Ojha wrote:
> Signed-off-by: Alex Elder<elder@riscstar.com>

https://lore.kernel.org/all/bbadc472-655f-442f-86fd-9d56ff84abfc@ieee.org/

I wrote the wrong thing here.  Please change this to:

Reviewed-by: Alex Elder <elder@riscstar.com>

