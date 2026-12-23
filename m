Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEFA606A31F
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dhOU/t2T;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=s/D/EJji
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=; b=dhOU/t2TTNix54
	G16au8iWx1bo7u2seoKopbtEYwmwvqDpkDaHaid6DCIzcxZnY1eU/vhJSkXK1L+/Bn/4M/9uWVNEQ
	PgeTMYddgrRwxBH2aBklb0VQPqlZoT+Em6Fd+CNZ89TdBbK9s43BA8mya8twMowY0XmO5175023zy
	eB+8hBsS5W75saLllyGzLUpiD1HeJQHMg6UoGK37Xt5WXaIawPMiZCUTY55S62N5zls812F8l4dF/
	lbWRED/Rh2RHCgxiVxuabagL1J+1e7PTL0V6e9daS6nzw0HiweH31cQ63EDN/0KT+JlZi1SdjEouZ
	g9GcoB9V2qaiCciEMIrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTr-0000000DGwQ-2Bgl;
	Wed, 23 Dec 2026 12:30:07 +0000
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLTd-0000000DGlV-3nSs
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:30:06 +0000
Received: by mail-lj1-x231.google.com with SMTP id 38308e7fff4ca-3c3a4fd233bso5719521fa.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028992; x=1798633792; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=s/D/EJjin6GrqkQMoRSyXNboIz2JZ3nn8f9qDHn3ieg+qzpCFoo2gxiWjL9fKlBP4s
         H2CycVmMJF+pLl+s6CtWNiyqGBMhM0Ee6lvW6ORTEzZtlmMWboCUOzHiDNTgFNisXDLV
         liPovlo/sDASQ5I8tlFghjnSAD+Q+N/UXk8HpikQPPZ4y1G/1yL5kH2RevLYZbXFhnin
         KQl2aSO/HmHb2mJoBl5OoNU9cbJpQ1eEw+2li6xGI3VBuhYRSNLjWPKbYg0EcfaH/ZYZ
         MfMZCB4JwINhjhERw9OweVkN4pb+fypw8LNZm3kE6yp82ycQtXrr1jw0uD9K/ZDUG3M5
         GZKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028992; x=1798633792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKfTChk1emG2tN/GBP5AEaIEPLCFu/NPq3p37P2+oz8=;
        b=10qf4LCsoqykopcIXZGDL9DIGBapC22Xz4GfMPJs+aWMmc+x9XbegNP6gO49RxMtXL
         26Fe0jfGl0q27kjAVdbHf9dj08pAlCeVK/7lXYVczbdV7Dp7O9nnUU0ngDgBpB52U7Ql
         EgJwuZfa6Zz8z2KUiIKtAbkQ1sNIu1VQrDv9rt8NieUNjZZI14QmZN+BfsTkg+7mUrXK
         BzCFHfKGxJQ4ybeQs/lDh6LpqzZdWxTTl8aQ+CkDzasAY7SbGH7m9BzBVMRwgW7W1YaD
         FtUihd2hkBzWvQ0VrHA4CQHMJJs89S/KJ+uNdb00+K45YZgKiDq3QEEfXs79wvYFgudQ
         4HaA==
X-Forwarded-Encrypted: i=1; AL+hErHdDSC1vfvf0RxVw299XprkcRS+2a1kyuy9xW9kpGsiuDf1vFy6lL/Q/r1XJdG79Bw2CqCFHk0=@lists.infradead.org
X-Gm-Message-State: AB4q+uH0BvUf5uykTvCsP7qaQjMnj3mt8N5GfotYNRh+10bkE2JhbfY9
	x1Hs0Fu2EPAPECMkr6IHSPKqXO3Fc6x/kOizhVE6/SSwGvSKjnOgP92HXon0sBB1mKMRbe7zd1x
	DHe2MUjj/
X-Gm-Gg: AZFdTZcc/Hrxbd2Swr9r582cro9RzFUe1KVIDVedIxXpXA1haJ7pS27ykePKuHnaZNi
	6SmJXAu7BPdf5UZ+u1oby2t5I5i0WNVuoqwZNjMx4/yDM5sM34ardILJcw3/qI9bHwa+IWcHyDI
	fM09q8EqDRi+fLyUIjx2mhb1HpIEE5O7rl6DF25q0mRXtISu6L+r1C0SzUIp3bqXgL/xzlRyEiP
	Hna+NuilXOjcp1nfVWu6zXfAPEKB0jjKFOhBsf6HlzsHL5TLmqCoI8VGN30uZmvBIdnLg8mIAGE
	HJh3zfTsgbVucKpxC5ja6SCf6TIo8qYxs8FoXVfVZDP+73JR7otb1AasRiWFLnnAziLXev10mp1
	tDfDlcOP/63wmHDNKk/h11JdZHZ1/3ijdKyvqn7gy1L+zAZnLvPharwHvAFzRj26zWXSP8LFgTq
	rUsPYQfW14l236HMW0UD5qlHEFDCNxyGyJmTbl3zZdNlvWqVb8UcMBMcqxdO8IZb4wheB2vXFJq
	XSXkVIYw+u6ALBurfToucGUyvcjIwVoGGcPMAKvaMnRZUq/CvoRVU8CTzXt/GAps1NzytX3hUAd
	F2/TOd9swMEJijD9iJE3iIZjmULergWXSRb7swB+kMWXM9XQYvxYmhbQrSqbwYLLDvWV7DFQWlW
	yckIylM7IhF1fX+S5cG+kE0H9u61TUAu20kK+PvMgF04Iatc5ZHHdKZ4gUSaHRHSigQWBNOjmxS
	asnnWHHPS02Pqm3go7lGYGbTa65KVC5eDdn82e/Pba7uvG0V5aQwCsymmkltUsnqdtjAIXiU/rh
	iUKLeEb9zjaIwv16Rf0YxZvWNPeh2OX84LQlqmLxiDdmacFb456GyBAKuIuVXV8Eql4hrjvRHvg
	AZchrgSaL+Jwm/qDo+/w/71Fh02Z/5Ieew==
X-Received: by 2002:a17:907:85a0:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c59ea82dbb0mr441559266b.45.1798028528161;
        Wed, 23 Dec 2026 04:22:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:07 -0800 (PST)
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
Subject: [PATCH ath-next 11/12] wifi: ath11k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:21:51 +0100
Message-ID: <a57a2abcde38f7c39aedaf03ea598813a98e12a5.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042954_567415_2427F7A0 
X-CRM114-Status: UNSURE (   8.92  )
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


