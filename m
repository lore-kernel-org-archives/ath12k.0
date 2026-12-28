Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 509C8606A682
	for <ath12k@archiver.kernel.org>; Mon, 28 Dec 2026 17:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1OH507Np;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJonNOyL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DhiNU7kbG6MklzfW3UZ9m83TJNgQuST93WrEvViOr3w=; b=1OH507Np2QtgTCEvRcVuiNizUW
	aKbKvMa79wfDD8It5FgJsi+AhZjazBnxHOthGQLnrbO54F6B5tLDfixHqoEoTEdRrh0feo7reDuOt
	fVGLP+2efiKEgPN0zwze+FHUM0/yHr8LVpvb8iUtMV3q9wJUg7rYB0+1r07yqZMO9+pjHj+2m91nE
	dh0UKW+UuIs5pXV0ZOuGVtgqbX0jNxUENNQrCYzlRo9Ch2w8DZA5yyAub1wnjjtnwNGmSId5XzFTQ
	WqPvrpTxEjwHpwaOyK7IiB25K0lQriYHoEATN5faJOVQOp4Qr9BYOOXprNfBlp8uKV05xNmrpp8rv
	G1gwveTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEOQ-00000002cjT-1RrY;
	Mon, 28 Dec 2026 17:20:18 +0000
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiEON-00000002cjA-22Ko
	for ath12k@lists.infradead.org;
	Mon, 28 Dec 2026 17:20:16 +0000
Received: by mail-yw1-x1130.google.com with SMTP id 00721157ae682-8b9149a795dso46828027b3.0
        for <ath12k@lists.infradead.org>; Mon, 28 Dec 2026 09:20:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798478414; cv=none;
        d=google.com; s=arc-20260327;
        b=YfjhkI5Tj0Z3cN0ISSGl297Wx8VkqgcxfTJBWJVmZC2qxQI7Gro+miNk5W9JWpv/Ca
         g+/RbHnR9pN35pnqg+8EH8SB9eBDzBVB1IQmThEajjUPjRzJenDUVwNTBa/Dr8PGtWAl
         usYzF3Z9DuOtS+elBkx5xnGx+KRWREQxgp/IDVzKs+0tJzYpqCkLwXa1+FHNIzT6SXPG
         S5ol6iOdAKAuox1i1CG5Fglq1WCNaTABM0MV3n5vwIuAklxf4NfpC/07CeuLVGOurbtV
         VKAL0egejGd6v3BCgKxySGgc5YNEUipRg53iVo+PQyWmXtubFnaCUvjIMQ97zD2Wp3BZ
         8F2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=DhiNU7kbG6MklzfW3UZ9m83TJNgQuST93WrEvViOr3w=;
        fh=FS+wvvHfggkY/u73ykZBuNsfTjpEVAaoSrCupE5yNmo=;
        b=IFq6u7dgMzpn+mpUvBs4InGrm7v5NJgfp1WVSvUevHCqKlMD29dW4q5S+X722Iw4hj
         1SWPNPinbCTSTwLQRhbiG+L5VWCHOvrTlaL6uhezuwqKQrvK19Cs47mp4VRwlaowjFnu
         0CpKQS9TKgFjMkxt6DIiZmpzg2IurhaTU3gYlwMIUqVgIdPoTRsMEqHZujvRBWjxHSSi
         M1+43wnFA7hP1ozxnVV0U4wghrByZDk3IAjIE5hBoy74WYj0J/F1dzK39e47nD/yKOub
         a5aidq59b2hMJCrpgRHS7bhI3tHbjKMWnpaN6Ga0i/6vZ1w49Gt4fP+1wfUNJoF3lEiO
         dtIQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478414; x=1799083214; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DhiNU7kbG6MklzfW3UZ9m83TJNgQuST93WrEvViOr3w=;
        b=JJonNOyLNd5u0V9FjODRfWVJIzXepue1K17nQENo/CYClopnr0FHx6tn4lAYfnYc9X
         2o3nMx08y/R/U2Lf//4QurgTpiNUrR+yd9eeXtwB96zl9gtUb804SVTIg42TCZloSSCy
         kFJ54B2vY+O0SzwvLonvh/2R03d0wEzgQ3I/eoCPnkJ5NV8tNdpGGUstxarOdU6eL5Qf
         07QqpBRcI9t3RAZgMvyDFIH5eeaIiFTuVdqKbuEocmQIhvXPBe/XuK7/LoWvs9Wodd3i
         Ne+UIuZ/64Md0DnNHAIeLS0XEjkntt9BAYdt0UIdJbsOzY0RBICJTyA6mAYrRHUFtktf
         GzCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478414; x=1799083214;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DhiNU7kbG6MklzfW3UZ9m83TJNgQuST93WrEvViOr3w=;
        b=yEzqOHoEMwvs7KmgqaEiTgqKAG+dHUJs9Az5zFgkajs1QJiXxusH/XBbYPMT8tMf08
         w/0qZx9pj5tK8krVW3JDbjGvh+nI37Shfkf4EZSTBbW893vy8H4YAgbpn5gkAnUtD6ps
         Hd7HArh9zZnsYSDWRKrlfbbTleFr7wPN8niw8eDvTW19w18opQ2hTGNcdsIKG4mxpzF/
         VEZrQBkQUTl46OU7/yFQSiJRkvkASgJP+Radhf6MxQGWcMyb1xUUheFiYX8fj4m3JCsH
         YAq9j1U65xCjNjv/I6lPM1Wc2CkU5YmdlXCOhQ+llqkLl4YubEugYWta2egXlzkk2i9+
         g9hQ==
X-Gm-Message-State: AB4q+uHbcChY4n5VAOJ0CnA70dYTH+eTaRiEVuXzjp/cQ9jVSqaxJLK1
	U+JWOA4KoJekp4tDGSTQFmIGzI4rtOva1G077QL1rcMeCWSVokrUOdog7w9ODYmC7qbujvZRqHJ
	j4/ei4Yjfx4sXDx5XRl5BRWPlLTwX8tOdh/IizzO2bg==
X-Gm-Gg: AZFdTZeOGPuqQuMOiSAc0b9I4i4FYXFbi5SuRTjsnZWX+k0GUuGXxRiWGBfQdw5Z7d6
	Obu1DFqPyi+fhxYiyVLVd97tRC/gILiYDZDhdfTqxQWAcQA8cYboVytlmTTuL6mYilf+a9/t2kd
	29VHlYDVyfpZcXe80p3REgznXKXIAG30+BJfX0IwQ0FuKe57LFOtGKtNmlYJQg88yERPzmMeX/j
	JIQzDGJrjD2auepOtBWcz8hx3P8KXF1L5syVr/bttw1XOrHT606v5nYQaJZOX57zcOLulOSwRck
	k4jP7L0M/HMWqSp1uYGvQyJbCIbITtD5Uuo7S6wDjmwvYbdrlQzB98evuaS1N4i48T5Rt4xQfHi
	ygsYHPBfTFvXNF4tH8TkW8lV9yyPWivVI2vaS8WAmFQp4xLw2ibZPHan4HTBjgvwzA4dkqqzPWZ
	T18q35epn+58cqExrNCVjG7tX8jvHiQ2gFQq+sKKHijO+kTk2ZR/EJHxUNZtmHPQ==
X-Received: by 2002:a05:690e:1c1d:b0:680:380a:1125 with SMTP id
 956f58d0204a3-6820eb7da14mr6118173d50.90.1798478413756; Mon, 28 Dec 2026
 09:20:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?5YiY5rez6YCG?= <liuchunni520@gmail.com>
Date: Tue, 29 Dec 2026 01:20:02 +0800
X-Gm-Features: Aa3M54pXCQukSofXYzgcuMfaeLThTGS3qeXPsl6EvQR6qT90xF2hdM76KHUeftk
Message-ID: <CA+9NNZoDbaLyoEsQRGiFOKkXV9wMcWFJuTZv8YFVhm+5xK2g3Q@mail.gmail.com>
Subject: [BUG] ath12k: WCN7850 5 GHz silently stops passing traffic while
 associated (TX stall) on 7.3.x
To: linux-wireless@vger.kernel.org
Cc: ath12k@lists.infradead.org, jjohnson@kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_092015_560044_278EC1C7 
X-CRM114-Status: UNSURE (   9.89  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,BITCOIN_OBFU_SUBJ,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I am reporting a 5 GHz connectivity stall with WCN7850 (FastConnect
7800) on Linux 7.3.x. The link stays associated, but no traffic passes
until the radio is reset or the machine is rebooted. I believe this is
a kernel/ath12k regression because the firmware is unchanged.

Environment
-----------
- Distribution: Manjaro Linux 27.1 (rolling), distro kernel, no patches.
- Kernel with bug: 7.3.9-1-MANJARO (same behavior seen repeatedly on
7.3.9 and earlier 7.3.x kernels).
- Kernel currently testing: 7.4.0-1-MANJARO.
- Host: MSI MS-7E62 / AMD Ryzen 9 9950X, BIOS 1.A60, x86_64.
- Wi-Fi: 09:00.0 Network controller [0280]: Qualcomm Technologies, Inc
[17cb] NCM8x5/WCN785x Wi-Fi 7 [1107] rev 01; subsystem Foxconn [105b]
[e0f7]; driver ath12k_wifi7_pci (modules ath12k_wifi7, ath12k).
- Firmware: WLAN.HMT.1.1.c7-00108, fw_version 0x1103006c, built 2026-03-06.
  md5sums:
  1cacb8347a9275aa29f7cd92f1fea54c amss.bin.zst
  2e88663961a1def5865ae92b36bda976 board-2.bin.zst
  2ecd46cdee0ae8de657d900dd9824ad6 m3.bin.zst
- AP: Xiaomi_301; 5 GHz BSSID 14:90:7a:d7:fb:d8, channel 149 (5745
MHz), 80 MHz, EHT/802.11be, signal -67..-69 dBm. Another 5 GHz BSSID
is ...fb:d7 on 5180 MHz.
- Regulatory domain: country 00 (regdom unset). Power save is off. The
NetworkManager profile is restricted to band=a (5 GHz only).

Symptom
-------
After associating to 5 GHz, traffic works normally for roughly 15-30
minutes (I observed ~18 minutes), then all traffic stops in both
directions while "iw dev wlp9s0 link" still reports "Connected to
14:90:7a:d7:fb:d8" with a valid signal and bitrate. Pings to the
gateway get 100% loss; TCP connections stall and time out. There is no
deauthentication/disassociation from the AP and no ath12k error in
dmesg; the only deauth line is the local one when I manually
disconnect or reboot.

Timeline (local time, CST, kernel 7.3.9):
- 00:23:51 kernel: wlp9s0: associated (5 GHz BSSID ...fb:d8)
- ~00:41:30 onwards: all network requests time out (ping gateway
fails; application TCP connections time out / ECONNRESET)
- 00:42:32 kernel: wlp9s0: deauthenticating from 14:90:7a:d7:fb:d8 by
local choice (Reason: 3=DEAUTH_LEAVING) -- manual disconnect
- After reboot into 7.4.0: 5 GHz works again so far (~20 minutes at
time of writing).
I have seen the same stall after a cold boot that associates directly
to 5 GHz, and after switching from 2.4 GHz (band=bg) to 5 GHz.

dmesg | grep ath12k (7.4.0 boot; the 7.3.9 boot messages are identical
apart from timestamps):
ath12k_wifi7_pci 0000:09:00.0: BAR 0 [mem 0xdf400000-0xdf5fffff 64bit]: assigned
ath12k_wifi7_pci 0000:09:00.0: enabling device (0000 -> 0002)
ath12k_wifi7_pci 0000:09:00.0: Wi-Fi 7 Hardware name: wcn7850 hw2.0
ath12k_wifi7_pci 0000:09:00.0: MSI vectors: 16
ath12k_wifi7_pci 0000:09:00.0: qmi dma allocation failed (7274496 B
type 1), will try later with small size
ath12k_wifi7_pci 0000:09:00.0: chip_id 0x2 chip_family 0x4 board_id
0xff soc_id 0x40170200
ath12k_wifi7_pci 0000:09:00.0: fw_version 0x1103006c
fw_build_timestamp 2026-03-06 09:10 fw_build_id
QC_IMAGE_VERSION_STRING=WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
ath12k_wifi7_pci 0000:09:00.0 wlp9s0: renamed from wlan0

There are no further ath12k kernel messages during the stall.

Additional context
------------------
The symptoms match omarchy/omarchy#22484 (Surface Pro 11, same WCN7850
and same firmware WLAN.HMT.1.1.c7-00108, kernels 7.3.6-47/48), where
wpa_supplicant emitted STATION_LOW_ACK while beacons still arrived,
and teardown logged "ath12k_wifi7_pci ...: failed to flush transmit
queue, data pkts pending 51". I could not capture wpa_supplicant debug
logs on this machine yet; normal logs only show the local deauth.
Separately, a 5 GHz scan sometimes fails right after changing band
(NetworkManager reports "network could not be found") and succeeds on
rescan.

Could you advise whether this is a known regression and whether there
is a patch to test? I can collect more data (wpa_supplicant debug,
station dump, debugfs) or test patches on 7.4.0/7.3.9.

Thanks,
Liu Chunni
liuchunni520@gmail.com

