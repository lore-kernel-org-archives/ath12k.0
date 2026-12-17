Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488C2606A31D
	for <ath12k@archiver.kernel.org>; Thu, 17 Dec 2026 05:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i9CBW/Sd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2VnXn+N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LsnO3N5d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hbnvsoRe1m8H0bFLjDDUHjvabEmPQ0wmM/RU3xVHoz4=; b=i9CBW/Sdo71TWO
	efShtxWkLRJ6a2Rx02QGu31/GD9ZEg0EXSliWNSumxa4xa7wr/SPZpYCqU9x7GWcL5Xipv4Dt2t7z
	o4E/UASyf9/vZZh/g4p1Bm4YSiCQahI1+QmkKGnN48W126dSCksRENf0aguJy/A92ESuG0Gpr5bJm
	AkajOqQJ4wkIc7f1BgI0T5upvV/BEsQ/P0tHgk+M5+C1ogt4kdhZfAQRVYYlnzwzbrkXjreniAlGq
	XoOkaMZmihdOexCjVF5V8+JoWwtv6skiKFu9+8YO+m8Z4wxtCicemB2UgDC4DuNFXbPuaERkzxMF5
	i57psTirTNAMUttw6RkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3xr-0000000FjUG-3xIm;
	Thu, 17 Dec 2026 05:23:39 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3xn-0000000FjSc-3q9Q
	for ath12k@lists.infradead.org;
	Thu, 17 Dec 2026 05:23:38 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bEWY1849617
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 05:23:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hbnvsoRe1m8H0bFLjDDUHjvabEmPQ0wmM/RU3xVHoz4=; b=B2VnXn+NsekPS3aG
	/gMCoXbScq9uaWv9GX6UAjONXoBnlMiRg7jfTql6p+J3UWGYzDOMkFepR8sLYDPh
	JSr2x843rhQmMAlfM6pO8iLj/BvZw6FP6rmZlVW+8tSi80WMg8rGBtjG2doW1E4y
	m9X0wH4ZtvMqrxBaMelPwNXBvA+25mR/7C6xVqzCUee7USSjB79eHxMvIQSynpD8
	PdTy1HzCKSV8sEKZL8cS5LLElZZj398KR1I3QD4/KnZlSBk3X6XIPpbXoehfEzl8
	rCA+KuQNBUM0EMvjr4gWvCCI5WXgoSnutWWSNf3awhQOAS1cE0OfPnYg6EnWGqCc
	xKaZmQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxjn7q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 05:23:35 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f400b34631so5028145ad.2
        for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 21:23:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797485015; x=1798089815; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hbnvsoRe1m8H0bFLjDDUHjvabEmPQ0wmM/RU3xVHoz4=;
        b=LsnO3N5dxHGj+kkebk3T4VRyO993Pobn/AY8SrqJQhfaHu3cZO61Ooruc8QodXR17U
         ZeDt7d8klRsOiwcWyI6P4yDQcC9ZHG8Xyt6kSt+wUK7WayIWRLJVWhb9maNgryOqAA+/
         MhcmsUVp5hq4ofkv3MN+R51EWZcRp8ANLs5MWs5rSsstJ69In/tE5nF1mOa80CqwnI3i
         D1aGfaN0Js5x+yPaqCUTzSWBZlzVwu6PxzwQUobh8InLt+9mBbcJ5ci0VDL10GzcR+Xm
         /okHBKU6Kgn4uHa+KRAA4/bgFX5ChnJFlZuOY9ojixiBP755WnChIdZD23du0Gqds9Um
         6giA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485015; x=1798089815;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hbnvsoRe1m8H0bFLjDDUHjvabEmPQ0wmM/RU3xVHoz4=;
        b=P4aZHZ0kkxki20QAOw6c97uF+Uy1V7Fd0KciaQgKdT0V6scwvgT34AGQJLaQa/RK6R
         9fB5coi9+DinCntCFymVKTCMEg81tltMAqOBSnP7fNutB94Ad4RXqBZo/B9KIXJo9NY2
         UeHDGFw63n60xEEW8o0Hhj9FxBHrQtuTmgI89/XE1psnnyXbz37xPiMynFcn7Dz14RO6
         k7U3vIwdEOeNPf+BDh85FIwa4acd56KLntHM97C/SNh5mEyY9/vCRLY1g3rxWSMTFDvi
         pm1CT76W4XbKtyHI9c183pL5hoPRtfzusp1fl8RXloQnZXQxELtbZyYflfITLSwdQJyD
         yIbQ==
X-Forwarded-Encrypted: i=1; AL+hErGnmsrLazUeY6WEErPWuOV2+NKpwCsdh7IuOPlNZJpzwjX1qVI2zzrnMaGIiyvZDhCieMTl0f8=@lists.infradead.org
X-Gm-Message-State: AB4q+uFQnvT2vT43cxYebjoyXYlXAeEzdbIKP4cYjJ9FPQfK2L/67jkT
	uVMeuN4H7Zv4yr3eabChVmMUJF42IniS4qPgycaXdmm2q1mzIYnCdBHbhfM/DHB2NYgn+0Gc9EF
	IMtUxYnknEIBnHoHtIZFtNxxlDLoEMznuRU4D9VUEdZ44U2w+wA5VfKeCjIevd5UwhQ6A8WCz
X-Gm-Gg: AZFdTZdt5goalosFCBDLT0MX0X8PV0oT590brAaEfaFx6oKH/EvcGZHK4PYe5WoYBaK
	d5TYAH03OCxFQAAeLoK9uNp9oUckGQx6QQnbE/1rGBFdx/TGoSHYrWnr8CuSrufM9ZsPO3k734p
	keOVMzlf+AJlnprG4IRGErb6KcJMKhbh6YAMj77fqmFpsL2UHevBJwxtCqe+bKIEuMab1nn3EG1
	LpghTa2Ywg01EL5sUKSY+mjsTqlNs5TCSXReF1+kWZch9T6KdkTSsLolLkA/4RdjKIAIzYq9H8X
	dS41EItQWcklx3oka57XWA5p/ky8ncjoFxB8Lefa7XnLDswOLcTpGjnDWVSrRgns42SCkvt3lLn
	9dqE1wkOB3CWr2+7heDII9tCVTiZuxDOnMgLT2IvJh/rg0I8ye4jYP8D7jVkknl/kHCRUpA+QZv
	Ec4fhmZwlaIGkTwbPFRyprs7LxpFPv3Cip
X-Received: by 2002:a17:902:fc4e:b0:2e9:4175:3079 with SMTP id d9443c01a7336-2f548b6e921mr7608515ad.21.1797485014921;
        Wed, 16 Dec 2026 21:23:34 -0800 (PST)
X-Received: by 2002:a17:902:fc4e:b0:2e9:4175:3079 with SMTP id d9443c01a7336-2f548b6e921mr7608315ad.21.1797485014426;
        Wed, 16 Dec 2026 21:23:34 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm62858655ad.26.2026.12.16.21.23.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 21:23:34 -0800 (PST)
Message-ID: <e1357fb6-8f00-42c2-b182-a9036b190b99@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:53:31 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next 0/2] wifi: ath12k: fix DP setup and recovery
 error paths
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: b_ikPN_I0E3kLoJtOB2K-x8n0QAjfPwL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMSBTYWx0ZWRfXzh0jKgVpvKIb
 +7+iDfXh7opX0/FcuVeJ7wNU5SoQCto5wXFYETeAbQDZJJN+YsVmtJMKHx85JVDE4+lMJM5cmAM
 WSno4u2OgJaBSzS/vA5ZrKudO07NkOM=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b2371d7 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=y35XAQdJxAkfyxMN89kA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMSBTYWx0ZWRfX5SDCnrwb5d22
 zk8HG8Vwraek3a32+muft6bARH51iWnQe4AxQTg3XRi+M5BFUTXejv8C9DdDvZ+SNB4GFa33Uqp
 t0pRCNE1SnPShhoxyZcDFTGoQB457eF9ging41nltKhCaHbRMqhhmY6gZPgKdxHLqJp1UIjx5fT
 p72GRczJwJCforQwTaJAEYkki0HRTgdvz3OJt/0F8XPWx0A/eLyNpSz77b/A/8FX1F7SoNIFcqA
 Icb3PzIPkYDjdG9lLaxlqw7NFgfceZLSJKsnV63qrCDYI+vx12NyXgfi34l4t9v0mVaiFhP4aZX
 jaahmCkhjMGb7DpC3/ZTCpZ9fnMV9ymB8cF+2yCUURlFnXK0my4MwlFxEW5az9ybIOhJjln7km9
 PWFqVNqKdQQAVBjzXWwxy4coMfyBJnB0otIHj+fZCilw2ZRzBehiPzT7zr9wC5ByCTwrd9c3f1a
 uQrxeiSWsF09jwGc+vA==
X-Proofpoint-ORIG-GUID: b_ikPN_I0E3kLoJtOB2K-x8n0QAjfPwL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_212336_259007_C91A6E27 
X-CRM114-Status: GOOD (  11.13  )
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



On 17-12-2026 00:48, P Praneesh wrote:
> Fix two existing error paths in ath12k datapath initialization and
> hardware-group recovery.
> 
> Free TX status buffers when DP setup fails after a partial TX status
> allocation or a later RX allocation failure. Share cleanup with normal
> teardown and clear the freed pointers so subsequent cleanup is safe.
> 
> Clear hardware-group registration state before unregistering and
> destroying MAC hardware when MAC MLO setup fails during recovery. This
> allows a later group startup to allocate and register fresh
> MAC hardware.
> 
> This series was rebased onto the master-pending branch.
> 
> ---
> P Praneesh (2):
>    wifi: ath12k: free TX status buffers on DP setup failure
>    wifi: ath12k: clear group registration state on MLO setup failure
> 
>   drivers/net/wireless/ath/ath12k/core.c |  1 +
>   drivers/net/wireless/ath/ath12k/dp.c   | 25 +++++++++++++++----------
>   2 files changed, 16 insertions(+), 10 deletions(-)
> 

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>


