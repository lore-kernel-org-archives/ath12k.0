Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05A9606A31D
	for <ath12k@archiver.kernel.org>; Thu, 17 Dec 2026 02:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YgW6246d;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYvDm2Ko;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZjF4BBDv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uvqwALhbLJZvDqWyywFutZA/PamCK6D6T+82Uz8KAng=; b=YgW6246dwE7+Ew
	EfbBla/raMU1KNANG+iDL1/A7mHbvh4ChbLO/Mjxr/Oovmh+Qv+25SWGG+QjNW5R26hEPtfWv3sPe
	pWP8XS3enMazVVcEb8a63ME2TMALqirDEoiYRrtDcC+/2I07CT48USx8bxyZAyXnB2ElMPQAAaqLc
	1UggLjKJYsVy6KhI57S5FGWnGKBIwyo6v5NIFSk9EMTiHHT4S9rR2urnxVsPd5n1hElg7LWkGqgDj
	WeE3+r/obMi9i0XLflMReh0hSsuI7hmZt6JPX1711uxHrPEnQUh+ySDui3Nl9Y+Jm1kTgXoBvEDV1
	/RojXjHxI+3Ircya3yeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1OP-0000000FZn3-1Bk9;
	Thu, 17 Dec 2026 02:38:53 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe1OM-0000000FZmV-3ooZ
	for ath12k@lists.infradead.org;
	Thu, 17 Dec 2026 02:38:52 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNtxM33670683
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 02:38:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uvqwALhbLJZvDqWyywFutZA/PamCK6D6T+82Uz8KAng=; b=pYvDm2KoSaM8ixwx
	7ScFQOMf51X+YquMm1n31FnYUP42QCTKhH9aevpJtX68+f6Z0rBU0klXqAuUGA6M
	nGFXwFrrVVuIgw/MA75zgPi6O2qrvJKszfsZu5M5bz6uCeYj5HITbyMcV0CKdxJX
	XyfF4jI4sT5T09e8DsY/x9jMmEMB60w7mi5S71krWpC7Lnfid4Ilckxxo2syksmA
	CqueTX1b9QHbxw87+kdiGP2QW/iUtFy2JSQJ17ui4Opu6DTaSxCgyvDHq5RP67KI
	YzslzF6o0CTXAgzs9yaroFTJnd7IM2Beiq5fOy21AgKjQ6nHDW14AAmZl8NdEz0L
	jkOGcQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn1fdd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 02:38:49 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso221428a91.0
        for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 18:38:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797475129; x=1798079929; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvqwALhbLJZvDqWyywFutZA/PamCK6D6T+82Uz8KAng=;
        b=ZjF4BBDvhYJzalaG+VVRqvGNopYo5X78dAEzVvyOdr2vrzW8Nc7K0BBks67D3sMCI/
         IWlRvs+cDWJ/Ej0+JitGWeVtEsxizKEoaUcSCQHO7trO7yWUw5foxh9L8yNJQpSPAzpH
         ubupeObPD9lmFPeAEixWthbBCfQ3tT7Kp7NyttLGVzuf03h67+ikQQ5YEplP1brIZn5Q
         kfDMHUOzM+kkB3FAEwcvPIbNSD+adIsI10uPTycikrmQWi4g18y5YUZPcN5DmRHrqjd5
         +zJvkvlGVht+EPyOYrSuU+ooXQ51xUQlWw3vvrf5j8GZp3zjmBoKXuJcb7vTrIq3Cq7v
         hDhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475129; x=1798079929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uvqwALhbLJZvDqWyywFutZA/PamCK6D6T+82Uz8KAng=;
        b=vFcrLe46WCdYvRVNYuJTYWq3nGQ+snY3a8BRWUQ93f2xQPjLTuDrj+IGvuUF8JX3Vo
         /6VLXkHNEmwSzotfPLM4IlK25CoOlJOiW/gPlws67uRX9nBhudz8YuGx/54yNMpf8Cx2
         BuvCZ5lgvsbOeerS1WcJuUS7w5J6HjSkAiemKvS4Irw3/dsHoZsgk/gSctFNbFi38y9g
         L9t7Y66li2xzc3juiesfyS+dq4aJFX2yMzErjzmRe1mFGMnPvYOMt+yDMV+1Mr44GtfE
         KO3FmuLgW0586KW5Idsn6kbk/4k9d5IZlVNltt9gJtAPOX4ake/iiupmjDDaNbeyrW6j
         RtZg==
X-Forwarded-Encrypted: i=1; AL+hErEDiYTRTG6/X6plnyosvtD+8Loo4oWEpE6TuQ3ixPC5pChFktiFjSkUN9M8jzb6374RL2weoQ0=@lists.infradead.org
X-Gm-Message-State: AB4q+uHyBxu/wmONQhwBPnidSRqiRL6zLHYkaBhJTO7cPlRoO0BL4+BA
	4S3hL5UcWvS1fZVOFx6CLQQV+IvlA3UEovPVTc4SIgJwOdgJDzL2QOtHlj5PUIn1T4HgIOc19G7
	qEyXPxCqQzgbRfUfpSCiZKzY70IYgjdO9QpdfG2Mgm42k9qHHMOPPLKUO3pp2Gc6F
X-Gm-Gg: AZFdTZcCEzY3tGuh3KJOuDLIxc/bVP4XvbLo3enygkhF4uIKvbXpu6foTQH55+knyzN
	UbBh984XXumrNY1ed/jwoMKZ96nDnPcnkz3WWGXfRlFrDLx1YTKicsIf7TCLjl3HwrVKS4uWrSK
	mZNAZv0YELu3AbfE17sGy2+tOtX6OkWYbSaE72/zAxMU4+Srh5GzL+rm/MY4o8fGsMfDUdFng8q
	g5sVPtU3R0DkvqILChJhEyGHVFrlNqSKrNYzcU36Q5mbzvHKjQqpghpUe9cdxTvxW1rLt1dTdeB
	B1U4/UYBUoH/8hz0h3AzdcPoVMgX5OIsKN9ma5ZLToMcgpm5cx8TZWd/yMioW1m0cQQVgFOd+XC
	CSzgM7NWRQa9qzlghK9IZn3ZkD/Gnqu2ArhsVPdMzVPfw/LPH5rAxQBF35FDxNQYnJw1tZIsDA4
	pByv6Ks2GfeNbUri40z1mvz547C+fH
X-Received: by 2002:a17:90b:1f8f:b0:3b9:6bf0:871d with SMTP id 98e67ed59e1d1-3b96f59da5bmr261426a91.8.1797475128647;
        Wed, 16 Dec 2026 18:38:48 -0800 (PST)
X-Received: by 2002:a17:90b:1f8f:b0:3b9:6bf0:871d with SMTP id 98e67ed59e1d1-3b96f59da5bmr261377a91.8.1797475127763;
        Wed, 16 Dec 2026 18:38:47 -0800 (PST)
Received: from [10.152.204.133] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm6439470a91.1.2026.12.16.18.38.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 18:38:47 -0800 (PST)
Message-ID: <3364b19e-bccb-48ab-be01-81bd1c9f620a@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 08:08:44 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: karthikeyan.periyasamy@oss.qualcomm.com, linux-wireless@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid direct reference with
 ath12k_ar_to_hw()
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>, ath12k@lists.infradead.org
References: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
 <5ce2b7a5-6d71-4fed-999f-0d9551c1da28@oss.qualcomm.com>
Content-Language: en-US
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
In-Reply-To: <5ce2b7a5-6d71-4fed-999f-0d9551c1da28@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: bDeHC_ZVG3YQeoJPlyOl8L_wsV2dVRDj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMCBTYWx0ZWRfX5KkokPMDKR8x
 Ll3IkXAPiQJcoy3HmlvpNyPnZRneQACsWckFJNFJrp50cTfUd8uW7646AH2cONxWYUwKsPfNyax
 oep0qWfchlM0FlQygOAU4ITGmRE6lSyraHa4h4mSjYXa2ixiOjqa9i3UDlRyXlk0wL6wglS6Hj4
 FW/iHMtSUGEK60xDBaft3u5QgJijUGkvD96xkVrmZuZ6+IlVEGULXpA34qEfQKNA2I97+EdhZzU
 LwPTPRlUuJkHDq6NQ6eF6BZ5y1fmCSltcmI3lbzre3BsANUhPiUO3NczeVkDo3hlyBNNFf7QgZZ
 U329IdibsjrPJz/6CbYgGPtKgocrbknKvfFS8wII67oZH0c8f7TLxOlOKznNmgSAA5XaW5+81PQ
 /6TAJHaPlkpQBd/fHAhRMWDRvg5ad7Q1bblGaVNT4WhzXHYnqYleBw6VH9+4KL2x0MKzyI8oxqU
 oT3JxCZrdftDMuiviuA==
X-Proofpoint-GUID: bDeHC_ZVG3YQeoJPlyOl8L_wsV2dVRDj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMCBTYWx0ZWRfX/8eDNTiu06rH
 j5K/302b7zYr/i06DgcdCB4db+FAQhg1ntz6KS2ZkEQxTDjslo+MuYLqBhTBj820pBrxPBcxzNF
 1Aj0COMOoStbd8TvZhRntLUNUZA3fQI=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b234b39 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=atYUrcAVGwnhDjCoApcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170010
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_183850_956977_C189A4CE 
X-CRM114-Status: GOOD (  14.74  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1




On 12/17/2026 2:08 AM, Jeff Johnson wrote:
> On 12/11/2026 7:19 PM, Karthikeyan Periyasamy wrote:
>> Currently, the ieee80211_hw object (hw) is accessed with multiple direct
>> references from the ath12k radio object (ar). Use the existing
>> ath12k_ar_to_hw() helper to avoid these multiple direct references.
>>
>> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
>>
>> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
>> ---
>>   drivers/net/wireless/ath/ath12k/debugfs.c  |  4 ++--
>>   drivers/net/wireless/ath/ath12k/dp.c       |  2 +-
>>   drivers/net/wireless/ath/ath12k/mac.c      |  9 +++++----
> 
> my review agent notes in __ath12k_mac_scan_finish() there is an unmodified
> chain with an open coded version of ath12k_ar_to_hw():
> 		wiphy_work_queue(ar->ah->hw->wiphy, &ar->scan.vdev_clean_wk);
> 
> that function has a local hw so could just be (hw->wiphy, ...)
> 
> perhaps fix that in a separate patch since I already pulled this one into my
> pending branch :)

This cleanup done in the below patch
"[PATCH ath-next] wifi: ath12k: Avoid unnecessary reference of hw object 
from ath12k radio object"

> 
>>   drivers/net/wireless/ath/ath12k/testmode.c |  6 +++---
>>   drivers/net/wireless/ath/ath12k/thermal.c  | 11 +++++++----
>>   drivers/net/wireless/ath/ath12k/wow.c      |  3 ++-
>>   6 files changed, 20 insertions(+), 15 deletions(-)

-- 
Karthikeyan Periyasamy
--
கார்த்திகேயன் பெரியசாமி


