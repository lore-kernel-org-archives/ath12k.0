Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F39606A31F
	for <ath12k@archiver.kernel.org>; Tue, 15 Dec 2026 08:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=06mZ353F;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A4ZYwBpW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H3kTCmSL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p7i8tRh34G8LX/HS0DDUSRtCf6rc+lSdO12bqoIam/A=; b=06mZ353FPPH3oJ
	+zFGyU07grLJiJnfPfxbHwxD8x0c1xs7SpP+ncPnpJ+i0LCnO7ZkmUVb/UIx79epwTpelrLg1tS+J
	p3mrQFwTOeVP26DRfLCGrUrJsVvsNyPhbe3Q+RJ4PO9CFLipwfsBAI6kkj2SyeAPZOws8L130dKFE
	NWjNgkUrOfAvEAquVPriH0E0+SLOPV/ub7h9+3EMcYAyUDb8N8gBDfqxjGBlwxrrL1WOGhQJBodFo
	tdZ2HzEexooERBIVpexwVI1AnksEwyJjOU49jTCABL38ugxrZtAaQ3XnbEp7AT3d1X/ZCRiQQsWtX
	xBRI1KtEoEfuDIyariBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO59-00000009vTw-0tNe;
	Tue, 15 Dec 2026 08:40:23 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdO55-00000009vTJ-2rHQ
	for ath12k@lists.infradead.org;
	Tue, 15 Dec 2026 08:40:21 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GKBa4125905
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 08:40:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p7i8tRh34G8LX/HS0DDUSRtCf6rc+lSdO12bqoIam/A=; b=A4ZYwBpW/GMdfI3U
	Q+inpWxB1w+qOAvmqYtMdDtRBsmU9im8vNg52L0Lo8hmIX3T4WfWdAqdhicoi79b
	LuWqR2xrG4bObIqNKXNQx8gG3m9CLExsgrX5yMhrJxBkCmBIoCYpk9iyHhfWZsDE
	8sGQoTZK9/qlHcooPSX++yHlSIz/BCcTH/jW9kwVvm1XsGpWTzDpzWobjClO5XI6
	pG43TuIOUohOl4e9I23vMSEHrvx9ijuyfgO4Hg+2B9FEbfEJ8Ai8h5RqmTRnAb5K
	Q0z3Ia8dDZj1eyxvyCheX2B6eRPlzz5YQJ4yH8OiMzi5ip72AVZTwUcwC38HRm+b
	JTbbjQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1phh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 08:40:19 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so773226a91.0
        for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 00:40:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324015; x=1797928815; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p7i8tRh34G8LX/HS0DDUSRtCf6rc+lSdO12bqoIam/A=;
        b=H3kTCmSL2d/cJTW+m+4FZc15FR3xpkSfMlz9z4bjA/ojRORUakUGIc0YJdMW1j2xWy
         P7wQQJll9NBY6nlFouZTpoV13Z3G8EdbzC1P3eXCErlgMt+Jdw1yiLms9EYbSEzCLjme
         TiHAYX3GE8C1lmzjh8UVCgP/s9X5/r17CBcykOwiyELx5xm16sxEDCi+ASW+eGXCLyZD
         PEBN10PyexfmpJfh1kHoNrhQzbJ1l64dut+Nb1yv4KgcuRGxLAhFKajbOdX+0LxqkAEY
         8zIgRsRu57MwFiki7kOFUI+sAz3uNXB52pnJbeTf9qcBoTYhC4VpxafwqwDPu7d6m1XJ
         FotQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324015; x=1797928815;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7i8tRh34G8LX/HS0DDUSRtCf6rc+lSdO12bqoIam/A=;
        b=SSEjPtNU62H2CvWqCPRJ7n7XmpKs7j62Gw9ZZ+o2AVUvO6WzkzuHxOIhSaVcfKIPCL
         sxuzYzNNgEs53STb0Nx5AJF7I1Qh1sm/HyFp7b8QBQXIOlTQh/SsNh4LOhoMJ78WYJJ2
         0761bmv4drAJQDTZBoVjii/xt2ldZzvPWD2s9iF2C4C9HjvRc0oZJMYX6oFKIoFLGEh6
         hfmRUa8/iLC7VlZNg6bXrgkrevbJZwplgJ2N0neii43MnpxMdTFNJU/ea3rvCiW/qtxS
         1BEULhWHCh0gnSgXEf0/JbXsSxE/5RMJ4vXZ/Liu6ipJ3TTmzuXYQJ6Hn79rfxI42h5J
         U7qQ==
X-Forwarded-Encrypted: i=1; AL+hErFVQXqFCj8C31B5lqt3qC+G2sMnLChhGOCkzqtBVNreurlv4ZGeGZFVYa0VmujtSi7PsacmneU=@lists.infradead.org
X-Gm-Message-State: AB4q+uF0hVor8PqF0XY+O6f0cL/lrWDL9IftY4T9p3/4O0qAJKDf4EXK
	wk/lq6/A8W7XCAtJcrL3dHLUmfzhMT/XLtTlMBd2FoFf+03ecYeYL5FfQK5ormFJPTdoi3oGaLa
	ALjwoi0J7NCjrA5AaiN/ZKKJUmGY7v2kKmD2WO5pjGfPYW4QbT5GBHu7gKhQWCue7
X-Gm-Gg: AZFdTZcL10qAKmB4OiT9FMsgbCE6YKFv/hJ6L7fiGZnfQ64PIctCGD8GjODg8rxQG6g
	k5SFD+OKONptgsmFOU0eGMc2Cpu4Jmqfiqq+u+rV3HMoFJFFVl+3ODZPQ5owiyRaFodYOHR+2Zb
	oSfYrsz4LmbnivHxkm/M1xRJApPzvImRc+3rJQSGL5c3zDZkzSv3AG8jDMv7z4WCn5kaZWCdX5W
	cpLp6VK5MfF+LL3ONkefq5H+PoxF+JdefkbL/J77H8vdkJyZbbLGU7kM+MRG4JNeCxZ4BmTuppH
	w+9AkhnaYwtd2d5hERX4uLDuKXsS/ryADbGPProSW2qxpu+akO4ECRfZZrT9ynV8KyNPiQU0M0K
	XXc+FG7tNpoLKcY7MdUAES9W+VHRRVs2gH8jAfPJo9kuzKdt6Gqn0Ect+EDh1ohcn/BFfgWQ/fw
	sliUxBLQyRxFZzvalnJmun8AvkfCV3Kbf0
X-Received: by 2002:a17:90b:2cc3:b0:3b7:e55d:a1a5 with SMTP id 98e67ed59e1d1-3b8e9ff452emr7761471a91.29.1797324015256;
        Tue, 15 Dec 2026 00:40:15 -0800 (PST)
X-Received: by 2002:a17:90b:2cc3:b0:3b7:e55d:a1a5 with SMTP id 98e67ed59e1d1-3b8e9ff452emr7761456a91.29.1797324014805;
        Tue, 15 Dec 2026 00:40:14 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm2635172a91.2.2026.12.15.00.40.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:40:14 -0800 (PST)
Message-ID: <2cca6be5-9584-47e5-a938-22dcc2443424@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:10:11 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid unnecessary reference of hw
 object from ath12k radio object
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261212023521.570304-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261212023521.570304-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20fcf3 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=6tD5pRgg3ilNykwOf-UA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: ffsWHlvjEfzKqxJ_6qA-L0xaVkmXkrm9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX22W5PkiLenbI
 jIxZ/v0OHdboKxSaeROSjL/5NnWGJYIm+zE9fIPUz8g8MrLZb+YMylVK8njuQAB3rNCfYjM5eVX
 aSprhyCjO1YCIuO640H6qGT09XiQt7U/6B10sHhmJZ69ZAXYdTcSxQaebEfZhpspkBACjXz8WhV
 dG2KnuWpNSBbtvr0+9yArEmEMxeJ6SjK+ra6dZTSqgUM2n3Y+Xn6qR7xXnwtKpYjL7URb+bmBw4
 K9PsZHMQb9YKv7/0PkTGPCytvqMRWAqoqLBKnAIAmy14OM/5rQimWkVuZAQ15LNmTChwfLWYTu3
 STwBwjRUgd00G/E8BC5cYf0l4DXQkZ90lD3v4Oyc+sgognWeMRaAG7t/aJsghahThdc7oJ7aOGt
 QfI0OgNYXX+P5s42CUu6VOn7yzmfG+HItZTM0yVa1uLVpiUOslkz3OyZ2khlUzlBYlwkRBhCbn1
 l4b1qHgEiOav+7QxIcw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX3OilGIHg8NRl
 omBAcB2yS7oNDOtnD2yZHAMztmmlQtbrLaGyb+nAItkMWZuBcRamSisbMytJMkxH7lPW5IvFh/4
 ztIv+xax/GJTRhyrrb3iqE4/xMJ/zwM=
X-Proofpoint-ORIG-GUID: ffsWHlvjEfzKqxJ_6qA-L0xaVkmXkrm9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_004019_726374_868AD6CD 
X-CRM114-Status: UNSURE (   7.94  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12-12-2026 08:05, Karthikeyan Periyasamy wrote:
> Currently, the ieee80211_hw object (hw) is accessed through the ath12k
> radio object (ar). Avoid this unnecessary access, as hw is already
> available in this function.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>


