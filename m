Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7364606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DMmIKQgW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=vOna9M3P;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kPDVXX4+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=; b=DMmIKQgWcMQ9+C
	V+8uI5jsEIj42OMwsei0LlkVS7FUG+jkG30mxh11wX3SusToklSagalbvZ4C41MnteuF6pPSxavFR
	tVoCospRmVl3a5d5F5mERAp2Bno10hEYs3smxGh6wbN1NP30tO5Pgu2j2Tfudt8D+eR6Zd0Xy2n7F
	GRIQL87ypJhODC1jicq2LpCIpbLMTSR2M2GOEj+qQmSsefWCrzCIMYQ0VVCoDYnIA8+46xHJ0EEKz
	LJpCnaIKdqD8OTK2qZ2oy6PX0NxbJWXsYCqKaeLQek24UfrIHOuMAx5ssNOJI6oDahTDvOV+/8/tV
	83UfHr+7zfl3nVrpYCLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRj-0000000DErV-2Lk0;
	Wed, 23 Dec 2026 12:27:55 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRR-0000000DE9u-2nrl
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:27:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=; b=vOna9M3Pk3kbnuFF1XfEZpTENy
	lSoaoDOKAkUM02fokvJZYS14z8dLpbwGxCmyk+I8AeVjiEl3wDf5Z7GwSKqzhynhecq7kN/Ocozr3
	xLQSiw5+h3b06r+Fy7IDb468FOqOMVayCUuYDbcRylArSqMB9vNlLugkYd1y27kphX+Iic3jEUs6e
	sryLQVz8a9gKMkXXcelK+Eeu8vwGm+v54z5Suw3bI6PfNJZjDjWmm0Iwiim9XxHFc7CMs0RJhItvR
	37HGNfzPijTXp0AoWoX5MC2JnYknDUb91voxqcE85kgugdyVMMfMoETBCe7PKa8DHFDBU0VbccYTr
	vEqnVfWQ==;
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRB-00000008Aab-38Bo
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:36 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c4d28f75d62so277256566b.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028837; x=1798633637; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=kPDVXX4+hYthAXVwzIa50RxP7vw6RKQIAJyf3dl8rnucI2Zg+ChtG6/Ddxugr+3YxX
         PSfN6E30V3YvtDImdBw+vQYAFUUkLh7OiBOAex5YgPbGd5cP/gYEDMWL18tLheSqgR1G
         yt/NKHVOwuuAxgG2NVWh9F23gqoSk62iL1RCxNlccxRT1qymr7x0vWXNPpKm+3zdwyFh
         w2DiRLFWS8pbTgbEZS190FCs1PbRI1rFZZIT3PDitlfiAE0mifdB1XNDGs57/R8TDC8T
         V0V0MvV8JwjluP66kNHRAjIh1QUSSN8NyJXS1xmMdx/qxzBY7H/gyhNFku1odUcFswVn
         Xn3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028837; x=1798633637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=UAmiTPQNcN8IHCVCsrdntydxEpdi2OHpsHFT4cE/lmtSnaNtazIMZiiIl+XpKr478Q
         5cWOd24Zd1fywznapP6JdMq2S5Tkl+7V7NamgLfYqaKDpvvIVZNrP+aTmqe0EGVCqb4c
         K2snEG500JC4vecv6AWmv1hyJzcxskvUhKBLYf3jF6OGaqGPYJNXHYMdNHd39Il2AJNb
         PgCtojKi/cksoSEpKaFx94LT1+r5MHtv5+KToDHsFW1B78n5B4kvbVIMaxd46fcJ+iYM
         zJa1iwvK+CIymUh460g/DxrOtaQWy78ZbFqz8N7SJrGs8Y1LxE1NhSmS0Q7CVzp64Tw1
         coIQ==
X-Forwarded-Encrypted: i=1; AL+hErHeOAvOqBe96kOg+ZskwwBGdUr39SmjX+quSH/g7JjLjOVlD3diLoMJ67zKAmMB9w7jgmeA85Y=@lists.infradead.org
X-Gm-Message-State: AB4q+uE6NvCvKpfEzRo9ATa3k0GtgcDFUFqdbSbV5DEb7f+GPDyC0rCx
	GD7wr7rV8swHRgbTKr9v/tRA+vWlG0rjZMujKRCmMEDKH8YBuOsrfy+Ys8sNJM1Myw==
X-Gm-Gg: AZFdTZc0DOxNwiPDX3SrSUnjAFhOwV7Wm4yWbcg0g3ge1mwQHPVKX/Dd6Spn2vLreLu
	+MVOQvlqXp4BA5hvKmbLI2J9djDyyQ1jlISES4uNw1G37J/5ZkjLM20gi6n861EXNIdhXuYjX8d
	4w16fRaG6TDTUBdWLpz0lHAFylAcNmsQ+h+EniKamAkMx/lAjHB0YXuGziaZWG00TheVIv4yVtO
	e6EQqFqAw2kJnxhgPOGCMXn1Z04fFs1jTN0ReVNBE7JqbexaL3OiOKc0jvx5QJh8L+ByBktls/5
	P5dv/fBSHTfYMBOVk9x1q8MsI8VLyUrubtIlNOl/vcAf+dzUy/T7ufpThaEpDko/UvaTHtWLI2o
	S4SOypivQo+QUNAK7oVUR6Okl1Z4SFuHRGWTpaeheKtbt4ORqvOJ6LcREq3DJYIoh23cgzG8KXK
	nerrGqUisafRrhC8xlisAhETQLaMnvANzZz73i3Vm+YHi5HNw/eqtrp0F55JcM1X6ZPKbpTv3Ie
	0UqotB0meLDpggI3nBh9j+EieS2NL1ysSOxP1o3fguKZBaU9OsPF6yrm3b5naNMUzVn8POJe5FW
	xgYJ/CW6dpchiuQ1mSJF3ObYnbj1qnvAW2HSL8acYwcUUwlfO3Z3MGHf+YvQZw3AGuNHooR9Qvk
	x3ZhjR2YmElasD1/L8vSNjbgVJ5mJJq3UBO3TyEgOVfGq6R3yb5jnm04bR1pcgohNmJA6RIKOCf
	dd4qlVZEcu3HYbto47J0SyEVL4m17Gy5uJUvULe8/syLyk9dsd12CNiYCMNyth7SHdtd1ObfLWg
	RnChR63Q/rE4pwUjZ6ArFnttenn9AKvKdx4VWs6jeoSywjJMEMFCjIdbYZmVlJbTlQMJOn96Mul
	//1MN4C2M2dsjlCkeZz6j4wyWYahaJMCR/s=
X-Received: by 2002:a17:907:d9f:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c59ea82ef8dmr342852866b.42.1798028837245;
        Wed, 23 Dec 2026 04:27:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:16 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 11/12] wifi: ath11k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:27:01 +0100
Message-ID: <a57a2abcde38f7c39aedaf03ea598813a98e12a5.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122722_094132_B8E06CF3 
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The debug message of ath11k_set_vdev_param_to_all_vifs() prints the
parameter number as vdev and the vdev as parameter.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 74e552149bcdb..e89b915a06d7f 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -8584,7 +8584,7 @@ ath11k_set_vdev_param_to_all_vifs(struct ath11k *ar, int param, u32 value)
 	mutex_lock(&ar->conf_mutex);
 	list_for_each_entry(arvif, &ar->arvifs, list) {
 		ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "setting mac vdev %d param %d value %d\n",
-			   param, arvif->vdev_id, value);
+			   arvif->vdev_id, param, value);
 
 		ret = ath11k_wmi_vdev_set_param_cmd(ar, arvif->vdev_id,
 						    param, value);
-- 
2.53.0


