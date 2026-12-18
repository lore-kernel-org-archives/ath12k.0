Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05068606A32E
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 10:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I65WcTMy;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q/ArAY5k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZCyB3tE4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jxmbW910edxqcpJuQKUG9vbc4Ukagbb6jQmpYHWuJAo=; b=I65WcTMyzVdnLl
	gbWzBqQLAWvcy/4Nwocs0SLUYQ1d1nL/EHQYCvJU86DxT/+0VU7keleACo1h09hwAFoyluFPDgx/E
	Pkwu4LVgJ1GgvraCAuzxiqAZ0ZqktNsupmEvJCap44IRNbcxRFk9sBNIwMq+HdO2IO0jPu4zoV8wE
	1WwFPBnDvtJOcNWKDwuoC570N/hiXxPJ64Q0mxmV+R2/D+Lm9uLZQtevfjbsuT5/CbTK31xk/chYv
	PtFjaYnTiyTL2xM3eSWm/vXX6gcwJMxch2ijiuWzPWqYPRPErU+4673gaURW/KgZ0UTR8iyBrt7Ev
	bfYGFBNqlm5vgIgeyjNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVBd-000000022Dd-0Q5L;
	Fri, 18 Dec 2026 10:27:41 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVBV-000000022Cs-3pgC
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 10:27:35 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7vM3189185
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 10:27:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jxmbW910edxqcpJuQKUG9vbc4Ukagbb6jQmpYHWuJAo=; b=Q/ArAY5kC50pVASV
	6Ebq79416FD8Xf7T5lj+/QlhvbSye4lyPbybPcOxe4VzJEvw1KoV/zZIRrB3iqn4
	vSHKpDcKs6UajwXUrmNFOftC6HorEUefXXLCeVdwvjs2ZJ/qi/a2FXR2VIUbN961
	Av0dVEHziThuTvqIuYiPJn8p+AXrQdvcc0RUY+JjCUXMPyp6/VLjtI6sdELmWtCC
	FL0jRlXjqM5KGP4g5pQkMH2BCjlFOe3O5Ml3xZ6Canat5PYauRp1GMwIPQoVGEvj
	0lhJ6p0KLauArbmloru3UxGWTvNX0LJApWpguzIYzSrnM3xNBIFh/j/Hhg1Rur0o
	c6oqUQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313rvw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 10:27:32 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b958aea9f9so632939a91.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 02:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589651; x=1798194451; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxmbW910edxqcpJuQKUG9vbc4Ukagbb6jQmpYHWuJAo=;
        b=ZCyB3tE4TkqAZw6HW3GvLMtrGn3XondCz9w5KYDRW0nLZ4CIcsRl6BwNMsxnjEOX2V
         m7XRIXeXftQrn7psKZvH8dHICdD2EMpZDwDhhYtTj/QuSMBbZFmaUeoX/ASywBm9GPIj
         m4Z8mZocW0Z8IS/BHB8pj/gNCY2EffBbhATy+4NO9kpRYydelwjdDFTES4XOQn9AJVEL
         vnZmdxOtmm/b2f58vqwfasVj0rlcWD6Dg/Nwn5oQBb+F9MHD4m7y1K+jKwXjIBNiZvN+
         zCauO8kYQYiJFuVU2VHqp3YwYz6pkhtLC9yddM18unpT6EelvEjoOXJOCPuVC4M0+fjz
         NUeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589651; x=1798194451;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxmbW910edxqcpJuQKUG9vbc4Ukagbb6jQmpYHWuJAo=;
        b=KcztJoPrhOckxF9iYiSqRf1VNbxKv4S4SckXxIMmH2bSlKsGayBk5nRCr/lzjMLx0c
         4jR753hzd31nfyVb7qWLGgwD/7Wx5dfTNLqAn2anbOjh2EKRFcXqOLu5tf6aOpR5Zy/V
         ImuYOYPHSjBNDU+YBAGl0RxWhyp5H4zU7K5FD0tkP06DodEteMTrUGSGXln9X1K7gAOi
         1qYIPHJurIRf4nIKf3/NY06n+axXIwM7Sq6knECNNtme/SzTB9bPRSCE4EXJYhUiZ8Iv
         0tQ2EfGfyUA622hfk/zEWALDxy/RHkRsJ5430LUIF37Xop+6ija3sSOwE3lu+eZS5LPn
         583w==
X-Forwarded-Encrypted: i=1; AL+hErEu+zrlEW6vYiYXW1QWNOenT5joYwohdwaCDvBi7Hp0RKutCeqVHKUkWPDlt04scSSmVyNFvac=@lists.infradead.org
X-Gm-Message-State: AB4q+uGpyorWVocX8QZBCUlH7C0pXWZchIMSvr8AaINJZIb+e5mp55iR
	autjOo6BGgcekVaHUCGKdjpYp+j+QuyUhsGSZ52ZFnpHHDSvDRCyJS2sbvHCRix9fscIgyFs2DD
	fj7Ju8FxXORjciX0ToM7AwX+mqWRqvVJlq/7EAvvOpLPqoghF5yP1tWt/8Lsh5Hk9
X-Gm-Gg: AZFdTZdnVktWYG/jlhGkNFblZ0kWQIYWm6fUWPv08wqdnGQc4RIAVD5TVxLIqNjYryf
	4Erl0PYX3PWbGKJqD7u7euNfUw/k2pn83MZ+Dh8ZpM3ACIRO9kOcxpfuAwCH/5oqqZqmKxD8sBW
	zaMO8QbNjUve0TDJOPpyGhX97huJ5OSM0Vr0n1iZ1E1Zqv40VX3xrKxah6/prz+C+Vs5698mjrh
	bUoj2+34yuF0I0wHzho05JwfawNn3o4yI0v0eHGaO/BluKLGk4oyl5WlC5dstz0EuU97qhf7pfw
	ECQSuaKTA7P5ZTFK/LnQtHHn7aUvm6UqiZK9nDaOPIG7J5pSPkMb0iPSl0oOdUwNtTicBiGzxZj
	0uE/oigaB2GCwrPLqZhwR2ztwuiYjM1DDgo/Dns2KoyxgBP7txAXGv+82G1yeOXWW17TrP5sq7G
	3AoCGV7Vn/NYht2libKrWhk4xPMwTOK03oVKjvRRi6V/k1
X-Received: by 2002:a17:90b:4d0b:b0:3b8:da5d:a0b7 with SMTP id 98e67ed59e1d1-3b95e58cc7bmr3867934a91.20.1797589651444;
        Fri, 18 Dec 2026 02:27:31 -0800 (PST)
X-Received: by 2002:a17:90b:4d0b:b0:3b8:da5d:a0b7 with SMTP id 98e67ed59e1d1-3b95e58cc7bmr3867913a91.20.1797589650856;
        Fri, 18 Dec 2026 02:27:30 -0800 (PST)
Received: from [10.133.33.154] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm10841035b3a.28.2026.12.18.02.27.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:27:30 -0800 (PST)
Message-ID: <76d6f8ce-520f-4ee0-a79c-f64a2149f29e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:27:27 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next 0/9] wifi: ath12k: prepare DP and HAL for
 multiple hardware generations
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX76fHnLcrzavD
 y6utia72gijC/WN/CWoAXZU/GbOxx5KEKDxAic65ra5hfZ+j524OZRdi6nDr1OQCgZa60Zbco3H
 1VQNaoEEOFN0jWu5mBhPm/ZNzbrdAng=
X-Proofpoint-GUID: yqFCxE20VG6p2NJPM3N2TqFAucSfIoDR
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b250a94 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0oyIQcGdEDZZGKGMnUYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXx00Kx6fBqI6B
 w2XBlGfILf1pMnOC/NJMHJBR188miOUnFBsnUW4DudNnI2JGmOapoYBfJmB3YKQTTY6tVL8Eg5D
 yMVu+O8THyy2amB+uDZ+qCXJy8VsFNhaTwBGR3a9tWpfbxnybV3utb/gdjbP67KXZh0Zs84S+eB
 fKEWVqVnJJbnxlGSDRtt3mtHN8O98LoZul9Wl5OByPipGan6Wo2HstA8aJIylGvYWvmLu9HQXli
 ELJr0tufw1saOz/Pdon0R5v0qzXg0uNbMLYNKJFOieYfx4B24nMb4t3ymn26Iguyz5341BRppYQ
 WHJDuu9RdTEznMIOpMalT/BQS/sA79djcDUtZkx1PcPoq55E1and0Rhi24rQumnZIxzDm6rrcBN
 L9XIQTHk+ELVjIBFPe+1dmGFANaPLb/cJRkmhd2B3wXy9LFJZ89Crqu/JzdjSVhHZEsvdVNskmZ
 uzSLCLxnV+bMRuAuyrg==
X-Proofpoint-ORIG-GUID: yqFCxE20VG6p2NJPM3N2TqFAucSfIoDR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_022734_104922_62A1EB0A 
X-CRM114-Status: GOOD (  17.18  )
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



On 12/18/2026 2:58 PM, P Praneesh wrote:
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
>   wifi: ath12k: free SRNG allocation on setup failure
>   wifi: ath12k: move RBM computation into the hardware layer
>   wifi: ath12k: make link descriptor geometry configurable per chipset
>   wifi: ath12k: move REO hash routing configuration to arch-specific
>     code
>   wifi: ath12k: rename TCL to completion ring mapping
>   wifi: ath12k: move DP device setup and teardown to arch ops
>   wifi: ath12k: abstract pdev lifecycle behind arch ops
>   wifi: ath12k: align DP MLO initialization with hardware group startup
>   wifi: ath12k: allocate DP hardware-group storage in common code
> 
>  drivers/net/wireless/ath/ath12k/ahb.c         |   2 +-
>  drivers/net/wireless/ath/ath12k/core.c        | 100 +++--
>  drivers/net/wireless/ath/ath12k/core.h        |   5 +-
>  drivers/net/wireless/ath/ath12k/dbring.c      |   2 +-
>  drivers/net/wireless/ath/ath12k/dp.c          | 351 ++++++------------
>  drivers/net/wireless/ath/ath12k/dp.h          |  37 +-
>  drivers/net/wireless/ath/ath12k/dp_htt.c      |   1 +
>  drivers/net/wireless/ath/ath12k/dp_mon.c      |   4 +-
>  drivers/net/wireless/ath/ath12k/dp_rx.c       | 156 ++------
>  drivers/net/wireless/ath/ath12k/dp_rx.h       |   8 +-
>  drivers/net/wireless/ath/ath12k/hal.c         |  28 +-
>  drivers/net/wireless/ath/ath12k/hal.h         |  83 ++---
>  drivers/net/wireless/ath/ath12k/wifi7/dp.c    | 311 +++++++++++++++-
>  .../net/wireless/ath/ath12k/wifi7/dp_mon.c    |  12 +-
>  drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  85 ++++-
>  drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h |   1 +
>  drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c |   2 +-
>  drivers/net/wireless/ath/ath12k/wifi7/hal.c   |  29 +-
>  drivers/net/wireless/ath/ath12k/wifi7/hal.h   |  14 +-
>  .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |   1 -
>  .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  25 +-
>  .../wireless/ath/ath12k/wifi7/hal_qcn9274.h   |  23 +-
>  .../net/wireless/ath/ath12k/wifi7/hal_rx.c    |  22 +-
>  .../net/wireless/ath/ath12k/wifi7/hal_rx.h    |  36 +-
>  .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  17 +-
>  .../wireless/ath/ath12k/wifi7/hal_wcn7850.h   |  21 +-
>  26 files changed, 824 insertions(+), 552 deletions(-)
> 
> 
> base-commit: b23861d78e950564e593b39a42cfded93d87a1b1
> prerequisite-patch-id: 78cf2e7fa803392d898f05fc2a8cf867dcdfa4e1
> 

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>


