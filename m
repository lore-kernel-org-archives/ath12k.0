Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9785606A680
	for <ath12k@archiver.kernel.org>; Thu, 17 Dec 2026 08:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bM+/dc24;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=INdhTdDd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GJWC7eGn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LtknnPfKw1aymKZQriryn24SK2yAFDTJbOluvpdryT4=; b=bM+/dc24BqGr+y
	iBWAHl2icHe2/9faDgbiIY+oME5tQNWISOXpdu+NVRqxB9OGdlX0cgkbObLiDR1OynpAFQakMvWJH
	jMtfm0BcU831KaOj8CSfEf4pSmCBajli/chrPsINGWvlmhnV5jCFJ3gFGskswWPd/pkGP58pjadR9
	z98D4fbOSzsL2lDFDqAw2INRZ3BBDmLsRflMKnzVbk3gOUseIfVza4tIPaUfDSciZ8qxRfpg2/G/i
	V//o1uY/bEJNSEe4n63hZ9W344dhGOpu+Mdu2tHbAvmdch2NnLJEuhz1aNwe2esLuak/9wyCvl2Kp
	lJ30OT643KLcjuavXnig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Gy-0000000G8hu-3Ksw;
	Thu, 17 Dec 2026 08:55:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7Gt-0000000G8hX-0Bnb
	for ath12k@lists.infradead.org;
	Thu, 17 Dec 2026 08:55:35 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2bo4071279
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 08:55:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LtknnPfKw1aymKZQriryn24SK2yAFDTJbOluvpdryT4=; b=INdhTdDd7dMygJ+H
	j2n7pZ6YuJuuEzeoIGQTTZqgvn/6sNpXf7+yp+ePc9D9idwwNbOZfVDr3aY0h4hO
	0IRdas3aekLK4l8/RIPv1int3Lw9zBioB9KSM0t5Pi+XbXmjTfJ9jpmHZfM/G3qC
	ylhUl03+5ItAOq2a5EkOh6/i/yafXtshfv+9ywJvsgmScIbPSYhI+GvZz1QjayYG
	sjaxw9iH6FRTM4HJcFVh68cRdg2gpSWhhx/gkElfZH5bCmyXGyXGc3oXkK8pMoZr
	iTuDWN1H3XrELVJ5fg+84UvicXtqVApYbc9ENU6yq8IhJuIadb6JKQL/lbSUCLZQ
	ray+kA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h45u9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 08:55:30 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so729539a91.1
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797497729; x=1798102529; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LtknnPfKw1aymKZQriryn24SK2yAFDTJbOluvpdryT4=;
        b=GJWC7eGnszPFq+4rqoeykG0zXlnlftvdT5O7kCF9zoolMuUu2OqOTI3QPf/Hm6hA11
         ERIhgABV4h/RBFQ1LeaaAKHap27ghYEzeRK9mdHQU13e2p3tYBYywparkCb3c1xVJgHt
         C9vX0sajKMIHWi+y/ayn6aYiYqRD4CI7N8xcS1WkmgFkZtEw/ZG0vO7H/3p2asfE6Rjx
         JUZODlAdkck10k1SqLeNbRe673Nez2Syn9gGRzOizY/UsdbdbfzCCh5cTXYJgvRu17IN
         LSo6ZwpHIgIAPuQz9bB04zNPyBjvi2aaPqw5Af1iL/dxcrGiAq/pKUpNlzV9RJwSomHW
         Ovhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497729; x=1798102529;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LtknnPfKw1aymKZQriryn24SK2yAFDTJbOluvpdryT4=;
        b=0u5LKK/fPazBo0eLDrtKUozFOJHrKYjJzv6GFJ4QWM3y+D2/By5BhAicFggIeytk5F
         b9ETlXLZUHVJPHRjc4qa9oLaCrp3v46mmjyN3hWybDx1Yjo4I9sHrNO9lZrJYYXMnlT7
         cJosn6ZTWnKFsw7KCjW8X2HlUl2eCPSAmGFPYcwVRZFpEEVPjKpGzylL8BbydbOFoFHB
         HH3ziO8StEdl8VI6jNmibEyyeaBHhbHS7fa5NXgismBPZ0wUp0xzi5xhAASS3GP63ka+
         68uJugHRWWFgLA9hFm2K9DSQFUttqfvR5X4Q7xnNQc2lW7guM7ynGFq/2n4tAp4Z3asE
         vnhA==
X-Forwarded-Encrypted: i=1; AL+hErFxPaJf0GfNfFDhNiBDUOAEBTeMOtzaRJ/ZCeBJLiea0K5L6tSn6Nsp/+O7AFw7dNvWyGNBoKU=@lists.infradead.org
X-Gm-Message-State: AB4q+uGZ+yiEL5wPT5Pf1CRR1rNvSE4mYdfZh8pV6KXfdPV2LzyJmZRR
	dRBRSZUFgQ2v7Dk21WSEO396gJes2O1Wm3ylDiOv1xu8tCqe0NHfmsVUFS0BosYMC4TQgqFmhAW
	JXox95GtsMlJwqtq+8bcvVSAs4ID3Adx8mKkgqpOIEKViqdKO+8qp2TsCNEgaQ+cW
X-Gm-Gg: AZFdTZcbXYIOINZ+q8JPICa1svAO+mb7a99pm/ZbF5cKzPiLUqWn34szDnR3lxGPlP0
	N6/+Zv0yk60NgvYVowafH2noEVYI4d4p/hjj6/T+BQI6HD9eeLsa+oq8ckSmsCh4DiiPJzOMMh4
	lWHdU0r5Qkz2g/1soxDLnoXA9evwsElAHR2yRRpQk7CVg5Y2iyOMYCK6pKtE2tojagfq5ED9Mfy
	Z+m9MON3n6aeUs7C1BvQ/0piX5GoDvp3KYC12J+N/AmtsOCtmWw4RbkJaSljpm8EACR4rJSOaUb
	huImcQ6pt2GZEOMmh1XPmO8/O5k3vGDpqa2kcPu60BuCqMYaJlL1PilKiUoqKnLsF7/u10fas7i
	PaenQwGhVO9rHA5ivz35oaiYmmfPoHkrsI0PBim7VYbk19SAF2QpRp50LtgiOo4L3rKTsnW4Bc+
	yQeiyZU+OWAdPIwJctRUqajV7PDptB
X-Received: by 2002:a17:90b:4d83:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b97001ea4dmr1068329a91.60.1797497729507;
        Thu, 17 Dec 2026 00:55:29 -0800 (PST)
X-Received: by 2002:a17:90b:4d83:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b97001ea4dmr1068305a91.60.1797497729004;
        Thu, 17 Dec 2026 00:55:29 -0800 (PST)
Received: from [10.152.204.133] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm9072278a91.10.2026.12.17.00.55.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 00:55:28 -0800 (PST)
Message-ID: <05d26cee-6410-4091-bc5f-963ea47cc732@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:25:25 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: karthikeyan.periyasamy@oss.qualcomm.com, linux-wireless@vger.kernel.org
Subject: Re: [PATCH ath-next 0/2] wifi: ath12k: fix DP setup and recovery
 error paths
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
References: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
In-Reply-To: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX7dR9FjZ2LtA0
 868JA65c8W4NZRGECqMHbYA8v8T0381gz9AjarKCyd0+OyMrwmg4+HIEV28KC0AxCNYLFMR3VfU
 btcCmCaowF2TYj/T2x26YKOn6G1zTIoTTNN0dIELCGCz2YbTMNVji6v1a9ydU2sM5wvPPyso0Fv
 LO5zgzB4XJbeAa4TkQN5w0yvL4TfngFQ9O8b4QTWD4pgUNPsJRd7gNEJeKorsEnNuOTgeqE284J
 03rfgwiMWRrsxmZV/iacB2f3G5HkWGwfcEsKgObuesAnapeLOCuwztaZG2eCtYyNaZyU7GRoZAE
 fheO8+lkLKtSW2sjjpbL0iRwjbooZ8tr2q5kW3ocNf72Ougsm4rQoiVTu/wjlsv5B5Fcl/IPbGQ
 9yfVW6kDeg9516aS+PwQIzA2w/7oyfgyZh0EK5zZvTKA/uVyMqPec1M0qeO27r51xRNa0Hm/TlO
 gaLOr41DRlnBmtTcoig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfX15KrSiBv8RZl
 fMVntquEXF6iGSRazdGB4fc1ikYIAZTmCuJZjsUWgas53CXD8nv+D96bOKMcCKNzQ6Lzx3Brad/
 D7J7T1WGerrQXN51Wy7EbZTXlYbHUuE=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23a382 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=y35XAQdJxAkfyxMN89kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: Kohu1FzEG3lJX1q-H7gxPNXj1Q_ujcRk
X-Proofpoint-GUID: Kohu1FzEG3lJX1q-H7gxPNXj1Q_ujcRk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_005532_050047_6BC1C714 
X-CRM114-Status: GOOD (  11.23  )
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



On 12/17/2026 12:48 AM, P Praneesh wrote:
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
> base-commit: 1336367a89c8868dd3c5c82cc44016ec5f4f4656

Reviewed-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

-- 
Karthikeyan Periyasamy
--
கார்த்திகேயன் பெரியசாமி


