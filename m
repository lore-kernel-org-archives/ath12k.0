Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE3A606A68C
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 10:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iPtOOs5O;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K/QoF7Dj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVEyGCwZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mDnLHAMBF6p9Bu3lF0Vp9bFfs05hHip+uZRbxvXj52A=; b=iPtOOs5OfJxswm
	ZvgBf7hea4QBqOlwOgXG7v5y1SbNR7jf94FcFJiiobrqwFt+fSxZQDRzMhJHeuZHsJhlMdiCS/zzx
	KgGXDPdBxlSK4I2l3VnZRQxDZP+wUISwsSCIGUrhhau97dMhqx2/XBDOh8iZ+VJLvBIzsiv0T4Jcd
	vtyno+klLAZp4U1f2X00jZD7Bmg2UYxuU6TFpG2Jk1eLEy4TG2F3SG0MTp4onH7MXCUdbEJnTNiSX
	CkLwzwj9UWSKtrmp8DfEd8//bp1gEwuttd3ksJW31/uxu8onFxs128B2R0w5j9lkGlW9OjoGto1kt
	FtzL8jxkTsJ9wzM9lFDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3e5-00000007BNd-0DWV;
	Mon, 14 Dec 2026 10:51:05 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3e2-00000007BN1-1r32
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 10:51:03 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhEVq1001237
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 10:51:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mDnLHAMBF6p9Bu3lF0Vp9bFfs05hHip+uZRbxvXj52A=; b=K/QoF7DjDtWSmpd2
	IAOIgfTPJjA2xqdCAZw0TK8xADarE3Z2LagDhb5BB0wsjdmcMeLeRzyGY2JjBj69
	VgN/TsTvkn/kSQn4D+U7J2EZcSR1udyCFHda421nvSQuIrEWuWgc0bQ9IRTmrlYB
	oWp5ZwaRHW5QaXojqSl0z+bMjJIXieStE4t8Qx7LV9DRqFagQq6O1JpNXifL6ORu
	zod0xK5V6HGEaoSpdZ1fjnlEVPSDwgDv5OB25Qem+iPAsWrPS2s0Sq5hs/TPUzAx
	brP7P59rh6qBZmn05sq6zTQH9G5iQgGb05WeEWsrgMZ2AKF+mHMYeshmaajQ8tOx
	c9Q3iQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj35n0u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 10:51:01 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0329e57eeso28367835ad.3
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 02:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245461; x=1797850261; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDnLHAMBF6p9Bu3lF0Vp9bFfs05hHip+uZRbxvXj52A=;
        b=iVEyGCwZqerZUCMeFhaLjC98/vprv/hCEO89NC0ayIYLIggaP4U2W+ebEhVSjxK54q
         HxFZSWzNn59iuSIp1PZwYJ78ailYKSRuhZ3VbyO8cmh5WxJ+I3cXmnlqv6KajiUVYeYv
         5KN7WLviZ3jKdLZ3Jmh+jXasHnMMNdxEI1mzenVd9gNSwQ5AdrLXXHFTPBhNEeYynlM/
         gV6M7lLRnef8wIhVZQle0qAOV7XMVrURYWFRkypFvsAc3woKoVh5t/HFeEb9jC3vunxL
         APw3WWhSVvUaa3u9QmhxVkxAZ/GPdYTx2NDrcf+RJRtB1l98vzAQk18tCwpVin85gVbo
         eB8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245461; x=1797850261;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mDnLHAMBF6p9Bu3lF0Vp9bFfs05hHip+uZRbxvXj52A=;
        b=gABnrPJ6a0iRBymSYaJztKXshUqOcacXtqcm4OYiLlEn5+2Q1X4wvGxiQsABxRC+cm
         U/cMEv1MzDHGStSJV1yajjUK9NaxALWnDU3FKSSdkAIEtvu8fcTnv6+BLYNDosKQZpTj
         fdBhKmCzNulNzuUprQAGkHyaJf7MUexVS13s4y7U5zLR+E6/nsTNUqFi0fMBW21SS2Uo
         pkgMK3FSnD8Iv20PQqQX0Kd91z1PxE3c0whq16Bc+8Cy0rz8rTmy9sBeTxm/Nm567XSv
         TquPy5x8Ghic5Np99rJyP2gm5xHJlKeAoveuQTRhGoT5iDDsP2cb2T0SbfX2cLBZA3vC
         +pFQ==
X-Forwarded-Encrypted: i=1; AL+hErFkyWhrZNdi9tWHC6+vL9HIVDBKPFUe7fXLdR7vNiKVNIM9XRkGnaND8FsF+BIxPfNv9/hCK1g=@lists.infradead.org
X-Gm-Message-State: AB4q+uFJysblfSdswXfgzD8Tdp+AcFCiToMigvEqn5TY1K88Nquok5DV
	F4AniR9vByWkHnbzJutTnpAZqbElCCZqIolgv776ruRc8XyErHZYibaK7wqvTRXZHUkydWHXISm
	A43ZCRB1xlUzP7+zZUz3gErg6tzqM6e8C9VXxbGJiL7n2oSK2edRI1qpEZl51No/S
X-Gm-Gg: AZFdTZfd8QkCoKUEdNGpNlveHQ2778I7LmB0ilgmZSM/XcBVmFxIvu+3hoxJ0btpBLH
	IjCcBIvcfMz7DLYgTwGsX7EyEA7ZiCdypCXPFCoqqG3Audb/z8JwpXUZ3fKs4BhO+QZIILsk436
	FNP9JyJN7Ls7HijsVUiyqy4Z/yZYUXFlEr/psomm5t+WX5xTJqw0dJI5Nf3Ua1evd7zOfa30kEN
	kFHIG+rxMeHSyHwBM+u3V9S8wTuqN/4cMXTLMKnkFRQZcfDDg5Lma5CqQ5sgBisDFcPP2o9rjEq
	GvASuaqZNJrgTN4EUR5/FACGYGohUJwtsb7jmpq6ry5BzJhxrEisBUeikuYti+AFbfKNPT4tQHa
	eqH6yUii11GerVBbjMoIYT6Vn0+stVgXpq414lL4N1p4eW0KOQbawtrPvDqHvidpolYbBNc4tfr
	EaVg==
X-Received: by 2002:a17:902:ef50:b0:2f4:9a77:25e7 with SMTP id d9443c01a7336-2f49f59ca24mr47636875ad.31.1797245460988;
        Mon, 14 Dec 2026 02:51:00 -0800 (PST)
X-Received: by 2002:a17:902:ef50:b0:2f4:9a77:25e7 with SMTP id d9443c01a7336-2f49f59ca24mr47636725ad.31.1797245460358;
        Mon, 14 Dec 2026 02:51:00 -0800 (PST)
Received: from [10.152.194.17] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3078d61sm40147765ad.26.2026.12.14.02.50.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:51:00 -0800 (PST)
Message-ID: <827eef39-7d9a-46f1-800a-56e142479c93@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:20:57 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v3] wifi: ath12k: protect DP peer key cache with
 RCU
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261214065435.905757-1-aishwarya.r@oss.qualcomm.com>
 <f0b1db8b-ed84-45df-8bf3-ad12660a4450@oss.qualcomm.com>
Content-Language: en-US
From: Aishwarya R <aishwarya.r@oss.qualcomm.com>
In-Reply-To: <f0b1db8b-ed84-45df-8bf3-ad12660a4450@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -NZMqL2MKwivMb0pPt-nIJNy2GCQUvi-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX9TjJ1/Ua4HXo
 NxQbV+oW8FatvM2fXWPlu8vKov1lXT+ZsHUVfp9ZbqLtK8KULOTFeqTjQQ67IeHnYT2FEaZUFWz
 1RW+4SmlADVLxBvRy2drV3X6+pcLVE2z1dkl+jKrAT39omhMlz2Y5UcnduAL/fRhDvBbvforfDs
 hFKMLgxqc9++lqohoFPsIe2Ivs0n9tFrSDYyMt0DKGiOtH2rEzc6trG/jguyIjVAMsQyG/dGT57
 3GmzOGQPQL65GPdvL1CeZEKHWeHp6gn4ItHZz8rsV9EkX9liPldVML4AvJQ6KNVNcR6qgrvrwbD
 bSFHRV2bSxDmHdakUxtNQrgDJXw9HLW9OEohoxa/VVNmXueEzdcg6vDrEUE5q61iuGoSkUhWJ8Q
 JRVYpctAwQ5Cflh2s/MzoZpRlediSI6yzPusvnTFYpTyYrf1cV47QKrHv6h8R3CkMmIZKcAsMcG
 Jrn81KWtHIx84mVe+Dg==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1fca15 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=20WJ0UKm_8comfpWveIA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXzPw/T1BK46th
 C5vcUJaUaAL59XKrY+Som4OhzjeSqQb9CfOWgmiIVuzU2b4Dkv9AEMSY5Z5sSxi0+tVjc4Mae0N
 n6cCFimzCsS3S1lizSj9gvwf47VztGg=
X-Proofpoint-ORIG-GUID: -NZMqL2MKwivMb0pPt-nIJNy2GCQUvi-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_025102_515767_BF002A9B 
X-CRM114-Status: GOOD (  24.57  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/2026 2:28 PM, Baochen Qiang wrote:
> 
> 
> On 12/14/2026 2:54 PM, Aishwarya R wrote:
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
>> ---
>> Changes in v3:
>> - fixed redundant dp_peer key clearing in sta_pre_rcu_remove
>> - rebased the changes
>> Changes in v2:
>> - Rebased the changes
>> ---
>>   drivers/net/wireless/ath/ath12k/dp_peer.c     |  49 +++++
>>   drivers/net/wireless/ath/ath12k/dp_peer.h     |  11 +-
>>   drivers/net/wireless/ath/ath12k/mac.c         | 182 +++++++-----------
>>   drivers/net/wireless/ath/ath12k/mac.h         |   3 +
>>   .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |   4 +-
>>   drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  23 ++-
>>   drivers/net/wireless/ath/ath12k/wifi7/hw.c    |   7 +-
>>   drivers/net/wireless/ath/ath12k/wmi.h         |   5 +-
>>   8 files changed, 159 insertions(+), 125 deletions(-)
>>
>> diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
>> index e945e4fc7b59..ac61088476e2 100644
>> --- a/drivers/net/wireless/ath/ath12k/dp_peer.c
>> +++ b/drivers/net/wireless/ath/ath12k/dp_peer.c
>> @@ -394,6 +394,55 @@ struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr(struct ath12k_dp_hw *dp_hw, u
>>   }
>>   EXPORT_SYMBOL(ath12k_dp_peer_find_by_addr);
>>   
>> +int ath12k_dp_peer_set_key_config(struct ath12k_dp_hw *dp_hw,
>> +				  const u8 *peer_addr,
>> +				  enum set_key_cmd cmd,
>> +				  struct ieee80211_key_conf *key,
>> +				  struct ieee80211_sta *sta)
>> +{
>> +	struct ath12k_dp_peer *dp_peer;
>> +
>> +	guard(spinlock_bh)(&dp_hw->peer_lock);
>> +
>> +	if (sta)
>> +		dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw, (u8 *)peer_addr,
>> +							      sta);
>> +	else
>> +		dp_peer = ath12k_dp_peer_find_by_addr(dp_hw, (u8 *)peer_addr);
>> +
>> +	if (!dp_peer) {
>> +		/* No peer means no key to disable. */
>> +		if (cmd == DISABLE_KEY)
>> +			return 0;
>> +
>> +		return -ENOENT;
>> +	}
>> +
>> +	switch (cmd) {
>> +	case SET_KEY:
>> +		rcu_assign_pointer(dp_peer->keys[key->keyidx], key);
>> +		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
>> +			WRITE_ONCE(dp_peer->ucast_keyidx, key->keyidx);
>> +		else
>> +			WRITE_ONCE(dp_peer->mcast_keyidx, key->keyidx);
>> +		return 0;
>> +	case DISABLE_KEY:
>> +		rcu_assign_pointer(dp_peer->keys[key->keyidx], NULL);
>> +		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE) {
>> +			if (READ_ONCE(dp_peer->ucast_keyidx) == key->keyidx)
>> +				WRITE_ONCE(dp_peer->ucast_keyidx,
>> +					   WMI_INVALID_KEY_INDEX);
>> +		} else {
>> +			if (READ_ONCE(dp_peer->mcast_keyidx) == key->keyidx)
>> +				WRITE_ONCE(dp_peer->mcast_keyidx,
>> +					   WMI_INVALID_KEY_INDEX);
>> +		}
>> +		return 0;
>> +	default:
>> +		return -EINVAL;
>> +	}
>> +}
>> +
>>   void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
>>   				   struct ath12k_dp_peer *dp_peer)
>>   {
>> diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
>> index f43c3337aa37..f44fef204554 100644
>> --- a/drivers/net/wireless/ath/ath12k/dp_peer.h
>> +++ b/drivers/net/wireless/ath/ath12k/dp_peer.h
>> @@ -153,11 +153,8 @@ struct ath12k_dp_peer {
>>   	 */
>>   	u16 free_slot_map;
>>   
>> -	u16 sec_type_grp;
>> -	u16 sec_type;
>> -
>>   	/* Info used in MMIC verification of * RX fragments */
>> -	struct ieee80211_key_conf *keys[WMI_MAX_KEY_INDEX + 1];
>> +	struct ieee80211_key_conf __rcu *keys[WMI_MAX_KEY_INDEX + 1];
>>   	struct ath12k_dp_link_peer __rcu *link_peers[ATH12K_NUM_MAX_LINKS];
>>   	struct ath12k_reoq_buf reoq_bufs[IEEE80211_NUM_TIDS + 1];
>>   	struct ath12k_dp_rx_tid rx_tid[IEEE80211_NUM_TIDS + 1];
>> @@ -240,4 +237,10 @@ ath12k_dp_peer_get_peerid_index(struct ath12k_dp *dp, u16 peer_id)
>>   	return (peer_id & ATH12K_PEER_ML_ID_VALID) ? peer_id
>>   		: ((dp->device_id << ATH12K_DP_PEER_TABLE_DEVICE_ID_SHIFT) | peer_id);
>>   }
>> +
>> +int ath12k_dp_peer_set_key_config(struct ath12k_dp_hw *dp_hw,
>> +				  const u8 *peer_addr,
>> +				  enum set_key_cmd cmd,
>> +				  struct ieee80211_key_conf *key,
>> +				  struct ieee80211_sta *sta);
>>   #endif
>> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
>> index fc0e30c5162a..0026c0e439f9 100644
>> --- a/drivers/net/wireless/ath/ath12k/mac.c
>> +++ b/drivers/net/wireless/ath/ath12k/mac.c
>> @@ -6215,55 +6215,31 @@ static int ath12k_install_key(struct ath12k_link_vif *arvif,
>>   	return ret;
>>   }
>>   
>> -static int ath12k_clear_peer_keys(struct ath12k_link_vif *arvif,
>> -				  const u8 *addr)
>> +static int ath12k_mac_clear_peer_keys(struct ath12k_hw *ah,
>> +				      struct ieee80211_sta *sta)
>>   {
>> -	struct ath12k *ar = arvif->ar;
>> -	struct ath12k_base *ab = ar->ab;
>> -	struct ath12k_dp_link_peer *peer;
>> -	int first_errno = 0;
>> -	int ret;
>> -	int i, len;
>> -	u32 flags = 0;
>> -	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
>> -	struct ieee80211_key_conf *keys[WMI_MAX_KEY_INDEX + 1] = {};
>> +	struct ath12k_dp_hw *dp_hw = &ah->dp_hw;
>> +	struct ath12k_dp_peer *dp_peer;
>> +	int i;
>>   
>> -	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
>> +	lockdep_assert_wiphy(ah->hw->wiphy);
>>   
>> -	spin_lock_bh(&dp->dp_lock);
>> -	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id, addr);
>> -	if (!peer || !peer->dp_peer) {
>> -		spin_unlock_bh(&dp->dp_lock);
>> +	spin_lock_bh(&dp_hw->peer_lock);
>> +	dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw,
>> +						      (u8 *)sta->addr, sta);
>> +	if (!dp_peer) {
>> +		spin_unlock_bh(&dp_hw->peer_lock);
>>   		return -ENOENT;
>>   	}
>>   
>> -	len = ARRAY_SIZE(peer->dp_peer->keys);
>> -	for (i = 0; i < len; i++) {
>> -		if (!peer->dp_peer->keys[i])
>> -			continue;
>> -
>> -		keys[i] = peer->dp_peer->keys[i];
>> -		peer->dp_peer->keys[i] = NULL;
>> -	}
>> -
>> -	spin_unlock_bh(&dp->dp_lock);
>> -
>> -	for (i = 0; i < len; i++) {
>> -		if (!keys[i])
>> -			continue;
>> -
>> -		/* key flags are not required to delete the key */
>> -		ret = ath12k_install_key(arvif, keys[i],
>> -					 DISABLE_KEY, addr, flags);
>> -		if (ret < 0 && first_errno == 0)
>> -			first_errno = ret;
>> +	for (i = 0; i < ARRAY_SIZE(dp_peer->keys); i++)
>> +		rcu_assign_pointer(dp_peer->keys[i], NULL);
>>   
>> -		if (ret < 0)
>> -			ath12k_warn(ab, "failed to remove peer key %d: %d\n",
>> -				    i, ret);
>> -	}
>> +	WRITE_ONCE(dp_peer->ucast_keyidx, WMI_INVALID_KEY_INDEX);
>> +	WRITE_ONCE(dp_peer->mcast_keyidx, WMI_INVALID_KEY_INDEX);
>> +	spin_unlock_bh(&dp_hw->peer_lock);
>>   
>> -	return first_errno;
>> +	return 0;
>>   }
>>   
>>   static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>> @@ -6273,12 +6249,12 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>>   {
>>   	struct ieee80211_sta *sta = NULL;
>>   	struct ath12k_base *ab = ar->ab;
>> -	struct ath12k_dp_link_peer *peer;
>>   	struct ath12k_sta *ahsta;
>> +	const u8 *dp_peer_addr;
>>   	const u8 *peer_addr;
>> +	struct ath12k_dp_peer *dp_peer;
>>   	int ret;
>>   	u32 flags = 0;
>> -	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
>>   
>>   	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
>>   
>> @@ -6288,41 +6264,46 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>>   	if (test_bit(ATH12K_FLAG_HW_CRYPTO_DISABLED, &ab->dev_flags))
>>   		return 1;
>>   
>> -	if (sta)
>> +	if (sta) {
>>   		peer_addr = arsta->addr;
>> -	else
>> +		dp_peer_addr = sta->addr;
>> +	} else {
>>   		peer_addr = arvif->bssid;
>> +		/*
>> +		 * For STA vifs the dp_peer is indexed by the AP MLD address
>> +		 * (vif->cfg.ap_addr), not the per-link BSSID in arvif->bssid.
>> +		 */
>> +		if (arvif->ahvif->vdev_type == WMI_VDEV_TYPE_STA)
>> +			dp_peer_addr = arvif->ahvif->vif->cfg.ap_addr;
>> +		else
>> +			dp_peer_addr = peer_addr;
>> +	}
>>   
>>   	key->hw_key_idx = key->keyidx;
>>   
>> -	/* the peer should not disappear in mid-way (unless FW goes awry) since
>> -	 * we already hold wiphy lock. we just make sure its there now.
>> -	 */
>> -	spin_lock_bh(&dp->dp_lock);
>> -	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id,
>> -							 peer_addr);
>> -	if (!peer || !peer->dp_peer) {
>> -		spin_unlock_bh(&dp->dp_lock);
>> +	if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
>> +		flags = WMI_KEY_PAIRWISE;
>> +	else
>> +		flags = WMI_KEY_GROUP;
>>   
>> +	/* Avoid sending DISABLE_KEY for an already deleted peer. */
>> +	spin_lock_bh(&ar->ah->dp_hw.peer_lock);
>> +	if (sta)
>> +		dp_peer = ath12k_dp_peer_find_by_addr_and_sta(&ar->ah->dp_hw,
>> +							      (u8 *)dp_peer_addr, sta);
>> +	else
>> +		dp_peer = ath12k_dp_peer_find_by_addr(&ar->ah->dp_hw,
>> +						      (u8 *)dp_peer_addr);
>> +	spin_unlock_bh(&ar->ah->dp_hw.peer_lock);
>> +	if (!dp_peer) {
>>   		if (cmd == SET_KEY) {
>>   			ath12k_warn(ab, "cannot install key for non-existent peer %pM\n",
>>   				    peer_addr);
>>   			return -EOPNOTSUPP;
>>   		}
>> -
>> -		/* if the peer doesn't exist there is no key to disable
>> -		 * anymore
>> -		 */
>>   		return 0;
>>   	}
>>   
>> -	spin_unlock_bh(&dp->dp_lock);
>> -
>> -	if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
>> -		flags = WMI_KEY_PAIRWISE;
>> -	else
>> -		flags = WMI_KEY_GROUP;
>> -
>>   	ret = ath12k_install_key(arvif, key, cmd, peer_addr, flags);
>>   	if (ret) {
>>   		ath12k_warn(ab, "ath12k_install_key failed (%d)\n", ret);
>> @@ -6335,29 +6316,10 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>>   		return ret;
>>   	}
>>   
>> -	spin_lock_bh(&dp->dp_lock);
>> -	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id,
>> -							 peer_addr);
>> -	if (peer && peer->dp_peer && cmd == SET_KEY) {
>> -		peer->dp_peer->keys[key->keyidx] = key;
>> -		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE) {
>> -			peer->dp_peer->ucast_keyidx = key->keyidx;
>> -			peer->dp_peer->sec_type =
>> -					ath12k_dp_tx_get_encrypt_type(key->cipher);
>> -		} else {
>> -			peer->dp_peer->mcast_keyidx = key->keyidx;
>> -			peer->dp_peer->sec_type_grp =
>> -					ath12k_dp_tx_get_encrypt_type(key->cipher);
>> -		}
>> -	} else if (peer && peer->dp_peer && cmd == DISABLE_KEY) {
>> -		peer->dp_peer->keys[key->keyidx] = NULL;
>> -		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
>> -			peer->dp_peer->ucast_keyidx = 0;
>> -		else
>> -			peer->dp_peer->mcast_keyidx = 0;
>> -	} else if (!peer)
>> -		/* impossible unless FW goes crazy */
>> -		ath12k_warn(ab, "peer %pM disappeared!\n", peer_addr);
>> +	ret = ath12k_dp_peer_set_key_config(&ar->ah->dp_hw, dp_peer_addr,
>> +					    cmd, key, sta);
>> +	if (ret)
>> +		return ret;
>>   
>>   	if (sta) {
>>   		ahsta = ath12k_sta_to_ahsta(sta);
>> @@ -6379,8 +6341,6 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>>   		}
>>   	}
>>   
>> -	spin_unlock_bh(&dp->dp_lock);
>> -
>>   	return 0;
>>   }
>>   
>> @@ -7237,30 +7197,13 @@ static void ath12k_mac_station_post_remove(struct ath12k *ar,
>>   	spin_unlock_bh(&dp->dp_lock);
>>   }
>>   
>> -static int ath12k_mac_station_unauthorize(struct ath12k *ar,
>> -					  struct ath12k_link_vif *arvif,
>> -					  struct ath12k_link_sta *arsta)
>> +static void ath12k_mac_station_unauthorize(struct ath12k *ar,
>> +					   struct ath12k_link_vif *arvif,
>> +					   struct ath12k_link_sta *arsta)
>>   {
>> -	int ret;
>> -
>>   	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
>>   
>>   	arsta->ahsta->is_authorized = false;
>> -
>> -	/* Driver must clear the keys during the state change from
>> -	 * IEEE80211_STA_AUTHORIZED to IEEE80211_STA_ASSOC, since after
>> -	 * returning from here, mac80211 is going to delete the keys
>> -	 * in __sta_info_destroy_part2(). This will ensure that the driver does
>> -	 * not retain stale key references after mac80211 deletes the keys.
>> -	 */
>> -	ret = ath12k_clear_peer_keys(arvif, arsta->addr);
>> -	if (ret) {
>> -		ath12k_warn(ar->ab, "failed to clear all peer keys for vdev %i: %d\n",
>> -			    arvif->vdev_id, ret);
>> -		return ret;
>> -	}
>> -
>> -	return 0;
>>   }
>>   
>>   static int ath12k_mac_station_authorize(struct ath12k *ar,
>> @@ -7936,6 +7879,27 @@ static int ath12k_mac_select_links(struct ath12k_base *ab,
>>   	return 0;
>>   }
>>   
>> +/*
>> + * Clear cached key references before mac80211's station-removal grace
>> + * period, so it also protects readers until ieee80211_free_sta_keys().
>> + */
>> +void ath12k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
>> +				      struct ieee80211_vif *vif,
>> +				      struct ieee80211_sta *sta)
>> +{
>> +	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
>> +	int ret;
>> +
>> +	lockdep_assert_wiphy(hw->wiphy);
>> +
>> +	ret = ath12k_mac_clear_peer_keys(ah, sta);
>> +	if (ret && ret != -ENOENT)
> ath12k_mac_clear_peer_keys() can now only return 0 or -ENOENT, which means
> this condition is always false. Maybe make ath12k_mac_clear_peer_keys() return void (just
> leave a log print there and return when the dp_peer is not found) and call it directly here?
> 
Agreed. Addressed this in v4


