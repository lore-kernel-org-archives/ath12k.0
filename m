Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C70606A31F
	for <ath12k@archiver.kernel.org>; Wed, 16 Dec 2026 10:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZSiFaZ07;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KZqY5iJE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KD3pnC0v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aqJeAJKxbNYcFBHOHeTEFfXHWDBHlanrvTvABRhQ2JY=; b=ZSiFaZ078hq7IU
	p4BfJVfRkZ8p66fm6FMwx2EE2rxXfMBk0gG2/fJiyZ9Tz1MNxbUJt3Fbny4mWU+DfQ6Ff5pWtIG0G
	XRBQH8jAzp0+KkUU0oetr57Rt4V5PRGscRTGPqCUdp4HZRWV9nUTeWH2Qz3TbUzk2FIXb3gIBHjOe
	OAq3nLPCNQJrpydMvbGHUxd0zwN/B4eKoVL/pHxZsMptQALsi2QfBKUFQKB9SRg5t6eZdtiTVW2Sl
	LxtquVryebJH21yJiD3miqTBBgsXFavGSk+uesDmpzNhTV2qGwZQPqYXHTAE2NL0P/gvbS4xktm5D
	py9P/SZhB6W1bfyZQXWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmF7-0000000DNj0-1g8S;
	Wed, 16 Dec 2026 10:28:17 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmF2-0000000DNgi-28Q4
	for ath12k@lists.infradead.org;
	Wed, 16 Dec 2026 10:28:14 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B8Df1860074
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 10:28:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aqJeAJKxbNYcFBHOHeTEFfXHWDBHlanrvTvABRhQ2JY=; b=KZqY5iJEm7rpLaSf
	+1oAr3mKR2xRkkc0hpFxnvf+ga7Q69BdgIbZWhouQFVqNRV5mOQq9h1J45a76RmD
	zakGdLUrWXNOrS5cP8dRbjBBjYFSvcJX/07ILHDA7h+diNAPuam1EGefFM7QTuP9
	rzoSyczqnICaDRuPgZNp6m+Lfe0xDYJNmHrtxkUi2ZfSsr2TahPmuzP4sK4OTODp
	iG0xVdL9no3Mk9BG2t4o4KgAM6LQdZb4fsCTNIDAzCIuA3TBq73pCR5wOaai78K2
	84rJ9L3vqcPCZz/SPyUgvbwJb211TQ9x3JfN5F2Orm4j1am6vy7mUzme/bSomgHM
	IzznBw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn5377c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 10:28:12 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso1941111a91.2
        for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 02:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797416891; x=1798021691; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aqJeAJKxbNYcFBHOHeTEFfXHWDBHlanrvTvABRhQ2JY=;
        b=KD3pnC0voNYZR6HXGIQyCOy2qjLTp3U7BskJ5l3fMl044BhUZj7I+s0PXRsy7b4mYS
         exPR1X/jq+4/H2vAbFJhL6JZF+/FVv9nG0yLXjpXEnvveN5EepatYJeLhO+qYUt8zjfh
         NQp7zxZK7Th8MYqtzWumrzyU1zLRlAVg9hnPghfK3S4ukllFcnNjWjL1NXW5ko77ubLG
         7/i0JML4w6+GUCfaRZETZBrnhuB9aWa7AZwMKdIKdBU8xZ4PrnFhbkfET1RGgLI9A8Up
         T1w2nWD+TyD3PZ/nouZygat3ZrQaFWkQvffUNFcxCI6CF6y4IhYdmHTJ1pEiuy6UtznS
         nckA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416891; x=1798021691;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aqJeAJKxbNYcFBHOHeTEFfXHWDBHlanrvTvABRhQ2JY=;
        b=DSgnfmqRbRaCgO999XN4WYBTGcDlCmyPch63dTI1/B0qY3eB04v5UMVmTYuxvrNciR
         uMDXNJ4Pexbt5U5wMCPveKMAmAlm2ev+egVJ4Lr/Y8xUDn/WVdh4sAPEBmODSPBu5ywx
         te/xvAeIqFTV2FyJRkEd3qevaRDseJqgnbECbAe+D2Jz4DoaQTiHsPrfA2oO1hzeYMuJ
         lfPcVqI+gchGD7AOPGiMd8QoJC1iOcB43dR0oYIETU8B2Idf0DHQQ/C62WhSJKXQUqLJ
         ZxuTwVufqh8tSjwQa3zr79EBMiHldqc4YhoggRo6ibO7iLJ4+h2zykxoXsArwxj4afHE
         UFLw==
X-Forwarded-Encrypted: i=1; AL+hErFNP/yh5U0aiwTaHDA9hpwp/MZVoU7+7TtapsKFNWCB/JTgS53PD+bMwp/sYTD6ngX5k+MlMrk=@lists.infradead.org
X-Gm-Message-State: AB4q+uGmT1bNtuQeWHilV+5h8cbjlevIippQv26iQ7+VJ09SBOoPLr6o
	moA7sdmwcbZ5o7eqYU18bFAOnB/jY7IXOhaLVCz8Qa+D5OmkLmmK4bPbJ6SLwXcwAtkdb+q8Qj9
	re4opeKi8240sQ3jZiPY+62gS+qJ8Niv54L7vNufhJkV/kUUsCIRVTX+jC/F++HnP
X-Gm-Gg: AZFdTZewCmSZ/5tlfYLYOTll4IP/nOEqVr6BVs4+WSx8eqpZ08pIx+aQ51gnJt/3M3t
	fEtK35ANLQwJXtujdWCvSyK/Il/wAeYWntTubXDl6GiK6bYbFIdXFpiaNj5e3+wFRrMwamKPsTv
	o0HVGI6RxbUDO+Lrn27fbjuPmbnJkMAGnfQSWhbQbxnXodChsvGw2YS5wCdRZ7pK6fVVWH9Zvzs
	MFM4XCX1v6o2LJCTVuig3klBgxiUWOdBwPgk93o2x/sx8yLJ3hFoYa5KW5hLYrGvUvN6iZTUpIm
	6yYf1R+llKVGnh5escZrGVVL9t6FHdrVAlpcasvMg6z3FfgYrycsntZxCAq3JJmvVjVCs/qvdxR
	Yvv5/V1KunsiHPnWsyF4OziPO3UcSMffQ4QBpMp00GB8LlZN8+Poi7pg+YKWyDwT1ym3txWdmZX
	kYJh6fMl3BCzw5sZT1IGE5RdEUCO7v+o1i
X-Received: by 2002:a17:90b:574d:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b946022585mr2619904a91.18.1797416891332;
        Wed, 16 Dec 2026 02:28:11 -0800 (PST)
X-Received: by 2002:a17:90b:574d:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b946022585mr2619883a91.18.1797416890836;
        Wed, 16 Dec 2026 02:28:10 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm9500896a91.10.2026.12.16.02.28.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:28:10 -0800 (PST)
Message-ID: <f51e5ca8-9ea7-4da0-a8ec-a6179dce99ad@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:58:06 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v2] wifi: ath12k: Clear spawn state on power-up
 failure
To: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>,
        Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
        Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
References: <20261216-clear-spawn-state-v2-1-e09f6362a2f5@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261216-clear-spawn-state-v2-1-e09f6362a2f5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kO3OCHrujShSifgTVRBN5iGGvZEEO27Y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX3me3t9sHl0FS
 LoIzZxZNqPWTeIuygjQEDG2olzclqa1+5RFeqsloH/DtkicZpFe5yjEkVj+yGYM7F57OlUBvE6p
 N236AQU8ZT/hcNj8jikrdBNuwX4KOQs=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b2267bc cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=cIcFNA1MTM_sE71HYkcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX2TkKYUMA6H/U
 T/3J5TMcH9G54JdJdpaxhvbNjQqCYaPlDO0FsudAeE/anyF6QD9b2xJfB82QMDTmUnGSb3/S9Mj
 jtcpFG88orZVztQVQS7sUlMw2MeVMKEjqI9Ua+/mT0D0vZHyTTlj4nOFjL++maFIKoTzRXqiw/F
 HkxMRfMOnbvdFwtu8c2GC/2STwtPjoQl1b/iPUS1Z1MsFM1KINjOs0ILA7I2/3tVpnXLxQYY5ot
 lXBjhyvyhbaiSYNwU9Ns/JJagQuKfj7540sQxlqWNSuYPl0SaCyqSO8ONi+Gt5+7QLcl6dKPT+i
 f6B2CDtxQblHTFqxDXORFrwLQxjBNl9DqaPfzp8ijljP4fC7tFbotWmi4Q2N1H44tFG3zLcYq9E
 jnLM8xehLHG/4JK2q9DyYniprSNYRvOs7d3JCYXGt8JZPtJAHUAH7BNSumaW84Q+9ZWYkelmv3i
 7N8cV0FsVsbcOOBLf8A==
X-Proofpoint-ORIG-GUID: kO3OCHrujShSifgTVRBN5iGGvZEEO27Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_022813_557035_F3B44AA9 
X-CRM114-Status: UNSURE (   9.34  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 16-12-2026 15:36, Aaradhana Sahu wrote:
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

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>


