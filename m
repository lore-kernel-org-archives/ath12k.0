Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126F0606A68C
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 05:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HA59bErs;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o/oGYsoN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e/I6mWV8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zDmuOueDVuhJZj8ZlAiNUavf9Bpt7MsV5TUs3j8wkmM=; b=HA59bErsGbcfIB
	zI7p75HDHflbO+bBBGuXKLnB02ZHwiGFJUKceyEsO/geB1NtyHEaOEth8IZGsentiLin4Lfm87si4
	Zs0tyQ5Hsw/XquBtOQNXyU3SYzyDMZUpS6/nVPJKx8ZIGGPRyWKI0KTEBFGQgPXqEEXn8k0O6q51S
	90uobTmICV3z3Ra/y4GnAIdWY+hfMAPd0BczPDwur77m1/uT1t/HJLtLORvEZvhsLjhBwt3Aw+siU
	lOgupRcOQQNWRQbh/Rlziefjw0EYOtKp1F4zzxMr43xxnzfqOz07I1YtemI7xxgKXSMSPuTFBdFGn
	SA9ePYnPTxjDr43KTLFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQtd-00000001FwG-2u2s;
	Fri, 18 Dec 2026 05:52:49 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQtZ-00000001Fvn-0Qvj
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 05:52:46 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bOGA1483508
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 05:52:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zDmuOueDVuhJZj8ZlAiNUavf9Bpt7MsV5TUs3j8wkmM=; b=o/oGYsoNcCddkWRC
	cZhDjwfgq9Uj2ylpMX2ADhJacInePToNZ2DFbxHgwFpz+rPtGGxYcnqdkjkZhv1g
	t7IBYmYIf37mGaq0Mmdkct7WB0C0cegkB0xuD+pw/UtK8XL8cvUXq3ETO9ot3Uc/
	208FYrZserrfiRd6wcT0UJqbgVDaTbLTYhZTpqAFjZDJV9mbs/gfGcsOslEK0X+7
	mRRb2Wi/aeI++vqZdGmiM6Oa2hK1ysSH0aRNom4EXqaGXX5GAO/f/I+luDVx4kKT
	aFu4AI9IyJKvr1GF6lKT9kLRZXNqda3cCmmbldLcihKFUqnaj4IUlsfqV9DA0l1B
	9uuTVQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aa2vd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 05:52:42 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e2c860dbd2so194944b3a.1
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 21:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797573162; x=1798177962; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zDmuOueDVuhJZj8ZlAiNUavf9Bpt7MsV5TUs3j8wkmM=;
        b=e/I6mWV8hHIuQAG7jposAYqXxm537/5YfDRocW0VV73X0702/lvcpRJQWGk6n2yiyx
         8Wh4jj2x/SnB+Hq8KtTINfEf822mEprKWOvSBV7yPib/jLsjxGvsRvhAAc66q0c77lB7
         LcS0RIDkc8b4MrWlNchwzkkEqr4U9cRSbXIuOEcP+63GiPS19tN4InucZGO4FsLz3xi6
         8qG5CmnMptudARv49fhcUQMqEKnq8XaWrn/FXftoMu0ohRYXFKxEvMr7U0mH06TEixVU
         zne5zPycpiTXP4FstsiYjLuLFTFr6v0mXWqPRA7vhYm8bUiXk6K9SrR/qsBvmPpNM8EE
         FiDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573162; x=1798177962;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zDmuOueDVuhJZj8ZlAiNUavf9Bpt7MsV5TUs3j8wkmM=;
        b=ggVOzBue4bndfmTebC45g6TprnsN1rfB7brdxDNJ6CivTbmVRI3e54SxpwYimAuKDq
         fLqmxjNzwpmTC9YSwmSLLRNeijkHYtaL0YN28GqQ4K0sMcv6HheUFsNVzMeIHFRC9Wwg
         q7sCE+JIVf9ViMRVLHR5Eq92/QctwrOeFbf1JgtiNIijbK5MahihznRRPnVWej7GgwOg
         9rFUqVhVPSwuaaGPnrdmte/LPWbqmR5gxQz9JnH8sMEZDTKFPTP5t5t6uXzDTWUGOR2D
         W82GVQlRd0l8b4J7RIVnxPpvLq5j5bqRVRqh+HV2/wH1bln+a5P2E7Ck8vP0UWl7iJ5/
         rfOw==
X-Forwarded-Encrypted: i=1; AL+hErGeRQQ/72TCaCgF5+CZK9O/o5/eIyRmwA1xn0CIVFKWaibKCaZDRkHo38uajrBa1NeiqR9Z/qA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFkzqXjk04huqgs9QNCifkfxynh40q6RVj/nOGBQh7ukIp6RbXO
	Pn/4rDvgbtq5L/eRjv/YR7qwjcIWv1q2N6DeQESEdVPGPBGzbWiTJyCmw0WLoz2rbCT916Y7dOy
	96suJXzKbdvZBACWcnK4Bo5u+mDUqzkMFi5woP5ZvDr007Gb/b/MIe2emaWkzl7VR8lBi6lBlHC
	E=
X-Gm-Gg: AZFdTZcv9Bqq6ZgLi0Yw1+YKbwxgiP3rMmQkFeSG+79Fmx8jphBf9yfq/XDjZfKxm4j
	SsK1fbPaaKXnNsepdZtbRMYr4JJtdsD1HRGNDtefNMMYhx8NAp1HlFEDbppIqmvMeY0P4uaRCY3
	wmwPqKqMKRWULfx6jaoyGHM2GWtM3eqJrQ0hZDaOo8E+CjL83Lv00gDaNUo3Dk0hj79FHX1Idtx
	lFFIXEdE7sL1gYL3tA4eKvxU/wBiAH/osnkayqzaOmkrIxN1mvrdcYk8JnI6KycHB20zyvmXYu6
	0OPiAsWgcFjrCLfb2+0A7JW8q9sXIxLjcFLt2ZOVxJswfw1IPfl10UXnNYALQW5GBz825UO5rb3
	DLnskaBdsgZDRiaUWNT4t2629mYd6o5s0lWn0gJszY0euAhOSdtacPbp0oPD5mYSfhrQpROEWu0
	u+GmJWGvya+az2PBc=
X-Received: by 2002:a05:6a00:13a9:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8f187e10ed1mr3539945b3a.17.1797573161950;
        Thu, 17 Dec 2026 21:52:41 -0800 (PST)
X-Received: by 2002:a05:6a00:13a9:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8f187e10ed1mr3539930b3a.17.1797573161439;
        Thu, 17 Dec 2026 21:52:41 -0800 (PST)
Received: from [10.239.104.253] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703f22sm9829589b3a.18.2026.12.17.21.52.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:52:40 -0800 (PST)
Message-ID: <ae4b207d-9ea8-4e24-be32-db3f33a59443@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:52:36 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next 0/2] wifi: ath12k: Fix AHB IRQ error handling
To: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
        Jeff Johnson <jjohnson@kernel.org>,
        P Praneesh
 <praneesh.p@oss.qualcomm.com>,
        Raj Kumar Bhagat <quic_rajkbhag@quicinc.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Balamurugan S <quic_bselvara@quicinc.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
References: <20261124-handle-irq-retrieval-v1-0-e2403fac4e9f@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261124-handle-irq-retrieval-v1-0-e2403fac4e9f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24ca2a cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=EKuL9Fjc_-JIaweOFXcA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfX8g66O7ctG8+Q
 NnG4Xz6N76ofPVqF4eMzjpyyxCLsDeV10e6eNQdCYiDfGgIHqyt0LUJJOGJAcABwqwlSfDcfP8w
 6hSH9P12v+qBp9WPWiMyCO4I68TMQ3c=
X-Proofpoint-GUID: XitrQzbtW7NaJk6jqWcucuA-RW3Jqv1x
X-Proofpoint-ORIG-GUID: XitrQzbtW7NaJk6jqWcucuA-RW3Jqv1x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMyBTYWx0ZWRfXwngDzcRzAuj6
 NR9gWGLOtJvRPJJhpf7mrsoAwjFMSI9LeFwE65fqNgs1b97JFWjf/uFD++Tfe+w3z7YwqWAmpaJ
 wBuCCY303XMv2eFVePGxc7cr++XL+D62PruOhC+ma2IPR65eFKJCf+2Uc6kVHjXxkM46+HF7nto
 2vhTLJnxXckxxOQO1AJo5opaUsRb9oGeuyHUTK7UhNcN+7DVHctvtpdI3U49DHmafPCL97JG+Mp
 1fgsz/few1f+SDzj4rcQ7IARFeMSkgwjB2VNi1OcbznKZwSQ4fcwWudo8JezgcCJMFQemCffVHd
 DCVN4vmgWAS40oGQPmHehgny6FnH/p1SIMwX5WHpFLeP/5MloD2auqYUcVkQP7CYSwwDgDjGttE
 l7cxpgLKuRaGCJeVqd8q8FybdCpIxlCSn8Gzf7EEZb5FWzskq/vWqsOL49uUS5KQCQ6lt3UEdLS
 Omf8CxDFqX/YOblRu/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180023
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_215245_294716_51466CD9 
X-CRM114-Status: GOOD (  12.11  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/24/2026 2:57 PM, Aaradhana Sahu wrote:
> Handle error conditions in the AHB external IRQ configuration path.
> 
> The first patch checks for failures from platform_get_irq_byname() and
> cleans up allocated NAPI instances and associated netdevs when IRQ
> retrieval fails.
> 
> The second patch handles devm_request_irq() failures by clearing the
> IRQ status flags and updating ab->irq_num[] only after a successful
> IRQ request.
> 
> These changes improve error handling and ensure that IRQ configuration
> failures do not leave stale IRQ status flags or an invalid IRQ number
> in the driver.
> 
> ---
> Aaradhana Sahu (2):
>       wifi: ath12k: Handle IRQ retrieval failures in AHB
>       wifi: ath12k: ahb: Fix IRQ status flag cleanup
>  
>  drivers/net/wireless/ath/ath12k/ahb.c | 46 ++++++++++++++++++++++++++++++-----
>  1 file changed, 40 insertions(+), 6 deletions(-)
> ---
> base-commit: 03b7c601b6e314115015a57061f5b377afe13190
> change-id: 20261124-handle-irq-retrieval-822eb8c8728c
> 
> 

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

