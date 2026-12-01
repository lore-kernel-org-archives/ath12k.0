Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907C3606A320
	for <ath12k@archiver.kernel.org>; Tue,  1 Dec 2026 02:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jLrEAfVr;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ETR6oOiI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eMUC4qoz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NFGYLp5sw77Un1J/yxkTtv4a3w/04G5d+pISexz6McU=; b=jLrEAfVrPLT536
	clhQxMYDDS6b4h4uWomfZndZvBLYwnaomrj47GNcO+Jig7YGFWma2KMmzsbw/YCZ6GQoTfwY+zTuY
	aLcO9XcP6ArFy/wFv+/67DyHmqALlnCn7q4Lnwo/Eql84Gzxm1XcR7vqch/AwEnS9LUOUPbj6jUXq
	yhw9St8VrJzL01fMoGb+jdMjbvNyuKUSosbcQaGFW0K37iNdnE6whwGCbIo1yNxI8s7asPo6mmmD2
	0TqPc99TbVTzx/gsDV0wb1gLmFNb4AaWp4tcM2RMtGxnhhfGWCNpQ8N4jPb+pwxbpR3V+cuhvJIIJ
	8+kQU1j/M7mXTdgZFSdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDIi-00000006Hxa-39fM;
	Tue, 01 Dec 2026 02:09:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDIg-00000006Hwk-07iz
	for ath12k@lists.infradead.org;
	Tue, 01 Dec 2026 02:08:59 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10WcLB2550582
	for <ath12k@lists.infradead.org>; Tue, 1 Dec 2026 02:08:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NFGYLp5sw77Un1J/yxkTtv4a3w/04G5d+pISexz6McU=; b=ETR6oOiI/wxmh1fU
	iwYaLoHmDk+NcXk7Tu7089A/aw/oLy+XOF9wG8Ks5YqWxktHVrCeelktJhsJH+c0
	Xf0W5pTZISPj2sQqZ6l9coEdmNenzOxyTGy0cKq/kJuW0UX4y/tE1HeYbbxhByfx
	SSsmtipaAxT50N9J29kMG573qOBzqvdecgDjLyOH9GMc1pCinYlfLRho/6HX9G+1
	hmce9ulRr0C29troLdJyn2M9vB4Xhg8BnFOQRuGsZgIgsyLbfUNwE55cf2RMTyU8
	+Nko7x9+j77PSdRPdktpUNsJpP1mPMtrwo75HIAz8Tdfo2cMaEKrPkrQ8mYy4E3E
	bBetfg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx1d27-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 02:08:56 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so92230175ad.0
        for <ath12k@lists.infradead.org>; Mon, 30 Nov 2026 18:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796090936; x=1796695736; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NFGYLp5sw77Un1J/yxkTtv4a3w/04G5d+pISexz6McU=;
        b=eMUC4qozaWJYpUdBFiI+3cuXmg/kXAQbzhVEBcf6In3qX53Um5kg5KfPaeYbyUSh4X
         IqKxEaUL7+okP0TAzd/zCQIhFTzRhOJc71rZAfvlfe97dAnzho4xj9BDLkKgWThznrgC
         2nReCFaYVbdX7zxpu9VAMt+cbQ1hVV23dqdhyz863qsdVe6cRPcGO9Y+Osm+8bYwG0wt
         HM2H7KE0SN9tJAW/v/7GHy0eGPOD/T4CtygkOd+t0cXZN8AhHcB295WePiatG2MMMzOh
         nJt9+YZTzCsoQkT/lRsF3+/4fSW01bZiEaOtmSoEQSNxqlxS5BSv7H3ulHXCQl2UZyPc
         gGGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090936; x=1796695736;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NFGYLp5sw77Un1J/yxkTtv4a3w/04G5d+pISexz6McU=;
        b=gXaCpNmPcZh12FyeYdL3jdOAhUNnPdP61QAWNBFDhU/hFoerrXDS6qFHVZJli6aMkB
         nvLbHi1fy3yl4MaPxcKeI0DpWLD1XWiMiMxuMa+lik2Q1miXnnoKXv1OR96scT3RZLzC
         2UTc7CaHHkJSAevA/gQBWDqsii/ZZ/6VPuhx1r/JSw4V3nZdG/1oIBSxkTm3+TiuYwLu
         a+fHfwhDm1bFJBgvbMBteMS0zfongYB/R2Vus52q1pAl6KCRlFM8Zc+3ohdqajO+QXJW
         Yck1sBUu4rPMm/w7RdK2IsS3PZfBV/nXWQndYkppuLTFRZmMcI4UrS6FG+M4GUvnIpUc
         8I5Q==
X-Forwarded-Encrypted: i=1; AL+hErEJcPV8NnDvduj5OMw9Ok3yezedqFEjQjc4PkXmQ2EoXVM8Ro3xDX6OYuLxAgL0rzCqu5hLddM=@lists.infradead.org
X-Gm-Message-State: APuU4Z8ORO3mY21JFmsxY94qgqkrXwz1+whVEF38eJNAalkv2KKgW4n8
	LfnNXHsu6lpo+jtNglu1WzfPATzynKC4nEY/YgKu5Q9c8rVWYbvTJ7SSwbTOZ2YCt5L4O/apUVz
	wKDXt/jTqdkLBSW1dh/MceiU+/weEG7RsXh7La9epdQmuDYqGiuUziS0UUSxerFir5Ke1c7wz
X-Gm-Gg: AZFdTZcoS6xkk2emz3xALABBRx5hvJ7bdrjRX6m4vfvq5ZwFDh0cNYTjSFLa1pER/hr
	4BsdmfzYv9fQi7lC3Q6HjXjLUn2D23MD8zuJxa7UTCqH74jWkdlRdZXGCMB9nn94Oy7iqR2dMXr
	GyUrgKQiLbeXdhoaiKk6S5e6cVliaErBMF49un2JqviYZlc7XcBP/0HwkuQxCcdGmp1VtyucPLq
	eiqe5NG5qe/CXAoS01kmWHPAyd2Qm5zK5CkH9yvtuSXWtEo39PILbw29Zp9RYQoHOoF2hp3p6NR
	uRpRFirRc8yS+rD0hQtqe9I3PrVhYh1nHUcTTAIa1FOYSKacT6+A3CgUXRGKJQwnf465akRgpZE
	2/ZG4yknK1nfdFlWOstp3unO/HCrwS8QHA4vk9uuP2PN0TO6GPZ7Ym+faZ1gtRqy3KH/0GY7Rz4
	aHYm2wUJz411UfHLB/90KI2CIrSWBqzsSJs6m4jQjhxtuqrw==
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr34087369a91.10.1796090935561;
        Mon, 30 Nov 2026 18:08:55 -0800 (PST)
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr34087351a91.10.1796090934977;
        Mon, 30 Nov 2026 18:08:54 -0800 (PST)
Received: from [10.133.33.222] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm58098114a91.10.2026.11.30.18.08.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:08:54 -0800 (PST)
Message-ID: <e2ffe147-9561-45be-96d4-c439c3dad384@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:08:52 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [hekatombe@gmail.com: ath12k: QCC2072 missing board data for ASUS
 UX3407NA and UX3607OA]
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        ath12k@lists.infradead.org
References: <r3tn3bnqvcf5zdigli3gvcb3jez4al64c2grtxso4hw476mguz@srktt5cek7nt>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <r3tn3bnqvcf5zdigli3gvcb3jez4al64c2grtxso4hw476mguz@srktt5cek7nt>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0e2c38 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17 a=pGLkceISAAAA:8
 a=IkcTkHD0fZMA:10 a=4XcMWytRO3AA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=enpQ8CUJyoaxCQXRf_EA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: LeCm7b_tp_OcqFRENfUJCe8xBSxjMyHL
X-Proofpoint-GUID: LeCm7b_tp_OcqFRENfUJCe8xBSxjMyHL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX5kWeHhZOPQ61
 hQZWSwaKgBUCkbTkXBUVWXxsOXpr4mX+gQkOew07txiG+obLox/tL7diNOqoKKMSY7mE4TPfw2p
 +VuV5XF0gQNsaS7qmD2dtTicca8aE24=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX6TcCW/l8X34Z
 SXPpWydxgddA8UY2kPMyzb+bDAJa3zcZO6MrqI8K2j8MlTgswjphrEwrz0u5tmR9gf4Y1Jr0wB0
 oPVy0fHtPDSkcuP9bjYXBXsbPbnKsfMkY+pbxSqY8J05WvUUcQRyDlcFtohcp9BX3VKsF0rs5Qc
 YufZl8lnADkUxjipj7H3XMLQFbD58zXAj592TpbdnmmonUkDbwHo45supOVrfprh9xKvQblXCN+
 Q2O7D3ySTtRy+rlN55ZF5xNcT30dLxQrK/cbUswTLnCh/5mFpWO9Tyl5wMeLRG+EdQI7JWSEydR
 KIijtA9wVkpZBymap8l+QTCbrRDj4qA6Kzc6xfkx9qdff0dUoBc1uQ8uEobNsF5HvNfE4IR4KSp
 uu5HxCPnM7RWfEw6W2OIvUC+B5H69qu3ELL/NNKjXMd+13qr8Qq3Qb3TKfz32q+6el4/4UJIxrO
 MrHvYq2IsfTwkTacUng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_180858_076870_BA0CE14E 
X-CRM114-Status: GOOD (  16.28  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 9/7/2026 7:50 PM, Dmitry Baryshkov wrote:
> ----- Forwarded message from Troels Vognbjerg <hekatombe@gmail.com> -----
> 
> Date: Sun, 6 Sep 2026 15:18:05 +0200
> From: Troels Vognbjerg <hekatombe@gmail.com>
> To: linux-firmware@kernel.org
> Subject: ath12k: QCC2072 missing board data for ASUS UX3407NA and UX3607OA
> Message-ID: <CAPMyOuCk7SEhPvcNNQ3ZMUf=uH=e3Pp0NHf6zLoakrSvL4qEoA@mail.gmail.com>
> 
> Hi
> 
> I have been working on getting the Wifi working on a pair of Asus
> UX3407NA and UX3607OA laptops.
> Both came with QCC2072 WLAN cards.
> The current linux-firmware (2026-08-10)
> "ath12k/QCC2072/hw1.0/board-2.bin" does not contain board names for
> these devices:
> PCI vendor/device:       17cb:1112
> subsystem vendor/device: 105b:e14f
> qmi-chip-id:             33
> qmi-board-id:            255
> 
> The current firmware will work with both laptops if I add the
> following two lines to ath12k/QCC2072/hw1.0/board-2.bin:
> bus=pci,vendor=17cb,device=1112,subsystem-vendor=105b,subsystem-device=e14f,qmi-chip-id=33,qmi-board-id=255,variant=UX3407Q
> bus=pci,vendor=17cb,device=1112,subsystem-vendor=105b,subsystem-device=e14f,qmi-chip-id=33,qmi-board-id=255
> 
> Relevant dmesg from the UX3407NA laptop before the modification:
> [    4.435741] ath12k_wifi7_pci 0004:01:00.0: BAR 0 [mem
> 0x78400000-0x785fffff 64bit]: assigned
> [    4.435805] ath12k_wifi7_pci 0004:01:00.0: enabling device (0000 -> 0002)
> [    4.435838] ath12k_wifi7_pci 0004:01:00.0: Wi-Fi 7 Hardware name:
> qcc2072 hw1.0
> [    4.439197] ath12k_wifi7_pci 0004:01:00.0: MSI vectors: 16
> [    4.994025] ath12k_wifi7_pci 0004:01:00.0: chip_id 0x21 chip_family
> 0x4 board_id 0xff soc_id 0x40292100
> [    4.994038] ath12k_wifi7_pci 0004:01:00.0: fw_version 0x100581de
> fw_build_timestamp 2024-09-11 23:52 fw_build_id
> QC_IMAGE_VERSION_STRING=WLAN.COL.1.0.c2-00074-QCACOLSWPL_V1_TO_SILICONZ-1
> [    5.001274] ath12k_wifi7_pci 0004:01:00.0: failed to fetch board
> data for bus=pci,vendor=17cb,device=1112,subsystem-vendor=105b,subsystem-device=e14f,qmi-chip-id=33,qmi-board-id=255,variant=UX3407Q
> from ath12k/QCC2072/hw1.0/board-2.bin
> [    5.001281] ath12k_wifi7_pci 0004:01:00.0: failed to fetch board
> data for bus=pci,vendor=17cb,device=1112,subsystem-vendor=105b,subsystem-device=e14f,qmi-chip-id=33,qmi-board-id=255
> from ath12k/QCC2072/hw1.0/board-2.bin


the required BDF has been merged into linux-firmware.git, please have a try.

