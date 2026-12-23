Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E74606A333
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HLCGT7zO;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZJ4JCBT3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=; b=HLCGT7zOHCJ/cI
	tW5uHiQdzxIxzn2dWTg1gGwi5GNs9884W7j4I7ZmEVcmcMnOtbrxisArvjU2u/mpc2af0cMTtGXri
	lg+K0SYGl20BeEI9UbwlZEdwms4c25r2862k8y7Pi8FVR37MPMARU3XhJ2u/lwt+kBA+HBL3I7WK+
	DC+eHpI4Dzc5+kxuDQh4LJcdIZ3ibkJ1NfMpS5Dcs3RMOckzGz+BxSyP2EVUesrcMrBNv97CYjTBp
	WmJg+vL7LqdpPdNJwOwtU4g+24fqu6g7kAexkxHpVyxsiA/nEkmqIFu28eV2NbeCjLmq4b+asVvkX
	N7lkea8irGCC8cvtHz8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRc-0000000DEZE-1zyI;
	Wed, 23 Dec 2026 12:27:48 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR9-0000000DDjA-3tgB
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:27 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c59f95a796eso133267366b.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028838; x=1798633638; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=ZJ4JCBT3osk5WzQfL18yaWRDqNabbkKES7I2ix4LUP/T5keegYFXfwwE/Gm9y0Ycmj
         yTQT8bKROLCZU/7x3Bk/t5y2rVCOy409XRs5m/SXONFuLRIsCLTeyDwqYYOyhn2DRKG1
         4RwsU0csgKPHNKR3kup9wdeO09KcO9NbRALIe8180T9kkrjupvCuSDHjfFqI12ariqUA
         yooXozqsaFVBC1lLb54x43T6y1ceHIjUg8513IiOIQyRRVrGnjAPrkQ+J9+u8rVATmuK
         B+H57vHKS4R1k65I86oCptaE61H8+T4Zm1YWaThRAj3bFfVUawwRzQoO2fs95/+koRuX
         0/tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028838; x=1798633638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ROlt/dLZTycQs6lQmnqU5s1nomkwFp6MPyNv19O2Y4k=;
        b=goluf+AxO4jDz6vkmrgGrkhFlzUJw4MBTwZAgBUwJVPNaDRGPnzV7DgwhP+vNF8K1U
         ngDcpDvFAjY/lQfJfNGrAbYbPl+aZ4wI2Q6MfY5pAyaR5HqLuumX9K/qdwy8aGLVOaIu
         ZqgItAl4yiFuzeyV7Ue37t+fkIkI+P6Sfmkox4ZAJLB4gsJes9hCGmmgKoRHFtoONtvN
         1FJaI6CLSzHaxvt35bscRWmnudzwY6iLx5ubTU8HZHamyXOcIC2ZE7BKlGBAe94BOSH7
         Dju4sOY3facwVTvqQm3ztb2l7bG03Fcms1h9asLZugqFCSbrNAgsLvETQkn07AEzLCaS
         V5Yw==
X-Forwarded-Encrypted: i=1; AL+hErG2arKX+tgEEUvj/GIzp9VDzkt5BYoP9kyonkPdzyIQUsZ0/76haKH3NcJbaROodT7Ngvnk2Ic=@lists.infradead.org
X-Gm-Message-State: AB4q+uFBnjNkb8NLQBZPVnJ8q2vhlBNL/NFPFxrPChdY90YvqP/JBYR5
	Byo72wgS839deWpdnV1DK4TpQbOaoC4gTkorPg+0NFU0JSX/8PlP/Ho8XGLewo3yfA==
X-Gm-Gg: AZFdTZcq4rkNJ9Hi8G4aYp67pU/9wzZnDSG+a8LlDBJ8JG+Q/zu9qPfD6twbJnatjUz
	0EQ3Hk1UXo3tHBwlui5FxvwK1XQ2LtkRxRA2R0KFlx5YvIy6kCt5DrZ5iqxAH7qphYwETvHQ05Y
	xYWgHkasePmqZOTj+6Rj1m+I0a3uZVXgtYQsGsN1mJchNI+IO+31hZoD2ZQzz1weTx0D3L8i6Ws
	7zhZZJO3oMg1LocZBcxoukLyitgfWLSzS0bR8QPyFO4Zm5voS1BJScYmlCB9v4CmaFU1f8uDVSQ
	EQX/xCgfMnoYYeQXRTNbInKmXzjOO2hVkHYpG00Br3PoPT2Uxg6bFpfNelH3Ilpy97WjnjEzTEn
	0gHcsoImO1gJ1cw5c9cA9uQpFLV30hMWPAYrTW9yDkndhrCpgGnRthlZp3koaTC8nd0PmyVvZG5
	0JFCMa/dT8LEpLtsPr1EAyWCnDu7FnRRZ2ttU3Ul60mc+dFN9Prue1CmXnWBok8GULrXlZV8A91
	S3TFQZwvp9Owk25xp2nlJH/iGllFSOg1xR8ybx64V/hh0HwjdMo++Kd0KcQ1eTQeQb7d5Tjmtbj
	wMLxX4EaAtSbtFAZO5CoDncCVTb8G2VItdI8X/aEc/rx+B1qqOnhav0SwU7UBFj6XEMtk0tSknD
	WadI5s82XHPTOZuPebrvyovYcVdp4LzYp7a1iZUQalZg3GLYxqAnftQmvfxNr2zum6BGpSIHeqZ
	IQqEZXUZr6we6RCPxHgCmcrjXp27j5rHbSEuQ9O99GeSctewl8T5Pfo7hJKbZl+mSYcwRwDhdEs
	OpvKTVtPzTL4oFBt3UtBeXHrdIdZcIusBJrPVDUtqM5QXr5Ni4CF0bIVk3QQSk78b9vep/7MEn2
	Vcb7V+pv+bUD1czVw0cVbiThSEXKvHOPRg==
X-Received: by 2002:a17:907:180a:b0:c59:97b3:e37 with SMTP id a640c23a62f3a-c59ea81658bmr375589566b.23.1798028838326;
        Wed, 23 Dec 2026 04:27:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:17 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 12/12] wifi: ath12k: print vdev and parameter in the right order
Date: Wed, 23 Dec 2026 13:27:02 +0100
Message-ID: <ea8002447a928bb1f7a5ab9b796b5c0497354976.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042720_029057_6BE2C9D1 
X-CRM114-Status: UNSURE (   9.03  )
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


