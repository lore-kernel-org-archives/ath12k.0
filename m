Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B130606A31F
	for <ath12k@archiver.kernel.org>; Mon,  7 Dec 2026 02:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PH/mUsLL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U877WUQB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qo4DBFqS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=//NX2cZflsm61RoDqt6Ht24OJSPP5jnhpyex6eYQD60=; b=PH/mUsLLVnlu27
	mVNNRyRe09Elyk4pkh2btNPc8haP2wHI254varSwTs4eEfsfY48ww5pTOKnLE1eHQ7BppQd8p90vz
	6WTsQ09b38qtCXEiJCt2wJhE6Nbytryds4lG+W0bkfveWI+YzzdxGBwKhtfICJGKRtgLZ+ugy9BDA
	PvQF/DBtlQN4OU0QIiWCd5wBSrPOY0eFbqc8sJonifJ8lN7dn90fJEVZfUlEleU3bAVVKoyf4XVLb
	7eEfJtSgp//HrcVn8hz9eWQocXGD58EaeR83HepDfmEWnGyEiGi8dpJfBkALVwgIVK6iXHieuGhD3
	I2xS8Zhf5hblt4zWlISw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOJy-00000004Ouh-3Kct;
	Mon, 07 Dec 2026 02:19:18 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOJu-00000004OuM-1l85
	for ath12k@lists.infradead.org;
	Mon, 07 Dec 2026 02:19:15 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706fGK1441434
	for <ath12k@lists.infradead.org>; Mon, 7 Dec 2026 02:19:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	//NX2cZflsm61RoDqt6Ht24OJSPP5jnhpyex6eYQD60=; b=U877WUQBZiKRsx2z
	qCkxv38wAz1Ft0YA0rz9rDKaImomeCihCLTHjqH+WwH5LsnvyCgoQ+nWXTw4IL6e
	GXG4ljVn1jikUJ3aF8Q6jjcTG6mTvp/DMw9iCpHHaJ/vBb2Sxz9+rK6ttr9mi7Ie
	17qWMjHThgkwLIbeSMrJiS56RfRDJbrmxoABEXjEGklkX3zbAc5F9THrnIn7gFBI
	w7zF2bKUUe8qFEJ/pV69bUpMLcwYBbHleSguOXqfHoJb3jVFj1HtHpxDF7CvhrdQ
	iwkN2XpExo+wABz0q8SxUZdGD4Ruc5VtFBb1yGMV7iTFSEp8xbtsl8Y41pGS1P2Q
	vQvz6A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs54gs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 07 Dec 2026 02:19:13 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso2648062a91.3
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 18:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796609953; x=1797214753; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=//NX2cZflsm61RoDqt6Ht24OJSPP5jnhpyex6eYQD60=;
        b=Qo4DBFqSxPeGgF8ROhBfodc+4oqrICyHElCYCbhUVad3EpV0cG4J9nxBJpUVM6mpMg
         ThUNDqoF+jl1Kt6LpDk/WRFfwk1UFQYvahOOPRy9AcmpQkn842Vl1lpYnOpFxVFSalqX
         YY1IFX7+DMULlb4InB4zrX8Bc5foHAA3y9vogbLxIIc8inW0fIivJWHeTIi3nJtwj5iv
         CI/TOCTtZXIUci8W5P+VuJStzHMRuYM0nIJIl8Qt8Nc3mVvo8QhA7VjfLKK7aYken+C+
         wtLzRshu3526ijHhCbWMzDPKW3jvnza2yAYEnnUVL7YTxO+TPOhtO2cSepdW/RIbBIXn
         jwkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609953; x=1797214753;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=//NX2cZflsm61RoDqt6Ht24OJSPP5jnhpyex6eYQD60=;
        b=jjcJN3ZaUt7uJDGJ8uNxAN4olZrTIp45OBCSkTaxS9JPTj/asb0BTo6MlaIQxAGZsx
         PP8zXk7mKiU+HTY/sgk2lCdTzj419+QN/bUBsVAMdIVxP8ivjFaebgJgXv0ey/zVLYv9
         33KpGZGqo2Up3DLQwbUvAdSrUoClfP5IrbvVXhiytGgDKhF0GDexwLfGl6Yt9beOhUAJ
         LtQgqZuOFvzf5TIiXEBJbRW0d/1TxXvgnXtdtsntrr2TA8/kKbd4kKod+Eo6Kd7o404F
         qdsK5m0szdz+9UbB+1aEdSSCmPb3sAiXIpwB31YldSIzlaWdykYtSDQ3LFoVOI9+QNbo
         Kzqg==
X-Forwarded-Encrypted: i=1; AL+hErERTYZ9f0718R8vAkXGJRWgnGJTAeDPPQe+DrOWK3nHFchyWOB97xyGdAqP9nXvLZEYmPBjGHM=@lists.infradead.org
X-Gm-Message-State: AB4q+uEgKEu5yHNnQaDuERwVtA5+vieIXkNK4tD4T56ih6BbYMWb5JF9
	7LDlJvyGVG89wTuDPbsAKKQxXZIuY2RSionSXWyb+xYWIhsVyV9MdM5Gbh/T0c2U4cEUxk/pHtM
	2xtB2eEI8FStHrWPjLzPW/+EHT68eFCLzIQzkvzLJyw/1ZKXDeUkx72EkH34gnwQw
X-Gm-Gg: AZFdTZfc79tTcowx4ipgZvNfXpGMA2YGd40yQilECyDw7kQvhxPYRQHYoNm2oZge/44
	GbehnLI+eGlFASr8yogMo5tm3PqD2LIWkqcdNlagREnKDqgdqcebSGe+AC2cX2b6t7Rk8HfnQy7
	ZPpmapHBu8WsYcZegD0663lKuYKQ6mGkd235k451Mxc3C3xAoJEqud7QskQbCyYEviEtJJV3ouL
	mm6TfRBromiWQvz421IwpK3RNHQqE0JrkO0hLvCJo3n5BEFoGSP02JCzZs6M85IEJXsGGy9PAAu
	0ex3/oYlWroRyBu9gHDGdNSSCiMP61nUCBEcFdOL8gd0TouKQhz/xusJcblGMEdtOJob0nwd7Co
	DJczUTRSCVrNYU+AOK8bX2yrwjV7jBp8P1bjqD77dhIvqRo3IXAL6dOE7S9zhgQ0HEnf1iPFy1k
	I0DM4=
X-Received: by 2002:a17:90b:248f:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b5e053b55amr6024535a91.3.1796609952935;
        Sun, 06 Dec 2026 18:19:12 -0800 (PST)
X-Received: by 2002:a17:90b:248f:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b5e053b55amr6024524a91.3.1796609952518;
        Sun, 06 Dec 2026 18:19:12 -0800 (PST)
Received: from [10.239.104.253] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm19914534a91.0.2026.12.06.18.19.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 18:19:12 -0800 (PST)
Message-ID: <214a4738-6420-4133-8c68-c1dfcdbb82c2@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:19:07 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-current] wifi: ath12k: fix DP used for WBM error
 buffer refill
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>, Kalle Valo <kvalo@kernel.org>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
References: <20261017-ath12k_wifi7_dp_rx_process_wbm_err-fix-dp-replenish-v1-1-21eff2270080@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261017-ath12k_wifi7_dp_rx_process_wbm_err-fix-dp-replenish-v1-1-21eff2270080@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNCBTYWx0ZWRfXydjONEq2kJSz
 K4laLWC0a6suvKyftInGWRzGdEBZt0F/rasDZuthvuzyK0IAzMDSSjg6zbe2NDjDA6PXASKoap2
 UO08MKux5Jf7nAlmiKUFSK7L9O+b/238WI5bDE5ztOZgZmAD4Y0/uReL6Ta4UIW8BBODQ55VUXc
 K44CCswR32G3UlMdFybOII4imYVtFNqfkOHOY4B66r0Y1aMva/Oc3Mt5HQzXY8nXnKQoLUXgxPZ
 TpKBDZ7EulyEZY6yQJLkkUYbHtKs53iFvHerzYVoCFYYbKtvKwYkFMQbvtHfWtAmsTfThI+z71U
 QB/F8+dJoEhIaDCtLqaC55Q84PVpath9CaZAi0XRFy8d2lq5nqb+0dEwR1QN4JDmlOK/L6ju9wk
 t5xqCsfGiQ3/Wx1jYIvKpBM/YVyjYbfcfZ+Xf/CxWYckYbyfydX6m4sCZeNB3LaFg2vgkg9whZ3
 +KoZPGsGiaQj4g+7OAw==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b1617a1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=2NkOiLrFIAxAN-kG7esA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNCBTYWx0ZWRfX7egFDRldOfEY
 QcqDcwFvzZoniF5xqEmg1IQgFnhrd89ohnDjguh4q23xAnwqwwST0rP9/oufvHtOD+Imkmh5pSq
 i54aFOYR/buJvo43f2ziSda4vZQ9LnE=
X-Proofpoint-ORIG-GUID: 0t3CBVuFQ5XlFO1icA10AHvqIExQ9hH4
X-Proofpoint-GUID: 0t3CBVuFQ5XlFO1icA10AHvqIExQ9hH4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070004
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_181914_494356_91E498D9 
X-CRM114-Status: GOOD (  14.25  )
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



On 10/17/2026 5:36 PM, Lorenzo Bianconi wrote:
> ath12k_wifi7_dp_rx_process_wbm_err() replenishes RX buffers belonging to a
> partner device, but passes the current device's DP object while using the
> partner device's refill ring. This can map replacement buffers with the
> wrong DMA device and access the wrong RX descriptor state in multi-device
> setups. Use the partner device's DP object consistently when replenishing
> its RX buffers.
> 
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: 1d18b197bc4b ("wifi: ath12k: add partner device buffer support in receive data path")
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> ---
>  drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> index 95d87dd67872..c3e4ec0ac281 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> @@ -2052,7 +2052,7 @@ int ath12k_wifi7_dp_rx_process_wbm_err(struct ath12k_dp *dp,
>  		partner_dp = ath12k_dp_hw_grp_to_dp(dp_hw_grp, device_id);
>  		rx_ring = &partner_dp->rx_refill_buf_ring;
>  
> -		ath12k_dp_rx_bufs_replenish(dp, rx_ring,
> +		ath12k_dp_rx_bufs_replenish(partner_dp, rx_ring,
>  					    &rx_desc_used_list[device_id],
>  					    num_buffs_reaped[device_id]);
>  	}
> 
> ---
> base-commit: 08a3f02fea636e97a7422d1512f76dacdb5b0887
> change-id: 20261017-ath12k_wifi7_dp_rx_process_wbm_err-fix-dp-replenish-2c7ec293f37e
> 
> Best regards,

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

