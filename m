Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD029606A322
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 23:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KS8Rh8FJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zf7i1wyl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KUH79DGm1bL9MjHU1o4qpyMyUrCe9Koaa+r2I0coQFQ=; b=KS8Rh8FJ1kvgVnr8BWbK/yAoHE
	/OhF0aaiseHA/EbzX7bk+XG5sbyq5qkAFMljEB+gNdzHSNHrDOc6dtrYlJy23Gi/S3W9P1ITuxr/+
	gYsGaq0gEds9MZ2aAXfHhW24YWRQbJhHjGbwTLdfOo7HZOmZ4Uduh/XmRDKv+fvG3TRU4NVLqcMkO
	qlSkgCFx5GZu4ZkXU5CaOb6tCT+Q6sOCo/gMMmJzuMjN1m4xGtAZaKrTEMTEqQIJ/uDfjO/bt/aQ6
	PDE7klXQPMoukyoltnniaYSxRNtVF02MvgKgUNOYQZ1XBJhDkwhOyHcL45XCNnm+DUfxb0qTz4ran
	W0KIiSFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtql-0000000D0OS-3St3;
	Wed, 02 Dec 2026 23:34:59 +0000
Received: from mail-vk1-xa30.google.com ([2607:f8b0:4864:20::a30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtqi-0000000D0No-2r71
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 23:34:58 +0000
Received: by mail-vk1-xa30.google.com with SMTP id 71dfb90a1353d-5ee3e658c72so7397307e0c.1
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 15:34:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796254495; cv=none;
        d=google.com; s=arc-20260327;
        b=YcU2BpaDWxunJ28CSoCFZ+bDLEBkGND15qKIIeYUniaDz4gJgckmdns7rdk9wgjBvf
         i3WNI8Ys/55b46tg5er1gcQ/OVbhI9n1CtPahY4E3K978DLlLzFsRYaB5Jchw7ZrI4je
         wgNEoaA//umV94wx2tua1+8lhF4NDaoaCa6eDgfiDyw7Pu1iW5cZbLxSEzxk7S8ET7UX
         IxoTmaU6YQqVuctZu7Bt+9y5Pri/25h1feki5sWIRfS2Vopcu4v0IV2j5N6WVd509YY/
         MXPo6+DvW0Q6hM3HcmsaJ3T3KIDgQPx6M/sSi6OJ1UXvrfMMA1XrLLYTqNsm7sm4sYzT
         x57w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KUH79DGm1bL9MjHU1o4qpyMyUrCe9Koaa+r2I0coQFQ=;
        fh=YIdNAjCMA0hAkksoN5NEEQ9hBiET17pZB8uNjXUtH5s=;
        b=WEyCbyaH6ZUwLZn8lzlVRQjgtr1ocw162v5AmIZQyM+uaU2BIlfKLv3bK9vefsL0Ub
         kmLuo8cfuB0m0yn+CxSBnQ4Wmsk/3Of6Kk3+kjcBRS+mjJTHJSC1vWX8Hd2L3ex/QVAE
         o/Y5KYiojQgjgA1k6opZpTZbMG7kwQi2rQBTws19Bjdy2BHfMKsfrZxGaVAC+FmhRaTs
         a0A1/yaPhZQ0ZYvgOfS2hRTw/gk3o6iuoi/JxOKz1g1oChe5FuFY46FvE6hmBSNJYOra
         TNnYvNPI6l5DAkgde0Y1iDmaG76sTf3UjCpZvZfeH+UJIYuyEpRj6WYHdvOqnb6Prwvz
         bZOg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796254495; x=1796859295; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KUH79DGm1bL9MjHU1o4qpyMyUrCe9Koaa+r2I0coQFQ=;
        b=zf7i1wylBbiC8lCtK+V/WoDxgSVb3jxvnddhrlvwOyLD99KLqMaECqJVj8B8jazUbK
         isjXV93aARK+TVHWlYMFzHZ1Vu7Zkktj0KrzBuxJ2BWm042eAzi/8GNdm6l5yo6fFlna
         sk+emrXrufLC4AZGIlmLoRN1hZTaBN7QxoGk+ZykZ057zIZRkaTprEhjsd82BMizP/HT
         /fS10TDewG+/9DZ3r8fLhCdPhTLm/N9WN5GtquNjeEHFb2dGhcqGdMgL+GuTOqAzUcwP
         dLGy2dtvJJRszKiHpDx/Xl993Y0ad/phSLMgo491y6sWNGlzqCDXJE6ROHwqmm7PxKZN
         fgVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254495; x=1796859295;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KUH79DGm1bL9MjHU1o4qpyMyUrCe9Koaa+r2I0coQFQ=;
        b=RHAvFwieaxkzVhP0pLJz1F6pwlP/gw8SiE5EmN7pvGCuK222+SwKu17dZbDn9Vmayu
         Jl70vzzeEwf/eBlfgInKjj0ny7U9RFHXqZvzh1rxfYElXvhyXcWdS2rRF03CboRSU0mK
         OLFhefnXC9pARma9//89U7cJeMWDn9dE7Iz2JU7T9Ahc0WFbH681c+bpk+0hrbJstbGy
         qEAs/WNOnDKrZZA/u+vBJzCui0GjPNXBllEJtJiWUnJ6VVkS/b0KlEgzeFHGhgGrIdlX
         JC+/11xblF+tW7lkhuLjqZQnCuLa4S8vMju+LXQ8udxWqOOrONYf6NkK6eH2DU2dLn3Z
         vtCQ==
X-Forwarded-Encrypted: i=1; AL+hErHcYSx4fvCT8ehmp2cEl0mgcdPs73SIhupe86UZ5+tNiQBkqflXekOunw9acPjuBmgydNS562Q=@lists.infradead.org
X-Gm-Message-State: APuU4Z9sn8GkX5ZQtnOqIBIm+V5GIxTqFZJ9nh8vphbdSLzRvrANgZt+
	K1bi/O5ZTCJ053vhfu1a44Wto0IdbynrcqFnMBv7+r+vJg8xaDxupZTXojYWqLbA45B1M3xHGsy
	NZV6zMKhX7xRDGuVL2QZJqTbOJrTxX4M=
X-Gm-Gg: AZFdTZf1tr/wJv7fYWF/hm4CU4AzUerlOGwijATr2ObFkg/E71SGh3/5QZB03dONrth
	oIaz+PHIrm4N0lgxhanC4NdRZMA5IwSCaLxgtBWRQJsrIuRMg41Uk4v/ms5anu+iA3zQzg5Db7i
	Yk14FSR0mL6iYTtmVHMOMoe0zEWT/5rcr0V4vXjx2P0ImLFYA1ZzN581FyZ+CGwzclP7rV0DjQP
	5h0MZZHrljEaYVMw6Ca4mS3P3ZivvRIe5pF0bCt/rBmiue/rsGmh/3COejvod05yFgrMuXtQYqR
	wzwrjdrDXlAcpLSexmEWL1/p8s/vr8KgTP7nriDt1pNgY+oXF+g/FiM29b/b0IBII/Fj7g7dzdq
	mN+hTStnvdPVtFpD2sKSoV4VbhmJQsdkpeeYh2lCHeMfAauc4TXIXURywFtwEXLTjoCu9QxrsK+
	Hquisgl0m3ehFpbCovNA==
X-Received: by 2002:a05:6122:1823:b0:5ec:3e18:a8fa with SMTP id
 71dfb90a1353d-5ee8af737e8mr30541405e0c.20.1796254494861; Wed, 02 Dec 2026
 15:34:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Christopher Griffin <christophergriffin05@gmail.com>
Date: Wed, 2 Dec 2026 17:34:44 -0600
X-Gm-Features: Aa3M54qTptSAwpDj1gFVTGiYJr63_iiM3XYmc32XLNglWTnzmm2VBRHdtmN3L9w
Message-ID: <CAKobHXAUZmEwOqNe8hjt34aXfTrqw4n9xBgYJ46JvgcVVQCZ0A@mail.gmail.com>
Subject: Re: [PATCH ath-next 0/6] wifi: ath12k: fix MLO capability
 advertisement and peer association
To: hangtian.zhu@oss.qualcomm.com
Cc: Jeff Johnson <jjohnson@kernel.org>, Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>, ath12k@lists.infradead.org, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Bad-Reply: 'Re:' in Subject but no References or In-Reply-To headers
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_153456_725580_0D46580A 
X-CRM114-Status: UNSURE (   8.22  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hangtian,

I tested the series on QCN9274 as a non-AP MLD across chips, which may
be useful since the posted tests are on WCN7850.

Setup: an IPQ9574 access point (Arista C-460) with three QCN9274 hw2.0
cards on PCIe, joined into one hardware group by a WSI ring in the
device tree, so one wiphy with 2.4, 5 and 6 GHz radios. I applied all
six patches to the ath12k in OpenWrt's backports 7.2 (Linux 6.18.60).
Only one hunk did not apply: the wifi7/hw.c hunk of 2/6 for a hw_params
entry that tree does not have. QCN9274 hw2.0 gets
mlo_max_simul_links_by_num_radios = true. The station was an MLD on the
5 GHz and 6 GHz radios (two chips), associated to a third-party Wi-Fi 7
AP MLD over OWE.

Results:

- Advertisement. In the Association Request's Basic Multi-Link element,
the unpatched driver sends MLD Capabilities 0x0000 and no EML
Capabilities. With the series it sends MLD Capabilities 0x0022 (max
simultaneous links 2, from the three radios) and EML Capabilities
0x406b (EMLSR supported). Writing 0 to mlo_max_simultaneous_links
and eml_capa_present takes effect on the next association: MLD
Capabilities 0x0020, no EML. The AP lists the station as STR and
EMLSR capable with the defaults, and as neither with 0/0.

- Throughput, iperf3 TCP, 4 streams, 30 s, both links at 160 MHz. In
the same boot with the same driver, changing only the debugfs values,
uplink was 2.15 and 2.16 Gbit/s with the defaults (two runs) and
1.75 Gbit/s with 0/0. The unpatched driver gave 1.83 Gbit/s in an
earlier boot. Downlink was about the same in all cases: 2.1 to 2.3
Gbit/s average, about 2.5 Gbit/s steady. The AP split its downlink
across both links whatever we advertised, so I read the uplink gain
as coming from 4/6's peer-assoc link counts. With 6 GHz at 320 MHz
and 5 GHz at 160 MHz: 2.50 Gbit/s up and 2.54 down (2.7 to 2.8
steady).

- Stability. Module reload over the running driver, six associations,
eight 30 s runs: no WARN, no oops, no ath12k error.

Side note, not about this series: with the station split over two
chips, device_dp_stats counts "Frame OOR" on both chips during downlink
runs (805 to 3,394 per 30 s run with the series; about 12,900 in one
unpatched run). TCP retransmits follow it. I have not looked further
yet.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

Tested-by: Christopher Griffin <christophergriffin05@gmail.com>

The test runs and this report were done with Claude, an AI coding
assistant, on my hardware.

Thanks,
Christopher

