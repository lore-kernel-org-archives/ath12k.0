Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75255606A33E
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4JyG9wCV;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=COTf5ECX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dsq8/ISv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IArrnqYxT6apyjFzewDvFWUxseaqHD8GahMbngLXOgU=; b=4JyG9wCVHG7dUO
	PunM6Q8cqR2d6deULNL3nYxn5fHicEssou+t23YLb87H+PHNW3HYr8ntAUYzLiXkbmCOe2X+RtFgS
	dHFrRyc/BjCUbEHhjf723xmuVO8TioT5i/+9OcocXbfkPUtrVKAvy7Bxv4PwsaAmVYOGleCEsu+ds
	07jBtzKWTBqzP5vSV0LDoGLKGYFKzsbA6IS5OqlbvxGpJwiSp2oUEX75Al7pn0UZ4CclYFUjBEd3M
	AiYV6jmh3X7D2x8uuKk7lnfhlFQmmIZ+gzIclE11xj5r1McDxAd5LZAQjfoDGc+ekB0oQx4HTXxc/
	9C4HiKjgiw9oNSnXHzbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9nR-00000008N2L-20g5;
	Mon, 14 Dec 2026 17:25:09 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9nP-00000008N1l-1k32
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 17:25:08 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAr8B2253888
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 17:25:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IArrnqYxT6apyjFzewDvFWUxseaqHD8GahMbngLXOgU=; b=COTf5ECXmOiStK0S
	P36WEJak7UX4Op+fX1PCpij10HI53/i3UuNFy2Lhc8jAKsF+TExoHvTRrvZz34pe
	RwzaGMTEUkeu0+zRzZUmCPiM4a2Ptee2CCnTV1a1kpU03a1507JOK06g4GeiR3uV
	OOv3UdsDQOf8AsymKiPaKZpJYGmH4+Vt9GCa2dUMLe+bRpbpeSJNL05iE/AdOLTo
	xFjQbEE4IzJEoTZl7CB1Q0XZiXyHuTGF6h4RRHGwhfAP9inHvqA1F1cJW/eHu5Nd
	R6RZz3LqT4ZWhNjyo/6IXy+t75ucEKN07Lw0f293JYsbUfi3qGWvV7sChct+egY9
	mFxhzA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje989t76-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 17:25:06 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f8d587a0so2472957b3a.2
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 09:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797269106; x=1797873906; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IArrnqYxT6apyjFzewDvFWUxseaqHD8GahMbngLXOgU=;
        b=Dsq8/ISvXKeG/4mZzG7VeYsb+hrXEzV8XQLNL6f5NwP2Lx1Tp/XlFUquszXA8hZ8hC
         9ZPt/KBbG5iQWJQb9r/Zj6r6Bcl8HscmiRYP/4cizddlfl2T/MorPrMG7KvDkA3rqVsF
         AYCyFfupR8o3cQNylWSoGKqnsEr+flWWqYZiEVsEEtDTOW6UvboqYesqnZVEsiV+PpbW
         p9V7jwGLT1fxyJzFsVfE+Uff360ftny9Pi0/FnA0rbYQ4HgtK+kfQVSVYapGGJIDfyRX
         SVVyWa5JntDeVdroVyj50X5l9ZfQormtYCTgMBfhOeW7YmiYqZogtegrqQmvaJhQe6m1
         Htww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269106; x=1797873906;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IArrnqYxT6apyjFzewDvFWUxseaqHD8GahMbngLXOgU=;
        b=pM3tEhUWLBKYYeDTcSYnove9VVArsC2SFapTDt94ZQF0h1EiStea2JPq6ZrOQUtRpX
         gIZHqJsGjxX4QMYomBu05kLBjDsBo8LlxzPvHdOq1TFOE1d6BTMh0FxC0I97usvI8uIy
         u11Etluh+6q9qiFVxoAeFnM/2Zm1qBYpXAjXf3IHrcGyt4pTZ5hjW6P4V18R7teCTANV
         ESPfe33eYwXEtCkdlxRMj7ZIS9x7Uber/9o4Gd7CQl7ecQSbpvPARQlGi2tniYflonco
         XTNOs84GjVDZb4/g6FPiSgs99ZUGbs80Frq6LwRLGXYbmQikUYlPkrKWTA6UidcwqCEt
         m5mw==
X-Forwarded-Encrypted: i=1; AL+hErEWBB4ROvjv4kPRa+hiNGROX5JBZoLQFVblhUuLa3A7zsZZwUlYkqYUliyy73Vb+s10gZgMMXo=@lists.infradead.org
X-Gm-Message-State: AB4q+uGXZ03I/foTnXreJqwXBC7U7l8zIMASPIeG+NyJkEp1IblBnINz
	u6N7PfHW3ghHlL3zimr7ntqZHQmW0dNwlqePxyV3C4taUVKzxCvf5fTHmim0i/VgYgC4pA6PzMa
	KswINvbIgOrGE3bs4KRAiiaJGKLiYSsX7/hC9F7/Ae/OHAr6IEqk6IxpnTi92wVPv
X-Gm-Gg: AZFdTZf3pldHFvCx4YbabNeZov9oGvM8cbzQFltCVNTJsvwmTGFx+BTBYrrP571SWK4
	vglDrATWkq54rzZteuWKzGLN8zJQvF90HgEpNY1EDqZVQs9bhO4LkhE/8JEwJOtR6SF9PVlCQdb
	cN08/olPghwh6t1EijXZLMo+MeG03DvM8/3wvFeUzUgiAEUSpgPEi2GjILnrTg1tl4Pg5zHlEUg
	5LTGOlxifSpHZ6UK/VA6Z1ryxbwTcGsonoDYGL6VjwRO6S0xbXK3lMKroHvpYpZ+fQK18mDuaUG
	SwD1SFb5rRJieGbzsnPGSBEPPhtG4RXosVJJoPmnw/ozvxuiLzeUkg6FswhjjJ9Hzb/e3Ygnp4A
	Kty+tyA1q2uSlnPwkcUM3Vqwd7HbI28ayZhZPljFH4Hb4ZPb4t1T1/wn4OoA1Cowo+jEpvQ93r0
	froAFLqeV8qOlv9yrLhysPH8xK6QA=
X-Received: by 2002:a17:90a:1096:b0:3b8:a67f:995e with SMTP id 98e67ed59e1d1-3b8e9d2c24bmr3898588a91.1.1797269105910;
        Mon, 14 Dec 2026 09:25:05 -0800 (PST)
X-Received: by 2002:a17:90a:1096:b0:3b8:a67f:995e with SMTP id 98e67ed59e1d1-3b8e9d2c24bmr3898575a91.1.1797269105329;
        Mon, 14 Dec 2026 09:25:05 -0800 (PST)
Received: from [192.168.11.102] ([124.123.81.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5ed30csm932270a91.7.2026.12.14.09.25.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:25:04 -0800 (PST)
Message-ID: <15b0928c-aab9-44e8-8c74-88120ad7b388@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:54:59 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] wifi: ath12k: don't count a vdev restart as a started
 vdev
To: Birk Skyum <birk.skyum@pm.me>, Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261020213505.31624-1-birk.skyum@pm.me>
From: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261020213505.31624-1-birk.skyum@pm.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b202672 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=WcLwt0pvHDAIUQ3iVSLIEw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=UPJr3-ETp5g8qtFvVwUA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: ACbhls_wNoewQeN-1g5aLpdub1ILbMwo
X-Proofpoint-ORIG-GUID: ACbhls_wNoewQeN-1g5aLpdub1ILbMwo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfX2IE0wYPA6fLq
 3CbDaEzS3m1IVyfcJndx3zHUUBkFIUb+4KnpGAvEW+8T5UDOV74qZ+FGvO4Ni/vODqsjPqFajcU
 IxTYh7Pf58Q9bGa+o0OeWj6dlsYnOnPCTtyl9CDvkMOwG7UbHzHvOTouuviql0XfATDkuJiQKNf
 cscwqe0pqo68NoPVdpl69ogAP7kkQR2dQgJFFWx6XtXgX6uzxQZzyp/MWoQA+zYh4n9YZOFNTUd
 UWuRhSEAKqtFpFrk6DZCP8gSQWN6mf+7+RYwAXxIFS/Nq1vjZd+yDf6Zi+WcH+Qoc8uCevVEpuP
 4B3fv12WcDVa0sHhoy1QGwVEQUTZEBIkZXnugJ5v04sKJt0zmfKSfRNOiOzgLAf7B9H/oQYvFIB
 TVty4dy+9LPIJbZQPOCyP75tfK4NOrSZjbvTDs3y8TncXI1maoSA3BzuxskS1/WLWkOGBObvgBR
 7oNnqfyb3mvJXkPl6QA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OSBTYWx0ZWRfX+dsu2H78NXg8
 gANZd8gFuBa6l1Vyv6rS85bY/lEI+uLmnhXIQQhV4TpEHjG/24plH1bB8NNwqfacgxMQ0cXxfth
 AoQE4Awcnom2tMefatOBGhdat/tSeIk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140069
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_092507_465453_497106E8 
X-CRM114-Status: GOOD (  20.77  )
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

On 10/21/2026 3:05 AM, Birk Skyum wrote:
> ath12k_mac_vdev_start_restart() increments ar->num_started_vdevs for a
> restart as well as for a start. A restart is not paired with a stop, so
> each one leaves the count one too high until the driver is restarted.
> ath12k_mac_update_vif_chan() restarts every vdev that is up when its
> channel context changes, for example when the AP changes the bandwidth
> of the link.
> 
> Since commit 18ae7d0cdd76 ("wifi: ath12k: Avoid CPU busy-wait by
> handling VDEV_STAT and BCN_STAT"), ath12k_wmi_fw_stats_process()
> completes a WMI_REQUEST_VDEV_STAT request only after as many vdev stats
> events as there are started vdevs. With the count too high that never
> happens, so from then on every station statistics request waits the
> full 3 seconds in ath12k_mac_get_fw_stats(), with the wiphy lock held,
> and logs "time out while waiting for fw stats done".
> 
> On a Lenovo Yoga Slim 7x connected to an MLO AP, the timeouts start a
> few seconds after the AP narrows its 5 GHz link from 160 to 80 MHz and
> repeat every 3 seconds until the driver is reloaded. While they last,
> channel switches take minutes to complete, transmits fail in bursts and
> group rekeys end in a deauthentication.
> 
> Count only vdev starts, as ath11k does.
> 
> With this change the Yoga went through the AP's next switch of that
> link, from channel 128 to channel 36 at 80 MHz, without a single
> timeout, and the switch completed in under two seconds.
> 
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---
>   drivers/net/wireless/ath/ath12k/mac.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
> index 01f8c65..1b46723 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -11472,7 +11472,8 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
>   						   &arvif->reg_tpc_info);
>   	}
>   
> -	ar->num_started_vdevs++;
> +	if (!restart)
> +		ar->num_started_vdevs++;
>   	ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
>   		   ahvif->vif->addr, arvif->vdev_id);
>   
> base-commit: cd026e68fdbf88b9cc522b76c7a9d92c9a41f709


Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>

