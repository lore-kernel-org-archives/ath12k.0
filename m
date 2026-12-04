Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F54606A335
	for <ath12k@archiver.kernel.org>; Fri,  4 Dec 2026 16:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fbZKx6ic;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=c7HECWr/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqIT8ibF;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=coKCDyzU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MNDPk9q3tzFELgU2GnaiE15MGkWGcGTFT/LznR6iREg=; b=fbZKx6ic3F1tIm
	kpiWxMaKuMOodsaeJb2RFxrm5Iwf8w2989aV6CaB33myKAhcZNTa66YBXkIamXsjhs5clK2xgJ672
	UWCsBdFfsSq+KinpFm+Ib9YW59qbzpbaE+WmI1xxVWoF/6Ur2heWB03xtF1sCgB2fA33looRnvT/X
	OIrQqEQHqDE+7/ACb4CGUgiWcfmxN1e17WwgyfJQOjqDxGOa2Czfi/F0TkPO4LUKDKgJh3nAXS1Sd
	hu/5HB8bgHI7TPvHVI/QoTdG0mCIek2cw/qBWxgpjuF3xZkJxT1eCVVaDhO6FakBoRL7ohEfe1uVx
	02U1L/0xbqJydnVfMEmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVkr-00000000rX5-2G8b;
	Fri, 04 Dec 2026 16:03:25 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVkY-00000000rSp-3yCs
	for ath12k@bombadil.infradead.org;
	Fri, 04 Dec 2026 16:03:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=MNDPk9q3tzFELgU2GnaiE15MGkWGcGTFT/LznR6iREg=; b=c7HECWr/lhj7blqzd6+pa58Md/
	zRFPS4srWGs5fEZGVl3BY8zOJNOIOdvybzOmBeMtcs2XXHzzdPM+ITnjKpAniWWrCvfUU1Bw4NM9w
	6lBGPB7YelPEJ49n3fVbGVxJakTVA+IMDVgP1jmCtMq1qomyw9YfsFAuxqglhPYtRIpqGiWF8IQBN
	l3gu4MQUV9IMKCn1OWgnFMccyaLiesDXKwuKzUlvWDeM5ovBkbPHHCS1R/mkn2intQJrF4B/2kiK8
	x+y+5TDWlTHlosEtOS/zpBmz84N6F8ocPxZyZ+y5/jcBJO7N7dlKePKDNzaPQfCyoxBdEzg4HFUfW
	iTmo9lBQ==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVkT-0000000EYgW-3v66
	for ath12k@lists.infradead.org;
	Fri, 04 Dec 2026 16:03:05 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQm4t3162899
	for <ath12k@lists.infradead.org>; Fri, 4 Dec 2026 16:02:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MNDPk9q3tzFELgU2GnaiE15MGkWGcGTFT/LznR6iREg=; b=ZqIT8ibFiOoSuCTI
	C1rP2GsaH5dhf4vXNxdvmMRvYBFTBl4kt9iIHU1fQCu5JFBPQfwywWptJIS+8Iwk
	xpVb9yE3+LmZpU3nc0ViU5UlQv0jfpPxE6r59sxXrwyQoOQfr8deMYYOHc0e5Zlz
	P5BrifcrLbdRySNb1EPDzG4se1kfOqSL0+ODZmvVe6TjzzJe7vig+8jfUCYtC1VL
	vQZsB6OKr3tnHkAeIETYAin4eXEJ5HYR4isJgxsj/9xUupiprRSdJl0/GyP+ZH3W
	JQ9BuyuzKsCRT69zXzJiIFicEp7wm1mcfcL+edT+Nq2ZdIAXKZJVoeFIUa8rYtnD
	sfcafA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r1y2s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 16:02:59 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b18c67095dso15374367b3.2
        for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 08:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796400179; x=1797004979; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNDPk9q3tzFELgU2GnaiE15MGkWGcGTFT/LznR6iREg=;
        b=coKCDyzUPQOLRHVN+g0b0TfcUyWy/pcfR9EccW24cm5hwTYYRxEqpG1sqrp6yFP7kV
         /TJ8a2y1gyOjoZeGxrRGdRfOf1qTt0E/uPesoPCrT9n7rfpLsYC7RJIj7pqJbiteuDe0
         ZR0psREu1MQAOhSOCaWy4C8i04wU+bukuDtEflG/WNGexSRlK/3kj3ObcbMzhwsC+9Sf
         J+Ig44jvN1GLu9usfdYpwlO3cBN64ZUiOVixoJEiPaOmyk7mlxTMU2rFoU9lYjNRwaY4
         CttXrgF2wcrCbZtIgBbgHaEL7AMuE5iBab2fWiHafEpz+9jusainVVn5pT4WXEG2JcfQ
         aurQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400179; x=1797004979;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MNDPk9q3tzFELgU2GnaiE15MGkWGcGTFT/LznR6iREg=;
        b=pM33Q1hdyxA8Ah1CdXltsGRM5NiZdsuD3PhL+0ZbUpFV9H2sxi0+GHdEEUi5ce1Ek7
         yPLfzSf4yp2sL9o1C7nm8XbYUrv5wC4tdfEh+qUZK5WfaupFKw+COmT2eeNIwjwm6zkw
         JxIkQHf7LsuMkTKIY3IFtgSMfRtNzWZ2SK5DtsJ+ROrrfboY2zXTNT94sEO686Si3wxr
         vyTljTbdhu3CoKXotZcXYgTOq7Wv7Odl7pzc955IpyJm1lfeTq+jk4puFW9n1Sh5fW8+
         LYhha4Dn3lmnfCjHeZXjmPLzPOr2OPUxWRTqxciQonLSA6kD1hrUnsGZugtYZl6nAw9X
         Pg5w==
X-Forwarded-Encrypted: i=1; AL+hErEs/kBaOWyLOgTn8cpJPaxznNYU+lmW4TeYEE0xVA/IYbh9pHsEoaqYx8CHUWGoW2xdm2sUrPI=@lists.infradead.org
X-Gm-Message-State: AB4q+uGz9WO2uGEdRUFxK/wqIbENTuQeBLmfRMX5jW2gEGi0J/G/z2YQ
	6R7XkHSYKq/eeLWYPbYGRlg/C6PBoYiFWWNlZtbmq2faxCLRgp1c+nZZDzm7NjK1qGNHgIp7dhp
	XTT6JwcWScmBt6H4/xFMI4V1284YAhD0BvUZzhoCxosnLkcyZJOfAhTEuZQb0u0w/
X-Gm-Gg: AZFdTZdIShFfSs3mDLnlzgGyOz461TdGFG1htAi2F6APR5x+oAs5//vqaQtX0NL+Y8O
	XW950QGqs/W971x61wRdicnIqx+rWhpfu5Je320qRHM5HsFwONEngceuCWirByLR/OVQylA99qh
	unoB0Ehm/I7K4bS94kvBoX89GtrSSzAnkHkSxPyyUTu0yLCF5fnEj7hEvZB6aDc73pCPTVglc4p
	12vHlsstTH+Ur4+NMqRsblQXZYAoFZmeZ5Hdi/AiaWRiDytPInNfIOFAPMy9tumqYWecWIA/dTs
	y/kaDtlbyUirslypgyvL8nGIkFbD9W/YxR31jKBoB8kdINXvhnpMhH+v45I6TFImVLtoWe1xeYf
	OSvRLg4iH4EmOQTrseWKU/vHncmujYNglgTKLn3GinEDiAyPvpocwXKEweDjrDus=
X-Received: by 2002:a05:690c:6502:b0:8b4:e905:e785 with SMTP id 00721157ae682-8b660d7d782mr14654417b3.43.1796400178315;
        Fri, 04 Dec 2026 08:02:58 -0800 (PST)
X-Received: by 2002:a05:690c:6502:b0:8b4:e905:e785 with SMTP id 00721157ae682-8b660d7d782mr14653827b3.43.1796400177533;
        Fri, 04 Dec 2026 08:02:57 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm6153359f8f.36.2026.12.04.08.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:56 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 17:02:38 +0100
Subject: [PATCH ath-next v3 3/4] wifi: ath12k: rely on pskb_trim() to trim
 the received skb
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ath12k-rx-avoid-realloc-v3-3-d98c7fa283ef@oss.qualcomm.com>
References: <20261204-ath12k-rx-avoid-realloc-v3-0-d98c7fa283ef@oss.qualcomm.com>
In-Reply-To: <20261204-ath12k-rx-avoid-realloc-v3-0-d98c7fa283ef@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        P Praneesh <praneesh.p@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfXzyzoM7HJrJre
 7JCjlFEge86TXaWQvwtUSCY7Xyn+YBawbgjb2caudq8YgFPeWkK14UptzXaSeNdvzxHaGfwa+S/
 Gzw99PG8qVYK+dIb9uLQ4Ewp6b3BspyfuXvEmBOkTeUGFcZePX5l6MsQG54B6yZ9H1Bdg2DToYK
 qnwSkZNZO317rzK9UVSrEg2VS0ZEO3wJE6fE+Mh4kyzx4L29MFlXplXu5OTYFMgAVwzNeW59YhR
 nT8AgCFJK9g0L7x+XVk0tQmpXqMRFrnE4OxEt5lWblKvpg4RZEEdChsc/cH9cPnoRNWFUxsYu+4
 IW7jZPiMg8SiIPAs3BxpmRsAWZ7sXEaIKzlE972IfO7986nbCo9IEfqUBYktPVm8NPoAdOiP60r
 Aw+EFizDih/Hghu3a1rM5I0s+GQPtV91JmJedsDVAsaWIrY9uv+wM2QLNSW8f5QuUjtrDq3mRFI
 a34lSNKIgim1twUK5CQ==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12e433 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=GhD-aHKe0MmzFVZlnzIA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-ORIG-GUID: BnvrOKYZEAao0zk3Bk-xqIqaw-n9VGUM
X-Proofpoint-GUID: BnvrOKYZEAao0zk3Bk-xqIqaw-n9VGUM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfX+AiVoNNAsj/j
 YoJGRG038nBSDOQ7/SPlicN2X4s80F3u7M5V5tbbzDFkjlP7xRWBRy6VOShub4/8y7i/qg/4IBD
 oqQ+cH26TBb+KuSt9RRHZOxpGd5g07o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_160304_344118_A931DF36 
X-CRM114-Status: GOOD (  18.75  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Prepare the RX path for handling non-linear SKBs introduced by the
following RX batching change. skb_trim() cannot trim non-linear SKBs
(__skb_set_length() warns and leaves the length unchanged), so use
pskb_trim() instead.

pskb_trim() can fail if it needs to allocate while removing data, so
return its error from ath12k_dp_rx_h_undecap_raw(). The existing callers
then drop the frame instead of delivering it with an untrimmed FCS, MIC,
or ICV trailer.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp_rx.c | 39 ++++++++++++++++++++++-----------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 063bc3e58236..74c2d2affb0d 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -1007,9 +1007,9 @@ static int ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
 {
 	struct ath12k_dp *dp = dp_pdev->dp;
 	struct ath12k_skb_rxcb *rxcb = ATH12K_SKB_RXCB(msdu);
-	struct ieee80211_hdr *hdr;
 	size_t hdr_len;
 	size_t crypto_len;
+	int err;
 
 	if (!rxcb->is_first_msdu ||
 	    !(rxcb->is_first_msdu && rxcb->is_last_msdu)) {
@@ -1020,13 +1020,13 @@ static int ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
 	if (msdu->len <= FCS_LEN)
 		return -EINVAL;
 
-	skb_trim(msdu, msdu->len - FCS_LEN);
+	err = pskb_trim(msdu, msdu->len - FCS_LEN);
+	if (err)
+		return err;
 
 	if (!decrypted)
 		return 0;
 
-	hdr = (void *)msdu->data;
-
 	/* Tail */
 	if (status->flag & RX_FLAG_IV_STRIPPED) {
 		int icv_len = ath12k_dp_rx_crypto_icv_len(dp_pdev, enctype);
@@ -1035,7 +1035,9 @@ static int ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
 		if (msdu->len < mic_len + icv_len)
 			return -EINVAL;
 
-		skb_trim(msdu, msdu->len - (mic_len + icv_len));
+		err = pskb_trim(msdu, msdu->len - (mic_len + icv_len));
+		if (err)
+			return err;
 	} else {
 		/* MIC */
 		if (status->flag & RX_FLAG_MIC_STRIPPED) {
@@ -1044,7 +1046,9 @@ static int ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
 			if (msdu->len < mic_len)
 				return -EINVAL;
 
-			skb_trim(msdu, msdu->len - mic_len);
+			err = pskb_trim(msdu, msdu->len - mic_len);
+			if (err)
+				return err;
 		}
 
 		/* ICV */
@@ -1056,22 +1060,31 @@ static int ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
 			if (msdu->len < icv_len)
 				return -EINVAL;
 
-			skb_trim(msdu, msdu->len - icv_len);
+			err = pskb_trim(msdu, msdu->len - icv_len);
+			if (err)
+				return err;
 		}
 	}
 
 	/* MMIC */
-	if ((status->flag & RX_FLAG_MMIC_STRIPPED) &&
-	    !ieee80211_has_morefrags(hdr->frame_control) &&
-	    enctype == HAL_ENCRYPT_TYPE_TKIP_MIC) {
-		if (msdu->len < MICHAEL_MIC_LEN)
-			return -EINVAL;
+	if (status->flag & RX_FLAG_MMIC_STRIPPED) {
+		struct ieee80211_hdr *hdr = (void *)msdu->data;
 
-		skb_trim(msdu, msdu->len - MICHAEL_MIC_LEN);
+		if (enctype == HAL_ENCRYPT_TYPE_TKIP_MIC &&
+		    !ieee80211_has_morefrags(hdr->frame_control)) {
+			if (msdu->len < MICHAEL_MIC_LEN)
+				return -EINVAL;
+
+			err = pskb_trim(msdu, msdu->len - MICHAEL_MIC_LEN);
+			if (err)
+				return err;
+		}
 	}
 
 	/* Head */
 	if (status->flag & RX_FLAG_IV_STRIPPED) {
+		struct ieee80211_hdr *hdr = (void *)msdu->data;
+
 		hdr_len = ieee80211_hdrlen(hdr->frame_control);
 		crypto_len = ath12k_dp_rx_crypto_param_len(dp_pdev, enctype);
 

-- 
2.56.1


