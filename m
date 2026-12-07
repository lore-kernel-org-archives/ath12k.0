Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90F2606A321
	for <ath12k@archiver.kernel.org>; Mon,  7 Dec 2026 02:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=plkkDHeD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZVycCUu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BaF8NbVT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0LTgfdRwxmyJs0BRA0BzJimcbaCGI7EyQPs3i/fVsLI=; b=plkkDHeD+vHts8
	kP5wx7LSqXOADMKh5L/qRqO4tzngSkoX0akorRl4RAxhKKWwsvMuk0OnpOvTCrOBcGuUjdTDDSTm8
	Wvbi/91Uvs6RDCcFo3cw84x8ZgRDAwIWwJhKDEk8CbgWko8XM2+G8l+AObjvG9fzgcVOTHw49OdLy
	dTf5jvyW049Hg7qSwFoTmtkAkao5RjASONwAMtcA0c/HtbXy/dQmbPKXm6QaFKtkme6bt9U2qbMmk
	/zIMZtlhX7OF90n/5eIwWzA9SiyrlGek6ES9/QTKVdy+4bbmIiIPNcp46lpOkE/xDO5jDgaBpE5Xk
	65extz1nowlobgopeM0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOIC-00000004Ojw-1qM7;
	Mon, 07 Dec 2026 02:17:28 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOI7-00000004Oje-2ius
	for ath12k@lists.infradead.org;
	Mon, 07 Dec 2026 02:17:24 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706uwM155664
	for <ath12k@lists.infradead.org>; Mon, 7 Dec 2026 02:17:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0LTgfdRwxmyJs0BRA0BzJimcbaCGI7EyQPs3i/fVsLI=; b=pZVycCUuaTE6GHVW
	4pppRT+twQK62u4Y7odQMm1iBWNBo4GE1H/szIYQ3AFPNMefkt+v0W9iiuLLBvwb
	K6G/5P1UqNZpjiL8QxtZSTNo6t9ZqZhJgrXx1xcsyoaR4VErComtsf/conDzhn5F
	yFXp4K0Q7dmbbSJaBX4Pc9J10Bgz1Dc3pOpls3ByDhrviFiFWxWaWLFnhWwnDok7
	Hndzg2l7CW9h7zWJJxsS2XnAXvVfZ13I/5zQtksbLVo9o+qPefy5udMfjKwdCvos
	XlXX+1oSvBSPT6lSlCSySSYg3erAYoyu3vk2RuGXte7fwbg2dnY65ID9Ix+/lPCw
	g6HxMA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshn27d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 07 Dec 2026 02:17:20 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8df69e39c53so1948129b3a.3
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 18:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796609840; x=1797214640; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0LTgfdRwxmyJs0BRA0BzJimcbaCGI7EyQPs3i/fVsLI=;
        b=BaF8NbVTesF3EeYsLVD/SWr5v+VRdkPdgiYBKIAFH35LrYpFFHzR/cHQ2i6f5Abg4R
         Gh9BOnZ/uKLvpRnwPqS7VYmvMPmiG3k0trbOB0o6KjowC77EWoXXW6K5sNzvTHVg14y+
         tzaZKswgaf33iHDtNH0FZgnwheeYSLIYcDbIfv7PfnJp/cZRU20tgkSCcFxWwBRpw00O
         Is5pbvuX62AvUtPBVX02jN4SvY1iukESW1OzSnpRNmzYs1nxnBGu8YZpE8E5B0dVDZzW
         NN7TKuX4xyvklYCQ2u4kLLbcRIIpEuviFD0IWiqbreKHBbgYns2l28kuC5iFiutUSmkS
         ib/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609840; x=1797214640;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0LTgfdRwxmyJs0BRA0BzJimcbaCGI7EyQPs3i/fVsLI=;
        b=n3Ee9T1miRoadnpQdl35shK5yvXN/q/I0XKCMXRmaVqWg5nZdH6gmEL1StzGwCz4JE
         zSXphbebz6Fl1z97hiuTlYo/AH0bO6c48Lks0xWeyJMsw3tfBnC9f+/qP+3LN+iVe5Qf
         TvZzM3xHizW9vkl3D83N3zwM/iWAf/YfssJRSNy6lZYlJ/4gCDA/HEAfOEYyAs2Gwu1J
         KIYFF30NO8dOO3nOOCotFeQlk94r5gtBJJgpX5rtOD3hStt8QD6Dt6wQb4UTuxxI5BB+
         RZmSAOCXmAtADZEf9Z3ne1kURKitrQvEO0b50LJOol/cEtoBEkoVyTUNkMiGanFHDYLR
         zcUw==
X-Forwarded-Encrypted: i=1; AL+hErF+JI4218SS64eTmTPIHVxWAkFzqoZAYLPXJkvkAam7BsDHXVSZ9cKSS35YMA7543ECX5wUnUY=@lists.infradead.org
X-Gm-Message-State: APuU4Z/VzXAKWBm7Kbcx8S87YWRyyHnMSo5cgR2f8BoldSlD29DwUJn/
	m0gMAzg0jFVpU8AIsrx3KLc7OfFgscAVkdxlb+Y6zYLGJTZ2tthTdQSnzmemC5De3CjzygYfv1Y
	LXIJWibcEBhF+ElIrzsGmc5yqh/1u1biZi/n/WnXCRD3r4GadFlGhrqowamim3yHk
X-Gm-Gg: AZFdTZfnbywycQaFf7cirhOp3K/4S0ojQBrFkpEAzbvPVRMmPawp2F1g7lPbYTm4/If
	0a1uv7tkK9VWIEHXqHj9qnewci9eabT5VkVoRN5Udg/zmv75gnif/oNRqQsicT/pc+V9qGqCoc5
	vGZXwYYTo4dxpZrYeFe1zrcFZcHP4kDEhvk9dKONVXHjmon6Gtx+GII6RayoNNCSPzhWCfM0K88
	phN5IX02c5GnhCMBNhzN7627+o1aqr6giSjSFMaoJmXThjkKsQHi66LjjYURXZAei4eeTqz9UMG
	tAE2DnP+4aW3jC1qX07fKZTlG0b836uuoS6kF2+ywI+xPXJkRJYFXFjZI+Ept/NBQF7iAZy8128
	LETj2TOl2p4vvR14TZpd1Uv/lLAeTp6wvabPjW3KrjXUsYKk8YyRXPUF7CBxKPNu2qHhIRZTxcm
	ti9Ow=
X-Received: by 2002:a05:6a00:6c9e:b0:878:3783:8a88 with SMTP id d2e1a72fcca58-8de2e7c391dmr8087438b3a.52.1796609840329;
        Sun, 06 Dec 2026 18:17:20 -0800 (PST)
X-Received: by 2002:a05:6a00:6c9e:b0:878:3783:8a88 with SMTP id d2e1a72fcca58-8de2e7c391dmr8087416b3a.52.1796609839802;
        Sun, 06 Dec 2026 18:17:19 -0800 (PST)
Received: from [10.239.104.253] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef80sm5010750b3a.13.2026.12.06.18.17.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 18:17:19 -0800 (PST)
Message-ID: <c28011c9-f4e2-4ddf-812c-dea5655b2964@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:17:15 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next v2] wifi: ath12k: protect DP peer key cache with
 RCU
To: Aishwarya R <aishwarya.r@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261202055753.339220-1-aishwarya.r@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202055753.339220-1-aishwarya.r@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNCBTYWx0ZWRfX7/4oDoIzLVN4
 oV10jbWfWifNt9htbqjOvWeDTpk8ZNXueUD5RfN7wQi6XnSkI66YAGTj71x54c7dpwKDOHoTO4t
 Z9mCEGQYTVSQod8+Xa3s1LRK0MsAR6s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNCBTYWx0ZWRfX3iPnNH4laCgN
 3M5HPG5gUmBymedHdja6GJmwL4hDc1NP9HcwQcVzsTYihyRmTPhz+CsCTo5yAqHe30ONIrQ3ZWF
 pj0zgb0kUbCgWRjOUCDlNegTBcdvESONf1GMpLh2ntME1nBVWg3hVqwl6sqOgogK7i/bTRfLxBX
 eGwv9KtNLrjzwqTLjm0a2oHUwljBjRL/zosl5Em3iA7MBL7Tjz3+Vpim693ImIO8KXxnIA1btR2
 6RloS37zwQTyixwsMUkCHQXGv431PJvG0rXEnLJCl4NlIl7lKdF+JQVZX739uKhoGXQpfwfAd0X
 jTwdU1xioWxHihgdIRdgHLQvt3b53GldQiwbfbzvl78YU0jkMfA1s7m7tFGk50vbT4rnCPrEcN1
 WdxrD3gFzj1MhB18HyIrBXWIQEWU9kPJTM9FRkVpbFUh5nF01AsU9zqC2l2ulFZhwcHCqMidZxM
 hRyDyOpvzI56M4ezjOA==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b161731 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=Sa7A8vskjuwnACSJzgAA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: baBMWGhqYqd6hEdVhf9EjofsAH3E8YC4
X-Proofpoint-GUID: baBMWGhqYqd6hEdVhf9EjofsAH3E8YC4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070004
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_181723_905806_B3BA0AC8 
X-CRM114-Status: UNSURE (   8.70  )
X-CRM114-Notice: Please train this message.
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



On 12/2/2026 1:57 PM, Aishwarya R wrote:

> +void ath12k_mac_op_sta_pre_rcu_remove(struct ieee80211_hw *hw,
> +				      struct ieee80211_vif *vif,
> +				      struct ieee80211_sta *sta)
> +{
> +	struct ath12k_vif *ahvif = ath12k_vif_to_ahvif(vif);
> +	struct ath12k_sta *ahsta = ath12k_sta_to_ahsta(sta);
> +	unsigned long links = ahsta->links_map;
> +	struct ath12k_link_vif *arvif;
> +	struct ath12k_link_sta *arsta;
> +	u8 link_id;
> +	int ret;
> +
> +	lockdep_assert_wiphy(hw->wiphy);
> +
> +	for_each_set_bit(link_id, &links, IEEE80211_MLD_MAX_NUM_LINKS) {
> +		arvif = wiphy_dereference(hw->wiphy, ahvif->link[link_id]);
> +		arsta = wiphy_dereference(hw->wiphy, ahsta->link[link_id]);
> +
> +		if (WARN_ON(!arvif || !arsta || !arvif->ar))
> +			continue;
> +
> +		ret = ath12k_mac_clear_peer_keys(arvif, sta);
> +		if (ret && ret != -ENOENT)
> +			ath12k_warn(arvif->ar->ab,
> +				    "failed to clear peer keys for %pM link %u: %d\n",
> +				    arsta->addr, link_id, ret);
> +	}

missed one nit in earlier review: ath12k_mac_clear_peer_keys() now only uses arvif to
reach ar->ah->dp_hw and sta to find the dp_peer. That dp_peer is per MLD, so the first
iteration already clears every entry and the rest is unnecessary?


