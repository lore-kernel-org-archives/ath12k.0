Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9AE606A31D
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 08:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gKfkiabq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p5/VU7hS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjykyGey
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UQDTZU19YVl0joAN7W2Cpz2NVn2ed8NwDoAJbr643M8=; b=gKfkiabqW8FHEF
	iTwrEIKVAl4hnsxmtuJu9vw36/b+19IWk+2ls+N/80LvJpuG853U5rcKq5UtnTnodE4AB2pq84kJG
	EBtHvgvLePU1PXJgRfWK8GmYkFHU6LwiIypfRVgtkJaJZF/JgqlKtA/h2exiA7izaPcnU1cuP9T6f
	Ms94i5xPX3x9LdlL5ZwQjoGO+3moRHrWupjm37PEnH99SZnGWPtUQ5B47iKaqB+IZEt1skLdCwMrx
	mjFjr9go7bZV34+dZ6rJaxCGXNL9yLlZa/LJ3x2oBYlxnv6U1Oi3j4cSo2nlTV1gjLvirwLAF0vYs
	TOy4yC3IqwwaP/9SsFIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1ti-00000006mSh-2Ikj;
	Mon, 14 Dec 2026 08:59:06 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1tf-00000006mRo-41z4
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 08:59:05 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8vb8J2988360
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 08:59:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UQDTZU19YVl0joAN7W2Cpz2NVn2ed8NwDoAJbr643M8=; b=p5/VU7hSZbkshXUb
	qSXjt3CvhKs+88EWxD81y7XYNIeMzv4y2OdwHaChLYDiFyRrwT8shf908xc4aQ1b
	AAUm7CqfN6STtS4D/R03/B5iRwGwNQ047l28mhuF6jEH86s7caHc8ZNKiU+x6Fx3
	aK8LyWa82QBKigPt483aexO82MuQnrbinywSspTNp2JB6WCs0LoUMsgcd9nLznBm
	tdh39s0dL4mhqSVWt+iRbafFm0sRhl1/P1pkOvZcyfwlBvtM1AkVbBy9D0SgGHBE
	9tC7ajrPnZNYyW5Nrkt4krDNBAgilJocf+uC7KiLg9rMmfrfwiz2bGGs6loTo8uc
	nR4zMA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd9806e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 08:59:03 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso2449998a91.2
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 00:59:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797238743; x=1797843543; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UQDTZU19YVl0joAN7W2Cpz2NVn2ed8NwDoAJbr643M8=;
        b=LjykyGeyy+8TRACZM4vgW5MRFQzhZ9ukOlSyrUr/6uE7wx9CwyyuU8bxc3fL0XYnuH
         F8WRneIuXtBhuGwwEV5wIi0ae4J/px5OlXQaE1Tb0vXFcOEjY24tRKxPtQjr0ORgNK0t
         p15wmVJeQleKJjCQ1e8NbcYM8hJTsSTy2t1yNIBFE6bZjzr6vtIWVsdjNtFoXIVb/fl5
         baW2n5zjaoksrwzmkfoEverrU7ytWfZErvkekEi6AhIZ7GgV+ZTA2aWtw8byTNl7j/vq
         WbsUBCOELww169tEFH+ioRK6cSOrwEibHdAniLESqz9Fw2dFRCl08wqBbhcG/S7xGRwd
         prWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238743; x=1797843543;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UQDTZU19YVl0joAN7W2Cpz2NVn2ed8NwDoAJbr643M8=;
        b=Citn2vzxe8zsIpaYfB7UCXeoqj3KSKdOhOj4DBDLgcugFjarot5BFSJvJzQJANF26r
         5VHmD2SlITFDdkbZExCEcdhbcmplVw4EYmD8tBseXOe+9bfVC9GN4XnHvlKL8oaMD03i
         dG/3+sClpI1hWrJw25ylYHjUtcUyGb+YMnnVg1frg05QZD/covV3HWFVceQo8LOgpY0B
         o4FavkKLbEN+DcvvEuw6QXkuFxnEFcI8srK05jwcUJMZmB1aO2ELL3zefqRO4uAm6TrB
         9fS8Bp4dMw06EGVlmzDJHSSIQx/K3RL7krctfdlBy0X3iEawJsiBp/qctdytg0emohxj
         R3Mw==
X-Forwarded-Encrypted: i=1; AL+hErF8gnkz6ykidGGmyKJUXo7Lj++AB9UAn7ah5VQdJKPWPMEsdTUOjSQm6/NOV9cMh2EkC5YQxPo=@lists.infradead.org
X-Gm-Message-State: AB4q+uGN75qhIvJ9fJrY52vEg4WbtH7nWbQHBbXAQ4wPgkgKSWv1D1JY
	9+SSS8o4V2O1YbEh66FkjWBJ+7KVdV8WFExDUKHVyz1I+E4GsTNmJljtjZxhpDYnlQuw/mlZpDl
	BtZWPr7D93e8KQE9SGfXp7nolXUGiHx+5vjeyl9XBouJTMT/bsO8SJ7aKqTmQFRxL
X-Gm-Gg: AZFdTZecTO+R264lDro55rfR5gaIUDW0u78gdfObDBJDR+7FJC4aumEy9CGoaaqwtdb
	cstWiYUOPdScInkg34yJdDcB2smK48pm4qKc+wm2u10ns5CJK5mRbFn7/re5foBcvZpI9aqu3NN
	K1jZiMPT3iP+qdYg+NOrugMG/+943XhePrMHgLrPkPDzBcKs6G6cIoL7QTL2ZqyMzfmegOONi5Y
	Ja08rQynqki/8s2gln1HQGXO6MCg5SAK3/5HqCjn44WV8fmQFw/+pI0OkaucL5mkmRJ2xJ5lZOH
	hZrrOQH1sFFgdNGIo946NtisNu7Xg9IKQ4Evb7cCTZsRwMvTQl0gIIHOodPQ02+DtOgqqNeo6YI
	+CdU0IrniMq09DkrRc0zBZL8j84bC0D+ieO1gd2I+x+to6xc8RyRoztofjfmmkDASaugKsG0Sg/
	W9zZRAVfwWsZNuvcZXSYUbnVXIwL+siiO8
X-Received: by 2002:a17:90b:5188:b0:3b8:b407:3d1 with SMTP id 98e67ed59e1d1-3b8e062484fmr4253292a91.20.1797238742511;
        Mon, 14 Dec 2026 00:59:02 -0800 (PST)
X-Received: by 2002:a17:90b:5188:b0:3b8:b407:3d1 with SMTP id 98e67ed59e1d1-3b8e062484fmr4253279a91.20.1797238741744;
        Mon, 14 Dec 2026 00:59:01 -0800 (PST)
Received: from [10.133.33.42] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2978sm3014128b3a.15.2026.12.14.00.59.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:59:01 -0800 (PST)
Message-ID: <f0b1db8b-ed84-45df-8bf3-ad12660a4450@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:58:58 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v3] wifi: ath12k: protect DP peer key cache with
 RCU
To: Aishwarya R <aishwarya.r@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261214065435.905757-1-aishwarya.r@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261214065435.905757-1-aishwarya.r@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1fafd7 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Xa5NyDslGOIZqr9cFL8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 6rHO1rVv4F_bAIsmoaMHbgmo3aqhkTxG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX+moVRhlwI6IZ
 E9D4o5owOgGciEQHuxz79yQ1OzYqSmqdJWHPLXL4SqBmN3EQn5G/s8srievt9i65m1WyK9facux
 GDhoREKRGE+jRlVAWw6nsaMs2Q8LMJlTX1bYEeUt2cPxHuu0D77RddZa3pyPDAaokbzpRTYR2ML
 gzr0SGGVKDWP7iTiaHV+LzoYLnhoRJnWTEYDe9dKYvB+P4Tn8lYqnx6FomvQLSyJkMryyyyy3/6
 ML2QjQ0IbqweyMBKGOqOcRUwU7lgna+i3as8QJCt4HcqwIVdmzYaSbPmdivC5r/AUzRvHNKyEY3
 yaR+W3iJmAIGemgF8HdurGXmLGqXo+fuk9RJF4XQpdGiVW9PtXwNSvoP2fnnnwoaAJqqVX/r0O+
 ZjogSIit0s62BBlY2hKqGia2cWh4vWXPgHphz8eu7tmj/pRnQV3NIB138dL1jtZKTOgVKLOLhkf
 lLGd8cmLYkO7BFMaJ1Q==
X-Proofpoint-ORIG-GUID: 6rHO1rVv4F_bAIsmoaMHbgmo3aqhkTxG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNSBTYWx0ZWRfX9L1OINmgZq5d
 4xsMF1RroBJRLkXobxGAA8HszaD4J5iGVrkH/6sgp7vnPlH6UtLcYf33ph4JL/K9DUtcy+WM36u
 pj3Sg54qVJ+SO8m+lxSCtwx1B86wxyA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_005904_019344_C0A0FCF7 
X-CRM114-Status: GOOD (  31.89  )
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



On 12/14/2026 2:54 PM, Aishwarya R wrote:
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
> ---
> Changes in v3:
> - fixed redundant dp_peer key clearing in sta_pre_rcu_remove
> - rebased the changes
> Changes in v2:
> - Rebased the changes
> ---
>  drivers/net/wireless/ath/ath12k/dp_peer.c     |  49 +++++
>  drivers/net/wireless/ath/ath12k/dp_peer.h     |  11 +-
>  drivers/net/wireless/ath/ath12k/mac.c         | 182 +++++++-----------
>  drivers/net/wireless/ath/ath12k/mac.h         |   3 +
>  .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |   4 +-
>  drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  23 ++-
>  drivers/net/wireless/ath/ath12k/wifi7/hw.c    |   7 +-
>  drivers/net/wireless/ath/ath12k/wmi.h         |   5 +-
>  8 files changed, 159 insertions(+), 125 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.c b/drivers/net/wireless/ath/ath12k/dp_peer.c
> index e945e4fc7b59..ac61088476e2 100644
> --- a/drivers/net/wireless/ath/ath12k/dp_peer.c
> +++ b/drivers/net/wireless/ath/ath12k/dp_peer.c
> @@ -394,6 +394,55 @@ struct ath12k_dp_peer *ath12k_dp_peer_find_by_addr(struct ath12k_dp_hw *dp_hw, u
>  }
>  EXPORT_SYMBOL(ath12k_dp_peer_find_by_addr);
>  
> +int ath12k_dp_peer_set_key_config(struct ath12k_dp_hw *dp_hw,
> +				  const u8 *peer_addr,
> +				  enum set_key_cmd cmd,
> +				  struct ieee80211_key_conf *key,
> +				  struct ieee80211_sta *sta)
> +{
> +	struct ath12k_dp_peer *dp_peer;
> +
> +	guard(spinlock_bh)(&dp_hw->peer_lock);
> +
> +	if (sta)
> +		dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw, (u8 *)peer_addr,
> +							      sta);
> +	else
> +		dp_peer = ath12k_dp_peer_find_by_addr(dp_hw, (u8 *)peer_addr);
> +
> +	if (!dp_peer) {
> +		/* No peer means no key to disable. */
> +		if (cmd == DISABLE_KEY)
> +			return 0;
> +
> +		return -ENOENT;
> +	}
> +
> +	switch (cmd) {
> +	case SET_KEY:
> +		rcu_assign_pointer(dp_peer->keys[key->keyidx], key);
> +		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
> +			WRITE_ONCE(dp_peer->ucast_keyidx, key->keyidx);
> +		else
> +			WRITE_ONCE(dp_peer->mcast_keyidx, key->keyidx);
> +		return 0;
> +	case DISABLE_KEY:
> +		rcu_assign_pointer(dp_peer->keys[key->keyidx], NULL);
> +		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE) {
> +			if (READ_ONCE(dp_peer->ucast_keyidx) == key->keyidx)
> +				WRITE_ONCE(dp_peer->ucast_keyidx,
> +					   WMI_INVALID_KEY_INDEX);
> +		} else {
> +			if (READ_ONCE(dp_peer->mcast_keyidx) == key->keyidx)
> +				WRITE_ONCE(dp_peer->mcast_keyidx,
> +					   WMI_INVALID_KEY_INDEX);
> +		}
> +		return 0;
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
>  void ath12k_dp_peer_hash_table_add(struct ath12k_dp_hw *dp_hw,
>  				   struct ath12k_dp_peer *dp_peer)
>  {
> diff --git a/drivers/net/wireless/ath/ath12k/dp_peer.h b/drivers/net/wireless/ath/ath12k/dp_peer.h
> index f43c3337aa37..f44fef204554 100644
> --- a/drivers/net/wireless/ath/ath12k/dp_peer.h
> +++ b/drivers/net/wireless/ath/ath12k/dp_peer.h
> @@ -153,11 +153,8 @@ struct ath12k_dp_peer {
>  	 */
>  	u16 free_slot_map;
>  
> -	u16 sec_type_grp;
> -	u16 sec_type;
> -
>  	/* Info used in MMIC verification of * RX fragments */
> -	struct ieee80211_key_conf *keys[WMI_MAX_KEY_INDEX + 1];
> +	struct ieee80211_key_conf __rcu *keys[WMI_MAX_KEY_INDEX + 1];
>  	struct ath12k_dp_link_peer __rcu *link_peers[ATH12K_NUM_MAX_LINKS];
>  	struct ath12k_reoq_buf reoq_bufs[IEEE80211_NUM_TIDS + 1];
>  	struct ath12k_dp_rx_tid rx_tid[IEEE80211_NUM_TIDS + 1];
> @@ -240,4 +237,10 @@ ath12k_dp_peer_get_peerid_index(struct ath12k_dp *dp, u16 peer_id)
>  	return (peer_id & ATH12K_PEER_ML_ID_VALID) ? peer_id
>  		: ((dp->device_id << ATH12K_DP_PEER_TABLE_DEVICE_ID_SHIFT) | peer_id);
>  }
> +
> +int ath12k_dp_peer_set_key_config(struct ath12k_dp_hw *dp_hw,
> +				  const u8 *peer_addr,
> +				  enum set_key_cmd cmd,
> +				  struct ieee80211_key_conf *key,
> +				  struct ieee80211_sta *sta);
>  #endif
> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
> index fc0e30c5162a..0026c0e439f9 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -6215,55 +6215,31 @@ static int ath12k_install_key(struct ath12k_link_vif *arvif,
>  	return ret;
>  }
>  
> -static int ath12k_clear_peer_keys(struct ath12k_link_vif *arvif,
> -				  const u8 *addr)
> +static int ath12k_mac_clear_peer_keys(struct ath12k_hw *ah,
> +				      struct ieee80211_sta *sta)
>  {
> -	struct ath12k *ar = arvif->ar;
> -	struct ath12k_base *ab = ar->ab;
> -	struct ath12k_dp_link_peer *peer;
> -	int first_errno = 0;
> -	int ret;
> -	int i, len;
> -	u32 flags = 0;
> -	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
> -	struct ieee80211_key_conf *keys[WMI_MAX_KEY_INDEX + 1] = {};
> +	struct ath12k_dp_hw *dp_hw = &ah->dp_hw;
> +	struct ath12k_dp_peer *dp_peer;
> +	int i;
>  
> -	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
> +	lockdep_assert_wiphy(ah->hw->wiphy);
>  
> -	spin_lock_bh(&dp->dp_lock);
> -	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id, addr);
> -	if (!peer || !peer->dp_peer) {
> -		spin_unlock_bh(&dp->dp_lock);
> +	spin_lock_bh(&dp_hw->peer_lock);
> +	dp_peer = ath12k_dp_peer_find_by_addr_and_sta(dp_hw,
> +						      (u8 *)sta->addr, sta);
> +	if (!dp_peer) {
> +		spin_unlock_bh(&dp_hw->peer_lock);
>  		return -ENOENT;
>  	}
>  
> -	len = ARRAY_SIZE(peer->dp_peer->keys);
> -	for (i = 0; i < len; i++) {
> -		if (!peer->dp_peer->keys[i])
> -			continue;
> -
> -		keys[i] = peer->dp_peer->keys[i];
> -		peer->dp_peer->keys[i] = NULL;
> -	}
> -
> -	spin_unlock_bh(&dp->dp_lock);
> -
> -	for (i = 0; i < len; i++) {
> -		if (!keys[i])
> -			continue;
> -
> -		/* key flags are not required to delete the key */
> -		ret = ath12k_install_key(arvif, keys[i],
> -					 DISABLE_KEY, addr, flags);
> -		if (ret < 0 && first_errno == 0)
> -			first_errno = ret;
> +	for (i = 0; i < ARRAY_SIZE(dp_peer->keys); i++)
> +		rcu_assign_pointer(dp_peer->keys[i], NULL);
>  
> -		if (ret < 0)
> -			ath12k_warn(ab, "failed to remove peer key %d: %d\n",
> -				    i, ret);
> -	}
> +	WRITE_ONCE(dp_peer->ucast_keyidx, WMI_INVALID_KEY_INDEX);
> +	WRITE_ONCE(dp_peer->mcast_keyidx, WMI_INVALID_KEY_INDEX);
> +	spin_unlock_bh(&dp_hw->peer_lock);
>  
> -	return first_errno;
> +	return 0;
>  }
>  
>  static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
> @@ -6273,12 +6249,12 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>  {
>  	struct ieee80211_sta *sta = NULL;
>  	struct ath12k_base *ab = ar->ab;
> -	struct ath12k_dp_link_peer *peer;
>  	struct ath12k_sta *ahsta;
> +	const u8 *dp_peer_addr;
>  	const u8 *peer_addr;
> +	struct ath12k_dp_peer *dp_peer;
>  	int ret;
>  	u32 flags = 0;
> -	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
>  
>  	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
>  
> @@ -6288,41 +6264,46 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>  	if (test_bit(ATH12K_FLAG_HW_CRYPTO_DISABLED, &ab->dev_flags))
>  		return 1;
>  
> -	if (sta)
> +	if (sta) {
>  		peer_addr = arsta->addr;
> -	else
> +		dp_peer_addr = sta->addr;
> +	} else {
>  		peer_addr = arvif->bssid;
> +		/*
> +		 * For STA vifs the dp_peer is indexed by the AP MLD address
> +		 * (vif->cfg.ap_addr), not the per-link BSSID in arvif->bssid.
> +		 */
> +		if (arvif->ahvif->vdev_type == WMI_VDEV_TYPE_STA)
> +			dp_peer_addr = arvif->ahvif->vif->cfg.ap_addr;
> +		else
> +			dp_peer_addr = peer_addr;
> +	}
>  
>  	key->hw_key_idx = key->keyidx;
>  
> -	/* the peer should not disappear in mid-way (unless FW goes awry) since
> -	 * we already hold wiphy lock. we just make sure its there now.
> -	 */
> -	spin_lock_bh(&dp->dp_lock);
> -	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id,
> -							 peer_addr);
> -	if (!peer || !peer->dp_peer) {
> -		spin_unlock_bh(&dp->dp_lock);
> +	if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
> +		flags = WMI_KEY_PAIRWISE;
> +	else
> +		flags = WMI_KEY_GROUP;
>  
> +	/* Avoid sending DISABLE_KEY for an already deleted peer. */
> +	spin_lock_bh(&ar->ah->dp_hw.peer_lock);
> +	if (sta)
> +		dp_peer = ath12k_dp_peer_find_by_addr_and_sta(&ar->ah->dp_hw,
> +							      (u8 *)dp_peer_addr, sta);
> +	else
> +		dp_peer = ath12k_dp_peer_find_by_addr(&ar->ah->dp_hw,
> +						      (u8 *)dp_peer_addr);
> +	spin_unlock_bh(&ar->ah->dp_hw.peer_lock);
> +	if (!dp_peer) {
>  		if (cmd == SET_KEY) {
>  			ath12k_warn(ab, "cannot install key for non-existent peer %pM\n",
>  				    peer_addr);
>  			return -EOPNOTSUPP;
>  		}
> -
> -		/* if the peer doesn't exist there is no key to disable
> -		 * anymore
> -		 */
>  		return 0;
>  	}
>  
> -	spin_unlock_bh(&dp->dp_lock);
> -
> -	if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
> -		flags = WMI_KEY_PAIRWISE;
> -	else
> -		flags = WMI_KEY_GROUP;
> -
>  	ret = ath12k_install_key(arvif, key, cmd, peer_addr, flags);
>  	if (ret) {
>  		ath12k_warn(ab, "ath12k_install_key failed (%d)\n", ret);
> @@ -6335,29 +6316,10 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>  		return ret;
>  	}
>  
> -	spin_lock_bh(&dp->dp_lock);
> -	peer = ath12k_dp_link_peer_find_by_vdev_and_addr(dp, arvif->vdev_id,
> -							 peer_addr);
> -	if (peer && peer->dp_peer && cmd == SET_KEY) {
> -		peer->dp_peer->keys[key->keyidx] = key;
> -		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE) {
> -			peer->dp_peer->ucast_keyidx = key->keyidx;
> -			peer->dp_peer->sec_type =
> -					ath12k_dp_tx_get_encrypt_type(key->cipher);
> -		} else {
> -			peer->dp_peer->mcast_keyidx = key->keyidx;
> -			peer->dp_peer->sec_type_grp =
> -					ath12k_dp_tx_get_encrypt_type(key->cipher);
> -		}
> -	} else if (peer && peer->dp_peer && cmd == DISABLE_KEY) {
> -		peer->dp_peer->keys[key->keyidx] = NULL;
> -		if (key->flags & IEEE80211_KEY_FLAG_PAIRWISE)
> -			peer->dp_peer->ucast_keyidx = 0;
> -		else
> -			peer->dp_peer->mcast_keyidx = 0;
> -	} else if (!peer)
> -		/* impossible unless FW goes crazy */
> -		ath12k_warn(ab, "peer %pM disappeared!\n", peer_addr);
> +	ret = ath12k_dp_peer_set_key_config(&ar->ah->dp_hw, dp_peer_addr,
> +					    cmd, key, sta);
> +	if (ret)
> +		return ret;
>  
>  	if (sta) {
>  		ahsta = ath12k_sta_to_ahsta(sta);
> @@ -6379,8 +6341,6 @@ static int ath12k_mac_set_key(struct ath12k *ar, enum set_key_cmd cmd,
>  		}
>  	}
>  
> -	spin_unlock_bh(&dp->dp_lock);
> -
>  	return 0;
>  }
>  
> @@ -7237,30 +7197,13 @@ static void ath12k_mac_station_post_remove(struct ath12k *ar,
>  	spin_unlock_bh(&dp->dp_lock);
>  }
>  
> -static int ath12k_mac_station_unauthorize(struct ath12k *ar,
> -					  struct ath12k_link_vif *arvif,
> -					  struct ath12k_link_sta *arsta)
> +static void ath12k_mac_station_unauthorize(struct ath12k *ar,
> +					   struct ath12k_link_vif *arvif,
> +					   struct ath12k_link_sta *arsta)
>  {
> -	int ret;
> -
>  	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
>  
>  	arsta->ahsta->is_authorized = false;
> -
> -	/* Driver must clear the keys during the state change from
> -	 * IEEE80211_STA_AUTHORIZED to IEEE80211_STA_ASSOC, since after
> -	 * returning from here, mac80211 is going to delete the keys
> -	 * in __sta_info_destroy_part2(). This will ensure that the driver does
> -	 * not retain stale key references after mac80211 deletes the keys.
> -	 */
> -	ret = ath12k_clear_peer_keys(arvif, arsta->addr);
> -	if (ret) {
> -		ath12k_warn(ar->ab, "failed to clear all peer keys for vdev %i: %d\n",
> -			    arvif->vdev_id, ret);
> -		return ret;
> -	}
> -
> -	return 0;
>  }
>  
>  static int ath12k_mac_station_authorize(struct ath12k *ar,
> @@ -7936,6 +7879,27 @@ static int ath12k_mac_select_links(struct ath12k_base *ab,
>  	return 0;
>  }
>  
> +/*
> + * Clear cached key references before mac80211's station-removal grace
> + * period, so it also protects readers until ieee80211_free_sta_keys().
> + */
> +void ath12k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
> +				      struct ieee80211_vif *vif,
> +				      struct ieee80211_sta *sta)
> +{
> +	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
> +	int ret;
> +
> +	lockdep_assert_wiphy(hw->wiphy);
> +
> +	ret = ath12k_mac_clear_peer_keys(ah, sta);
> +	if (ret && ret != -ENOENT)
ath12k_mac_clear_peer_keys() can now only return 0 or -ENOENT, which means
this condition is always false. Maybe make ath12k_mac_clear_peer_keys() return void (just
leave a log print there and return when the dp_peer is not found) and call it directly here?


