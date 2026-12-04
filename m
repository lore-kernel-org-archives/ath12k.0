Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63D9606A33C
	for <ath12k@archiver.kernel.org>; Fri,  4 Dec 2026 16:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2OLXMdzY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=lDj9XV23;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fy8Q6FxI;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OS2drSj7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0hpWJPGnkZWZh4LMFmhjPd/dWBGKB9m/dvvlqgbh1t8=; b=2OLXMdzYkUGtip
	af5L0BYrBx+xsFAj5u6JUh7EDdkCIcSQ920NVq9QCQJpH7iOSt3KAUrAZWSp25Z/H2D1fvQXD0t1U
	sIBIFJbw5gexKfL0KZKYx6N6kvgrJCyetim882m8FvvR+vuDeYxygx44znptrAURlldYLfqqmlX+3
	RJLy9jXqqgOHT0REQIK5uxEAadzyMZFO7yV5vSoxNUVkIA69E5ICmDV3Ih08IDTZdhE2+jy+Y9vlr
	35KyFxzBwpvmoAgna9bmP3fq4sDqXCrDmqPTOLs6x2mMQIwXIWCNocS1ULtDmaP+1ptl3QIlMF/ze
	I8LtGhphXGZfpJ+rVvGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVkq-00000000rWl-435m;
	Fri, 04 Dec 2026 16:03:24 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVka-00000000rSs-2L2y
	for ath12k@bombadil.infradead.org;
	Fri, 04 Dec 2026 16:03:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=0hpWJPGnkZWZh4LMFmhjPd/dWBGKB9m/dvvlqgbh1t8=; b=lDj9XV2392qndNwpINVB6Pqn3K
	Xq8QBsGIpMA095JswiZI+uP++3bF7hvdUysyCx6jhGcZIqK+bKjC3SNQn6/skE482j6eX+nvWhudZ
	xGC0x1cayH464LIgUv4hZ1qu489hzAC5jE6DxmIqHVtvHDyzz49KnAoq0SH3Uo7+ptyvpr+AAl0ov
	4XvUm/u1S5jzwmNhrn4vAQKILc0d3xLUhl7IrVEZQMn4b+3pvM0X4KSSQI/po8nRPsxAeHUTG0YRg
	gEgymTJphzUaZn82+i8QFh7Y/E09esX+gpl66xXXt19BcBEdSsEt0GRSovxgKrvP4J3Ip9ThaFhr3
	TIF0zCcg==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVkW-0000000EYgl-2KUj
	for ath12k@lists.infradead.org;
	Fri, 04 Dec 2026 16:03:07 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQcJD3263224
	for <ath12k@lists.infradead.org>; Fri, 4 Dec 2026 16:03:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0hpWJPGnkZWZh4LMFmhjPd/dWBGKB9m/dvvlqgbh1t8=; b=fy8Q6FxIpigO1Xza
	IlmC0wNWoe/cW9SzxGbLLDXzvJHHqpl0m2+yLamEeU/3TSsTtae7Iz/KPrZGeGXj
	MPcWvPSeqUzDNPVS3QuZ0jS7qIEgV961bKiYsbstlTUcPXN+QQHyRIVKI+M6NYFy
	zRYtCloxEoS/VG3a/h9Hy5ea8dT5pFYS5lNXVTO8H6P8Jqldfh8U9ykS+ei1pNU+
	qLRdhic+3fXBhM7xBgOh797370AV7PtJaCaHsoxk5wh35eXdUyiZhBN8egosCJ0L
	0Ri7+rgurE4F4+qATm1Fugm8qhjDKg5ew0BOzRC91yTqFHVohprswsY8AhluhwIr
	8gjLZQ==
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qj0yt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 16:03:00 +0000 (GMT)
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4c6caa89d8dso1448875fac.3
        for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 08:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796400180; x=1797004980; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0hpWJPGnkZWZh4LMFmhjPd/dWBGKB9m/dvvlqgbh1t8=;
        b=OS2drSj7Tz2bX2VPsAGlyS/80g/BpkSlvOSJ78aYsa4P33Jg8WKAOXLkjkCZS1STvg
         LIt95BfRoz0Te2c56UXf8+Vo61D9m2Y6YO7qwnVke469Mm2CyT5B7AveZxOT6zo+Tip/
         2mNfXEH7zFaLSLy8K6QJuWvoq2fjw1ow3WadQnUYw3vsfEcf3jhkZUvLDFtkWQ57Pdlh
         PXJK/grfIQFkn6PKH9pq6vwj1D0PUe+YoLl/nmJfFukElc00JvXEUclXKFUfBaZUbW9U
         co3Sg1UcNR9BHxI4ceBzkzRiRYg9kdCcAahS2ZZPF58EyfuxDEGa9P0pCUD1dhsR1o7e
         0LJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400180; x=1797004980;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0hpWJPGnkZWZh4LMFmhjPd/dWBGKB9m/dvvlqgbh1t8=;
        b=TJjAR90wLzLIaSRC/nQaUoM92lcikY8qqvfBbv8mMD4ECL2mUeCh5Z1ZFhqVCpO14a
         iFmycoe2S7XFIdO4k+A6AMIP8poiDexGKj0k2FPe+Y0RhtGs0OlUOlH7W7c9ZZRjI3Yo
         xaWQWm4iIvGh04xamgXxBJq5MCtpthLil9/8UNvX+tW7Qo9ujJZ57RrfzhPVj+ijA3W6
         L6LQHRd7omKEmsyOpz9sIk+XcAxnGVH7I5NhE0Qsqq2u92uYhFJG634xxgKdvFGFVddv
         Ae32Me5RY9T4kqEF0xCw35qcyE5+ogZrgwu+a0mAnueR8jyh5Sy2W9NEReaCIvcSH7Uk
         kbng==
X-Forwarded-Encrypted: i=1; AL+hErFQG+u9Bv8UQw2If6j9oUQmHcBx6CZNSOgm/nj3tTR20vNm3CGB8Nlwfp1YWmr+8+75NbNdnlc=@lists.infradead.org
X-Gm-Message-State: APuU4Z+anZh2mlczLSVvY1FjegWM9NDgoqDgdoSZGlCk9pJsK4IvSH3r
	XdskknSWrz+pb9WbmCOcVuncbLNbwWG3CR34pAeSNiKCvOLGM2l3VHPeKJIfdWDUf+AW5/KgHBO
	6/glLbxbP1+VdfxLSR1oriqlGiyJiLgw1l35kZuivHdZbbtMiORAi25I4VqTo+TFj
X-Gm-Gg: AZFdTZeTZbcSA4Z5dze3tRyS2KN/i01w0ho2ipi3T+MArEVOJU8ll9fkoLa6A6Y7OGe
	hAus380wFQoMiDaJxn1Zsu3D9jeIyu/+4CtNJXzWG/3b1/nEyIUW0s343p1i7I+KZMj9Cd7o9P1
	pVPhKonoSUqKaO0tCTvgcjc8Q3MjNv6xaksHje9K/03yFIhvMMDpPc+r8T7DH+Ong8AMGPeoPge
	z/CUr5EUQHGuUswqLjcolEzjZXisvEvwznsWv362WUeQPXirDdME7b9nqGntAg3r522qN/y2VgQ
	OWDJRhwxBkURcgljbtn5sxSlFn6Wnirsyy4c2RSpLu25kbpHcycCKme5f/kHSkyrClhcLW9NwCq
	Yz0pHv/MWJ7ddm2W2kQpFOVoWF+Lwhm0HwoRJrjXck+d3Znea1haTKi0Fp3DZHHw=
X-Received: by 2002:a05:6820:c7c7:b0:716:c018:ed9f with SMTP id 006d021491bc7-71bf207be73mr1566150eaf.53.1796400179815;
        Fri, 04 Dec 2026 08:02:59 -0800 (PST)
X-Received: by 2002:a05:6820:c7c7:b0:716:c018:ed9f with SMTP id 006d021491bc7-71bf207be73mr1566114eaf.53.1796400179155;
        Fri, 04 Dec 2026 08:02:59 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm6009057f8f.0.2026.12.04.08.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:58 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 17:02:39 +0100
Subject: [PATCH ath-next v3 4/4] wifi: ath12k: use ieee80211_rx_list() to
 deliver packets to mac80211
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ath12k-rx-avoid-realloc-v3-4-d98c7fa283ef@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b12e434 cx=c_pps
 a=nSjmGuzVYOmhOUYzIAhsAg==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=6kEX7mH1gwqfXXxvQscA:9 a=QEXdDO2ut3YA:10
 a=1zu1i0D7hVQfj8NKfPKu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfX9uoHXSy4kqjz
 W/xYwcoVWqBFx7hc767DqF8v/Ubpdqfr3vMZnIXATUIwISivc2lYjrb0JgOE3xdNtcHf63NEuoo
 UA6E8OsK90nU/djxJbhqJsW5dMrMSvo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfXzlDQBfhlE1HB
 AYt4OcLgkCiN6Oo+qUG8lOah1v6oSsXeWax7+7GycmNUPptb/ygABF20ug2nqDDeIvoPn1516ky
 ZQU3bsVzHeWMON+zWamb+EYuWP9bFB8s4dQp9KevLBzF145Jod84A8/sXjWTkf6Kf+f2RwhkmvV
 ivkAjr8RRwJBpD00OD34iNZLJjo52nf4KtQYHIj6YJqBxXrEOvP0ONlZeYE5lhg4Ykio8JY0fz+
 s/lGcVRo6Oemc9OyJeFq3vDRdsJ52vxdFBU+stZLpqnxvgGT2/iaurG1u0H81Ye00BBXcc+elId
 MqEggPnom6ZxOLbrTdgrmthS9NifbuVZIUwOLcFM3OUCDndtSWAmN8DSQLKCvFyHJdU3jainz57
 2vYMfQcqc82gW/MSTnQXDexIHsyZnbzFpIxUh4IZa++dSfO11EgcXg/cxuQ7kJh+zDCowLRtIbf
 Gc6eFhRVVFdEFqOFeFw==
X-Proofpoint-GUID: Da4-3lwxoQLSJ5khJC4zrbXAVZrwQ9w1
X-Proofpoint-ORIG-GUID: Da4-3lwxoQLSJ5khJC4zrbXAVZrwQ9w1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_160304_671895_AE237029 
X-CRM114-Status: GOOD (  26.37  )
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

Currently the regular rx path hands MSDUs to mac80211 one by one through
ieee80211_rx_napi(), and MSDUs spread over multiple rx buffers
(MSDU_CONTINUATION) are first linearized by
ath12k_wifi7_dp_rx_msdu_coalesce(), which may require a
pskb_expand_head() reallocation.

Rework the receive path to collect processed frames on a list and
deliver them to mac80211 as a batch with ieee80211_rx_list(), feeding
the result to napi_gro_receive() once the received packets have been
processed. Delivering frames in batches improves the icache footprint
and lets GRO process more frames together.

While at it, drop the linearization for multi-buffer MSDUs: chain the
continuation buffers on the head skb with frag_list and deliver a single
(possibly non-linear) skb per MSDU, running the per-frame processing
(h_ppdu, h_mpdu, link station lookup and rx_status copy) only on the
head.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 236 ++++++++++++++------------
 1 file changed, 123 insertions(+), 113 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index f151f7de5554..0d938cedbf0c 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -442,113 +442,99 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 }
 
 static int ath12k_wifi7_dp_rx_msdu_coalesce(struct ath12k_hal *hal,
-					    struct sk_buff_head *msdu_list,
-					    struct sk_buff *first, struct sk_buff *last,
-					    u8 l3pad_bytes, int msdu_len,
-					    struct hal_rx_desc_data *rx_info)
+					    struct sk_buff *msdu, int msdu_len,
+					    int rx_desc_headroom,
+					    struct sk_buff_head *msdu_list)
 {
-	struct sk_buff *skb;
-	struct ath12k_skb_rxcb *rxcb = ATH12K_SKB_RXCB(first);
-	int buf_first_hdr_len, buf_first_len;
-	struct hal_rx_desc *ldesc;
-	int space_extra, rem_len, buf_len;
-	u32 hal_rx_desc_sz = hal->hal_desc_sz;
-	bool is_continuation;
+	struct sk_buff *last_frag, *frag_list = NULL;
+	unsigned int frag_len = 0, truesize = 0;
 
-	/* As the msdu is spread across multiple rx buffers,
-	 * find the offset to the start of msdu for computing
-	 * the length of the msdu in the first buffer.
-	 */
-	buf_first_hdr_len = hal_rx_desc_sz + l3pad_bytes;
-	buf_first_len = DP_RX_BUFFER_SIZE - buf_first_hdr_len;
+	/* The MSDU is spread across multiple rx buffers */
+	msdu_len -= (DP_RX_BUFFER_SIZE - rx_desc_headroom);
 
-	if (WARN_ON_ONCE(msdu_len <= buf_first_len)) {
-		skb_put(first, buf_first_hdr_len + msdu_len);
-		skb_pull(first, buf_first_hdr_len);
-		return 0;
-	}
-
-	ldesc = (struct hal_rx_desc *)last->data;
-	rxcb->is_first_msdu = rx_info->is_first_msdu;
-	rxcb->is_last_msdu = rx_info->is_last_msdu;
-
-	/* MSDU spans over multiple buffers because the length of the MSDU
-	 * exceeds DP_RX_BUFFER_SIZE - HAL_RX_DESC_SIZE. So assume the data
-	 * in the first buf is of length DP_RX_BUFFER_SIZE - HAL_RX_DESC_SIZE.
-	 */
-	skb_put(first, DP_RX_BUFFER_SIZE);
-	skb_pull(first, buf_first_hdr_len);
+	while (msdu_len > 0) {
+		struct ath12k_skb_rxcb *cb;
+		struct sk_buff *skb;
+		int len;
 
-	/* When an MSDU spread over multiple buffers MSDU_END
-	 * tlvs are valid only in the last buffer. Copy those tlvs.
-	 */
-	ath12k_dp_rx_desc_end_tlv_copy(hal, rxcb->rx_desc, ldesc);
-
-	space_extra = msdu_len - (buf_first_len + skb_tailroom(first));
-	if (space_extra > 0 &&
-	    (pskb_expand_head(first, 0, space_extra, GFP_ATOMIC) < 0)) {
-		/* Free up all buffers of the MSDU */
-		while ((skb = __skb_dequeue(msdu_list)) != NULL) {
-			rxcb = ATH12K_SKB_RXCB(skb);
-			if (!rxcb->is_continuation) {
-				dev_kfree_skb_any(skb);
-				break;
-			}
-			dev_kfree_skb_any(skb);
+		skb = __skb_dequeue(msdu_list);
+		if (!skb) {
+			WARN_ON_ONCE(msdu_len > 0);
+			goto free_frag_list;
 		}
-		return -ENOMEM;
-	}
 
-	rem_len = msdu_len - buf_first_len;
-	while ((skb = __skb_dequeue(msdu_list)) != NULL && rem_len > 0) {
-		rxcb = ATH12K_SKB_RXCB(skb);
-		is_continuation = rxcb->is_continuation;
-		if (is_continuation)
-			buf_len = DP_RX_BUFFER_SIZE - hal_rx_desc_sz;
+		cb = ATH12K_SKB_RXCB(skb);
+		if (cb->is_continuation)
+			len = DP_RX_BUFFER_SIZE - hal->hal_desc_sz;
 		else
-			buf_len = rem_len;
+			len = msdu_len;
 
-		if (buf_len > (DP_RX_BUFFER_SIZE - hal_rx_desc_sz)) {
-			WARN_ON_ONCE(1);
+		if (len > DP_RX_BUFFER_SIZE - hal->hal_desc_sz) {
 			dev_kfree_skb_any(skb);
-			return -EINVAL;
+			goto free_frag_list;
 		}
 
-		skb_put(skb, buf_len + hal_rx_desc_sz);
-		skb_pull(skb, hal_rx_desc_sz);
-		skb_copy_from_linear_data(skb, skb_put(first, buf_len),
-					  buf_len);
-		dev_kfree_skb_any(skb);
+		skb_put(skb, len + hal->hal_desc_sz);
+		skb_pull(skb, hal->hal_desc_sz);
+
+		if (!frag_list)
+			frag_list = skb;
+		else
+			last_frag->next = skb;
+
+		skb->next = NULL;
+		last_frag = skb;
 
-		rem_len -= buf_len;
-		if (!is_continuation)
+		msdu_len -= len;
+		frag_len += skb->len;
+		truesize += skb->truesize;
+		if (!cb->is_continuation)
 			break;
 	}
 
+	if (frag_list) {
+		skb_shinfo(msdu)->frag_list = frag_list;
+		msdu->data_len = frag_len;
+		msdu->len += frag_len;
+		msdu->truesize += truesize;
+		msdu->next = NULL;
+	}
+
 	return 0;
+
+free_frag_list:
+	while (frag_list) {
+		struct sk_buff *skb = frag_list;
+
+		frag_list = frag_list->next;
+		dev_kfree_skb_any(skb);
+	}
+
+	return -EINVAL;
 }
 
 static int ath12k_wifi7_dp_rx_process_msdu(struct ath12k_pdev_dp *dp_pdev,
 					   struct sk_buff *msdu,
 					   struct sk_buff_head *msdu_list,
-					   struct hal_rx_desc_data *rx_info)
+					   struct hal_rx_desc_data *rx_info,
+					   struct list_head *list)
 {
-	struct ath12k_dp *dp = dp_pdev->dp;
+	struct ieee80211_rx_status *rx_status = IEEE80211_SKB_RXCB(msdu);
+	struct ieee80211_rx_status *status = rx_info->rx_status;
+	struct ath12k_skb_rxcb *rxcb = ATH12K_SKB_RXCB(msdu);
+	struct ieee80211_link_sta *link_sta = NULL;
 	struct hal_rx_desc *rx_desc, *lrx_desc;
-	struct ath12k_skb_rxcb *rxcb;
-	struct sk_buff *last_buf;
+	int ret, msdu_len, rx_desc_headroom;
+	struct ath12k_dp *dp = dp_pdev->dp;
 	struct ath12k_hal *hal = dp->hal;
-	u8 l3_pad_bytes;
-	u16 msdu_len;
-	int ret;
-	u32 hal_rx_desc_sz = hal->hal_desc_sz;
+	struct ath12k_dp_peer *peer;
+	struct sk_buff *last_buf;
 
 	last_buf = ath12k_dp_rx_get_msdu_last_buf(msdu_list, msdu);
 	if (!last_buf) {
 		ath12k_warn(dp->ab,
 			    "No valid Rx buffer to access MSDU_END tlv\n");
-		ret = -EIO;
-		goto free_out;
+		return -EIO;
 	}
 
 	rx_desc = (struct hal_rx_desc *)msdu->data;
@@ -557,56 +543,74 @@ static int ath12k_wifi7_dp_rx_process_msdu(struct ath12k_pdev_dp *dp_pdev,
 	ath12k_dp_extract_rx_desc_data(hal, rx_info, rx_desc, lrx_desc);
 	if (!rx_info->msdu_done) {
 		ath12k_warn(dp->ab, "msdu_done bit in msdu_end is not set\n");
-		ret = -EIO;
-		goto free_out;
+		return -EIO;
 	}
 
-	rxcb = ATH12K_SKB_RXCB(msdu);
 	rxcb->rx_desc = rx_desc;
+	rxcb->is_first_msdu = rx_info->is_first_msdu;
+	rxcb->is_last_msdu = rx_info->is_last_msdu;
 	msdu_len = rx_info->msdu_len;
-	l3_pad_bytes = rx_info->l3_pad_bytes;
+	rx_desc_headroom = hal->hal_desc_sz + rx_info->l3_pad_bytes;
+	/* When an MSDU spread over multiple buffers MSDU_END
+	 * tlvs are valid only in the last buffer. Copy those tlvs.
+	 */
+	if (rxcb->is_continuation)
+		ath12k_dp_rx_desc_end_tlv_copy(hal, rxcb->rx_desc, lrx_desc);
 
 	if (rxcb->is_frag) {
-		skb_pull(msdu, hal_rx_desc_sz);
-	} else if (!rxcb->is_continuation) {
-		if ((msdu_len + hal_rx_desc_sz) > DP_RX_BUFFER_SIZE) {
-			ret = -EINVAL;
-			ath12k_warn(dp->ab, "invalid msdu len %u\n", msdu_len);
-			ath12k_dbg_dump(dp->ab, ATH12K_DBG_DATA, NULL, "", rx_desc,
-					sizeof(*rx_desc));
-			goto free_out;
-		}
-		skb_put(msdu, hal_rx_desc_sz + l3_pad_bytes + msdu_len);
-		skb_pull(msdu, hal_rx_desc_sz + l3_pad_bytes);
+		skb_pull(msdu, hal->hal_desc_sz);
 	} else {
-		ret = ath12k_wifi7_dp_rx_msdu_coalesce(hal, msdu_list,
-						       msdu, last_buf,
-						       l3_pad_bytes, msdu_len,
-						       rx_info);
-		if (ret) {
-			ath12k_warn(dp->ab,
-				    "failed to coalesce msdu rx buffer%d\n", ret);
-			goto free_out;
+		if (!rxcb->is_continuation &&
+		    msdu_len + hal->hal_desc_sz > DP_RX_BUFFER_SIZE) {
+			ath12k_warn(dp->ab, "invalid msdu len %u\n", msdu_len);
+			ath12k_dbg_dump(dp->ab, ATH12K_DBG_DATA, NULL, "",
+					rx_desc, sizeof(*rx_desc));
+			return -EINVAL;
 		}
+
+		if (!rxcb->is_continuation ||
+		    msdu_len <= DP_RX_BUFFER_SIZE - rx_desc_headroom)
+			skb_put(msdu, rx_desc_headroom + msdu_len);
+		else
+			skb_put(msdu, DP_RX_BUFFER_SIZE);
+		skb_pull(msdu, rx_desc_headroom);
 	}
 
-	if (unlikely(!ath12k_dp_rx_check_nwifi_hdr_len_valid(dp, msdu,
-							     rx_info))) {
-		ret = -EINVAL;
-		goto free_out;
+	if (!rxcb->is_frag && rxcb->is_continuation) {
+		ret = ath12k_wifi7_dp_rx_msdu_coalesce(hal, msdu, msdu_len,
+						       rx_desc_headroom,
+						       msdu_list);
+		if (ret)
+			return ret;
 	}
 
+	if (!ath12k_dp_rx_check_nwifi_hdr_len_valid(dp, msdu, rx_info))
+		return -EINVAL;
+
 	ath12k_dp_rx_h_ppdu(dp_pdev, rx_info);
 	ret = ath12k_wifi7_dp_rx_h_mpdu(dp_pdev, msdu, rx_info);
 	if (ret)
-		goto free_out;
+		return ret;
 
-	rx_info->rx_status->flag |= RX_FLAG_SKIP_MONITOR | RX_FLAG_DUP_VALIDATED;
+	peer = ath12k_dp_peer_find_by_peerid(dp_pdev, rxcb->peer_id);
+	if (peer) {
+		struct ieee80211_sta *sta = peer->sta;
 
-	return 0;
+		if (sta && sta->valid_links) {
+			int link_id = peer->link_id_map[rxcb->drv_link_id];
 
-free_out:
-	return ret;
+			link_sta = rcu_dereference(sta->link[link_id]);
+		} else if (sta) {
+			link_sta = &sta->deflink;
+		}
+	}
+
+	status->flag |= RX_FLAG_SKIP_MONITOR | RX_FLAG_DUP_VALIDATED;
+	*rx_status = *status;
+
+	ieee80211_rx_list(ath12k_pdev_dp_to_hw(dp_pdev), link_sta, msdu, list);
+
+	return 0;
 }
 
 static void
@@ -618,8 +622,8 @@ ath12k_wifi7_dp_rx_process_received_packets(struct ath12k_dp *dp,
 	struct ath12k_hw_group *ag = dp->ag;
 	struct ath12k_dp_hw_group *dp_hw_grp = &ag->dp_hw_grp;
 	struct ieee80211_rx_status rx_status = {};
+	struct sk_buff *msdu, *skb, *tmp;
 	struct ath12k_skb_rxcb *rxcb;
-	struct sk_buff *msdu;
 	struct ath12k *ar;
 	struct ath12k_pdev_dp *dp_pdev;
 	struct ath12k_hw_link *hw_links = ag->hw_links;
@@ -627,6 +631,7 @@ ath12k_wifi7_dp_rx_process_received_packets(struct ath12k_dp *dp,
 	struct hal_rx_desc_data rx_info;
 	struct ath12k_dp *partner_dp;
 	u8 drv_link_id, pdev_idx, device_id;
+	LIST_HEAD(list);
 	int ret;
 
 	if (skb_queue_empty(msdu_list))
@@ -662,7 +667,8 @@ ath12k_wifi7_dp_rx_process_received_packets(struct ath12k_dp *dp,
 			continue;
 		}
 
-		ret = ath12k_wifi7_dp_rx_process_msdu(dp_pdev, msdu, msdu_list, &rx_info);
+		ret = ath12k_wifi7_dp_rx_process_msdu(dp_pdev, msdu, msdu_list,
+						      &rx_info, &list);
 		if (ret) {
 			ath12k_dbg(dp->ab, ATH12K_DBG_DATA,
 				   "Unable to process msdu %d", ret);
@@ -673,7 +679,11 @@ ath12k_wifi7_dp_rx_process_received_packets(struct ath12k_dp *dp,
 			dp->device_stats.sent_to_stack[ring_id][partner_dp->device_id]++;
 		else
 			WARN_ON_ONCE(1);
-		ath12k_dp_rx_deliver_msdu(dp_pdev, napi, msdu, &rx_info);
+	}
+
+	list_for_each_entry_safe(skb, tmp, &list, list) {
+		skb_list_del_init(skb);
+		napi_gro_receive(napi, skb);
 	}
 
 	rcu_read_unlock();

-- 
2.56.1


