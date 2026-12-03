Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E84606A32C
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 07:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jp3Tfa7X;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LOe6cyh3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hx8vL+ss
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=APP2C2E1L2CxrwtVPeeQO3laEJZfz1Vf8i428Vg6iuw=; b=jp3Tfa7XpuqTOo
	dCMHQFnkBnvEr3fClDhAVoTS9FuttMKH9WvZkXeKI6x1n/NgYhylgC+BkZKeMuSchTfL4Xl0WKRvf
	PK/6MNSKqKaGx3r4yl7xidqEn7UFZraU4qAHS0c4UTpEA5NEHtWEk3kx6rW3aTjwowkWeH9j4Yo7p
	bgdXMlnQf8VzQH9mdpH+/wbHjgOJ3Sjzw11kLR/JlsfgLugSFbQ1BKV+I6oSZ2SKQx/lgg9WkDBr0
	MsRI4Yqa5MOW092imHGQO8ae6yZPMYAUWzfrWhT8tM3XBUqiON6mmtbWg4XBy4FCdqxaulnVEzCmf
	8zZviTc0FiCrZgIlE4iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0tw-0000000DjAK-3lsJ;
	Thu, 03 Dec 2026 07:06:44 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0tt-0000000DjA0-3QTa
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 07:06:43 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k0gJ2683716
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 07:06:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	APP2C2E1L2CxrwtVPeeQO3laEJZfz1Vf8i428Vg6iuw=; b=LOe6cyh37vMpRmHc
	cX2M4cQsh7F9hrXtYV4F+0fYFVPKlCsW64MQ3Fz4+o8MLA9uOqwEdjMGdGlltMZw
	4OluSCZu99e0xUts69nEE7MEb3vMKb2ew2lB9ZQFPzqiW27DaH+NWxl1txz8ggzp
	b/zMdPV1uE3DuwXFeBzVF8nqPpbj0RwUgcn/JxgmfGTbZ6nRDf9HqAk7B8keMVv0
	PkoM5WcgDjZFIGt7HDJ44nrvkRFdVoCG0ZTm6IAp9+6A1FND2rU9Y9Ied5RLFcSX
	jxDg7BvMx8BOPDktsyjsFHkZOzfx5y87JDKS++L4FFgQ4xdKVAX3uu5DvOjRR2kG
	Tq53jw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypbsbt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 07:06:40 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8c5408e418bso10239839b3a.0
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 23:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281599; x=1796886399; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=APP2C2E1L2CxrwtVPeeQO3laEJZfz1Vf8i428Vg6iuw=;
        b=Hx8vL+ssj5Q+CdpVAZ5mCruZRs31MrDjg6dZK7PBo6fysqYD5XXoBelygujyJ/W/ei
         kJsN5JA8DAz+g3QD6FRcYGLCMB3YgcLmr7FzX16byB+p3c0dWfmPhEaZcWlHiQv7jsy7
         UIDrProEMqGwbHVf8GfXTazxD2HDF5J7kYC16pP1iEI21/ohTYoE2FZSDwKga2KUKWnO
         E0BW/RS4ypoW5KvPZHVR+PHoQuD9yqLwFofNVNRRn7zhtbGu2ES9DM8W5ThOqNe2rdPW
         5uH4Lbzi8E5uk2wrdDaupU8fksbCRcafyhUd0Q3zMQStYwichJlBTlo1Fj/Eevu1GHWj
         kqnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281599; x=1796886399;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=APP2C2E1L2CxrwtVPeeQO3laEJZfz1Vf8i428Vg6iuw=;
        b=mJymdgGc0sDiMP3lGtQT1ny9adDLYkcL2RURMG3CbUhkoA7U432jNB4t0JXkyT8Mo9
         gFlfdtrT87jT3Pji685tLoNL6lRp3yf9NMLjyG8CHNKyobnFKxHqiBVhtRjnsJGIJfKh
         7YrkkkgklrNADUxSnEeD0SS4O9Wh3OF+3B7Hwlb5+f6QQQOs/tPIqKEAoWLUsbV+oMN6
         NZn6e2iWjE1yndVDGfEmmlOaLdgmiU3aO8Uag6dPUKDOQLjgZQQx1vXtdXrYXwEmr3VP
         GquSleS5aggMRrINgdxfpeHzkiC20OZFjJcI9awq5M1XosOs5gZ33XAQT8eMK4WIlKVB
         hlAA==
X-Forwarded-Encrypted: i=1; AL+hErFfGvndJnWY9wgArGuyJOMf8iRejzOl7KVSJ7oTct2Snqx36t9KbtB79UjFV8NP01qcfOEPc6c=@lists.infradead.org
X-Gm-Message-State: APuU4Z9+gHH3cccRZpLlYTMJU4M68jY/UJgyF67/mxGo6a5SAQ0T3ryA
	/v8Cu/r5LuTdb7yBFLoVRXI/4n+8e5LSlAH+V87x5Tq6mur9aAY2b+cOM0NLxG4RnMnoTb/IvXc
	Z7jrIOJvy7fntn9P/bx4ffAh1t90FPLzQNIlBeLFxO/IR+WPORh/bxcniHSDVA5e0
X-Gm-Gg: AZFdTZckhDbyX6YHj3zRp8ccg4uavIJrmTpcIWNiVauWqWfyqiWpbjsuiusMggRdSc0
	B4P82aWJxe73h+G52MJwHBMi6Ak25cDUduKQ0iXj/a3itct3Ea9oGK3I3KBnFopy14/zqHzAvgo
	RQmhbhbYhSUtWZKOd4aiIJhMbHyUxioCu4LA/MqheCGvEmcdyYuc5HSulu/bxt+O9VEDrL4mN96
	jRINvaSTYnz6egahSRA8ridsZ57gg2OjTFcdbT0nKSCUh3sWnYAUO+WH/6+giVBPTRH+XT8WEIP
	Wkmb0Yb734/94gB17PLWNPc6HygsxuD4culYCiYm9df/YKGMQ6njpflVFxLKlWkGECJQFK6GLzI
	hILp6kGPVl5q5ayfVNkI5KqtbrMoxfe1JAJD1ohsKVIrZjvQjEy+bqKOu4tidfAdUSg6efWNp3A
	QU973zM1BnNP4Od+WQN6wpxUUhlzq31BouXEhMwmIUjnQ=
X-Received: by 2002:a05:6a20:c992:b0:3f9:a6b6:e16f with SMTP id adf61e73a8af0-4014d15a281mr45198591637.65.1796281599459;
        Wed, 02 Dec 2026 23:06:39 -0800 (PST)
X-Received: by 2002:a05:6a20:c992:b0:3f9:a6b6:e16f with SMTP id adf61e73a8af0-4014d15a281mr45198563637.65.1796281598967;
        Wed, 02 Dec 2026 23:06:38 -0800 (PST)
Received: from [10.133.33.61] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cbe173453dsm19850063b3a.25.2026.12.02.23.06.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 23:06:38 -0800 (PST)
Message-ID: <6872a88b-2b0a-4745-9fd8-1877b197ae35@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:06:35 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v2] wifi: ath12k: Avoid using dev inside the HAL
 object
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261203030601.2294890-1-karthikeyan.periyasamy@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203030601.2294890-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX++PVbZkRoHOx
 MiRQXrBNTDQvlKx1nWDncW3dGleQe2Zs8QLSM7sdEzRdmrtJJQ9WUUTPaaSwI9O4FDb1pzNXvex
 sMa7BTGIRIA2k2WzBS/zjeUVhWheqYQ=
X-Proofpoint-GUID: MkQYZRMUqe_d5oPfv0Arx-9xDIO17gOD
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b111500 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=0urlGP4MbRKKAlfcIDQA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: MkQYZRMUqe_d5oPfv0Arx-9xDIO17gOD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOCBTYWx0ZWRfX2iywaOz5SwNR
 fzj43k87FTdvlLJ+lwQF0VFWhfC8Tg+zZ2lNsXPWXPnPd03r0ZpR+DhIqPczMc3yrsrBziRaF4y
 7jhvfnofXSJovpV56qlWOYi7DAUG24Er7uBimW0J045yLPpNkRpfkSB1YpITBvbef/aD72QQxz9
 SXP5Zfd0eZVc60ej/lDZEhP8hwKO9INSjDOPOzn8YkWkfstIHNo0UzdYDukfZQQ6j/gpWuoQXRh
 Th4u5hsVZR1IGSb5kGa+tuOh3axvG/WMFBwcaehhpJTjLFb/NiHblaXIlB4APeSWsG+HJeMY/wY
 EnEBPw28rULp1N1Y1tlmnyLevhtfa8HU1ZMbCHAx43xlQ3Bu+/NI8TNGviVi8esfHueG0G2yu4G
 3eD2MGLlo4LWul6eQAryO10etbEYbdFxuCryzTadH+huf972UlCpnAfXfxZYjIGmM1grLXZNWVM
 H/0Fsgh04FiDiS5m5cg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_230641_986229_DBA39D9B 
X-CRM114-Status: UNSURE (   9.94  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/2026 11:06 AM, Karthikeyan Periyasamy wrote:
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
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

