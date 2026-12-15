Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B37606A31D
	for <ath12k@archiver.kernel.org>; Tue, 15 Dec 2026 04:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qiqrKytC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X1X4w38R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bvYoDbhA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=; b=qiqrKytCKAzLJk
	NDr73KqRmLoWr3Eq1Li2rq7C9CfEPR1LR6ATu82Ofu97oAzl0MNlkIxRsfmDAOHPjBEol5Xgs4dY9
	3DQKc6hVTYB1MEbkrMAw25ArfFhkXgcD/BMiYMMlbT4n35HF8uLicD2u55fHKbla5G3/0uDCGif1x
	nuCIf0vfpH+DngJL1sjOBQNbK6v2NwTGhrVhr5W9EVEChEY6feuWx8ABtmtXnKKArTXp2qar2cWVi
	59FBYGiIbPH20t6SnSJ9n9r+M2I5cEVFdw1qkTKcdR/Lf3pEQvrgcohepLSe31Ce4uCgXCQRlJZ/H
	yWlulOUqiufmNsU1JiDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKJA-00000009bj9-3NRo;
	Tue, 15 Dec 2026 04:38:36 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKJ8-00000009bii-0AZP
	for ath12k@lists.infradead.org;
	Tue, 15 Dec 2026 04:38:35 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GK1w4103546
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 04:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=; b=X1X4w38RIZb06arq
	v5AtXcv4vTsNsBdqfRfH6+TeFouVjKhYVvzHRayajbILJeTYk8+CWFUYXBbF+X/z
	OcHhjEpr4+nSlatIGTxRZvOS8IfPt+5PK7aVg1iZAN6VS6f72cZNylhi6VPyxA4y
	KaYRWoOu40vFSlggF6UY2PJSw0+/18UT0pWFaXIJ6072S1rDgjBOTcqz2TjIwJsh
	FRn1CXEv55d08nVZCiq5XbE2dVGC30mRyfzqy5YT4a+offzV6QiLfwVWnx2rXr1M
	RkkiK7hwFtN71SpH0xedV0NTDd5URCIsgzpXchg1IgGZ3hs6ShgToN+GTKB+X3l3
	obwwYQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnuc70c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 04:38:32 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f053f9631cso5755855ad.1
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 20:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797309511; x=1797914311; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=;
        b=bvYoDbhAzK1vAuyzlC5Nqq11SC+HElWBWpmE2X80LhvEZSA3AGEVcIR855wDyNMFE7
         U8uErv6z1q0m6uGO44GVEdmlT+vZnEL0+XrCUHXAVn3EltFbpIL7ZcYE/Nja1baH32Zg
         Da/ALCtla5Iv8chNVtrYsGkrODRlbOA8Y163n+jNgMEfreG+9JrH1031KqpFZJFUq0ZW
         6U9azcVb4D3v37yBco2u7JvE7pbSfwg+h7m3PPh5L+F4ApV5TZreHkuEQm3zhQ7hFWFB
         N8Iuk76MiI6LME9LVTpdD7HJLM2gQz0XP+PczMIR3eb1/yQB88Bx/MmX7+KnOhKqwE5C
         oL7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309511; x=1797914311;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7of6gUXugKZl51w5dbx7XHqMDcJosg5QihqIoxKC0c=;
        b=AfFjrzK6vV8FqWBs/TBIt13ZvpMgFAoARqzBVTovy6BW//xgLXilXDebxDEjoYm1Dw
         iao13mu90j/Ejn0HKOv4+FP4q4wG4zkP2ErTkP5k2QFy+Bq7nxzMvLfX4ET/DUL/4PBr
         9DlYpRiQdsRvB08rvQ4LGTOCAw44MC5Tp+REwuDFgSupeM69tXXGxFxD0Ukz3clr3zX3
         sWHl+zn4OQCceDWN8qZyDyBtTNMxJGVCbKqhZ6jwMzI9KcFQ+qDVZPparBkP9LnB0bez
         VHg5Z8J3wWBe64BYtO57wS+ynY8LZmAyaE9W7g6O2ror+/9tyZAdcccfO5Fc+l/5tk7y
         SZgQ==
X-Forwarded-Encrypted: i=1; AL+hErFvj/MogWTfTqbbvDvL6RcqqTsPhrqQfo7PLlIgrNDHK1kGZYR84XkR8KTcPgRLChRJoUd6X0k=@lists.infradead.org
X-Gm-Message-State: APuU4Z+gUxQQ2etEAG52of/FmCgRvGuzWqj8NZZKIm59LLqs11xsvrJ1
	6mEtyjyRDvKO30vO8SP0AWVcuYTqFD9ssS9YZ7Gd9giJeuIH9ABjZ/KxInB32MLXdAcHit/LZ/n
	fjQet3P9WJC6ZtyCUbHRhew2IsVovcvAGpbA16Jl1knBCbi6ws4Zj3N5I1ZDVA36t
X-Gm-Gg: AZFdTZfvD1U9rDuyh8acOEp2haGv1ch1M9CUzFhjbKW4ACjRh6wmu0zm9httktEXAGR
	zEvdHZupbhyV6oG5/ieyhq+g/HXM2K94Afff1YgO1PNPEe/FTcyZXmXzSmgtNC/yMvqURuSu06Z
	243PPeZ8nwAw9jRmj9hLbQteoR0wPi4uxcmPpP0niOgRbQXgpA01ZNeYFjM3eV4GXv5N3SZ7hGs
	fvlDK0rwhC0p1S36CFxfORYFi/GGRet9WTOG3z+qr4BzGTrdXqHai9z/83CdOQ34nSycwoaifBs
	1YNc6RrUux6wOaXxS3wtw9oXvf39yp7qKVz3evTEToa6laz9wxaawIZSj2Vx/XbU3ENQ09FWhbm
	/ab+c34/qlJgEfuvc2F7CMEgdA74IHJWToImINeZ4fFveuW7TcJQImY4fcssnYrfiwL91xtE3Mq
	1jrmQdDLq8hkcUFZm5NqfSkzeLy1b5klGB
X-Received: by 2002:a17:903:94c:b0:2ef:df75:337b with SMTP id d9443c01a7336-2f4a9770f4cmr62614545ad.48.1797309511071;
        Mon, 14 Dec 2026 20:38:31 -0800 (PST)
X-Received: by 2002:a17:903:94c:b0:2ef:df75:337b with SMTP id d9443c01a7336-2f4a9770f4cmr62614345ad.48.1797309510566;
        Mon, 14 Dec 2026 20:38:30 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38b2sm5016505ad.10.2026.12.14.20.38.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:38:30 -0800 (PST)
Message-ID: <b25cf49a-ce0b-4bef-979f-8fb7bbb818a7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:08:25 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-current] wifi: ath12k: fix lost 5 GHz range by
 tracking reg ranges per radio
To: Ahmed Essam <mrmrmidoessam@gmail.com>, Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Baochen Qiang
 <baochen.qiang@oss.qualcomm.com>,
        Shenghan Gao <gsh20040816@gmail.com>,
        Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
        stable@vger.kernel.org
References: <bbd65b93-816b-427b-8abe-1d1fd1cf4e70@oss.qualcomm.com>
 <20261027015919.277156-1-mrmrmidoessam@gmail.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261027015919.277156-1-mrmrmidoessam@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxOCBTYWx0ZWRfXxWEMSpaxdBCy
 OMMz+GIlZUOqNDpycYfJKR+/cAlUoEonUQh+R3JqkMXOZhLC0XFxwRAsulYIOGTgK5PhRJx7AlL
 AwNf2LoI4KS/H+EMt6DHCd9ZpW+i9WwoJ6VP+7EdW20qiCf5cSS257rHCShltEgMX1PBCLcW651
 D+ifiaZSosrnhthQNqMn7w1SOtlNcvZh+euOntSZrcf3iFRCeYjfJ32hHTjKg4YiVdJcTCuE5U5
 eY2klu5yg9ZYQ3NoxT6VewanzG4ytHQApLrJQ680repe6jy4L41lHbUw0mqN/IcT1+dIln+4QWj
 V04Jm1jG7fnyZ6zqdG3CZsw1UNZet5TSHh78s8rkQD1knxZap8ynfWKPGf5aD40/TyRFH9KwKMU
 sv2z3HakLK5JRk+vLtrW2/2PeuJzEpeN+FrzxMUweez87SY3DgfLJ/HA5t83yCbGO5XQySR9WwI
 eC2vPwUGDL8m8zVpFdw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b20c448 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=JLF8xD7Yat_ry6Ihdo8A:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: qURHzFmLTTSndAllUp5E9sEIjjvmFZLz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxOCBTYWx0ZWRfX7jihqD7VfCVN
 gpJbkKR952a76De/yJHiplbUKHkgVJwIrf7s+BAm5ye6af4wO3ZpDnMgd1vAPT9tZ8xqlZwoaC6
 RHuzKB8wgNLqzqdg1UlLDhHry/ANimw=
X-Proofpoint-GUID: qURHzFmLTTSndAllUp5E9sEIjjvmFZLz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_203834_203833_1B469F6A 
X-CRM114-Status: GOOD (  20.97  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 27-10-2026 07:29, Ahmed Essam wrote:
> ath12k_reg_build_regd() records the frequency span covered by the
> received reg rules in ab->reg_freq_{2,5,6}ghz. Those fields live in
> struct ath12k_base, but firmware sends WMI_REG_CHAN_LIST_CC_EXT per
> radio, and ath12k_regd_update() uses them to compute the frequency
> range of a single radio (ar->freq_range). This causes two problems.
> 
> First, ath12k_regd_update() cannot tell which bands a radio received
> rules for, so it uses ar->supports_6ghz as a proxy: the 5 GHz range is
> skipped for any radio that supports 6 GHz. That is only valid for
> split-pdev devices. On single-pdev devices such as WCN7850 one radio
> covers 2 GHz, 5 GHz and 6 GHz. When firmware switches to a country
> without 6 GHz rules, for example after an 11d update to CN or EG,
> ar->freq_range collapses to 2402-2482 MHz and
> ath12k_reg_update_chan_list() drops every 5 GHz channel from the list
> sent to firmware. From then on firmware no longer scans 5 GHz, a
> 5 GHz-only scan request fails ("received scan start failure event"),
> and 5 GHz networks disappear from scan results, typically shortly after
> boot. They stay gone until the driver is reloaded or firmware moves to
> a country that has 6 GHz rules.
> 
> Second, by code inspection, build_regd() resets all three per-device
> ranges on every event, so on multi-radio devices an event for one radio
> can wipe the range of another radio whose regd_update_work has not run
> yet, silently dropping a band.
> 
> Move reg_freq_{2,5,6}ghz into struct ath12k_pdev and fill them for the
> radio identified by reg_info->phy_id. In ath12k_regd_update(), include
> a band only if this radio registered that band and received reg rules
> for it, instead of guessing from ar->supports_6ghz. Checking the
> registered band is needed because a radio can receive rules for bands
> it does not operate on, e.g. the 6 GHz radio of a split-pdev device.
> 
> Also fix the reg_cap lookup for single-pdev devices: pdev->cap.band[]
> is indexed by enum nl80211_band, but was indexed with the
> WMI_HOST_WLAN_*_CAP bit flags, so the 2 GHz lookup used the 5 GHz
> entry and the 5 GHz lookup used the unset 60 GHz entry. Refresh
> reg_cap for the 6 GHz band as well, as is done for 2 GHz and 5 GHz.
> 
> With ATH12K_DBG_MAC enabled on WCN7850 and the firmware switching to
> EG, the range before this change is:
> 
>    mac pdev 0 freq limit updated. New range 2402->2482 MHz
> 
> and after it:
> 
>    mac pdev 0 freq limit updated. New range 2402->2482 MHz
>    mac pdev 0 freq limit updated. New range 2402->5330 MHz
> 
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: 657b0c72c4ad ("wifi: ath12k: Fix frequency range in driver")
> Fixes: 13324cecbb2c ("wifi: ath12k: Update frequency range if reg rules changes")
> Fixes: 0d777aa2ca77 ("wifi: ath12k: fix mac pdev frequency range update")
> Cc: stable@vger.kernel.org
> Reported-by: Shenghan Gao <gsh20040816@gmail.com>
> Closes: https://lore.kernel.org/all/20260715065218.41232-1-gsh20040816@gmail.com/
> Suggested-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
> Assisted-by: Claude:claude-opus-5-5 sparse
> Signed-off-by: Ahmed Essam <mrmrmidoessam@gmail.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

