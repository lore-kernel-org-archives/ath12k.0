Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D24606A6B7
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cvXgR6A8;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EE1UcezN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VEBU7iNgU3joBINqhszcRkOauRj0MsK8C/EK7G3oXhY=; b=cvXgR6A8k+0Jz2
	nbkF7QVET4obIvpjoChTWvgOBEQeBrNUZXz/o66sD6p34xxuZwtoPz+j/Gc6aa8c1+4mbEM9HpiaA
	x9sMSeL56MG1jEeU0dDT1bd6abOc/ZJ0Siq/SYldYKhcmhL3ah8zjdlrdn37vlj5pBGE/DJMSI2Q8
	G1+fy8X/Z3x3W3x/8nX9cTppwqDFg9rszCvIi+qLRJi72MSm6ZN2/AWdp7o//Uxw0PUgquhmaddwh
	JgylFUleWhMgCBZOL6xtD+rUTx2aIojuqgQfaf3eoclYPFzXKd1DIlVI+mP/lOro5VsFUO3a+ZHYz
	TadLXuDCA0FuYFsyyNzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWG-00000002Gzt-2jIl;
	Fri, 18 Dec 2026 11:53:04 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWC-00000002GnX-1OXS
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:53:02 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c5198302d38so300772966b.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594778; x=1798199578; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEBU7iNgU3joBINqhszcRkOauRj0MsK8C/EK7G3oXhY=;
        b=EE1UcezNP2wSNb5vLDpXqardRU2rFhsDLlnUenFfdS2rVKwyntWloEk3fo4hN+Rj0b
         T+q0Uxwk8Vm7TFtQig4Cq4F85N+XaPGd0QAha5SqWVMWXc7GbWi6D7PL0uG6d4MtRX9i
         2RImWi731LKWtRCjAn98jr2jit7BbpRZEr1UJb4SbcUs4ubTIFiNlLAx0vhCyaC9mqdW
         icvNWoZTI+xjXB3XgjBNqSiNL9o2nHI6FR8fZOaf8VPGShGbAwvyZaLe72RUPKvtEnqo
         U3V87vNrkrhSKVsyTI5d9Wp8husx4PZ4yTidmldhsCNugqWJWbJp7DstzdLDBiwlDHlS
         mehQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594778; x=1798199578;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VEBU7iNgU3joBINqhszcRkOauRj0MsK8C/EK7G3oXhY=;
        b=Dj0ONpS6W/DHwR+HoR1HDacYgzvj5rdb75emyw5RFWCNiii5zrx6aC+KGTr8lN8Gw9
         Uh+sy/mtH0dZVIeBoVSeJjQUCBYGU5I9pvtGXlMNHXuqZDzLz+26uDtcbq7gBDiOERUm
         qeY9HehULeoOH8Bb6ykPrp8Skc2Q2zyLmFiblY3iI8IiiQ3Jv8dWyVu+yxVDN50TuHCD
         nrj2CvOlS3OIWF1kZJyvbjHcxXHZEgdeRez01DpJFl6+tOusIM3yOawKtBappzcGQZfU
         jztnvS9db9SdiqITzojE0/fOPYpx/bRNvSq1glFw3ZcXf7cbq0UDUKPYUcePjK21mzdj
         Q1kQ==
X-Forwarded-Encrypted: i=1; AL+hErGN4+MwoKjl/gA4tIre2yLb8Yucth8XqClyyWb6xQuCOaM9abSgt6raTYR7n/Qnjcb3F9hb3jI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEzi3UrT44dpUj2iAoulN7Cjl01Q4N9c9cuqtXX04gslz3A86br
	Pjc0i1QTuX59vvy2mq8Sx4FxLreUZy1Tx2CwsS2mrVww/kLUnkDbnXpLWtUG3YCtKg==
X-Gm-Gg: AZFdTZc6F4w+uTKD2kZZUtlHf5Ve/PiWaKxST0W+2IJhOkIVoWC0+OAT05iUYOejwIX
	ASl/oIhQxam5NDqrqc8pRVpYsRfLEY3IPEOJK51H02kRGiRNlElxOpU2N7J8HmGVwhSCv9NVDII
	Svt1W2CoFumiOa6yKSlEmh0k4nvFqYKcmjZEEQ9e2KB+hfp6hq0htVpOBnW98qlB0YECM6Rc9En
	Z2Ay21OJcc+DagQPPrndex+r/UmE4foI5efDGYtPnPtY8EZ9HqqJqfwiqJDHDhLmQ7g+GfZGuiZ
	MB5cpInZILV+EcIDgXmVsWoYn8Jq3NxDeAbA3K+Xg6DtQMomr8IZjcTKjl2loTlk8qD4BKdCwl/
	wSeClFUlUb7zcfiiD5VzH7e+DubC0+DGNqekfWFzMVEPCSGivLjNrYLgSGJMC36QBSLh74E5cDi
	V9Ih9dztuhriorMsq1Nt6IwnHEibsmLHosZFYC4IcAompDZHhtqSreKt6pIa1RlOz5EgPqK/Pzb
	1UUzodvJJMek4j+y+BatoLKwjzEEeJHQ6iXkGjB+QZ/X2qLyNnJLp7Liw9BjxJf90r5qubvZBun
	HWdBpvu43J0+mpmCzqmsMyY/7AOdgkS2QFjThjOm0vESxijClV9QRKiVIju/xCzlOJCFMo+kOlZ
	hkxUr7WuyNHuGZlGzijpt718K9Jlr/lB43W0go5eEGrthIQ3Eh6zCyXNv8U1q+TeHoxB1K7fnIC
	pjmTI5Za7M6jCk/3XRj+Qj5Mco3M7e4THyokGG7o8qORzS+KYjGr5F0rngggHANbi+E4bNQ/5P7
	Ha+OJB7J1K7yt7U+xBUdqOit/rhnV/Uocrwol09lPMLhczdsDe/cdiObryfwCH6SjNSTk/noOL6
	tyYanLN0L/lmz3PdiSK0wL2ZBMyGdzn5fds=
X-Received: by 2002:a17:907:c05:b0:c55:48e6:d65e with SMTP id a640c23a62f3a-c56a37128a6mr393992466b.34.1797594778170;
        Fri, 18 Dec 2026 03:52:58 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:57 -0800 (PST)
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
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 6/8] wifi: ath11k: keep a peer the host has not deleted on a peer unmap
Date: Fri, 18 Dec 2026 12:52:49 +0100
Message-ID: <20261218115251.1475297-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035300_514866_5BD73B24 
X-CRM114-Status: GOOD (  12.92  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_peer_unmap_event() frees whatever peer the firmware names in an
HTT PEER_UNMAP message. The host deletes a peer in
__ath11k_peer_delete() (or replaces it on a band change in
ath11k_peer_create()), which first takes it out of the peer id and
address hash tables and only then asks the firmware to delete it.
ath11k_peer_unmap_event() does neither: for a peer the host did not
ask to delete, the peer is freed while ath11k_peer_find_by_id() and
ath11k_peer_find_by_addr() still return it, and its RX TID queues and
fragment timers are left behind.

A peer that is still in the hash tables when its unmap arrives was not
deleted by the host. Warn and keep it; it is freed when the host
deletes it or, if the firmware no longer answers for it, when the vdev
is deleted (ath11k_peer_cleanup()).

No firmware is known to unmap a peer on its own; this keeps one that
does from leaving a freed peer in the hash tables.

Fixes: 7b0c70d92a43 ("ath11k: Add peer rhash table support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/peer.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/peer.c b/drivers/net/wireless/ath/ath11k/peer.c
index b30a90698544d..5f62695d0718b 100644
--- a/drivers/net/wireless/ath/ath11k/peer.c
+++ b/drivers/net/wireless/ath/ath11k/peer.c
@@ -109,6 +109,16 @@ void ath11k_peer_unmap_event(struct ath11k_base *ab, u16 peer_id)
 	ath11k_dbg(ab, ATH11K_DBG_DP_HTT, "peer unmap vdev %d peer %pM id %d\n",
 		   peer->vdev_id, peer->addr, peer_id);
 
+	/* The host takes a peer out of the hash tables before it asks the
+	 * firmware to delete it. The data path still finds a peer that is
+	 * hashed, so keep it until the host deletes it.
+	 */
+	if (ath11k_peer_find_by_id(ab, peer_id) == peer) {
+		ath11k_warn(ab, "peer-unmap-event: peer %pM id %d not deleted by the host\n",
+			    peer->addr, peer_id);
+		goto exit;
+	}
+
 	list_del(&peer->list);
 	kfree(peer);
 	wake_up(&ab->peer_mapping_wq);
-- 
2.53.0


