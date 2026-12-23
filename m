Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403B1606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qlffDzgw;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Ygrz5BU/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=; b=qlffDzgwS8Vag7
	0/KEybr5nXtc8MWyQ5lKaYwTP/v7IxUzpUTQJkwAZJ/tFEBHgfaqmYrkl54+gh6Ct1oIq7MlWlxT3
	Fp9nhiBvjUgSN/UZs+mQTxUwbK/e4ZSp2CTjzmwlwkpgnZRJsXP/tdobET1OAU51TEBnvzJgY0ktR
	kwgPqwRXzx4GDJW1TJjvk8E7WqoHKzZMAwnNkcr8MJoF3vADj6tC4uOkk96hKOFmESw2opa/2aIew
	ujf44cXXkjNVIJIQAKOG7Q5yW9/cfUmyu/i3OHJ03UJMk64h5Lt1Q2pmJFuxWEch/9CSKwZeVDREd
	0VvdA28HFYRt4fbnGo3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLlE-0000000DMll-24sN;
	Wed, 23 Dec 2026 12:48:04 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLlC-0000000DMlK-2sev
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:48:03 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c566eb60272so299545066b.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:48:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798030081; x=1798634881; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=Ygrz5BU/Wg46pit8FOTCsW4rSTQ2syL0juUzEAdVMXz0mjyFNqiJhUdvYLsme0eOOT
         ebcHUbTzrglPqqymujAlAUvkOZvceOyFvTS6bdB9g6okvTdMvRb64A+Wj3odjR84sIyQ
         mnNUkVq3oByJc7fHjqva6tWCFr8ApFWp1mjW6GwvvFJ/wGjuo7eBBoXXsAb3ddbjaEYg
         zR9YyvORJraxjX3811d/aT8TVEUiyU7d7v9g9hKXbkyGU5GrO3e52DWjOm2NfwGqHa/T
         f816ZxqNEdv+OlhbnfpnsYTLPy+YOD9gqlxDsFVEqpgyXJJlSWlcbNzRX62iwuZDSITJ
         mIVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030081; x=1798634881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=amaoszMM482DD5dpJkv9ixiT4/9hSJv8mHhAt6BAJMOk1h7iY+5UQYEc5BuUCrRJpC
         uoC+AglEldeURej4C/5OwwBwhvfiISpWEebdVuZKAdXO8E91JOuGKmWVoSpBjAygV8H9
         wQAHQWNQwgV/vPseL9oDzx9uDa3SO420XSbMjTB5CamzIAUj0Jeqo+rXM6rpuCbscxCx
         YyOnrvwffXFDyalkQ3OWqwn109tUz+hxzLin0F9ZqiGtf72FHBfIQld/Qx8iUy1OjXh9
         q0f5LiPqSyhtObBl8dDNwBNOG3tO50jKEkeIj1skJtVf6iE9DjOr+/1tSyF0iB/Q4iaI
         g6MQ==
X-Forwarded-Encrypted: i=1; AL+hErEhDpxYl1qVp5R7ukx9HMV/N4jG9KKWM22Ql2ZV1z3vSUYHJZmh6uMVHJvKMIbciLx5dQsui4g=@lists.infradead.org
X-Gm-Message-State: AB4q+uHppXFzJy+Qhvbjf6QUFZ08NxW5N9VSvHKsJ45m2x4aEdiwrvj5
	F30oE1Ppy0JBMXLDGcSN0Pty5QEhP1BXecNauIfPc3/oga47Jt3OFmljlfL+/D2tTM0rDeQTxCC
	qc8QvsTsE
X-Gm-Gg: AZFdTZevXdjJ10A2WwTWceV4rLhZxBM1Yu+W5QGUzPa8aKB/5qlT3VcwUY6zzRbdpkP
	P62VAz6aerryE3d16Zzh7+ndjseO3jEDNK1XqlIjJMx+i4jw+2qOg39dHJa6FOJDFYtLLdW4jgU
	wX+YPvhCRStgFrnesAId4p5XLULVWoQmQpuAPTqWEIFEaOWTRLzr41Fi/5pux4PgCIeWnAfXCFP
	C7z4Qe6JAMVW6NHwd40MsxAEg8C8ousblIJDJiZD6gD8xikqf2EZKYlXQ4bcHqJ0U/QV+v7CKOC
	1XfOyai+lL5isWLaXiv0vQ4VMj70KJgQ+JiXTtle14A4uuBXeHi1nXQeZZKlMJGtfgH0BJdZUQA
	TpmurPIJXiCW0AD+gvLyB5ofTXBc0ODEwxsu862AXZjK15oSiJmjlIOoLc3e5PQEJPfcb/TzRrL
	6WDMxvv5RRFa/BXF5L9myjMCEU3CuXdifQJbek03MXHQzhTuIQwdlo8PltNsk8MIiReuNBzZsXD
	uxLR0CwrNXDYXy5FfiDB9oChkJIu6HILBHL0QUm0ZbZCu6rKFH6tiIBuUHa+nVzh0IKA+juO5DD
	9xlHBjDsFSMakxwKI98DYT124vqHW2WSqN9yecpFDf1SmIfvnJRqmasvqhswvUTtRdJJuu4Puq5
	nuOX1/6u7R2GNjxPVm/Dr7kJExLMy/pFJyS/Vj+DV9Bwo3nUy8fQ7T2WTYVKAszw2x+FdKT6KKb
	owCh3IRZcZ0kFPRQEDRTUwF6Mm0Zxz2aFOfY6Fx3iHsKbivjbTxwiTNqCxDJkAfFog43hg1VD3Q
	xJP4lteksopWxGgja4M44BqipWW3HmlzO0usNKUNRkh0VEAeorGB642zlDXyrwy8vJooCFSCZ76
	KwQL27IwXOOCllzM6pfwRmog7waZ3XYE1A==
X-Received: by 2002:a17:907:2d23:b0:c52:5452:10c9 with SMTP id a640c23a62f3a-c59ea81ac68mr383701466b.31.1798028529330;
        Wed, 23 Dec 2026 04:22:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:08 -0800 (PST)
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
Subject: [PATCH ath-next 12/12] wifi: ath12k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:21:52 +0100
Message-ID: <ea8002447a928bb1f7a5ab9b796b5c0497354976.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_044802_752492_123F2AA3 
X-CRM114-Status: UNSURE (   8.93  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The debug message of ath12k_set_vdev_param_to_all_vifs() prints the
parameter number as vdev and the vdev as parameter.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 429925b6270d8..8dd4d05bb6ee8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -12790,7 +12790,7 @@ ath12k_set_vdev_param_to_all_vifs(struct ath12k *ar, int param, u32 value)
 
 	list_for_each_entry(arvif, &ar->arvifs, list) {
 		ath12k_dbg(ar->ab, ATH12K_DBG_MAC, "setting mac vdev %d param %d value %d\n",
-			   param, arvif->vdev_id, value);
+			   arvif->vdev_id, param, value);
 
 		ret = ath12k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
 						    param, value);
-- 
2.53.0


