Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3850160A2629
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BVFwBBtd;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OIhMQ3Ip
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=; b=BVFwBBtdPn3DNj
	L6QrT+ysQ+YXAsG7PTw6WkhF69mprV7BPvA7WugF7fLns7m1v+xt8GtB81gP//EDyvs4EBf9WNBGq
	NY74UIcXec57CopQQv4nw4cOw5G6V3oLQ8Dpv5Q2QnYblLJRBLbmmqJreLfvPRCrIIcYztXfNGouJ
	esfzmvBzIc8XIwydjZPHMq36Q/x7E6uUWGf78BXHHXoW1JJhffFRLtlkvPDLnbw4JH6QKcJUiO+OY
	QOTgUl10ieKfuAn92NuZlJdvYJ+f5hCRUycYb75TVM5wVhBpurtJJbjRnqz4I6VLLN/s/0p/cBj8F
	O6+0X+RSvuZ9ZkFhEPaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLV-0000000D8jZ-35aI;
	Wed, 23 Dec 2026 12:21:29 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLP-0000000D8YV-00QW
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:25 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c59f8a10782so130625566b.2
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028481; x=1798633281; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=;
        b=OIhMQ3IpNvrsOkG4MTB8XNMuTVydf9njLqqSdJsglnEm22Vsn49C/tvNEGhLMXpp+3
         BVjrrNE4qCS6WYwUomZM1CDOlmBPV/J2qakMFHE1atgGnMPqpzxJB4orZjHzkuB+lvtX
         qBQ/gjgNJmyYqzPZ2YpDxWBMLBZ7XPyngVwIC40x9Hr5YMcpscBGLTgMI/LOYGbs+6mV
         jTnUj/wOzv1DKtmXQB2V4DUZ1tfLoW8F1joAczYFYBufeDKc7Sw+LOx6t/6qYLmIL9ME
         z3BFZj4H3H/S1JzV/XmMvxkjaNvfa6tx3SiRU+5Mllbgzd9VTl/ADKsGElptaWKTN3qN
         Ij8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028481; x=1798633281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w4zJAKRBydDEX5KVGg2BT59TeRWZc/kNZOWCxbfce7I=;
        b=AM0/XZr2hVctZogLUr8VgwF0bM4wW8zbIV5lWsod/bNaGYanpJmXmOyEAoiqkmcqZK
         KZva03S11YiFJFB6kAS6f/ANzRVZR+uSm3kVHw9riLLi3RY/gyAiWrJjFtztALtpoad9
         7+DDgo+PZgmYAsa7knLxKXPpqQghi/BeoXFBq5L5Bgwm9jlMiwRRnWvEUPFhmCZhMueq
         8etrextrYjWk7AR1Cn59Cwtpy1tDPeT5Y+fJAyr0Z7KRqchxHen2XeLyVBMcfVwNInUt
         3nDXmyCWkaxo/g67YxKYBq16H8iu+9a7mADBtlgDd5vHZdn2yFTM/m47lok874fuskuj
         ltUA==
X-Forwarded-Encrypted: i=1; AL+hErG+Nyzcl8fHHrTgjLGCYjbV3wmOzhKFNq2egshs1VTygENFmtRoOIM6mubMMNewHRCrNvO6hVE=@lists.infradead.org
X-Gm-Message-State: AB4q+uFk5oSRNKpGUtMwTEKBtUzs56nVXYaSq8Iy0y5plQb51DdYZpLr
	rShXfSqnxdhhw5CIQVBuxxsBi1cV0uPxc4hPhLlgj/oP/6UJpMjDHHKYEW02hj49pw==
X-Gm-Gg: AZFdTZdtcJC/Uu29EyWQO0psGF1NlFa+vhGJkVeGNdTk3bpoDE8+uBNLEdSeTmPIk1V
	PjiIQXrF0dx9iAPRC3cJGHyCr4TASeNlHnnqF6GR7DUTLiGs5dg6Wk9X64lPNwoHgS12QnmMCPk
	lPNyHpv6XAnOuNc1yXEXyWH2c5N91IO8ytM8e9TDWH9MuX0Of6DRLyxIHgc05SZFScG0gFy3jZP
	yVj9pzKZ46Z2YIlfiF9diNN/xJIngmvK83hKoY1G3jqHX4iRROLiQpuRbrzn7JcosVTvvXWzYcj
	jGtmHrG0MXCaQABhWdD8gSXwbyAbLzME1W6dHt6JzYdprpVcWX52dS9JfYHut2BeDnYXLo4y74c
	4Xanx71romrgnycrZjiGnBy3HmirqxdYN92sJvg+0caZ9Wp//sDE8Y9nTIK6eLDAqpp9OK2a6eI
	kwRKDnvU4vg/byRgxkzECcZQPLSQcuMZgvFtNe63inWNPSSxDkRP8ky0LRb5m94AB+1Cynome+c
	/oYRRBCBFuMeC3K38SMrS6mfHafg6qRedbtnHLM2MmxGiCns2Mt06Th1GncJDSNKpQTJWrFMoai
	WhMBHMNUVfVtu1g24IeGXCGJyd7OnCIkGTNKm/GGNlcoTXAeZE+WvLebr5Bj08wQYwRfvN+l0zQ
	RA1G8nDSb2FJqJBEH8I9Gx0BLUQCiQe61D3lT24U9TxhTX3As7OHz0eWRqcq0QIUG9Fm4oo+rEO
	K9BHBjlQEzdEneviu1yV0L6DuQdQuTWRASfG17AhZxU4xpDtVTH3XetL78em94ygp0XBkI+9V2/
	cJLAjtxeUg1xKkgwx2FaMBOG5RLE11w2DOdEtePjV3XL48l14KYArnXqFodt39xla/0vrsg8v08
	umhYLuMrQBzAVdEc6HQLH7RGtnW1EGBHsQ==
X-Received: by 2002:a17:907:a287:b0:c55:410f:73a1 with SMTP id a640c23a62f3a-c59ea7bfd12mr369532966b.14.1798028480894;
        Wed, 23 Dec 2026 04:21:20 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 3/7] wifi: ath11k: register the cooling device of every radio without hwmon
Date: Wed, 23 Dec 2026 13:21:11 +0100
Message-ID: <b788164bc31585c072b66ceb17205a37a09c856e.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042123_046639_C1E51B59 
X-CRM114-Status: GOOD (  10.25  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_thermal_register() returns from the loop over the radios when the
hwmon core is not reachable, for example with a built-in ath11k and hwmon
as a module. Only the first radio then gets its cooling device. The others
cannot be throttled by the thermal framework.

Skip only the hwmon sensor of the radio and go on with the next one.

Fixes: a41d10348b01 ("ath11k: add thermal sensor device support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/thermal.c b/drivers/net/wireless/ath/ath11k/thermal.c
index 67246b5ca5bf1..ad3b53d992eaf 100644
--- a/drivers/net/wireless/ath/ath11k/thermal.c
+++ b/drivers/net/wireless/ath/ath11k/thermal.c
@@ -192,7 +192,7 @@ int ath11k_thermal_register(struct ath11k_base *ab)
 		}
 
 		if (!IS_REACHABLE(CONFIG_HWMON))
-			return 0;
+			continue;
 
 		hwmon_dev = devm_hwmon_device_register_with_groups(&ar->hw->wiphy->dev,
 								   "ath11k_hwmon", ar,
-- 
2.53.0


