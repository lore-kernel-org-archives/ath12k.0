Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF5D606A329
	for <ath12k@archiver.kernel.org>; Thu, 17 Dec 2026 09:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gq7rjJxR;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dEW/m7AE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z3Fx2Tcf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=usiN7c9QAIBZCziANmgV22CJbbtmtL6bsNKmpEjQ8SQ=; b=Gq7rjJxRmGX7p3
	rHOBdjszdwxeAhKVPWlUAZZIfRbs7Pdrv2ThpcFv6RWAfa6YXZw8yEgvwGaa4YRj6fZZ9FkEvUVmh
	BWZg0ipRE33pZHsvruXIpsZh5bFjc1TZWkNx9r5Y4Bk1JGdZX2UUVyhncqcZoFqHKcvoa9+a22lWd
	H9vFWuingXSnTD3o3PlYSaxAk5m86C89GgF9gdy8OV3bsv46ERAJKwMuv25aKKlucZ9vhBsZl5DYh
	QodRgzC0/NRl0NM14bmGAU6WjP6u9cLFyrZ6MO4jAM4ff6y/rziJjXkE+n+jNfiFNJcvsLYJX345I
	1l+xjk5l+WiETuc2nm2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7NK-0000000G9Rl-44w7;
	Thu, 17 Dec 2026 09:02:10 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7NI-0000000G9RN-1bWl
	for ath12k@lists.infradead.org;
	Thu, 17 Dec 2026 09:02:09 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2kH806568
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 09:02:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	usiN7c9QAIBZCziANmgV22CJbbtmtL6bsNKmpEjQ8SQ=; b=dEW/m7AEqPPvr13H
	3qtqEGbxloNdaS8x7o4gFNxsSnoVMRWmbNOIHfg47Bg2x9/3d9unaTw4t7eII8I4
	7vJ84jlLVyBfm+TqxysSxVj/r5IbcQz85OSJsaRbxPJcDPo3uVK+rjc0eWUwfyVd
	lffr/p9h0RkkPWT3+uaYpmEW2nVlEpQLppfT7/EYnodHIhmrqOddfb5dxIUqUKvE
	4hY1pn15GGxZxpgRimryk13BafA7Ab3cllCbqPFuJnS3GHAApk9BRSRZE8fM0JdU
	gMVUvI4P+wqq6TPRQInlYUTq6oQVgawuUPGvE7h67j1+boFVYFLkqcE3/5FHurLZ
	pp4/Kg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cv6g4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 09:02:07 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso594354a91.0
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 01:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498127; x=1798102927; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=usiN7c9QAIBZCziANmgV22CJbbtmtL6bsNKmpEjQ8SQ=;
        b=Z3Fx2TcfkpyWHCyZHwhRe6zFc5u3UefdTyOv0VrJFWx0OAs46ZEcbQNqSngn2G+6G1
         XXAhEZY3ZIkO04ncWzDey8AnmZyEP7a0p26sQzWasv4ORhoIHyZ7N9de3EHN6jR9fbjY
         zKW7k4vq6fH7p7uJBWsNjNuvsMLFXLUo+biquIiZsc+4nKSQad6NTvTxz03d+4Qyg0xS
         VlcINCUuNkFMvNJd8dXdEq4cLPDZsRYJNyjWquzZfzPX/jKKS+MnmQj6V3LxoVcsZiMA
         k0ytFBh5nGBq/yY6nNBhyuUOfCXteQxp4Esu6UJOSuGs/OwulwGP66tzgzzp7YKxPHzR
         lf0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498127; x=1798102927;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usiN7c9QAIBZCziANmgV22CJbbtmtL6bsNKmpEjQ8SQ=;
        b=IxScEpQjE10TlFvEwtTIFk/QHUqyD1QU/1J4LlT0kkZRuU3vYoDMOda1Vqpz+nATn8
         GBv1+KVaNTElsNVO1T6PgdNQ875ifUfVufE5y2QHWDFG7OP6H9b1G3QuPjNd8fH06nkW
         nkF50945nW57CuIMGpg57FcQrLGLn8IzaHdkJN7PBBU1OHih8JlpKqhi/irY+xha8gBN
         xl36tmkiJ/VyiF/W24dfkW/jicfxF+LkZCBn/r9IhPypgIo8UNNda7h8t2sJylM2qQi2
         F6qgVartegyJWBPqmR8sD4FMfzMtzCM0XQROk5LMnvrVTzGA7yR7Yr8dxaPwoonH61/m
         YhfA==
X-Forwarded-Encrypted: i=1; AL+hErH6aFyuhcTw6jWkJXxj/KV1/QRQdbKc7i3zYt3JZl04Kw5zAJVxb0nDnqDXi2gSe+1o3Uj7yPQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uFiRua37VtuhH6OevK/1iBYuNiwRdovHXhO7pZkGzQHtGx7cyIJ
	L4sNBn9OIRb3rmj5FU9EtqVCKgyodp7i3APa/4GkAueaUrASQ20hEHKQtpSRWz77DSbL1ibBS/Z
	Iiu4cXH9CSMaPzQiKtFOREQCTcGIcNrbVS7RBZXFjGNrdB5wE1t5wy7KJGw+Vb7fS
X-Gm-Gg: AZFdTZfarpT8tQDxbOXJpHTv/j0CXsZX0no0N2QN+x3OCERTvCTVoK8VgT58enK1zjG
	uP8NK21ZrXBoqsm2IFAZtwZP/MyMOD2BeOCMUPYCkvq4YDUIUoVqV49uiL99Q27S87WDXP3T6XZ
	NT6Uq2GGMRao47iDtlPB8X4P9fzxnUU35ZKvzX92NLYeEgLQCfADvOD6gS6mj5A4W9OmmFWDi7n
	8wGXYKk/xENDONJ/kCx/4//SLx5MUrlLG0cTYlPMp901psKnu9DEcbkYxQEFbMBtQ++I9gyIiew
	SqaiS+g+cybrzK8G8i4fWgeTACugv86IPc9o+yNJuwov6jTTFVqHcBCjDbW0cQVSVaPdbSUc/mt
	Kfv/NVOpDqG4E3IoqX9T18lnX5PnLer+FBLvxO9Zu6xqw7cD5FCMJtuOQDVqFKie9ceBr0wRtRq
	V2bPYEYSZD4b2dmtu1/+/sXFULyHykrPdIWMPOguuCBCywvmJ7UoEHXpAs
X-Received: by 2002:a17:90b:2d04:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b9701691dbmr610853a91.25.1797498127067;
        Thu, 17 Dec 2026 01:02:07 -0800 (PST)
X-Received: by 2002:a17:90b:2d04:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b9701691dbmr610842a91.25.1797498126525;
        Thu, 17 Dec 2026 01:02:06 -0800 (PST)
Received: from [10.133.33.117] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm15233301a91.14.2026.12.17.01.02.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:02:06 -0800 (PST)
Message-ID: <2ba00329-5d9c-4bd4-b6f3-8abf40d6e90b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:02:03 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: fix NULL pointer dereference in
 thermal cleanup
To: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Ondrej Machulda <ondrej.machulda@gmail.com>
References: <20261216055432.1613538-1-maharaja.kennadyrajan@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216055432.1613538-1-maharaja.kennadyrajan@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b23a50f cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=-AxJskZD3sXZrpdiwCMA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfXwkkfkeh3ucqo
 xusOjgeARHsF3sh8kkH627FOVBroLcwYzng23W7z2H/CDhltjwWi1MclHO+1W9J5AVt2BJI2GDA
 v4DxVTlHsOGpH8euLmI/tJnK0joLVv0=
X-Proofpoint-ORIG-GUID: aK5vcm0aj2ODfRszYwi40efG6E6-sfuH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNSBTYWx0ZWRfXyykpLzt4Ss6k
 WsaHlMXaPyV6HCOIcBCVLmLRp+JUrWCgaxNYo/HKbFIkCrPtsYsr9JenPtIfPhul3yIspljbOty
 CN6XMbYafAV0HGTn/LNKEds4aLOcEebaQDLymaql2eZFhVg60HMIRYuHNyegIwztfYPRRSOkMGZ
 pKzF21RXNlWzLiEn+hwCwhT2xlrS8Y8hZChbwWhbFs7snAT3v3Th4SLkseQJKlmQa+yODePl4b8
 yhxPmDTpQfWRYh2oG66jL3X1gKifWv7t6Ray7n3YiJ9yPD5Bhn4blMFK4PJpn50LtMO2oWDPK0W
 LgzWJM1xslcjiPM9jXmuZM8U/l0P+n2ukRE6HO4uCx46y1A5y9y+iJoIkJ870+QJ+ds1lNl73SR
 ik/i2J1n5HrY3019WDjyVI/lUeukAD5R///5k6pUTgPBx6kbosL87Ij7IU01MFtMxCAcrlg+Ech
 z2aRjGSOxHtFaQpVJXg==
X-Proofpoint-GUID: aK5vcm0aj2ODfRszYwi40efG6E6-sfuH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_010208_426769_1F95CD0A 
X-CRM114-Status: GOOD (  18.37  )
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



On 12/16/2026 1:54 PM, Maharaja Kennadyrajan wrote:
> ath12k_thermal_cleanup_radio() calls hwmon_device_unregister() on
> ar->thermal.hwmon_dev unconditionally before resetting it to NULL.
> hwmon_device_unregister() dereferences the device pointer immediately
> via dev_name(), so if cleanup runs on a radio whose hwmon device was
> never registered, or runs a second time after a prior cleanup already
> set hwmon_dev to NULL, it crashes with a NULL pointer dereference.
> 
> This happens in practice: ath12k_core_reconfigure_on_crash() calls
> ath12k_thermal_unregister() unconditionally during crash/failed-resume
> recovery. If the rest of recovery then fails, thermal is never
> re-registered for that radio, and a later module remove runs thermal
> cleanup again via ath12k_core_pdev_destroy(), hitting the same
> hwmon_dev a second time.
> 
> Guard the call with a NULL check, matching the existing safety of the
> adjacent thermal_cooling_device_unregister() call.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Fixes: cd93e8c23ebb ("wifi: ath12k: refactor per-radio thermal hwmon setup and cleanup")
> Reported-by: Ondrej Machulda <ondrej.machulda@gmail.com>
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222385
> Signed-off-by: Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>
> ---
>  drivers/net/wireless/ath/ath12k/thermal.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/thermal.c b/drivers/net/wireless/ath/ath12k/thermal.c
> index 97fc49c40ac1..49c9a0854135 100644
> --- a/drivers/net/wireless/ath/ath12k/thermal.c
> +++ b/drivers/net/wireless/ath/ath12k/thermal.c
> @@ -260,8 +260,10 @@ static void ath12k_thermal_cleanup_radio(struct ath12k_base *ab, int i)
>  	if (!ar)
>  		return;
>  
> -	hwmon_device_unregister(ar->thermal.hwmon_dev);
> -	ar->thermal.hwmon_dev = NULL;
> +	if (ar->thermal.hwmon_dev) {
> +		hwmon_device_unregister(ar->thermal.hwmon_dev);
> +		ar->thermal.hwmon_dev = NULL;
> +	}
>  
>  	scnprintf(pdev_name, sizeof(pdev_name), "cooling_device%u",
>  		  ar->hw_link_id);
> 
> base-commit: 177bc62afe97ffe44d9cc844859759ad14a98110

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

