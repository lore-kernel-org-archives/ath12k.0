Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10AC606A31D
	for <ath12k@archiver.kernel.org>; Tue, 15 Dec 2026 05:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eb3zpI04;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiDFeqLF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P8zNM1Ll
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wpQofYcCrkoO+3yjFeoHSffL4N/v+JxsrcW+mvkZ6lI=; b=eb3zpI04fERMa+
	gV99nb8kzXtrG/gQ6tUWDw/Sm6/E3HA+yAjzbF0ijX81dP5IJqOQe1U6+1j40ZubpDG4N0f/OknZM
	KmHqXVuDrSuS+VpNBxEwOY5opmb2b6bVjrT43Vq67+mp3KskqrhyO37Q47asH/QW6ML2cB/g+5Zn1
	JPsPnl/tJkLTFunUsT9/+OJcL6+k3uW6/hgagroEH9rPrQM/JS4AlHooVyxm+ven7WPs71YhQiIr7
	VwZ3LDvXuPzZmZxoJ4u7a84liUzG3HkFiz8YCKN0KG4WOrvk1cckkpCOAtmflqt3k+ct3u08sepLM
	0LzYyNbS9gxdmPR6o5eA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKvi-00000009eGe-2seX;
	Tue, 15 Dec 2026 05:18:26 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKvf-00000009eG0-1Cxc
	for ath12k@lists.infradead.org;
	Tue, 15 Dec 2026 05:18:25 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GSkA1867621
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 05:18:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wpQofYcCrkoO+3yjFeoHSffL4N/v+JxsrcW+mvkZ6lI=; b=oiDFeqLFqcoKHnZX
	7VP4QF4LheKslhTr3RUqNzr6egxtvVeWh80TqZfEHZYxUs1TRIoZon1OD+Rez8qN
	OakqbodJ/Hn4KG7Q6OkeEi/nxQh/1UYMTTOVzP9clrFPHqHKm0IHPSonKuMOZBfD
	4/vF3jCDSN6/REPCgIcM4COExB5DUNpNr+sN7R0NBqr35XDX2p+k4rurFuInL3xi
	xzq3X1I+dNExy4bHj9wkb+xkIkqnULHouYeRF5VetDk/0649pZl3uLl8m4bP86JA
	StAZ41Sk6JXPKpzdPrkwvMIZzPUEQW8INhyZW2wJt37uZq/ZppyMQJlakedWUk6k
	HtTZjw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcm0tu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 05:18:22 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8eab13d75efso223078b3a.3
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 21:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797311902; x=1797916702; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wpQofYcCrkoO+3yjFeoHSffL4N/v+JxsrcW+mvkZ6lI=;
        b=P8zNM1LlgSTjcOD8ELuh4A6T/oi4W6Mljb9kKkkJ/62ipotPZebUdKzSKInOPo5qrI
         PvXHSbdfcftLwuCTlosg9wPDM0w6g4vIw7K30QHwNDQGzXBsDliE/9KOO7wiyjD7jaA2
         3jVMw8201Y2bIZ2G7ziyqPUtc9YJITXwIQ6rFVKYC4dWW6ZHJb3LJEaf51fWB94Sifry
         3mLtW+R3MXKYLAZ8XZYhDCHux2x2YBbB3iqldjJAfL/YQBHevnhUd5ALPTUOnOy2Ewce
         r/s/k87rcEnB1GnxSqRRJda6YabCpu2SS9cVoMJrz6eXcwl8/wxoyZd0es7xHC5wFIl6
         CFWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311902; x=1797916702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wpQofYcCrkoO+3yjFeoHSffL4N/v+JxsrcW+mvkZ6lI=;
        b=pGHp9ydotz7WS2V+OSRvMn1eCgDkFwE3UQ7jptiIHy7wwGjpknfou7dVfqpVpjVoPI
         Ez7/UQkhOmDlGK95Uo1lLywJRnVHRdMf4o8XJaLuzDsSKNr4nBAmy8MvARXAbF9SB98A
         rCB2sWRcKN7kM7Gs7BpgQWXJ1BQMMEDiqxFQVEIE63K0fQS3UsNELZyzJwBszUlqi++P
         MRlRF6CaLObCRag6rbZGPoTfDOnTTLaljEgvGOfpk0DXpXV6jUzrUbTHWyv+J4qAmAkT
         6c9XTdvO8kDIcnbpQLr+AJcXN2FfNxpoYeEN7V0Om2DHKdoFZwHrKqthS64U3mgSroTy
         b51g==
X-Forwarded-Encrypted: i=1; AL+hErHTVTm6yKaitDHriYKrtNlZDhAu8yc8upq1GsBoMvftTn26gl9I1jQLXCaxb7SSqFGxqn3m9sE=@lists.infradead.org
X-Gm-Message-State: AB4q+uGV4YanASCfF/pJNam8zv9OYAxL/gaQDUtArXBd5fU+s915e8bp
	pxlNSuRwAQdaYdn+/Z7xT9XnuuHTLB9AeYL2Zuerurc3TOSGHBkTPA4lNI6NYa1PpAtnfsq5Zqz
	CJInks0AJyLf9qKPWAcp0EHEZOwxiq2KOussB2d33BaoNf1IuXrSHBFETmOGHljJzJDAJE3i0
X-Gm-Gg: AZFdTZfzLELx1+Ywnev9NZph1XYH1n1UzxdBl/FN3MCHWVQX3yZJupkDuhSOYnyauOg
	edfnhcdBw0eG3hAjbn5DorFVAfHVi+f/l7KCQKWLebWO5xVvjQO1I/TCIjhGc2JU2jWzIEFw1Q2
	iEBDnmssF/9hbqfxCpqAMdaTBMjFvKrLQP7F+WJZTP/yPhRqcxgPptZobI/2ZuPVdf5jIRQmSuv
	Za9Pt2SH7RYvPHvPu7cxqvoqyDjk26Zj4kW0qLokS4b68SacnpCscxcZTGTe7lfgLJXAK+h7up0
	ygcKBrjVzdfo7MWh9xBRduIwT40TQw7wtEOsBHpMtZPGulF/2EMmutg1AcntFEwwTNSd5WSZhKZ
	6ZvBEndWm8ltv7t0IoAiVTpCeFUcA89ktTy6fHpWiGjgOVZIctND81CgYA64Y2L5SR5tNGQbp75
	+DNh1iJFaYrBvNtbPkykVoI0GfPbmqrdWY
X-Received: by 2002:a05:6a00:4513:b0:8e1:1eeb:fe95 with SMTP id d2e1a72fcca58-8e9e9dee367mr6638428b3a.19.1797311901898;
        Mon, 14 Dec 2026 21:18:21 -0800 (PST)
X-Received: by 2002:a05:6a00:4513:b0:8e1:1eeb:fe95 with SMTP id d2e1a72fcca58-8e9e9dee367mr6638413b3a.19.1797311901406;
        Mon, 14 Dec 2026 21:18:21 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608bf89sm634003b3a.1.2026.12.14.21.18.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 21:18:21 -0800 (PST)
Message-ID: <6e3666d8-03e2-41c8-b2a2-4c3fdabe11a9@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:48:17 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next 0/4] wifi: ath12k: fix DP and MLO initialization
 error paths
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Clfv7K9pJhP4Ao9EseFhEZiH86eaM4y4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyMCBTYWx0ZWRfX+O6CcBcLj5Bb
 p0E/gkMLktLqq546b3hjSwGHfXTJtSKKhZ3+cwTX2dEYMEWcThZCxmfB5+NIab7/9o1VsEeEYWf
 yhGKKvrGkBGTog+VpAeT5zAyCGxyApJJB1fY2bhxBIGvOxH9bSg/w6pp9kBnE4MYSbFTtyW0gcf
 6T8jzmSO16Ct987RzIb2NyuPAQKWZ/0Kbt4dvQ0ttoHcdxXXLuRelwi3ZO/mh+k/xPYguCnV1xB
 fI94/LuSXyLpJ2fzPAul1RKn9zcqZjLszdsbwMInEN/EQgfcPBV5Py61ljBbg4D9KvjtYMZKxoY
 CTOh0o8sEnjJkllfOCrpjdsOYX0GfOgATWlyz8gmTUpJ4MikI1/ceMDV8d8Nsr0TwkVmM+eBUJq
 lnME86p+6XGrVqA5L6YJEFoA8yo/oyXZ0UmTdQs/COqAO0rofIkNw08Wwk5ug2/ZFJlz7G4PjSm
 et3xNaLTz4hPdDU/5Ig==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20cd9e cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=uNjrExhmF25XV3HYX-EA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: Clfv7K9pJhP4Ao9EseFhEZiH86eaM4y4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyMCBTYWx0ZWRfX/UfuwQ0xKfHS
 Oso6tFp1mmmw2eRtvWQLp3oN/YQkTtNZOAwVFBybn4S6jovYUVVg7LTQvvffa1Y46vGygxcc8qR
 xMAVdTK+MilrKThH/azHxfXaQnQHo60=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150020
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_211823_696110_D4FBECE5 
X-CRM114-Status: GOOD (  11.24  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 14-12-2026 22:33, P Praneesh wrote:
> Simplify the WBM link descriptor helpers, then fix DP and MLO
> initialization error paths before the DP and HAL architecture
> refactoring.
> 
> Reject initial RX buffer setup when replenishment posts no buffers,
> while allowing a partially populated ring. This prevents initialization
> from reporting success with an empty RX buffer ring after allocation
> or DMA mapping failure.
> 
> Release the previously allocated WBM idle ring when link-descriptor
> setup fails. Keep idle-ring cleanup separate from descriptor cleanup,
> and call both helpers during normal teardown and later setup failures.
> 
> If MAC MLO setup fails after earlier radios have been configured,
> unwind successful radios in the current instance before entering the
> shared error path. That path tears down earlier hardware instances
> while preserving the original setup error.
> 
> P Praneesh (4):
>    wifi: ath12k: fail RX setup when no buffers are replenished
>    wifi: ath12k: simplify WBM link descriptor helpers
>    wifi: ath12k: separate WBM idle ring cleanup from link descriptors
>    wifi: ath12k: fix MLO setup failure unwind
> 
>   drivers/net/wireless/ath/ath12k/dp.c    | 36 +++++++++++++------------
>   drivers/net/wireless/ath/ath12k/dp.h    |  6 ++---
>   drivers/net/wireless/ath/ath12k/dp_rx.c |  6 ++++-
>   drivers/net/wireless/ath/ath12k/mac.c   | 13 ++++-----
>   4 files changed, 33 insertions(+), 28 deletions(-)
> 

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>


