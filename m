Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D628606A31D
	for <ath12k@archiver.kernel.org>; Mon,  7 Dec 2026 06:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m5lMU6/w;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pmTX1YD0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hp8/F8rh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UH382b1H+f75ungQ8LWc/BhFEavB/e90QcLk6tfYggs=; b=m5lMU6/wug6yMu
	hnlzO74jBcuQlKOx9cHLpYIQHCAKf4ONRP7RSBSPs2L7OAeoekGgZlcMHDQrAHwFfp1pcT0pYmzn7
	8Eo8Wr7KsCTstPuz34NDi1DcwNbIFnw1Y0P+rWlVaFNCJY+O0sUivdAwM5mbNohbim5myL/GakIV4
	/WD3BuoJtcpe3GPsn/EjjZN6wQj3TDPECAW3VPa//pBP7uIK3QNdAIrD/C0KBc/5KW2WEfh5A5GJZ
	VpId1xXI64aIswsNasbJusGBrTtMa1YJJhvDNnQqCuyQQWrt5UDP6gCOeAPtB1dz5R5+xY+VFp5zW
	Z7hK59tYr6SnToExBJOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSOX-00000004jMc-3lWC;
	Mon, 07 Dec 2026 06:40:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSOU-00000004jM4-1uOJ
	for ath12k@lists.infradead.org;
	Mon, 07 Dec 2026 06:40:16 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746GT3546238
	for <ath12k@lists.infradead.org>; Mon, 7 Dec 2026 06:40:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UH382b1H+f75ungQ8LWc/BhFEavB/e90QcLk6tfYggs=; b=pmTX1YD0IIlBKuYr
	R2ezaNXs5VkG0+0J41jeCE1T8DHkvU87txY2bxx//XlaEPCV0V9HzTMy4u4ypFM5
	IOZAk6UwgdgRzmiC6mgNCu9Dp/USYeNMoqhoyyisD29rtWz6ASQu5bJQxAjhbacy
	LFyTTxW9fft1y7EnboH1IT6q91aPCDPUVE5dNqkjpX6WrBY3ZCS9KnMoUu3hsH07
	oSYPphlWENefQbk1OlgCzPlv+Y+2IyeIFhLDUSaCXxpYNyFItiMz19T5cJG6YZhM
	IhpfnigDFD0MZpXb+N+1OnvzOSzP9QwVZ1u4itDKmUpbO+vToXFPQFYJGciJiRil
	xJkK0g==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvwybx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 07 Dec 2026 06:40:13 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1411068bbso651231a12.0
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 22:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796625612; x=1797230412; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UH382b1H+f75ungQ8LWc/BhFEavB/e90QcLk6tfYggs=;
        b=Hp8/F8rhFytCPIyXTBkPHFJy6TRKcmXqi03Mjm9vfUrtVeRmPmZlELim4pl0Tlph8S
         Bj/iNd9Y2PbHFrWxbx5IAHb5jAXjIy9oKn14FB5DdvIf/ZuV4j8W5XkOEhYhvbHhGfff
         VKISAE14NTnUcq7pxfoZzIbJvXy4WvsQaZ6dcVLQ3KoQymolSKqb9rMR66/e7MhMowSt
         S1Okfe8kdLGN7a82VC1nAATtPGM21WyXvNjOVGivhzRMXFIN02UcvGiEM/SxmRDwPvsk
         gKIo4OMnGyWlZEYU3iUsGhwSvM/QY36My4/kDTKBtmE30IwMnR5ZXEJ06V1MDJu/UDW9
         s49w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625612; x=1797230412;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UH382b1H+f75ungQ8LWc/BhFEavB/e90QcLk6tfYggs=;
        b=rl8qwt59E0dkWVMosQWaLr54K6f8FN6x+VDDGhJQquXyE5jvH69wAAk14mx3BBVGiB
         z+q3IgBaDjmNZd9FzpZ/wY1uRb/IgQuR3v9yzZ2l3VNod/b13ryZEWEitys3jgb1lczC
         v/le+mmmBXg8+VKQG3TqUmLORiI6PtcW736g807XniwSykrbe/H85XZuD/4o043QuF+7
         tC+xjMkMYPzar4YrxgJKYqzwmnbEwvv34K2PDJ9jTW5+84YMnStH3EnYVLg0KDdsfGyL
         9Oh5iT4oPx3sDy3Fbh/yovEPgMqv15s0yTJvWmsxtuidUJw+o5T8SAt3JK6cHy90ScGu
         sZKQ==
X-Forwarded-Encrypted: i=1; AL+hErHeoQLcMfGCnvpmQ5Gcx+kPyq4o4+gpEEvlYY4Pivl234q7aEBknnXdF6/0ggBjRd8Cy2gXVL4=@lists.infradead.org
X-Gm-Message-State: APuU4Z+bj78uJEQ0ttuL0TeT2CGK0VIOOxyOEmC/SN4LMiVIncBmo/+9
	AHv6wbeHxo4+/Bm9xCt128urGIYIwddrSoa585B4MvwOQDCONniqJv/KO2/in175NBVhUbikAmE
	NRu+pE7L8+Q8LpbDdmvlvUkBopeZwRp2DSfiB1uDFJiX3cBYucFikcGB2V8rJI9Hy
X-Gm-Gg: AZFdTZekdTx4681pKnIOjrxiPWz8uoYWaDCMp1RczQinAvD2QH/d7/Rj5eV6xOTBWBg
	NqmluwpfZyywKOLulnIVlMHeK+sW/PzeSCBlQcDdVKbLg+uOjyqhkY1TrJ5gIG5ZhscNIFqVvML
	UOoCIW3qn8chpU6FfKp+ZDzb2OBOTOo28HTssEc60oy7Pp0VogQZfP8skTU2MZOh8F2NPSvyVwV
	QI4jdDxEo8kY2UYFa7Pncm9y99R6obLYHAY/aJhEzIckcs9jMyY39JSj2IMzNqAI0TgQVdmmyEt
	2RlK/SR8F+2riJPUlXw9TPd3OrB6cfx4AWtW+wiJ120lUSdcyxRsILZ7vhI5kRayEWwDQD6BS53
	7g3rANRUy0w/57V7YuhMdhLkGAT1OojpoA8+JJ4pXt90Q9RCaAswO9XF9gah9Mwp02FPfPXtSOc
	mG/dTfJmhUIx/Bab4ALXonJX8b8N7dFTsLfaaEenWMrH0=
X-Received: by 2002:a05:6a20:da05:b0:3de:5abb:ac8e with SMTP id adf61e73a8af0-41562b162bcmr9782642637.69.1796625612041;
        Sun, 06 Dec 2026 22:40:12 -0800 (PST)
X-Received: by 2002:a05:6a20:da05:b0:3de:5abb:ac8e with SMTP id adf61e73a8af0-41562b162bcmr9782628637.69.1796625611479;
        Sun, 06 Dec 2026 22:40:11 -0800 (PST)
Received: from [10.133.33.70] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123564738sm4347636a12.6.2026.12.06.22.40.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 22:40:11 -0800 (PST)
Message-ID: <4a868d99-9cb0-40ae-8863-692b2a82b375@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:40:07 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next 00/10] wifi: ath12k: Prepare ath12k driver for
 Wi-Fi 8 Control path Changes
To: Sriram R <sriram.ramachandran@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: eheou8MVtu-yef3mEZ65wuuucVW4F0sJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxNiBTYWx0ZWRfXyyXXm2eRmNBz
 4iM1GFa22UEK+qFuaJIlkmmdmHp4m4mL+oz45psY1+KHPFkDd4TMS1DILgghbKhuOi8VJkEshJM
 vS/fNJE72YlyA79//iCSWRt+pIFMAUYjOn8Jf5ovGCne2cjkOPszFRFESDNntMmTALSzuTP/HOV
 +xSrlYEZH6QVrTbn7nUz7V8n0ppE2IJMNgU+Low6xBx08GjusIHoH3kswRX3AwXkW6I2dwofJk/
 EWlSsNTjLgJAfEt9tHLgVNmUuKiKeLD2T52pYwMuKbLNJUzteuBvBd/gceRB5/6okrhi5J/Lb4c
 g/PkpOI0lDS2Z6DsBy9QGo6WdiTbF/4iA2dfdOYz4t0mBhrzJ3l69gMjBg70g5YgAIRyULXQaC6
 Sn89DARcnpuiWFglAHsygY8r2iCIZQV4wxlylMqGjd6KZjIAEGGc1nTiAauoIkQhZaFGcHbWIJr
 PulWBVWyigO7h4ZGPIQ==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b1654cd cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=9GT-EVkoogRIvohf1jIA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: eheou8MVtu-yef3mEZ65wuuucVW4F0sJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxNiBTYWx0ZWRfXxa0rRECJrrEV
 4YpWoBJFJykhiGUoh+Iyqf8ywDohbCpZODGMdrYOOJVZ7jlmbT0+dtllnifrLb5/AvqnzQd2NG3
 tHKKKQEDh1f7vUqucybOiKII4/1fgAQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070016
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_224015_298152_FB032077 
X-CRM114-Status: GOOD (  18.99  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/2026 12:36 PM, Sriram R wrote:
> This series introduces the Wi-Fi 8 (QCN9575) control path peer management
> and association support in the ath12k driver. Wi-Fi 8 firmware introduces
> several architectural changes compared to Wi-Fi 7 that require corresponding
> driver updates:
> 
>  - Peer lifecycle management is now architecture-specific: Wi-Fi 8 requires
>    its own peer create/delete path while Wi-Fi 7 continues to use the
>    existing common path. Peer operations are routed through arch callbacks
>    so each generation can provide its own implementation without modifying
>    the shared path.
> 
>  - Peer ID assignment shifts from firmware-assigned to host-managed: Wi-Fi 8
>    uses a unified global peer ID space (sw_peer_id / hw_peer_id) allocated
>    by the host before WMI peer create, eliminating the HTT peer-map event
>    wait that Wi-Fi 7 relies on. A global_peer_id_supported flag on ath12k_dp
>    distinguishes the two models. QCN9575 does not support peer unmap event as
>    well, the corresponding link peer deletion will be handled in later series.
> 
>  - Peer create confirmation now comes via a new WMI PEER_CREATE_CONF event
>    instead of the HTT peer-map event. A per-architecture map_event_required
>    hw_param gates which confirmation path is used.
> 
>  - Multi-device group coordination requires CUMAC (Central UMAC) configuration.
>    The driver selects one device as CUMAC via WMI_PDEV_SET_CUMAC_DEVICE_CMDID
>    during hardware group initialisation, gated on
>    WMI_TLV_SERVICE_PDEV_SET_CUMAC_DEVICE_CMD_SUPPORT.
> 
>  - Maximum NSS capabilities are now advertised by firmware via a new
>    WMI_MAC_PHY_CAPABILITIES_EXT2 TLV, allowing hardware chain count and
>    firmware NSS limits to differ (e.g. QCN9575 5x5 hardware with 4-stream
>    firmware limit).
> 
>  - AP self peer authorisation is now required explicitly by Wi-Fi 8 firmware
>    before traffic can flow. The driver authorises the self peer during vdev
>    bringup; this is a no-op on Wi-Fi 7 (confirmed with firmware team).
> 
>  - Management frame flow queues (MSDUQ, MPDUQ) and HOL queue parameters must
>    be programmed by the host via new TLVs in WMI_PEER_ASSOC_CMDID. Four new
>    arch ops (peer_assoc, link_peer_assoc, get_peer_mgmt_flowq, get_peer_holq)
>    allow the architecture-specific datapath to participate in peer association.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Madhavan Ganesan (1):
>   wifi: ath12k: Refactor NSS handling to support firmware-advertised
>     capabilities
> 
> Ramya Gnanasekar (6):
>   wifi: ath12k: Refactor peer handling for Wi-Fi 8
>   wifi: ath12k: Introduce ml_ready flag for ML peer ID registration
>     tracking
>   wifi: ath12k: Prepare WMI to pass peer id and STA id for Wi-Fi 8
>   wifi: ath12k: Authorize AP self peer and use correct peer auth mode
>   wifi: ath12k: Add WMI peer assoc queue parameter support for Wi-Fi 8
>   wifi: ath12k: Add dp peer assoc arch ops and mac integration
> 
> Sriram R (3):
>   wifi: ath12k: update peer index translation and ML peer ID allocation
>   wifi: ath12k: Add peer create confirmation event support
>   wifi: ath12k: Add CUMAC device configuration command support
> 
>  drivers/net/wireless/ath/ath12k/core.c        |  72 +++
>  drivers/net/wireless/ath/ath12k/core.h        |  11 +-
>  drivers/net/wireless/ath/ath12k/dp.h          |  92 ++++
>  drivers/net/wireless/ath/ath12k/dp_cmn.h      |   6 +
>  drivers/net/wireless/ath/ath12k/dp_peer.c     | 171 +++----
>  drivers/net/wireless/ath/ath12k/dp_peer.h     |  39 +-
>  drivers/net/wireless/ath/ath12k/hw.h          |   1 +
>  drivers/net/wireless/ath/ath12k/mac.c         | 309 +++++++++++--
>  drivers/net/wireless/ath/ath12k/peer.c        |  65 ++-
>  drivers/net/wireless/ath/ath12k/peer.h        |   2 +-
>  .../net/wireless/ath/ath12k/wifi7/Makefile    |   3 +-
>  drivers/net/wireless/ath/ath12k/wifi7/dp.c    |   4 +
>  .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |  98 ++++
>  .../net/wireless/ath/ath12k/wifi7/dp_peer.h   |  18 +
>  drivers/net/wireless/ath/ath12k/wifi7/hw.c    |   7 +
>  drivers/net/wireless/ath/ath12k/wmi.c         | 433 ++++++++++++++++--
>  drivers/net/wireless/ath/ath12k/wmi.h         | 157 +++++++
>  17 files changed, 1270 insertions(+), 218 deletions(-)
>  create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
>  create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h
> 
> base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
> --
> 2.34.1
> 
> 

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

