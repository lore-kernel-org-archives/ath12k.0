Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2878D606A6A6
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HDve+p9p;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ASHwbqyJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LiDpGL3OnSCOULuA5Yhtqo1v4xl7LC+dMaXWDhDkiOY=; b=HDve+p9pDXUZvX+GLZzu6eZGwm
	ZjB4z0fhzVZaUWLNjE8LEcNMdrMy+EQphI9EyVz65hi1dpmgtEZPxVgTgqOgB6vKgrX9WBTOFL8sw
	thwJxEmx7jpTLeK/QO4eVpCrR+qBKpRzFIbMk+o2ZHhEPhQKDBSplBw1Xvy4Acnh5bAtVuiNrPuBk
	+YEbdIirIk17y/tnSiFaWE3BHByXzZ/vhB2zMfDTC3qLwU80oerN9emNRacQLgEV6h020Ryn2yxLb
	CMYdLelwiH3LaYD12UIbs7H5dDSJfQj5LC/m2ielQ3Dh3QtFYoJweVdPbmjb5O8M0ESL+2pStMb+N
	GEak0vbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWW8-00000002GjO-3T39;
	Fri, 18 Dec 2026 11:52:56 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWW5-00000002Gh5-32sC
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:52:55 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c567aacc198so314306866b.3
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594772; x=1798199572; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LiDpGL3OnSCOULuA5Yhtqo1v4xl7LC+dMaXWDhDkiOY=;
        b=ASHwbqyJ+uqQDlisSrxonmJVZKEseMEBBShV11xV2YYbREeuC/W6qybh/tyEPSv3oO
         9jId660tsTHge3YZ9msWnwxXhYVxADNgZ+PSzxYrZ3IdkF1sp8acsSF4WL8TGgX4cwun
         OXQl69ZZPfcSGeo8j/2PoNl5ytGBiu8d3hDh45JKL2ILNol31V7bdoO8Yh+rIuQMKsXO
         3ntRSzHrbZN9BmL3cf0ERuU1TDbtCwzF23QD3p/5KeaPX2IAEFq8kbZuK2VU1owtWc4Q
         qDyBGOS7g4NBZvX6q9K1abPCTMVKdN5ft11t0XJDZ6rJ1Vxg9kZ3i4hJyfIhPkg/aekm
         KP/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594772; x=1798199572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LiDpGL3OnSCOULuA5Yhtqo1v4xl7LC+dMaXWDhDkiOY=;
        b=eDTrPYyAcqfMyr5NdbzHXlvjIvqWjqEn0Jv22lHQQ3NpzjjKprZ+l21yoMwaNFhkZs
         tK+oG4xCaqu1F0X1s06UVThb515bjazQtoUBkIE6anNwUKHI+Ak6DPdhDTHEBnoHGYAT
         Sx6yhUfLouv4vnLt4D5l3KShO+bGmlDOq6avxToMF96scpMIxCQkPPxDu+/42TBtDu7C
         WuNBPxUH7JzWFpb9OkYKzFjm+ea/ow1A2deFM9SnYpL66fP8Z1YbWwA7fzKq8UaU/i5F
         bkrUB36KlNdXyRzTCSycKGRiK1S5SBCzaYurJHfd2O9z+sVh/4T0xssNvd0HZDRrTSqu
         Xa8A==
X-Forwarded-Encrypted: i=1; AL+hErGwRmDA8syPX9GX/p1gW7fu2U6S1a56cCEHYcKvBrPsyb9vnIYwTTb2uiId19lnUljVg5lP03w=@lists.infradead.org
X-Gm-Message-State: AB4q+uFwT1PYqUhpmImFjpnWbdtC+RS9dvKy9qO5ndh7Ba4bxK4KcvzM
	eYVwV6l67Gb3aL7kI8arx+2EV6uGaYVjultJVidBdnktYUX1Aykw5zP4l3dYCW2n3w==
X-Gm-Gg: AZFdTZciDoQsBCE21KxHhq7Rod8PU03wPFhDHg/7KmDEysBI9Ff0JgtWztX86Z4qL9Y
	Jm7gAHag6YSdNCXZXyaCQwhpue/0yIqKw0OPehoN65FwRtxrZxX6mF8GDFpnHEaYEiUtj+YrKzU
	gDrWBmMLumLQPw+UvKTqcL67D0QVEbQMJtAeY8Noa+ZuAAprOl7pfFhGnmG9GUGzfC/zfEA2Ofr
	1OceJrQutnMZKn2AtGVmAFHlR44WMJzseNTHFErk0tylqxSccdQScxtLMsIZuwAPnsJb2Mm3Tib
	mdBttAEgM2hBiwoZlKziYMODN/9/Ax2augzxmIxBSCTdGuHTx0jBeSXCXVETpkeklV41PNYqJL3
	CnAkxa9+zkx6GDYhqv+ScLWc3logHP/ydNL41t1d7ZrN4CXNx1LuHyqGPCABeaPwYd5JFUhZkiP
	pNcyY7cAx8ncET5un0ysQs0NQecUY/66gHJyedHa0ZBZncY9SVP3ATeq+0bBUNZBVt8Uxh84LUQ
	x21qt9Q8/Xh0dBSNs276UHfZTvyEOSvzm6JZycipmnixI1G/cPwgJdxwnzVs4EQ7GggwLVMYi5H
	X9YJ5OMlsr5OVsOXMP0AYPz7cR3RFk0vm0MJ7pNrcR3LZH/mi7oQYzbSKQZ61poVX+q3cjaBcl4
	1tkvxhoy8qq1blxRNiAaOry6GU1h0AfzC6dFl/8fvdg4unAxiVJAd6LXz7+cXms77rgyronIfaW
	Wy/JpWlDGMZyPKNplMN12Y9+I8wkhR47lHo7rH1CMKbqhihRuoBeKqOr2LNjAMVpxAZGV0b2Sm5
	YpXIM9u+Z4ZkHeLPG2NNWwo6sXUezxDv+4w9/swvWpAzSbm7dWzj9ARmAqjFA+yoCuAtnkKDMmm
	/HqQ9xiNPk8PSHqMsrCzun1eaMC3VIGfOWU=
X-Received: by 2002:a17:907:3d12:b0:c55:53cc:a873 with SMTP id a640c23a62f3a-c56a37606cdmr406727266b.38.1797594771586;
        Fri, 18 Dec 2026 03:52:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:51 -0800 (PST)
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
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 0/8] wifi: ath11k, ath12k: TX completion and peer lifetime fixes
Date: Fri, 18 Dec 2026 12:52:43 +0100
Message-ID: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035253_806056_A140BBBB 
X-CRM114-Status: UNSURE (   9.46  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TX completion and peer lifetime fixes for ath11k, and the ath12k
siblings of two of them, found by an LLM review (Claude) of the code.
The ath11k ones were first part of the RX fixes series [1] and are sent
apart because of its size.

1/8: the MAC id of a TX completion indexes ab->pdevs[] without a bound
check; the radio is taken from the frame instead. 2/8 and 7/8: an entry
on a TX completion ring that neither the TQM nor the firmware released
is taken for the completion of the frame its cookie names. 3/8 and
8/8: the TX buffer of an HTT completion with an unknown status is
leaked. These act on values the hardware or firmware supplies; no
released firmware is known to deliver them.

4/8: the RX and TX completion paths can still use a station mac80211
frees right after the driver's NONE to NOTEXIST transition. 5/8: a
station whose vdev start fails keeps its data path state. 6/8: a peer
unmap event for a peer the host has not deleted frees the peer while
it is still in use.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/r/20261128172220.922376-1-julius@bairaktaris.de

Julius Bairaktaris (8):
  wifi: ath11k: take the radio of a TX completion from the frame
  wifi: ath11k: skip a TX completion entry the TQM or firmware did not
    release
  wifi: ath11k: free the TX buffer of an unknown HTT completion status
  wifi: ath11k: wait for the data path before a station is freed
  wifi: ath11k: clean up the data path of a station whose vdev start
    fails
  wifi: ath11k: keep a peer the host has not deleted on a peer unmap
  wifi: ath12k: skip a TX completion entry the TQM or firmware did not
    release
  wifi: ath12k: free the TX buffer of an unknown HTT completion status

 drivers/net/wireless/ath/ath11k/dp_tx.c       | 29 +++++++++++--------
 drivers/net/wireless/ath/ath11k/mac.c         | 11 ++++++-
 drivers/net/wireless/ath/ath11k/peer.c        | 10 +++++++
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 10 +++++++
 4 files changed, 47 insertions(+), 13 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


