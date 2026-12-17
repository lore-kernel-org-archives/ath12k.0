Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AACC606A32C
	for <ath12k@archiver.kernel.org>; Thu, 17 Dec 2026 10:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K6DZkKrz;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UTNL5h7s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BKHfYEG2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=; b=K6DZkKrzIh7P5c
	363CNC26J7GHe/rF9OpmTJwus39cNKTZYbSaXUxUbAxJm9FkJVqgE28Vfxu7YGZScBZhM7r6Hcboi
	Z41czy2FAFLoWE5gKCBL2WQwSEqyQ4fRL58EJqlE/3CCWG68IknK0v8JL49Yggrb/hcJJ0xweSoOc
	DROFCtSBxWxb3IP8TAFoXbfJTbr+BkjNHLIio1roO0tBqtVH2VyflPkZPsimdJ94D9cNKMEzpYtGF
	/Y/f9SwmR4XHDBsOQsL3J5JEFSdgETMLrX295U4KYh42Rx2jy/E+akYX/rHAm9v7YT6ShdeLCYZCr
	QTooaKaogtwZ2KGZeLrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8nL-0000000GQdu-40mW;
	Thu, 17 Dec 2026 10:33:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8nJ-0000000GQdW-3Bgn
	for ath12k@lists.infradead.org;
	Thu, 17 Dec 2026 10:33:07 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3mn2772782
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 10:33:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=; b=UTNL5h7sbAKX7C2c
	zHbRz/gBZvH60TKqwH6tQBGM6nigx8ncCWRtNkZoe5qRC6ysruGy6E5kfkG5fGe2
	BFKtmvSvE09mNgGcYywdg9WEUsHb6gTTZHwJZCAuXoz7oAocWGTsaSdWZkT15ZY2
	oSw58U6Bq1Ustt3OPjE0RGQ8f668qNv7We0qM2zFTfa6IX2yZp1nbvwoKCiP26U1
	lo05lR9JtyeEUs7nzQBt2RBf38/fUTF2AZXToo9DpsbBhdvgrN2k1r122xpUh6dB
	ttg/ty/Kw4OXVZhmRIdc+E762nL5JaITiRqinNhx22/T/nSFRbSovaSxYo2zRpS9
	9ehWrg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3g1t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 10:33:04 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f1f1f2ecfso18641285a.3
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 02:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503584; x=1798108384; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
        b=BKHfYEG2rFv0dco2DbmXWoOZE42CtbeyDvpHOcaW9NS32BZsUqNW2y4TE8gVlqPfBh
         NCL8jMASrOxwoX1eEXPBkXH+KuooQaDveuSA3dyWid0a3jG4pKunM77M2c1mOoJy65FR
         oV+Yj2b5wXAwgPN9vpQ9r5jjss1vSkDdGsYMXKNbpaB0XEI/Jgkh6gFHPRaQH4ysgsQV
         npn77uo/MevaKUrdWL0ifrFPx4a/b6Lw5D1i0TApd896/Gc2EGoTREAQY9rPxwZgAMYz
         WG0lxIGOAottxSKwOAbzxguqbIR9Nwv62mbdIZ3YtWPpblLPwfZN4IHOsrEtKb6JhywZ
         RZJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503584; x=1798108384;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qtRHlROXD2hA2qMAWcHg1aI+kCvP83AM4mkZpcUXyQM=;
        b=V8IIcdsf2DfgJrc+OApsz6n/QNwXTOhPbOzZTMhNBHMmwRFaWbK8rhpJh5ny7taIkF
         Z6o1Wz4Dp7F1WEMmYBvNoKcTmJtj1JfywWWod6RGwAcB2grtdpBE8ltjInK69xCxSQyA
         k3VBvo0EJJ3zJD002GEfz6g3B2G5YsIFxtRO0rZkHnGg5drcN7nhuJOnttaC30CKLjVU
         uS4tvLUUISyTm/fOl2ZIBV6M0G442bBZvvnKxWEdz1nrmti3rdiGYbBby0JQaYlaJxsn
         QjZOygNKIFYmGwhr1UE7wdppo3U8MpTteiKVKYOifWijjMdUxAIBMZ8nRKrPoWyoeNeV
         zeCQ==
X-Forwarded-Encrypted: i=1; AL+hErHRFc2R6UpBfCeNbkwti8i4+4nXsne9f5ynDmwY/YkTpzaS3B/IUlSRlamdWAdgAuinSgN4iGk=@lists.infradead.org
X-Gm-Message-State: AB4q+uGPG5zmFjWyCU5BJxpnFNJwor7ly3QPFPfxkiGiPwieiv6WbiNI
	rcNNj+gcHwwZ8pcu9cvn+6Pm81JgzAM2PQwAYsxgSbzZ+AWy+DbrbtF4lauzQMpeSkfe7JJMJt9
	nLFZEqb4cDOtcEryhQLkeSSN8oMfwJvuGLtkxyhu3577ON5VG/+Vulaql/VGyNpBM
X-Gm-Gg: AZFdTZdr0wHfJW/EOKDsvOii2jnlntucwDsRYE3TRDlaaJfLibW3Azxk+yQebC2kwIF
	Jjbq1q1Hc6yiGzLfT9ASQ1LJ3ihqphvXRH9H3BwHZlMhsA1zr7QvlMJUKcW6bnB8ZywphWYknFi
	VmtWfcPUQMvrSh3dG4mGLHfm+jFbWhGOgw4aAf9g7mThR1S0smj3Vq99KLZFqeJm7Bp7JTYXTT2
	a/BkBizef2mGwgf0vVfR47FCRLmzm+i2M4BgCet+0wmP+NcKSYRYvNBfHzE6zHvgDs6a/bPv+G/
	+e1KTuzOaJPa8K2sOdHt6tPryPrn9b8koTzmoAcvDGRz4wmYW1TCm/2wFJBjeGPResj4Jypm7o2
	yryDuorMMqxS66iqrAc7+5LFgGocpD4EmZgmPlIImRqDHYlMNBShUYjQdix97D+zQxxOC9tLenJ
	OoQQ6KPw==
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr200713285a.6.1797503583754;
        Thu, 17 Dec 2026 02:33:03 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:94a:fdd6:11c0 with SMTP id af79cd13be357-94f139420b8mr200709685a.6.1797503583276;
        Thu, 17 Dec 2026 02:33:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm2807363a12.29.2026.12.17.02.32.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:33:01 -0800 (PST)
Message-ID: <0d1d65b1-c9dc-4882-9e69-fa799645c4e7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:32:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/9] Migrate PAS clients to qcom_mdt_pas_load() and
 qcom_pas_prepare_and_auth_reset()
To: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab
 <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23ba60 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=oDnw5ChOTzSnzWG-7g0A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: QKnBh1VvZbOBp6o7fzCMH8KlHqlYA4_U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX2vyrT6K/Xmuh
 sEj+d8J3DIUQtHZb+Df92K/Luvc10o70tRd07OgoKQkxFJaq2IfcGtm9DgVs2JhB6cabkyGcNYS
 KmSwLu2w07w64Udj25mvMZYlCqJvPz4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX3BQtgWeQZYW9
 9zY5SStp0GBUrfGIFzpNFo7mNRqjRhCapI1hY0PCyTq8ce1cTq6UHh0i4Q5Bb8DFTZcVkhpA4wO
 NOAxnslWrztPoVN+rWTFZtdVLbrcfu7B144U3gBX7j5gqbNst8Xzm6SdyfqcBpeRYZpK8N2uhfO
 nlUbtnJxPYGoEJ2nRNb0vMu1ZAipS+fXF+GnMdoQi21jGQhV/360l/irjVpsQhEhQRqw5wweWGN
 xVQkM7D7bqFtIrYAatFdg8YRCIYwh2UIBvs2d8Iyh17LD3e/P8ThQ+Tib3Gg3i4pu70C2B8Uu8Q
 JiWVIarOGjF5/k34slfjWosWmCUduepn2wWziOKt0q2O/IOUHSrAPBQcRUwWWV87ls1QFHcoIH2
 bw2BdoCUtUGjnApngqVoEnIvJ5bj6UrgKAjq55CWO3M2mbs+jkULlYQ1f9otTeaVNqbBNSBXVW/
 5A3frILi5GDVTyxZ3FA==
X-Proofpoint-ORIG-GUID: QKnBh1VvZbOBp6o7fzCMH8KlHqlYA4_U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_023305_969146_9AA103BC 
X-CRM114-Status: GOOD (  10.84  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 8:24 PM, Mukesh Ojha wrote:
> In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
> public function, migrate every user to the new PAS context-aware API
> qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().
> 
> This series migrates every remaining caller of the deprecated APIs
> (qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
> removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.
> 
> Requesting the Ack from subsystem owners to get this series merge
> through Bjorn's tree.
> 
> Changes in v4:
>  - Addressed Sasiko comments and added new R-b tags.

Sashiko has a number more comments

Konrad

