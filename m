Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8C3606A31A
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 05:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xK7ihXqx;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LkDCws6c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gq1E1dgv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a9Xm/dO8Ld/nnvrCkvLd7MatDh0On/gsSlcxmagLlQY=; b=xK7ihXqxHhdXl4
	LC6LZE1v4OR4dHNCbeUuh50dfRvnEynaQ7f4TC5FoSfZyKb9qCd9JnKqc+oBj4br+NwZteViXhTjr
	YAwUwqYRRo1bMYkjVSAh9G1HpqtPbgzuJdWlup5wUA1L1aMnBz+ChI+q/l8TdGMo3EfBy4z8/mRpO
	SxybecEqKicf9IylPUjxzqql2pdhu7ryh9Bzlce4q7dRAktb58GeK9tqgh/uE117szsUZNOkiVLR2
	cPpHS5HZozFwK9eQu48lYRRVlubN7Sh9Gf5a4jJcxbON5CuDK417rcDeLCxyQCOxBz2eSxvJKB000
	WSvWyTCCASYMNu6eMOsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdNI-0000000AKzf-3Y7O;
	Wed, 02 Dec 2026 05:59:28 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdNG-0000000AKzA-2Yg4
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 05:59:27 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uC0D142073
	for <ath12k@lists.infradead.org>; Wed, 2 Dec 2026 05:59:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a9Xm/dO8Ld/nnvrCkvLd7MatDh0On/gsSlcxmagLlQY=; b=LkDCws6ctwwPs98F
	6CdMoQUXYOo3Uf+QnVz3VcBTM5ADQ2AawK0wjmcpL5uh2hi91LvEVeEniaDOsdEG
	WAdLi/BAH6qc6/Hr9TiKaoKQOIwwaYDHC/KmqjnDMW3aLQcCTwPhU+sT6PmXqe1w
	2DTefG9Si9brEguQcSedo4pzaEjc35+E1LOJsxqOa8G9KxjrmJEroVTaGEGxyK1S
	DUugZV/g7I/gp3E9MYHSapVLBAmHK8EYOfH34qaTMwiAMd3AWH0b9CbPN++edvjG
	1FUbVye88MpKj4MtR0bon11gyzH/BWL+9URiJXRgKxAOCU7UFcxfai8FbdY9+nuh
	gm/pBQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm1y97-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 05:59:25 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd3b9e70f88so7811753a12.0
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 21:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191164; x=1796795964; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a9Xm/dO8Ld/nnvrCkvLd7MatDh0On/gsSlcxmagLlQY=;
        b=gq1E1dgvmhfBsas6/Y5LaDb07g0U14d3zJlhcBaD6Rq5szGy/PSP3WYaO9LCYDHIIv
         f8zVMYHUskRTYl+edXz40a72HPDeyxHEe4pUx5Lj3idc/6CHcy7HpYW66+gPpNITIKGM
         cgd8QVmYgCTPYaqYkYrwiOnSnE/aEUoxx7XAKbmzy/LfB50TVPVy/DHj5tZB0jzk0PGx
         hsbqqP9Ra/PJpVqbmDIVW1ey2XtGoXZtjSmadKaCfRJyd5J/mTlH+a5JGBCpBc7A+Se+
         fQouMZi/E52Iaw9kSXUJ92QWJRDxIPif9RwaimnUq1Og0/viJ8POTt0my/83ymLl+d+u
         Ym6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191164; x=1796795964;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a9Xm/dO8Ld/nnvrCkvLd7MatDh0On/gsSlcxmagLlQY=;
        b=u7g/jrMdewFfq3I38CQMaSZl/gEiTWK0gO7+vr9lp7dMDN5/XpW1g7lyu0HQQdNeMh
         oZEpo/Us/WmNhHZYLpz2E8aKDYdUZZzGuO1geEJMSRlB9vDhN6GKNrGE1ux1F0RIymE+
         +x8AtsyihX3VwyXKDAuLXNFcuhkwVhpF8hAN4t0qaUiiypRoFqwuDLQu6UDZqNfsjhgw
         f457CQcr//FJCtv9bzv+VD0s7i7rTI8BYe/U/GQKuJTeem8+zPRnwMsG19O2yugVukQZ
         qVm0bIol3IqACLAHBaR8M484BE670Ce6PmJvM7tdQqZExZ62Gd80X+Cvc799SsBRP0ue
         Gk5w==
X-Forwarded-Encrypted: i=1; AL+hErFR2F4VdvfKIFvPrQGwS9cN71E8s2RrRiNy2mwag/994600hhCMag68hC/Fq0hBh2UCJjNyqDY=@lists.infradead.org
X-Gm-Message-State: APuU4Z9LZ7mp/FHArCEsqvVxaZ7e9JoEV847BQYyBoT4Q6mWPrXpbsA5
	FzmmZgj9R/HTuLA6OiRRPPSZsqCuDgpyQkLLvCFClfZZTYH3BN4fU3EQ/jjyh618b/8OVPmMOIQ
	7Nb2/iDOt8xKdqo7eE8nAxp7SJp4varU22zhnrtGPPUW+6OR66/NFxrCqJ+sAIVEL
X-Gm-Gg: AZFdTZdsZ4zblwl5A/EbtuZtm7hw6eZXSiYjAVW2soOkK97v9I1LL72H4csDdZxVxor
	7ijxnzYzpz0lS0Vqs2GNJ8tjY1zqaC/UDgYANVuXW80B/wu5KlOkIxSwE2chthIHX78M7f23fpz
	5Igs7CtrQ5dn7vpsZlhRCMp1iqUURarZ9VZccInu/lBGOqAmlkV5RU8NAfqgMuFSbLKgsd2NYnW
	zNCs10L2uAm6yUC38Urq9EC9jjOiiXG1YDYFNze9hQONJQeWjFQa0GqXW9WWMVrtSKk7gc+M7xY
	dBiTSiK5e/Xz84v3Rf8u4nuww5nYR93QRI9fU0ZGkoPNMW2AYJXsulF8X8fQCFVwb+A7X03q+IF
	y726d+0dwhIBzy0pFHu+9LbByBURxdvx15KSYFiD5G4zN6+glNVdxIkVLpQuq35fzLM+NNfD+uf
	WG
X-Received: by 2002:a05:6a21:4ea3:b0:3fa:e66a:fc46 with SMTP id adf61e73a8af0-4014ca45173mr46773775637.17.1796191164522;
        Tue, 01 Dec 2026 21:59:24 -0800 (PST)
X-Received: by 2002:a05:6a21:4ea3:b0:3fa:e66a:fc46 with SMTP id adf61e73a8af0-4014ca45173mr46773753637.17.1796191164073;
        Tue, 01 Dec 2026 21:59:24 -0800 (PST)
Received: from [10.152.194.17] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0100ccsm21075318a12.17.2026.12.01.21.59.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:59:23 -0800 (PST)
Message-ID: <606d6ad8-953c-4d9b-8225-c87a58341abb@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:29:20 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: protect DP peer key cache with RCU
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261111105340.2087766-1-aishwarya.r@oss.qualcomm.com>
 <d2de73b5-5ef7-4984-83b1-0862fa7242d6@oss.qualcomm.com>
Content-Language: en-US
From: Aishwarya R <aishwarya.r@oss.qualcomm.com>
In-Reply-To: <d2de73b5-5ef7-4984-83b1-0862fa7242d6@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyMyBTYWx0ZWRfX1S5+HyEH75BC
 tcEZuA5Ywx5ioZ8idtc8rK0W0MmETXAiR2gnUqTs4+14DILlhSwn2XYgbhpiyz8Fs/pOemhugGL
 WXLgYl4Sv4jdwmUmPhZxmANIsR5vCZg=
X-Proofpoint-ORIG-GUID: GGMBPh8k1oTiG4Yg3UYQCL5rM7q4N72Y
X-Proofpoint-GUID: GGMBPh8k1oTiG4Yg3UYQCL5rM7q4N72Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyMyBTYWx0ZWRfX1SyHKdxVR3jK
 YMA6OIzGsktLGXcKFoEx4VBa8JNsAMtLOTMMCAVxzc688pW3MG6E52omG830ewVTk7Gu4/9uV6N
 J0+PYTB6GLI4lgEbz6CNFQEN33EmzWrbK4y9zVi72xuQlp0nMRCutUlDh060UyDWAILKIZEiRLR
 hpYOtwRlspbsw674ZUKi1MdvzKVc+/l0HXObUz91Mj+arXH5aH63wmOPkn41hB8R5bRpwFuodDn
 2HkWy7/xi/pEN+P5vWio/NFvBVvqRcYr9ssbeeO6sYAlRn0mCsrX6/JJN4R2ajOLYXCbxpv5Umo
 CKpN5Jy7yvF8hzRO/TlA/CVLdky/Hih5bSVS6fAxn1tNuSz4+1weQIqHOGT3bUiu1q2+5+HPB9l
 4YrUiITP8cQ8WdhsvV1rHqGBYeVOjcxRVGeOGttIJME6lfkJKZYPaMkqOO9BRmt0cRy+3Ri+er3
 jkGlKVIa9rCpgKt/BAA==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fb3bd cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=n-3VlNAQePp7iWhZl0oA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020023
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_215926_787341_820D3CCA 
X-CRM114-Status: GOOD (  15.92  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/2026 11:19 PM, Jeff Johnson wrote:
> On 11/11/2026 2:53 AM, Aishwarya R wrote:
>> dp_peer->keys[] caches ieee80211_key_conf pointers for use in the
>> data path. These pointers are updated by ath12k_mac_set_key() and
>> ath12k_mac_clear_peer_keys(), while RX and TX processing access them
>> concurrently.
>>
>> RX processing dereferences cached keys during TKIP MIC verification,
>> and TX processing uses the cached multicast key to determine the cipher
>> type for transmitted frames. The existing peer lookup locking only
>> protects retrieval of dp_peer and provides no synchronization for
>> subsequent accesses to dp_peer->keys[].
>>
>> This creates a potential use-after-free window. During key replacement
>> or removal, RX or TX processing may continue using a cached
>> ieee80211_key_conf pointer concurrently with the cache update,
>> resulting in the dereference of a stale pointer.
>>
>> Protect dp_peer->keys[] with RCU. Use rcu_assign_pointer() when
>> publishing or removing cached key entries and use rcu_dereference()
>> when accessing them from RX and TX paths. This provides proper
>> synchronization between readers and updaters of the cached key
>> references.
>>
>> Also remove the cached sec_type and sec_type_grp fields from dp_peer.
>> These fields duplicate information already available through the cached
>> key configuration and may become inconsistent with dp_peer->keys[].
>> Derive the encryption type directly from the key configuration so that
>> the cached key entry remains the single source of truth.
>>
>> Move cache invalidation to sta_pre_rcu_remove(), which fires before the
>> RCU grace period in station teardown, ensuring no stale pointer remains
>> visible to the data path when mac80211 frees the keys in
>> __sta_info_destroy_part2().
>>
>> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
>>
>> Signed-off-by: Aishwarya R <aishwarya.r@oss.qualcomm.com>
> Please rebase, this does not apply against the current 'main'
>

Thanks for pointing this out. Rebased the changes and updated v2.

> Applying: wifi: ath12k: protect DP peer key cache with RCU
> Using index info to reconstruct a base tree...
> M       drivers/net/wireless/ath/ath12k/dp_peer.c
> M       drivers/net/wireless/ath/ath12k/dp_peer.h
> M       drivers/net/wireless/ath/ath12k/mac.c
> M       drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> M       drivers/net/wireless/ath/ath12k/wifi7/hw.c
> M       drivers/net/wireless/ath/ath12k/wmi.h
> Falling back to patching base and 3-way merge...
> Auto-merging drivers/net/wireless/ath/ath12k/wmi.h
> Auto-merging drivers/net/wireless/ath/ath12k/wifi7/hw.c
> Auto-merging drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> Auto-merging drivers/net/wireless/ath/ath12k/mac.c
> Auto-merging drivers/net/wireless/ath/ath12k/dp_peer.h
> CONFLICT (content): Merge conflict in drivers/net/wireless/ath/ath12k/dp_peer.h
> Auto-merging drivers/net/wireless/ath/ath12k/dp_peer.c
> CONFLICT (content): Merge conflict in drivers/net/wireless/ath/ath12k/dp_peer.c
> Recorded preimage for 'drivers/net/wireless/ath/ath12k/dp_peer.c'
> Recorded preimage for 'drivers/net/wireless/ath/ath12k/dp_peer.h'
> error: Failed to merge in the changes.
> Patch failed at 0001 wifi: ath12k: protect DP peer key cache with RCU


