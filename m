Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23358606A31D
	for <ath12k@archiver.kernel.org>; Sat, 12 Dec 2026 01:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gXxy3plU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m9gTq0ph;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TgdbM2wa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AgUivuUxqDpYjO4PF519dK1N4gg1HWd7yMx1wOEGLV8=; b=gXxy3plULhxEt0
	/aSAggc0mOwj/kXap0dVBK1EscQh2OBg0NqkWdQY39MOl0xwlbBb4Rqr977X4yuh2HiK9jMxGMcbS
	ULOZWi1cSTfH1a2jXjVkpZI//+/Fakh2tUmeZRGBiyXKyG+gLZkkqYaDPKMjHiAnNIvgLjTGywldI
	JMb3+pjuvEncigDeayssB/8Hsr9Yq4jKDAoDCTA/CH+0K+jnE9KExEq105GBqhbYAtU19VtkhU3Sl
	siZBxq4zJORAGFdPpKtpSmIhLhjNM735nd+iaruzpuK1P7ktl1lmtdeWl7gWhOW4B4R8eFoQ+Hi4a
	7qm9a/4FtlE9U9zKpGIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBvM-00000002IKN-37ba;
	Sat, 12 Dec 2026 01:29:20 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcBvJ-00000002IJY-1B68
	for ath12k@lists.infradead.org;
	Sat, 12 Dec 2026 01:29:18 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC1SS133791389
	for <ath12k@lists.infradead.org>; Sat, 12 Dec 2026 01:29:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AgUivuUxqDpYjO4PF519dK1N4gg1HWd7yMx1wOEGLV8=; b=m9gTq0phQjUgM0r1
	xwugNjZjCbfvDj9Z49b4V65A/fUtpk8Xz/KyrxA+GDnCiq8FzD573NaAj5uGnAi9
	S2zcvKVB3MUh+Hm3XCPeZFPrYOxcdguOCXuT+OUU1QWxE05eok6JNoRpCqiOGhQS
	a0Eu3ijsn9ydCyTYWLxxhf/O/t0LTxBrLS9AU8gr2VSp47RwSaunNwsivN7sOQ4r
	vFaXS/sh9GbjVRWpj67qhUFUc0JL8Njj9F5K60xdeLmAZkUW5gM3Pb+X4TAEoiLQ
	FjnaDKuohG5G/o9NUU57qJrP+kOdEv0S2Y0qvLGLasIHdMEj5QiIaT9D9AGZ5bum
	XaLjuA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgrngrtcv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Sat, 12 Dec 2026 01:29:15 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1857583eec.0
        for <ath12k@lists.infradead.org>; Fri, 11 Dec 2026 17:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797038955; x=1797643755; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AgUivuUxqDpYjO4PF519dK1N4gg1HWd7yMx1wOEGLV8=;
        b=TgdbM2wa7H7kmJdOofyvYQnLyBlix5iEdsbABl7TUdgZFxxkgiwR6YgEJia3Jj7l7M
         Dy1UuhXbzeLP+41spmguRxOHOaa9XKdg5H7Gr18dukt7eAlbaeI/shFArEIW/y3YOKsx
         1ywrTTGyUu6/CuJ9JjqbqDp5nsvqcVBpdJNZK/j0xyjb78kwqoCEhxKYIRQmyjb7w0RJ
         zTjCcaRRhvnn+oiiagSCasJuJfJv+UyVV65HN9BcTRIIMyE/joxwrYDgJHozcwYOQlQU
         VQQ1nqo78ogHtiTEYZOtC0ntj2eHdhHITCseaJlPW579phoL8E85b1GF7MU2p9ZfgdQY
         0LBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797038955; x=1797643755;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AgUivuUxqDpYjO4PF519dK1N4gg1HWd7yMx1wOEGLV8=;
        b=dbg5gJTYPYqXis1M3/KAv4KLfxteUwQxyNnQfHo0hDkc4QUZYI5pLG6vaqPhMzOY6S
         sEjtWrh6ujdx6TrnkF5+zYQeX0yiUQScofZiMDc4G2DZbgKe5WvTR88HOdOWE/+g9QDX
         FrDpe8MAOCb+XvhthYom+LkQFZI67xPcvUem8MghqVpMs/9yZ8yGQsHqIlZNm1n6yR3V
         GsQT44D8KRYP+QTyEKNerm8lUioRaGVG4H4joP8vvyjRG/xnHweJy9vH62TZzfC+QTY2
         gxdaOqtFk++9bhZ6WN5OdR1jpW8PObwljb0ZWX2Ebh5w8JnykcHGaX9/D1Z+koi+csfE
         rgLw==
X-Forwarded-Encrypted: i=1; AL+hErHnqQjUTfr9LLNGOKNXnZ6yh+usNWgjF53rKInK0b7MwdF1LpenlQHOAeLhv+wGE2pDImxNLqg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGdDcic58LSqjLx77yh5WJ4tHmEhOg5EpFErz9l1Ir8QH2vABMm
	mxDtr8J2cwMbUlzMeM8wA2S3TaCy8+F0XeHJnjAh0n/iJHU9VsctI9puCoRQs38KRC21F51ZrBz
	l/d2ZqUHIw0jUJQZbPZZGBRyADp+lexhjy1yIagCJDd5JEG8QIyauy/9XchUfpt0x
X-Gm-Gg: AZFdTZeY95lRm2K0fmMkJ9kGKPqVFQibsbYh+r9YNTFLTcJ3rn7tNjfagc5Duy62BRH
	FfqiCFXu7P+H4s5NMu7wmlQ8Qt00tv/JiXp9k8ZkVcaDVxgRvhT2U3hNkoiaCz3S0OVQ9Bzj1TT
	6KIUhnWzo8bAUGijmmUQsId2ZeCSRkcA+YoiVv0ZyJT3FAkfz4FXN52SO2lV6+d2xKKBZu8BP1T
	YmP294a4BYp1MC+wtu8JcvVmOY13u0X/f+42iDWcy5a607CofzSXWFjf1koDpFNhyG75SF+n2mx
	8TOncGipdf8a+Fj2V/mpeTOTJVh1KMorb2q4ZKcN68oD8cBVACYQiCoK1w/1Ytat2N/F7n9DA1a
	64LpgjhIxt3kXX806CWo+MzgIOnD19X0zYZ6rQyeqH1rC/Rv0kJgDabWVHT72RWeJwL3GoQppM4
	vF7qDZcSYAgN3hI+3nW86ud14IZ55jKxAHU4iKcgw=
X-Received: by 2002:a05:7300:2152:b0:372:14fb:2573 with SMTP id 5a478bee46e88-389f63ef317mr544479eec.20.1797038954853;
        Fri, 11 Dec 2026 17:29:14 -0800 (PST)
X-Received: by 2002:a05:7300:2152:b0:372:14fb:2573 with SMTP id 5a478bee46e88-389f63ef317mr544447eec.20.1797038954117;
        Fri, 11 Dec 2026 17:29:14 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm1987027eec.6.2026.12.11.17.29.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 17:29:13 -0800 (PST)
Message-ID: <2ee1c53e-2c67-4010-8c0f-d0cd675001d6@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 17:29:12 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-current v2] wifi: ath12k: report TX status for
 broadcast and multicast frames
To: Vitor Soares <ivitro@gmail.com>, Jeff Johnson <jjohnson@kernel.org>
Cc: Vitor Soares <vitor.soares@toradex.com>, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org,
        Nithyanantham Paramasivam <nithyanantham.paramasivam@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
        stable@vger.kernel.org
References: <20261126175323.2390231-2-ivitro@gmail.com>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261126175323.2390231-2-ivitro@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAwNSBTYWx0ZWRfX1E3RrCBo86dO
 6jOWnTewqSAVQU1Oz/KJEpTaBuKeFKI97EwcpetkKWGyoaztrZ4yKIY9Exp7D0H4A7fcuR0Osxj
 3VcR8u88/so8uEd5JkR4wmQkcvmCVNU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAwNSBTYWx0ZWRfXygUoMjoaJs0H
 MGmfRGOe2D58iT+zpGXpLAEzTdEVHS6JUGk8Yf2JceM8Fdf00iiuWixPjMeHjDpIG5NmOZgqfas
 3o33Z756UJNDwU1+dYod95Ow8hrJAOQ0Ch0FvUzb3unjtaryMVLjDPmwT6Xgn0eDGwTNN7hZCdY
 aTKRW89tf8dHc9fONDchI2pHXKNMyKwlnNYMekdOjF28kYmrrLwo/mb0Dklx3oU/YtdFCXViQAD
 LX4PVlED4q1BS7qzKexF4/LBHLojV04OkehGa4AzvLirnjaImEfBMlhuHrcexabYwF7zhbvzEuq
 ImvwlhSOI3gSuy7bK7nc6nRwl9M32eaWiHyr7y3Mm6SGc5qjhSL/8JbCwXc0ImIPceqrDeD0R6v
 KB8nNYynTbz96z4hr9VMh+xFJcOW+vyCSpBMnvOcxUTeMW05Samg2/x3uhU4CC06yCNbHHtQ8KD
 CuhUy+yndB8oRBXqRtg==
X-Authority-Analysis: v=2.4 cv=BeFNQbt2 c=1 sm=1 tr=0 ts=6b1ca36b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=m8ToADvmAAAA:8 a=5RRWBY4WAAAA:8
 a=PW8u2qXgVoQ20tUWj1QA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
 a=kCrBFHLFDAq2jDEeoMj9:22 a=drtMOSl5Q_Tsf-UZi3mY:22
X-Proofpoint-ORIG-GUID: Kuy9zoNNKUVyxaAQs8RxKKXmfzfhyEK1
X-Proofpoint-GUID: Kuy9zoNNKUVyxaAQs8RxKKXmfzfhyEK1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_172917_379844_BD2A982F 
X-CRM114-Status: GOOD (  23.04  )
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
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/2026 9:53 AM, Vitor Soares wrote:
> From: Vitor Soares <vitor.soares@toradex.com>
> 
> In AP mode, once a station is associated, broadcast and multicast frames
> sent by the AP log:
> 
>   ath12k_wifi7_pci 0003:01:00.0: dp_tx: failed to find the peer with peer_id 2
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

Since we are late in the 7.4 release cycle (-rc7 coming this weekend) I'm
taking this through ath-next so it should land in the 7.5 merge window.

Please check my conflict resolution:
https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=pending&id=7bad7f258eaae4a5b27f30bff3932941dacf38be

The stable team should be able to leverage the original patch when
backporting.

> ---
>  drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c | 21 +++++++++++--------
>  1 file changed, 12 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
> index 41abf1865702..3c2a008ba185 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c
> @@ -856,7 +856,7 @@ static void ath12k_wifi7_dp_tx_complete_msdu(struct ath12k_pdev_dp *dp_pdev,
>  	ath12k_wifi7_dp_tx_update_txcompl(dp_pdev, ts);
>  
>  	peer = ath12k_dp_link_peer_find_by_peerid(dp_pdev, ts->peer_id);
> -	if (!peer || !peer->sta) {
> +	if (!peer) {
>  		ath12k_err(ab,
>  			   "dp_tx: failed to find the peer with peer_id %d\n",
>  			   ts->peer_id);
> @@ -864,16 +864,19 @@ static void ath12k_wifi7_dp_tx_complete_msdu(struct ath12k_pdev_dp *dp_pdev,
>  		goto exit;
>  	}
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
>  	ieee80211_tx_status_ext(ath12k_pdev_dp_to_hw(dp_pdev), &status);
>  
>  exit:


