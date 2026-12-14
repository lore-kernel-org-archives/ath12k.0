Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5218D606A327
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 05:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AKjwyrAc;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kWDsNtlM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ye/TnrQ1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O5qYs/Uh664vDW0CY+GuuzyPDFC08JNX1l02FstVJuo=; b=AKjwyrAcjYUsOC
	93K689e+2VJDq5xJk7x7NsHcClY+LHYZgq1ubbcU5pQ1m9sZMR3CmIdwJqEjeF0DvzWzA+WeqFS8+
	arsZBPkG913hwclWvwEgZeQy6bQVcdXUGF86nHzrAUHw+IEQWtgCFaVS9wdbdm0afeZZUGNLGihZD
	r9DVLs8CwhDKgu0qP3EOtZaGb/QCOCf+OiXCeB0s2bin0Ryp23G9RWCF4fmlo3s2DE3gRvq1jwAlS
	oL27++q7sEnszKQ004PN4TEjBF4VxNokhBN7RB71Q3L3Lrf2q74VbF/hMHuFk7NNUJBptV8vU0J6f
	syAwDntO6N3kmQozeL2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyUY-00000006FTq-1oG5;
	Mon, 14 Dec 2026 05:20:54 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyUU-00000006FTT-1kmB
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 05:20:52 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3ew0K965397
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 05:20:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O5qYs/Uh664vDW0CY+GuuzyPDFC08JNX1l02FstVJuo=; b=kWDsNtlMr+ffHf8z
	8+jacdJL9bsHsrC7ta8GHb7mbFToaF2zTb8lfY4pf6LthEwMA/ZKEM4lrnAdPuSe
	oE/hsnbWDfpQpLVo5ABdWr8pSq57t8pesr+YE+USycdR2of/8GkgNV3WvykU4rpQ
	cKoX1b3pQK9m1eSmjAwmUeA0GE0FVE2XnPPm58PZCgNMW9sditoUMtir0MCRLXS2
	MRcwn1tOJE7WQp45dTGX9tDW2lhAyOEb6IP1gKH30lDseBXf1la3D23Dbvy736P7
	k+7FHy+6fl6SxPA1hoviSfl/Y3B0j/bkRstMYQiXfajWzdcIhytYhkmRDnwsppXn
	IN3sQQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykvcf6q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 05:20:49 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f022026e60so27628455ad.0
        for <ath12k@lists.infradead.org>; Sun, 13 Dec 2026 21:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797225649; x=1797830449; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O5qYs/Uh664vDW0CY+GuuzyPDFC08JNX1l02FstVJuo=;
        b=Ye/TnrQ1KhEN8vNOspsZT3lSJp48G8bJEpRKny4+lR8kVRLNo6q1ak3fSiufixgXEl
         R30rZU+EYrafvtjfIxrHrwPGQdHsRpllEvNk3UM2Bo4Jqk8wsvfhjlsQn3H3IktpcUi/
         wSYr3nK+AW91FLbBaVfCjnn9DiBVTYBCmp/wYinxkolfgEgsJe/qYdHKbHVU0UeEPGkO
         zEueQEoRjCayxGxnRzSshEryvJmTP7aiCI5tEhtqWoSraZPp5TX6blKFCu+yvARUxuhh
         0bMGvSrUqqNqcDQ/GQIgG1MZRGD9bWtVnhx0YpP+QGBt/B2DkBUKYXXzvq1zJaYwfIkn
         4FPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225649; x=1797830449;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O5qYs/Uh664vDW0CY+GuuzyPDFC08JNX1l02FstVJuo=;
        b=yy+7J2XY5I1PwRMnjTDLuiaE99quZwXcJokm+i7CjBUA1jTb3kR46crGvJ+O7iWeho
         tGr9go4WoxgJ/gEHwUqGqe5CdDeag8sNjvsFgIbc4HI20m8qvTr/0uGFGPgSFO5Fdex7
         4awDadtGDdXdO8UfncLK+a4THXGKcazu46kDvCbBmS4IQrTHUrwqW6xz9zUC22GIM6f8
         4k9t19BWwvknuncoMFcWNT9xEVcva9l/xTmKIpMg7wgSeQi2EXE8U4ZbvYUd5ndF9IEr
         +9oO61jNW3LKzWuYzKQqjve+/vxjQGRp4YXCdmFaxgWH2PkS7YAuF07+ugZ1O4G0zeq7
         VGJw==
X-Forwarded-Encrypted: i=1; AL+hErGuS7H6E+52LkTnoEc7n/Y0FEGsoekhOkDeoJx5TCYLmauw47ndQ1lHKCmhPgBfRl7ilw8j3jA=@lists.infradead.org
X-Gm-Message-State: AB4q+uEGLrL2T79e3brZTrlh4OYMjTGxhgMJuFDpm+Ajl6YKF5Ea1m+0
	TgF3nbXM7/+LPHkJBvSjf57qltl/2cEjRkv+1M1rVH/StrswMkfPVbVrmCrkPthEQ2zqHUxtxyd
	9otcLD7eBeUddfPwhu6HS//qDbvYb6NrokemT59pTao8Yj5mXYqhdzQKdlniSt+EpWU/kKeRQsJ
	k=
X-Gm-Gg: AZFdTZffCCjYcBakrsgjMbp2de3vq4+N9RkDqg4ORz4a+cmvrq11spdphjmguS8D2bJ
	UaMjv0CBwCMudco+06pJNzscYD+GbFdMo9D2/CAusOO4R9tvZndI+vH41TUkkgJIhxj6GX9nxAl
	ukdtAfaBLWwDoWkyUBwl+T/iMAddRux6XTBF8glAk6UR3VDkGpEM4db6WCwGbwLtEXbFdMrgu6h
	zCyfYfcXjtnCT8rRAFyadmjHVnoe63GtHGfQ3BHnUpy1kV7bGL2amhqBFppv96+P/PkLCYsVLev
	gQNjFGp61CLB1sNUCe9wmAT+8vxKIpJvmGhNUTpjstfizpCT2San6G/AEWscX2mu1kfS/dKZqUx
	sbj9ce1N7vjfcrBqxOdTZ1eeCo9YSZU24YrCRx0U25cDGa57r+zbTEjnelFrERuz9M6fEb/RW4N
	wJ9O+kottBP9uWeloYjNIrCmXZlwS2ScYF
X-Received: by 2002:a17:902:cec2:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f49a175498mr40354995ad.0.1797225648499;
        Sun, 13 Dec 2026 21:20:48 -0800 (PST)
X-Received: by 2002:a17:902:cec2:b0:2f0:a586:81da with SMTP id d9443c01a7336-2f49a175498mr40354935ad.0.1797225648019;
        Sun, 13 Dec 2026 21:20:48 -0800 (PST)
Received: from [10.133.33.42] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm30747225ad.16.2026.12.13.21.20.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 21:20:47 -0800 (PST)
Message-ID: <2f921ac5-1ebf-4766-9c06-6c5797268f3b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:20:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] wifi: ath12k: don't count a vdev restart as a started
 vdev
To: Birk Skyum <birk.skyum@pm.me>, Jeff Johnson <jjohnson@kernel.org>
Cc: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261020213505.31624-1-birk.skyum@pm.me>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261020213505.31624-1-birk.skyum@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMCBTYWx0ZWRfXxqbCrmSMKzW0
 UIxY0ZfdYvPZySmn5kxpZbk7FXNEpf6Fns5CGB8MgQfcoXB9xmwW+DytyZZCqWV9GrR0TY2Ycka
 LJkOFgiVifZKCnlU6SCmUG2Ol92JqHs=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1f7cb1 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=HQ_hzq_KkZKmao20-ZIA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: Tkk-wDE_-XYOQE2IDA6YjoOwi85lmWX7
X-Proofpoint-GUID: Tkk-wDE_-XYOQE2IDA6YjoOwi85lmWX7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMCBTYWx0ZWRfX/q8LqQTJUdLh
 Way7BrpuZjtP0ur0jxORWfYATqKcEJlbrfacpInQow7m4waN6GlsNfsL+HAd5KFgSzQI6CnHDY5
 Gbk2/sXXL6sJG2VS/z3kd4pGDEXA2g3DBXxEfeXbkdq5Chka9Y8V68xcDkRGJAYKBuQuSY3I57l
 uj5BZpKYaPn9qVsNXtLl635DIEeocanYsUM2UNhpZ01MQ5O7VTLEibnrfBbF2odgKTb7kjQrrfT
 oDuABuf2ODJy7leqJDfjaf1bqmHylgWF8Ozg8XumIcabXr5/bEz/V2LdFdYhB55/Ip9wCytWeJW
 f9n7aV6UDqzbyHRDk3ALQHS8ElZOW1JpQhCLbvesVvIHxqbSvpwMcdd0uTVCtZO/z4bpOqtY1lh
 cK4GBX+Av/Vz6cfuqVVC8xZy+mYV1L4qNfqmZhQzd3X07x50tbuvB9nByFTPCKgo8N4BS//r8Cv
 28E4CL1/8TyilpDWYAA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140020
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_212050_592875_E3EA6740 
X-CRM114-Status: GOOD (  22.21  )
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



On 10/21/2026 5:35 AM, Birk Skyum wrote:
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

there was an upstream report of the same issue and I had suggested the same change. So
maybe we should add Closes: or Link: for it?

https://lore.kernel.org/all/CACfdPNH1Hgz70gYNRFBupxzjpOyBAVBPdxF+f_OLRUwMwXmXFg@mail.gmail.com/

> Signed-off-by: Birk Skyum <birk.skyum@pm.me>

anyway:

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

> ---
>  drivers/net/wireless/ath/ath12k/mac.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
> index 01f8c65..1b46723 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -11472,7 +11472,8 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
>  						   &arvif->reg_tpc_info);
>  	}
>  
> -	ar->num_started_vdevs++;
> +	if (!restart)
> +		ar->num_started_vdevs++;
>  	ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
>  		   ahvif->vif->addr, arvif->vdev_id);
>  
> base-commit: cd026e68fdbf88b9cc522b76c7a9d92c9a41f709


