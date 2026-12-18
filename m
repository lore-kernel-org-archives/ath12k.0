Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C01606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 10:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oREEtDwQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lbApF6cR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WRKSN+2x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=otveTFf3V5HfObkXw/mGUuzuuoqea9ezaMuywzBgxjg=; b=oREEtDwQjiveZy
	fcqlBkaSSvKWY1wJjMtEiQokrgEZnUi+AJme8TCaGKrUrLdirv7J0CPjVKOI6qLuhoKiz3afFBZuB
	tMQcM6/w/tl/fyT8WN3SU589EoWIybTJ698gVrxT9rKgVhmEahW2YNhjuAWxP9nByUaUBM0QKTSCb
	ovaDR6mP5XD/M1QEA3sLF/Gj/RIEb74bZHlnTIDTUtzh1X2XTWEJc51lbT1UKbCJ9cNAZG4nX5Fli
	m5CoH511nMFdoOZELj5RPpdMxJCyB7S1bolKYDnEe2zliTDm2oNaxkmZ+ErK1l9wNrj44fxpW0hSx
	Wm1sU6Iy2LHIGfm3rvmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV6G-000000021Ek-34qC;
	Fri, 18 Dec 2026 10:22:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV6D-000000021E3-2jVY
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 10:22:07 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PsO32852075
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 10:22:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	otveTFf3V5HfObkXw/mGUuzuuoqea9ezaMuywzBgxjg=; b=lbApF6cRgr5eR9Zk
	6fRhQS5GS6195OpX9X95RfmrYVRlKwOUwkMp+9+5oV3BJUhlqhxRZ1AJUhE8rKaS
	TBd7Q0KKUiHmMn9lOojjlS3m1D9uYx21pldFbSYb179DoadrR6nISC1oPLODOut2
	72tgi2fSfGLOLdu5n7kZi1nLNc63XT8kJiNfYyBRaMYtt8+0AeZtrZnzbXwqDiHF
	SLx/1YDDg8bsdsyXCvo4yuZTodb7KmlpYAB13yiZXacPqUIWeGNoTxBLZATpiKwH
	5ZRbxolivPSO+yix2nqT3GQQH/7gMa/pVqHtFqYPt//mrpOuFtXQo534yOpvip7h
	4rD0Rw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8xw8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 10:22:04 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2076669eec.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 02:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589324; x=1798194124; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=otveTFf3V5HfObkXw/mGUuzuuoqea9ezaMuywzBgxjg=;
        b=WRKSN+2x4gDjfV5gEsRdiZCXZWCstpM4wJReW7Od7YVzfT+j1RShzZyWM3jxrg5ViI
         pGROTye8yeqzkFFt5d9XKH7Egf7OOEIbfqRYj/JZnP7nsgOcZ/I+myoGzfOMYwYwlROp
         iw42Q9/ftFH6SKvlY0XXxBhe30du5Z/O6D8oIIC+WFlLFFcDa9OzNa69vbmPW8gP9fYt
         Z0hC1wsYZzBWZ/ZD2bxYKkSTXfxOIuMMc6cdWGkuBqWMgRmdvWsw/9+vLJlecBtuG6P9
         6gJ1E3zuoD2sCjCS4wOwUQ70t00j9ZTeeipB9husKvZn5iskd+eQ4kXAmp4kWSR0W1xN
         ADmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589324; x=1798194124;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=otveTFf3V5HfObkXw/mGUuzuuoqea9ezaMuywzBgxjg=;
        b=WAHdCLO/BQAkOu+NfV6CofZnN4xbD+ZArJZW37XWte7/dsBtE6vq+8Qrm36zRHauoQ
         YcvCWz32T/fPpB9cVKMku/VjWwv5miaKMr/F6T8jAqktfKXfKtlbHrywxMcfUafXJLFx
         kmQopRLxpbla1VZ8nqt9qxTK6Jgz1BY4KXQV/iuWskLGEFmVa18KkeXOEeFDKdKL0oOA
         UvYsg6iiNslu3dp1FnhC9C5n7xcYk6cpiKtntVNGSrcyhiIwhmIAQypW99T6UpWLZlU0
         XLZe4Y9zy/U0IdhY52x06XvIma3TlOgadn322YalX0ZGPb8tmkYTSa1bkKvKcELNUGyo
         2UwQ==
X-Forwarded-Encrypted: i=1; AL+hErHI2VDvcMcGVKb56QGxsDyXWj/1nQLBPY39xAo7MQUf5lKIEiCc38KY4xMYvwrl0XG9iod4hQQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHFlFa5TbWT2tVZ/9QEIucQs00zXu6Qu6N8RFHc9U4rbfIcu2lh
	FH5au4fj/QsZqfwsT9MNPVro+6BNB6hqq4yMAENTnEP+34LMcIvFSJOf87FR5RL4R//jtSBhY0C
	pqhRkM5gri6lL2+PYuzUFnUSnrfFXCSXJ1KgZplDqICjA+3UuiJfMIerT+GmQweEP
X-Gm-Gg: AZFdTZe8JBKPivHrUkH3lXCNNsqfapBlfUcF8hb5WlEMETNtH9UT93OQg5xzihAfvKO
	LXIqoaFGQfBihr6lmqBdaUNuT1U/7qt26erF152ayo7cDTHc8Sd0ugacMhq8TsXqeS129LfpTJZ
	yWv0UIokIJ511CrbzgKTRaiIkNcBJhZkcKcA13eSL+HRbyVTBnFMJ/IqMuqRQ9LCWQP+luN2WZH
	l2TTSVSePoJQQPQpfdGfTE4Ei+Y537uWi1TAYn+87AiWxKFXZI8QrxyjxQvUx+0o5BVnSkGHcM1
	XcwjSg4DXvpoeEku3qFfEOdVqMoPoowdbvOLZWgfL1lz3psv3vyS6aQzIu7jEvqv45W+f5jRrzA
	FI7sZcXOgIoi8zUnTqikeWwHNtKJemNax18kVE8G0ocD7QhFZtAHMCchD3LU4rcntaR6pR3+hMP
	zshdAAqRC+igVbN+VD7/+NYAZP4uTViV9V
X-Received: by 2002:a05:7300:748e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38a84d90922mr1985260eec.24.1797589323574;
        Fri, 18 Dec 2026 02:22:03 -0800 (PST)
X-Received: by 2002:a05:7300:748e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38a84d90922mr1985228eec.24.1797589322941;
        Fri, 18 Dec 2026 02:22:02 -0800 (PST)
Received: from [10.209.173.133] ([171.79.55.191])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm33921200eec.24.2026.12.18.02.22.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:22:02 -0800 (PST)
Message-ID: <e5b931f6-b641-47e0-90b4-84fee2612d53@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:51:58 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next 0/9] wifi: ath12k: prepare DP and HAL for
 multiple hardware generations
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: NxjSI95nw4pR8PD6AH25iVZ102EDQ45O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX1Zu3tKGET89/
 STC160KqO7aDuIJ83kIuMw9DC3GxeDvxQSU+FA0oH2PnqorKnDRe3XWUcv+xhefQ9vn70wX00BR
 5uiJtDPrth7XYRjFV9Wo+zy8VCyWqmM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX+bVVaBazc5kY
 9KfK+u90lYkco1O2uXyYVkyRhafLQhoGdH19YU0ymo58NZJun9S1mxoE14M4qRJFv1oamGXlfA8
 XA6QpOiL9HYLbDLtV4PQadFYBCrX2nJiEyVliN+oBMlgGW++W6CgIA+zFIYXPN0h4W1D+Hy8+Xv
 ElNfla07WOhIXQDYVTXXGVemio2SOQkSImTUKnZy7lJvPtCqbryR40ZmQvH6y1LNITTZKKBr/1D
 SNJSAG6VbRV60axY5TUB58zv5dRU6Jf14HoeMLSWQSUgb+2HMzhx24FfNGMcfTvxhRkIDRSG91Q
 pdAR5W+2FtdmlXREB80OMIvo+hEZjvr/1rWIGrLzxOKa0oQONhIueN/q53tZtc4jzKyIc0f3l0P
 fDl0M06CrZhvnWnky3K1XCp8VKkKb32pXNRNYYGJW5b9X1ak5vDOZ2NDDxm8A504ymT/EeFtubP
 H4qo6u/5lEqvsY/aVgA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25094c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=REBnXfFiq9avrh8fUZwCrA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0oyIQcGdEDZZGKGMnUYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: NxjSI95nw4pR8PD6AH25iVZ102EDQ45O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_022205_844397_3B2C99E5 
X-CRM114-Status: GOOD (  17.55  )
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



On 18-12-2026 12:28, P Praneesh wrote:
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

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

