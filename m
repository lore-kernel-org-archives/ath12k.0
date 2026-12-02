Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85A7606A322
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 02:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RgYkWQxq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H/kAud2F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F957LwDP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ThpHTHQamjQu9O2CcQ3rkPUggMdN9dpZrhitPw4LLRo=; b=RgYkWQxqFJ1E/3
	OqCkR0Yr0MKj8UwH75Hur/HjF36MAko0BzKyu2Gm3UXKp3CGllMtaOgmkJD8llNDe5RlEfIvIHgxb
	NviBgyXwZOd0DytmkevX0eY34hE/AhR2ECFD9LUbpjUD3kGpDVr8+IoX3WXQKtekYfTIO84rgYkZl
	tkWmb4a6DiiYaFoWMpVqKaO8YFQJZLaa8qhAR2kaVyWFYaw0joCRQozHEuXDiJNEIqK7mYDvKt6YM
	BelKQBODL0IlMqGLptqNyvzmUWlPCC899NOrQn3BBwCVvKWf7pdzagvqvDfhL0S9lDZuX4DkWfqZd
	7T1cXtt5mjw2fjFSgdSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYa04-00000009x13-3X6m;
	Wed, 02 Dec 2026 02:23:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZzw-00000009x0J-2q0y
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 02:23:09 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NVPnZ2600192
	for <ath12k@lists.infradead.org>; Wed, 2 Dec 2026 02:23:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ThpHTHQamjQu9O2CcQ3rkPUggMdN9dpZrhitPw4LLRo=; b=H/kAud2FqQxaRCsI
	b1yMAv4HqtBjcHEgge8dTkLadhCBFc7ULVXSRIp63XKr17WphhmBM5Jeg+ZCpyEV
	BRy8Qx7fS+gpY3zT7Oz2r60pgsQlWOf/kZhtXq3FAyspI/EC5zgcisOqGjotbK7h
	CxWAB0x83HZB39+FSRvF3ZOusOi7HUsMqf8o+ahhcKUr7dG91EkNU+qaVVJGvuhQ
	bBkxYs8GEx/eCSi+oc41NrGRLcZ85v/ErIWdF/xS56RWg+pkjHjYo37BS1BT4xn4
	cfyQ+YdhYJuHRXOFNJKyEyzbPlypTbyNKCWv0u0mCkrL+oc7E1b52bikUxh2vFkR
	NyjSfw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj1mqh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 02:23:07 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so7892665a91.3
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 18:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796178187; x=1796782987; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ThpHTHQamjQu9O2CcQ3rkPUggMdN9dpZrhitPw4LLRo=;
        b=F957LwDPo7pDHg+x1cNqwO9qFOSz7dsAosCgCL00RU1NjxhYGjYjp+C/RvBhP8N7xs
         3LR/OKqNxi7srJoCwg4b5pkPs+XZPpl6KCb7sDPApxKUp9vGL5LI/hVxFMmnjRezqDjn
         0UkS7bitsjV3kK9KlCGCUBMorOqXqeQyTKYZxCAgwX+COEF/9od4zK6c6wprl63+3klm
         CWTEML+A0po3l9tBHxzvV9ikoeM42vuZy4jFr+eVNkdxf9D3aiY+JDtWiUU4x4B+QxyA
         aXNdV3ief5gK+He3nsSYK1LV2pl+O6Zpc5SHgHhixQR0nYCVTqUtgEq73EEC4BFxOuMg
         BqHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796178187; x=1796782987;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ThpHTHQamjQu9O2CcQ3rkPUggMdN9dpZrhitPw4LLRo=;
        b=MivOyn6Jqk9L2GF+512TPmZoc82Num/K0fOwzpXPSRi9EdcJ2s4IJQE4lJXxnMvwe5
         MHDyoPLaIGJcFXSOHxjxbFOuqxANW+JNHAtVrn3VZW3PJYShrz4ktQb7zX1Gfo33ID04
         tzueLUfQQ0UTSEovXcgcu55iWDtFgmCnH4g978YdcFvBCbP3LMS2Up5gmzQDoCoz9m4v
         6lUf4FvDnuWuyrB+bOz/D/eKgZ1iiwuFV5LQifjrtOuoosZOpvV8+3kS0LNjF9P4V3UP
         n8Jj74NZO8/414aSUkm9O19hNYKAR/UhMEY+gzmQImm/Iz5yopKUJgkunaXkNHR5fWAE
         YIow==
X-Forwarded-Encrypted: i=1; AL+hErHMrLq4LyzIyNUCPcvl5lkWLud1cUDNL9P7ziwPDIiWKaOXPA54qILDM5NPnK3AWqIQaAD1jfY=@lists.infradead.org
X-Gm-Message-State: APuU4Z8A54rtbIyvDfz4id7RhVY+EiGB6KWsrN4VXI/uKIOwrXcd9xVu
	kbppoOmN6xym2kJ3EmugKAbC5EuktPnCpg8gXJQIJUx+pB0oTPuxBgfQt+nCEBZw706zko1jYjI
	LCQ0AnbI2NPwscOqnpXE5W481sa77sJcmuAO7i2YJN3cmf4rqDXHocKOzFJv3++6k
X-Gm-Gg: AZFdTZdtRAugIXyfWzc8z59BFFNHb0VhfrgCFnNbr+wGwZNF/dw9NP9KycrRaLJwanc
	PwgnV48DiRPdmA6vI5J5H/I+iiCpA6edCXalA92rNGeu0IhQ5XJc7k+MZaizhD6NZsp5V+Fk+yf
	YZJP81sOn/Ja0Tdruo8U0urCVbiDssRY/5kH2lWwOQDpVqdl2BzflWJy6Jo1Hrf+QFt3Xnb12E8
	7kKzPAxh3M78xKPmvAMFzAAjoWDJj8PTEx9HiPs1/DTz5vqezQe4IV2xn+BzRAqTF2qnmrJ7jrE
	aQRasvGPrZe3GY2srJB7+OrQVpbKG5C5dcF08Yzpjr8Oy7FymGFOp3JaR9MIpRRTE8TmmHY0guz
	WnCpR0sZJbTIhCFwaY+A3h4ff0YODmmhvU8P4kMk8RgVX7Y3aIA0O+5JkKJnIfnPea9UMsLEDFd
	ptIW2iD6y9UpgDbe/KXl+kkkejAYOdhSI5tZlVjYesR+s=
X-Received: by 2002:a17:90b:2e4b:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b41c96ce70mr37452347a91.50.1796178187078;
        Tue, 01 Dec 2026 18:23:07 -0800 (PST)
X-Received: by 2002:a17:90b:2e4b:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b41c96ce70mr37452315a91.50.1796178186478;
        Tue, 01 Dec 2026 18:23:06 -0800 (PST)
Received: from [10.133.33.61] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad48786sm59584089a91.9.2026.12.01.18.23.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 18:23:06 -0800 (PST)
Message-ID: <94ac96c9-c5b6-4e7d-8242-d709163ce695@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:23:03 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid using dev inside the HAL
 object
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261201172547.1824986-1-karthikeyan.periyasamy@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201172547.1824986-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0f810b cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=0urlGP4MbRKKAlfcIDQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: ch4BMP8YyDTrZxcPAH_2jOVrvZkbOfH6
X-Proofpoint-ORIG-GUID: ch4BMP8YyDTrZxcPAH_2jOVrvZkbOfH6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwOSBTYWx0ZWRfX9dvju5J+C7wZ
 f8QVLce1rXklFZYvNHThGhGWoS++hRR/JQ55i7Y4ZpLLDjoPsd10f+ibh1stPI6odzt+/Bjufl+
 jAfu6Y5KqtWZJC6H3vsJG8aOMAjKSBI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwOSBTYWx0ZWRfX3aHHxkKCJ2iX
 1unZ2PlNQcTIjhTZdOamh9fPfeEcSBMp2Ih3whcT+yBpBG6q+j10mvpYn80ctHbklBD2ZcsFv7b
 SNTLNaCkv721a23HHjtS3ACKzCU7kh06wMsBm+TQSWMock0G3LwL7+ZyQ0W/hKwffF8rrrjUkg1
 wAgcgPTJdSrKixVm3Y0LkJ3av6yvQY2jcGSEUvAvCWu5bbVy2/C+IZmldY1nTTaSv4JYBoBx7Zb
 owuiPqeaOPSagrOGgXlUV8/4a8ysnNCpFKlzNp4/0mdDXZNEYsxlbuvbPdscRb7cp2Ea52dwgwk
 jROGGh2ktEna4EOUPN1UuExUGs02dKb4mQbYRFvA211Glk3pLVqk7K5ym/0Tsdg3kG28dd3siR/
 2fwtAYIy/CC8zfXcNmj8fFEc3vVK00vWzF7RpAN5sbtFUmDec67F9eTIbzol2wGpdjqpgGZD+MQ
 pfRyibRBS3mGlvlYUnA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020009
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_182308_731077_A2DEFC51 
X-CRM114-Status: GOOD (  10.54  )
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



On 12/2/2026 1:25 AM, Karthikeyan Periyasamy wrote:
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


