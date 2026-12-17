Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C097606A320
	for <ath12k@archiver.kernel.org>; Thu, 17 Dec 2026 02:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mu8bSUxx;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ofogc12P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GLO1ShwJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iRsqXsOwWl6o1MOprTkJ/sTGyHc+DfT3bFJdpyOPE3o=; b=Mu8bSUxxYRYb9x
	Olc9vmnOcXk6z3ZVPlnkA65eFa9euTk7Zmrr5IkuQcXXJiYA4tMJYRz/h8BxCG2C1y0ZMW6DtklH/
	MoHw5jY+jxN9rh8a3iNVBBY8L0djADz9jjpElO34kNNClSW41GI6pdJrrASEQ8MrSu8ipCJL45pbB
	xjAEJBnjjygkI9exyjJwcGfXs5zl2P14Mbm1f7WzXOIG1hSPICEscPhOBlyyX2nz3rlyUNawx1Gwg
	1nVuw5alecYEirbhIYF9Lp13XHLjB5X6kHt1LmkZkTaT9Ql6zj/ZlM7j8AFZiJQQR+RjQce75Sz4p
	YEIpSl+K1hUAOyplNM4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0tk-0000000FWzK-1M3R;
	Thu, 17 Dec 2026 02:07:12 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe0th-0000000FWyh-26V9
	for ath12k@lists.infradead.org;
	Thu, 17 Dec 2026 02:07:10 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH0Evq3874835
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 02:07:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iRsqXsOwWl6o1MOprTkJ/sTGyHc+DfT3bFJdpyOPE3o=; b=ofogc12Pd39ZH89u
	d4ya3ygTCTLvduDkBtjq5QGEEhHbYTcqgriCc553OeD99r4A9SqSwkzyMR6hjb+b
	b3pGsNjiLmJhAMrQDNRSOe8+lRqPNCYF/RttEXrDwYeCS9cHdn+WvoOcTj571bxZ
	QNZkHy5Ung1IHoJMeKNA4dboJ9c149S1COnHU9R5XGnzjxylqwCgRWkKrOnrzt4+
	9mpKLvCzjJPOKSadeuSLOdIUIsStVK9zb8JhSBrKmz4+nbBsJmspT6tFTAK4EvlI
	QLYTUne3q+IX72YUQZ+oJy3ZobxHg5ghU0Ba6t17fGfE83E/BI/JwWIhm9lM4nHb
	vvNVkQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cgbvd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 02:07:08 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so3780465ad.0
        for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 18:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797473228; x=1798078028; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iRsqXsOwWl6o1MOprTkJ/sTGyHc+DfT3bFJdpyOPE3o=;
        b=GLO1ShwJWk45v2uDE7qJDTTB5TNCjz2AlAdwYs9OvAUVUbB0/v+IzA7QL+j3eEBhGx
         InxFFPTqRMVwROgiwnDDmBIR5Q0hxITbEpPgYWMEOg5PpHnjBeJ9+qCbvRJx64alpOqK
         atFP3rBi7/YEmUQw2JIDaOHhmGZ0kb9GpQOBTvgOY9NuM21HTYF4Nel4bR2VBrzkCrw7
         lL4q2NM+yCvI7mdajgXW88lIC10XEqQkHW5csTxPuBpODFsUXSKdzJexwgbvk3zmCSQA
         7+8vAktvq4pa4hWnaZwf0vcZgayO0++i7FQUHZY6ZM59b3TEbLMvtgSikuFKYmukhR7D
         H7GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473228; x=1798078028;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iRsqXsOwWl6o1MOprTkJ/sTGyHc+DfT3bFJdpyOPE3o=;
        b=F4UN4y1bwUNg3Zy6O6BQxS16lWfQW6kO6HaKBmE6VEcqStAQV78BkN7DNmU0cwegQx
         sUPmfS7VyumRjp8l6soTcw1Jj/OUvATr8rxDgFxYNnnTLLFCio5p3msxt8QooxNml116
         iva6g2AbkPPeaoowAU7Mj3267obeMT0ry+r0rl6Hqc6Ua3ukvcYnQTc3UPbOCabJsrHi
         2fev9VKZ52fgaPn5oO4CziTA11DphwIX7WCpf5TmJIMUN4tdDLK5TYMxGKTqSCMbXav7
         N8DmfkJ3dMWD4yNFwWcqfOCmCmsTpbpMRXyJgMS5Y/vtx/IUfO3WOm+/Dpa1kBeovIlL
         rbjA==
X-Gm-Message-State: AB4q+uHrxL4aVlZStp6F+0p4tuVjNBoPDWa5+ZzkNuSaGUacLfsCAA2z
	mLLtwDurGJeEOQ+4QXV6KOMzmPuhF7Qn5Kw20mzfwaGgPqTtGYCSyKXJ1hRtrBvxng9LJxMt8b+
	gpgfcSN/PPcuN65uvCULI4AUk30CvMnQF2zv/a4wkE9lOSDV4QahjhcqMTG8wW9A8y2pDqA6Vkr
	w=
X-Gm-Gg: AZFdTZfz+NZCNN2YqwKEcTxiGgqaYzk2RLn+NrWaY4l7b7nOCFeeHXAWey3CFxXzM7T
	ClsmArji8vOKLq9MO31+TaWdRBBk0Fbr3KfaxwFMh+Z95eOiHcnRZ0aPL7pFvBTpnQy0jL3gFlr
	DfXpA4rF8ger5eBUs14pLEz5ILuSLBUEqyYlwMDjdkVo6vmssrkp7rlYf2kWiViYn01TvjSqqsv
	4O44LwcvBoroFhfn+NZEi3yLY+K/innDovPw5rT1nKaWlr2m5mtUz5WyrhgGQ9U9rWl5XOTCUwq
	qR95uRFEVGXAHuTr/BdqvDje2x5+FYoPSWD3hCsXQhfHRn6pV+lDBE0D0uvyO3BU9TGGRDRfpVL
	M+dz30WvcJVBzwZsJhtXMwkCws50Or0cXqDW/hal2cjpdITb2GfF6knY7QjKq3qkaQRmcZBTXcT
	cpBjSnnLMoPM2iNe3U7kq6WA+Oq5bZJUA+9qw+Te6KcBvWePx1ULV7cPwx8w==
X-Received: by 2002:a17:903:46ce:b0:2f1:aae1:6e15 with SMTP id d9443c01a7336-2f548feeba2mr3609635ad.60.1797473228082;
        Wed, 16 Dec 2026 18:07:08 -0800 (PST)
X-Received: by 2002:a17:903:46ce:b0:2f1:aae1:6e15 with SMTP id d9443c01a7336-2f548feeba2mr3609425ad.60.1797473227529;
        Wed, 16 Dec 2026 18:07:07 -0800 (PST)
Received: from [10.133.33.108] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6a8esm59644295ad.61.2026.12.16.18.07.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 18:07:07 -0800 (PST)
Message-ID: <8691dc39-500c-4e8c-acc5-fa6480df0b97@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:07:04 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] wifi: ath12k: WCN7850 uplink stalls with MLO despite
 EHT-MCS15 masking
To: Birk Skyum <birk.skyum@pm.me>
Cc: ath12k@lists.infradead.org
References: <179710919348.14285.14055689815248648869@pm.me>
 <dc8155f2-2c34-4749-9771-3c1f3f8284d3@oss.qualcomm.com>
 <179742949032.94846.4231846572289430187@pm.me>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179742949032.94846.4231846572289430187@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfXyy97Cn43xqsO
 ic373612KDttRZXGsUYjK1dWHBc1YmGO2GZowwh7wVgX5gPd4hu8XJUOdbKUBFujvf+6uFqvsM7
 JWIPg+krtdeIeHnQPtEIQodSxGMk6y8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfXwwArV5jg6hmW
 cfJh6/4Cy33/HUWGqFnu0CYIYO3YAb0WkktrhlyXQ1pVavcboWo15rOTiy8XJ8XYmA8kePDJyAd
 xXN9FF5I4gLTOdcNgtPeEkVr4WhuTUZ8M29JnQmVn8TLtyHvs64yLSpZjn+m4Erck1LoPWQklaf
 IfCkcaI/i3rf826escBYtG2VDbBCV845YnTJ6GwWGqmTfJogwwhJwx1BfQWtAPC8AsAfQkJJzlr
 tC6Z1qNUSSMVew9vJwsxLTDHKfjI3RjW2kr2jYepLLsoYRyXWdpcS3Zovaw2VrP6g35Wkz0Wonv
 Y+wvpabeRumX+x/76WQwaGSBta8YLoUnh+nr7c4ve4UYVuFtEwIKmzZ/ydjB4Qj7XLYdUdDz+pF
 2lqoM4W5EejIe99PrRIjjwt/C67OSFBg79gDUgO1ku31JpTr0PzNeVNiWaHIiXh0k9Ybc/R4K4/
 DMYCtAgyk79AvJ5fm7g==
X-Proofpoint-ORIG-GUID: _4EOlwUCJYD05u9xExebIBjwPV8kf28c
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b2343cc cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=SN71dy6gPS-cYbTPi-cA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: _4EOlwUCJYD05u9xExebIBjwPV8kf28c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_180709_548093_2E58AFDF 
X-CRM114-Status: GOOD (  16.22  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 9:58 PM, Birk Skyum wrote:
> Hi Baochen,
> 
> On Mon, Dec 14, 2026 at 11:22:16AM +0800, Baochen Qiang wrote:
>> so please try to reproduce it with vanilla kernel, either ath.git tree
> [...]
>> or Linux's tree.
> 
> I haven't been able to test a fully vanilla kernel yet. The HP
> OmniBook Ultra 14-kg0xxx uses a downstream Glymur device tree
> that was missing from my mainline checkout at 03b7d7c064.
> 
> I did run unmodified Linux 7.3.8 cfg80211, mac80211, ath12k and
> ath12k_wifi7 modules on the 7.3.8-8-omarchy kernel. All six dual-link
> and four single-link replays completed without a stall or any aged
> releases. The 5 GHz channel was 160 MHz in those tests. I've seen
> stalls at both 80 and 160 MHz with downstream changes.
> 
>> Can you file a Bugzilla ticket so this can be tracked?
> 
> The reporting guide asks for an upstream kernel. Would a reproduction
> with an upstream kernel and the HP device tree supplied separately
> be suitable for Bugzilla?
> 

We don't support downstream kernels, so even the device tree is attached nobody will take
a look.

I would suggest you reporting the bug to the distribution vendor.


