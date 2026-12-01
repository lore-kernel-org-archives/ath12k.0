Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0DF606A31A
	for <ath12k@archiver.kernel.org>; Tue,  1 Dec 2026 06:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1k5vDtFN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GrKcAmU/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IW+mJIYT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SoJcYD6uo/GgmDwf54OadZ0ZW7PYHWmkgkjUhDNQ3y8=; b=1k5vDtFNSLGtQI
	+q1UVrAkFFjBwrw0IrH63K5XijHXGLeFTZavD3NZ9//c28hxqhHEPvBLjAUhGWCVMUKUqnwP9KgRo
	vKIHIupOtQq2mjbhaod6L80C4usPo73ynVYlXeEzcl9mCYuXXQZGlFTlerMbkcOQaCNsFhpWBBbbB
	FE+c7pGX+43FOIO3re7xC8CVG0idJ+6J0kJEDPPJSDvqcZqA8YqcDPSu3nKNwJVzxbnuQbU0yNGJW
	RT6UjyDHJtalQX7Be2NyCQ0lNWeTHMBZod2XRucQ7wHhQnyb5LpdCj+SuEk1b1g+JyQHHqGNYD/un
	F7kgCJYcfsdhdLPXRv6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHoM-00000006qgW-1ud4;
	Tue, 01 Dec 2026 06:57:58 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHoI-00000006qg0-3dcf
	for ath12k@lists.infradead.org;
	Tue, 01 Dec 2026 06:57:57 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KvAE2580267
	for <ath12k@lists.infradead.org>; Tue, 1 Dec 2026 06:57:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SoJcYD6uo/GgmDwf54OadZ0ZW7PYHWmkgkjUhDNQ3y8=; b=GrKcAmU/2/zXsL9T
	ITUgcy+aM3ejNv0ptlpxtI6Tqikdmhz5qiXudbyFkUzWoxoHrtxUkRNIUE+eRKb1
	n31fR1oUK3Nd6JSn0EUgTKSfftOpapNNmuehQBkaGcyNNz+aChsx7e5RdJsFsnGy
	39hASgSDh+3SRv7zONbCtsdNTJZQ0k3UFsiij8CwRyavq1daw0qaMPxoRKqJKq7Y
	FVOD8GOWSfGROUB42DNUnckx7R8g176c0Zt04w4o6O9FfMhgx7VN8sU7EgFf41dv
	sBxHLq+FuruDgFUbNQWzguT7NboLzhZ39k58L9fi7kNxWpwGz/NTF0Zza4MSZ489
	Jz85Kg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3k2md-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 06:57:52 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so10873724eec.0
        for <ath12k@lists.infradead.org>; Mon, 30 Nov 2026 22:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108271; x=1796713071; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SoJcYD6uo/GgmDwf54OadZ0ZW7PYHWmkgkjUhDNQ3y8=;
        b=IW+mJIYTZPYci3UDd4iyHVA8SyGL/Uv6IL2LnZPUwTJo4mRMPunV1tz+4m1Hlf2/RN
         kk0z4ygFFxPTD9/shzWB7Pnp33umSs2n0w0D7psqlfJlT2cM+EPJSwqrAxJ6uKsw0+ya
         LIt5c2jZygJXSQDGGUtwdVshexnxtcXyAnfmF4dndgVZS/4KDU9wrd2OL6awOBGD5mTf
         uHlzm94OJYDSqEWu5oFYqkhc9uWOaGRm4yTyf/emMzVOC50mELRKJpZzWmHgNOSvag2G
         JNxDim7fyj28VVpn5nqqZQItEoXL5IYtIQKPqG1bTX3fG5uojmXfayf4ESmAmo+safzh
         ReBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108271; x=1796713071;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoJcYD6uo/GgmDwf54OadZ0ZW7PYHWmkgkjUhDNQ3y8=;
        b=18q/3pclxPk1QXfltBoKuIwtoTvEId63rbryWhM1WCazPnSLlCMfSPCmCPjfKXjK9f
         UQtt4ATvdqY0LMgHgwMfDyfFJx8iP6Dh8NzaYJv/E8sSAORGTIhNhMcXRxTs6895h8tE
         g47jcGE0X1uYxXU0S6q91mk+AbrwkJ8OvXHEUJM3+YNEC0EzQKxgoYziuUzSHO427j32
         O4OHafUiX5DgZdxhRhBGtzEcTz1fh4W0zymJLgUuj5CLSIQN6GrIfaLhxAB/uDqFd2Qk
         u9N18ivKvqBiwH5xnPxrHpb4qKeV9IvpbSBDHJO+HNvGKFLYJRMGSw54HIWpLKvxZVYE
         M9jg==
X-Forwarded-Encrypted: i=1; AL+hErGHmbbhE810NjdN5g1Bj1U2cIU1Rp1kWnNYiYH9mcglTK/CyhsJS5oz+zo5IVYmQu/WGBUbzgM=@lists.infradead.org
X-Gm-Message-State: APuU4Z+yjjuwkJtCM+Avg6vieS0/hODiZyyF1zu0nyubvoOAFAy3aw62
	TENrp7EIKcTCBurgQ+y3Fa5ii/+Reg+58fDPg8qIzJMtMm7ADEXiK2cbL1skEnK6MP0EvCAkJDO
	6WQwgYRCNYLlJlKmzBoCzH5k36qqRTZcHjakl20yC5CnJLo50HCS1t23RxLt04x5q
X-Gm-Gg: AZFdTZcdYRQ5f6x8wzLN5DnXkgoCU++oSh83ylraBTsuqxxu3Jd6erTluR655HwwRG8
	PWhJvKdLGr4n98DlyFY2r0A0RO3IPcMoTd3YT+ao93YUd0PuX8VkzuRLETuQWgkFHV9wyliKbsA
	5OCczzxZWt0dOc2a1di/p+IuavL1n8uGjccnPOT/x5MtwgHo1lvzQCoJ/uGu8nCM4RWkZ7o127O
	Oa6xO2jW6aNbI9nFYMskEWdB/qXhw2mCmRgjVdgYgbaGQrIwDHB5faTqxtOoKh2y+6xCFISouSB
	9wXskqiEKSVEtxk5MBOO1aykzCf+y97QgJmUaFMv1PX+xAk9F1WHjDJpvXfMhliPhHXrHI8IS3P
	/iGWuG9g06Z4MuHP0JLgqJ8cd235FfSvJg+wqDMHcjDjMrUjVzzTNejL+XUj+wqM5eyrFreaxGf
	a3umMJWe3ki0if76xUvglF
X-Received: by 2002:a05:7300:e003:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-386a75c4cb3mr27661992eec.15.1796108270796;
        Mon, 30 Nov 2026 22:57:50 -0800 (PST)
X-Received: by 2002:a05:7300:e003:b0:386:a75c:4a78 with SMTP id 5a478bee46e88-386a75c4cb3mr27661965eec.15.1796108270241;
        Mon, 30 Nov 2026 22:57:50 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm133035203eec.11.2026.11.30.22.57.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 22:57:49 -0800 (PST)
Message-ID: <8f3969c6-3f95-4251-a628-c8239578d7d5@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:27:42 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v2 4/4] wifi: ath12k: use ieee80211_rx_list() to
 deliver packets to mac80211
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Carl Huang <quic_cjhuang@quicinc.com>,
        Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
        Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
        Karthikeyan Periyasamy <quic_periyasa@quicinc.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>,
        Ramya Gnanasekar <quic_rgnanase@quicinc.com>
Cc: Wen Gong <quic_wgong@quicinc.com>, P Praneesh
 <quic_ppranees@quicinc.com>,
        Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>
References: <20261113-ath12k-rx-avoid-realloc-v2-0-46d186f8688b@oss.qualcomm.com>
 <20261113-ath12k-rx-avoid-realloc-v2-4-46d186f8688b@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261113-ath12k-rx-avoid-realloc-v2-4-46d186f8688b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Yob0lYyadzaahJGKioARYjuovgRTU5FJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX+qlvLFni0Nv1
 KPXMBXCzN8B0rjEtJjVeE3pM+FuKB0NM65+MWb71cxK7hDhArJKyMfRzvZ8lVNFezeXwSV19xtL
 cU3/7Q+svyFd/ooPdSW/H7yW/ReCraDChBPdgM6kza3taPwlvS2OY5JN17VTBBDG5SOKivBapf4
 P/SBAapgpodh5KgecvtNX3YbHWOeoNaOl8+GXZT5cTSvnJVK/Jhh17X+GoD0x3rdcTQLoY7TfuE
 V4Iziuw3tu42566Qv+OZSzs4rcFhN5AXE1d3Q0Dc1OBLQ+Mmx13LZmilYoA/ZHxSiJddGxUHlEP
 EoFe9bxhVCMznnOqExi6gYguXTcXqe9Xxz1mhVXQPaxNPC6ukIuxGP2/qSObUUZXF0TqNNMOF3t
 Ks9mNYSxjwztV+XN5qc26ZehQu480YURKCe28hLcyMwwGHuudROaTLp3wEESSa+U5T2czHjDYsp
 A83BamAbt/ZKxlxIrNw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX7axBYjVD0h8M
 x429OJt2GDatmxgSfBed5ITRgisIOZ6QETZHMaB+n5QgDsvq1OJanRrrqU6wFVuAmW/IGDVhDRl
 aYkUp6bzsU1I879YNJCPK2FmN8mQ75Q=
X-Proofpoint-GUID: Yob0lYyadzaahJGKioARYjuovgRTU5FJ
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e6ff0 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=WYjkKoXYxhk2KMsMG9kA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1011 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_225755_048180_0DED8C36 
X-CRM114-Status: GOOD (  30.09  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 13-11-2026 20:21, Lorenzo Bianconi wrote:
> Currently the regular rx path hands MSDUs to mac80211 one by one through
> ieee80211_rx_napi(), and MSDUs spread over multiple rx buffers
> (MSDU_CONTINUATION) are first linearized by
> ath12k_wifi7_dp_rx_msdu_coalesce(), which may require a
> pskb_expand_head() reallocation.
> 
> Rework the receive path to collect processed frames on a list and
> deliver them to mac80211 as a batch with ieee80211_rx_list(), feeding
> the result to napi_gro_receive() once the received packets have been
> processed. Delivering frames in batches improves the icache footprint
> and lets GRO process more frames together.
> 
> While at it, drop the linearization for multi-buffer MSDUs: chain the
> continuation buffers on the head skb with frag_list and deliver a single
> (possibly non-linear) skb per MSDU, running the per-frame processing
> (h_ppdu, h_mpdu, link station lookup and rx_status copy) only on the
> head.
> 
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> ---
>   drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 257 +++++++++++++-------------
>   1 file changed, 126 insertions(+), 131 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> index f151f7de5554..c51faac4eb20 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> @@ -441,114 +441,28 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
>   	return 0;
>   }
>   
> -static int ath12k_wifi7_dp_rx_msdu_coalesce(struct ath12k_hal *hal,
> -					    struct sk_buff_head *msdu_list,
> -					    struct sk_buff *first, struct sk_buff *last,
> -					    u8 l3pad_bytes, int msdu_len,
> -					    struct hal_rx_desc_data *rx_info)
> -{
> -	struct sk_buff *skb;
> -	struct ath12k_skb_rxcb *rxcb = ATH12K_SKB_RXCB(first);
> -	int buf_first_hdr_len, buf_first_len;
> -	struct hal_rx_desc *ldesc;
> -	int space_extra, rem_len, buf_len;
> -	u32 hal_rx_desc_sz = hal->hal_desc_sz;
> -	bool is_continuation;
> -
> -	/* As the msdu is spread across multiple rx buffers,
> -	 * find the offset to the start of msdu for computing
> -	 * the length of the msdu in the first buffer.
> -	 */
> -	buf_first_hdr_len = hal_rx_desc_sz + l3pad_bytes;
> -	buf_first_len = DP_RX_BUFFER_SIZE - buf_first_hdr_len;
> -
> -	if (WARN_ON_ONCE(msdu_len <= buf_first_len)) {
> -		skb_put(first, buf_first_hdr_len + msdu_len);
> -		skb_pull(first, buf_first_hdr_len);
> -		return 0;
> -	}
> -
> -	ldesc = (struct hal_rx_desc *)last->data;
> -	rxcb->is_first_msdu = rx_info->is_first_msdu;
> -	rxcb->is_last_msdu = rx_info->is_last_msdu;
> -
> -	/* MSDU spans over multiple buffers because the length of the MSDU
> -	 * exceeds DP_RX_BUFFER_SIZE - HAL_RX_DESC_SIZE. So assume the data
> -	 * in the first buf is of length DP_RX_BUFFER_SIZE - HAL_RX_DESC_SIZE.
> -	 */
> -	skb_put(first, DP_RX_BUFFER_SIZE);
> -	skb_pull(first, buf_first_hdr_len);
> -
> -	/* When an MSDU spread over multiple buffers MSDU_END
> -	 * tlvs are valid only in the last buffer. Copy those tlvs.
> -	 */
> -	ath12k_dp_rx_desc_end_tlv_copy(hal, rxcb->rx_desc, ldesc);
> -
> -	space_extra = msdu_len - (buf_first_len + skb_tailroom(first));
> -	if (space_extra > 0 &&
> -	    (pskb_expand_head(first, 0, space_extra, GFP_ATOMIC) < 0)) {
> -		/* Free up all buffers of the MSDU */
> -		while ((skb = __skb_dequeue(msdu_list)) != NULL) {
> -			rxcb = ATH12K_SKB_RXCB(skb);
> -			if (!rxcb->is_continuation) {
> -				dev_kfree_skb_any(skb);
> -				break;
> -			}
> -			dev_kfree_skb_any(skb);
> -		}
> -		return -ENOMEM;
> -	}
> -
> -	rem_len = msdu_len - buf_first_len;
> -	while ((skb = __skb_dequeue(msdu_list)) != NULL && rem_len > 0) {
> -		rxcb = ATH12K_SKB_RXCB(skb);
> -		is_continuation = rxcb->is_continuation;
> -		if (is_continuation)
> -			buf_len = DP_RX_BUFFER_SIZE - hal_rx_desc_sz;
> -		else
> -			buf_len = rem_len;
> -
> -		if (buf_len > (DP_RX_BUFFER_SIZE - hal_rx_desc_sz)) {
> -			WARN_ON_ONCE(1);
> -			dev_kfree_skb_any(skb);
> -			return -EINVAL;
> -		}
> -
> -		skb_put(skb, buf_len + hal_rx_desc_sz);
> -		skb_pull(skb, hal_rx_desc_sz);
> -		skb_copy_from_linear_data(skb, skb_put(first, buf_len),
> -					  buf_len);
> -		dev_kfree_skb_any(skb);
> -
> -		rem_len -= buf_len;
> -		if (!is_continuation)
> -			break;
> -	}
> -
> -	return 0;
> -}
> -
>   static int ath12k_wifi7_dp_rx_process_msdu(struct ath12k_pdev_dp *dp_pdev,
>   					   struct sk_buff *msdu,
>   					   struct sk_buff_head *msdu_list,
> -					   struct hal_rx_desc_data *rx_info)
> +					   struct hal_rx_desc_data *rx_info,
> +					   struct list_head *list)
>   {
> -	struct ath12k_dp *dp = dp_pdev->dp;
> +	struct ieee80211_rx_status *rx_status = IEEE80211_SKB_RXCB(msdu);
> +	struct ieee80211_rx_status *status = rx_info->rx_status;
> +	struct ath12k_skb_rxcb *rxcb = ATH12K_SKB_RXCB(msdu);
> +	struct sk_buff *last_buf, *frag_list = NULL;
> +	struct ieee80211_link_sta *link_sta = NULL;
>   	struct hal_rx_desc *rx_desc, *lrx_desc;
> -	struct ath12k_skb_rxcb *rxcb;
> -	struct sk_buff *last_buf;
> +	int ret, msdu_len, rx_desc_headroom;
> +	struct ath12k_dp *dp = dp_pdev->dp;
>   	struct ath12k_hal *hal = dp->hal;
> -	u8 l3_pad_bytes;
> -	u16 msdu_len;
> -	int ret;
> -	u32 hal_rx_desc_sz = hal->hal_desc_sz;
> +	struct ath12k_dp_peer *peer;
>   
>   	last_buf = ath12k_dp_rx_get_msdu_last_buf(msdu_list, msdu);
>   	if (!last_buf) {
>   		ath12k_warn(dp->ab,
>   			    "No valid Rx buffer to access MSDU_END tlv\n");
> -		ret = -EIO;
> -		goto free_out;
> +		return -EIO;
>   	}
>   
>   	rx_desc = (struct hal_rx_desc *)msdu->data;
> @@ -557,56 +471,131 @@ static int ath12k_wifi7_dp_rx_process_msdu(struct ath12k_pdev_dp *dp_pdev,
>   	ath12k_dp_extract_rx_desc_data(hal, rx_info, rx_desc, lrx_desc);
>   	if (!rx_info->msdu_done) {
>   		ath12k_warn(dp->ab, "msdu_done bit in msdu_end is not set\n");
> -		ret = -EIO;
> -		goto free_out;
> +		return -EIO;
>   	}
>   
> -	rxcb = ATH12K_SKB_RXCB(msdu);
>   	rxcb->rx_desc = rx_desc;
> +	rxcb->is_first_msdu = rx_info->is_first_msdu;
> +	rxcb->is_last_msdu = rx_info->is_last_msdu;
>   	msdu_len = rx_info->msdu_len;
> -	l3_pad_bytes = rx_info->l3_pad_bytes;
> +	rx_desc_headroom = hal->hal_desc_sz + rx_info->l3_pad_bytes;
> +	/* When an MSDU spread over multiple buffers MSDU_END
> +	 * tlvs are valid only in the last buffer. Copy those tlvs.
> +	 */
> +	if (rxcb->is_continuation)
> +		ath12k_dp_rx_desc_end_tlv_copy(hal, rxcb->rx_desc, lrx_desc);
>   
>   	if (rxcb->is_frag) {
> -		skb_pull(msdu, hal_rx_desc_sz);
> -	} else if (!rxcb->is_continuation) {
> -		if ((msdu_len + hal_rx_desc_sz) > DP_RX_BUFFER_SIZE) {
> -			ret = -EINVAL;
> -			ath12k_warn(dp->ab, "invalid msdu len %u\n", msdu_len);
> -			ath12k_dbg_dump(dp->ab, ATH12K_DBG_DATA, NULL, "", rx_desc,
> -					sizeof(*rx_desc));
> -			goto free_out;
> -		}
> -		skb_put(msdu, hal_rx_desc_sz + l3_pad_bytes + msdu_len);
> -		skb_pull(msdu, hal_rx_desc_sz + l3_pad_bytes);
> +		skb_pull(msdu, hal->hal_desc_sz);
>   	} else {
> -		ret = ath12k_wifi7_dp_rx_msdu_coalesce(hal, msdu_list,
> -						       msdu, last_buf,
> -						       l3_pad_bytes, msdu_len,
> -						       rx_info);
> -		if (ret) {
> -			ath12k_warn(dp->ab,
> -				    "failed to coalesce msdu rx buffer%d\n", ret);
> -			goto free_out;
> +		if (!rxcb->is_continuation &&
> +		    msdu_len + hal->hal_desc_sz > DP_RX_BUFFER_SIZE) {
> +			ath12k_warn(dp->ab, "invalid msdu len %u\n", msdu_len);
> +			ath12k_dbg_dump(dp->ab, ATH12K_DBG_DATA, NULL, "",
> +					rx_desc, sizeof(*rx_desc));
> +			return -EINVAL;
>   		}
> +
> +		if (!rxcb->is_continuation ||
> +		    msdu_len <= DP_RX_BUFFER_SIZE - rx_desc_headroom)
> +			skb_put(msdu, rx_desc_headroom + msdu_len);
> +		else
> +			skb_put(msdu, DP_RX_BUFFER_SIZE);
> +		skb_pull(msdu, rx_desc_headroom);
>   	}
>   
> -	if (unlikely(!ath12k_dp_rx_check_nwifi_hdr_len_valid(dp, msdu,
> -							     rx_info))) {
> -		ret = -EINVAL;
> -		goto free_out;
> +	if (!rxcb->is_frag && rxcb->is_continuation) {
> +		unsigned int frag_len = 0, truesize = 0;
> +		struct sk_buff *skb, *last_frag;
> +
> +		/* The MSDU is spread across multiple rx buffers */
> +		msdu_len -= (DP_RX_BUFFER_SIZE - rx_desc_headroom);
> +
> +		while (msdu_len > 0) {
> +			struct ath12k_skb_rxcb *cb;
> +			int len;
> +
> +			skb = __skb_dequeue(msdu_list);
> +			if (!skb) {
> +				WARN_ON_ONCE(msdu_len > 0);
> +				goto free_frag_list;
> +			}
> +
> +			cb = ATH12K_SKB_RXCB(skb);
> +			if (cb->is_continuation)
> +				len = DP_RX_BUFFER_SIZE - hal->hal_desc_sz;
> +			else
> +				len = msdu_len;
> +
> +			if (len > DP_RX_BUFFER_SIZE - hal->hal_desc_sz) {
> +				dev_kfree_skb_any(skb);
> +				goto free_frag_list;
> +			}
> +
> +			skb_put(skb, len + hal->hal_desc_sz);
> +			skb_pull(skb, hal->hal_desc_sz);
> +
> +			if (!frag_list)
> +				frag_list = skb;
> +			else
> +				last_frag->next = skb;
> +
> +			skb->next = NULL;
> +			last_frag = skb;
> +
> +			msdu_len -= len;
> +			frag_len += skb->len;
> +			truesize += skb->truesize;
> +			if (!cb->is_continuation)
> +				break;
> +		}
> +
> +		if (frag_list) {
> +			skb_shinfo(msdu)->frag_list = frag_list;
> +			msdu->data_len = frag_len;
> +			msdu->len += frag_len;
> +			msdu->truesize += truesize;
> +			msdu->next = NULL;
> +		}

nit: This multi-buffer MSDU processingt and frag_list preparation along with the clean ups 
can be better done in a separate function?


