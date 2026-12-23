Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65693606A336
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gBgCJebw;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YS23WhVa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8nEpGk519CLIOm3v5m+2WJcOE5cHsHGlSRMopKygsrc=; b=gBgCJebwXWHtJSYQloqBRaSHeR
	7Gj+l7TZNqGoU6pyIkmbUnuL6gavo0UFDhvRL0CVPi9BoV/a5Y3GoePc23VVzDP8qWhQNQLmGZ5fn
	YviH4qe2YWAxEGnUqyaFk6gd0HYoyAKsFNsKYhPO5q2KNABE0b1vrkdP+VCETdUzvD2q9lvz+6l4o
	GpytLzirlWT2UnEg408z8reHR4NqHTvdOWqX80j6WsystvmqUz91iOgytgRDYP4wJq/zOKZ6aqR/g
	hqgHbgz92etUaWLWNA2RJvdEzJKXiQcI8LT8OYtVf1jW6yBtVe2fz7YDsyxc8BXWgx0NPAmmSiIgj
	mPQqD+VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRm-0000000DEz8-2ODA;
	Wed, 23 Dec 2026 12:27:58 +0000
Received: from mail-lj1-f176.google.com ([209.85.208.176])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRJ-0000000DDxL-44sL
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:41 +0000
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3c334d36a4bso9543151fa.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028847; x=1798633647; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8nEpGk519CLIOm3v5m+2WJcOE5cHsHGlSRMopKygsrc=;
        b=YS23WhVae95Lw0+5OM3kj4OxAajT/PjsKn847KINAgwBVbnkT3N68C6JzNwTgR+IJ0
         ur0FJWAoavfTa08U+ZYgNxWzhJDqeswqOChXs97VORnAtiY5p5Y504OtjI3emeVgdj3K
         heN0bB9sGkKqeSH6lTdsksiDiEdg/eH6mNCaNG6ZIRcEUG3YoDwEAS1Hh+JH/f7N4pwJ
         RVDQ443VmsnP2SV8bbCDh5bDglp/v0m4OFaSFkK+e4i64DGmbyMNr9NephYX9eSnCRQ0
         egvorldSRK1O7rVOvcEwNSSRrrZ6492DnFOI7Ykgw8lefcV82ySx2C03J3rqvJ1GmRNk
         ecgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028847; x=1798633647;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8nEpGk519CLIOm3v5m+2WJcOE5cHsHGlSRMopKygsrc=;
        b=V2sUbF4aupgjlGeBOgluiEtCmlJh/jZVhqwZhKcmpCWE8kyRYZoBqkAtKF+I6wI2TD
         +EV2+pccFpHYRMFZtlsB+PVoq3YqYmFFtns5LzDAEbHF20yPdzF2UnY+nDOLMtVnSHGH
         KfX3XKPJcmEzPy1mVYz4soynZqhZ5EHlymY5pelJHJAT8vSOtadmdvC+VUmHXWOGoEyk
         0MhtW4qDKd/6n6alicEh4DTaqHYeXf5toDsI9+PEHt+BR9FygaEdP0TCCLo/fQokcU/X
         hO/PggWBDhhddowLKjK5ketjXtAvO593rEnrEHIbyglqKwA0QwAfh/DzxzqXouqkg8Bl
         VR+Q==
X-Forwarded-Encrypted: i=1; AL+hErEL1ngqnOttKojAAaXUnWpf2yEhauXxd10fmvQLd/rfw7oDGWUoNv2XIxcdynL1sjmdwQrcqr4=@lists.infradead.org
X-Gm-Message-State: AB4q+uFBAcBN0jGEbRCXcdFp/0CIpsPRVQsbLqGCnBMLN8+4n1d765/y
	UEq8Kzun0haU+YDlFqNEqzXze89mIkUHz3Tf88+6kw3X52oBnTwB8xmvUeQt0/YdUYTODq+SNyB
	55QmwadQJ
X-Gm-Gg: AZFdTZexLWfzmvrly59AQepW6KndhUsz56/s1ZxRdHba7GwCZiumHhWo2cxuAo+tpiQ
	7aB9yeu4IW2GGkvuqR6MPvgyhkite8JNvUM80SyoJx2FlIHhiUxlnvGmyEpYdCLtZfPbtxFAHk7
	rSi5qFy3fXITQ01yz6QNzVJF6BlPmGAqAiLCbgFqENta6JSlhwKS75mgEDDfxD5Hv8u5z/VpdPB
	+sbEk6dlWFxCsGTbUTZpcnRzaAq8jNoQDeKsHOUHcYeIdVc0wtJD35Npbh/3eCRHq/X5NxmvZd7
	CpSM/plLTyqKK7/kQFFn9Lb3gKtiqLWXdjO2mGH1t0zogXPr3bZNuZ5kfksNeHYgbI/Abq0/Rm/
	yB9a64wWPJhYPhzVyjfVNzVt/XQxJxj1LxMhMvy1xUj0w8YkTZC+84H1o9mGMq4f18QhtaqHsDP
	/nSZwiwPkgUVRHmHRLmZcL9gmhW8NNgpQc3pfc6cH7QobJwxDW663uv4E0tEUZbAtr/rEBsS/CA
	SUtarxfgOHi08dbyqbx7GvNjvHERfu51UlhDLaYyJBg7r3OM9RU2ExzI5nBMBd98/CqlVPtcrgU
	vYnkyMmM2ItSZWlOY5/zpHY+yo1ps01EhuX7+P3c85869cetHfXeEg7E8WGI7pRqjWuyUjyBxQh
	KSAvY0k+KjC5vuXyd6MZfBWlMRGPduDzL7yWt9zGD8YOTd70RQBUFZc8YJ5XlNLorDjStoiOy3N
	YJTG9Hs8DB5UMXNGFYZFxeTgJ1Q23/6PAh/MSmJd5mctB39VDGTaoXdHALDJ+cIDS/miBWEpZj/
	SfnXCJj2BkyDUty/GBdIrfHaUquG9awafRKCZpye8fz6T3MLv0vl4Gft/9kT9N85ydS4ytcsXLn
	uA58294MDwCqj3g6i+sMDkVIaEQdsiZBNA==
X-Received: by 2002:a17:907:7295:b0:c55:4d56:2283 with SMTP id a640c23a62f3a-c59ea8256bcmr374029966b.28.1798028500091;
        Wed, 23 Dec 2026 04:21:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm3016221a12.30.2026.12.23.04.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>
Subject: [PATCH ath-next 0/6] wifi: ath11k, ath12k: capability fixes
Date: Wed, 23 Dec 2026 13:21:32 +0100
Message-ID: <cover.1798010039.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042731_261384_70FA1897 
X-CRM114-Status: UNSURE (   7.48  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k and ath12k announce some capabilities wrong: the number of streams
they receive when the antenna mask is not the same for both directions, the
maximum A-MPDU length of a mesh interface, and in ath11k broadcast TWT,
which the driver does not have. 5/6 checks a length before ath11k reads the
service bitmap of the firmware. It is hardening, I know of no firmware that
sends a short one.

I found these bugs in a code review with an LLM (Claude).

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, "iw phy" no longer lists
broadcast TWT for an HE access point, still lists the TWT responder, and
shows a maximum A-MPDU length exponent of 3 for a mesh point.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (6):
  wifi: ath11k: shift the receive chain mask by its own offset
  wifi: ath12k: use the receive chains for the HE receive MCS maps
  wifi: ath11k: keep the maximum A-MPDU length of mesh interfaces
  wifi: ath12k: keep the maximum A-MPDU length of mesh interfaces
  wifi: ath11k: check the length of the extended service bitmap
  wifi: ath11k: do not advertise broadcast TWT in AP mode

 drivers/net/wireless/ath/ath11k/mac.c |  8 ++++----
 drivers/net/wireless/ath/ath11k/wmi.c | 15 +++++++--------
 drivers/net/wireless/ath/ath12k/mac.c |  8 +++-----
 3 files changed, 14 insertions(+), 17 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0


