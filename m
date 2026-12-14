Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A38606A31D
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 11:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fJd2tvAp;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BxV50tar;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iNc0aVeg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IHDsx6CqRx2eRT26FJot5X8F9+rT9lwYb9GFVIvfZCI=; b=fJd2tvApoklm3s
	/Kl9f+Q87KWQzNimobQlDlNZ7KXijMycC1dx7R1LVHvCm8TtUfpFrNwzkm7x4lBXEGxv7mP0V0HL9
	X8xHNySkqVJQHCPe5dI/7htirVK50rD0HzSpbvu2GRbY8w+dV9iqySymaOkYrV2WBhAIbg7kGiJj9
	br5W8ODVqD2CPTC+coI6teJzFLlhinhAqwyOrnqr7zziaAl+OvVbJTjeo69qteM6Wa0kJlJHaA2T1
	w5dwtYTmZLBTz07rsBR4iqOYNLiE2yS3IewAsakByi3GobjuWGG8tpZqZz9BfEKta1ne79PiuONYE
	l6tOjNoWMqyMi8OcdB8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3nY-00000007Evm-0ga9;
	Mon, 14 Dec 2026 11:00:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3nW-00000007EvF-0EHy
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 11:00:51 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh8ID3848948
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 11:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IHDsx6CqRx2eRT26FJot5X8F9+rT9lwYb9GFVIvfZCI=; b=BxV50tarG8cRyDHu
	QxzzKLcbTnnG4EKCqCwFdOn+dS0UsiVep0fXQ3LgX/D0M2x72YZIzH/KTl1/1Y8k
	pjRlLTKvl52RvRG97uzud6+k/TE5prwv3YabkusoF2J3cDoksTLiElc5eLO8Lxpl
	EY5bVCd/vf0tMloL4z5zIHzIjiWxlUKIxkpDT94M/nUUNloF1oS/1cyPSb5QzC5w
	RDfaK/Jg2OuEzIiNt620lCMsL3SlzSDO1vCm2PS2MBADdAZEQ+9Mt29OsRMLpuJR
	LlJUWYOdLSy7IyHXHaXh3oNzpnN+EHYgsYGMoMBE1W+VEwSl/7Av+SBCOOzXzaZV
	202+IQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcg5jq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 11:00:49 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so4183488a12.2
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 03:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246049; x=1797850849; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IHDsx6CqRx2eRT26FJot5X8F9+rT9lwYb9GFVIvfZCI=;
        b=iNc0aVegQGM+bkZicP9462taf3LegExKo7IQM7U1T6sNMVw/4pM3+WcFZ51dxcSJWh
         sdF7i8N8doPufYKqMOfi/Gq57QITcxd+sl51wzw/Oo97zohePA481S6RMd+JJZCmWDbz
         LCOhlD6UaGkz1Y2wrPQb8gtSVM8LsB74EZx4gqha6Xo6gevnENTzQHFhmv+F9bKgXzPO
         qpq/5FkWoCMN8cSXtZqoQ4IOU6/0EYstibcFgw+WKo5QxWfWVk5IxJfi9BRxmmgGU0Nn
         sVWKJm6D9KZC5Vbm3XluZwfTrpoE27HgVm3LRarOwoxz/i/+JgRbha1FAxTEW/beZvYq
         JTcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246049; x=1797850849;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IHDsx6CqRx2eRT26FJot5X8F9+rT9lwYb9GFVIvfZCI=;
        b=ZRMh6x5nUhJu5pEbIeuWbqzm0XC01uPGV9vQrfmQILnTE5zTK41R0HWFILHAQggzJ2
         5W5bTQYplbCvwwVh/pIqJciEOdmeMGEcpp2mOlzkBm5St0LPFTHkwXKS+rtKvV5tdcYE
         SbHFKXN5E/Ga1ysoN4wXvhlN46yTqerVERm7xNuMQ9TvyPhrsaBRalJ42SeJBFv6XFfd
         2cAqWSmKmJx7xTw48dxywtfFPYL0tNZJbYssdIE1iZ4veGWe1paYQWsQ3xIe1UuEpxJZ
         dSuionZEB/6sx4GUlOJb2ENoCobvnUOohQjCwKDtdL5Q8A4qUJd1+Isua1/RaLck2Sk6
         dgKg==
X-Forwarded-Encrypted: i=1; AL+hErFMHRt22IXnbunr9lwemS97Zp9JjGSTS4aVQu5dyd1pJsAXjCnAr7pWceRIQMXPV2op1OnldJg=@lists.infradead.org
X-Gm-Message-State: APuU4Z9vX/v0T3+XwMm50LmyiSrDYsxQsICY7YSbBTbxTijaFML0pwLl
	iNfyOUuPELFQ24mTmrbaG4J7XoDALuxYGt8ld9F7gHRM5rOpwZcypg3Sk7hXn3lndlvnCcEKcd4
	xQjJDpUJ4bxyhh7Wnr4Ai6BBoY+aI0A3Tr5z0ONrk6u/T96OlRyX2Kua76xTiOcfuIGytn0PdWh
	E=
X-Gm-Gg: AZFdTZd2zHwYVhfKB7B0XWzP6k0RRaQDOYzC5j1hDj5J2qeZIMPxf1ZAvyU/w/M/C1w
	v11yKXqUFdHJ7+C6tKkOzKOFym+Hw5gXAkjgJ7aIkrEXTITgnlxUwnF/2gbcnucEx3vBs/yeP1+
	8yr/ffR0B8/T0pwLV+dpdfXgo72P93kqP3hCPuO9T5pzPq2mK+HTfukQE/Egn/mRpwHL3RJfQcR
	tX+Gn0plWg/2B/SKZyu9ZeaRX64pjOhsxSRUK6JEPdn9OyEiaw/DFX2IVlM/tJRkprPY+AeRokZ
	JWlggR3yUX28Up4tJ+nHI2K54OhhLttmYQaTSzwf0UdyYZ8UmSvR6NvDFbs2ZoRjIBTlNU6HHow
	cCB6gyErj4hvB9uXi5SDF8n0F24yWZCw8BVu2ekEC/2ctDY2uUV2ziA+m7nSwhQR+VRxeYrIfOK
	bVJjGyrlh6Cuo4Iwisg/dzgUHyGgrBTBv3JV3BXaBoAdN6wA==
X-Received: by 2002:a05:6a20:10d5:b0:426:5005:f8ca with SMTP id adf61e73a8af0-42650063b14mr217319637.0.1797246048414;
        Mon, 14 Dec 2026 03:00:48 -0800 (PST)
X-Received: by 2002:a05:6a20:10d5:b0:426:5005:f8ca with SMTP id adf61e73a8af0-42650063b14mr217259637.0.1797246047724;
        Mon, 14 Dec 2026 03:00:47 -0800 (PST)
Received: from [10.133.33.42] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcdaa6sm3301992a12.8.2026.12.14.03.00.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:00:47 -0800 (PST)
Message-ID: <a06a355b-4a41-4672-8c9c-c31363bcf3ec@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 19:00:44 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v4] wifi: ath12k: protect DP peer key cache with
 RCU
To: Aishwarya R <aishwarya.r@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261214105015.1170918-1-aishwarya.r@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261214105015.1170918-1-aishwarya.r@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: oRVON0uwdqL0TJU9Ni8lv8zLE_Gz-dhn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX4cuEhSGADTdf
 ZtUUG/qIFXKRO6q95LlcRJPccLo/SVcmACcGLtGrEdH/57CXeY0onWEloi9wzRfCG/hfWNPO8kL
 xpMNBFVb3oP2a4NUo+I9xd34k+fC2nc5lH0/o+nsL2gj9i7iktc2LM52ihByTx282Gfz+gCEkrg
 PH1WK8OM59fZh1H6VBs3uyMCMlrPraqvbmrOJL50fT1FrIus68UZb4BO23Z8bzdqB5U6f7xK3LU
 waxFVswssN0IYiImqiHBRWtYYKfUq88pjend2/pFWOz95b9z6EeC/bY7c2PLlpyWNMsoDckHSLi
 UVLrjJj1iNOEHn73Wag5iqvI5hqfjvON3g7wn9ePFf/9hF/b/C/eOBevKeeoYg31iAcCz6xWbnj
 jZZDkJ9GcoW7qdyXjmJu3ToWOgQD3x+n7EOoKI8uJJGK+rJ6aBsQPTbjRTfdp65egOdAXwoJDwM
 9xJPzVOMdUqjf5FtXUQ==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b1fcc61 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=epOt-NzuNbHtBGs6fMEA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: oRVON0uwdqL0TJU9Ni8lv8zLE_Gz-dhn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX2u0gt4DDeTAh
 9X2RCiSrOG/vsU5rhw/AYXiHlebTyT3wnpUQxUUb0RFDH9mM6Z6TSK/9zXaFfyO9ZpbIwc02M8i
 IYNERNi6sEbeqr+5/9kPdTFMo8VpmMY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_030050_118255_FD147D0A 
X-CRM114-Status: GOOD (  13.99  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/2026 6:50 PM, Aishwarya R wrote:
> dp_peer->keys[] caches ieee80211_key_conf pointers for use in the
> data path. These pointers are updated by ath12k_mac_set_key() and
> ath12k_mac_clear_peer_keys(), while RX and TX processing access them
> concurrently.
> 
> RX processing dereferences cached keys during TKIP MIC verification,
> and TX processing uses the cached multicast key to determine the cipher
> type for transmitted frames. The existing peer lookup locking only
> protects retrieval of dp_peer and provides no synchronization for
> subsequent accesses to dp_peer->keys[].
> 
> This creates a potential use-after-free window. During key replacement
> or removal, RX or TX processing may continue using a cached
> ieee80211_key_conf pointer concurrently with the cache update,
> resulting in the dereference of a stale pointer.
> 
> Protect dp_peer->keys[] with RCU. Use rcu_assign_pointer() when
> publishing or removing cached key entries and use rcu_dereference()
> when accessing them from RX and TX paths. This provides proper
> synchronization between readers and updaters of the cached key
> references.
> 
> Also remove the cached sec_type and sec_type_grp fields from dp_peer.
> These fields duplicate information already available through the cached
> key configuration and may become inconsistent with dp_peer->keys[].
> Derive the encryption type directly from the key configuration so that
> the cached key entry remains the single source of truth.
> 
> Move cache invalidation to sta_pre_rcu_remove(), which fires before the
> RCU grace period in station teardown, ensuring no stale pointer remains
> visible to the data path when mac80211 frees the keys in
> __sta_info_destroy_part2().
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Aishwarya R <aishwarya.r@oss.qualcomm.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

