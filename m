Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4261A606A327
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 06:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZKO2r3JN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dR7JmbGJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GIWQ3dkP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uUf6AtEXiPQgjKJ4NAivHa0s54RFstCswCvWxS8fBh4=; b=ZKO2r3JNG4qXKc
	vttvkCiDWbheCiLLaX50BeHGcme0MgeQvnlYuuUNmgCuTbC8uML29IV3rSBB72uaSTKzf1R6+M5FC
	aiSzXLY2TBtLvOcDKftVRiPWqmUuZXr5fB8tTUHdo5t4BW7l7gtiZbjBn1fZ0qL4oacDQbl4hu81N
	muNd6oTLHly9NenXIZDIwV0e7Ys5tAPWtMEqC7yccihv7CUkRbtk0ZCFPq5PJ3MzrUzJtgXDJpSVj
	LBdOABLAcqSDqnWJ88l0lC2jZo5Uazj6AiZnnGyHC9aPqpy7aGAcAipCVDljj7jDUoYkdhDC+6zQr
	Qdti4iKrHi6xeEAj+7kA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczLp-00000006Ijz-0TCj;
	Mon, 14 Dec 2026 06:15:57 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczLm-00000006Ija-3bIp
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 06:15:56 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE57Inc1946509
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 06:15:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uUf6AtEXiPQgjKJ4NAivHa0s54RFstCswCvWxS8fBh4=; b=dR7JmbGJF8fU/4L8
	3cr+4q4Z9jmpf+oX4nv7OW+BOvpHQYfoTsPFXEAvVkUWsVBFUfIr1+jYgXrHkRcs
	aFjtLSvnmOYcYiQ6NaBahQla01wGX0Revm1Xu8XmVAhK52LT1PkAWJh+AHDkVwk8
	JWlVEbnL6F4Pc8ibS5hFYXQMXNl4MT2xnAGnBRMns9WgrHLQgNEOJioc355pLshm
	UNtvoo8w6cQzrAe6IGxMC0O1qdjHE1EJ4KrSQzC5OtoiJUVRXWPz7aXISGJ+p3lx
	17UEu/HPbHFso9db2+IjGc5vz+godbTN36dCg6zYrvtbnaz06iYWUCcOP5qAK8Od
	hYnVng==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gr67k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 06:15:53 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso2305552a91.2
        for <ath12k@lists.infradead.org>; Sun, 13 Dec 2026 22:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797228952; x=1797833752; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uUf6AtEXiPQgjKJ4NAivHa0s54RFstCswCvWxS8fBh4=;
        b=GIWQ3dkP3MnRi51sOF6hOHnzKeCBMwu2LRiWL4G/YqZqpEsPIKt+lO4fVaPrHyQMi0
         daAzsvbazJSfOwjPMDEvFwhcCLT9GcvSrSA4oKrhEmMIaXXoAlBv7K2g9I2r3JXSX3VY
         opflEQFOCALJI4RuU7ndh0WdfEBovdxQeAZhTSQ3/TIpR/LxbQbkjFfQ7lXkGOsAIDc6
         wItDY2QMIwnaJ2XjiTHf+O6SZERpreh8OpAYjA6ckXS2Tpvk1rN3CO2rcOjVIsj9pAzg
         nkuR3dLv6nR5O4j3Grxgh5zFeBxvntdpk8kWlHSotfU97UmTm3RnpYbuOn+BHr7BqqvR
         MXTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228952; x=1797833752;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uUf6AtEXiPQgjKJ4NAivHa0s54RFstCswCvWxS8fBh4=;
        b=FNGfcfqFamGzPHe33oFpBD7eLyDOg2s6o1S5CbBtVEa1X8DJIfvDd8BWZ/CbRmVabW
         blJlUwys30ahxwm9mmApCqMlolp5WmXHDmcIQbxz9jHFVr0hfS+BKH9sbWVfoYcFsesN
         oT41cINKH8MY1ypx0a4TenkCMm6OvxxDdlFNe3XMlaMsdfk1VWM+IaeE0oSGd5NJ3PNT
         BPrE21pJJaLU2JjfOTzIrISBh9x9Tfi2DCvGerreud70lfGTx1RDvtPOaprKaf0HgnF4
         yU8v72KjjzMWOR07hIzPe4dprV71F8TPrJLIDUQKmlDVWGYwLdiY5t08kFoERYIFVBJI
         Ul1A==
X-Forwarded-Encrypted: i=1; AL+hErGJ0K8HfGju43p5fCFByNJRRU+Nk+xS67LcmGfLlLv+pUZP1UZoiUwlBZUH+rsEVLHz6xqLpHU=@lists.infradead.org
X-Gm-Message-State: AB4q+uFaYDrwsfnnWskUCNIq1CNKsE1/ubHFkZc+nECOJIcej95Q8mMe
	VGmwC+5eIg4tdEGIcGGHv+yAyrlVSM1MBwgRHHpZMTSrXwCUE4ykG1KaMpS9haa4y63W8n5rd2P
	C7m48ZW0SKoFsmL86UBjCKceWhzpkAcnxW0+J4wY0gRtYNSPtW19sC14utnP5C+n0
X-Gm-Gg: AZFdTZfx3VoNlPCmCiGli8fov7XKdT19ChdJpmqeBBK4W6DfeVyYuorXeMv9e6WoHwz
	j/uZj5Ufh3Z6Y/TiCE01C5Jpor3LKjxKJOqO/1e3hwTxTBFO6BAtQkWryX0fDUjQOaEW60e0Re/
	kRPa1xLS/AzYkZkAgr9f3+vp0ce/vZmO03hKyM4XnWnjhlwhr/TQ9e90WgdQAP9vDZ8AY1njH4R
	bNz6oRq1yiMFekpxqk2Wwwfu0BCZbNwaWo96hBgV2E4+R+xl/fsPb9Kqg5FZBPtxf3RNwMIcwJ+
	Kd5BY+lSAtkkvKxgOW4O8KpcjMQl7sWKsqHnor1mihkODToFRJ5qly9xXowuJ3nNLelUlp8Tz77
	ANUjZbGBlrmYcMknORKdE9xgjL041+r8rVem1yvT5UPAZoA2xOCggFvkO8vsPwnQbOXB0JQkMgL
	vFP5yMomufgEvqT7KYs/MLRWLMXGFETjjz
X-Received: by 2002:a17:90b:39c4:b0:3b5:6bbc:43c3 with SMTP id 98e67ed59e1d1-3b8e06d80a5mr5003530a91.45.1797228952276;
        Sun, 13 Dec 2026 22:15:52 -0800 (PST)
X-Received: by 2002:a17:90b:39c4:b0:3b5:6bbc:43c3 with SMTP id 98e67ed59e1d1-3b8e06d80a5mr5003514a91.45.1797228951792;
        Sun, 13 Dec 2026 22:15:51 -0800 (PST)
Received: from [10.133.33.42] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b92b9a82sm9207862a91.1.2026.12.13.22.15.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 22:15:51 -0800 (PST)
Message-ID: <f4391d71-5b06-46cd-9312-3d475d8134ea@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:15:48 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: ath12k: WCN785x stalls ("time out while waiting for fw stats
 done") after AP channel switch, blocking rtnl_lock users
To: =?UTF-8?Q?Fran=C3=A7ois_Bouchet?= <fbouchet@pm.me>,
        "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
References: <YaMqv8hcdyG7wvXzU0PvKiXimfTGLYy62IQGU9pCD7uQsFpYjTa7IB7IlpCKdxIHQRxxW3rZJxLrqLebsvGElVbjxdolQzxeO4YBq0vBbD4=@pm.me>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <YaMqv8hcdyG7wvXzU0PvKiXimfTGLYy62IQGU9pCD7uQsFpYjTa7IB7IlpCKdxIHQRxxW3rZJxLrqLebsvGElVbjxdolQzxeO4YBq0vBbD4=@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfXxGDFCUzJIgZS
 r5D/pP6dxd8URiO+qWUmGe/t/JA+T2xzhMc4jewQ/U+Mh1Qd36V0muN4vUtZsFJQvyWneCAAOIF
 LPXTwNjumHU211KgtwM27CrKff3FL6Xnu3ZtfAApCaVLxGl4HPSjymOEcwieyWd9tiH7sGN7KOk
 gW+B+Voltm1kAGXoj9qCcYnxq4W2QTuQj6d6D8q7cX0TfasQTOYng+GGsMbXlwhBVnT4V7Zvorm
 nmbcrS7uaONS1SAHdsYCNZsLxrLoYEiaghxAT4yLd4iv/SgJ8TeGQr6F8BtWalqWz9/3kWteOfo
 SKcPQR6aRBLu3GU8+g3bXXNLtwhUM7sIYCYrr1csiRgwHJnT1wfsuCLgysMXGfD21h/k8pcd/Vi
 xRlbYoka3YDz/vTr36ruaE1b7N+CCvbj0MBhu4tKkfiqKC2QoYimvhjZ62WFlBNmiXooYJTVMV5
 6AljMSv80bHldMnaOHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfXyLIJP+Umqs5I
 cbW0MpyqDLeoLhSIu2+wxIyidcd4aJJv5BuZ+3tKKRcuduxWmEklnlmr/Pm36+upyS/gKdivbM/
 81hXQJg90S7IyDy9C3XpVBAVUxqqkO4=
X-Proofpoint-ORIG-GUID: -bEl4Rfkto8PvHGxHfoJu5BTyc4bgv5W
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1f8999 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=lrX1RpwnhLfZaXDbEJcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: -bEl4Rfkto8PvHGxHfoJu5BTyc4bgv5W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_221555_015367_AD00FE43 
X-CRM114-Status: GOOD (  10.88  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/12/2026 1:52 AM, François Bouchet wrote:
> Hi,
> 
> I'd like to report a reproducible stall with ath12k, triggered when the AP performs a channel switch (CSA). It reproduces with current firmware from linux-firmware.git.
> 
> Setup:
> - Card: Qualcomm WCN785x Wi-Fi 7 320MHz 2x2 [FastConnect 7800] [17cb:1107] (rev 01)
>   chip_id 0x2 chip_family 0x4 board_id 0xff soc_id 0x40170200
> - Kernel: 7.0.0-44-generic (Ubuntu / Linux Mint distribution kernel)
> - Firmware: first seen with WLAN.HMT.1.0.c5-00481 (2023-12-06, Ubuntu linux-firmware 20240318); still reproduces with WLAN.HMT.1.1.c7-00108 (fw_version 0x1103006c, 2026-03-06) from linux-firmware.git
> - AP: Freebox Ultra (Wi-Fi 7), two 5 GHz radios at 160 MHz with DFS enabled (36-64 and 100-128 blocks), MLO disabled
> 
> What happens:
> Whenever the AP moves the client to 5660 MHz / 40 MHz (channel 132, presumably after a radar detection), from either 5 GHz radio, the driver starts logging "time out while waiting for fw stats done" every 3 seconds and never recovers. NetworkManager ends up in D state and the desktop shell blocks in rtnl_lock, so the whole GUI becomes nearly unusable. Disconnecting and reconnecting does not help; only reloading ath12k_wifi7 restores normal operation.
> 
> Four occurrences, each with the first timeout 4-5 s after the CSA:
> 
> Old firmware (WLAN.HMT.1.0.c5-00481), AP on 5320 MHz / 160 MHz:
>   Nov 15 17:45:54 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5660 ht_enabled=1 ch_offset=1 ch_width=40 MHz cf1=5670 cf2=0
>   Nov 15 17:45:58 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while waiting for fw stats done
>   Dec 10 23:06:52 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5660 (same parameters)
>   Dec 10 23:06:57 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while waiting for fw stats done
>   Dec 11 11:30:17 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5660 (same parameters)
>   Dec 11 11:30:22 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while waiting for fw stats done
can you please try

https://lore.kernel.org/all/20261020213505.31624-1-birk.skyum@pm.me/

