Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936A360A2617
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PMzJ4Q4O;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=lwhv4Qcs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=; b=PMzJ4Q4OIOhR15
	S6jZ/MdNQfk0DVkNmcwGnMS4G5VN3IS1pAL7u/74YIwAss4Rv2A11nqUDrTLehL1JW2bJ+XG+lFoL
	HxCOFtwnZu2zSueSE7kCZ16OzqDqFcWETqlsChy2wK4GU5PtqnSReWUG51Vq87e3RrEG5d5HaRgdF
	p5N0X8hmcR2Ym33CakUXNZO5T/bepO2job+7nh/YN7YvvpI/dCoSy2CImKreKPK3Zn+Lpwrh/9qMK
	1h+Zc9wPzM5w2N3wxETADb4/NM0sO6M69uMfPDc8Vwn8nexm4hKQG2jUhPxUJmVe5oFavZncuT/Na
	hokr+4YsVkWRORUlsQKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR3-0000000DDba-0XxT;
	Wed, 23 Dec 2026 12:27:13 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLQy-0000000DDTa-3AyZ
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:10 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c598afac7ebso263657466b.1
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028827; x=1798633627; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=lwhv4Qcs9lMVrtIfzdq1qFD+QM36iYNTO3vcwmUyouaBhSn36Sc7BrsXfuHFk1uLVZ
         rzM3CVIxVwLQrTUDPQzSnEagSAoLYHXZuZCch3EGqqBGtjrK485GhbAkLONVw9TZoi/+
         0ZRwg/pwK/jAyr0L/zbqYpKm/crAL3T0s4EDlb7Hy+lkHbMtSEbILg3Rof/RkdykIk9N
         vJ3Zp4ja8CY5mJ9UPVI9x1tDwkvpeuqpta2LL5pAiro6/8vhhHbt6JonMyHlAzcTsrpM
         2BqgCH+GvbBjlslIvuOKqcq4r73Pw9pEgpVz85KiW1ulc4KgdFjEpoSr+eLtffwSzQhq
         iXQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028827; x=1798633627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXdBcyaw3TUs79KqxjVqtJ0aJKSrtvE+9Dej4Jtllok=;
        b=W3XWioFbcu9sv062mlbngfzxA6rUGLgEV4LylKC874eLk6/7p/6lPm21sOV3Hza4AL
         7xz13Hyp/RS+CaqnjpKfj+jx/Qp8sAG+vEPe0a35VEWmXUxCBxIAgt8PHGIGtF1DjlJD
         i4jzvd+UCQdoQ6cALgcJ9/A7+7mFDfGkgQSvIo25EbR8uNa/Ge4XnINSQaG3PZI8fOJ8
         +jm+4QMLCwWx7Fe3ZbeY2xGBeR15r0RFNR5FbRa8QP2z2nrg9pOGXhDv4u/Cpeylt/kv
         KIfMmovHdalGxGGOxA6AP1mRvB8qK6tf3jT1d65RiXDwczzwQyZAyfr7/d7Y6O5JV1aJ
         1aZg==
X-Forwarded-Encrypted: i=1; AL+hErE1YbbxP8gjH5sFf8aWATF9a9XKjH8pPS+1JfQBdAL1o6AVKIwq25F5dbd3OxdloqHg9a7c9eY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHfJMhCTTZD7DVnxr8WPiEYhpWTXr+d8HQrBXiOLyMYjDni28jG
	5cr80/p+pQps0j7PETECESZcpxAvoYn+UYTohzSYCd71vAo+VOoLSlE/COc6cqJMjg==
X-Gm-Gg: AZFdTZeTeteuko3jDBJRRiuGqDdGA+Q2Bily50EXLbU/AbsjGdvFltFuVP6V0ARRG5w
	uzi7wokcT37CgrTzTnUENY4mdbf/ME3/uOCdpOsmcTg54MMczjlbOOnW7lPA1dUx/X/Y15oaR7h
	0fnyGbCKPUlmdTbnC0yZBwanwkhiFyQxZN9N/X/OgXfvGZUg4DmNhuVR3A90zrpGk5IW9s6fmge
	mX/71tR7xdY+DDl1IgSrgu0fI5+ScoQv7v3KGJEvZVUqvqOahwaZZlmdHiNcVe6fNFtBq3MoOVn
	jWV93z0vPhkrMwwU5dkJfHFcBvdCQRtiWooRXkvz/rXh3OCspq0pWnPGfpWzXObcnvXgzGydfrM
	ObZR77dNCRPaYsnEKdg7hxq1Kl92ANs4uSlPtwuqAB5HyyW1vTRg1w0QblC+HOvDM78rTeR1CVk
	Q/q/y7nFw7LzcnjJelNbU6zDgMvmDHeiH554L47Ovem7WBHrpRFzT32w4n9U/B/902UEXSTHVph
	AzJ8O/l7Ge/6F3Bpi6YPsfz8HjEZt9Aa6tk2joo75zApLLvnKuPkZq00EJSKOP872Kp4ZQ7vbkY
	ksj8AuWFSCZgP1/FmUMkj+5+ttQ7a5w92rn1MSl3qk5vO8NpBEreTdjvcOOvEByAIgk3BtSOwKq
	mD99yqF1zLpT5aWHNHK4MT5lEsHgAyVLan0FEx2YgxCTP3LmZouzLwsKLUloUr1Gt2rZQOpoSHl
	M8os5A9k8MOdnsYBXxBv3EtXCgq4ub+I09+xSUqXqmgsJXH7nQ83W12n5ba821TetYsjnA8frRx
	nNBHevkjDrWgPKf60IV4fMFJdIJLR7rsRzeJU3R5XuGt4RZpta6NrhfkdnOZ+XSF9cp1TOKBC8Q
	ajJjKH+8YWZRObw56I8RsgCpae4I9LMQd0E+LNFB1IKs4RaWkZ4JhT4=
X-Received: by 2002:a17:907:968c:b0:c59:8e1a:c12f with SMTP id a640c23a62f3a-c59ea8111c1mr384623266b.22.1798028826857;
        Wed, 23 Dec 2026 04:27:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:06 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 02/12] wifi: ath12k: count the header in the length check of the HTT stats
Date: Wed, 23 Dec 2026 13:26:52 +0100
Message-ID: <7facf4843871bc3e66a658f98b8ded8887ab55d6.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042708_923535_ACB6FD49 
X-CRM114-Status: GOOD (  11.47  )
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

ath12k_debugfs_htt_ext_stats_handler() compares the length of the TLVs
with the length of the whole message. The TLVs start behind the header,
so a length between the two is accepted and the parser reads up to
sizeof(struct ath12k_htt_extd_stats_msg) bytes past the end of the skb.

Fixes: ad201b35d3ec ("wifi: ath12k: Add htt_stats_dump file ops support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index f84f1828275af..727f43f7614bf 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -6145,7 +6145,7 @@ void ath12k_debugfs_htt_ext_stats_handler(struct ath12k_base *ab,
 	spin_unlock_bh(&ar->data_lock);
 
 	len = u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_LENGTH);
-	if (len > skb->len) {
+	if (struct_size(msg, data, len) > skb->len) {
 		ath12k_warn(ab, "invalid length %d for HTT stats", len);
 		goto exit;
 	}
-- 
2.53.0


