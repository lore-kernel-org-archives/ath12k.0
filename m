Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242D5606A688
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 18:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fbKRwW8K;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GTQLbkOs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S7HVUIv5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NaNxcEZ93MT17gM948LSm1/8sdWJ3R8jRwovEwySjc8=; b=fbKRwW8KSgVqon
	WzeTNDnWoh01ZYZo/xP2LR0s5HBN4Vi1jEJiHJUP88Wz4JkBuZ6dLyLOP6UCtrihkRidLBv6h1fpF
	DJTrcZyhR+V33GAYwRk0DGfHuaEURWTonoJayG4pUlj8srAdYDDSAcE2u/749GFzahYGDZVyTnntQ
	/ytZUKCUsv3vGk2NeDvqIpAd2w84wZ9bKsM1GAW8YgQ8kbCivtPYXGfhk8tN189Ggj90n1IQCTBtD
	Uys2ezbKhrd8GN2t0+VjZLjUsyGtydz82H502GnOO44h0Nm4xdIT+jftkiQKjHmLRl5W7T2BwsN58
	Sr7eSdpxLLQ6ZctHKdAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoj4-0000000CU9g-0mxN;
	Wed, 02 Dec 2026 18:06:42 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoj2-0000000CU92-1q9G
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 18:06:41 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2I5sOD2384990
	for <ath12k@lists.infradead.org>; Wed, 2 Dec 2026 18:06:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NaNxcEZ93MT17gM948LSm1/8sdWJ3R8jRwovEwySjc8=; b=GTQLbkOsRO3dCsGD
	xuXuaOgyy3vk+EOsA3WmKkaY5teWXXXPGdCWwjWtDivLopEDhFk6RkoJHUia3mf8
	u2Tv/ub+s/qcsMG13CAzTsd/FSbnOzCM69e9fG07Pd0TxRIQVj3YwawH6frfe3CA
	7R45yyE9Qnwoh9O5fId1CmhlVILrD1Q4UCYy2GhVQDywDhUf/orHQm1nw8nsGx2h
	zHIC0DKUyVwgfEN/2tXDwNrLCtPi7pwqmUC8A2BfY2xRRdcHb0Mll/WDArT6cFgw
	JEPn+zMbLZwofHSlXMpgw84m4LAygGC3e9V2BMsWv11yCbk9kKulYI9nCmhvQBbE
	jQRXSw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq1j8f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 18:06:39 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so15134051eec.1
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 10:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796234799; x=1796839599; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NaNxcEZ93MT17gM948LSm1/8sdWJ3R8jRwovEwySjc8=;
        b=S7HVUIv5VW4zG0sJqqNmjdgy7RuIa4THwj2hHilQXOh5pVKht5JUij8Tr5NUwHdS/i
         jAkfugEBlLtOqOoQtw+CRdUAKcTMLtcF3Y2+CyTIaG9E68v/0jQRCFJH2QBYe3wKvT0h
         lnqEqplJuGeAoH5I+FOiy13kG9gAmCHWru9MVwUrVqhI83UlohT5iS3mpTMcFZA3bMKw
         f7SKL9I45jezost01ZZdOEDRxYl35lj9/3E6+9WX6nnOur+am6X+7D4VdBlNYC7d63t4
         UfLzPK+2SYgtp746tgeOUxqLqnqV5qjmh67VoJrTN25U7guT3gl23D3vTBe60HJAp2T+
         bwQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234799; x=1796839599;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NaNxcEZ93MT17gM948LSm1/8sdWJ3R8jRwovEwySjc8=;
        b=YXDV1rYFZYo3NLIk98xEpVb+Si3Wjuk6jHGK36zSTwAI1fNLGULOnFRF5qAZVKjQwY
         +wk+Xj5thyhxngrE4tl58QeF5XubJ1wrOmJNU0uvemr1rT30fRJN6Dw+y35RaQyLaUa6
         OJiCo/+iCWjxcnZrCaZLSgOwr6uWXSPuN3mr6Mey7LhgWz8eWCH6zN4ImopVN+nCtU5A
         ZfFQqPFagvDWjMafPUhoEGPjtU5R6M8pMs5TcDc1DLrG43m/s6UU8V8xp8UCpbehGvBR
         Q1h4cf6037yZth1vVLj4fdRTt0nxWzK4fPxkSjV07j9v+aRZ1QftJl7EF3DK93PwKNQW
         3SDQ==
X-Forwarded-Encrypted: i=1; AL+hErE+AfbIBAOrCDALv9r6TwnnR5b3G9dd6d7xywJqxiyvhQbGg8sGnZoyNkz04PebzkR9puOIB2M=@lists.infradead.org
X-Gm-Message-State: APuU4Z/iUnR6fru4WF7ScTapW7Q3zKPsAuv8L4IyhzD11ZRxtkcJnXZx
	XCBKu5pOuuvSbqiGDkb5dG4m9TGRD2LBrJndWcJCt5k6qqfhFPFEVeYU/m/GuhECK3Aiox2G6BM
	w/fGLS0bt+M3B0Ux3QQOIBL3seoyN+xlOvQ+ZjuEaUkxMvzp3nmK+2Bus5W8GqtY8
X-Gm-Gg: AZFdTZfsfqeALR/40A78E/qLG/DB+WZIMgzKBRfuIx7GYrn+dyrQl0mc8Yex1OAaPQ4
	D8JpT3CNENifPi0m7VQkyGn9CpyYiKb74WQm32Z1/BfTHIs+CWJBYnhzhoa9ZJAHk2YNRISM0oZ
	nc25hr2YJS307ETurk+xLFXnwuwVUJTxOfU+0orK4wOkjIq+OvPhgqiNcnKGV70XykneI9I3LTa
	dYFUOE0rcs7KXjIUhAMmOpgfmWUd2ndGSNk/ropY1adkQNVxHydBTTmzDPlxYv2oQUbuyhEY6Mi
	B7HFcb1w659RFIaCT9B5V00jl4Np5k0SW3MwufPrYtXkiFU3qY5pWaOU+k2JiIaZ/rEzfc7+/oB
	BGZZIroau/NxZAFa4QEKLAGpCmFVLgJi+B+ZoMukV7H4Ff4BTnPLcjwbsZQDXNRBZBUWoWr3jL/
	q/lKmPWUeDBtD6gZdmN4Hu5SjL4RM=
X-Received: by 2002:a05:701b:231a:b0:1b5:330f:6232 with SMTP id a92af1059eb24-1b55686d1a3mr35584469c88.12.1796234798949;
        Wed, 02 Dec 2026 10:06:38 -0800 (PST)
X-Received: by 2002:a05:701b:231a:b0:1b5:330f:6232 with SMTP id a92af1059eb24-1b55686d1a3mr35584428c88.12.1796234798292;
        Wed, 02 Dec 2026 10:06:38 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm91622516c88.2.2026.12.02.10.06.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:06:37 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Johannes Berg <johannes@sipsolutions.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Bill Wendling <morbo@google.com>,
        Justin Stitt <justinstitt@google.com>,
        Madhavan Ganesan <madhavan.ganesan@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, devicetree@vger.kernel.org,
        ath12k@lists.infradead.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev
In-Reply-To: <20261124-wifi8_qcn9575_bringup-v4-0-1f5b87ece6a3@oss.qualcomm.com>
References: <20261124-wifi8_qcn9575_bringup-v4-0-1f5b87ece6a3@oss.qualcomm.com>
Subject: Re: [PATCH ath-next v4 00/14] wifi: ath12k: add initial Wi-Fi 8
 support for QCN9575
Message-Id: <179623479688.2196355.5785059664816529517.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:06:36 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b105e30 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=24usEwk8WXD-agOTBgoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MiBTYWx0ZWRfX+U8gRjTGVvUJ
 jxMMoT5LUIERkLja3W17IknVL36CUQfinCD94jloEhA3+J0Pn4mvSYyNVIghK4lrdBCUYDGwclG
 9nFlfMs6ta9WfP8SWOkql+w5qL+uX7s=
X-Proofpoint-ORIG-GUID: i__S6fUUdAs15hX-7HgXL1fzNkQ6wdhb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MiBTYWx0ZWRfX4L0Cd7bcg/zd
 inkYc9dAjWGzBe7rSjrdSsJXzaBQKPNQf5AKvi7g+cOZRlmJ23BDKq19htNZWBQT3q399h0/mzc
 g0UG3KURlVKOs/anXeTQ692iztAY7QuNE1KEDke/pj6P8BJqxLOAQSJbD3eHzG/gkLprcOn//js
 f2Nep8/flHfpBEsknn4q8z1GVCQr2I8oop/8ULaeuhDgyg+IiWPwH9MuvSOQtS0QoZDNsPTcm8P
 ff7OT5wohcm8eWpvLR+IMePKvOeKTE//IKcoTnB0PRqGpVW2dt8WGcL4yUuHqFe9ScWeo/aAX5Z
 S5FqaVmlNPvrSr0wYn7NHnKeAvtaFn4o+JdRBIFiLR5jwFA5JiSYcuRjP6hoa41p7zwVHY8uc3O
 yR12z0wAK7lYHOUkXeUfXhUkj+cJzthPAVxr8zq58In8IhD/Fz5rZ5PMf41NM95LL9FMCZ8JoRn
 dyb/t3fLL0DRdrxfsiQ==
X-Proofpoint-GUID: i__S6fUUdAs15hX-7HgXL1fzNkQ6wdhb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020072
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100640_497212_50E786E6 
X-CRM114-Status: GOOD (  12.62  )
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 24 Nov 2026 22:13:26 +0530, Madhavan Ganesan wrote:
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
> [...]

Applied, thanks!

[01/14] wifi: ath12k: refactor PCI window selection to per-device layout
        commit: c74b39fc5c190c322d95f2251ed841572df053a6
[02/14] wifi: ath12k: add extended QMI WLAN cfg for CE and service pipes
        commit: 1902adeed945062badcc1bd39a56aa4480c6013c
[03/14] wifi: ath12k: add QMI support for extended firmware binary download
        commit: 1732fa1b573c8b05aedc9ec56623ce704db75858
[04/14] wifi: ath12k: add Wi-Fi 8 directory and base module scaffolding
        commit: 7a2db53894bea29d5c8a2c8a32c2991f09b00580
[05/14] wifi: ath12k: add initial Wi-Fi 8 hw params and init helper for QCN9575
        commit: 20a83ebc841a82d1645994d1f1b677f7f05286c3
[06/14] wifi: ath12k: add Wi-Fi 8 HAL register table and hal init hook for QCN9575
        commit: e157d5bf8c7dd070a617e4f33e01350e449df223
[07/14] wifi: ath12k: add Wi-Fi 8 HAL ops and descriptor definitions for QCN9575
        commit: 860bb9669097f57372602d0b8f307c9a9053deae
[08/14] wifi: ath12k: add unified firmware image support for QCN9575
        commit: f50d15facd13abc16a52d1e865c43775300d5eef
[09/14] wifi: ath12k: add Wi-Fi 8 MHI config for QCN9575
        commit: 45f6f5cfb29e47ea12518f8fd891c0e8e77f2325
[10/14] wifi: ath12k: add Wi-Fi 8 CE config and service pipe map for QCN9575
        commit: 87c7880df6aa816ed4b9790b715e631a349cdd68
[11/14] wifi: ath12k: add Wi-Fi 8 WMI init for QCN9575
        commit: 4c4748620a79a45bfa5462db5d822f70314d8864
[12/14] wifi: ath12k: add Wi-Fi 8 hw ops for QCN9575
        commit: 16576c97120cf5dc47885bf9eaab8c7b0bbf3077
[13/14] wifi: ath12k: add and hook Wi-Fi 8 mac80211 ops skeleton for QCN9575
        commit: 7942026ff3d15137ee55363dccb3661fe87d2375
[14/14] wifi: ath12k: add Wi-Fi 8 PCI driver scaffolding for QCN9575
        commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


