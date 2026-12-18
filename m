Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594B6606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KSKEuFhX;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=QFuFEx5k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mfIDeGwzDPA76hFzJXui3gVZNLAC25dr+RYG2U/o37k=; b=KSKEuFhXoUKi27
	vExrIGszpMkFcrdm9QDPZ/ttVa0ciM+yT06GZWQUAxAnJAHnqptegXtCjjvSV9VDCStFlH5181D5N
	4wOmgYGk9HDncp431kFrOrRnCmUp0NeDU6VH4MXSIzFWZ0RoWFHdvGF+EPxyC0+Wc4m/5Mwnr5Xx7
	WoBLwfSfuPSQn82ogYyDCNV2k8oa18Y6Xc2PQLZLQTUgfyl+NIJ4gcTXtHomYgr1o+UZLyPPJFBD2
	xFxaNYX/jnA44meShdY+KzMvy8pwFcbmltQEe2YxpncuxLQTl/5CS+vyg1+a74oM5zgaQVjm4PRIS
	hfb98jD5ciNN8xapt9QQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWH-00000002H17-0wC9;
	Fri, 18 Dec 2026 11:53:05 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWWD-00000002Gpf-0DFB
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:53:04 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c55410acdb0so248532266b.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594779; x=1798199579; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mfIDeGwzDPA76hFzJXui3gVZNLAC25dr+RYG2U/o37k=;
        b=QFuFEx5kzbA1KfRfhUHZov+62/bpRzJZi3XiGT+fZ0BAzTiIIbrVIxX/0Z0m6cqLTc
         e8joOZSdsLF6RH3zn3Ovs+0TTrWC0wyZudFl6YNsitIukZoABbfwTSCozbqYKcl4dX58
         Q47ybekyQ7RXCkGi7DmHgtMRGEF/fnqo7BUYcC3p9DFjTYdIh7HM7vtShQNicyXyPdZE
         9CTd4gRebGFErp+noTh8CM/4gxoKmya2lV7Lu1PG9PwDZm9ZIR3r0jFt1Z/Pvj+k/iyu
         P5oMWkRJc6yP6yIUxTJvwjVdYceSvgoVXkA9UUNs1oxf7iOt2yF1wnqpNIwRGdPeNEd6
         xW0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594779; x=1798199579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mfIDeGwzDPA76hFzJXui3gVZNLAC25dr+RYG2U/o37k=;
        b=xKZH0oZ27OlgsakDcL03b9YGi0JjyCQQZipW4pZ+M6GDXTnA61jlEe76qhB9wF3GhI
         zd8slAY2uQl7BD2yIHq6GrNBYHnIsrNmYEhJMv00IcFeq9BAMDTkEzrGCtxNmoa2A9hl
         GQ9dcsx00zQ5lLEhXvTlfYUwN8SgkIn7mBTeC7F4n5YNo8pZGwjNUWtoIzdXZ6kTSn30
         eFJB4vRuaJH2yG1J/UCnGhmtgr8Q6PDvqNyEId6gKrNMDIyb2y71BpfszduauAWb8IV4
         Tk3/rjxKtAm1tYfk8LEKnTm6iJ9Mgw39iHxLTrwzjmqSsoXfgX2+d+zpHf5qFd+lg8Fp
         dCrg==
X-Forwarded-Encrypted: i=1; AL+hErHNrwwjUqQIihCJlXqhs4GEgPtkLjzPzuehUfav0WodHKQJo+sneB9YqoNlN2FgAkl4VDJUihM=@lists.infradead.org
X-Gm-Message-State: AB4q+uGUnocfH1JXOlf7fSy6rLDhfGGq84PxIl5Ngbtvc8lDSQA7Xh+/
	0a/FxkPGfUJX36oJxGJMXpcPUEj/nMjcj9OmpFvYj+H5N1dLLtCY9tKNRqTIMVJpsHfDwAkSEHF
	rpVkrWDFo
X-Gm-Gg: AZFdTZdoQ3jxXauMJ4bDdlm88I0Rvac0lPJfDc/NbYgvxdTh3Gp1/soOsaesLWZ9Gmr
	4yjVxOdzYZ4IWR9pkNkA4JvwvfrJlzv5NjhOyrs4KONCsIgCwpZdLILdX989IdpaqHKUFqVu7l1
	ZvTrdV4BkPuQfugYQrLlo4vlbkdFS6XJn0VF9+ucecpSDVZBr2MDF3HD1kNTZ+8oswP1cs3XYcw
	mQshkO9Zaa6LxAb4uDkaJ0jW8xsIYpRRzKsXXLiBi6MmYPovsu2l6nEZgzxNEI+ECLp/0uZzyDa
	ekf0PNao9KO3AuJvV/kLBM+AdQX8eUhYHmoQd/D54T2ENc3J4IZjAKhFlMY1lnfCIjHd2pdjy7H
	9posPyqonKdgx7ShVIFMAITFPyr9WTznuKxLtbo3OcUciViHgMfSvQ8IznvpjovDm+sBLOLCtW3
	fdOGZW50Yj4gUVAxs7j4pKLNfJNEbMn3ESDpHd8bVmAVqRM9mt9yS90+MuIZSk55QLEyhPRl75e
	dP0RUIigrv+EaWU7ubUQMAT0HeoOTjdur6gxrYhph8b5XOjrtRGxY6RHAyISPE44WPm7DREmkb+
	N3WPyWM8fWNJp6rOsNAHd4iis6kvwyKflt7eaTaSLawC1N/l7COu9AAR9F82BRyjsxEdKWeKaeH
	eEv0k4H1C8a0a3ULzU0EiK+mMu6dI4LZj7dUFvxUkwUwSKGy+AvFR/WthYKYgAZSf/F6XL8fSJG
	vPV+ue0tNzOk/RRzl4uAti0k34wO7mWDFFCDt7zmEIn+/uBCf8zZFruxApjo3e7DPDUovDQwr6d
	+WNsTFuIwFCjze2rqxczDYJwC4uU6httmsZNAkSAH1OUk6drklAJJ3LwUodJ3eIyhPtdmy3JLIm
	srRpMC2Dibn408xfED767gkdXV8kqO4ex4A=
X-Received: by 2002:a17:907:72c4:b0:c50:c04d:cbb3 with SMTP id a640c23a62f3a-c56a307a18dmr366188666b.0.1797594779219;
        Fri, 18 Dec 2026 03:52:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:58 -0800 (PST)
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
Subject: [PATCH ath-next 7/8] wifi: ath12k: skip a TX completion entry the TQM or firmware did not release
Date: Fri, 18 Dec 2026 12:52:50 +0100
Message-ID: <20261218115251.1475297-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035301_238811_FE925F5E 
X-CRM114-Status: GOOD (  13.73  )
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

ath12k_wifi7_dp_tx_completion_handler() takes the TX descriptor of
every entry on a TX completion ring, from the virtual address the
hardware wrote back or from the software cookie, and returns it to the
free list. Only the TQM and the firmware release TX frames, and
ath12k_wifi7_dp_tx_status_parse() fills the status for these two only;
for an entry from any other module ath12k_wifi7_dp_tx_complete_msdu()
warns and returns.

Such an entry is not the completion of a TX frame, and its address or
cookie does not name a descriptor of ath12k. Qualcomm's open source
host driver (the WLAN host common tree on CodeLinaro,
dp_tx_comp_handler()) skips it before it looks up a descriptor: the WBM
reports internal errors, such as a NULL buffer address on one of its
input rings, on a fixed WBM2SW ring that is also used as a TX
completion ring. ath12k instead dereferences what the entry names as a
descriptor and, when that matches a frame still queued to the hardware,
puts the descriptor back on the free list while the frame is in flight.

Skip such an entry before a descriptor is looked up, and keep counting
it in the release source statistics.

No firmware is known to put such an entry on an ath12k TX completion
ring.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
index 26435d7afd397..d1c9ddcc0d1c1 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
@@ -976,6 +976,15 @@ void ath12k_wifi7_dp_tx_completion_handler(struct ath12k_dp *dp, int ring_id)
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
 		ath12k_wifi7_dp_tx_status_parse(dp, tx_status, &ts);
 
+		if (unlikely(ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_FW &&
+			     ts.buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM)) {
+			if (ts.buf_rel_source < HAL_WBM_REL_SRC_MODULE_MAX)
+				dp->device_stats.tx_wbm_rel_source[ts.buf_rel_source]++;
+			ath12k_warn(ab, "tx completion from unexpected release source %u\n",
+				    ts.buf_rel_source);
+			continue;
+		}
+
 		if (le32_get_bits(tx_status->info0, HAL_WBM_COMPL_TX_INFO0_CC_DONE)) {
 			/* HW done cookie conversion */
 			desc_va = ((u64)le32_to_cpu(tx_status->buf_va_hi) << 32 |
-- 
2.53.0


