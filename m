Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7C0606A680
	for <ath12k@archiver.kernel.org>; Sun, 13 Dec 2026 10:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HwvZ+vI7;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q5r6dNTk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RoyannVL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X0VaVOpenh4LBbiy4cf9+Elk8pfG3GWlyVKDGyAcnHY=; b=HwvZ+vI7H9kWSB
	2xB5viOOiXtLtJQm8F5rq6uWBqzMNVcslJfz+HFXvsVJSdv36jm42kdaYjRAUMpx3aevZ3/w2EcPW
	6fnyvsPnwudrrbwuKq7yww7jjJEh6hl8kr+pUaeXBcn4zVlNk6AC3fvPQ17+ZkOaJefPPltN7O27T
	d/DtG+yZORRxfPK0z4a1+iV+MceeXYTQdO5Vqi96bmu150x+X3stmRtlLf1sFhpvbShHAhu/b4o2U
	+m+rfyWbMU/ywOsY1/AZJrxmSKpBGeo9nF7JahAp4rPMxrV1Ay/LcgJ6KyOCFdANQIC+dl/Hj6l4u
	JL43uyo+dIC8pPig6Hcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgmV-00000004aTP-03R4;
	Sun, 13 Dec 2026 10:26:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgmS-00000004aSW-1Uky
	for ath12k@lists.infradead.org;
	Sun, 13 Dec 2026 10:26:13 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbSNh4142492
	for <ath12k@lists.infradead.org>; Sun, 13 Dec 2026 10:26:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X0VaVOpenh4LBbiy4cf9+Elk8pfG3GWlyVKDGyAcnHY=; b=Q5r6dNTk//OhkISk
	4Sd58OthpCjSDCmfo1aLVBEooncaVNI/pAmcLgoa4lS/lbLIhjzH6ThzptRVfU8h
	zbcUey5ikmptHyCr/YbKVmTSHD+qt9c1I9TnYBwwb1q+zV/KXQWVh7qE64f/kPEU
	1uNX9LNMJ5TcWB/9HhfJQl3Q1jdW/w2HrqvD7lD0WCU2kPAW9pf5fkNxEDaJeEog
	R3Z/CbaLpRg5AAO1xFwG6eRsW3pcpCF5Tje/m2Kk5w+59qVCZnMKtoH+ovRB2YYP
	gfJddnM8VvvB2M/YVjFMid++LOn4/zkrs3nb1rV6tbXajDw9hQiU9fgGgMg+OqrU
	TBnGvg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj32f33-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Sun, 13 Dec 2026 10:26:11 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-382af5cfc58so3375085eec.0
        for <ath12k@lists.infradead.org>; Sun, 13 Dec 2026 02:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797157568; x=1797762368; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X0VaVOpenh4LBbiy4cf9+Elk8pfG3GWlyVKDGyAcnHY=;
        b=RoyannVLEtlyOrjLXjNRDL4VVNQI+hlFtPn77B4bPOGgK+cMBxlA9YHELzsf00NAto
         5fuul2gBggs9At8p+PYnQZLecCGYsrfxRcfQxy8Zfs59lZIpBrBKK4sO5HqS9kGMi46w
         oArQ9rq41jezjcY53NJiXjnxATcIdg2WlPLR6fliwiUL+R9ICYxayg2zblqrFPOTRde1
         jVUWwP8aJAbkQHr1b0gnyeSyPhsUBRrYxI5ShENHn83HApOVV23/LO/D2ldFKoFVJkHH
         nJsGWNdsCNkaRNNo6LEvqsRZZd/c14FK9d3VU15B7cMLdNXjqs4M3d5sQzffCuhVwGpV
         Fo1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157568; x=1797762368;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X0VaVOpenh4LBbiy4cf9+Elk8pfG3GWlyVKDGyAcnHY=;
        b=alw1oYHUABFSHIAo5Z8ssBPlJXIf9N5b445ZKQ1zhRqxB4SOHeVPIQEnyLPT1iYYms
         JeLZsrYIaXZFC1NCr0025V5ipj79ig7QPzyDi7KCupFFtqSKFhRG1svmlBEOVJrhdCcD
         SziM1cxV0sohc89bHFBRTnr9NTBhUUJFykcRLRmqYNUDk13o6HZtPcxPPQodNhAyoBCT
         Jy7HFtSKMcFBPLPHhEhgxrDNv2hzon1DeX5+NNM0Hbs8Sk9jSD44mU11mCeHF9Nr5YCi
         hNw0oCPl/vETt6NwR8W4tTxL5itJjm6bOzy9jQlO3ZReHDrRdgXqtqZnkCEDZDpmiEWg
         42BQ==
X-Forwarded-Encrypted: i=1; AL+hErFzSB80Ls8UpHmtv8BwBGpVHg/YjvI6AiAGXMgHGLdlm53F2ALVxtMI94qSA/AvYe/STI7OYms=@lists.infradead.org
X-Gm-Message-State: AB4q+uHvBF/yYf1nmnd+x6/zfTrWJP7WaDDSx5RXKwtnEkN8q9FqIhSW
	gHM/fNUpyAh8GlUe85GfNHEROLxFSw733GSprRCB16LPda3SEzrXotHwWOmU8VTtHnD7mGbmnul
	bms2SzpsbTWUti4In1nrU6Dn+KWaOJzp2g7ztlYd3orC/fSEKRlmMbxjCtygG7d2J
X-Gm-Gg: AZFdTZcShpHmgVG2GDz0Lt0VvfeXaWA/mNZQfjGeTUOoRKNlN/4MRlxu9QwEzE0AR5r
	+ZYNv2I4bBgDYc4g5nOu7vRgbA+MNk0GHOEcSZ2yoDnbXR7XsDxjkOt2lJRgXz5ZlNrSljk0F+z
	lrWCTOw6XzSPq7R86FbfwGWK4Wggmm0sHD3judu8jqDQs6YEGqWONKk2muwq4fmpiIKGIfzJIXD
	tjcoraSLGTD5GcN5iIGvxViHYeRPtDMvP7Kf+/M2cPbPXanJBDjHb0oONyWgIj0c+K8Le9rCafG
	3qzQBLKYsYD0hu/b820+BaxueJxA8nS3kBKq7GrncpGt8GFkU7dvQB4vYeQNf7Fk2EW1FyFeFxv
	GqU4bvJHdCynAV0kciLSy/3BnMFjhllul98t8YEnpyhz3OkOHZdXUdgxJ4k5od+ethzVInn+gDK
	z4IbrI7KQ=
X-Received: by 2002:a05:7300:7c0d:b0:389:9f31:5600 with SMTP id 5a478bee46e88-389f640099amr5338056eec.38.1797157568253;
        Sun, 13 Dec 2026 02:26:08 -0800 (PST)
X-Received: by 2002:a05:7300:7c0d:b0:389:9f31:5600 with SMTP id 5a478bee46e88-389f640099amr5338025eec.38.1797157567801;
        Sun, 13 Dec 2026 02:26:07 -0800 (PST)
Received: from [172.17.2.215] ([157.51.133.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7729041sm20239173eec.27.2026.12.13.02.26.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 02:26:07 -0800 (PST)
Message-ID: <fcc1efa8-e080-47e3-b78a-5ac8d86ff923@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 15:56:04 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v2] wifi: ath12k: protect DP peer key cache with
 RCU
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261202055753.339220-1-aishwarya.r@oss.qualcomm.com>
 <c28011c9-f4e2-4ddf-812c-dea5655b2964@oss.qualcomm.com>
Content-Language: en-US
From: Aishwarya R <aishwarya.r@oss.qualcomm.com>
In-Reply-To: <c28011c9-f4e2-4ddf-812c-dea5655b2964@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: aGJissl7DShefIvy39EHnlvcWnRI8eAC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA0MCBTYWx0ZWRfX2sFu3LWw9Xpr
 Uhx4piNDmjbZ0Jl6NNH962D1DXGQr+EkAp6ZeZcUW6HRat3yH9t3AOVsomoIbBwxD7oSB4IufF6
 Jbgv4M+XDa/xv3/bUgX3+ogkzOAziTqxFUpKrZuXY7t9/yIambvlObssN3er8x/H6Qf8vA4r3Hv
 GoLibGEkMocCsXKfnLApssh7+lnoGAZdTieb1brwED7TrIDI8HGQDSfWvABSo3XSmZXZ2J32qNj
 +8taZo6/tfAQdbJE29x3xk2VG/X+Evm1YaZsV3csWw1CaLwRR9WV4cxZDpecK1UfYWK+W40xrG6
 3n4/GEYdxJtEFhCAMO9rltuwEU6PKjVI0EJmdg9l3NgENdD+vqfHpOk9zkryQ58ShKMOILashDQ
 l7CflSyv6TR8DMGCbQXjwUUM7VlOt7LQnj/TYqRYVvEOSRtnukb95gvzzHFJgDyjbbbVyHXzPfb
 LidSsRebQ2JiRXM443w==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1e72c3 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=n9P6RhsTCVM7hXfG9CUrzA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=n3_BwfDni315KQiR2KYA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA0MCBTYWx0ZWRfXxweNrrohnYWg
 YPg24T6vmBV7bdMEfAQYn43JXSAXtoG/xwAUCSrk4un51XI6Haa3w5eXhy+srUxHJPCTL8ACYcr
 ltoBkWgg9vl4fek/juDfq4G2lCffu1Y=
X-Proofpoint-ORIG-GUID: aGJissl7DShefIvy39EHnlvcWnRI8eAC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_022612_422351_3F557887 
X-CRM114-Status: GOOD (  11.54  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/2026 7:47 AM, Baochen Qiang wrote:
> 
> 
> On 12/2/2026 1:57 PM, Aishwarya R wrote:
> 
>> +void ath12k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
>> +				      struct ieee80211_vif *vif,
>> +				      struct ieee80211_sta *sta)
>> +{
>> +	struct ath12k_vif *ahvif = ath12k_vif_to_ahvif(vif);
>> +	struct ath12k_sta *ahsta = ath12k_sta_to_ahsta(sta);
>> +	unsigned long links = ahsta->links_map;
>> +	struct ath12k_link_vif *arvif;
>> +	struct ath12k_link_sta *arsta;
>> +	u8 link_id;
>> +	int ret;
>> +
>> +	lockdep_assert_wiphy(hw->wiphy);
>> +
>> +	for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
>> +		arvif = wiphy_dereference(hw->wiphy, ahvif->link[link_id]);
>> +		arsta = wiphy_dereference(hw->wiphy, ahsta->link[link_id]);
>> +
>> +		if (WARN_ON(!arvif || !arsta || !arvif->ar))
>> +			continue;
>> +
>> +		ret = ath12k_mac_clear_peer_keys(arvif, sta);
>> +		if (ret && ret != -ENOENT)
>> +			ath12k_warn(arvif->ar->ab,
>> +				    "failed to clear peer keys for %pM link %u: %d\n",
>> +				    arsta->addr, link_id, ret);
>> +	}
> 
> missed one nit in earlier review: ath12k_mac_clear_peer_keys() now only uses arvif to
> reach ar->ah->dp_hw and sta to find the dp_peer. That dp_peer is per MLD, so the first
> iteration already clears every entry and the rest is unnecessary?
> 

Thanks for pointing this out. will fix this in next revision


