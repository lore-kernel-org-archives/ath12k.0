Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B39A7606A31A
	for <ath12k@archiver.kernel.org>; Tue,  1 Dec 2026 17:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z+4ryS2V;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CBvCioaN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qrf1ht4I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KJcUNVzFkLq8n+o4aQrmNQIamVS9C18OnJbwUR3bL3o=; b=z+4ryS2VwkR0Pa
	UXzs13uVEou+zM9/07/9jnG68oX/Ng2OSftpRqr+oKzdZPpDNrvXJpvcf5ZauPsDlm+u37iOGRBlv
	rCYMjh9Lxv/YUZ37fnjMoLlcBsTDtcEI3FX6oKoevopaL0ye0ZP0Hv9A77r/P1+CsxQYh5+9/7qaT
	tYnkEiyid76wFXWTeDa6CL2xBlhQp2ftwcthGj8xn5VWB4VmteJAVabBgScCxOM3CcZdfcMAgNskN
	2MeuLAJG5Lfu7yCu8d5qVlN6/TiNgzTcFBukMHM+NygWjkK1gIWsnTGA9M209Swjd8U4+i5AsxOLE
	B4R8/lvH551jAutaQy8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRzN-00000008zOj-3VO0;
	Tue, 01 Dec 2026 17:50:01 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRzJ-00000008zMh-1lSR
	for ath12k@lists.infradead.org;
	Tue, 01 Dec 2026 17:49:59 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7A5L2749761
	for <ath12k@lists.infradead.org>; Tue, 1 Dec 2026 17:49:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KJcUNVzFkLq8n+o4aQrmNQIamVS9C18OnJbwUR3bL3o=; b=CBvCioaNIhrNOaJB
	78qEBj62DB74OEBAln9Zx4oXvt+MF6u67eflglsixlRgYTGPG4ytfw65O2FYd7eW
	4zwu5ZI8xS9QoUdyVgovUWRMmRbpfOq1mrM+pCp23yb/yubk0nVZGLq0OrbufXVV
	7XYMExKynjGcDzhaOAaeE9MsxjIgBIAsTPMQ0J6DY18y7pW+2cvBpFlPmiQtxO6W
	LSRI+TE5TFJOiY03mDEQprUx2W3ZC3JQw9jaFn20w4pzmYZesueN+4j2to2E6GGY
	lacioTXdHa+I54PVD/P/arvgv8TVPpjV/j5WqFM7uq+LRLXAv+Bx3vGivIJzhZ+3
	qi7HJQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke344s2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 17:49:56 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso17788359eec.0
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 09:49:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796147395; x=1796752195; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJcUNVzFkLq8n+o4aQrmNQIamVS9C18OnJbwUR3bL3o=;
        b=Qrf1ht4IUF9PNXJPfamkvFUKsm8kuU1vKPuZNCTdPhY96ctV0mnqEcI3SZre4mVP/W
         PcCJf/0luJeR41l77lCsNaMFsVyP9Piq+PxMeYGZOGc7K0gPq7ltRpc9eFVwXb/mGXK+
         15VSNA7HJgqM8elpogAFp3npj3b2jkLwPLwPdj7MidFP6sJP+yP1RjwnoWHv6x0JxAeW
         bNytOKaCbNeVtP35/5HqVh5fbNcKwUQ8IiXJcxOFXj0pw5kCkOhqB9b9QIqWgxXJTx8K
         rs4SPCMCb7PLnYrMSkOFpi3k2OG08GX2shVTB70XUwRq0htuNyKIvUxEop0l0Ro4wbuG
         N27A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147395; x=1796752195;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJcUNVzFkLq8n+o4aQrmNQIamVS9C18OnJbwUR3bL3o=;
        b=i83XZn0Ut4Mz0AYNCqOameTh+YdvS9epyL5H4Gc088wajbP3zTH+w/BPkGc2RN4MQl
         hGOiDqqSqt8WOFeUft03bu8QudC6Kh/zAHeC6qelmvFOejo2DQ27FaXN64ufnesnyxpw
         Wo/JarEJvKLDxSl12+QzvBjaq8q8faSmm/HcGYpS1zJ6J3PImHBr1lzNP1+9uCsxN2RH
         oLoHAYjBb/7sp1Z7YmhofW3XQVTzgiYrLSc/N+yCFbNZhubHPIzK+ijfa9lKD1VisZo8
         hpblEzts5Mh9YTE/j95xOw80J3oyyqKm6HVnmg1A2WbAOeytCCmqFbGRJLVM3PUkmFNH
         ZmFA==
X-Forwarded-Encrypted: i=1; AL+hErG6BX28qpTLtnHATUWN7bi2DK5xpVAbJukR55nGTrWrYEVcYHjPDuyiJ58YphdSZo/h7u1sAHM=@lists.infradead.org
X-Gm-Message-State: APuU4Z8hMB/YJTEH42GKNXi/227ijz4cwhZarHUJeBjCUjwewvowgQ2U
	rKkN+b16Cqh71ZIozW4gSpnuqfKJpH0w5jFys0eNabnl+fshMYO0+WRXJhu9OnYITzS9jwRilpe
	WWeMqe0sXIgBGdq+UwqqANiOFlk4AVM/kzAwWMWRV9RIs0IBgHZ4mlR4NOlKT1WL1
X-Gm-Gg: AZFdTZcd5DUYJ32TCaWm9LCtYVcvg/OqGaA/K1uUeK233SMR4zIuw/bBBt35zWAejaF
	rKxjTmniVOQOtGtsorAHxmMF6Mn199nHewdh5VdIkBaSpr+DKNghXm4tehmpoMuqR0XLbki36ta
	Hu+uV7bz7ZVVTQVxEXW1CxIoVQuG3zrIV/RSF+RnWL85nxMP5JLaU+sRxT/OCMOw3kpowrdcxnJ
	SBz6u8Cpni9/OpPV6iDb4qvtxMZbUoe7PC2Nviac2j11+FWY7VrxDEvTF45vY2Rm3eYbsm0ttP/
	PNFy5NyUAHGdxluV4VTKWWVGPMbDhkK0orSA1SbH63O8JgHEQaY9drp8hbmx95sWdBjTgBe0l3o
	6kEo9a16QO1DlJMozhbW9xpl6ZPsxkTDO9avnKpfgmtTaQf4UZUY8JVhF480BgUHFIsvbWL0zl0
	KwkzvTT7vJbWatXPr/vIYyRYTN77vjTx/W
X-Received: by 2002:a05:701b:4588:10b0:195:76af:b810 with SMTP id a92af1059eb24-1b5972b4691mr13874571c88.25.1796147395086;
        Tue, 01 Dec 2026 09:49:55 -0800 (PST)
X-Received: by 2002:a05:701b:4588:10b0:195:76af:b810 with SMTP id a92af1059eb24-1b5972b4691mr13874548c88.25.1796147394363;
        Tue, 01 Dec 2026 09:49:54 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm32863711c88.7.2026.12.01.09.49.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:49:53 -0800 (PST)
Message-ID: <d2de73b5-5ef7-4984-83b1-0862fa7242d6@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 09:49:53 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: protect DP peer key cache with RCU
To: Aishwarya R <aishwarya.r@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261111105340.2087766-1-aishwarya.r@oss.qualcomm.com>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261111105340.2087766-1-aishwarya.r@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: pvxAcBuVpXN1rotkt7MFWA41CEm4U53f
X-Proofpoint-GUID: pvxAcBuVpXN1rotkt7MFWA41CEm4U53f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX8uVp5P4rCQft
 RM4WlzuaDCiwVnRVBPrt/1c8ivWLyj1APzKi8/vc+LpnidL9+weY8vuFXqN0fCras0lTHZFtBKI
 O716oz8ubEV6sggWMtsJhWlJZSqAoUQEyu+zV2kpHGPrRlt2k9ywnnF+IAfmSrK4fewai+B3kk+
 FI/Ow5N+LWZsPuL37HuU9zOthgwKz/5AHyBSLYWjphoI8LMQGT/sEVgGz4Ln0xgY8GV+HjNJfqt
 uAD22EvOK38OS39Dp5P/ISUy3GcsT5VjjjNEk5QfVxRKLXe81FxAG82PllDI8pYFkjc+Tygugqr
 GmbF/28XmWjT88iT7AlKnmKDeA1S0Sqo8i0CC9Jk5P6/hmUSz5Q3zrvw2toqVcBFkcfTY0H4pIk
 YqznowZLIixdhQ7GjrPa9wflPh68YD1aPHL2SaZUOjKbajzeK8ubuFk8tHAFZnw6yQ3WY+fmKju
 n91zxe1BtH4wjhKIHQA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX/oiQq+EFVN3x
 1gYTeCWuTFpXETR7VxCE089HZRuSc7tDJ6psv7sadRARHf8WBrVwuwuJ/ucvplLnYX00L3XpGbB
 +H+ks1i89mZkNLNSYutDkrGZTluylVk=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0f08c4 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=DnpynxnshfnYwbSaeTMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010070
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_094957_734261_4B38AF49 
X-CRM114-Status: GOOD (  15.54  )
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

On 11/11/2026 2:53 AM, Aishwarya R wrote:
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
Please rebase, this does not apply against the current 'main'

Applying: wifi: ath12k: protect DP peer key cache with RCU
Using index info to reconstruct a base tree...
M       drivers/net/wireless/ath/ath12k/dp_peer.c
M       drivers/net/wireless/ath/ath12k/dp_peer.h
M       drivers/net/wireless/ath/ath12k/mac.c
M       drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
M       drivers/net/wireless/ath/ath12k/wifi7/hw.c
M       drivers/net/wireless/ath/ath12k/wmi.h
Falling back to patching base and 3-way merge...
Auto-merging drivers/net/wireless/ath/ath12k/wmi.h
Auto-merging drivers/net/wireless/ath/ath12k/wifi7/hw.c
Auto-merging drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
Auto-merging drivers/net/wireless/ath/ath12k/mac.c
Auto-merging drivers/net/wireless/ath/ath12k/dp_peer.h
CONFLICT (content): Merge conflict in drivers/net/wireless/ath/ath12k/dp_peer.h
Auto-merging drivers/net/wireless/ath/ath12k/dp_peer.c
CONFLICT (content): Merge conflict in drivers/net/wireless/ath/ath12k/dp_peer.c
Recorded preimage for 'drivers/net/wireless/ath/ath12k/dp_peer.c'
Recorded preimage for 'drivers/net/wireless/ath/ath12k/dp_peer.h'
error: Failed to merge in the changes.
Patch failed at 0001 wifi: ath12k: protect DP peer key cache with RCU

