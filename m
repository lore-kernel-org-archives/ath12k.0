Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6397B606A33F
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vjrx2EzX;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=JSWHVRQG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=; b=Vjrx2EzXvHlrOs
	0NobWeMCS0PXoEEh9mOZD578wkh1wVgTjLe0LtP1nm6clbWagAgUY98fraixwrhnB9bozkCrnZ2br
	J5Q+s2mZqMGgMa5vsPunW86xGoBDf+j1mAFwnz2bv8Xo5Gv2NxMSGwR+KstT1kcKDBieJAUdj6S7s
	wWmZLQD0rIIhCcD8TX7wMD+oXei0BkrZLTda5EkvbORouZvfl8K553Lcam1IVmz/b+7vha0hBC9im
	wERuPyFAyAWZwkLLwpx6XKm2+Xnd7vW4CkKM/Ffnamn12kGiLEqQjzq2/yej6SzkmJVyJMlt0EIwy
	643HzxWRB8++bvrdGTkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLMM-0000000DBC7-3xSL;
	Wed, 23 Dec 2026 12:22:22 +0000
Received: from mail-ej1-f52.google.com ([209.85.218.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM9-0000000DAPe-0PSm
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:22:20 +0000
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c56c646b924so273736366b.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028527; x=1798633327; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
        b=JSWHVRQG43thTSVdVxWyrjGV/C8lgm/m9JsGQKRhLVWMcPqt+bx2//uch9W9WEx/d9
         eG+cSeGtMMla3Pn8MmCw6+yC404GV1GKGhPNXRS5LaoW8qWiwykjolbeFn0T7DRAdrQY
         C0N141jiTh6KciTOmae8f5Ho0j4Vx84jsoJPGzmWF3TVp+87nelhk2ogqpA8HMOmFHNZ
         5KRI+d/AcgpAZ1qmdaxayvMp5a0RbUgaDQRem5fgYPo3xr7PlhYsVBKNTByQ0HeEeMBi
         Rzg9GxfPTmR+f+m4AvJEM95fLc+F8tc1T+DpMq7bxxLJnwfDGjBjX/Kq+qubkBPPTd1n
         rXQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028527; x=1798633327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uBd5V4oQVyhjX25gUc4Be5+1WbG+nVhqG/+uZ9hC6V4=;
        b=xDRpTWFYh521JadEahcDaEuzo7CjLPdYBdbV3nSRAwtUESJaLB5Uqv+zcR8GhOMXPD
         +I/fb4OduIWJHDcokaUBsNy7F87tkGwgCzbV/R4pOvoeFAx6znP1OAirfrgqSlPY/dXn
         hfAM7q8ynsNjGypBNFeVy9G5DtLTTsktW1l+wL+axaxiXBVD7mjM5H06zUb55SKwrwVQ
         7nhFu4fi5B6crzX7ujgc0X3OJ/H1cAKNrRlB1eke8K8y00Xum5OU5naPKlcBF9xoVO/q
         5tzd5OUqtergWhpgGGSpTJtO2+tVpwc+v7pwY3gp+0RRpCKelqQRRG/oaRHVkLVDErie
         LQZw==
X-Forwarded-Encrypted: i=1; AL+hErHGGo/0EfK2G858pbS+NBZLjGe6NokhbO8bMWdQYipnf2yJzJBgb9FkNiTqvAkosqR8JB7bZFc=@lists.infradead.org
X-Gm-Message-State: AB4q+uGNumQP/OkEAh92re8ynHMmaWypu3Y9PuwH88RQH2GohJjNS6hO
	kBvpVlKW7bzCsxyEgegBQc/1lnroWGQTGIHmWd81rgoDqSFjuPEQgKhDk34DdFsqdg==
X-Gm-Gg: AZFdTZeIyrLImBWzwmII7gMun9snpTKlGB81HJyigLUNYyus3oXI07cCKLgk+s3mhVz
	eoP3UYyVTUp6BtxuODxkBS/m8eTrMwqvyEWdUZ1bhxt9wKPOFul8D9rwZ3g1cnZQBtiN/WC2E1u
	Sy3BArcIREvcxeLAyAn4TnPty0UzNGCxIL0LzaICtzpye0tk+xBewrfTn5+vXL7/h+kHIOSMKd9
	F3efYWQFzKSjqBzP2r2FC5GwHtkmDe7/3Tn3fUMpmLkbx2ib/SYBvwfLCYzOl//vrb83j6BR0/N
	bnYYV3EsCvWphYAqsyZSJ4prlbZq0jvZDGHnZ8AoVJYWhbx/5X8FlImA3cI4Q653tgFKs/H3soE
	7B9rFTLxf12icaqbNI76j3lvTcicyknUQ8gqp+YRmt4MJRSIXmrhEPOYb3lhRQmMPlhYCZU1n83
	ywRtIUhmimotLtM1P9nKv0H9Jk40J8ysn7Ids93Tm+pqwsyD5L+2tP201dBrqXE5KQ4G2jhyRql
	KYz9pZEsZmaM5P85uncYIs3+oZd2xZ09AcR0tgiE095axn3UYYz06dEmNbg0cpsXFDNowk+hmew
	kad7VpmzY/Xhp/62AsBo9NtN1Y3icE/Ked72ZMd9TmTjXFewfi2Lmlu1i0d7CqgQueFbxBodc6m
	TWo0M7gZ15xN872na13nrFyr77oAS29DeNi28vhehH1wr/4vSaUMByIJ7U3GrxUfmGxdtFxyivI
	c96BPELL38HtInQ4PLzomDgvGDG54UpUD3cUFIOwuqgSVr4KcpocWWdYFHvhz3K/yUx19YrhXwL
	DYUQiQiZTjX8/c1dd+py1O7AlF3Wju3HZkahtJLCA3Dz6xBwKcfgQlV+QmifKE9eRTzjMY7K/lu
	hwU6HIRFzWxPbThiifdSFy9onC2mpEeqpw==
X-Received: by 2002:a17:907:3ea0:b0:c50:e9b4:3c9f with SMTP id a640c23a62f3a-c59ea80138bmr357611166b.14.1798028527080;
        Wed, 23 Dec 2026 04:22:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:06 -0800 (PST)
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
Subject: [PATCH ath-next 10/12] wifi: ath11k: trace the whole PPDU statistics message
Date: Wed, 23 Dec 2026 13:21:50 +0100
Message-ID: <310ca37cfd89bd5757f8c8637ed59b5267eac0bd.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042209_193886_5E17347C 
X-CRM114-Status: GOOD (  10.24  )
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

The ath11k_htt_ppdu_stats event gets the message from its start, but the
length of what follows the 16-byte header. The end of the last TLV is
missing in every trace.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index d3d812408b9cf..e842229cd3e35 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1586,7 +1586,7 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 	}
 
 	if (ath11k_debugfs_is_pktlog_lite_mode_enabled(ar))
-		trace_ath11k_htt_ppdu_stats(ar, skb->data, len);
+		trace_ath11k_htt_ppdu_stats(ar, skb->data, skb->len);
 
 	spin_lock_bh(&ar->data_lock);
 	ppdu_info = ath11k_dp_htt_get_ppdu_desc(ar, ppdu_id);
-- 
2.53.0


