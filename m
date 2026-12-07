Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F34606A33A
	for <ath12k@archiver.kernel.org>; Mon,  7 Dec 2026 22:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vSav7abS;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fceOQZe4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E2uBmQ6F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=t+n61fUZmaiqAwBu3vbwPnZGwiu2L5tBQ9wnGRJm42g=; b=vSav7abSxj7J9C
	CbpQdxtOloXsXtWzUUx4X3AYBnjVgA1dQo9BTIso2EhdeP3X8Ub3yzK7XApzfRvNJbt4zqgbRBIQM
	Q5R/pkmkpi6fsQKZ7KVyF6UFjZK/M4FFWrLv9RNHPoIAVjw55CkoUlZtLMPdDnCHtwW9WgEWFL/DW
	tO3OWFiG68mbUtN+/YZJTIbOnXJr/bcq38Z6SNqadg31MrgPlBRO1Jx3zfPcPC1ZR6ACVlj45KraC
	didnmhk7Pcniim6jc1FQOM8BN6eRX0pktgmV8qN+gbW+rRtwIk6Gbs+ulpXCY/8L+Pw5XD1GaRz8m
	yb9tKjee1hduXAEcdsMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagxF-00000007c3X-0ith;
	Mon, 07 Dec 2026 22:13:05 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagxC-00000007c2p-0ZdT
	for ath12k@lists.infradead.org;
	Mon, 07 Dec 2026 22:13:03 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7LE3vh1516160
	for <ath12k@lists.infradead.org>; Mon, 7 Dec 2026 22:13:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t+n61fUZmaiqAwBu3vbwPnZGwiu2L5tBQ9wnGRJm42g=; b=fceOQZe4atYJJTaF
	2PGI85GsMxc1/AyhY5E4g1noNJJNLWzMkFdnDTQMqONFe5I9ach9vSJQFTYgg7VJ
	jBwmevvMcrt7TU8ZvwtEpmve1FWS1ra/VXhiJLnYKkf4WvOEx9ZtNoxlwcgbMywa
	MCti2FNT2iu2Bm+EVbwVpkX1/8V/dq0OTy5QNo+eDJ0pQaC3DY2QlUHDTPVTSiIa
	0z3KnggNoCJhnDnjVQcu4x0JtTfokO0g/OAfPwFhuhNGh1cR6b2GX4LCh7YWfx1H
	b5QDFqELh99RxzxJcdeggCbd2T2eeHN1CPwcf//mbXwUTzkfyX/Uv4OviV/7QS5X
	0KDndQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hm8652-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 07 Dec 2026 22:13:01 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b587df8d13so138786c88.1
        for <ath12k@lists.infradead.org>; Mon, 07 Dec 2026 14:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796681581; x=1797286381; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t+n61fUZmaiqAwBu3vbwPnZGwiu2L5tBQ9wnGRJm42g=;
        b=E2uBmQ6FOPqAYF3dcqevfC5fzsBoEWDYutwV/wFDLyyI+uxYQAgwJpo1MisPGwxqMS
         3oep8SS5n91vKSuH9/ZVcgur31L1xeQOPKl7pfJgA9zA3Ue05hQ7W6IcVxkAUxrWCI4p
         FsBktZXL21H3318XVkodTJ4jW4OoFdFVX+DunNUXrNBXDHdtYJTEauUO/v91CpKO1HVV
         TXKhlm3psrSNEGbXjyZ9JnT0DtgHuugB6qG2zKA5lLfBFmJYKeeJuf3jd5xULa/2pBIY
         XI/kdy1B3NP2ZfgeFdviwe8DbFAqiFcNPw0nMd6+yx5tHcmPV2++242YK7CzdFLe84ZP
         VRZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681581; x=1797286381;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t+n61fUZmaiqAwBu3vbwPnZGwiu2L5tBQ9wnGRJm42g=;
        b=JHZDTFzWs8f+cPXQ6Rbdkc41pm3/16l0Wxwt1dIV8z5iRqdE0LfOZBBxvJFbDlr3Vp
         2Nw9dKyEltGS1MY7Za22t1ucT07xMhZeyEEGUyk4vMv6KZoSYlTtuDiJrxNpZ9qMd0Lu
         jBWfPWFkRb6ICcWeIgXJMhsXmczGfaj+xMsL3KjD5G7ccUDYraMWD5Mc2TWr76rTChYP
         ogg4uVLZeZe32vy/5J1FxfQbec4d9jnOSu8BIliJyIzzzxYsyeuZirQDvUwnOhEfmYtw
         TntabUBH3ZoPdzlOwL2BMWBn8zNl4RngsCFF9v8roL3lYmKYIbQ4dhaEF73KRUEChgPY
         qrjw==
X-Forwarded-Encrypted: i=1; AL+hErGkuO0mxBivv7TklGHAmFTrTiCsSj9evxmzYb6U/+syy6kaZ9rYx7uSGOUqbttKrH4uRWLt6hE=@lists.infradead.org
X-Gm-Message-State: APuU4Z8BqSdXwBhVTWSfiEdEqWIR0CvVktNrL271RlodwbrR3cIJUtji
	s3Nd5FbfJKER4Z/VDOObpbB1eU/jv8oNRMbGpt0k38rv5P0HWUQVLmsosV51E9WD6vlNpNz39Ka
	RU1m/h9k8tTNHNEnUykqaLu4gYUyg4d6dbZQTb9TwwA5M5jJ8g9/x73vPngFQ/oW3
X-Gm-Gg: AZFdTZdW0YvMENPfvOBq+8mE70cZ4RoT8Cs5QdKkFGxFGbF22fnZsTodzkQGHqm6vVp
	WlIuWknlEpIwi/UJmS3yZJRQ4Qk9QywjzM9eJEB7NpKAXsA78ic6dIJSkqBTR5YFL4P68yFVgKa
	7OhgrgPqDxg8BAr7oaGUeiyIWrofDbKGm+fY2tCeVUxJivwWCKefs4CwSopXR/yV0vhYuvz8H8Y
	2y3eEbSpLytecAvDiXrtm30muQons4Z350R20QSq6xJ9vTNKmlHc1UcdGWBlRQMkvnpTELUJYWz
	VAGZeK4L9eV62rABkDlr4croULewjyGblBHlFPRdCDRXpTPUEf70xi04drKDlrDY002C7ZaOR3u
	ratk6n0bg1+bsa2KlzR++ZHxq6y8bBkI7OW+/kJ1PCZ6ODdn+WGggA9EoAlezmMCjfx9zpAQZDp
	wNjp2DliiLVQJZ4XpuJQQVSk17xjY=
X-Received: by 2002:a05:7023:a56:20b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1b5f37e1f04mr695615c88.3.1796681580596;
        Mon, 07 Dec 2026 14:13:00 -0800 (PST)
X-Received: by 2002:a05:7023:a56:20b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1b5f37e1f04mr695601c88.3.1796681580002;
        Mon, 07 Dec 2026 14:13:00 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm44666068c88.0.2026.12.07.14.12.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:12:59 -0800 (PST)
Message-ID: <764dc4fd-fb64-4070-a071-32eae12b4f83@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 14:12:56 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: move arsta grouping from
 rhashtable to per-radio hashtable
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Nagarajan Maran <nagarajan.maran@oss.qualcomm.com>
References: <20261021173318.1935569-1-maharaja.kennadyrajan@oss.qualcomm.com>
 <692a240a-3995-47bc-8360-136610fb6a89@oss.qualcomm.com>
 <9d97e1c0-3f07-465d-8952-ee33b9aba7e4@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <9d97e1c0-3f07-465d-8952-ee33b9aba7e4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b172f6d cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3Imy3Dl9QYImLAyM7pYA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3OCBTYWx0ZWRfX8bK8B9SOwn6/
 l0GmfeIfcJDGSbx6299lt8Hc9izptT4N8mSjxHgLMel9gT3G48L4WoeQZqlsQ+6QmfzGzMQmVUv
 q9/o6eEAmvKkLRB4at0A7yCPTkaS+8U=
X-Proofpoint-GUID: LziYDoNZmUr5gyDX9v1WLwLMfYAtOHrd
X-Proofpoint-ORIG-GUID: LziYDoNZmUr5gyDX9v1WLwLMfYAtOHrd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3OCBTYWx0ZWRfX+dsRTS2vOb8Y
 t5d1i7cwZgurNCGCMnWhNkSqh69UYwjj59ofHResmaLXBAvRvHqBtmf+n5yUiov6pdRGXb7tf81
 tM7Zo31906Lrh6avbAkB7DQNhHHHLUcxVLNI67psfwNptcEh7uKA5K8v0LLETtf6bYGpPbAbyFv
 S9W7qF+7TS4c6ie/oPxez6ngslXah8b4r5wvkVlZ9zfBrpGV9BsdiQLDLNGKSVP86zBHHTyJAAw
 UO1HZJDZfobiyi0m8oShC3TH/+c52bms5xBaD+1UVoMQ89v2Y8/T/EckwNQc5gnxz6BSO+154Sm
 4cmsbBFRX2HrzgBzIXh4E+LGWVMAX5a+2s9QGbeKP3Xkyq4w5VyohVQGj0jhNvaJBR06GEuy54w
 qA8VsvIy7DuvznMkL8sVw4r6b9z+sldwdg35DdXMrL+L41XKdq8DJgi34h0xrOIh0wsym+Ycpol
 rIERX9MGPskJ6dN6nuQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070078
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_141302_193552_07E40624 
X-CRM114-Status: UNSURE (   8.23  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/2/2026 7:53 AM, Jeff Johnson wrote:
> On 11/1/2026 5:47 PM, Baochen Qiang wrote:
>> On 10/22/2026 1:33 AM, Maharaja Kennadyrajan wrote:
>>>  	if (ret) {
>>> -		ath12k_warn(ab, "Failed to add arsta: %pM to hash table, ret: %d",
>>> +		ath12k_warn(ab, "failed to add %pM to hash table %d\n",
>>
>> it is warning, so you can have colons before error code:
>>
>> "failed to add %pM to hash table: %d\n"
>>
>>
>> with that fixed:
>>
>> Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
> 
> I'll clean this up in the pending branch, no need to respin
Finally in my pending branch, please check:
https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/commit/?h=pending&id=2a44b92120076a8b50f566ab27818848393a1b4f

/jeff

