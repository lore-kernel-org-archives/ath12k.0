Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A9A606A68F
	for <ath12k@archiver.kernel.org>; Tue,  1 Dec 2026 07:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uspdxfqp;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDCB0h4J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZG43VB6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RDKkFfa6Fks8FfmOpI1g11CdikgQ2lAHiNqfMzQIz8o=; b=uspdxfqpUmPg9k
	HJHgz7ODQwXKt48pqT1ZXpiYU1ZZW1E+bIoqbrNjwhSDqooVlc0U7ayDDuXir5RbQG1/mSc4mm4+T
	87ZK4PlLT6qcVEyEoRqceP+UDLNskW+jYmxcKpJcOC8BpXw1X1QUIXykaVo4BA7lZweVdpCtAgAgA
	ZMjfglYmKb9/IFPSnikbPnexk/zJXWP+dEwvf8whxlNVL6DaDbTZcAOvpoWdNoTWYoqbWwrZ2j1Jg
	VvtbY3mNiNFzt3lF7ecYtWlISpjXyEIA5WGepUkT9zpMLpN8yHPZ7LKX8q9aeGwt/Fo8gXkGTTsxZ
	LSpL5RuI5i/GgUwqDUrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYI7u-00000006ssg-3JVy;
	Tue, 01 Dec 2026 07:18:10 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYI7b-00000006srb-33Cm
	for ath12k@lists.infradead.org;
	Tue, 01 Dec 2026 07:18:09 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12KtGp2784474
	for <ath12k@lists.infradead.org>; Tue, 1 Dec 2026 07:17:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RDKkFfa6Fks8FfmOpI1g11CdikgQ2lAHiNqfMzQIz8o=; b=DDCB0h4JFLIHBu34
	RGgzpLdYqvn33AiXWBg8rZwZO4u0D1fUOLM+dMJ62bHytHRQ2ukR7hmgQj6OGAqN
	8bMmBXCm8aUL3UBkOLW89SfIgFRvF6aAJFATmUqqk/G11T6knarW2a6wn6veJf4I
	s7F+uWdr6wZotDG5R8M4FgWaCP2snjCfWzjnp2yB3e1lqIuOfY3+DrlbFpynRwTH
	+z8M0moGFB08e5Qp1Wc6b5d397X9aNkO8BkrPQ5wIynPwGUkjJO13dd70fpu4YaV
	FQChYl9dMEA2nUzjaw330Cl2TJ6OMFnSeqdYoQSrOjdwTrarlTPtMNFaBcV0G/c1
	I2+pYQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx2e15-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 07:17:50 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b59be340dbso2688952c88.1
        for <ath12k@lists.infradead.org>; Mon, 30 Nov 2026 23:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796109470; x=1796714270; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDKkFfa6Fks8FfmOpI1g11CdikgQ2lAHiNqfMzQIz8o=;
        b=gZG43VB6y/y9URD3wuvG27rEeh3mNH6eqIEGCfg3nZZ+uESyQt+UB+d/f/Dt4n0PZG
         Jhd4CEzopt9yrqZgaCLHBzm3ul+N1R7IyKsKQjTlbBB3U/xcyCyMl7/kvmn7N34AkvEY
         eW6kxb/L3Qm/v5GrYexePBssRuH0w5JuKuqrzKmE+ARhI2eXeBTO0MAjrT6NSgEP5LUm
         wSJ8fyEVlOFx+OmSzf0CXArBawA52Z0Nk0DWxfOnTFPvwF734n4LMZxqps7pH3Q1hgWm
         PvlaYr/FqLSpg+/ob8MrocgDaEigih0mNj5SXQiUpYKNVbCdyM2/ZYE8eGkZrutR6ZG7
         KciA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109470; x=1796714270;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDKkFfa6Fks8FfmOpI1g11CdikgQ2lAHiNqfMzQIz8o=;
        b=JkO7wGNrmT3fm1gFJqwRAoYYRiHowUL0Uz1Ry3x1xi/rEvp6IBpfX/L28ZaKIMBDhE
         8cy7AvVlXOtgNG0sER+gyhYpgh+7GQHKGiVWY+63VC+M0iYAXAz3q9BNdMb7Np4HLxAs
         R2Zc4HaPrkaEoAk6bCBl7dwYRObwZUBqDkIbYCTH9MxTPtg+XQQ2HvvGA1S7cEwzK3/T
         T9GGG65PvfJiOAdoCYhoo//pCFdQxY/d5HO/rm9SjNFafK2bu3rcxStlZRYJHmdhEh7C
         ukSpCaz6/z5mEJdlflkUyT/ep7+uvfp4cqmGrSQTTMWuK2lnkt0nk+DNBFY8LguAxfdh
         2C5A==
X-Forwarded-Encrypted: i=1; AL+hErG/slW58/Dk3OsLaXj9c+g+Kqo4AC5Ygl8MSh5dYfX6PCX9VvmRGs6aFit1PmkBTjJlRYQrrpw=@lists.infradead.org
X-Gm-Message-State: APuU4Z8w4eqiVAzzb1v+UUHMMQskQKDFkuEmGRHSpW69UaJXfsmPuJxq
	OfVxPhe5y8zEBmHFZ98pIDGn9BKbb2PnTzJigO2FT/BPrgD6D9rS9bM0n651GiT/87QL4dowsO6
	g/8CSrtWzAT9jLMlukgx4Medz4NxBut2TZEoV8apQheyxvrwoZGxsquE9G7rIXkylk66Cvcog
X-Gm-Gg: AZFdTZdiDC1kn8drIeQia1QK2A7HfgiOFRYaSz7iK2MG36xlWtlXN2VGxGluy8CV2pv
	5pESgOEIs5ufjLDfPZW1sJoMNe1C91ZuYjdHfNaEpGJ1OOV9uxMy3NRrRcIRaQzNr3Qieo6Ptf0
	beqdk4OmMZA0ZaD5ISXP2AyoQrZdOkAvzciNb0d4O6eXUVHGIDaJ0wizb9n7ykp4RBG+Ju8u9EH
	gwYYqY0EuO8fG+u0Z7fNIVBovRt5vcGI6+3OCy+qOLkbCrcDngtymJUosonHJ4slAFd7mMhZUZ5
	B+I5Iv87HXcdX6hAun5VyLRLGTQT0lu42CaoeaEjTItuPKmiXW1/3fxV1VmdOscxcBCQz/RpPOB
	ylyYHnFXKuDx4oymZUagBqmRlTxbONgB/IwoOoaWFFN9HkFzYxU9vPXbwhsv1f8+9mOI7b38qaX
	WzVGj6vYwxHSuu
X-Received: by 2002:a05:7022:1187:b0:1b5:31e4:9970 with SMTP id a92af1059eb24-1b55689ee2dmr36017559c88.8.1796109469848;
        Mon, 30 Nov 2026 23:17:49 -0800 (PST)
X-Received: by 2002:a05:7022:1187:b0:1b5:31e4:9970 with SMTP id a92af1059eb24-1b55689ee2dmr36017531c88.8.1796109469153;
        Mon, 30 Nov 2026 23:17:49 -0800 (PST)
Received: from [10.152.199.23] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm102320444c88.5.2026.11.30.23.17.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 23:17:48 -0800 (PST)
Message-ID: <fa6b2873-8a2a-4ccb-9af1-f2d7241830ec@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:47:42 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-current v2] wifi: ath12k: report TX status for
 broadcast and multicast frames
To: Vitor Soares <ivitro@gmail.com>, Jeff Johnson <jjohnson@kernel.org>
Cc: Vitor Soares <vitor.soares@toradex.com>, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-kernel@vger.kernel.org,
        Nithyanantham Paramasivam <nithyanantham.paramasivam@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        stable@vger.kernel.org
References: <20261126175323.2390231-2-ivitro@gmail.com>
From: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261126175323.2390231-2-ivitro@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0e749e cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=m8ToADvmAAAA:8 a=5RRWBY4WAAAA:8
 a=EUspDBNiAAAA:8 a=PW8u2qXgVoQ20tUWj1QA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=kCrBFHLFDAq2jDEeoMj9:22 a=drtMOSl5Q_Tsf-UZi3mY:22
X-Proofpoint-ORIG-GUID: pW0_vs4QZU-akEPOACSj3ClONEmnFfCB
X-Proofpoint-GUID: pW0_vs4QZU-akEPOACSj3ClONEmnFfCB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX6verqn0M8hGF
 wLMgjUg6vrNnYu2dbAVzuzk5jM/NqEn6GcORFnFD88ZotUUhvJEPr8d00H7zzD/Bb5mTVufD5io
 ihJ59PDQA8SwBjYkNwq4ULr0OiS8m9E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyOCBTYWx0ZWRfX1TFgpsJo0xHI
 PM5KTFTo8DcbwTDBEqhIS9GNLO9oOnkZz8wyWLJG8xs7MULprVViwzRR/64/Xu8GFDXQswAr9Xm
 G+ipC0ETIJKIjd5YCFZF58ed5tWvPvG3moAdnQbyolDvakIUEHJzg6z9WuEUVndrJ/HiTJZz44N
 gF2zd3As4zSFhwjN5nRm5pdrzavaQ9ToBS+m2RcTOghxFgxcWo7KQQVEwukzj98gpRrx1eHYrQo
 753cGXLmzeVUkS+AqY/i2mQoTC93qPDWypcjuycQPLQdNwJgOHx3c1iq5llnfLQGrRpCiYSQhN9
 P3DoK8Cap+tSivYcVgKwllTP59B848oNul1FWRDsUyNWwaP4n+oZ233HfUM68ybk+Xry3wEbjMo
 EOIKpQdJy3ne8YJjxtPByxMI4Njwx7nLQ5IuYlJZF1k3JZD7uPDCQuZKRBAcD0GM1mg69Tyr/MT
 3JuhTTfpsRr42GyIaZA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010028
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_231751_777108_E0D64B07 
X-CRM114-Status: GOOD (  21.34  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/2026 11:23 PM, Vitor Soares wrote:
> From: Vitor Soares <vitor.soares@toradex.com>
> 
> In AP mode, once a station is associated, broadcast and multicast frames
> sent by the AP log:
> 
>    ath12k_wifi7_pci 0003:01:00.0: dp_tx: failed to find the peer with peer_id 2
> 
> These frames complete against the AP's own peer. That peer has no
> station, and since commit 981050b918fc ("wifi: ath12k: Fix TX status
> reporting to mac80211 when offload is enabled") a missing station is
> treated as a missing peer: the frame is dropped and an error is logged.
> Before that commit, the TX status of these frames was reported without a
> station.
> 
> Report the TX status without a station when the peer has none, and add
> rate information only when a station is present. Only drop the frame
> when the peer is not found.
> 
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: 981050b918fc ("wifi: ath12k: Fix TX status reporting to mac80211 when offload is enabled")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
> ---
> Changes in v2:
> - Keep ath12k_err() for the peer-not-found case (Rameshkumar)
> - Link to v1: https://lore.kernel.org/all/20261116230250.369383-2-ivitro@gmail.com/
> 
> This conflicts with c752394249f8 ("wifi: ath12k: store station pointer
> only in dp_peer") in ath-next; the resolution uses
> ath12k_dp_link_peer_get_sta(peer) in place of peer->sta.
> ---
>   drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 21 +++++++++++--------
>   1 file changed, 12 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
> index 41abf1865702..3c2a008ba185 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
> @@ -856,7 +856,7 @@ static void ath12k_wifi7_dp_tx_complete_msdu(struct ath12k_pdev_dp *dp_pdev,
>   	ath12k_wifi7_dp_tx_update_txcompl(dp_pdev, ts);
>   
>   	peer = ath12k_dp_link_peer_find_by_peerid(dp_pdev, ts->peer_id);
> -	if (!peer || !peer->sta) {
> +	if (!peer) {
>   		ath12k_err(ab,
>   			   "dp_tx: failed to find the peer with peer_id %d\n",
>   			   ts->peer_id);
> @@ -864,16 +864,19 @@ static void ath12k_wifi7_dp_tx_complete_msdu(struct ath12k_pdev_dp *dp_pdev,
>   		goto exit;
>   	}
>   
> -	status.sta = peer->sta;
> -	status.info = info;
> -	status.skb = msdu;
> -	rate = peer->last_txrate;
> +	if (peer->sta) {
> +		status.sta = peer->sta;
> +		rate = peer->last_txrate;
>   
> -	status_rate.rate_idx = rate;
> -	status_rate.try_count = 1;
> +		status_rate.rate_idx = rate;
> +		status_rate.try_count = 1;
>   
> -	status.rates = &status_rate;
> -	status.n_rates = 1;
> +		status.rates = &status_rate;
> +		status.n_rates = 1;
> +	}
> +
> +	status.info = info;
> +	status.skb = msdu;
>   	ieee80211_tx_status_ext(ath12k_pdev_dp_to_hw(dp_pdev), &status);
>   
>   exit:


Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>

