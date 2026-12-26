Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9E4606A320
	for <ath12k@archiver.kernel.org>; Sat, 26 Dec 2026 20:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1/M5R+ye;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CDeEWVYO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Content-Type:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z32TQodbOATRKadeoJ6PGa3397MkX8BLOdvsI0Wmv4o=; b=1/M5R+yenplqYo
	ZXXasAgnMWtqhS0UY8HOYMOSR846iuTAxnpkiK/DdVuxw1kw2pwtauNnPdkYCTk5Jvqh5buh8C61u
	kTrj0MffbGtsiyF1sq7VgAJqw1EmCu6/oBxHD4+CNCHMDPlVE6knh2gd6T4thjAZqM2KETWS3Bj/H
	4FBk+lBj6EWDXZgA+WD5M/KPmI9pjo9BP0ptVCcU5n8ncfxiaHMWHvsBV+QPa/E3DQIWB9a2Y/mPr
	DAKK2DXxXN+LEXm+He9EnlYAxfbBri83X2JboUi14SJKgRXAyIEyVoH5RBHS716in2xzweSjHWTog
	mdP5TJ8wd4pBuCdbiWlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYdu-00000000CXb-1NQ6;
	Sat, 26 Dec 2026 20:45:30 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhYdq-00000000CWc-1Jic
	for ath12k@lists.infradead.org;
	Sat, 26 Dec 2026 20:45:28 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c59a1620ef2so700558566b.1
        for <ath12k@lists.infradead.org>; Sat, 26 Dec 2026 12:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798317924; x=1798922724; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z32TQodbOATRKadeoJ6PGa3397MkX8BLOdvsI0Wmv4o=;
        b=CDeEWVYO9rx0MwWkCaCQguPtBmNyUgr6SjDChsCZ+5bGQQE0jzZUTc6VdTwg5KUJCv
         Ahvr9zoK0ufRfyt93+Qzhx9Z2Y5j87XBeDHb3iRBuLS4X6Ujeuz34UIJ94RNJxwUk28k
         VLha96So4RUt9JTdJXhXXra/9smx+NhvmONcscxvn9xJh4KfS4haTFhzNphp1RVgu9tC
         Eq+A4VPR8aHFMz6juqgORbypmCjX9BpJ85JsiaW2E+PPt9ZTDIojuuvnVnSwZH0bxVGw
         phsdjRoo1Iz+Pk8u30HIWDKYdkVdaaf3dXI/EIhBjwy51rLnt8j+HdH20cJb5LMh2k4w
         a2Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317924; x=1798922724;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z32TQodbOATRKadeoJ6PGa3397MkX8BLOdvsI0Wmv4o=;
        b=K817N2z3APdkBZgUCdfQGgeNsCzWiG/zdrTvxP8YT5vaHdF1QDCOy1j/+aGk5tpeil
         skKBUx8teGi1zknLc7VMMRnSWQn79jSx+z/zmJFr/xdcA3Sl9nwwXj7JDVg6jes3bApL
         hzP5/w7AFCqrqZ4M4u+yQz/UucUSvpcpld1ujyp7e87vh0b2gFOYUezh8NXENRQpBGjF
         BpzshMR/isIL3G2Nr39nwl63YHxHg9uCtgrYMbkMqXvvi9nIqpC/9fPhvR2AywIf0/OC
         c91Pg3Fl/NmAji7T64dHpEixXzg+7Y6hV+hzRzHI47xD9aRrVmScPaAbIEZwRxqo94bQ
         EazA==
X-Forwarded-Encrypted: i=1; AL+hErH6e/Q8I1xO50vauU6hhIB4lzumLV+Xu0BOztzypw7AJbM8IvgILscHyRLjvL7LEV8YtNZ0jAU=@lists.infradead.org
X-Gm-Message-State: AB4q+uFrLOJxQvO2a+oWfWbW6HqOTxgyy2nBPT+alZc6MVORzs3gxlDZ
	ptK9a7yBSNR0VivjP0nxdx+pyVuogJ0l9YNXDCPHoxnIAP7AfBtfdHaRVqq49LpeHQ==
X-Gm-Gg: AZFdTZdecZXWYUWaZPohbmHQnDLLsUH6K5BBHvgoADjxiUPjads4MT3eOVrSYaH+6Pd
	UODPJ9bZp34Iq2akwGH6GoOit6TDOTpT7TpS8WL/2/GP+v+5+1q0SoIbw7gI9WK/MmFztDyJdOi
	j+AKxWQ9yI1y77rFbs3L11zHSmd6XDaZuqZ1rHWw0Zb+PDomlwPPOZk6KY1NgCcft4Ct0opJ0bU
	kUKdt47Z59ladJdGzystH9l8Hy95JQkr1IogNVZP/DX/nydIzg+Rgv/7IAFVb3Msx/aUEfFfco+
	3Y0ZXyq0VO4YOujfQ+OoJ6J2jY7wJI64LDNcPAuIAgXSHb8lFI4SMurYeGdC1sSd8nmTU3Xu9Mf
	/S7yWVXrO6GPrsfLPYFHKsXBZmv76t+U0WisqcQkqvNFsY2bPk3SWceK6Xtkrbr83HQyTiKd8+V
	IJgIqg5699puj7QNA3y+XQpbpmKWyhflWU0swuEjKYh8SMPT7meprL5XdypdGtph3KUNYspf9Xr
	R6Pf0hFYVXuRMSc+1qMOuzWw0CKEIK0ecTqrNRu3pht7a8vqL7fmYIEElBA8dxcHky6lNe+GawB
	o8TuKITw56Zq7L0Ug/KbCCwpJSAU5M7pNs0kDNC7j2fi6efIUyy0mcycf2XlN7XXMIsrU1iHs8o
	Xt6iQ+vZ9My+ABmDV2qcET/rVjUiExhFVLM8IlvH03XjHwjyixz4UJ+nZpfaBdid2J9khS+rwep
	+PrhMWUKhtCrB9s5RmGZzCINn+lJVV4MVBUcNv0zQbp9nRhQMg2aJSktidvsTrIg06jZU/mZ4Wa
	/62KOcAfrCHyUexQ2nuAa83FET/CEXCCaJ3v4T4ykkSzNBp4HcSPixYPiedBB/f965ORNZOpNhC
	/kHiFlwlrpIQetrNStVh0YKMzNo1aItzVNpULnrt2zz+xViiuD3osHrmxlfACAgPO1SV1lSyfjw
	=
X-Received: by 2002:a17:907:608d:b0:c26:1648:a062 with SMTP id a640c23a62f3a-c59ea80eb73mr957747466b.29.1798317924304;
        Sat, 26 Dec 2026 12:45:24 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm612306466b.80.2026.12.26.12.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:45:23 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next v2 00/15] wifi: ath11k/ath12k: reset and teardown fixes
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:45:22 +0100
Message-ID: <20261224-11-1248681-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_124526_386016_1F36D5CB 
X-CRM114-Status: UNSURE (   5.29  )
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

On Sat, 19 Dec 2026 06:59:41 +0100, Julius Bairaktaris wrote:
> Reset and teardown fixes for ath11k, mostly for PCI devices and [...]

I withdraw v2. I am rebuilding the series on the order that ath12k uses
for reset and teardown.

Julius

