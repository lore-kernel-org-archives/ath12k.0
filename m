Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51653606A32E
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 09:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gitdArQs;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EqFdE6OI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QVfEwvEt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I+L35gjOinYSmN4ED4ZJZIXyNWKlDa6qUpUSv3aF9DY=; b=gitdArQseW4gdy
	nqXdV9/+MqLbz/mdtVGHVaywyPTqdOlDv5KaBp+Iw+9B3aySXQxPyk2Bkcf/8Ie0pWmLoN04FsBQy
	+j1qiFpAh08YE8c5pOUb7Iyny/se+YKofzl7B1J9KvlI90zvrMqva7p00ImPJDOaSufKDuqOxOAfd
	3itJFmg1bS1vlOL19Tz5+/I/uOCHHmWsmFEg8X8h3ujGYOwxxQ3t85Y9HbgGozquVvGd2G+wfGT8c
	ta5C+yFwJ91Cnk0dnqKtV0s/5sOHdCWDI1+b/M++25asMiK1UjAKZLjcoS2gBxrLDwVoaitMhAsuK
	5oXVnyAN/RktXGGaOKdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUei-00000001tkl-0FlQ;
	Fri, 18 Dec 2026 09:53:40 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUeb-00000001tjq-2wuW
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 09:53:38 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PrnR3124948
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 09:53:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I+L35gjOinYSmN4ED4ZJZIXyNWKlDa6qUpUSv3aF9DY=; b=EqFdE6OIQzY+Em6Q
	puC19UODA7ajpsAeRDXBbhktWBwwyMRtP68rq9vqtSoAfNjtE6yZ1vJaEpX+uaC9
	o1hhjdSnUQ26tBUUguCBSEYtQpoD4IkmUD1nDn03heDRcBbaEzLWXhD1qJJtJRQd
	TZXjxYWb1X0R3TvS771FtJc9PIfvb4flBRILmYXHh9MtFu1LcP4/5zvd02/JI175
	1eOmBsRlmW6vEEn8+mn0AiyVzGeSk6KDGOn5KcX8OlAIClFdTEb1aPl2Yg3cEvQk
	RI1f4yRk2lh+eC+9LBbHtm+wn4QWwAGaILB65IbUhwYUoZg9fk02lFVlCbkz+LZc
	VlMr+Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8tgm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 09:53:32 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso1707035a91.2
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 01:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587612; x=1798192412; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I+L35gjOinYSmN4ED4ZJZIXyNWKlDa6qUpUSv3aF9DY=;
        b=QVfEwvEtBC2b7Hy+AzOkVKJSmlpFjVoi/NwF9PQMDi2ZdyqS4kZbtJq8ExoZi9hR7s
         4t8U3oKm2jWevLCMniu3qVSMvKOZpY41JlHG3K+X9KA2RNRtPSYI8WPpmYZhwyjc3Jjy
         gGQV7kWA7+Ck2ExnWLYjV2BAgq2QSDgEBMzzkva5eK4CSf+QOmV4yGUardxzLuorwaIM
         CIhHt8mp4ak1f+gttPAKyTaj6sB2GrjY8AIq55WA1bxQpLcdS/BeVoBNu4nuuzCoK2kW
         PKLUiakcj/0fVUpR4uvVleEdITKnvxMP2iiPzinGNCCFZm6m2pwv2qjQvfyKaHPDYeOw
         R9qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587612; x=1798192412;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I+L35gjOinYSmN4ED4ZJZIXyNWKlDa6qUpUSv3aF9DY=;
        b=SthoPKpsZexaN/vK6aLNZMWfa0w1AkywzC13ov7TxYQve6xLSE0e+frHUXP6VjrJ9U
         tpHVyeIVCt8P0H5AuTGyTY2QV9yalrdqvrHqyJqy2lrru8YClDiYT19D38HGBwxIg52s
         1qrTAdDTo8VzIHPDznrI5OE2Yb5sKZvkXKAHXNMtNea2HydIhvS5PxZRTbVvrqigH/sY
         hQgKw8P2ZgTY52bYo3qtiWdCdUuROx+KYX19/rq1RwE9VAU9pvxOxGLkIEKWufgriYHY
         uw32cGHHJaJgQKhQ6WoAumYjE7wTGem4qkev9zRWVxH7MH4QoMdrrCW8ulQDu3V7vaqf
         RVrQ==
X-Forwarded-Encrypted: i=1; AL+hErGteogJwgP6nr6glL+IntWFK5rzI/oZ6CfWYg08Oa9I+7XYM5kCw4nkAgFZ+JDBVqDME0QOgyo=@lists.infradead.org
X-Gm-Message-State: AB4q+uFv5zKfY1sLygxQOhS+cuV5yQTAQL8gEEphPfYuCW7AuRdyvW+q
	Y1pCyTMLN6xm5TuPJtFH5EfYDEnavRviZuZaszvGpNPYrCe/XUqSOjFyvsUcv2yZjxY1/3ODkBd
	pDW5mjHBqEuE2R6VpSqsHZa/QdKl3b7Jb5ht8sm/NBvPfqMwmizVOrk8nqkEPEqBm
X-Gm-Gg: AZFdTZdVQZXJGmQfRTWeffdzpLfYhrJqO9AhAtMXTXdtDfDeKeMj2Hz9QGY32FfULMC
	eaadqaPCyhN08BxOnb/WqYpM6/LFs0aJ8TWirO+N4y9aQAhemZ3JVR5JLnjL7VfZEhZ9FVr2vCX
	+i8vbU0DxPp/lmT0vvfKrZ4YFTSUYfoYvqyHLANCSsCP59XI+Mwdt2zBvpl5wkTiQOm/dNAOySH
	PjwDV7P1hIbS1j/N+ORsYCcNhz2Ywi5r/+wC9lQTad5IW3XGugbS0/ZQ+poPNJqutGKJF2BrjUT
	q8BIN8p/o/L3Ubx4lBiPb9vW5/5qxkV6IznJ3J7KKaGVNQP/XcHgJ1YPKhX3wsI28ULx8Yo8yuJ
	h9jngYfkyauhrJRKQ3oQnUdI0+eeGYCPtv3TO7vimXdmailLk243gS5wq8HnEVGk0pHqz/9mXCL
	Ap9iFNTqicdB1udSI8zgIZ+kuJeZ7Q
X-Received: by 2002:a17:90b:394b:b0:3b9:5e44:a69e with SMTP id 98e67ed59e1d1-3b97016c237mr3747785a91.26.1797587612206;
        Fri, 18 Dec 2026 01:53:32 -0800 (PST)
X-Received: by 2002:a17:90b:394b:b0:3b9:5e44:a69e with SMTP id 98e67ed59e1d1-3b97016c237mr3747767a91.26.1797587611586;
        Fri, 18 Dec 2026 01:53:31 -0800 (PST)
Received: from [10.152.204.133] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm21015749a91.1.2026.12.18.01.53.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:53:31 -0800 (PST)
Message-ID: <70754615-3fa5-43dd-b088-43b0bf270787@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:23:27 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: karthikeyan.periyasamy@oss.qualcomm.com, linux-wireless@vger.kernel.org
Subject: Re: [PATCH ath-next 0/9] wifi: ath12k: prepare DP and HAL for
 multiple hardware generations
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX/BoSB+525w19
 GChGx8HP9at8n1lSxc4FrPVzYXGSDwHC0IMffP4Pmb38IhLBUDJzbmAliBSuYXhem7CsYARbGh/
 27iOCgyOFK36fID23Pp+yX8nPmzKTYbLmN656MwxK8ONi+SV8MINi3auk3djB8uv3ORXD1oi2sO
 zgHJyaJV0A0iQ5pQvIZxmCAPFmrfTIoUhsPsnhYpBbQOx0fp7incG5hbExqpFtup9BQZ9Lu5ebk
 LVd+Q/910T1RFJNOAB9/CWaknhRpuNEIcNlEa/ciUZwp4FZ7UeTFOCaNsi/tklbmjL1KAvfi05h
 F84cyqmyQKAaS2nKHL72lMZU92C6/uCHOUV9v23DR5/DYL5aA4l8JpHdVrH/VoZ06A9wP6Ynzz8
 yf1kuwLUD5Sv3JZmK9GYFWYyA2LtcZIrk8y2oQdW0UP/VU/5qNvLhWA4hwGfij2JliI6QI1VTM5
 liqytgSon8KXxY4ge+Q==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b25029d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0oyIQcGdEDZZGKGMnUYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 151BScoMyXpxSdiCRu5bYeBJA0RY2mtc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX88HwmeoW3Knf
 9ZRZkQPM51n1epB/ZEK5SO9c3OlnUuRClQ/peC6qKLJGqMD8nO4iUIEBXbNopvkhKcvm+rgkSp9
 l3lBgyOx1sg8edlkJjh15Fvuj7jeMmk=
X-Proofpoint-GUID: 151BScoMyXpxSdiCRu5bYeBJA0RY2mtc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015333_746718_A635DD83 
X-CRM114-Status: GOOD (  18.24  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 12:28 PM, P Praneesh wrote:
> The common ath12k DP and HAL paths encode Wi-Fi 7 assumptions about
> RBM selection, descriptor geometry, REO routing and resource setup.
> Prepare these paths for QCN9575 (Wi-Fi 8) through chipset HAL parameters
> and architecture operations.
> 
> Make SRNG setup unwind its own DMA allocation on error. Existing callers
> already release the allocation through cleanup or device teardown; this
> establishes the failure contract used by the refactor.
> 
> Move RBM selection and REO hash-map computation into the Wi-Fi 7 HAL,
> make descriptor geometry configurable, and use completion-ring names
> for the TCL mapping.
> 
> Correct DSCP-to-TID table programming limits from 32 to 48 for QCN9274,
> 24 for IPQ5332 and 8 for WCN7850. These are functional corrections
> alongside the DP and HAL preparation.
> 
> Move Wi-Fi 7 device resources behind separate init and deinit operations.
> Keep peer tracking, REO command lists and pdev allocation in common code,
> and give Wi-Fi 7 ownership of its rings, tables and TX status buffers.
> Run architecture teardown before common cleanup. Route RX HTT setup
> and DP MLO initialization through architecture operations. Keep the
> partner RX cookie-conversion loop in the Wi-Fi 7 MLO operation and share
> the lower-level CMEM programming helper with common device initialization.
> 
> Run DP MLO initialization after MAC MLO setup and MLO-ready, and before
> mac80211 registration. Firmware does not require partner RX
> cookie-conversion mappings before MLO-ready.
> Preserve initialization during recovery to restore partner mappings.
> Keep the existing startup-failure cleanup: the caller stops the entire
> group and device teardown releases earlier successful initialization.
> Clarify this ownership in the error-path comment. Explicit DP MLO lifecycle
> restructuring is deferred to a separate patch following reviewer feedback.
> 
> Allocate and free DP hardware-group storage in common code. An optional
> architecture callback supplies the private storage size, defaulting to
> zero when absent. Use the cached group pointer in Wi-Fi 7 RX paths.
> Defer private group storage definitions to the Wi-Fi 8 implementation.
> 
> Depends-on: https://lore.kernel.org/linux-wireless/20261218061733.2138292-1-praneesh.p@oss.qualcomm.com/
> 
> This series is rebased on the master pending branch.
> 
> P Praneesh (9):
>    wifi: ath12k: free SRNG allocation on setup failure
>    wifi: ath12k: move RBM computation into the hardware layer
>    wifi: ath12k: make link descriptor geometry configurable per chipset
>    wifi: ath12k: move REO hash routing configuration to arch-specific
>      code
>    wifi: ath12k: rename TCL to completion ring mapping
>    wifi: ath12k: move DP device setup and teardown to arch ops
>    wifi: ath12k: abstract pdev lifecycle behind arch ops
>    wifi: ath12k: align DP MLO initialization with hardware group startup
>    wifi: ath12k: allocate DP hardware-group storage in common code
> 
>   drivers/net/wireless/ath/ath12k/ahb.c         |   2 +-
>   drivers/net/wireless/ath/ath12k/core.c        | 100 +++--
>   drivers/net/wireless/ath/ath12k/core.h        |   5 +-
>   drivers/net/wireless/ath/ath12k/dbring.c      |   2 +-
>   drivers/net/wireless/ath/ath12k/dp.c          | 351 ++++++------------
>   drivers/net/wireless/ath/ath12k/dp.h          |  37 +-
>   drivers/net/wireless/ath/ath12k/dp_htt.c      |   1 +
>   drivers/net/wireless/ath/ath12k/dp_mon.c      |   4 +-
>   drivers/net/wireless/ath/ath12k/dp_rx.c       | 156 ++------
>   drivers/net/wireless/ath/ath12k/dp_rx.h       |   8 +-
>   drivers/net/wireless/ath/ath12k/hal.c         |  28 +-
>   drivers/net/wireless/ath/ath12k/hal.h         |  83 ++---
>   drivers/net/wireless/ath/ath12k/wifi7/dp.c    | 311 +++++++++++++++-
>   .../net/wireless/ath/ath12k/wifi7/dp_mon.c    |  12 +-
>   drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  85 ++++-
>   drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h |   1 +
>   drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c |   2 +-
>   drivers/net/wireless/ath/ath12k/wifi7/hal.c   |  29 +-
>   drivers/net/wireless/ath/ath12k/wifi7/hal.h   |  14 +-
>   .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |   1 -
>   .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  25 +-
>   .../wireless/ath/ath12k/wifi7/hal_qcn9274.h   |  23 +-
>   .../net/wireless/ath/ath12k/wifi7/hal_rx.c    |  22 +-
>   .../net/wireless/ath/ath12k/wifi7/hal_rx.h    |  36 +-
>   .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  17 +-
>   .../wireless/ath/ath12k/wifi7/hal_wcn7850.h   |  21 +-
>   26 files changed, 824 insertions(+), 552 deletions(-)
> 
> 
> base-commit: b23861d78e950564e593b39a42cfded93d87a1b1
> prerequisite-patch-id: 78cf2e7fa803392d898f05fc2a8cf867dcdfa4e1

Reviewed-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

-- 
Karthikeyan Periyasamy
--
கார்த்திகேயன் பெரியசாமி


