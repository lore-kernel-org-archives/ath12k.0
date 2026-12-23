Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C258606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 13:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AT/RYCSR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=LBjtVaZ0;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=GGOGXx7W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=s0RSrTdrIaLMnDHJFNiSJgUkUsya2ceW5HvSe7AcVZQ=; b=AT/RYCSRE415GNUEIj07MRvtgQ
	JFeq/jiCl/3lBVa1GMtNeUZDQU92kQ5NcBuLPVnoD3vqodEVkytmJ//Xo8uOT3Z7arSiITJX4YWED
	WbWznghjdW++KIz6AbkWkbk3VFUYUZRWJ6rbIL6sX6mcKdUtnEr0QPstRd5hfOBwXIsFywltO38d7
	Im2GZUaF0we4QaZBwsZFWiVU+JW9dFmwgPyHI1UTy1faIx4X6FTSgnfKifDLYS4STbHYQh2ujzVAL
	R8mL03gcMIvY180VEodDvkIrvMB5JHFcQytpyJJY1sXtbvA6PpzrwtXqFIYsuoYTnI9WHXziBQOc6
	29DR8PPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMak-0000000DYit-31Bf;
	Wed, 23 Dec 2026 13:41:18 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMai-0000000DYiV-26UG
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:41:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=s0RSrTdrIaLMnDHJFNiSJgUkUsya2ceW5HvSe7AcVZQ=; b=LBjtVaZ0N0BonMB0lwBiu9WMEI
	nEAo7Spim86maHO1V+v0QCxhh7joYGxyaD8GCTk4HTDJOcbmn3xRZAGg2U3s60h4CR7B+rHghiTct
	H5UZUrcHeV7oxFzjNNizjJqel7BQI5dIf5eORXfDZyBNJAiadOT3gapN5xfm4iJITVeOtj7BLiUtO
	9OsLlBA+NJt80+8H4sZ2k6Qw5FWLxWQl30l+rFv7kvKWZu0QqtgxXQralq4aR3094/USYcjL3IfR6
	MowyNAcQ5WGlofUA0UhphXzgSZi5PkC/jsSO+q3qVrKaF4rlppmrQRp6CKqT3nPOKmOdxT477D6iw
	V/ZC4/Tw==;
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMad-0000000CJC1-0Gps
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 13:41:14 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2996713a12.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 05:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798033269; x=1798638069; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0RSrTdrIaLMnDHJFNiSJgUkUsya2ceW5HvSe7AcVZQ=;
        b=GGOGXx7WqdUNiYm852N74n0YHcWnsG2IqwYsHWPLVAz+SEc51BsKMbez+yftt09hJ1
         Gc5SqnXpGRDRHKI6jGxdP0JyE0tL8BBuYghTkjg4pYPTuW49MAsdCQZ21Sg2JYxsFVpd
         BOWBgT4nvA67NsZnqqZ9TbUfirRCJVRQJ3aXLDyYzd9BpDoXwAu71hXPlnkYuodLYyET
         W41odAfBsua572YZk3ea1os/J0FD7K7dHQ9XpJHfSJs2a4rBMDytbC/QgQPWWx08hBnV
         FJzV9sb7LBAvbjeaqkyV/DmpOeJhF9zF9UeKz8gZAQkMoqsFQpL+09MRUNSAC1VnT3ZU
         fR5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033269; x=1798638069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0RSrTdrIaLMnDHJFNiSJgUkUsya2ceW5HvSe7AcVZQ=;
        b=Cl9G8QyXG39ULYbtxoozvTGJoCDZ/c+q2atLCBeCvzAHpSrEICMo1n2AE4hqjNxUuj
         0Sg4RtiW9cxje0pt4FcPC9RchsbPvIKLaZjXLSPX20U0PLHarffzIiyyPEVcJ8c9KhRE
         P14CarVVVdbCnGxTm0dpUI6AYb5FA2KdSXcNmD58/jj3HwYhsta7K8nXFhUPxRpaHVfN
         dHPSd0qVdDJYjRgPDwu1DRb8pa5picYRrS4O/6LrRrCw4yi1Kj6Q1XbTZjXv5UTlBh8I
         OJEKIb3sZ2zABCY8BrLgzJ13bHG3qa7yVN6gE0m/yJ87HApVP4F6vk/6SajSB1Y49T69
         J4tg==
X-Forwarded-Encrypted: i=1; AL+hErHio2uaIkB5NYjBYL8XdYnmU0i2T4Al6PH9EfOedWqetL8IQISu9xKHwF5e/WsJ+0GiRafkbxw=@lists.infradead.org
X-Gm-Message-State: AB4q+uE42zoYopfNNtEBng/DSzd2BjEz3aBgHae7nc0xVvYlrQ2Qdd6+
	xzJBIJ2Q74Y3kTywXLQltuxfNXkmoS88pG6DhyOSuNTASAI3GL07OW+J28NWogBaFg==
X-Gm-Gg: AZFdTZf7QSAE1rvSXXaFafOD8hsRZUgzckZ57InrtC8irsb8F1a5dQnsvII/ZGRu7k8
	Xnl0ZNRXd2Nz9SRJuEhxbmqe/l/aQxe1VPmpPRbxLBmPyytw5QM9Vi/CuFtCLakuvK9NnfpORKg
	elfVMgBnU3C6GTJ/LmKoSBLjMX5KCKOgtV6FQb8/GEPn5X15cJrG9s8478ir7KnITmh3Rrimxmj
	Gx1038nOLYd5S7bIJ1jHqr+VP/bwtHkx2qRum1wdeamAia7Mi5zc+4SmNBythAb+Pj3jSg2+eJn
	fQO+E3fgsKGLLWlQiDne5t2nwaixtr+vAjbR4572JcBDG8enw9ReegiDIUcG5A8TzJdnTLx1UxG
	52oHmehUQOiibipqFypb2ixYsYHZ1fWuiXDOXg91sfIRxziLKlsQo5tqfg8DvEbYZAsWZ8Uq7+P
	1KB4kPaZy4im3/XWUm+5N697yfQWNoRLLvlysLN/zwd2EceWApXRwcgzs6aOIvpx5FL6Dnrf87l
	G3W9x+cpadY07Mn6imk6C+BpLwPPFvBTdGTZEY9+HAVTkx4BL3qHDmBDty9F+5zARXW8S5P8aWQ
	sKXQbDZImm1SmtsWDQfHjKOKdssDdJDRfeTX0YOzYkn0G/srXBGt6dj+UKQyaaE+dK8BEbVIa57
	n3A5YrsgLLci0q+vT9wqM1JDP0HAlVZ7AjnonsSYpEvuaC0vYK0Vz/E7d2e8Q18Jg4RkduMPkme
	ayCH/MjPW4DDagU8/ZwG/jxBTrOVYeuy8tHvoRHFWmdiiBzoup+GiWirsj7KLo2VZnd6Qde5/5n
	i0SDQNNtHKTt27HPlb/2UK0xD/W/7qkj5c16g3o20OgMAccqsjv0s17P7/nNMzAK7J/tqtGXDy0
	XL5rrGJMSWqTITCugZoUQXuHydpRd33cDA==
X-Received: by 2002:a05:6402:444b:b0:6b7:f00e:5e56 with SMTP id 4fb4d7f45d1cf-6d2fce4bbfamr3413303a12.1.1798033269187;
        Wed, 23 Dec 2026 05:41:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm2169518a12.21.2026.12.23.05.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:41:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 00/12] wifi: ath11k, ath12k: keep settings over a firmware restart
Date: Wed, 23 Dec 2026 14:40:54 +0100
Message-ID: <cover.1798033252.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_134112_459438_19723E17 
X-CRM114-Status: UNSURE (   9.78  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a firmware restart mac80211 adds the interfaces and stations again,
but does not repeat every setting it passed on before. ath11k and ath12k
lose these without a word to userspace: the TX power of the radio, the TX
power limit of a station, the rate mask of an interface, the 4-address
mode of a station, the BSS color, spatial reuse and TWT of a BSS, and the
SAR table. 1/12 to 10/12 send them again. The 4-address mode is for
ath12k here, the ath11k fix is part of my AP_VLAN series [1].

11/12 and 12/12 keep TWT on when a second interface of the radio does not
use it. They are here because 8/12 and 9/12 send TWT again for every
interface.

I found these bugs in a code review with an LLM (Claude).

Tested on an IPQ8074 hw2.0 AP with WLAN.HK.2.12-01460. With the TX power
of both radios set to 25 dBm, the firmware reports 30 dBm after a firmware
assert without 1/12 and 25 dBm with it, in three asserts each.

A 4-address station on an unencrypted BSS stays associated over a firmware
assert, and 20 Mbit/s of UDP to a host behind it go on without loss.

  TX power limit   signal at the station   after the restart
  none             -14 dBm
  5 dBm            -24 dBm                 -23 to -28 dBm

The rate stays within the mask (VHT-MCS 0 to 7) as well.

[1] https://lore.kernel.org/r/cover.1797994692.git.julius@bairaktaris.de

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (12):
  wifi: ath11k: keep the TX power over a restart
  wifi: ath12k: keep the TX power over a restart
  wifi: ath11k: keep the TX power limit of a station over a restart
  wifi: ath12k: keep the TX power limit of a station over a restart
  wifi: ath11k: keep the rate mask over a restart
  wifi: ath12k: keep the rate mask over a restart
  wifi: ath12k: keep the 4-address mode of a station over a restart
  wifi: ath11k: keep the HE settings of a BSS over a restart
  wifi: ath12k: keep the HE settings of a BSS over a restart
  wifi: ath11k: keep the SAR table over a restart
  wifi: ath11k: keep TWT on while an interface of the radio uses it
  wifi: ath12k: keep TWT on while an interface of the radio uses it

 drivers/net/wireless/ath/ath11k/core.h |   9 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 188 ++++++++++++++++++-------
 drivers/net/wireless/ath/ath12k/core.h |  12 +-
 drivers/net/wireless/ath/ath12k/mac.c  | 144 +++++++++++++------
 4 files changed, 258 insertions(+), 95 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


