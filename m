Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B0D60A381B
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 13:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4TYe/AaK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=s8cOHBke;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=T0oB5wui
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IJjngRW4fbsS27swGI/przwKAidNPekKcaGmRfDDsOQ=; b=4TYe/AaKo+I3fK
	acDWfr2c7ZIhFJy8ZPQftgOngWmw7Q4iHuKfT8ORZZ1BHYITxZJhcbUJfN4daCUiKFbmaZMxRwMLs
	W8wRrQ+4kWLyjUYINnT7oCLOvGv2BwnqQcgOdZe3HkGINrqsvJw82uS8M9rEJcz0uAR9+S+5jv5c9
	tpffFMAf3yxXH2tATzYGYCbxX0m2Sm5QH2KYsYnKNBDihF6zkTc/a6XEhsBXKobuZ6yF2XpTEziH+
	To+Cufv7deIvY5CwaUiuZAWkIrs7VNpENdyJYBbYJa5Cxbl1Urs8d9rP2NN6Dd5bqw+98taWjk89j
	MEwWn+MSk0ci2toF9ldQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMj-0000000DTUd-0RgU;
	Wed, 23 Dec 2026 13:26:49 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMf-0000000DTOS-01Vt
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:26:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=IJjngRW4fbsS27swGI/przwKAidNPekKcaGmRfDDsOQ=; b=s8cOHBkemPpIIwz9Kbh8U02qJl
	7BmzvhJv1Ms23JzOGfeMBJM6TWTyXp4WBqm6OK/SrSPltDXFQtu/CHajzuz8keAvhhwhz1Kr0Kc2M
	woUWZ6Td0+iVJ1UAduUKqFLlyMkxQFCFw3RuSRNibx+6vxlFcyx3Ipj6dL1JVvUHzDsYW4lzIcdsI
	X5nItR0Du/1DLSMrNTTK/SqO+Xne27qOV5WDGTSJ6qa4QR/OfVmC/BAixwYWdbi+j/UAc0UScN1x+
	kBCM6j6etiofnOmp/YGFpYHe6eSpl+AI5QuY1DlLimPEEU1P3erzC74+6Md6PcWkPE57jWPF84GLg
	pd8EO/CA==;
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMMb-00000008LTf-3Ech
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 13:26:44 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c55abbe80d3so287014566b.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 05:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032400; x=1798637200; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJjngRW4fbsS27swGI/przwKAidNPekKcaGmRfDDsOQ=;
        b=T0oB5wui11hns/7mZ2P4IXR5wmZO6I1WWWo1XUSEY2WSR0PoP1zqgXIN6eLJSZ5Iew
         PotFWS1b7ssHwo55s8IudfUpwoXDgjjgwqXOdL0rSHsoJXz0yG/ldAPtlOImG3XXVTRR
         Xvlt2syVKGms3LdjaLWl7buqCLuSVKat+75vs3pF3FVCnk2id0aau2tv2Yphsg2mufQI
         /eP4zYmT0/FMhzwaYZcT3vX/97HKE55XZqQI56ii7VXp3F+ESw3m2yufynTM+ihmJl6i
         9wUTBkngim0BwL5reBq36QKWFatxdtIqXgD0kjaS0lkSjCdNQxVG1lIy/AwadMYeIRmY
         h5VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032400; x=1798637200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJjngRW4fbsS27swGI/przwKAidNPekKcaGmRfDDsOQ=;
        b=vVl6GAHZcKVANnKCHs1x3GC3QJo7RU2i8BeyToVL4Bg4p0PHkRF7+KvF1j3xAW7k+k
         tBrEbVEvp/3n7biy0A8lGLLYCXTxCW5zg5PWQCa5dhx1xzkp4nQBnXOmJu1Xckmj/SSG
         LfmSkmgzqUzQkQPCgspWt3poSsB5kTSRaliF+lezE271ChJtDNUlgut11xTWFNkwWzFg
         6g3D0KfvJmkMs+t9/+SymJ60yQIMMJUZSAoLh0U+/8ff84t9GXAyZwl9iT7yICtWIhyc
         Ku+QyoHZkxoUbT7Mjahn5F/17QXuUaWisrRqFbhw7fT5EFsQE3W6Ffh42Xam8mCIqJdk
         fhFQ==
X-Forwarded-Encrypted: i=1; AL+hErFMPwg0seFupUhTeyX60MUg7Tddu89lpo6qtYim9DFi6BIwExpK4l/LDX5+rYq5mJ6sygKudyI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEccvGvk0UAGLFkOQoUoLWeAdqxrj2sxBrYeabNen7j1gGAVER/
	xS/aioroUqB8kNwYOqB6xmN1g4q+oAHa7EqnGHrGGQWNY46ip1+mDtuSq4NarjAHBw==
X-Gm-Gg: AZFdTZeqlQJxxQC9vWq9CEJZ2/e0l61wX9ZqRY6yE2WxlmGkqSKocAFdIm3bnbc0zLL
	bGI7EjB1hJpTKVsXKl93micjOg4W0aKIW+ailt2y4KkIFdlbjLubR1usIoB6oWohhhmtDtZxoAD
	OdSuPK12UL2XJOL/aFjtSEEulCW4OgKbwGwjG6oEnRJQ4TcxJd6UR4lKXMrvIuT9zMi35/3kwza
	ste6EKEwtRON5oVNyl3Z0vib5pZ+47gvC+2VsHFyPFbVAhO2QokPZlhMFOacr7iE6fdIvAiFnd0
	LiZYyWE5nweBHn7Mw9jFo7MTTVD2xQejQqwmXyPzHDoSN5koFNs3dzFafh8ASVXcAOLVL3iXHN/
	GGfnW7sVOtnZjylHMlpGGdhgHbdAuvq8By27FL8kSYQS8eeb6AY7lKl3/orZQn4oP6dSuf2I75M
	byD6xtUfqYxbgsKgmzd3Egqbarvw63uHV3pfcNLQ5Lon8crzwQfZNZKy7ZBoIVSE5iB1+fiMQcY
	pq7ftJShK0T/WRCr9u659lcIosPn+GKGRsP2xNA2VTA+vgEXXou1TWWApwbi0kjdLTatVxneBjw
	Dp6ZpCTdOCZ0OupypAcergOlRoJHJTQmcj2xegudbMgwhJdzpHZwp3f7rgKvWW4FEfso9qaL+Ez
	lAD3B+PAdab1JcoKm9TzQ5UbIQ8aOKCroG7sF0Qq+gl2/tOLjNLQhLF753R1G5uBIjmxjwf0ScF
	bbqyZabG0hCrGT9pyjwN0VfZ8BL0o+XFEHxU6CC9QBhVhAmzZdjMcgS3vVfX9pVQaWi5JcB2pSB
	O6li0ZJ3MHt40a1RwY+mnopURD+6daG4wGCh4SviWpq3s6onoJiU6hWTQTgFW/kELRloYG+y+FM
	ZZCOH7d7vR7EWIBQ+dZ8nod3mZRSgLAT8A==
X-Received: by 2002:a17:907:a089:b0:c59:9709:f357 with SMTP id a640c23a62f3a-c59ea5ff7c6mr400856766b.3.1798032400160;
        Wed, 23 Dec 2026 05:26:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:39 -0800 (PST)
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
Subject: [PATCH ath-next v2 04/14] wifi: ath11k: free the TX buffer of an unknown HTT completion status
Date: Wed, 23 Dec 2026 14:26:23 +0100
Message-ID: <aa9160a41d9f6d883a60f98e79b7bafe868c7e6f.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_132641_872098_CC19264D 
X-CRM114-Status: GOOD (  10.41  )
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

ath11k_dp_tx_process_htt_tx_complete() warns about a completion status
it does not know and leaves the frame in the TX IDR. Nothing completes
it later: the frame stays DMA mapped, keeps its IDR slot and its count
in num_tx_pending until the IDR is torn down, so
ath11k_mac_flush_tx_complete() waits for it until its timeout.

The firmware releases the buffer with such a status as it does with
REINJ and INSPECT. Qualcomm's open source host driver for this
hardware generation (the WLAN host common tree on CodeLinaro,
dp_tx_process_htt_completion_li()) frees the descriptor for every
status other than the ones it handles, and treats MEC_NOTIFY alone as a
notification that does not release the buffer.
Free the buffer as for REINJ and INSPECT, and say on MEC_NOTIFY why it
is left alone.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 52154939cb056..e54e2cc199fd2 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -420,11 +420,13 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_MEC_NOTIFY:
 		/* This event is to be handled only when the driver decides to
-		 * use WDS offload functionality.
+		 * use WDS offload functionality. It does not release the
+		 * buffer; the frame completes through the TQM.
 		 */
 		break;
 	default:
 		ath11k_warn(ab, "Unknown htt tx status %d\n", wbm_status);
+		ath11k_dp_tx_free_txbuf(ab, msdu_id, tx_ring);
 		break;
 	}
 }
-- 
2.53.0


