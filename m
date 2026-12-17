Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013DE606A31D
	for <ath12k@archiver.kernel.org>; Thu, 17 Dec 2026 09:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=co1Bh4KX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M30TKNMG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LZ9BJHcq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ch+cuaCeteEL2VciOM5BpMqyyEcj3K7oVPH2OJiHtSM=; b=co1Bh4KXi46v23
	PubHnn7NGHtNpa7Wi2cWZ12JA/0a/+mODzj1dDSPxZXoIgacDQ+gQ0mCj0cgSu8UNiyKD+SwmviX4
	Cpwso65Id+l/fhSPelxV2cvKK7+36w/l00x3/WBduWb9SYDdEcEFBVOOPiscxbLs9+s5IsCN6W89d
	XCCc+A3j2DHhFPJ8ctmrRpiOjTk0RYoVm3dwTMoyL1kyKxhjPm8sIxkbSlfcO14xQ0fjDa3mI4HCl
	2Mfp2ZH0kIsLrhpwqimkIZJ6cNoPdYV0mEWRuswamUHT84jaVkdyUzs8Tnr+x1M6ULv3k32b9T2oB
	eDxbEsD8r75tz9emgM6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Lk-0000000G97h-1F3E;
	Thu, 17 Dec 2026 09:00:32 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Ld-0000000G96l-21Kh
	for ath12k@lists.infradead.org;
	Thu, 17 Dec 2026 09:00:29 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bvED2395347
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 09:00:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ch+cuaCeteEL2VciOM5BpMqyyEcj3K7oVPH2OJiHtSM=; b=M30TKNMG7ki7sHq1
	W4r4VZC3Yd+ayL1Ji9CyJKu4+KM8I5a4OyFle4U0KmVsqjPMS1oH4+AZ1RjKNK+f
	tLU6U1zqiPQpDkAWK4AbHUT//nT34mWZTr/PbkET9YKY00a4NEnVvjPgrVsAS2MA
	aw2oZY3pTZM5vZcRsEQ2iVvgzSVSGnHTl08HtXl3k9gnGp89OLMYJfVQ31cp+mkv
	xM/jvnCgV3vKsEl3e3U5gwg08nKK36l1FOvguvcczsKW+BMo3cxGgGf24EQwjOl0
	BJj0bci5hIIsKTV+Jcd+nyE9YvnauGoHopO1PuhXyXuHZnu6bt7uq8ewu9FN9vb8
	dujUmA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkf5g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 09:00:24 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04053e460so5576145ad.2
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 01:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498024; x=1798102824; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ch+cuaCeteEL2VciOM5BpMqyyEcj3K7oVPH2OJiHtSM=;
        b=LZ9BJHcq40DKyw//ybK4R+k9fDd+4tgauUUnvLIg/6bZ7LqpUOLL3AYYCnmTQnLv2n
         +JM1S50e9xSuQ39R7k3xwY0d1HI/5ABQhGDxf67yhvsP2xhp5QB8MMd076gxFyB34U5c
         kGqMHuRGdNGSCUSf+giTIWvS6iXZ6UNgCLN0msxaguyTDX6l7q9qSb/v0nPWodlnQ+oF
         84yZwnY5VieCOjOJ6i98aV9YmYb7Z0SOt0R+TiuNrDV/99plyFkvwh6dSAX8OrX7W9OZ
         l2c/JzV4OmjCilWyB54m3l2EFc5zy3GA7KH7PdOfLyxLeYJwvbn6gFFJyuJqLGgeNtoQ
         gGMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498024; x=1798102824;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ch+cuaCeteEL2VciOM5BpMqyyEcj3K7oVPH2OJiHtSM=;
        b=YfptHac4S9NnqiaTj/uMz1ORbP+EwOZanz6knOqXWCUshbkqdtxEAGFeGRP9fhTN0n
         UBpGdvXNHqQt8FXeqFL2yxLJ/24wb5XhJUVuMez6IhC+LFwamBsj3LJ4dYji96ajIkcM
         xzJo52W4feEUwGp1tCLJWk/EQKKp+2Vp3UqOUBCmBaApbrjO55GmC16jNug44UuMuBm5
         u9Iog7HF/lMNmxnF3P8WzihFEgS7FIkp1i5xXD+zUA4q1+G/lhvU81gm+SPsgcS8KMA/
         rMpNVVvwH+G8VvILuyddHKxH6fNI5MMKKjAEE3O4EpeO6TLxB6H0R6BIR4YOCkyr4kyz
         7O4g==
X-Forwarded-Encrypted: i=1; AL+hErF41FqDjpp8Ei+D/twfovVMnEFCYvsjEw1roIEfYiEIaE3THksOF5fhT5WEPmYN6j9o2GqZk2M=@lists.infradead.org
X-Gm-Message-State: AB4q+uHqh2zS77oFs9EZvRLaKwUqAn0t45xgywtrR6IVvJdA84Sk4b3G
	2ZuItNR91+QlKi49+7s8k1V5iBGyf7M6klPeMQhf5/b7wU5koDyMHq6QGRtDWao2Km6z+ozHhVM
	tKcKNWj7ksTRpgM9ujWHKdOd6BJ6WDEDhP0wWfY4FVH51Skqr2zEoE+MNyQkBhbp9bUQZrcn+GD
	E=
X-Gm-Gg: AZFdTZfUYzHHJOfKlxa2zGsj/+xy7p8Pt4EopNan+j+rM6RsZ5H8KN1pCKJ6iKckKJM
	ADVt0ejuE5c3/liu5yFc6PgxHvlqFUh1tYY+UdTnBv2Tk+Dz1//hFw/4xrdnTlvLYSK7VR80aNY
	PFIxIkIKvMawbWO7L1rxa6ue3O00LoKv+JV/CR7AC5E8uB4mW4JFSX6XrxPDy45r0sI0S61jP79
	h9hAPKEBWvWVq/mSm2iyfsyBDZapydLoRJJG7ZOy05oQZmvQm4X3h1+848r84rDTshB9WBIAVT6
	abDvEEt1bvMbk0lo8v5UwhngqH5QUzEysDkkZPIgr63AUiQaVJutmSp4+Yv7y7P8+f3Y05xDIFP
	k6Xo37ZeP1N7OjjhvwyBQUF0ZkPx2ISJ/V0K4lCCvANI66uZjstc2at0GOOycOcJpaBFIIwyybC
	E/8DMzUZOt5AkI+e+CJ21q+4n/73z5TRDxyC4R/KgmFNGbsQZpcqXf6fbGug==
X-Received: by 2002:a17:903:1acb:b0:2f5:34d5:54f3 with SMTP id d9443c01a7336-2f548b6c24bmr12614565ad.16.1797498024214;
        Thu, 17 Dec 2026 01:00:24 -0800 (PST)
X-Received: by 2002:a17:903:1acb:b0:2f5:34d5:54f3 with SMTP id d9443c01a7336-2f548b6c24bmr12614215ad.16.1797498023716;
        Thu, 17 Dec 2026 01:00:23 -0800 (PST)
Received: from [10.133.33.117] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm70906315ad.57.2026.12.17.01.00.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:00:23 -0800 (PST)
Message-ID: <764b5578-e757-498d-8def-fe3106775573@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:00:19 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v2] wifi: ath12k: Clear spawn state on power-up
 failure
To: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>,
        Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
References: <20261216-clear-spawn-state-v2-1-e09f6362a2f5@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216-clear-spawn-state-v2-1-e09f6362a2f5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 63n2zaf_6hBhGGRDoNhE6aaAbTH1z_m5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX9OkerUzVLXFr
 D9y17iDk+uJNwz0lj1IjP4qimaRrkxMRnOxNP2FF17wDpugz8Z+yFz+8CmRTpKpcnRyS6IUDggm
 /u104rSaxM2GzgHXJUoKFEKSCKZKk30=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23a4a9 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=cIcFNA1MTM_sE71HYkcA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfXyaBW+ydKPXNR
 MseebXwZkNbMGCacrjzMLIwKY9rgbswy8COEdQTI8dS6Vm7lilTNR+22e9ewcNp1wA6offMbArF
 C5SAJvX0KSP/sWkRRSzULImYXgTeV31DeWkIc8ODtjtdY2P8VRA2yIqRYyFqRGtpt8QMEmU08/g
 Wl95vugi3iXExatgxa/jjdgmxyJkUKG47XXkowsvf8dJEqPrLtcmEz8zaXPNMMi6nKgMywS8ggl
 gaj3gZTxrqk1YU36QuVigNEiTtQcXv23Mg7aDCR4s/XTrBRFkwZsGSNCL3BrWeaSahXD57g7SNI
 xMqO/P3GWyQWwvOKygI9ap1i1eT62d5cqaW9AG0v2SgLoua4m6+7sfd1O5jWT/or3CPEyIrkEHI
 QC+9XiiL47Zdj76aVHtA71NpbABuKWqD2qnL/Xgrap2qK/dicgV2haI37NVLSXDZOvKcBoooYHG
 cQtlFaAnghl10tygFQw==
X-Proofpoint-ORIG-GUID: 63n2zaf_6hBhGGRDoNhE6aaAbTH1z_m5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_010025_526402_8B16AF62 
X-CRM114-Status: UNSURE (   8.82  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 6:06 PM, Aaradhana Sahu wrote:
> The AHB power up sets spawn_state before waiting for the UserPD spawn and
> ready completions. If either wait times out, the firmware is released but
> spawn_state remains asserted.
> 
> This may prevent a new low to high transition when spawning the UserPD
> again.
> 
> Clear spawn_state on both timeout paths before releasing the
> firmware.
> 
> Tested-on: IPQ5332 hw1.0 AHB WLAN.WBE.1.6-01342-QCAHKSWPL_SILICONZ-1
> Tested-on: QCN6432 hw1.0 AHB WLAN.WBE.1.6-01342-QCAHKSWPL_SILICONZ-1
> 
> Fixes: c01d5cc9b9fe ("wifi: ath12k: Power up userPD")
> Signed-off-by: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

