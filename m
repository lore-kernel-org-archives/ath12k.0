Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1298606A336
	for <ath12k@archiver.kernel.org>; Tue,  8 Dec 2026 16:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LbOsvAhD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MLoRBwRi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JtL+0gtO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cE5xMwFy56gc3Wxs8sEDtaYi8vmoY0BmEPwWBkgH3rQ=; b=LbOsvAhDz/b+yC
	x/N7z2zAbd1XK51KZtO+GXuk006jqs5YSk6XqDwWC2HPOixOAZaT3Y+qR4cbGZX14ZV2aBfl2AaJn
	kCafz9joLI6ab9vgwrp0kpxiWHaA+6d+6wq0075ZQkv86shvqxo3k7ACp7SqOpJsTE9RuQksazi/H
	kbucr6pn8+i8JP59UGUPj/KOf7cBt4oV00xNY8R8bJMSCae2ghkdTSuY/duErMHzrKTZhTCmufO0b
	C5pnA+xMeQwG1p1iQOK7Eyew44dLQbNS2VA+/b3mAFzJe6Cl/Vs+jTOpRESQyt7RkSwsfuh2cqTRB
	V1WSHlhfuxJvs0V0FWTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayIb-00000009gXI-0UcK;
	Tue, 08 Dec 2026 16:44:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayIR-00000009gV0-0H6p
	for ath12k@lists.infradead.org;
	Tue, 08 Dec 2026 16:44:08 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8GEpI52843859
	for <ath12k@lists.infradead.org>; Tue, 8 Dec 2026 16:44:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cE5xMwFy56gc3Wxs8sEDtaYi8vmoY0BmEPwWBkgH3rQ=; b=MLoRBwRiKgC03g5a
	S+iR3eI/hkUKv/nZsu6FvzPsxov42xCuBAUG+FnweW6rTwKL/Hp/5Xed/rDtI7v8
	AXBZf6qzTHLchXQU3kszge/dCA428fLznEwicjZ0WJhJoTQLTvBqrklvPjVZ7lw/
	DNxKwmQqzTxCksHjGT+H0+njvpvi/ClmiGFjtaLyPYemgZe/q7cdXM+KmeDHojDa
	Aw2/tDxgAuKZtivNaKw6BNR8uPI5sr+H/PxKkWaCTq7e0MWheVfytgrg9yfjdjTu
	5CeyYI+xTV6/j1f751brMKshsE0xy6XL200aKGiYvDgL/1KJWZk/0ewZe1xL6bBv
	a3BY5Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3esvyd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 08 Dec 2026 16:44:03 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41b099809so4128956a91.1
        for <ath12k@lists.infradead.org>; Tue, 08 Dec 2026 08:44:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796748243; x=1797353043; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cE5xMwFy56gc3Wxs8sEDtaYi8vmoY0BmEPwWBkgH3rQ=;
        b=JtL+0gtOUlY+7tdnLANEZ+0OFuGUgXX+gePMUO2Blm938UlxI3IN7AOtgDxjYmlFuF
         Vt3Ug7fT3Zw4LrCPTl+26EtDwYT24SDpyJWvyV6w3lmU6XUTxngwN63wOmEyhu96ZUX1
         etpKMmW5/DFZzWgnktDlE7LycSJlg2+97HybjqGhYe6ohsZByvo3hbWCqdKsq89Qpklr
         sDPUp7OzpXy/AKMchNqVr28wXaY1o5SMCbhLPqWRqZ6ED6nvaTWqqLdpwX3+pXxIn7Dh
         qTIY7GmYrmtZk/rBsHAegFt2Gqs6t7FDHmcR6f7tQQ847L6kBKKcf5h+2XNMqEREjjFC
         24+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748243; x=1797353043;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cE5xMwFy56gc3Wxs8sEDtaYi8vmoY0BmEPwWBkgH3rQ=;
        b=WZFgl8BeeKgvn9I9D/IU3tvjdCcU1AvjhJL77roeUuoS2B32EIZkyAwie28gGIeCD4
         lNYmOpqQmyJnW0dlUSZ13GNxnK7xjkEGZ7lj19IMU/EqJk58An3FOZ07HaDR+IaMga5K
         BVT08FzvwAvRb4e65WwNGCuJ/X967aT0jI9/90cydGOUPN5tQpGz6pqr9kFrv7KO7OJf
         Qv/GqWW7ALVFwY5BAScc8zex4bSb4iGNrU1zR4juhuzF214NC0ddpd6F+NGqhh61IbQl
         iJDFuwsu/45riCkQplvehGuwEl3yZj0UJ/g14YY97blApFrkzd/9Y2iLhCZ9fDd/4WFo
         CRZg==
X-Forwarded-Encrypted: i=1; AL+hErH0pJnP9vaqF088w2Xsd3v0tE/FpeawviyAEDVyVjs2O9XrRGJMWWVq3sU04NC0hGWzaVEqWn0=@lists.infradead.org
X-Gm-Message-State: AB4q+uFpJLaw9IZShSxOIso5gRFDf/l0IimIrIIy8LPyztaz2MM281Uj
	K3/JLiEoz75z+WP3ntEDDhPp9YVc3lg9w8HPhAxpE4hDs8rYeVS2W8Vt6Fzmp1xQlrzJLAw8/d0
	hJFe4hp+I+is5fl8rzTfsaYl3q+h7jsYLZn96UI3d6TkG+W2vHPclCDjYJ4G+ZBNF
X-Gm-Gg: AZFdTZfVssrDE47undOq5W5+CkZYyq1N2lAxhTIM/A/di70HPO6CmhvaKk4BeAqaMzW
	UFhTadurRe3qwUH/IsjLwXjtWewgERUiSYPaug/WBWZgOmt60BQXxeqLiPcx+a0Fnaj7tO/6FL/
	ZnIoYa9lTtKbrgAT1N8apsCX93hu61RAG/UX0EJ2UEBr2LqoLSkWQBuqp9Z38WprjeCbi3Ejb/o
	6ueHOQlFGwZARX8T3vlpFkkAwqcaIWVfOsUr+okspQMyumgLmP/vU/ota5MkB9DsooHJExrCfwR
	cPmilDtZsq1OnLc9eBy5I9tR6ZajBihtEpp/XyMxXo/+cQ0nWRNmQ8uB6/5L7rlOTrZe/bZ4jvM
	t0o/tcBCKuSMuttApMP2UaqNi/zfvZOGr3KtjGk3Iun8u90YAjsOQGXvRYY9DDKXci2mGYWHpPl
	PQo11JyfQUVA==
X-Received: by 2002:a17:90b:3c8b:b0:3b0:aaed:48d0 with SMTP id 98e67ed59e1d1-3b86f725863mr64099a91.37.1796748242524;
        Tue, 08 Dec 2026 08:44:02 -0800 (PST)
X-Received: by 2002:a17:90b:3c8b:b0:3b0:aaed:48d0 with SMTP id 98e67ed59e1d1-3b86f725863mr64076a91.37.1796748242081;
        Tue, 08 Dec 2026 08:44:02 -0800 (PST)
Received: from [192.168.1.5] ([122.167.99.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f8322dcsm2383477a91.2.2026.12.08.08.43.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:44:01 -0800 (PST)
Message-ID: <32e6a31c-7b63-4e3d-981a-7adb71d7e806@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 22:13:57 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: move arsta grouping from
 rhashtable to per-radio hashtable
To: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Nagarajan Maran <nagarajan.maran@oss.qualcomm.com>
References: <20261021173318.1935569-1-maharaja.kennadyrajan@oss.qualcomm.com>
Content-Language: en-US
From: Sriram Ramachandran <sriram.ramachandran@oss.qualcomm.com>
In-Reply-To: <20261021173318.1935569-1-maharaja.kennadyrajan@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: KjIAOj6fslNM21B5AsZAv9Z2P9gytIlx
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b1833d3 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=k2VTT+iQtd27DVfHp8YgzQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=cG_gfTx7M-s454GmOcoA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1OSBTYWx0ZWRfX0uQBZIe6cpKb
 QPYyfJy0nlawK1IwpS9/0hdJ0keK+BqOFdZm7LnBeKsAFVPAe6HkYPgQxAd5nkLX8PL7ogCDfzT
 xx0Ouzo6wkoYk0rmxi1LVI3OoZh9O0Y=
X-Proofpoint-ORIG-GUID: KjIAOj6fslNM21B5AsZAv9Z2P9gytIlx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1OSBTYWx0ZWRfXy59B6bbZstPx
 XOJ10RnL971FCuG+Z1Nr23tJ57Td+dLXP6UTRYubwjAXJUCNLgOhCWHwSUeZTwqB0EAdW+/0Pqv
 n7FQYUknLXAcSAhIjUYornj91WcGPTGnh0N4DCmO+KUBtIoGgnBIz2jVxInyPVb2XMDT7patAA+
 YM3xFolzrRdZLaJaMCdEZyFaMejKoe/xW0wxwULSYvoZEReMzzoP2hLGWdGmdPdrfG+w5e7D6nT
 /MOPKDvefZpw+6RmjVgiaCaMC7zm0+4rHEVnzaGWeC44VfSmR0FCT9RfrC331OqqvysMGGN3wGA
 ++8O3ejn7ML03fV20+5geR/SF2DTGezOrC+S4PnSV0X+z3MnUgIPyo2AUkn/aNV9VOwIBXDWOwr
 Nf7Y6eCYYrOjOD7tuis3ePbascCOKGPF1Qy46SD3I2JXPHfQvIkz/pDgWzt66X1mrK5GpQOlTXd
 dHq4V3/IqnejB7JFesw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_084407_227578_C3177BE7 
X-CRM114-Status: GOOD (  17.08  )
X-Spam-Score: 0.5 (/)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 21-10-2026 23:03, Maharaja Kennadyrajan wrote:
> From: Nagarajan Maran <nagarajan.maran@oss.qualcomm.com>
>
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
> Move the lookup table down to the ath12k (per-radio) level, and switch its
> backing structure from rhashtable to hlist, which is simpler to walk in
> full for the iteration that some code paths already need. Each radio now
> owns its own table, so a lookup is inherently scoped to that radio, and
> the same address can occupy an entry on two different radios at once
> without any delete-then-insert workaround.
>
> Update ath12k_peer_sta_kickout_event(), ath12k_wmi_tlv_fw_stats_data_parse()
> and ath12k_wmi_tlv_rssi_chain_parse() to use the new per-radio arsta lookup
> helpers accordingly.
>
> The datapath's link-peer table (struct ath12k_dp_link_peer, in dp_peer.c) has
> the same device-level rhashtable design and delete-then-insert workaround; it
> is unaffected by this change and remains out of scope here.
>
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.5-01651-QCAHKSWPL_SILICONZ-1
>
> Signed-off-by: Nagarajan Maran <nagarajan.maran@oss.qualcomm.com>
> Co-developed-by: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>
> Signed-off-by: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>

Reviewed-by: Sriram R<sriram.ramachandran@oss.qualcomm.com>


