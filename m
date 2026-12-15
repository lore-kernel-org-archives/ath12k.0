Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F8D606A697
	for <ath12k@archiver.kernel.org>; Tue, 15 Dec 2026 06:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pP67dieb;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HHySuD9C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YzZFR/Ya
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=73TqZK9loBXKymHWRYe3WFiu75mC/+IthKt56yM+geE=; b=pP67diebnToyhb
	cvMDaUHnI7iNg2hXmzcInvrnz2xQzF5xUWHxrrdBFMd5iOS6zuVY4zXrGS3auUTzju+fJButhGldW
	AoMRHaag+5ETH3MqYeQ+iQtXRPnL4o/JYbLnp3GZ+tN43KaOBS52Neg32IBfICj46cXyBulS6Gkif
	YbrMlGqFE/BouAqJoLJOHic2uM3r+yq4zdMAiVKFIq3h3M7dKIeKajuh/zleZ+HBmRvGVUWnBHOLb
	PLzGCwjB1S3qCi7p6YANENBNyN0hM/NvdBlCHK/rMsjK0SL13FrhWgmUSb3pnPoBYFCJWDKO0zjvg
	ZtWoCWgowvVwnG1s2ygw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMET-00000009jrm-0IL0;
	Tue, 15 Dec 2026 06:41:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMEQ-00000009jrS-1Awh
	for ath12k@lists.infradead.org;
	Tue, 15 Dec 2026 06:41:52 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53FG4144709
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 06:41:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	73TqZK9loBXKymHWRYe3WFiu75mC/+IthKt56yM+geE=; b=HHySuD9CyNYz/uWV
	p+Mam5wix2u+27+/P7HxO2XG8YoGuUv+F+IMH/0aHjo1zLcfdgG26DX0oNTiiKDh
	pVg8KDf0JQGR7nlS/xM4O3BhuPeI5yp3YBQuIj1W/LWcR4mxENlXLBrJ/byvaOhC
	JhCz0vohUL0g3jPyQj1sMwURkgg/mGY2hoTF1nH7pV8JOXDjkDtl1JQMcT3sFmwl
	s6YaUMjMsFXIor6PeBI5WErqVyO4WYh6vSGSCoTj5MecmBa3TQuwOTIRJ7pViOs2
	+Q4FSgax+HuNWmW4p7iRQTGJ5P7LjWOQxkxP5KfYdoinkEbye1CDBr3i4z7zODSF
	gCsVcQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgadv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 06:41:48 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso384494a91.0
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 22:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797316908; x=1797921708; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=73TqZK9loBXKymHWRYe3WFiu75mC/+IthKt56yM+geE=;
        b=YzZFR/YasK3Jh1E6gdGz2duET/EwfYzP1EhVLgImWP7Zj4UYTcdM6xPornVxKc1wKh
         7KWswt6L3LYe7e8kQxmYO+tpceBNy//Yv4X15xr6A9gv95HV/6JYMGdkpTxh7Y9ZMUie
         ryo2lewpfxfX8P2ZYKLahOQOBHZeYZpBOjiCKmS4t550lpfAZ5Am8tDgS/TMM5t23jbl
         1waeqz9DnwfAFgaIdkotkTqM0bpoYZw4Vug3PPxktETC8lXci6fc9ALTUGcvN0fX4gJi
         iaCdKI9zx+WnE8V2J0RVywd+RWU1iyE1ee7dLocPIO5yPcadpVp+Sit3YN8dEqAM/333
         aC6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797316908; x=1797921708;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=73TqZK9loBXKymHWRYe3WFiu75mC/+IthKt56yM+geE=;
        b=bzNgE7l79SQWP98lCiEvTVgs9WrhXjy1C9RPlfHJCa5wzNODOHdgF2/Ky/y34fbFJG
         bAE8UG3qSegAj5taNmcZM26C7YBpUi8Gvy20OPl2N9yKzgZzg2AfnKGTdnwZ9zAPNGo+
         FJqdlE53cp+6/xJF5S+5+swqqfdC9rZuSR/O0Vcm1pPB+YgVufyfh0WUIVUcCfKUS211
         GUKkPyz3E8ivQfTrWMCivYzUuETi+96UeecpBSygGmeQ9iyxEyvV+bxu83WmxtPdnZwZ
         vrjcFYaGBq7U/rTtlaIjJuAkpKkrQz+39p/tIJ9hRRHUwpASW5h/3GVyHOrzZemSRayt
         G8Cw==
X-Forwarded-Encrypted: i=1; AL+hErEUG2CdB72EP/v1DqQNmDhT7bwrjQE1qMBWWsYhP7Sph49os4axJFfB+1GTJUC0MZhmBAz5b/U=@lists.infradead.org
X-Gm-Message-State: AB4q+uHMO3OL5WcThncv6wlLPMmg2+1lbstz9pdU+o2hNoDRuQM4p4NQ
	85+/S0gnyAoFtLo4Uu00TKhLPICUr9VSy9Fh5d36mSvAar1eBYi5onARpo2shk2bYk6wT3K4ZuB
	S9HB5JTyOOJ3GoKZau7kjB62N3Ywa/ctPsAIKIpDq/p1WhfKCemN6kfPvRkqv2MJk
X-Gm-Gg: AZFdTZececTYUPbcT4C8AWNSC3ZMVM9ieogScPr3q2HKZynggrGWW8Ow8z+XhHG+R6Y
	afpdM+kFMCiWVk+am5J9Jq9b1a2livx21093bKwQfm2rIr5U01VnC1i/upsAF18wcWRhhWErmxR
	Kvitp25uUE+18/6p6wu1FImgWEBbsc5FLR9VXsEtI9+UbgigAk9NVnYs+QXm0nFh+N0Yhtnslf6
	2aTvYCFI2hJIqk24DcCK6G056SDKSryt+Zlg5v1TEpY2aChprgHzmLSs5ENJmh4SHvxvsVUyouw
	4yszSc09d9rQCCBPJZqMg6STyEWTWr8+ul2AvNJtgceZyuAaU0WIyvUkRCeG+LgFAZzyj5lM3Fq
	nysKP+rsfErI+MKtB2eLJ7WsXaf9YBeQxGxsrKyIE+FmNBfHUZoGWbPrKToMG6dj033J407vCrj
	cfBiG/GeBw9EL/JXjmCq+blq5AZT6lVkPu
X-Received: by 2002:a17:90b:5903:b0:3b4:d312:8fb4 with SMTP id 98e67ed59e1d1-3b9313be383mr1250325a91.43.1797316907746;
        Mon, 14 Dec 2026 22:41:47 -0800 (PST)
X-Received: by 2002:a17:90b:5903:b0:3b4:d312:8fb4 with SMTP id 98e67ed59e1d1-3b9313be383mr1250314a91.43.1797316907213;
        Mon, 14 Dec 2026 22:41:47 -0800 (PST)
Received: from [10.133.33.72] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm866550b3a.4.2026.12.14.22.41.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 22:41:46 -0800 (PST)
Message-ID: <70fac8df-9248-47e6-9d0a-ec40b0e72fdc@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:41:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next 0/4] wifi: ath12k: fix DP and MLO initialization
 error paths
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: KL4dyM87S4lbuoUBea7g3Qt5oYskV6uM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNiBTYWx0ZWRfXwfD/nyF1hAdE
 d3soc+76mf+NeTrdUQ7Emk12F4ObEkxYm4BXTiLubm2VXgT8KbLNy+H1V9WnIR4g2GrjcFgsfOm
 iAbOLtE3SZvok9k+Q3z5tmNwlNa6fm+OksJNx4tq9tQaaLli6pR/pi3wkrMZYYICnIuKSg4QUOF
 X0W5TtHoGCT5Nn0TvRKCuSuiXjFSRDmuzPpYd/Y2YDglBZjbnXrzhfICRZlebArdILvN7+IshBo
 3Pme/jgP0neBsRABdZlwHcVtEmtL96weT8Neb9h0gv1456DzsjA6/Y6s1eDyaQcAUZj5mmaiIg6
 oF0AD0/uwP3bBqGneWnnLxCOYn5TWc/Z47oPV8liLOLRR+gqhxPSuWybqek7nSKu6J90M2X9WpK
 v25pGRNhnZFGO3Jlzvr7DU7mXtsAjnYeIIZhOhahqlroUY+Us3YDh2D5a/0FBedDWg/Kuk+C2kL
 C9qMs7elgUMg0KRZkFA==
X-Proofpoint-ORIG-GUID: KL4dyM87S4lbuoUBea7g3Qt5oYskV6uM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNiBTYWx0ZWRfX1Ofa0jSYti0K
 t2S9mzweWgh4d88GUMvqajc47wcLgK291TebOKv2enlYyfPvZ7u0sYykwekdMk2XNTG5gg/r0zg
 sgOhyv+yx8Ui1oi1TlykK49v5+ny47w=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20e12c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=uNjrExhmF25XV3HYX-EA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_224150_445244_95675FB0 
X-CRM114-Status: GOOD (  10.56  )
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



On 12/15/2026 1:03 AM, P Praneesh wrote:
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
>   wifi: ath12k: fail RX setup when no buffers are replenished
>   wifi: ath12k: simplify WBM link descriptor helpers
>   wifi: ath12k: separate WBM idle ring cleanup from link descriptors
>   wifi: ath12k: fix MLO setup failure unwind
> 
>  drivers/net/wireless/ath/ath12k/dp.c    | 36 +++++++++++++------------
>  drivers/net/wireless/ath/ath12k/dp.h    |  6 ++---
>  drivers/net/wireless/ath/ath12k/dp_rx.c |  6 ++++-
>  drivers/net/wireless/ath/ath12k/mac.c   | 13 ++++-----
>  4 files changed, 33 insertions(+), 28 deletions(-)
> 
> 
> base-commit: 08b74cea6b1234f1bd23f02424322b2c23ea2bcf

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

