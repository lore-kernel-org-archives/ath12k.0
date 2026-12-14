Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA360606A31D
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 09:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JUfvw3MV;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hqSWilhK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CLGbZ7mP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q6+by9dZZjl1apFD/9aern4pAnPahpVsQ7f01S42GQ8=; b=JUfvw3MVla8nTi
	5YqFQ/fM7mHfODkBOP7Cry3P3BEAiNROKnlj+HNLjTxvdbS0rubjzDZMj2s44hSz5Xmc40Eqn0WoS
	Q7iEVFGU7Lsk3KM/wUNWlvDDa1a8CDlpHGwTbj4VEB41xZ/yEhZqx1xIKl4lEoy2r9fQbIZtzVhz8
	GH+WUXkh6Aj4/kEcaqPwyOuwl+mbTUuXaTlkUD4/HqSRgla9xTR1P6OsI+ZR4MjXkcxOrwUXUYgj2
	GCCGOcyVh7BjOZNRUQPknLjcg3Y7TPrHvnMy7YqiWk9Cu1Hmpk0QgMTZo3HAPuIz2uofVZO8h+wFO
	K5D2Cnf1z/NJkHFNt3mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Oa-00000006vSE-3y5U;
	Mon, 14 Dec 2026 09:31:00 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2OY-00000006vQz-20jS
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 09:30:59 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V20U681389
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 09:30:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q6+by9dZZjl1apFD/9aern4pAnPahpVsQ7f01S42GQ8=; b=hqSWilhK58Vl/4+H
	LrmSRuH9psfHDcXgrDE2aY0nBA6svzySWNN53vweVqRuykR2XCy6aOWNyO8VOMaS
	PwrpM8sWVZ49r7+wcbNXStgQORBjhmaidBDdfe9qxzqg6WxRyQjG44CTB6YP4aOz
	Vr9XM4uusmguNErWbB8J6v+5w6yz/WebMIUU5b3vz49xmmJ+ogm6lDtFu59Iv7uF
	pU1luKnV3B3OZ9OXcJYjMJBBEcuaYFCQSegHufBL7SFoQeQsy2B4+EjGbgjgzvF4
	ySS+ifqDOo4vejbOmNdJ+91kKV7ZDSIIMGxicK6dyPD8aJikYscV8UpbHwgZ1Q9G
	n8cQOQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkwa20-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 09:30:56 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8dfc23cde93so2363552b3a.0
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 01:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797240656; x=1797845456; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6+by9dZZjl1apFD/9aern4pAnPahpVsQ7f01S42GQ8=;
        b=CLGbZ7mPmHE4dXFcoev1esc566mg/hG4L1Eb/koDkRE4dhiDg2KeaEfq52Id8pJdp3
         9UDXQ4dqbT5JkJQ+dp2/bBeyiIeSsd1Nu4SQyKYcfr6fYLYt5W5mvzR26wE936yqi3zb
         l1IAGyMNIOo9993YlpZIyyy9BRnhyR/5i+NJdx86uVaOldEBddYSArxgU7JXHXJ3EjEX
         cTUZUr4dJ5u5uMkHJgn4TH15KtdXiiF1DPFPUQnXNYH+12D1Qih2i83vYoPY07yfnUT1
         IUaVyY+MstQqhAsCJ3PYBruxcz9mr5QpHPNqZa9hOpdy9B/BaT05xWH0qBCUio7ZSpwV
         pdXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240656; x=1797845456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q6+by9dZZjl1apFD/9aern4pAnPahpVsQ7f01S42GQ8=;
        b=U4lD7Tjk259d0ENX/yso6q9nJ9PAOaJw2RwennR0C+loVbJIKgK1aicrb3UiR6G8XK
         ffqAM2UjoTLe4iIXB9X0sQ1Ajbebf0rNLk21qKG5oWukdMzePbLo3JtwqDHlsZOvpiPu
         haessZNLMgngAtF0D2FxRjMx3MpnscWfZ5v030FmaNpcMesEnCoOf7ztaXBZBbWyFf4o
         DsmHjqn8/cWM/nYG5OsIvbm8hDo/AytC3KLl/0B0kZs+8Mc5D3aaVNU8Twcx0n4eOzpv
         T8D8ZT+9h7kTbiUypRZfeJsCcecI84erZSwEmhqFB23zAcOwSi+X8edygDpn4x+7sh+w
         pjxw==
X-Gm-Message-State: AB4q+uFnl13JRs7NFxvW46owPGyEvjarPbrGGS9Xn0Y2RT3F5IjuXuyQ
	gbVUcCh9d1JCJzGFpn6CRkK1jhmiFTeT4MV5sOqAvtpBksDyw8Iyq31RAfoTJGndI+ve2iQu7ty
	ku2djaMmSqD5gLazi14FZzBAPqJ64XNQm6WHew+UOyb8vSsEPi4lqB9PqHWvFiFVq
X-Gm-Gg: AZFdTZcjl7LzFZ9KXmUoB7X2PVLyM2VTEePzyyH3dThLIVgho1XGkjSoVcDhRVfn7ne
	d48sqso7h5VX0ijleJ1QyRxcjat0+o6/5VFZBJJj6j0vPiROxgmrPKpKapr78OhmHvL67DBgJPE
	SeHHIxD3yzQMKyP/6/TlvyGer9QHOhXcyJZQZKsPvb/qT0SvTt2Y0WcSmXb541AYdgGE4aQFsfe
	Uc4jRuTyyMFQOEPjX4tDOBVUVAF7snViaww+pwWpjqUlUlwzTrhW2UkeWnlZBLgB4T02goC0X/L
	eNSFnOg4CN6WN90yGVskWq72sd2XVhdyrTWNWDITZp3OL5p5SwBdyNkystdrdNeBbBjIx6HTK32
	j9piGZMyiwZ3x55cKHx5XQMpaeZ+1pd66k+ta5gzFeTVDw78+r5fLMe4L6N8ZhhnuqiC7y0XRIs
	eDEg==
X-Received: by 2002:a05:6a00:4615:b0:8e0:3da7:811c with SMTP id d2e1a72fcca58-8e9ea4c8b31mr4024145b3a.11.1797240655589;
        Mon, 14 Dec 2026 01:30:55 -0800 (PST)
X-Received: by 2002:a05:6a00:4615:b0:8e0:3da7:811c with SMTP id d2e1a72fcca58-8e9ea4c8b31mr4024117b3a.11.1797240655060;
        Mon, 14 Dec 2026 01:30:55 -0800 (PST)
Received: from [10.152.196.198] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2ec5sm3056695b3a.17.2026.12.14.01.30.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:30:54 -0800 (PST)
Message-ID: <bc88616a-046a-4d68-969d-8472c83111b4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:00:51 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] wifi: ath12k: fix QCN9274 single-band radios ep_count
To: greearb@candelatech.com, linux-wireless@vger.kernel.org
Cc: ath12k@lists.infradead.org, Prashant Gupta <pgupta@hindutool.com>
References: <20261206221724.2333229-1-greearb@candelatech.com>
Content-Language: en-US
From: Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>
In-Reply-To: <20261206221724.2333229-1-greearb@candelatech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX1hDLAlzFf71+
 IPuMIRJGWqGRHBTVZmEBTOZuO/Imjl4G7FjwHRK0WrriXdvSJo9c+2wGpak6mTTS/jgcv+TSwpy
 MNimoE5paFcr5jrexwKi9C8KHXuwXFc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNyBTYWx0ZWRfX/YrYW4ey87Qi
 WNWqELweUSXWZyDshAQoOcPqbbWoCvBRdD2cD6+cs0a4831LnFExo/M6YIR+fSWkx1LIvzGNRqK
 cLwWxJA1/6SRHsXmcwLczv+EphRIWPu5SNHmrmMEC9PNh2ae2taYXlg8LrfYjIlEcdUaOv24dQe
 ydGqKamU1NjWLfmLPTflL3lg26QcmEXPYSDh9v0vwK+uNFUBPlnckWPeiNCDEXk6KhSu2YNauPw
 CT1w5sH/5+FZo/n8Z0h5ur89ta+qBRSKCsii3oRdHPUrMEvZNJLyDdn9EKVP+ekwfDlvYt9AHCB
 SooQI1srlf93Rmfw++F9rfZD1RmaUzRkT2ES9DmUveRF/XPY5w5CbdT0mbss+yQepBqUdiIYtgX
 z5knC7rYkZFUiqP3ukCi+x/IDCoZf4GEFmknhq/pfEaoKAEDeZmrLkWDEDdpl9119sYDjxliTX8
 9Fxs2rXpUNBNMAKdw/Q==
X-Proofpoint-GUID: ch3ypJIVndrpgi_lHfemuRHnHuQyff5q
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1fb750 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=uYVGJH5IAAAA:8 a=wOsz9bTxAAAA:8 a=HQMb_XyybqLBemiNKPAA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=ZkEWZNUrOYKkpCLSUeX7:22 a=ilsSsJWkNhWPqEnvUjJP:22
X-Proofpoint-ORIG-GUID: ch3ypJIVndrpgi_lHfemuRHnHuQyff5q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_013058_662575_7E6DBEC2 
X-CRM114-Status: GOOD (  20.99  )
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

On 07-12-2026 03:47, greearb@candelatech.com wrote:
> From: Ben Greear <greearb@candelatech.com>
> 
> QCN9274 single-band radios (such as Compex WLTE7000E2/5/6)
> have only a single endpoint, and radio instance will fail
> to load if it tries and fails to load the additional endpoints.

We have the single-band QCN9274, we see the below error log, but no
boot-up failure. The device (with one endpoint) works as expected.

If you also see the err0or log and device works after that, update the
commit message accordingly.

[   45.618584] ath12k_wifi7_pci 0003:01:00.0: HTC Service WMI MAC1 
connect request failed: 0x1)
[   45.618625] ath12k_wifi7_pci 0003:01:00.0: failed to connect to WMI 
CONTROL service status: -71


> 
> Limit to single endpoint in this case.
> 
> Tested-on: Compex WLTE7000E2/5/6 with QCN9274 chipset, x86-64

The correct format for Tested-on tag is:
<device> <hw version> <BUS> <FW version used>

Example,
QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1

> Signed-off-by: Prashant Gupta <pgupta@hindutool.com>
> Signed-off-by: Ben Greear <greearb@candelatech.com>
> ---
>   drivers/net/wireless/ath/ath12k/htc.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> NOTE:  Prashant did the hard work on this.
> I do not have any non pcie based qca wifi-7 radios to test on.
> 
> diff --git a/drivers/net/wireless/ath/ath12k/htc.c b/drivers/net/wireless/ath/ath12k/htc.c
> index a9241d290534..e57c1d181382 100644
> --- a/drivers/net/wireless/ath/ath12k/htc.c
> +++ b/drivers/net/wireless/ath/ath12k/htc.c
> @@ -775,6 +775,13 @@ int ath12k_htc_init(struct ath12k_base *ab)
>   		break;
>   	default:
>   		htc->wmi_ep_count = ab->hw_params->max_radios;
> +		/* QCN9274 single-band radios need to cap to
> +		 * the fw reported count.
> +		 */
> +		if (ab->qmi.num_radios != U8_MAX &&
> +		    ab->qmi.num_radios >= 1 &&
> +		    ab->qmi.num_radios < htc->wmi_ep_count)
> +			htc->wmi_ep_count = ab->qmi.num_radios;

Do we need the last condition check?
First two condition looks sufficient to me:
if (ab->qmi.num_radios != U8_MAX &&
     ab->qmi.num_radios > 0)


-- 
Raj Bhagat


