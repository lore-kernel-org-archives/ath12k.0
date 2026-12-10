Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61529606A338
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 15:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PRar/TEj;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fDOlEF5E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hi7GT8fl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ancoeHnY9aLeQMKzXY8stu98rFfqsucvlGSKiS3//+A=; b=PRar/TEjTyGUrn
	8cjle9hbNa18pc3ZuUuCuqoI6mT9uyuARv8QpsEp7nzbZ6a67U69ACPjuHOfKB0azWTCUfowJGktK
	pQVTtn0Gxn/8QEh7We7rNqJKAf58oKCieYlmLIUZFOwSabzdHGHm1F9wG/JRFZbOIP3CWX0Za+H7V
	UlUWcnhO6J2ZCvmA8zEAk/06pyosA59KnwyEa+V3EW+XFBjGOagATQ/GY1S2dkD/Ieq9Kn+uNySV5
	d6ruMKldDZJbRIqTozv34tszzUjDCA4nfsZVPbGoTT4P9BITxgs3hPTmcDjQZjVbiETjzk8ceTcci
	B6wXddlNpzoYw+24LVEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgIM-0000000FoDN-26Sl;
	Thu, 10 Dec 2026 15:42:58 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgIH-0000000FoC6-2ERf
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 15:42:56 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACh7iv098015
	for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 15:42:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ancoeHnY9aLeQMKzXY8stu98rFfqsucvlGSKiS3//+A=; b=fDOlEF5E5U9LV7ub
	63/Aj9ACOg/vEyOcopD2q02KkRA3NaYRCQ/wlyMaRC+UvKQlh/YbGGt/FSlToXv4
	TNTkiPKD/F3K7Wn+vSkvDLmUW7bqoX8fod0AVzKHwA1/AHbQ19J35nC+OEuTgrSl
	jNmB5slBHemuAo9yzyxQRKAzWgJjusM8DaUtmbMAwVt1tA8XMyjldW76B2UMzVaR
	29Gxmq0DdjJ3wQpXCg5g4nJ8/m5EZ6V9BXohQjgsjoT9AHpMFgxCEx9C4PtpZPH6
	btrN6h/UmCIeCpmj+3F9XY1T7zNrx4HU9BwVufVO8iWqqpCllzmEhy3sV5OJpi+J
	a9ngUg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnghyjt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 15:42:51 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so2805663eec.1
        for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 07:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796917371; x=1797522171; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ancoeHnY9aLeQMKzXY8stu98rFfqsucvlGSKiS3//+A=;
        b=Hi7GT8flGdtWdg6eSG7Fs2S8Z7N8LZHm7XlbPtUnpvi51alKiPgcD5+dPg6TDuqzJQ
         r6/kesRCytDrK/Qc6TskT+7n9qfnwPQ1VemzJnn+eW9U78ipZxsIE7hA8s0tiwBO6mpn
         VV4YzE+rHgGBw1IGqyPUBeMm+klAipd/KAg+oORQTwgH4WBI6hZccBYBAhahPSyc4kk6
         DITvE0YA2kw3oDowykPwFh5CWFqnae8nHUrQJiDV0KTFdVqcqc4Dm8Trbr1QNU8kNevw
         if9P5ZtprroH/2v7SOeh/2ypA0txMZhLqkabbspXOitASYuLKfj3FqoMCWaCME13jaEt
         tSjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917371; x=1797522171;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ancoeHnY9aLeQMKzXY8stu98rFfqsucvlGSKiS3//+A=;
        b=esapspXW05j3Byt0NeGXYtqb+Fpd3Du5eCg8N4qne9IbVqdU77NO7qneRJfGLonXLc
         1iQCMg90Al1aROrRQ0Hwk/N8Yftlg5iDG5lQxBuHur7EsEewQ85HKp9ln1POyVt2a540
         9Ut2dDqX07k2AYo+R0zhQMB46iw1fLXoE+t9R2qWHm+oDbkERXZ0J0yohdHQb/2N3qhC
         97ncPgJj7C0JzQEyngaO5PgwbAr2JCYcSikVqxRDF9rNxT+emv9bS+FJbppWhoAWTcD9
         YcFctM2MvHa7uewQfGariOQ34TGF0VP6Z5AQvbA9TpCPz3EEZCvNXiNuw9ku1FGgLeBG
         Rf7Q==
X-Forwarded-Encrypted: i=1; AL+hErHLnXDgF5GnyvEgkVcFk4W1FN2boSYvCZiEGcWEnWtKObM+5A9s+wgcDsHNsktPdiCb0XqBWfE=@lists.infradead.org
X-Gm-Message-State: APuU4Z8UIcxHbNv9IC1CDjxRPN29Qn+eEhG8qwfff2VMYDlLRJ3EOwg5
	Lij4s4JRcXAjoF0hPcQeYrkvOkPAh7L0tpN6i0W8z+WoljZ3ih8gNFqYYRo1/eQVnI3yHpU1G8k
	zcDxCTQAe30DEsvTj2lp73Q+t39QSmf97ocuauQMnIrNJrJ4OfzKFssTg7fd8x8Uo
X-Gm-Gg: AZFdTZdFwLBcEz14ca1J4tzVjG7e2jiPfClcGx/Zp0LTSF5W8eloDRL2gspqHUSs+ih
	sVPPr2Se9+1VTauulXEfLL5dkzlgpeHv/SbUlFhP1unObf7/SVIEAW6K5IPLOA3fsLOopZkPgEy
	Y8YvuqC3E0wuV8Yo4sXkA4ijgte9MFefvy7g7VgyChn+T4rHhUwW6W70iH+e9dGkJ+0eHnHX+Ha
	69hPS5nKWHHG0MpJfhrSLj4zG731QAhnaQoWS79yB8bMQhvjezQ+v8n8I2ot66gInz+DXakyuc0
	zpF6sI9ZlVRpxPOCujyxSekXzmvIxCx1gPsT2WS1AckR3z5BIgF/27kEE+bXh6Z1ureHwkhxlXF
	/Sk+YSw+a6pQAuu4KVfCUlVX7Hsj9Aw/BSKhcWQMJs9OXMEEkTTTku3C8hgq3OW+cVZSEk7kemH
	0yTuDRrsr8qBBfwc392iA=
X-Received: by 2002:a05:7300:b106:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-389bc5ed72emr7796046eec.20.1796917370743;
        Thu, 10 Dec 2026 07:42:50 -0800 (PST)
X-Received: by 2002:a05:7300:b106:b0:36a:1f4f:3e9 with SMTP id 5a478bee46e88-389bc5ed72emr7796016eec.20.1796917370210;
        Thu, 10 Dec 2026 07:42:50 -0800 (PST)
Received: from [192.168.0.3] ([49.204.132.122])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm23979296eec.22.2026.12.10.07.42.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:42:49 -0800 (PST)
Message-ID: <dd86ef57-2a01-470e-9366-3a19c8ac8e6d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 21:12:44 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v3 4/4] wifi: ath12k: use ieee80211_rx_list() to
 deliver packets to mac80211
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        P Praneesh <praneesh.p@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
References: <20261204-ath12k-rx-avoid-realloc-v3-0-d98c7fa283ef@oss.qualcomm.com>
 <20261204-ath12k-rx-avoid-realloc-v3-4-d98c7fa283ef@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261204-ath12k-rx-avoid-realloc-v3-4-d98c7fa283ef@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: zBpgkR85a_cNpjU_c6sG2f2lMPa6E5T-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX2pGgJkZx2QPE
 NdEQYSRBzBf4NHyouKmlxziJGBvrTlzkArinathQE3KhvjpGx8hoU9pcEjEabWsABX1jZZigU+V
 nEQY6UZPlxD0FP07ZPvy2WIJocFReM/4sb4xULMVG2cr9YdU0hMcqC34J1CYEvJxpRhSQam/Bxd
 q8y/Z+ToBPPfP6KBAir4CgWn8wpNeMr08a5jyDsyO2mue/XQFgHpAIyW50NsxRWz9gM78zIjUGD
 d4R9VZ3VzuUftF7Pj5KSwigWw7QxgCzCbey9zso7ZP0wah0D3jkcTp0DkeB1iZ/WY78a2Lh7YF+
 0IzhG+FLyRQKUWjoI5kxVxHsQBAm1YaDnMaNyjr89pcKWe62VrxD3NPSRidNS3GLkeZH4k6tzu/
 q12mNFmPW6iskxv5zzerae7K7zE2rF1lVi6tqevcklppCuVpdxksHW3wsunMUhkMbgPjFoeZ4U0
 9WJeFzbsxu66OKgC2GQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfXyjP0Cv432hBT
 OgNoMBwbpB2HQ+PBwnO2SwzDofmotf20yCyPfL1erI/JoMUuVx4XurX69IpEG/BP0oqQrkE0awT
 4fLZsrUErFAC3rVVlphoYDOQs/cLMH4=
X-Proofpoint-GUID: zBpgkR85a_cNpjU_c6sG2f2lMPa6E5T-
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1ac87c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=xQHcqhivFKTqK0cfspO5uQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=WYjkKoXYxhk2KMsMG9kA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100062
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_074253_700961_36AF6B3E 
X-CRM114-Status: GOOD (  30.42  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 04-12-2026 21:32, Lorenzo Bianconi wrote:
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
>   drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 236 ++++++++++++++------------
>   1 file changed, 123 insertions(+), 113 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> index f151f7de5554..0d938cedbf0c 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> @@ -442,113 +442,99 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
>   }
>   
>   static int ath12k_wifi7_dp_rx_msdu_coalesce(struct ath12k_hal *hal,
> -					    struct sk_buff_head *msdu_list,
> -					    struct sk_buff *first, struct sk_buff *last,
> -					    u8 l3pad_bytes, int msdu_len,
> -					    struct hal_rx_desc_data *rx_info)
> +					    struct sk_buff *msdu, int msdu_len,
> +					    int rx_desc_headroom,
> +					    struct sk_buff_head *msdu_list)
>   {
> -	struct sk_buff *skb;
> -	struct ath12k_skb_rxcb *rxcb = ATH12K_SKB_RXCB(first);
> -	int buf_first_hdr_len, buf_first_len;
> -	struct hal_rx_desc *ldesc;
> -	int space_extra, rem_len, buf_len;
> -	u32 hal_rx_desc_sz = hal->hal_desc_sz;
> -	bool is_continuation;
> +	struct sk_buff *last_frag, *frag_list = NULL;
> +	unsigned int frag_len = 0, truesize = 0;
>   
> -	/* As the msdu is spread across multiple rx buffers,
> -	 * find the offset to the start of msdu for computing
> -	 * the length of the msdu in the first buffer.
> -	 */
> -	buf_first_hdr_len = hal_rx_desc_sz + l3pad_bytes;
> -	buf_first_len = DP_RX_BUFFER_SIZE - buf_first_hdr_len;
> +	/* The MSDU is spread across multiple rx buffers */
> +	msdu_len -= (DP_RX_BUFFER_SIZE - rx_desc_headroom);
>   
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
> +	while (msdu_len > 0) {
> +		struct ath12k_skb_rxcb *cb;
> +		struct sk_buff *skb;
> +		int len;
>   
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
> +		skb = __skb_dequeue(msdu_list);
> +		if (!skb) {
> +			WARN_ON_ONCE(msdu_len > 0);
> +			goto free_frag_list;
>   		}
> -		return -ENOMEM;
> -	}
>   
> -	rem_len = msdu_len - buf_first_len;
> -	while ((skb = __skb_dequeue(msdu_list)) != NULL && rem_len > 0) {
> -		rxcb = ATH12K_SKB_RXCB(skb);
> -		is_continuation = rxcb->is_continuation;
> -		if (is_continuation)
> -			buf_len = DP_RX_BUFFER_SIZE - hal_rx_desc_sz;
> +		cb = ATH12K_SKB_RXCB(skb);
> +		if (cb->is_continuation)
> +			len = DP_RX_BUFFER_SIZE - hal->hal_desc_sz;
>   		else
> -			buf_len = rem_len;
> +			len = msdu_len;
>   
> -		if (buf_len > (DP_RX_BUFFER_SIZE - hal_rx_desc_sz)) {
> -			WARN_ON_ONCE(1);
> +		if (len > DP_RX_BUFFER_SIZE - hal->hal_desc_sz) {
>   			dev_kfree_skb_any(skb);
> -			return -EINVAL;
> +			goto free_frag_list;
>   		}
>   
> -		skb_put(skb, buf_len + hal_rx_desc_sz);
> -		skb_pull(skb, hal_rx_desc_sz);
> -		skb_copy_from_linear_data(skb, skb_put(first, buf_len),
> -					  buf_len);
> -		dev_kfree_skb_any(skb);
> +		skb_put(skb, len + hal->hal_desc_sz);
> +		skb_pull(skb, hal->hal_desc_sz);
> +
> +		if (!frag_list)
> +			frag_list = skb;
> +		else
> +			last_frag->next = skb;
> +
> +		skb->next = NULL;
> +		last_frag = skb;
>   
> -		rem_len -= buf_len;
> -		if (!is_continuation)
> +		msdu_len -= len;
> +		frag_len += skb->len;
> +		truesize += skb->truesize;
> +		if (!cb->is_continuation)
>   			break;
>   	}
>   
> +	if (frag_list) {
> +		skb_shinfo(msdu)->frag_list = frag_list;
> +		msdu->data_len = frag_len;
> +		msdu->len += frag_len;
> +		msdu->truesize += truesize;
> +		msdu->next = NULL;
> +	}
> +
>   	return 0;
> +
> +free_frag_list:
> +	while (frag_list) {
> +		struct sk_buff *skb = frag_list;
> +
> +		frag_list = frag_list->next;
> +		dev_kfree_skb_any(skb);
> +	}
> +
> +	return -EINVAL;
>   }
>   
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
> +	struct sk_buff *last_buf;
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
> @@ -557,56 +543,74 @@ static int ath12k_wifi7_dp_rx_process_msdu(struct ath12k_pdev_dp *dp_pdev,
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
> +		ret = ath12k_wifi7_dp_rx_msdu_coalesce(hal, msdu, msdu_len,
> +						       rx_desc_headroom,
> +						       msdu_list);
> +		if (ret)
> +			return ret;
>   	}
>   
> +	if (!ath12k_dp_rx_check_nwifi_hdr_len_valid(dp, msdu, rx_info))

This drops unlikely() annotation. If this is intentional, please capture that in
the commit message.

