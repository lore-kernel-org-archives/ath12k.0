Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7054E606A327
	for <ath12k@archiver.kernel.org>; Fri, 11 Dec 2026 06:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=46gqLaWX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l5aSJpIm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T0qnmOuz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YPRPYsrTl7UVyjSD21e2Q8FEjE69wrF+CHvwSLSB0J4=; b=46gqLaWXLzaZZ4
	wdX+bekEnAq2p94pg7+IdXNWlBPlW7fp9oXqBDYCEz+arBkiGzesgIr86lAC4F3ZknjkeYCNZTXTc
	VqUbbmDBd5TV7NLtSub4Ylipmd+Gg3oi28hNt3Oasm6cB/ABgDOp8+0SKRqSqQFS2ioamfvA/CWo2
	YAK4RZK7LIpi0K/4eJmlKgzEALjW0GiLKU7UmlSMsHXqGgOYILUHt4sq+I0Yl0Z4sNrbLQ0nEkXVQ
	Y8V5noJLEko37zbwzQ6gnyLnvuxCqoyfF8j4nfKTk8Vwa1dzcc0Uc0sRyZxdOTZU8VCxNhSQM1iHR
	qd14Bo8KK5CdaEpCiJwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbu0x-0000000HQdq-11c6;
	Fri, 11 Dec 2026 06:21:55 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbu0u-0000000HQdM-1N9H
	for ath12k@lists.infradead.org;
	Fri, 11 Dec 2026 06:21:53 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6IRNI3532811
	for <ath12k@lists.infradead.org>; Fri, 11 Dec 2026 06:21:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YPRPYsrTl7UVyjSD21e2Q8FEjE69wrF+CHvwSLSB0J4=; b=l5aSJpIm46VW54uv
	Xiu3ULDbP9j6464p9+qFQBGOwo5Kiqc7obzHipr0pgjRJ4TLslSiRmeVOYUBCzyx
	RE4qhpkNOwkbnhsOEGWRG3vv4j8bqQnXjTCKP1ftuMhPzUSLTkBE3XwfJSPgbj/C
	O6NQTWPpTr7GR/SBkKq+Y4BER7nxwySdFBw79/Df8CEx1BMgPLAY5oM3njbPkgT1
	XzY3DbRMRYkrozsVjmbe3ECmE8Gk/nrA8x4JDUcH9ihjCebEyZDaNytkqr/ZzVhu
	gbdYiHtiCld8WrESK1g1vpevt3+zU1Lt74AIy63XNWkf3KWKDJfmKIfhoNgxalLc
	GySkWQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv00d2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 11 Dec 2026 06:21:51 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso552428a91.1
        for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 22:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796970111; x=1797574911; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YPRPYsrTl7UVyjSD21e2Q8FEjE69wrF+CHvwSLSB0J4=;
        b=T0qnmOuzssWJZtuI2cZPRCrwujYzaMCCgGdwPj5qyuZTKRFBiy4P3GTO683jghljs/
         K7eudmKG84FApFD2gKWJ31LLqu97Dusd9pXs8D2w/OAfKvJuBYfJ+gaWhRxFtzbsibIn
         aHCgtGERvvFSeqQdrwhRGWMp4DzUmhpcvuFgl7LtlTsKsQ3ZrAYyssjOrAVrlwtVFmk2
         0THVC96JenLp3F/Cn6Fg4C6aZmkTJYw+SfoAeSY2bqZV28eWNl7M6BtIfepzJwOZZzPD
         oXcrXIwU5TIZ9sgLiphXX5eRa5fqBbDqurYjX3UwPZ2hXwE5DK0w8b+rT6D5pJVaiO+L
         IRRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796970111; x=1797574911;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPRPYsrTl7UVyjSD21e2Q8FEjE69wrF+CHvwSLSB0J4=;
        b=H/HfyL03RYati5xX6zeDYbaQTj3xnXr6i1UWnqb50qyDPNvx5BDO+/vGTjaWmmwwCy
         4B5fy/RifnIfIS0c6dGN3L+l0+iGXAqJJ5IqALU+npEEXx7w2gSH1/h1YyoI84jX7mG7
         sojTIDEwe5YFHZYVi1MoVqOBmAPW53XYI6Sc4s03nSHbbX6ZLPPTnZPGQtNtP0TeeWPg
         d7OlUTa8U0IHfKdcqLFc2455Wmfv0htw/zSXL1EcWEMweX4uGxr7olE1IGPlz0LmQR14
         2kjJXNQRcTRKpH7lJdFfPu9vztjDL+NwKrEDKAbrZI1tMQcVi6oxCroPb2amx9pYP4tL
         nbiw==
X-Forwarded-Encrypted: i=1; AL+hErHgpY4/7pjiD9K3u2YVm+l4lc0z4HifMMvIH5K6IQb5e0Vfq7F8rWilQey7if2/dm+9W/l4mGs=@lists.infradead.org
X-Gm-Message-State: AB4q+uFMYvarri2aUbifLuFQkxAzlhj+I7A1Yq2LDAnzE7+J6kWGEim9
	hKilh7ATrbWgww5bgVqFWNcymq5iq+cZ7uB033Papp5CWLnlKT09dbKZSwUkaDhjoOxMNverW7z
	lgg7Sid5wiUbkpxbZRjALZu8Aknu3wgYnYtdQ/WASpeKCjImy3141ty7Sv4nRqHqZ
X-Gm-Gg: AZFdTZcB8XOlB5FldzJQvfvx/L4EZLRdZGaROhFRVZZFTnGurD4OwkEtxi3gdcBR33k
	RTCovBPbY43W5xN+fkKKrS32kUVGBgGf68fDmOgJq+f1rUJawgKotOGz7k3BHaiY5vBkI1wRMNG
	Takoos90EqweYKy337QGcosx2qGei0FkeJhvaZaKGi43JWfk7UHnvMzUM5DkjG24ZNCaPMLUKHl
	Dx0PsW96v5zmsbD7CuvJw85Zdqh3/1g7T0m4iefIWLDq2rv0igRWAr5g3fBvJrX7r5GotYOVsTz
	C8n5c7H0SSR9tl6DFqW4m/6I5UY5r/uny7TFcOz+yyfD6u9kw2HMVplv9ZWgspXZ0Su/dkzrjX/
	DokIPyior0R6vlYzmC6GIcuNYhchC389Yor80jV/Kcyx7MzlfuYla10QRjaXFUpKy7sX+vvSJMm
	oeO+k9KPDqz915gQhU/3V+PFOvK+LiuA9Xv5OXA4yX4zi8
X-Received: by 2002:a17:90b:2d84:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b8ba87b6eamr1356463a91.42.1796970110638;
        Thu, 10 Dec 2026 22:21:50 -0800 (PST)
X-Received: by 2002:a17:90b:2d84:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b8ba87b6eamr1356447a91.42.1796970110186;
        Thu, 10 Dec 2026 22:21:50 -0800 (PST)
Received: from [10.133.33.11] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c5c0bsm1765301a91.16.2026.12.10.22.21.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 22:21:49 -0800 (PST)
Message-ID: <46213d5b-47b3-41a8-953b-f9225066f133@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:21:46 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: remove gfp parameter from internal
 dbring APIs
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
References: <20261210-ath12k-dbring-atomic-v1-1-4bf6581d8006@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261210-ath12k-dbring-atomic-v1-1-4bf6581d8006@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 5XFTY_mDVgsg2zy8E1Fw5WcVxSPZjusT
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1b967f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Bnjqwa2YSQr4WIdTgZ4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX4ejUbmUjQnyI
 AnwRunnR3Gm81Ff1wmZY1zj+kBKCmT6kis1LbYxGHB8ReVQtLTuQUSA0RnsTiUgtFxBoUWVdsVM
 27EeAcnFwltBe21j94aRExfqo7h6jho8V4hIEWK9vDp1yHKxX5P5bDDIX4Cl+BHx/lL6+WuovHX
 QrdZ8AA3yt9kCUNIFg4ShqAPxO4PJ3LBts1FSsLtB1r9uoZK7SFpLxmhi2VbLUJ5lLDX0wGj6Yr
 Fw+cikntISIGY0y/zteec+WnqwgqiLGob20/1SRR+uEPEyYrr+Nmc8yo7H7Cv8cLIsg5Guuz3b1
 bE3R/DqU20HnwpCzlpbIBuTQnkx8zm4lFMn24JrkqKx97+7aAUosWtBt0KBFKiKnLOaXsqckxKI
 hrNx3CbE2lKs6MmQk+5GGWBPd26vJmtAfgNKJHT3YDZBNVBLUz2UrTBrIyq1/pbGGX3rgNbBkxU
 Z8vcIPclPc5HiQ03EQw==
X-Proofpoint-ORIG-GUID: 5XFTY_mDVgsg2zy8E1Fw5WcVxSPZjusT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX9t2wXkkmgpvU
 AmL6CiHwXBR3qv8q6pEjKdM1LcVQST2bGK70uwW5jY2P1JQdzDqEdO1L5yceIEY/EdTfeATvdAX
 NWDRKjlDcf056i/2FKXl0mmm8AlBSsM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_222152_376220_204E2B47 
X-CRM114-Status: UNSURE (   9.17  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 3:58 AM, Jeff Johnson wrote:
> ath12k_dbring_fill_bufs() allocates buffers with kzalloc() in a loop
> while holding srng->lock, and the ath12k_dbring_bufs_replenish() it
> calls allocates an IDR entry with idr_alloc() (and asserts srng->lock is
> held via lockdep_assert_held()). Both allocations take their gfp mask
> from the caller, and ath12k_dbring_buf_setup() passes GFP_KERNEL. A
> sleeping allocation while holding a spinlock can sleep and deadlock.
> 
> Both functions only ever execute in atomic context: bufs_replenish()
> requires srng->lock to be held, and fill_bufs() holds srng->lock across
> its allocation loop. The gfp parameter is therefore a false degree of
> freedom - no caller can legitimately pass a sleeping gfp mask, so the
> requirement for an atomic allocation belongs to the implementation, not
> the API. Drop the gfp parameter from both functions and use GFP_ATOMIC
> directly at the kzalloc() and idr_alloc() call sites.
> 
> Compile tested only.
> 
> Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

