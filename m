Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E33606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GXPdo4dZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SWlCPzrh;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QMifvHFr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=; b=GXPdo4dZ5s5nzm
	snnaFD8o4FWE6XEAIFthd0o9NlAr4OgRg0VvsBpgW3xHXGA+YZvHJd/cv/9MwG4thvpL7nIEKbWNs
	3jJHT5j2bnTwQFPuCLGU/AWFogtgWBh2+AGL4/RLHECoiLILSINehYNYhylY1+lttpZv62t9klD7q
	Z4PSLcZdEm6INYiAwd5oQfYD3D+C3ceDqhuy6ELelVJS25o8rj/T1Qv/6UACr5mnKu5PFURCPsbM+
	htCl2iDnkvoDN59UPKzxtn0LatEG7Q503etSxTxEpKYk8IjNUcDaE7xRKg3z4SQF/+mLpuhb23L30
	I6FidVG01LzTZCZ4Du+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLSQ-0000000DG3m-2LV1;
	Wed, 23 Dec 2026 12:28:38 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLSN-0000000DG1b-3Sro
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:28:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=; b=SWlCPzrhJ2M2ojn8gPVdtp86k4
	VTMVY/9xgnEerRvbn2dIUleB9KQ7/LWzHM1HBheC/PYCijrz/HbevSoJihEpH94J6b+8cp4vRZ0x6
	exDt/FbCswaeNZhcwaGfhmX/6ZjkEkKSb4nfr+XZb8SBusiTnZWKybV0r/FG4UVNNdWKOWStzCaFq
	e0Y1qJed6hmJSpIYErrAUUNQD9RBeCJAITq1xmLygfZppmwhBnoQncgYTbBXNJ18OX/mYotL5HXAf
	o42OCj+uxE6fiff6rh02BTXtFOP0Zf0pe81r6bzoRH7MIR7vw/LZdTe96g6+qZlw4r4BZbAaVKTXd
	7t0NK+8g==;
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLSF-0000000CChA-3ueg
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:28:34 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c5690bc00e9so303572966b.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028907; x=1798633707; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=QMifvHFrtVvbTpVdLVBwKDoqisfX448L2tWxLdUUhIxz01yEhC/NwJVMLMlNH0dR+d
         /U06oTBclzCy4sXUY8HNaxDYfm5MyXoR9n/LOZuq8Me0U5kn6309LUyRVguo0Vu9Ezxy
         7zEv4uOZAGoHj0kMSvY/A95+2yNVZ9h1K/ypXLg2wUO/kZRoKHxSQLPcRL1p6ksBtEfH
         tscURpl+TWUmDzE7K5nngMVkxYmt5y4sG1bLPoNqb27BUFs2qPrbyl4WwrlwxkhsWqni
         Qq/wIGpkvKoK3BvZ3E57q+ksYt7Rcmhk3NLPNLwk9E99uEG2q49L6BQvxQe1Ir5ukvXn
         An0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028907; x=1798633707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcR7U+fSbBuSgD6XfzoXNKBDFduk9xCJXhgWmXiSiKo=;
        b=HvnCyVzqGIOc4bT56l+R+nEUjg3vp4rhxL+UhrmqxQ9StOB8lSAL1WPFfX8FNwHgeO
         FEPDrUrtSZx/U0jO4wn9yPmHuDFTgwucRXcxSS48B6EUuNCA9z/mhZOZ0rnBWxatUTsz
         zTCD/3sLR/qyETjMmbpyHuZWy0Ym6GR/jtKyNmCnbyzzdx1tsLUimxzW4s0mpZg9IY7y
         J83ts+eq5CkQ/z1VIz/8Q+eZX+P8cixgyFf5PP5fL61JYwLTgU9RdkomS92kfKMPKH8u
         6MgQT6D85FHwVfsNW1j4b9GuHflkKkPle0Gk4XklrE877f/d1v+yvjyL8mwWP5QshoBw
         k/fg==
X-Forwarded-Encrypted: i=1; AL+hErEgPpo2okI3T5kwDEmKVxnsFqdnOEQWLllQOM8h5FY+j0hNGoqiLW1h5TjaeqmVXIotI7jvx+4=@lists.infradead.org
X-Gm-Message-State: AB4q+uFariooKT2aUGUjZnJe44ZBkgqm/yKpa4uoCsegfC1ZMGT+mIib
	mWBOv87Z4o7VpXj5luHyXVsxt+nIRV6nNNoKFrTkRvS5a7Rs2A8+C8Z2+Idki5AoelTg4Jpzy4x
	32RJgPCce
X-Gm-Gg: AZFdTZdbbKKNTPa8KQmyEYHmknlm4TVpn+sC8RUwyDEqmdKGkv7QXNQrfl0NHzYnvJQ
	amLZSXEF0CPUDBAYUKCNpefjudRICJwNyDMCmfmVs8YZcUlFP9CnDThH4iJ1ar1a4YnQlYcHdoA
	hMPdZDk2xmXaxddhsGOqcVOXZqN9JhGvd9Y45yMFNDR7xJYJAFjSQzQV3Itf8l+z0eOp97X1lHn
	5cb8/xF6AikdIc7XUa8ZdDUskT6pqYTinhJoU82rqesHIidHvwZTKp1kJHOaOPN/ahBim/W/DI3
	+SIKvqOZUMX6Qh4Hpxz+QBYrfRWRwyfEY8T7Ub/H4x/Ilc1PBebD5/Cnzlco2Hv2rzwni3gXv0D
	SifU/oW2ZH/vHz6o1qiM/cXv/8r7QaYjS9BDC99QNTN7mmhFyzGEHl+0YYh2tCxwRePnjpA0tI1
	HYDmb1v7hIDlWqSDamaXU40M/HroWqjWBjs7XAOffoa+SVKEdaZ3tEWZ9bUIz2FhU5rA7PFzgej
	/vfG2A/ZEd+hsTuaEiEiA0BIK4ibRD0uCZd9dSFaylRsjS9GXNXI2X4K90mhKs+DbSv7huhUhkY
	JORT8ZNdvalMbNngiX2jNVPpwMMuBX+qVFcYaroM6gCoPc5jgHnHMItCXW7hLvplH4uTXljvpcR
	sJrzD8Bl2kcm5jCUWwkyaZSa5jNS/Lp/uMMCJhjWPRurhz8qlCTG0qKjz++rzrFiKyzFAJ2FX5+
	Yg4ojy7Xx5beIRFv73M2VPnvOw6Nc5u97wSf52Ekdtu8FJmnLUJ7OjfqOM2YtdWIyUf70hgT7sA
	C0FE53pnflvq5XTqjKKIlrdD3trd1/aKyKIxxxCzjophDR1uoVyldOsX18Li1yRhg9jafiG0bNp
	CIPFDlmLrE5dZ2v62yEmfMY94EC4RvR7yeQ=
X-Received: by 2002:a17:907:3e07:b0:c59:9fd6:4c7b with SMTP id a640c23a62f3a-c59ea8258c2mr366077966b.42.1798028522545;
        Wed, 23 Dec 2026 04:22:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:02 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 06/12] wifi: ath11k: reset the HTT stats types above 31
Date: Wed, 23 Dec 2026 13:21:46 +0100
Message-ID: <6c3ef0bdaf20ef3867353067cec9298b64463e77.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122828_180324_0BF67C7D 
X-CRM114-Status: GOOD (  11.17  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

htt_stats_reset accepts types 32 and 37, but shifts a 32-bit one by the
type. On arm64 the shift count wraps, so a reset of the PHY counters
(37) clears the pdev error counters (5) instead.

The firmware takes the types from 32 on in the second mask, set it
there. WLAN.HK.2.12-01460 for IPQ8074 keeps the PHY counters even then.

Fixes: ac83b6034cfa ("ath11k: add HTT stats support for new stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 018902d7cafcc..1c1a98763537a 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4867,7 +4867,11 @@ static ssize_t ath11k_write_htt_stats_reset(struct file *file,
 
 	mutex_lock(&ar->conf_mutex);
 	cfg_params.cfg0 = HTT_STAT_DEFAULT_RESET_START_OFFSET;
-	cfg_params.cfg1 = 1 << (cfg_params.cfg0 + type);
+	/* cfg1 selects types 0 to 31, cfg2 types 32 to 63 */
+	if (type < 32)
+		cfg_params.cfg1 = BIT(type);
+	else
+		cfg_params.cfg2 = BIT(type - 32);
 	ret = ath11k_dp_tx_htt_h2t_ext_stats_req(ar,
 						 ATH11K_DBG_HTT_EXT_STATS_RESET,
 						 &cfg_params,
-- 
2.53.0


