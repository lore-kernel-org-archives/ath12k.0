Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE729606A33F
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fKeCKzrz;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sTzIOHvs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o3e9xgWCz+7JobDNy/eXGlFukb+/U19Si8GAdj4L4aM=; b=fKeCKzrzpk5uiM
	B7xpV7FuYQ5cNJmy0+NpOziXaQbh46fWqKQb95pNBjj+FoiuJBsKcBGQyTEGqtq/hcvhjiL04xAww
	A4vor3+nLfTy5BYcBLRCTSiPwm7dN1Tx5hps9Q55slaFzNfeTTupn741j4dHKzV9kqogh0DucHUHv
	oqU3ibX5gxytJtGBisvJGzuch2E+Pd6ADka1bnlfByhAPmqGHJg6gQfBSJkU+gSALFKQnoswrZll6
	r1YByS/+AtWspAskgqJg/XvQ1I8vFmZzzuXmRt4hMJt5EkHS5EvesF/FWu2M+9sHZFh6pBmBIHmiu
	26QQJJGJBVzd/WXgZQJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMr-0000000DTtk-29HP;
	Wed, 23 Dec 2026 13:26:57 +0000
Received: from mail-ej1-f49.google.com ([209.85.218.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMm-0000000DTaq-1Kuw
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:54 +0000
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c598f0c533fso270388066b.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032410; x=1798637210; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o3e9xgWCz+7JobDNy/eXGlFukb+/U19Si8GAdj4L4aM=;
        b=sTzIOHvsDTjysQaGl+iKegv9r2oVbKYtxdxGMPQ0iBFuCHodufMw7+bUXkaN7d2l/P
         DgTE7wZGeD7+PuT1vKU+ZCcmUHQoC9crKRxkwe8WhPfZMpOEipyiXNXbonX4+ZC1aIFd
         4F31dONZk2rVPJDx8HCUNl5xTbnf4AqNPbcSkWsdiX5IHFo6pqiIQDzZCJOALDSVy2bD
         ZxGlnOnBgiUPaqx5WDAimNikCWX3Us/aLI0I+cp5LsqL5CiZfHGi3LjxmV1I77us8j2r
         im0gjzKcVG/sHSohIut6n/wDlzJ/gc9A5xlbYQ/bMMHuuS2SXUJI9FiS0JN3MgeveVya
         +zHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032410; x=1798637210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o3e9xgWCz+7JobDNy/eXGlFukb+/U19Si8GAdj4L4aM=;
        b=ErDGMSH/JhOqHuX1e40KBjijb787Ou4jCOS8iDGVhzoJv/V5o1dj72lzzA5H9XBvZK
         04dYHGatvxvbz9scM+I9ZxyQBGw6TzXyw+v/8yI/8lZzdqtVFAzi6wErTsSa+8HbnUFd
         iC/BaqfriFWv76uZEDkke3BgPIC+ampl7+fdZ/ZGWOiasd01SrIwv+/tc8oNM2E6L0c5
         57sQrCZsfzvdfu/HywAy07oY+DsPX4KR9IZLB175SftvKq3DtHoKVVchAqlwo6hP9086
         8ab+WA2dKFWZYObFNT/YkNVR7/5M5858CYgx0hwQd57IvSp0cX/w2rTGkyf+5xkv2CLw
         gLjw==
X-Forwarded-Encrypted: i=1; AL+hErF7WNn9KHP/gpmNx+T7gCW1P04gRrfNE7io2D0C++aUXlKlyVr98/ZuT28qbG9P0DCiguynnQA=@lists.infradead.org
X-Gm-Message-State: AB4q+uGOxOdWRiZ87KVMpVaQqm/+krRCSdDySWhQiEtRUN5rdNZ896p3
	F4kMnrXgNrFLJ3yCY3o0ANjzS2hdiFDdWDoULpFl1255ksFgvSfD1tb/787wPiorLQ==
X-Gm-Gg: AZFdTZfeF1atwna5WRxxPNzCcdGGClM8oBWHeZPvtAqfOJHhhxBTHa7r1d7/vpBfKRG
	UEDFVAv2GecbJDheULZiwllvGLDcKokR7PNiBoc6w2Ln8YEobMNuSWBkEOEOhXUh3kv75QQIF9C
	jlavz+cBnkhF4hssthmd3FF6cYgz6dXBqquF3vZcrZpCJrWUkSb6tFLpJ3WO4NXVJXoj7/6rBBb
	dCiMhMkAoP5e5Qh/FOA/qK3dByqV3WLjAUJWeoBVKU802m83Fe9WpKRRvb7SwXdAKjsWc0mQQo5
	PubggA3VlxWHT0eBdFNYb15GIedhDIG8DG19giaxcAbAN3Vxk6bJdEwXFZ/+lTrD0AbsB6LayNb
	qdZ6KujVXO3aLdRszr0WnLr01+8HThNmDoldVyj/d5i1GBuQ+4CcuE9qoW788SrwlZSEHi/CnOk
	fpH45gxwubdCoc4unlHKSciIvP+GCKgE0OIC21u0bPfyOYCCiBHBufBWHWlaakpgYK9dKFnndWK
	jwa11syxehKN8NqksklN3R5frtU5io9pWRRdhP4yi9nQXvc5xNrBkqkYkXvKRilyyYgm9MGK66P
	rTzB4ZzsKOu1xY3lbp8Ed+0O8YAXyiY4+8hKSwWaW2te6z1EWDHPyTUEyIPuuOy6RxsVwrrktzZ
	FA3ZymeeaO8r5QrDsvIw4udVn2JOEVT73iP4qgLNKf7vRNQrYDdYEzuh9zXpZGwlJHnTFTOV398
	+a5238Gi6WU4jrOYVf/q0Ph9BrwNH56/seleDZKuBRTyP6YpuixUHQvlmHGhPUb3upYMnU4OVPt
	xJQ7b00R6lcvaKd7ug+ep1OvZWj8yRxEMiB2XUU+elEwLlf27ZN+36cAJJnHDUj6yuizjL1wCPP
	wbouSNKaKyxH1GNjJVdPYRKwJodQm7xTmk0=
X-Received: by 2002:a17:907:2d2a:b0:c55:8652:d134 with SMTP id a640c23a62f3a-c59ea7ffca3mr390300666b.13.1798032409958;
        Wed, 23 Dec 2026 05:26:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:49 -0800 (PST)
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
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 11/14] wifi: ath12k: free the TX buffer of an unknown HTT completion status
Date: Wed, 23 Dec 2026 14:26:30 +0100
Message-ID: <dc96014a618b1abd49190b16bad3fadb02c66e37.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_052652_395977_84182F1C 
X-CRM114-Status: UNSURE (   8.29  )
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

ath12k_dp_tx_process_htt_tx_complete() warns about a completion status
it does not know and does nothing else. The completion handler has
already returned the TX descriptor to the free list, so nothing frees
the frame later: it stays DMA mapped, is never freed, and keeps its
count in num_tx_pending, so a flush waits for it until its timeout.

The firmware releases the buffer with such a status as it does with
DROP, TTL, REINJ, INSPECT and VDEVID_MISMATCH. Qualcomm's open source
host driver (the WLAN host common tree on CodeLinaro) frees the
descriptor for every status other than the ones it handles, and treats
MEC_NOTIFY alone as a notification that does not release the buffer.
Free the buffer as for those statuses.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 28bb578c3ff50..1d0ea8870adeb 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -618,6 +618,7 @@ ath12k_dp_tx_process_htt_tx_complete(struct ath12k_dp *dp, void *desc,
 		break;
 	default:
 		ath12k_warn(dp->ab, "Unknown htt tx status %d\n", htt_status);
+		ath12k_dp_tx_free_txbuf(dp, tx_ring, desc_params);
 		break;
 	}
 }
-- 
2.53.0


