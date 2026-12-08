Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE9F4606A31D
	for <ath12k@archiver.kernel.org>; Tue,  8 Dec 2026 17:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zlDodtSN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JyBxOeb4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GzR4rE0H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vhIX0EB8/8Bj1yvvE2ZhuZ2AKoCn++MKnv3HcW9t4LU=; b=zlDodtSND2XIqI
	HYMLd66Xuj4FL6LqNLScxRW83emEcV3AGb8PpvDE+XCGN4GvQcr7nRbU44jFlqjS5CuIuJkiX0aqi
	LtKvQ2BHLIegMN+Vt1ucnWqWF8RCVLz4v4XhgQ5M8XLIo50o4OgnP92ibPGw0GCoLUl9HuJNcd4cd
	8EuLXL1YeTzwdT2bQdkLMS7w0DnBj3v1Hfv5+wndxkOmy0AiaIkf1PXQJhDrmUv60TjZoA9U91unF
	B1hY3JbGq93xvO/9RXyBvGWX79FF9SuJUXg1xGKOoN8aOgllOMGsYtxFeCU9waZNMUX0ejywsAzrM
	9YbSli9MQoHR1HtPQDkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazDW-00000009rWh-3cdp;
	Tue, 08 Dec 2026 17:43:06 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazDT-00000009rVW-3PcM
	for ath12k@lists.infradead.org;
	Tue, 08 Dec 2026 17:43:05 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HLbr44124792
	for <ath12k@lists.infradead.org>; Tue, 8 Dec 2026 17:43:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vhIX0EB8/8Bj1yvvE2ZhuZ2AKoCn++MKnv3HcW9t4LU=; b=JyBxOeb4m1JwyCTl
	IONrl6m9/+ep3u2yAVzZ1f+2gQXu6RG6cpuFQO+eDkoOgXdfuAzXydo9KLMCN8T3
	CvpkGfXWrD5JuKkWLlRqh0V+kCjIlhRV6bMxGa/luRe9w8ZiQFXbgyL8fV3TUb23
	nkCoDCXvJxVbdAFHvNEXLZ5opWiiEhhzv+SPuqyc2HSOjXpa+3RG8TY9XiiSAqPf
	OFZTHmsD6YDFmbPIWQFuBZKBYFiz96+W3cgcPy0a6It63XU5bokhSurkLxrNRkVm
	6QJ3/mpqEOwE4+OniHePOAY1jftwkET5mvv5Bu8+YyJTlBOZjHDraGnG9WS6m+kT
	MRXiwQ==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3na8gw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 08 Dec 2026 17:43:01 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-7170f8d912aso5616493eaf.3
        for <ath12k@lists.infradead.org>; Tue, 08 Dec 2026 09:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796751781; x=1797356581; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhIX0EB8/8Bj1yvvE2ZhuZ2AKoCn++MKnv3HcW9t4LU=;
        b=GzR4rE0HkEnOM+7lvqcoWZ7cqoRiXKwAKKamhNNlOp8JSrBfGo8Z67Pr/zXI6b8V8c
         7esuLvaVigjFOqXtdV6sjlRO0Pk1vPUrbh2FcAB6q4SvrwG4EGHgnb0HJi+ucjO6D2OG
         W+PSHFiWoWgtqfDHjs+FYd1dVR0Ur9/PZSWJECvTFVMnBcU2MwW9nCNhl5Usacq3GNe6
         jEau2kntqml5AkMYt+HIoVJb9+FhSW77ps1IXHUw1ivucd8+DUnrBLbrMZVoOiTTkbsz
         O+UoYSblbmcvlNM/QhKLw+hwaUvpjtnZRP5vyjYpHpiBWQ9QvxSgpsRaDkCaCXIiDkYj
         VH/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751781; x=1797356581;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vhIX0EB8/8Bj1yvvE2ZhuZ2AKoCn++MKnv3HcW9t4LU=;
        b=RpmpO3OeDFXXOcLng7zgppUdT/OnhPPYXt/Y0OtcIMDIGAxtD1xBnGi6zWzme2KceE
         jiBtuJKhX2tc1tntqYly84xRoGLGx6CYWP+bXi51Hvs/bSDDkR6gSKfkaEvqPUYF/pKy
         7hwYN/x6LYzwPL24g1ytHT9J0eE7kwmy7Lcrfxm1Fvn5JKnv6zXVTW5RuWKlwQEk7wmo
         DthuDpKr5od3kR6OJpasbDQ+LjxXMILK5eNbq5mzXhPI7xG0w30mS4Fy3zWoELY7CPp0
         0N4VJKz68eECnsnPyQL+AkgLxU9jQ+6IVQ49lUqAb/IJaITalPXf3nuk+QYPpaJga0Pq
         PCaQ==
X-Gm-Message-State: APuU4Z8UfbAWNnnnW093Us/0BkTF9wu92PtNY/KYFPaZESEqqDufdx4/
	lYewlblRCbbKq8QUS/QvZO4UfVpFfTAMW85DV9zTSO0t0gXXdMshrl7X/kYphWNNGXCZo/jk0y4
	RWMcm2nCQlJwT9pnwb5ZKlaRHh1NpTwB1OnR40ct1BN/lgtWOBXJfyrju/EeIORJHk62YrJgu
X-Gm-Gg: AZFdTZeduuygTFQVV/LDvdzFnkZf2sBSWtYfCPVTrGt30x0erbsQi6UYIRTc6AQJpsM
	N0PbbQmUJ6bfyl5mku/yE+rL6FzcYA1sN5TmtcYEWlpSwNWseRAWaaRXhGF211BnyZM3YvZxQhC
	MMKGnQnG21XBf4qdQT2wR1EKjSGwqkd927lpv1Sg6473z3+FUZxvLometZCM6w+gN4c4pgq3Vln
	RU9bs6h9+IaxiF3mlVx/1wUOaFDC1qh1EHI1+S8Z4IdsqT3ZkNQzNHI/B36K3B0U5PsQ9BH/GRG
	y5vCnTC10rZhqBaEakevR653gnp+32Gu3nQfjgCsr6fDrZIFMSMtFjHp+a+m9D653ziDwjCxFBY
	YaMsbCSCmpn4Xaizdb40cMiCZJgJsXJUfSnqhaA2bunkVLZoKvsJKBK+kOpPLmwpIOBmdt3pddC
	bs4PHMYcLLWBdsjMpN5k2IainHn9D6
X-Received: by 2002:a05:6820:1518:b0:71a:f583:67c7 with SMTP id 006d021491bc7-71c299fb1b3mr284451eaf.38.1796751781198;
        Tue, 08 Dec 2026 09:43:01 -0800 (PST)
X-Received: by 2002:a05:6820:1518:b0:71a:f583:67c7 with SMTP id 006d021491bc7-71c299fb1b3mr284428eaf.38.1796751780598;
        Tue, 08 Dec 2026 09:43:00 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm14699522a34.22.2026.12.08.09.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:43:00 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: ath12k@lists.infradead.org,
        Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
        Nagarajan Maran <nagarajan.maran@oss.qualcomm.com>
In-Reply-To: <20261021173318.1935569-1-maharaja.kennadyrajan@oss.qualcomm.com>
References: <20261021173318.1935569-1-maharaja.kennadyrajan@oss.qualcomm.com>
Subject: Re: [PATCH ath-next] wifi: ath12k: move arsta grouping from
 rhashtable to per-radio hashtable
Message-Id: <179675177962.323735.433383612255342118.b4-ty@b4>
Date: Tue, 08 Dec 2026 09:42:59 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: W6f5LI6viYs9yBIbDRFCyBmyyNHx-Hbb
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b1841a5 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=az_fyQQ7KOxavkKFrYEA:9 a=QEXdDO2ut3YA:10
 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfXxyK8OMukHkJj
 B5050x2mvIGcc72TrXqDdaxvCKcHFwCztzOaP4umZm/RjnLirAUSNBda+YYTGHWONWgvBHspgN/
 tX6zUJBeZt/Y4S3a19EOQvMP3ObgIhY=
X-Proofpoint-GUID: W6f5LI6viYs9yBIbDRFCyBmyyNHx-Hbb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2MyBTYWx0ZWRfX6NZ+Nds6QyGh
 KHbt2xK/TT+1TvdQiFBcR3kGlAyCiX5gjMpOCdPR6zqFi1+ck9kNxLrfkNBdfh1A0uhDe3tGOsh
 c5fbd5IW5j2UbMht+HI8Wyv8IK65ICECtkE3TbMQ0ObKXyTIzIIBheS7cQn5pNHsCzP11Qx3A4K
 5KTKQA+KhTIhcbltqiusgpFctHfjd9XK6PkAiO6K691u8m6ym1BSBYjDNhj47FOCwkbvoOsm8l/
 bAKev1mrYagW1s6J/IHPJ9G8DWc7tmzwAb55PBQLNmvIl1BZ5n6nIS8rGRqF+Vsx76Y8JWRM1Ee
 fqEo21vFD5ztNZ8cfJq3/vHTyt/8h11i2EeztbL30lvNkqN1q0L1I5efyJqy7JTY2N0AOlhQI6c
 Gb50QXU3lKWhpCY6iIk3e7/Gs+5Bnf8TxQlOIYpU60w12npgMfjPj98wKgwWTHAwRGQ3FK6yrv7
 S3orrVYttlmm+EiSgFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_094303_972724_B3E27DDE 
X-CRM114-Status: GOOD (  11.78  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 21 Oct 2026 23:03:18 +0530, Maharaja Kennadyrajan wrote:
> The link-station lookup table is a single rhashtable at the ath12k_base
> level, keyed only by station address. Rhashtable does not allow duplicate
> keys, so the same address cannot be represented on two radios at once;
> a roam or split-PHY overlap where an address briefly exists on more than
> one radio is instead handled by deleting the previous radio's entry
> before inserting the new one. Because the table is keyed only by address
> and shared device-wide, a lookup also cannot be scoped to a specific
> radio: during that overlap window, or due to stale remnants, the single
> entry present for an address can belong to a different radio than the
> one being looked up, silently attaching the wrong radio's data to the
> wrong arsta.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: move arsta grouping from rhashtable to per-radio hashtable
      commit: bf1480c024abf750bde07adc1dcd7da2b5431628

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


