Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765B0606A31D
	for <ath12k@archiver.kernel.org>; Tue, 15 Dec 2026 07:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jXQ3LuVM;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pTOkWwcC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ck2AXgSc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZasjPHNXuTAxk8SIlt2cV0rgyq4xGA2aneeuHVT7Sqk=; b=jXQ3LuVMMXdPfy
	42PtKgMbydmoaLf55zKWIYprnhMq7wmmYlRo7i28Ep4LyM6CJlb8aZPDRkx1zFu1Qwf4q6IXLUna2
	Jz5LEXtw2vAz6lVuH6NYpUbKvknzgNDr9u7Z24JxeTm+mPEGGhyM9ZINhLCSRSnDLipRx0v4cqfnl
	rm1G8pjLBc8pGBUkLAVK7tOvx2mMNgzsYdhmMxSUpnLmmpJ3gkp+29WAEUSzAtmv9mYNw8tzq5AxZ
	A7s9S6GM1KzmgpphmE6W8NdlkmYV19oIBn6sbCE51vwniaSaboc6xmey25OX9v6yrfA9rkoyo8xEd
	3iWIwfHf28fGsg67wb6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMm2-00000009mI3-0fio;
	Tue, 15 Dec 2026 07:16:34 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMm0-00000009mHg-1ujK
	for ath12k@lists.infradead.org;
	Tue, 15 Dec 2026 07:16:33 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GDBb2932270
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 07:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZasjPHNXuTAxk8SIlt2cV0rgyq4xGA2aneeuHVT7Sqk=; b=pTOkWwcCdJRMNIp/
	zjp7yySR5VwPwnc9ALqWIVikh4J4cQD6QdYm2ZYBnlsxYwOHNjueQbDorgfT8Y+g
	NNibnInKCZRX1r2QvBoZWq45k1JkV8lMe8ybRLrNkzltl93k8VumOA274Ds6JsmW
	rt1as+vA2lmzbNSbCkWDGnMKHHLkt+f5OKnW+O7WkodBiJFroiWiBOlNM9nKgfR0
	2C8JwBFjChA7riTCm1sOmOxXRT2tDkQmn3lGS+TaOKV17YUQZEqCqHqT6ie7keOV
	w6cgdakQq7K9hAX0pA1ogMjWvD/4wAkd2gqo6HT94FC+cK/+itkRCSylELN2+LKJ
	egYP8A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd50sr5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 07:16:31 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso594150b3a.3
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 23:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318990; x=1797923790; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZasjPHNXuTAxk8SIlt2cV0rgyq4xGA2aneeuHVT7Sqk=;
        b=Ck2AXgSc0wKEhPkOW6+zoc6nTA8km9z5bK9phVlAlVF3WTV612sVd159unrlFZ62CJ
         VjtXNjKfCX5zBz8fWFLU1R+CKBbcxQHjZPlX/zd3jJQzf3/51Oy2/p44h3a8t0YTT3Ea
         QI67Vmebwy2vkF64SsxzilW03Uks6zGp5E3RdzITQCW5i9C9irTcbUU+Doqecxq78ILK
         a80dXFnchFoHP8J+nkTQJxaPIgday+9kUaGDTdrByVkRC6c4sjn/bjYf8K4ktEEdwU/q
         0zqI6wcZiiXUgM8WIa7mGHId29zgqqZLD7BgAc2uo8tq0cH5pL9/x0lTuRKSPBI/i7k1
         BeGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318990; x=1797923790;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZasjPHNXuTAxk8SIlt2cV0rgyq4xGA2aneeuHVT7Sqk=;
        b=Oftu45APrYAvMJw7JwQLijzA7jMsZKGdiDp7I43DdX2hTaZPFFCOkTmiUQW8pAglhO
         /CqbVXxfwY2p7cqMESiiLgmkMb2DnPx/FA7L5OVBvUAuMRqNeYpcrupzlUo11+B5uCS9
         Z3Wljh785Q/urif29VCsr7ViiXjXDMWqPW5DrYWJiz7HJNAgnG4vbhBzKVGd2wb9u+Oa
         xW8KdGBXNjGvQMd6bwD7n29/aCv01Aw41sv6mS6cTxDubkM5VfNm/FAJI+7OeDpdIrKH
         8/6sL5wxYQtO7htERnoNSBtUbFbktQLkAqCoiBAl+hYE5oheBKP201jUB8AC6/y/XY2D
         A9Rw==
X-Forwarded-Encrypted: i=1; AL+hErFcM33Xw8WOf8IUIhezz8QstY9Y+oHl0iRKjApLBtYBzH/AwZzkwVuLJpLN1F/lquOajQa+0vM=@lists.infradead.org
X-Gm-Message-State: AB4q+uEjSCyEoR97yDCK4FxrXoLJfSE2JAET7Dc6OCgso3JeLXB+6+TJ
	hURP0eTAvVieyTBVWXDJtwId/eBc6tg163WEnaKFOiEv6t3f2qcjShG7DE2p7ud7dHGaLGD3hWK
	euGQrUYmXZ8hT4tN1UHXN5auI5MUhahimKX1byUyfOjEsp2QSMFTdg1Ngauu9xnk6
X-Gm-Gg: AZFdTZdXyzZgWx8va18loIgzxkRGHPPI1M592/9cNaSQpW+Npa+5cCnq7S6wFBzY/MC
	BqJCr+rV2DuAnxX74MfZ2Nx4rcDtgjae8swmcz2HWHImUAZdkebG4qeryxX3sC0AgPe1X3zSl5S
	zQSFB2NXDnSGBpdj0FGb3m7dfmdc6b3YFk/2oIhRsXMDB0hIiWLRfQm/Ik7jReoEW0UJZFmSh8P
	mopmA6EdmWR+DSKxyY1V+vqTVsjT5kS1x3FnCTOsarOQbluGpyz1mD6d3jmHXlUkZyVzv6htZtM
	NO4rXdQ689bMJMIXNdtyRDWaVRAtGjFMYYZmOmAAQ0vPvLMW3WAcV4AGOzi1ibtlwuFx/bHppq7
	1Nm4dqsshEXudpxxJ0B69MBwfyulBYx3kfTdIdPOGUYeiDzBia19Eb+1ArXnoFw/9oiY+uFdegS
	H475j7YnjwC0lRuyXmb2XVXK51OqKAa5Om
X-Received: by 2002:a05:6a00:4ac4:b0:878:34d7:6a30 with SMTP id d2e1a72fcca58-8e9eb095346mr7895497b3a.36.1797318990174;
        Mon, 14 Dec 2026 23:16:30 -0800 (PST)
X-Received: by 2002:a05:6a00:4ac4:b0:878:34d7:6a30 with SMTP id d2e1a72fcca58-8e9eb095346mr7895476b3a.36.1797318989664;
        Mon, 14 Dec 2026 23:16:29 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm1023766b3a.10.2026.12.14.23.16.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:16:29 -0800 (PST)
Message-ID: <93d1f328-6dba-43cc-b420-360f1feb67a2@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:46:26 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid direct reference with
 ath12k_ar_to_hw()
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b20e94f cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=OZc-PO7mriSotr2SygwA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX/2G4AFugTlrW
 51E8zRdVO2cdX5wg+EAbVMTTU1hlWWBN1llQxhF/O+FW4pe80C/GygFEBhyEaD4XSgWiskPTmfl
 n7Vgy5g0XeQmPnVeHIb4WCRqAPB/KYSVm64RpFLG+EhUyCECtjW1fOJKpJkQHKTluCLd8Js1Kgu
 akFb3UdTqAeTg/odO3jgOuqRQRJD9BtAVWSlcbFkCVd2M/RwXxr0SDgTQmQQjBUPuYGcymV2Vf7
 j76VHciWXhD51k6CRfPyxvJmUduVP4lpTfmUsmF4mx6sKbWEkfSS9qH5NOxQktmZbwBLwFk+ApJ
 vZ5QbjK8AXPo9BdhPDT57FdvCKYCWh1m/KRCSdSPEAYB5tb/Ng/5gGznbylCPm1irVhT6sIW8Uj
 gR30esYhKSBvQhsQjZZNMOLYxRCjjZ0elW2HQwKYN5ltKgf6DM7LhcEo04dIA/S1gBimRqjf9io
 lfKkA7xlXuaFsi8jBmw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX5ko/OzLEBN0n
 c4j+eRJjukrJDRcNisglcxt420KOL7s0JEHoeErRY0TYTENJ+sd6PM9CDwEzTtYZ/MImCwsIHGT
 aeoOsSjzb1b//hz5C5gPEtvsW57pWjs=
X-Proofpoint-ORIG-GUID: glkjhmRtfLZM9g8R9B7m1hVRdRFpFFdZ
X-Proofpoint-GUID: glkjhmRtfLZM9g8R9B7m1hVRdRFpFFdZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_231632_618046_68D76668 
X-CRM114-Status: UNSURE (   6.26  )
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



On 12-12-2026 08:49, Karthikeyan Periyasamy wrote:
> Currently, the ieee80211_hw object (hw) is accessed with multiple direct
> references from the ath12k radio object (ar). Use the existing
> ath12k_ar_to_hw() helper to avoid these multiple direct references.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>


