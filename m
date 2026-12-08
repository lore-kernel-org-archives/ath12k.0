Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD17606A31D
	for <ath12k@archiver.kernel.org>; Tue,  8 Dec 2026 05:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JG3iEykb;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IEK5CP0g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZNu8PTm4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZMXKQHXocqDgw2PJg9fOBRfV2wJbHfkr/fnJinUZvAE=; b=JG3iEykb+qaMae
	AfekXoEHSHrF3D7OeAtvG24JODQ7d/EBwe4OtCrUNwYN1kWzgzSSVqUcFcbC/Em6ldAqWEaZvTLJ8
	x5Kl2f6S8sGNjv+Zr5vRrx5WOIy2j2/qmVOHqm3/BSPg036FoU+7pWqbr/woORABClrpbN0aEPleI
	SsrjyBPf/VtglwD2WAwuTh+T89W+GuyhfDF2kJ6gg9H1bs9i32iPS67yubMYn8C/GUVw1EYN4EJMY
	oqCz36jpSRMN8W81aYHPDxWPpjdm89EnI+k0loIXgiIYNzcSQC7GxIX0E1i8z3HtcuZf8HNotyu3s
	BzQrShQtQyEWyC6xhIZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanlt-00000008ELT-3nCT;
	Tue, 08 Dec 2026 05:29:49 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanlr-00000008EKr-0qhT
	for ath12k@lists.infradead.org;
	Tue, 08 Dec 2026 05:29:48 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDLjQ4098356
	for <ath12k@lists.infradead.org>; Tue, 8 Dec 2026 05:29:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZMXKQHXocqDgw2PJg9fOBRfV2wJbHfkr/fnJinUZvAE=; b=IEK5CP0gn+m4kMLx
	/IkNbjvhNLMmblr0abLfnTld5I4+weop1JhmlInf2Bz4kwKNtweiw9ZwVGN1WI5Q
	LXn7HDv45787wucK2CHtY+dcOr/ojzgbAt/54J4xu62Bo1D2xJ+fXAzYjtnEaWUV
	9ye1ZMzwcp8/kdxEjTnVzazefVA26Ha0kgVwjatSWTmVRoN+8Oo98DXzMPKZU0Yu
	yYyMk76SGUK83GUETUJaf5r0jNkD5PioaRGn/OrNhSHEPKi1Bfn5t7jL7H8bQPqH
	BIjw4ALbo0pJcH/PrI0vUNhKr2GVyIlxAxq0w520FJhLvJVhm32Cn0OLXsRjAxog
	s3g07w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fhdnv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 08 Dec 2026 05:29:45 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so4395663eec.1
        for <ath12k@lists.infradead.org>; Mon, 07 Dec 2026 21:29:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796707785; x=1797312585; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZMXKQHXocqDgw2PJg9fOBRfV2wJbHfkr/fnJinUZvAE=;
        b=ZNu8PTm4BtHRBor6fHwutVEDlXyU2FtJbkP3j8xXqLlb5TzR/pkf68ycFSFaSVTTl0
         5ZagxhXljxqJz5TgU7kFljfuY48wv/Q3kf8CNYD6BAh/lCivaMevGEG+PtKcQ9McqBGz
         WGtKQdH+ESOv6VnES8iUW4I2cL7G2Aatx/ZhPhzw+3rrqqH4WkuDkxBmFJoK7AAyMz3k
         vYZCFaLXjFiBbAicvy5xUcwka4ZPDzcN47NBrY1VGDlKLtscRllfn1LU7TZTd7CaPAhv
         Xz7G8tkavS3n2zwq3bnmjYoDpPQGT65F0TFcVPvxmlX7j1UkQN0BIILJ1akDEeXLB/+n
         Y6eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796707785; x=1797312585;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMXKQHXocqDgw2PJg9fOBRfV2wJbHfkr/fnJinUZvAE=;
        b=MEqb2Std1qwy/8WyGq+LhIFcF35X5BnMtFg7i/V/hiJ3HAJbAZsYWEnZ75KJhfdoL6
         8YI0JvW2qBqmC6O2bNEj33KQGta1AuKyoE11qPsHQWJxFumoPumf5Xk+FNjcz3+Kz7p+
         GxxhZ4qlvUZ5+ucdE1ANHnFwWeq0/QPUY81tlT/f/oJIJlcfyvn5boHvPy+EaTn9eHN5
         RY6YZ5RlOVNWuQ9a6u4r0esRPDbaIaM7QY2jFuqgL5bd04gpCnClBw7HQWTVEJNXxMWQ
         //u+HngOFFQNiNb4V/M1LcnIzf5GuuCiCwEnWQUpAfOT0Iq6PcH86QbwTFhUSPHhLA6G
         lbJA==
X-Forwarded-Encrypted: i=1; AL+hErEdYM858LoUqVE2k6spt9MrnoA9FV0Xafzo9C5miDlU2igBj+uxLr5nvFUfaCMI432LZpmuNhA=@lists.infradead.org
X-Gm-Message-State: AB4q+uG1R2otJfMGpIBCkthMFG9Dr6Bu+5PmngQPjSEN+Q5+0zJjUs8j
	6EDmkxsQovt0Qm+McZndKvhvIit2fVOXsNo0B8ZGgeTmEg7pMFmqZlWzwsTltH8AWU8SwEXLGJ+
	qsLKYbbQJp25xsX53INtE3jMzHgO9J2CWXelmAqzJiF44M2U5cgNY1uJGWLt7+URA
X-Gm-Gg: AZFdTZfK0jJYaQCVAFwy8jyi5ulWYRxIXrrQdH++C00XFBb9PojWDY+lqnzPytxWpOs
	VUV8lozK8Y+t5tnYNW5a247qJPH5K2x0UONKpT1cZtoaFYCg76HcrReE+5go9S0hd7ZlbmkL42h
	fbXo6poYl5NCVpzeNFaB7P5qjSvbV0dZ2fbzeAjBSLR+X80FvZtoVCsgVuWFN6MLMTzqg1ho+mo
	usxRX0JbRM2wOVFGHCiTBVdQ53rtNd6EvvYJcBiwnBzSOtLzMRFaguaZCnEFpDOtrk2LkLv5ZOl
	R4hqqFUUbrs6S6D/BYGHbvZYlW5ePCUlvVL5voaUt3gHjb1Sy/jtjfPHENQ5PFxa5ZM5C7iomtO
	FaANZvbrDDkBXuKKlkxcxwxNUMvpWFM/JX0wKwF+382/fAi09IwkPtwJO2i6NXcdUXUauUbNHVj
	3aZ6DgMaPebB1n4qnhmD1N
X-Received: by 2002:a05:693c:830d:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-3875212957fmr13080562eec.13.1796707784772;
        Mon, 07 Dec 2026 21:29:44 -0800 (PST)
X-Received: by 2002:a05:693c:830d:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-3875212957fmr13080542eec.13.1796707784198;
        Mon, 07 Dec 2026 21:29:44 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm74039690eec.7.2026.12.07.21.29.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:29:43 -0800 (PST)
Message-ID: <1dfc912c-8f4f-4536-8c02-4d281fc3e3b8@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 10:59:40 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next 00/10] wifi: ath12k: Prepare ath12k driver for
 Wi-Fi 8 Control path Changes
To: Sriram R <sriram.ramachandran@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 5XcEzXjLSf4l7-uXzHo4XFdhgNbk03rw
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b1795c9 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=6894LGJ6e5N8ICe1c-wA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMSBTYWx0ZWRfXzUEmW/RtN7bW
 fRhBHrj/HeWW3s4wdTpsqqZmzC6lXEaLkuReUXx9tQSRMj0bU/L3OS6LYrZghO4NicWPshBDyFk
 1z2NjBLukC0b9B0RW4JLQk55F4y85rg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMSBTYWx0ZWRfX+mmTpYl2SFFi
 +iemHLZzCw8M7aOjJwdQ7u+gCSLhVGanGykh+RPbx5qwzXE/db72vMHXml95bR6b0Bv2kf/LBQe
 TJabdIpwcH+MayR1lDjBmYwjHEPHL+dF9Gqq7XBdQchVPBN0YZEVMLUoE43RfOoRt9YS4D7rIOU
 80y6VVd5wW0qVTmEhzi2O7Aj55gjcpQf6Nd1AF2gyISKl8/gP9O3Vzz2EsCNZLe4mjY//OuVWXo
 CibiJyiqqKuNlvpympGd0kJ+UbASpGGsL4H7kE6TRZjqaVXYvJo6JcKDKkqhDiG/r9HK0Gz4sl4
 mrO81EHbtWwLO/6M6men4gCptvvt2e0krK9miIollYXZky6Z3bU51VYwMQBxKa+11E3PGjlmbcp
 5SG+PzjfmyQW2SfutAH0ZnWkZgHwPOSlPXh0qvXVyg2r3MZIIGk9orGGnZkM8LvX+Bi0lOpGmu6
 D97flY+Wt8QMPQIHCWQ==
X-Proofpoint-ORIG-GUID: 5XcEzXjLSf4l7-uXzHo4XFdhgNbk03rw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_212947_257769_EAB617B5 
X-CRM114-Status: GOOD (  19.32  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 03-12-2026 10:06, Sriram R wrote:
> This series introduces the Wi-Fi 8 (QCN9575) control path peer management
> and association support in the ath12k driver. Wi-Fi 8 firmware introduces
> several architectural changes compared to Wi-Fi 7 that require corresponding
> driver updates:
> 
>   - Peer lifecycle management is now architecture-specific: Wi-Fi 8 requires
>     its own peer create/delete path while Wi-Fi 7 continues to use the
>     existing common path. Peer operations are routed through arch callbacks
>     so each generation can provide its own implementation without modifying
>     the shared path.
> 
>   - Peer ID assignment shifts from firmware-assigned to host-managed: Wi-Fi 8
>     uses a unified global peer ID space (sw_peer_id / hw_peer_id) allocated
>     by the host before WMI peer create, eliminating the HTT peer-map event
>     wait that Wi-Fi 7 relies on. A global_peer_id_supported flag on ath12k_dp
>     distinguishes the two models. QCN9575 does not support peer unmap event as
>     well, the corresponding link peer deletion will be handled in later series.
> 
>   - Peer create confirmation now comes via a new WMI PEER_CREATE_CONF event
>     instead of the HTT peer-map event. A per-architecture map_event_required
>     hw_param gates which confirmation path is used.
> 
>   - Multi-device group coordination requires CUMAC (Central UMAC) configuration.
>     The driver selects one device as CUMAC via WMI_PDEV_SET_CUMAC_DEVICE_CMDID
>     during hardware group initialisation, gated on
>     WMI_TLV_SERVICE_PDEV_SET_CUMAC_DEVICE_CMD_SUPPORT.
> 
>   - Maximum NSS capabilities are now advertised by firmware via a new
>     WMI_MAC_PHY_CAPABILITIES_EXT2 TLV, allowing hardware chain count and
>     firmware NSS limits to differ (e.g. QCN9575 5x5 hardware with 4-stream
>     firmware limit).
> 
>   - AP self peer authorisation is now required explicitly by Wi-Fi 8 firmware
>     before traffic can flow. The driver authorises the self peer during vdev
>     bringup; this is a no-op on Wi-Fi 7 (confirmed with firmware team).
> 
>   - Management frame flow queues (MSDUQ, MPDUQ) and HOL queue parameters must
>     be programmed by the host via new TLVs in WMI_PEER_ASSOC_CMDID. Four new
>     arch ops (peer_assoc, link_peer_assoc, get_peer_mgmt_flowq, get_peer_holq)
>     allow the architecture-specific datapath to participate in peer association.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Madhavan Ganesan (1):
>    wifi: ath12k: Refactor NSS handling to support firmware-advertised
>      capabilities
> 
> Ramya Gnanasekar (6):
>    wifi: ath12k: Refactor peer handling for Wi-Fi 8
>    wifi: ath12k: Introduce ml_ready flag for ML peer ID registration
>      tracking
>    wifi: ath12k: Prepare WMI to pass peer id and STA id for Wi-Fi 8
>    wifi: ath12k: Authorize AP self peer and use correct peer auth mode
>    wifi: ath12k: Add WMI peer assoc queue parameter support for Wi-Fi 8
>    wifi: ath12k: Add dp peer assoc arch ops and mac integration
> 
> Sriram R (3):
>    wifi: ath12k: update peer index translation and ML peer ID allocation
>    wifi: ath12k: Add peer create confirmation event support
>    wifi: ath12k: Add CUMAC device configuration command support
> 
>   drivers/net/wireless/ath/ath12k/core.c        |  72 +++
>   drivers/net/wireless/ath/ath12k/core.h        |  11 +-
>   drivers/net/wireless/ath/ath12k/dp.h          |  92 ++++
>   drivers/net/wireless/ath/ath12k/dp_cmn.h      |   6 +
>   drivers/net/wireless/ath/ath12k/dp_peer.c     | 171 +++----
>   drivers/net/wireless/ath/ath12k/dp_peer.h     |  39 +-
>   drivers/net/wireless/ath/ath12k/hw.h          |   1 +
>   drivers/net/wireless/ath/ath12k/mac.c         | 309 +++++++++++--
>   drivers/net/wireless/ath/ath12k/peer.c        |  65 ++-
>   drivers/net/wireless/ath/ath12k/peer.h        |   2 +-
>   .../net/wireless/ath/ath12k/wifi7/Makefile    |   3 +-
>   drivers/net/wireless/ath/ath12k/wifi7/dp.c    |   4 +
>   .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |  98 ++++
>   .../net/wireless/ath/ath12k/wifi7/dp_peer.h   |  18 +
>   drivers/net/wireless/ath/ath12k/wifi7/hw.c    |   7 +
>   drivers/net/wireless/ath/ath12k/wmi.c         | 433 ++++++++++++++++--
>   drivers/net/wireless/ath/ath12k/wmi.h         | 157 +++++++
>   17 files changed, 1270 insertions(+), 218 deletions(-)
>   create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
>   create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

