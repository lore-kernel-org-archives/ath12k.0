Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE55606A6A4
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 16:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eonaR5Ru;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lw3rhaMK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Oc+/0V0XBIVw83S+dKB+0GyriSApOebWlmcVwMDyuWI=; b=eonaR5RuFM5mVlCXjsvN75AdLF
	VRdzxMjdbqfIqoKpnVRXVGr6cG6QdMMTAoaZVKwXb3L8B2FOAVxMsJITC717/dDNYESc7v56HxWfI
	Sh80I5I6vNzPW0Faf0IwQ2Oe6nePYqldKGEuIVxtxcjtbQhJ+/V6dbcvGkC5bWEnndcK6XeE4OWcE
	G1ndCMuKA7YEj4CjAiigABLUO7sbj3E0DNVzjJVI6PiXng+hrdMaRgtVNsbqtIe4vJVXK8roC7GfP
	1hdzk8L5n0t1c9zaw3uLAmreaTllG8n15AXjemJhmYaU/mxMCIsas1cUDM7K4vi9EoNjmej31CmJU
	HrU7xqKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLY-00000003lKV-09O3;
	Sun, 06 Dec 2026 16:44:20 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFLU-00000003lIu-2EaJ
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 16:44:18 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso2622840a12.3
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 08:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575454; x=1797180254; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oc+/0V0XBIVw83S+dKB+0GyriSApOebWlmcVwMDyuWI=;
        b=lw3rhaMKuNRD+hXWOuHnnevni704SVMA3RTQwhTAdFa/TMVZXvM3fEiHejBpdxL3YZ
         twsDcSxzKSQcDhIAe4247JBiurTIdkhvkUSMIFldKqrk09VruZyjtkICSlApzBcnX3eU
         NEL41Wg/9fzWxy4nF1f7Pc91vIAHcERMJATEZeRtS4b/r7MZ/tU6iiySmSRCkqzCNGRI
         VRqzELkyh8dTXTIylrOPG3Sx5GgRcLYLeQTL3skBzX51iDfeXAMSAdEGkf3pF/mbCDW9
         mzIZeIfnRNmNpKl6fVPvdVpH1IoTnI/opkqjqbCrO9d7AH+SDt2piWsZBO/P0EaKJF9U
         xxpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575454; x=1797180254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oc+/0V0XBIVw83S+dKB+0GyriSApOebWlmcVwMDyuWI=;
        b=cCAuJY4cdeOiQCV1a1VuE2Fd1ppOf38ehD5i2GaxOhZ6YyapjaX6b+EwKVSi5OdYMj
         cl/IasFzlRretVvJywsxN9RdFbAvLJGg85g5wx/AP+X13XSVsA4Wl4JsG9jfY6F2IfQa
         fkEFZbhkC34rcmKS3KcmKV8jLrOPSKuozYKEzDOtr2hPzP6UH8l6WBogc3vjTsWJqytl
         IRT3U9OyP10gt1oBVRZEfb/FII39j1WK/xZwgmlKhub1SpshSSSdQUBbsgWsJ7jKSE2I
         7yKm1GcqUcO26TK9ZObewQ8GikG2A+K+PCk+EIxyaKohNNqFTXsf2VkrRmBVtCruRFqb
         ocYw==
X-Forwarded-Encrypted: i=1; AL+hErER26CiMhoViimng5l631g+ZWMddIxXh+OiisTfBqz0H93yWRwSVAHBvXH4qSFkQoXAdSBo19U=@lists.infradead.org
X-Gm-Message-State: AB4q+uFB44jlTTgrX32JxVkBIlKnkt/TM3TZOEaY+5Y5fo4mvKllp1w1
	PCzTXqil8pmzHSVV7BNILeVBzUVTx6x9tUYHut8hp08QyVWz7Cp/LRgIikX0yj4tCg==
X-Gm-Gg: AZFdTZc0L1kzyAMNLAqG5venXpxWgnQVrzYEXYlhoh5pZsmpUbCSiYo7dLXz5TgNBr+
	ZyvqXVq60flhDIakJeFe/MFwK4nIzpdQ0wpYjN+YdDCWaV/a0jEr3iLZqEsVd/lrICAd117DCPe
	/Mcd9ZjspAucbXWVc/YK2BHtEVXZOkOLJUI3VNabc8as6pPe0MRHv93rinMRTOs6qK3MRmkxpv7
	oFyhrb+qPrg+SDkKMYBkqxAgujlL/2dmJlvxv1HjW9v6fDa5mxSSbDZGnJr0LuKwjmCOvwEIKvS
	StR+z4lQxr55E+DWhKV5xXFz7ggNGe2Ic+1r/cH36zJYemJYwlE4v226iowpH/TdrsVXj/9Mbr/
	LrxcmzoR/VsSR4B2Er/gvEJjcXs+ML/XxoRuUwi2bfQjAQ3O3hPNJ8dazZUds+NP9HPReFE7sHS
	NJVPrGTXRtVAZ8QSxi0LFBW9htd5hBqSMeLF3fGJBJ2okcyUGJXnAbBSlBPW7zbkNUzivzgiJm2
	NmGMZ0N7rB/eWX9PU3S3vayEvuoIZyrZeFJy/D6BbTzsX7JGILSR52YVSJZBqqn8FkgqLsEuixz
	rBZjZJa5oi6oK8YDBNTqcav3Qf3KWQVl/x16A2w8YpreNYvoiDVz4fzVdrjks+PEZHYXYRudBYw
	DJGmBE+X5249oriOQKf1RV1nfF7w0K2II0AiSXvEfYQNKRFT7Irz4pJMLCBFdYmDUoa7KAeWKks
	EZjfJ6Luz6fY5PgMkXnsHWMjBSfipKvOM8PZoJbGh3F80iMQCW9jj2uJVxR8C4oU/CGBodbsZaB
	zJBqy7YUof4ZKQp6MlNMgupQqmerBV67JsZEBpVXtBde1OS0UXvbPM6rd7ni/iJWyBemZ2l574F
	ZXh9OJpVoLo4cwfYYYylcBJie1m9OJ/rChJb4cLSIJE=
X-Received: by 2002:aa7:d7ca:0:b0:6bd:2ed4:d0e6 with SMTP id 4fb4d7f45d1cf-6bd2ed4d290mr132572a12.39.1796575454385;
        Sun, 06 Dec 2026 08:44:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:13 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 00/14] wifi: ath11k, ath12k: RX fixes
Date: Sun,  6 Dec 2026 17:43:58 +0100
Message-ID: <20261206164412.2654357-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_084416_612657_FEF0318B 
X-CRM114-Status: GOOD (  11.67  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RX fixes for ath11k and ath12k. "The hardware" below is an IPQ8074
hw2.0 with firmware WLAN.HK.2.12-01460. All of them were found by an
LLM review (Claude) of the code; 3/14 was then reproduced, and the
result for 1/14 below was measured on the hardware.

1/14, 2/14: the RX checksum is trusted for frames the hardware did not
check (ICMP and ICMPv6, IP fragments, 802.11 fragments). For 1/14, on
the hardware with OpenWrt's ath11k, 50 frames per case: with ath-next's
rule the AP answered 50 of 50 ICMP echo requests and 50 of 50
fragmented UDP datagrams with a wrong checksum; with this series it
answered none and counted 50 checksum errors each.

3/14: with frame_mode=2 (Ethernet decap), a station that turns on
4-address mode on its own side gets data frames with any source address
delivered. An ath10k station sent 200 broadcasts with a forged source,
and all 200 reached the AP's bridge, which learned the forged address
on the Wi-Fi port.

4/14 to 6/14: both drivers keep one receive status for all MSDUs of a
REO reap. A group-addressed MSDU behind a decrypted unicast one skips
mac80211's replay check (4/14, 5/14), and ath12k sends EAPOL and
decrypted group frames after an Ethernet-decapped frame down the 802.3
path (6/14). On the hardware the firmware releases group-addressed
MSDUs through the REO error path, so 4/14 is not reachable there.

7/14 to 14/14 are new in this version, all for ath11k:
- 7/14, 9/14: RX buffers leaked when a reap ends inside an MSDU, and
  when an MSDU's length ends before its last buffer.
- 8/14, 11/14: a pdev id and error codes from the hardware used as
  array indexes without a bound check.
- 10/14: a reinjected fragment buffer is mapped DMA_TO_DEVICE and
  unmapped DMA_FROM_DEVICE.
- 12/14: the peer address read after the lock is dropped, for a debug
  message.
- 13/14: a raw MPDU that comes in several MSDUs is decapped as if it
  were one.
- 14/14: the monitor reap timer is armed without being set up on
  IPQ8074, IPQ6018, QCN9074 and IPQ5018.
8/14, 9/14, 11/14 and 13/14 act on values the firmware or the hardware
supplies; no released firmware is known to deliver the input that
triggers them.

I used Claude (Anthropic) to help write these patches.

Changes in v4:
- 7/14 to 14/14: new (a v3 was not sent).
- 1/14 to 6/14: unchanged; rebased onto ath-next.
- v2: https://lore.kernel.org/r/20261128172220.922376-1-julius@bairaktaris.de
- v1: https://lore.kernel.org/r/20261122210525.2076058-1-julius@bairaktaris.de

Julius Bairaktaris (14):
  wifi: ath11k: only trust the RX checksum of a frame the hardware
    checked
  wifi: ath12k: only trust the RX checksum of a frame the hardware
    checked
  wifi: ath11k: drop decapped frames with a source other than the
    station
  wifi: ath11k: clear the crypto flags of the receive status for each
    MSDU
  wifi: ath12k: clear the crypto flags of the receive status for each
    MSDU
  wifi: ath12k: clear RX_FLAG_8023 of the receive status for each MSDU
  wifi: ath11k: refill the RX buffers of a reap that completed no MSDU
  wifi: ath11k: check the pdev id of an RX buffer cookie
  wifi: ath11k: free the rest of an MSDU whose length ends early
  wifi: ath11k: fix the DMA direction of a reinjected RX buffer
  wifi: ath11k: check the RX error codes before counting them
  wifi: ath11k: copy the peer address for the RX debug message
  wifi: ath11k: drop a raw MPDU that comes in several MSDUs
  wifi: ath11k: set up the monitor reap timer on every target

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 335 +++++++++++++-----
 drivers/net/wireless/ath/ath11k/hal_rx.c      |   3 +-
 drivers/net/wireless/ath/ath11k/hw.c          |  22 ++
 drivers/net/wireless/ath/ath11k/hw.h          |   1 +
 drivers/net/wireless/ath/ath12k/hal.h         |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  17 +-
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  11 +
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  12 +
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  12 +
 9 files changed, 318 insertions(+), 96 deletions(-)


base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
-- 
2.53.0


