Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32296606A31A
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 01:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vwCpgnkL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hT8dED6J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y3SG+XOr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YVJxS2NjS/sJQDpuA/OVXi7NtlZNmFYG8Rf+7Ovup3k=; b=vwCpgnkLbLSlO9
	sGV/Tc/osdkV9+hOgPDhjn8dZgL5i5pmM1xBnwiv0+NeabU9QpjrtlwCf3QRrVq1TXEeQ2zn99RQf
	dd4k0LzyfaGJND0ZahRJ0env9cLA6L9QA21W1+woafhTec3FyVmzdM7Cox47PsZ67yMcMFQcvk9Gv
	dWX9DTJ+q1c+evj6vdnI6Yr3vOGeUYV1NLPMNnn/yGUcoA9gGDsO2bUk9cu6IywX1JskEHRS0rT/G
	t6CDkGbtQQ3GtD80B0RLwgjaSmq3avjZ3e6zG2PAfBKozNQnz65wmcU4i90MvGgRANHSYtx/kTtCx
	CydTEP45Z+YDmvUU4QTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZXH-00000009v0j-3J4r;
	Wed, 02 Dec 2026 01:53:31 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZXE-00000009uze-0EH0
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 01:53:30 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NVntR2709409
	for <ath12k@lists.infradead.org>; Wed, 2 Dec 2026 01:53:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YVJxS2NjS/sJQDpuA/OVXi7NtlZNmFYG8Rf+7Ovup3k=; b=hT8dED6JjSWp9gdP
	N+VlX+5DrXYYqWSAZMDFaDNC7ms0tYW4Gxf5DuFUmnje14NCarLKUbAjgblRT0lt
	lz9koYRNy5v0SmTLpekt6CqjRwHkUVVFWGba/LXu49C1zGVDerR1xSI6u6HyKOyS
	WIixq36EEmTHfU71am8Ur0kQkECayIuj+H/p95xocHShVCL0fD3OVWpKgnQmqtuA
	iovzil0epndMcxebhcKhIiGP3xazgUG9tv/EQq9IVlspeRvX/tTASdCiV065lKt0
	Dn44S2tTc1vz9qI/dpapY3+i0HQlY7ReMYd0tRuq1rguxl3xCCgCqouDGFrcN0xO
	i2Rx7g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k196gn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 01:53:26 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b930598cf0so24190337b3a.1
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 17:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796176406; x=1796781206; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YVJxS2NjS/sJQDpuA/OVXi7NtlZNmFYG8Rf+7Ovup3k=;
        b=Y3SG+XOr1vgXmYyl2dEJQvQQSeby7Muud6F9icaV3q75uHyNdmSHQhnTWXJ5qTQQG8
         g7cZini1JAmOqyFtOJSY99dXEAzYVJKRQaUnjATrjycY+JO/gstXK0xcLpd/fKcnQ1Cg
         aoHK5P8GuI1H63/Z7XfT3aFDy5nbahJsMarf+rEUjp6aufZ0hiDy/qCPFwI/G46bL15I
         86ETruvrcUJZalfIA4wmBhVbtvhBNML5QsrbMAhCn5jyOJVDNzkjeC0L+4lOrTHinvRy
         5oa/D44hysaavuFBWM+g3n72rIdYLLag/IuAlXpRHNlp4iANN5T5UuebESZFBW8RbOid
         g+uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176406; x=1796781206;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YVJxS2NjS/sJQDpuA/OVXi7NtlZNmFYG8Rf+7Ovup3k=;
        b=Y5RPTLUBHrF5qy4zgA+gjqj/lwK0JQZ0C6RBkaHmoyv2miM4eGjfsikLzVx/Z86e+E
         Px90HLvNosBs6fcuNzMV7iNu+QxyzyMvgGtyjtzZ6s+q6ugcBM7UJjo0DusaXCXgAu9Q
         B14fJaEyH04hI1dUvsuV/VqW0hORIDieTHU7y/yiMX4kSPxZYshxHFiRp4o4gOid6Rx+
         B9WhlfiKqIp+lSVYPE5TKyTmYXGc/7JstgafrxMuDGlfps/zxwgZdp44ain1fd3OCHbq
         3CGN0PuwBta7VFOnGgI8mTyxnOUE/ZJNW7ni72OObU8sbyZLWcDbJh4n5U55Rfg0sLJh
         yrvg==
X-Forwarded-Encrypted: i=1; AL+hErFwlLxCFrgeLpefT/ZZ+tfv3N41LGyfjV0lF8lT+q1ctedk3OgGZhxiTzXQIqIhzz/c5wOfd6A=@lists.infradead.org
X-Gm-Message-State: APuU4Z/rBTAMjlFZsg1DkchDFM6Rsxkm5n2C6wgVsALbPq2CUnzMkRsq
	Dhejwrf+mIccwuQYl83/LLbsk1/r6FWpqIc8oxBbMObUKfLtR05jQNlsuM6NB25RLCzdjyLTX4o
	BAEBzhFGHCqTDyz/G6PNNMMYiZIRwScUr2NiIP5FkLx3rGV/ptkocJCVChI9f45lB
X-Gm-Gg: AZFdTZcHVMOzLH66fwx8fQ5MLTWWm/8nELIWdA0s383Wrlw/5oJrX36WIinO5LxhQAi
	gOv+gq5VH6PWNJzs8TnPU+drwdxXm4OpE4RBa4cpgV/CYFZ9sI3a2DJTIj37mL3zt8Bf8RrbVpr
	bvVNKlEYyt5KyKTjK9xRv7jevBWHgol4Dp1Q6BXUBkeApixaBzSNWCa7nXEu0Ply0PX7Ko5SVS/
	3Y4c+xvSv0IoWhhlYLELfczNy47JocVF1CMVxPljZmErDCdkOqvzr4N9uwLJVksjgtmo60PE1b4
	FNjY/e7lF9Q4T23p4WRH1i1pRXUV1GO4k5s2Com3+neDWiMRJ7P/nJqgUdUhi2cdKSw7Wog99xO
	xeU9v/k26etjZXVt/asTqQ2HFQhB41cLExy0h448IigV9yHwhPXAHxdqswJA3o590+7pdbvX6qc
	jo2qDfVZ0LwxuupeqJMG83MvgXk39Igwm2UnedTh0JO1A=
X-Received: by 2002:a05:6a21:493:b0:3db:4e0a:df51 with SMTP id adf61e73a8af0-4014b65da7dmr43466975637.22.1796176405532;
        Tue, 01 Dec 2026 17:53:25 -0800 (PST)
X-Received: by 2002:a05:6a21:493:b0:3db:4e0a:df51 with SMTP id adf61e73a8af0-4014b65da7dmr43466953637.22.1796176405006;
        Tue, 01 Dec 2026 17:53:25 -0800 (PST)
Received: from [10.133.33.61] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c8707792e8sm21236618b3a.7.2026.12.01.17.53.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 17:53:24 -0800 (PST)
Message-ID: <833718a6-b964-45a2-9e69-acf98bd24de6@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 09:53:19 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v4 00/14] wifi: ath12k: add initial Wi-Fi 8
 support for QCN9575
To: Madhavan Ganesan <madhavan.ganesan@oss.qualcomm.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Jeff Johnson <jjohnson@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling
 <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org,
        ath12k@lists.infradead.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev
References: <20261124-wifi8_qcn9575_bringup-v4-0-1f5b87ece6a3@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261124-wifi8_qcn9575_bringup-v4-0-1f5b87ece6a3@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: YXbipRPQLpjTVLmrd3StPPZDNFbv7k8n
X-Proofpoint-ORIG-GUID: YXbipRPQLpjTVLmrd3StPPZDNFbv7k8n
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0f7a16 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=stkexhm8AAAA:8 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=JfrnYn6hAAAA:8 a=BwtDmdOm_RcmM6cCN5sA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=FO4_E8m0qiDe52t0p3_H:22 a=pIW3pCRaVxJDc-hWtpF8:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwNyBTYWx0ZWRfX+y+eD/wHUnEj
 x4QJO3yJ2EtDrrdAugeqy15NowIp9V+mYCZViTDjczpVTYd6ZGagBsD/hymEf88CK4xsAc0pQko
 N2KJ6yD/6A/bowMstCe1iZQrmXq1LeimKu5Ean+etoze0a5EvrKEcvyXWq9w9pnLctN72+XWlYg
 WZXIfsxwKAqQNON4c5DaMQyjFBD38FRCl+4v1W0GWa0HFM05Fefb0y6TXXJx8ZS53NLzI65J18e
 I+Ut+dOpQy1NTbQLLOPl75CIqC5rCTOz+EnvM/dymQQHj/aY70oOzAQlLUC29Qu+gfUT6SyN7vH
 pguNjpBoof+UQ12QAbdaAM9kYoosa15jSeBivtvP6d51GfRlpOeUrSthk7c0WSuXGJu0jFBfymW
 OCJCzd9frIH2ePR3i2+0Rozq+xPOClYrJqQ8kgZTQroD56Xquh7vx4hpME3rSwLezwRfVpMBt4G
 OyNP3QNizCFWPw1Anlg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwNyBTYWx0ZWRfX37O+6z9uG/iJ
 BJCyqGXW5/qHE8LY4mscNN79vt1p/+IRkHJd4Kk+esenCBUnh1nlHtV/+u1g4EVZDyaaXXKh1ms
 eiL8wQJJydlWT+CAw2wmGTTgMkPxEP4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020007
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_175328_238203_84F971DE 
X-CRM114-Status: GOOD (  29.10  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/25/2026 12:43 AM, Madhavan Ganesan wrote:
> QCN9575 is a Wi-Fi 8 (802.11bn) PCIe target that represents a new
> hardware family distinct from the existing Wi-Fi 7 devices (QCN9274,
> IPQ5424). It supports 2.4 GHz, 5 GHz, and 6 GHz bands across upto two
> radios.
> 
> This series adds the initial bring-up scaffolding needed to register
> QCN9575 with the ath12k driver. No protocol-level 802.11bn features are
> enabled yet; the goal is to establish a functional base with the new
> ATH12K_DEVICE_FAMILY_WIFI8 family tag and a dedicated wifi8/ subdirectory
> that follow-up series can build on.
> 
> Patch 1 moves the PCI window register constants from pci.c into
> per-device structures, so Wi-Fi 7 and Wi-Fi 8 can each define
> independent window layouts instead of sharing one fixed set of
> constants.
> 
> Patches 2 and 3 extend the shared QMI layer: a larger WLAN config
> message to describe the CE and service pipe count QCN9575 requires,
> and support for downloading an extended firmware binary.
> 
> Patches 4 through 12 introduce the wifi8/ subdirectory with its own
> Makefile, followed by the hardware scaffolding: hw_params, HAL
> register table, HAL ops and descriptors, unified firmware image
> support, MHI channel/event config, CE and service pipe map, WMI
> resource config, and hw ops.
> 
> The final two patches integrate QCN9575 into the driver: a mac80211
> ops skeleton is added and hooked in, and the series closes with the
> Wi-Fi 8 PCI driver scaffolding. QCN9575's device ID is intentionally
> left out of the PCI id table in this series, so the module builds and
> links cleanly but no physical device can match and probe; the id
> table entry lands in the follow-up CP/DP series once the device is
> actually functional.
> 
> Each patch compiles and links cleanly on its own; where follow-up
> patches fill in callbacks, stubs are used to keep the tree
> bisect-safe.
> 
> This series has been boot-validated on internal firmware version
> WLAN.WBO.1.0-01410-QCAHKSWPL_SILICONZ-1 together with the remaining
> Wi-Fi 8 enablement patches (CP, DP setup, MAC datapath) that complete
> device bring-up; those patches will be posted as a follow-up series.
> 
> In addition, each ath12k driver patch contains Tested-on: tags for
> existing platforms where it was verified that there are no
> regressions.
> 
> ---
> Changes in v4:
> - Dropped patch "dt-bindings: net: wireless: add ath12k wifi device
>   QCN9575" per Krzysztof's review comment.
> - Link to v3: https://patch.msgid.link/20261118-wifi8_qcn9575_bringup-v3-0-9875d2a3953f@oss.qualcomm.com
> 
> Changes in v3:
> - Replaced u32_replace_bits() with a plain AND/OR in "refactor PCI window selection to per-device layout" to fix a build failure.
> - Link to v2: https://patch.msgid.link/20261118-wifi8_qcn9575_bringup-v2-0-d81a3046290e@oss.qualcomm.com
> 
> Changes in v2:
> - Addressed sashiko's review comments in patch "refactor PCI window selection to per-device layout"
> - Link to v1: https://patch.msgid.link/20261112-wifi8_qcn9575_bringup-v1-0-3f30fbc2bb69@oss.qualcomm.com
> 
> To: Johannes Berg <johannes@sipsolutions.net>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Jeff Johnson <jjohnson@kernel.org>
> To: Nathan Chancellor <nathan@kernel.org>
> To: Nick Desaulniers <ndesaulniers@google.com>
> To: Bill Wendling <morbo@google.com>
> To: Justin Stitt <justinstitt@google.com>
> Cc: linux-wireless@vger.kernel.org
> Cc: devicetree@vger.kernel.org
> Cc: ath12k@lists.infradead.org
> Cc: linux-kernel@vger.kernel.org
> Cc: llvm@lists.linux.dev
>  
> ---
> Madhavan Ganesan (14):
>       wifi: ath12k: refactor PCI window selection to per-device layout
>       wifi: ath12k: add extended QMI WLAN cfg for CE and service pipes
>       wifi: ath12k: add QMI support for extended firmware binary download
>       wifi: ath12k: add Wi-Fi 8 directory and base module scaffolding
>       wifi: ath12k: add initial Wi-Fi 8 hw params and init helper for QCN9575
>       wifi: ath12k: add Wi-Fi 8 HAL register table and hal init hook for QCN9575
>       wifi: ath12k: add Wi-Fi 8 HAL ops and descriptor definitions for QCN9575
>       wifi: ath12k: add unified firmware image support for QCN9575
>       wifi: ath12k: add Wi-Fi 8 MHI config for QCN9575
>       wifi: ath12k: add Wi-Fi 8 CE config and service pipe map for QCN9575
>       wifi: ath12k: add Wi-Fi 8 WMI init for QCN9575
>       wifi: ath12k: add Wi-Fi 8 hw ops for QCN9575
>       wifi: ath12k: add and hook Wi-Fi 8 mac80211 ops skeleton for QCN9575
>       wifi: ath12k: add Wi-Fi 8 PCI driver scaffolding for QCN9575
>  
>  drivers/net/wireless/ath/ath12k/Makefile           |   1 +
>  drivers/net/wireless/ath/ath12k/ahb.h              |   6 +
>  drivers/net/wireless/ath/ath12k/core.h             |   4 +
>  drivers/net/wireless/ath/ath12k/fw.c               |   8 +
>  drivers/net/wireless/ath/ath12k/fw.h               |   1 +
>  drivers/net/wireless/ath/ath12k/hal.h              |  10 +
>  drivers/net/wireless/ath/ath12k/htc.c              |  18 +-
>  drivers/net/wireless/ath/ath12k/htc.h              |   8 +
>  drivers/net/wireless/ath/ath12k/hw.h               |   5 +
>  drivers/net/wireless/ath/ath12k/mhi.c              |   4 +-
>  drivers/net/wireless/ath/ath12k/pci.c              |  46 +-
>  drivers/net/wireless/ath/ath12k/pci.h              |  11 +-
>  drivers/net/wireless/ath/ath12k/pcic.c             |  27 +-
>  drivers/net/wireless/ath/ath12k/qmi.c              | 484 ++++++++++++++++++++-
>  drivers/net/wireless/ath/ath12k/qmi.h              |  73 +++-
>  drivers/net/wireless/ath/ath12k/wifi7/ahb.c        |   6 +
>  drivers/net/wireless/ath/ath12k/wifi7/hal.h        |   9 -
>  drivers/net/wireless/ath/ath12k/wifi7/hw.c         |  14 +
>  drivers/net/wireless/ath/ath12k/wifi7/pci.c        |   4 +
>  drivers/net/wireless/ath/ath12k/wifi7/pci.h        |   8 +
>  drivers/net/wireless/ath/ath12k/wifi8/Makefile     |  10 +
>  drivers/net/wireless/ath/ath12k/wifi8/ce.c         | 404 +++++++++++++++++
>  drivers/net/wireless/ath/ath12k/wifi8/ce.h         |  13 +
>  drivers/net/wireless/ath/ath12k/wifi8/core.c       |  31 ++
>  drivers/net/wireless/ath/ath12k/wifi8/hal.c        | 434 ++++++++++++++++++
>  drivers/net/wireless/ath/ath12k/wifi8/hal.h        | 171 ++++++++
>  drivers/net/wireless/ath/ath12k/wifi8/hal_desc.h   |  88 ++++
>  .../net/wireless/ath/ath12k/wifi8/hal_qcn9575.c    | 124 ++++++
>  .../net/wireless/ath/ath12k/wifi8/hal_qcn9575.h    |  15 +
>  drivers/net/wireless/ath/ath12k/wifi8/hw.c         | 250 +++++++++++
>  drivers/net/wireless/ath/ath12k/wifi8/hw.h         |  14 +
>  drivers/net/wireless/ath/ath12k/wifi8/mhi.c        |  70 +++
>  drivers/net/wireless/ath/ath12k/wifi8/mhi.h        |  10 +
>  drivers/net/wireless/ath/ath12k/wifi8/pci.c        | 105 +++++
>  drivers/net/wireless/ath/ath12k/wifi8/pci.h        |  11 +
>  drivers/net/wireless/ath/ath12k/wifi8/wmi.c        |  57 +++
>  drivers/net/wireless/ath/ath12k/wifi8/wmi.h        |  13 +
>  37 files changed, 2510 insertions(+), 57 deletions(-)
> ---
> base-commit: 03b7c601b6e314115015a57061f5b377afe13190
> change-id: 20261112-wifi8_qcn9575_bringup-a76e76a1361e
> 
> 

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>


