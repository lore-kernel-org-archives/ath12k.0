Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BC4606A322
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 03:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XzyupnCs;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZFjmx5eW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YQ+yWxmR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aCnt+bzmm24fv/NGOWVzdPCG8Pej1sk7m2WSw9r2jK4=; b=XzyupnCs+reUMH
	dwli05iq6FdVcy3xHSXRBl2Jo6xzaRPv/qQx9cRnD0PhLZyyEDugaibeRWPXPtFnNi0/43jVI2MGK
	ZdXc/7uxTDqLT3YSsd296LErmG8MbJdsgBAO0FAmINve7REyQv8lTnytBa25IXnY1T/6nLnrUyWIR
	ldNGkNCAo/czvVSDOvQGk/azagRqB9DNHnWG6TvI790cIqI1Z0bmyQNUcP0iEUcBvSuP4c54LzUPT
	NE6AVQZeSWL6zhoWZseid6lKs+Z2xFOH40xy1he4XZMRH0Pds0dUfDDkz6c1UE5RlEtpOf4z4WF+h
	R5k1UYChwUxHH7VPJVHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxz1-0000000DSlT-2tEd;
	Thu, 03 Dec 2026 03:59:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxyz-0000000DSkt-0VO1
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 03:59:46 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3367oh1713348
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 03:59:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aCnt+bzmm24fv/NGOWVzdPCG8Pej1sk7m2WSw9r2jK4=; b=ZFjmx5eWyY/er1rb
	op+XKSGiy7ETieZwcNZHRt7oVeCC+a70wvJ9R33CoE5o4G42WJMUUKB5fULyzmJ/
	stFdI9Rs8+9WFpv8JgMxbSXkYHxJVhJbpWLIp8jMOhhYWOosR5roGZrN3IqMOJZX
	s2Hqb4+kXgvXdjT9o6G9pQ0IETSG5CBDfWsmnvOIa+K77+jWoGWNIduEJfbArug9
	AtOAJHkO9uG0ORN/jNSt5V6eKmKry5scsk6FavYWj9nV22KcIYSgX9jZzzNoeiFX
	lLaALevhlbRqNSL1EnWztzQbkZmjqAQ/TsBCICryesmQrtXdl+NQYYzNeNbw8Uwo
	CpoHDw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx41na-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 03:59:43 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so12164519eec.0
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 19:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796270382; x=1796875182; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aCnt+bzmm24fv/NGOWVzdPCG8Pej1sk7m2WSw9r2jK4=;
        b=YQ+yWxmRFoHLrHdOBZQDvaD2t+oUh8oO1VkShMJx6OgR7zCuyf11AA7Hv3ZKSHKECc
         ZpVZkUQ6Z2FSNU+WhHz1CKoW9UaL5xOi5IqS+uoqDl4TvYacuUCAW+7pNbIpZmF8RU+M
         CG7xg8Ny94aedVPONxHu5L+176uxfAeHiZ0QCWAhb9V7cpi/1aZD5JtqXviZK70JXwTk
         pF/+NrfLnx+g06r9Ko1NCZHbyzIsdZBZDzEC3KxY4bK9ecgHcIye138Z2/zfa4GijOm2
         2HV+UMHwCQBVmInnYQapfIgYfnZd97vKkIBJGGNweGKMWoRizxMAwOaFGIjwlZ/AtVU0
         j5AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796270382; x=1796875182;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aCnt+bzmm24fv/NGOWVzdPCG8Pej1sk7m2WSw9r2jK4=;
        b=kU9j07/bLe50zz0YaaY3vaz3Ywb3WFkcEy5ITOg89lU3DBXX+LlByWOpozkGNFZdnl
         UgiTzvE9U4m5wOTbB2r1F3PJIf5coLKkbq+Mw0pYc4JELIRAZGe//HA0AK96ai2zYvBC
         Lf/Z9uA6mDQXCUAY7QK7iSRun42lrWG8N3xA0U5vMAT+AsHo4ceBkr29wotyrahCBukh
         kguHiM//zpqIbx7dd+mhdAr9ijXuCBL6Flrp59Jl8fopbdUYWxWnHUDffkbLQIIvdZWx
         StRtQoknOXbaKY+YVoxsgshNR+99TT4ypznHhWWjN+udxnuYnIeEtkIv909rOut30LQS
         I7EQ==
X-Forwarded-Encrypted: i=1; AL+hErETKy7YuXKqSkD2ATvSikM8CbYdxN/hk0nuyBNimmRYHZn8CGPnfZ4DwNdkSlA+Rq/vHgXKO3M=@lists.infradead.org
X-Gm-Message-State: APuU4Z+rZlrZV9IuTiJ3Mnll+Q3GaaCLo8GD60Sxv2hQYPIhQMAF8HA7
	YdzpJjhL7iL82AV09fBV5a6a8825m/Qyin9i1zu22VLH50Q1uYJx65STx6OgY3PXNAqkYdnHEaT
	SGn4Gln3PeeX5AmID+zP+6xY4zpYKSOaNSpf1VLYeYnB9vTOyXgw7LsCaVVoBT8Sm
X-Gm-Gg: AZFdTZdIWeTr+aN+/2lnsHLDjbWP+iiuLgh10B9ttWg67vyhazCnFRxdeaHdvse/RR0
	ZSOb3R6ajVvLfPz0GA2ZOOrThR2bjSYBos+lmgyfTJQrO1u1tWO2g+6r8iVBWJ4jYp5ts5hjyKR
	NbEFXHhy+urg3TyBBddOkYPcQK5pWfNL4RU9vZe4RCjxY2TJY5g0ZCjh/VB5TBG5xYMyTpxlDLc
	m5kC/hQ/G2vN84zSBDMAU23MWN5m09LUbmfxjASgC90a15PtGCXUYCZJCnntv5/4wabmfy2diLT
	zn7rRuUkAoJAt0+KBnSwKH8VV82AWr/KOIfKScKavhK0ElkUoLeRkUdUHgUZ9j8bNXbXRY0FVTf
	rf/3a7o3Sk8kdjE8IAeNcyShiLfVy6ZdHm/FvCJq75EdY6GvKaZHxU4+VY+bXjcAIJpyRJmk/G7
	Z6bBazxfd/eEY8DxDelqFR
X-Received: by 2002:a05:7300:6703:b0:387:4409:ac6 with SMTP id 5a478bee46e88-38744090d28mr779747eec.35.1796270382407;
        Wed, 02 Dec 2026 19:59:42 -0800 (PST)
X-Received: by 2002:a05:7300:6703:b0:387:4409:ac6 with SMTP id 5a478bee46e88-38744090d28mr779731eec.35.1796270381936;
        Wed, 02 Dec 2026 19:59:41 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38744926333sm1362826eec.27.2026.12.02.19.59.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 19:59:41 -0800 (PST)
Message-ID: <34a91fd7-9614-4cd7-9d75-d30d6a2861f7@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 09:29:37 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v2] wifi: ath12k: Avoid using dev inside the HAL
 object
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261203030601.2294890-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261203030601.2294890-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b10e92f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=0urlGP4MbRKKAlfcIDQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: oPTCvHQgDczuNEkSoqLkE8yeWwZmINcU
X-Proofpoint-ORIG-GUID: oPTCvHQgDczuNEkSoqLkE8yeWwZmINcU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxNSBTYWx0ZWRfXzjqOk54+dbXL
 u6z+fTrMQkQm2r9cgsEjmtmAdo2252b096QJbljnwKDfmPEDNRZ2ITWdrGLfqA1GiRCUY6itzSs
 iSOU8SHFXjZWHCwejpTa347Yum9qRPM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxNSBTYWx0ZWRfX7uRkKbrUaN7+
 c25X4jhd44W52GzZopfZ0f79pM8kJqBkP1mW+ftBqEMf5qvqQWKJVYMuWEgLWC2j3raOkAtHcAq
 lphtauORNkUDew2LCKTpbi1GJdQF5z3dGu9ngtgqrB8BKz5tHxdcnMiY2rBJfmyKWwazuSxChAP
 2UDSca9Xn1fFnMYX3B6fch3TrzZMP8WzHbMvVdjnQrxPJMWgwLSFosibNAcIZ70kDGYK2hCfHBC
 fDd+Hgo8xes51q89VisPD3JaGkHY6g8fRRmWwTvf5tFgGK9YlXOnPc4tWegxEaN/YXaaLW0X/bF
 G/QcLiOynkRYUxnFqWa1eGs036qtDpEkceIcFtR+XqSuydWzSEWz2VUUAHETYgcyaKFkTkZGMLk
 RSRYAWvSQ13a3HmUEjbLkZMzSlmPh1qhMXJDQc20uYuDJdhAsppGD781DxabYg2Qu39KXhQRIwR
 r6R8BTD2J+14XgyGQ9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030015
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_195945_193868_A7AFCCAF 
X-CRM114-Status: GOOD (  10.85  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 03-12-2026 08:36, Karthikeyan Periyasamy wrote:
> Currently, the 'dev' pointer is stored in the HAL object, but this
> is redundant because the HAL object is part of the 'ab' device handle,
> which already contains a reference to 'dev'. Remove the duplicate
> 'dev' pointer from the HAL object and update any 'hal->dev' accesses
> to use the reference in 'ab' instead. Also, pass the device handle
> 'ab' to ath12k_warn() rather than the HAL object.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>


