Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1872A606A697
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 06:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Owu8fQnO;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=dlLar7Aa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+3PlDghoUWirfX7uyZu5Jxfg/NHagM/EypJA2L9K594=; b=Owu8fQnOm/7oo0
	8lCXE0QuNh97xTBmOlg59lunaqoofd3EQiEncNLp1eb7rU5hVO850ScvSZDISRP+k79SehfFASKpf
	bAiNWANql7WOF9k2yziLCFCACxcZuUltTT9tIAica84x+I1WUV3rDfROfVa4rTkqvXR+n4nh6ZV5/
	+qXsl6/hsjbPiIin0Oos5yEvS3GcQcvIkRDP2QGzsNSUcwKGNAvbZD0F2vfNgsqQKfA4dm5K2hs2o
	sOwgIHghWTcRmMCb9dZdzzjYq5xkMux9vH50I75JHjVD7RYHPA8ZWrUEiSyOQKBdxUKWQlSwYgioZ
	lwSHvstbdX9XBYXcYOxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFyy-0000000CbZR-2zoS;
	Wed, 23 Dec 2026 06:37:52 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFyv-0000000CbUk-2OHs
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 06:37:51 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so1741817a12.0
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 22:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007867; x=1798612667; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3PlDghoUWirfX7uyZu5Jxfg/NHagM/EypJA2L9K594=;
        b=dlLar7AaXl5H8coWttKHTP6AqrariCzHDiXfii5g2q7EGP4ojI0yrU+nH9eCiZgHJ9
         brJLVGiMMYlPWfnlI5zTyTQDFyd7UfLn8qu7J5i3KQq43YPRRR9d6U1iRRpCpCLoQMtv
         rQ/fHoG+V7xWVLBmdRU8j+mptCxxQ7+H7qFJ4+0mrlFqpgJtqp2l4kaKkE2As5eC693V
         JQPjd+ctvdwuy/b1BkFXc/gkIT2agUaYgHJfvRb4rahbWtYaiWHoZtCcXw+XfoUY95y6
         oElX5IKhgc/mDcDq9LyghphsRDx0bzNzIG9mf+Men5+tSmgRxyzLslZDTPmza+dntEBq
         nE2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007867; x=1798612667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+3PlDghoUWirfX7uyZu5Jxfg/NHagM/EypJA2L9K594=;
        b=LhzQ7I3QAGEvWiJ1RRbRnHgjAINY8nlpn7R1GWVyiHIdmtLlR85TzzcmMomu6w3Be+
         DmfxjMPrQaAOizxQMWm70jQz9gNJaePOjQTZoQAb4SizvSYd8HrMaKkF7ruQvopLFlVY
         E/bZZJUsLk0HQEpvWpNH5pORyYeAYSw7UrXD+EbLRharv4KEaHRYiHGwgVcqkpjZALde
         oL9rF/Og5+zeaJNKF2hCJm5T9l71iMisP6bnkXvctd7RGRhrOHgU0uGccRmdKff8mglc
         qMN4SgzPU+PWiNaNf8effZl6LmdM850g6vHDyb/jYpCE78wQHrAuwh3KmJh2furB0tKn
         Xk0Q==
X-Forwarded-Encrypted: i=1; AL+hErE4cuEdvOBYznANXVoPfK3uUgj+jiLxzBHS566mQ2THEoywjcIsYz4owICIu1Hw0j3P+RR8YLk=@lists.infradead.org
X-Gm-Message-State: AB4q+uFAmHqt3UaUHjjNrwLjJ9Yx9cZddqB3OfhvCivSiSxJk0Wd3Ce1
	4+gYXDcH5ZNz9i/meKA6vbndiD82aWtsdpwqoeoWeleVnUfvhrpXA7wKxqk0fqAt1A==
X-Gm-Gg: AZFdTZcqdmL/1Nb6EUT4ias2WvaLwm8EoPIAGVNOvIPlKXfeSPQFQJPVlFm8yjRNaF2
	rsV6KOCo9FU0jCMORzaXEUJnZbOSe1+zpuy47k1mHeZ67ruk/dfy9Mp2udJnMzpCwRMbWjnxEyU
	PpWXgPMOPUYvfbIK27u99VMQrrRo8/gNYd3BYWMMKvGf+MwyKy05EIFz4sne+z30gzaLDhII/HZ
	KYOU5xLX4wZzoVYV/FGO1fmscIeHQhrdj+ZdbS26qFjcisuSZ02VZtxXyovzJWfi3NC9CafJDrT
	vs6DH6mJo+5VNEHTRrUGQ3g0oHFlwzSyjU68bHTN0tE/VxQkOSP4K/dC1FtK3tN1jKN9vI7mWSN
	w/VXiHwsmQAyf7KsArpAKPW69ihuzHjrz9it6e87A+8PmHJ6I8MWoW4+qHJx9hJwFQcNMlz+DOC
	85y6kxoed7hX3BVA3bgcym0Ni5NHaRwn8zNadSsl5UnyLUk3+5JpnwcKdTc5D7H1+1mfV2EyNuH
	EqthIqqmxa984FH5md2cAFRGcLejud4Rt1t8gmjXzheLauDJQuFZ9UuXChSEvOUG0f7IVUn/RLA
	2WOpV4uegpOb7ZUWOSDfeK7I/gs/w38jIWLew80PGXEfpYZdukKTSD2yjhIh0dyBvY4pZ1LLUy/
	EUzueAm1dFsJ+CPdK+UMcFCrb/y2amI2AIsFm4ibhA0PsTMRW9pI+C+a8aUD4Iaase8B0kbUdn7
	iMeLFVVFpsehRpJ+E1D5NPEGI4yorvyHKb9Ug0W3UOxpN75s+PubM2iL/fZerwqBUpMY/5L4O4q
	8DfquX6u3eUNjwLmU0NJojjcMDQspOo3COxAxzaLNGcwubrvsE64SK72FrLC2C7OcuEYAC4bBX5
	E+XEssWDcp1qLxCGsyAdeDOMhHIEzDaXWrqc6i48VXH1gj84qiuEiX49
X-Received: by 2002:a05:6402:5024:b0:6ca:a7cf:d44e with SMTP id 4fb4d7f45d1cf-6d2ffda417amr2753137a12.40.1798007867617;
        Tue, 22 Dec 2026 22:37:47 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:46 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 2/5] wifi: ath12k: return the link descriptor of a dropped RX fragment
Date: Wed, 23 Dec 2026 07:37:36 +0100
Message-ID: <a1c058be7fbd8e0ac3339a3ccdd501df4f9511a3.1798007841.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798007841.git.julius@bairaktaris.de>
References: <cover.1798007841.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_223749_650628_DE7EC276 
X-CRM114-Status: GOOD (  15.01  )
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

ath12k_wifi7_dp_rx_process_err() returns the link descriptor of an entry
it drops, and leaves that of a single fragment to
ath12k_wifi7_dp_process_rx_err_buf(). That returns it only when
ath12k_wifi7_dp_rx_frag_h_mpdu() fails. When the cookie names no buffer,
the radio is down or in CAC, or the MSDU length does not fit the buffer,
the fragment is dropped and the descriptor kept; the caller does the
same for an entry of a radio without a pdev. The descriptor is then
missing from the WBM idle list until the rings are set up again.

Return the descriptor wherever a fragment is dropped. A fragment entry
whose link descriptor names no buffer does not get that far; drop it
like one that names several.

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 35 ++++++++++---------
 1 file changed, 19 insertions(+), 16 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index c9b4ca62190e6..d321037f929c9 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -1345,6 +1345,9 @@ ath12k_wifi7_dp_process_rx_err_buf(struct ath12k_pdev_dp *dp_pdev,
 			ath12k_warn(dp->ab,
 				    "Invalid cookie in DP rx error descriptor retrieval: 0x%x\n",
 				    cookie);
+			if (!drop)
+				ath12k_wifi7_dp_rx_link_desc_return(dp, &desc->buf_addr_info,
+								    HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
 			return -EINVAL;
 		}
 	}
@@ -1368,15 +1371,11 @@ ath12k_wifi7_dp_process_rx_err_buf(struct ath12k_pdev_dp *dp_pdev,
 	}
 
 	rcu_read_lock();
-	if (!rcu_dereference(ar->ab->pdevs_active[ar->pdev_idx])) {
-		dev_kfree_skb_any(msdu);
-		goto exit;
-	}
+	if (!rcu_dereference(ar->ab->pdevs_active[ar->pdev_idx]))
+		goto drop_frag;
 
-	if (test_bit(ATH12K_FLAG_CAC_RUNNING, &ar->dev_flags)) {
-		dev_kfree_skb_any(msdu);
-		goto exit;
-	}
+	if (test_bit(ATH12K_FLAG_CAC_RUNNING, &ar->dev_flags))
+		goto drop_frag;
 
 	rx_desc = (struct hal_rx_desc *)msdu->data;
 	ath12k_dp_extract_rx_desc_data(hal, &rx_info, rx_desc, rx_desc);
@@ -1386,17 +1385,18 @@ ath12k_wifi7_dp_process_rx_err_buf(struct ath12k_pdev_dp *dp_pdev,
 		ath12k_warn(dp->ab, "invalid msdu leng %u", msdu_len);
 		ath12k_dbg_dump(dp->ab, ATH12K_DBG_DATA, NULL, "", rx_desc,
 				sizeof(*rx_desc));
-		dev_kfree_skb_any(msdu);
-		goto exit;
+		goto drop_frag;
 	}
 
 	skb_put(msdu, hal_rx_desc_sz + msdu_len);
 
-	if (ath12k_wifi7_dp_rx_frag_h_mpdu(dp_pdev, msdu, desc, &rx_info)) {
-		dev_kfree_skb_any(msdu);
-		ath12k_wifi7_dp_rx_link_desc_return(dp, &desc->buf_addr_info,
-						    HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
-	}
+	if (!ath12k_wifi7_dp_rx_frag_h_mpdu(dp_pdev, msdu, desc, &rx_info))
+		goto exit;
+
+drop_frag:
+	dev_kfree_skb_any(msdu);
+	ath12k_wifi7_dp_rx_link_desc_return(dp, &desc->buf_addr_info,
+					    HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
 exit:
 	rcu_read_unlock();
 	return 0;
@@ -1555,7 +1555,7 @@ int ath12k_wifi7_dp_rx_process_err(struct ath12k_dp *dp, struct napi_struct *nap
 		 * Dynamic fragmentation not supported in Multi-link client, so drop the
 		 * partner device buffers.
 		 */
-		if (!is_frag || num_msdus > 1 ||
+		if (!is_frag || num_msdus != 1 ||
 		    partner_dp->device_id != dp->device_id) {
 			drop = true;
 			act = HAL_WBM_REL_BM_ACT_PUT_IN_IDLE;
@@ -1571,6 +1571,9 @@ int ath12k_wifi7_dp_rx_process_err(struct ath12k_dp *dp, struct napi_struct *nap
 		dp_pdev = ath12k_dp_to_pdev_dp(dp, pdev_idx);
 		if (!dp_pdev) {
 			rcu_read_unlock();
+			if (!drop)
+				ath12k_wifi7_dp_rx_link_desc_return(dp, &reo_desc->buf_addr_info,
+								    HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
 			continue;
 		}
 
-- 
2.53.0


