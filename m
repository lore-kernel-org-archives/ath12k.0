Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCBB2606A31D
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 15:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cei+/f3e;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MOLaSiRq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nka2ZBYF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=; b=Cei+/f3emV3Y+G
	yNdOQt968HMDtpZuFJDGpKs+HBIUolmQNjRdNU00vxHcIOlQ3GsKabqFYuxnznYSDdiQdzDwNnx13
	uHTS5LraJIyanckYz+YN0wisEHhQB52+zwbxGTN3XWx6Btk8NS9zOo72AfAcmQibyO17yBsSKSFR/
	vbtLG2vuZ9GvfPy7ur5mnBWR0iXQCyZyCtXyQOwR/0xxQCP893/Z2o4/gkpklVIJxNfUicmdqEOsW
	gNBGXi42ERBRGayFb/NXHh31pUXwIe/2zZ2KGSQyu1B7ao2TjQtCRsRajja8tryRhBWy1XSFHdOmm
	NJ17Rgz5qYAEaadetq3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7gz-00000007zeh-3kbf;
	Mon, 14 Dec 2026 15:10:21 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7gw-00000007zdi-2A4r
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 15:10:20 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk2hF1530296
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 15:10:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=; b=MOLaSiRqRvdgoVt8
	yMkMyKSUP4SE1eqhcjGi6a1Om53Gh+puC3EaUVTpSouO+JuVjaUEm/JxCmidRTLa
	brH3HxVshqcScjdpDARvHx8+JU7vKDxXGo7ywWBZHo7KcmlrjIDc7RvAd7GON/jM
	Fo8WAlLOSW+M6yUl2375ArjV+IhilQRKkAqctIXnAvL25Iba3ojl7ara6KZFtRv5
	P86NX8VtJDaOV/nuAeEHAuuAEp0ZXcmuskSngYtVuQAHcKnsiwjSZ4RoM2DrTeEd
	WMYaN5Ef2OCzq7eKBjXj7ZcbpjxCR8E2Y/3jGVxBmH4geiOT4BdJaoC4ceIag8ia
	8YJsWw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8vtm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 15:10:17 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso4957818eec.0
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 07:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261016; x=1797865816; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
        b=Nka2ZBYFxkhCA7HOjOkoOOpjcd5XesTfNt7wXj9vGYUR9ciJF2681AvKYpB78YWSIq
         lq06TW8GhIy1U+Wpu+ewMZasYk0dOpkL3U+RxTbvRcABrzHv7oKuDMNSUTtT9Q8nBvab
         XrSkvEjzAOurqGC8U2dnvX72SF+uljMDM3FV6/yoPxTQH2WQE9urIys/YMlTFHE8M/Us
         14rZMUdek8RsYn/9Vi0S1qgRNYTKgXMj5C9AoPSK+gEH84We0uLkl3ws8esauOJMhUt5
         sFqXOV4dUR25940/yFHhP/WJ43vy6hIQVM6fuRTpGaEjRAQiL2sL6WnfdnCkaAfV254b
         dO0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261016; x=1797865816;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RR+4bzqzB36zbQGbbxFc1dzn9jLbdZOrtH90hpXmiuU=;
        b=rgtJ+bYgb4VobxN/YKAW5H0voJFuhhF2ve4QHHNEmNezbSOwbkVmEsfkiPyr6laTeS
         eBjBdhaNeoUfJoC7WmQRyo6rsHxDuOUrpOvxaARwycBnTyTF/C/aSNTGbunv1B6TPtFF
         9t9/sT99icUOcBL+hv5LGhCc1PWRa9DyL6xhrFUf2CzeeXgC7Vo1xw0Sw8VhgpybZfej
         /CQJqznS5JVp99WmWUvA+cvHfretGWjsxbaUyflTgJiGfOSQNxVkPNDLyiqqeQ+1SZ+l
         hd8Y58bOkzP2g6lKSKq98VoMqMeWKOESgMT+n5I/e5uigIZcp8zr7lFEl6xCebGpXga3
         fOZw==
X-Forwarded-Encrypted: i=1; AL+hErFkcb9iK2XagQjxNrSNnk24mcw+O3jFv1M70xq6ivnfsPDbgRaEwdHUWJSEiuTmdilTWuMhkgc=@lists.infradead.org
X-Gm-Message-State: AB4q+uEb0oMmejetjqEAI7YiS99HTvmYtDgxuF1Bi0OMyeJj9g8cJpnv
	OqeQPnqpFZfLV8Vg4GBcb/VOCP0bIoDneBtcS16E1hgKX79G7q3QS/ljaP48U6b2zgLqbkVe+lo
	XTM/Vs7yDO2Ioj3Vu8XKlHrrXZtsaRBt3/JcaxAvo1ndo2g/D4mGqVmjKX7yyYrcV
X-Gm-Gg: AZFdTZdJ/xuHvXazndnGobdQjNrQdKoNWjapysd4FT5aA9tnJxx0GkrtveAZkv3RF40
	9QjeQUarNaT5fslK7mzdFMvnyT3AD9MQNk50uLrY9WKZk7Q2ht3OhS5ViKRzaW5iWunvSB2HP6U
	wq/+E+8o31XZlYt9PoWSF8GB2ab2LSGEwz/YAo96Zf7dK99D0S6Zx6r1c7tAwCIJClHoWFk45dE
	ipqfZddy2PuztsGAYjfE5y0u7zK9LUZs6+KiZ4QLYh9O9AFZifdMf3HACpbkHndabYRB/X+h6sc
	AqNlAg5Ddt8aPhLsEnrepzNOGBWHzuhKfeCERfoW7iSMiVEktTAPaDrk7rwmwZ0XD6cw3cdMWCj
	AOX+goQK9VCe03aoeNSGwo7ECBYtqkMcz+eQ/RzKzImO5G1FlXBkSu/nrwKmUOk1/asSIRT13aB
	KbF7tpgpHtM2Q7K5DkrZ+ru6eaw1KNw5BEzMHxKSW1mJhZ
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id 5a478bee46e88-389f63ca450mr8814406eec.17.1797261016299;
        Mon, 14 Dec 2026 07:10:16 -0800 (PST)
X-Received: by 2002:a05:7300:1486:b0:376:b957:bfb with SMTP id 5a478bee46e88-389f63ca450mr8814363eec.17.1797261015592;
        Mon, 14 Dec 2026 07:10:15 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm26090868eec.9.2026.12.14.07.10.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:10:15 -0800 (PST)
Message-ID: <16e8c6b4-d9db-4a0e-8d18-72f7d3a4694b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 07:10:12 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: (subset) [PATCH v4 0/9] Migrate PAS clients to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
To: Bjorn Andersson <andersson@kernel.org>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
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
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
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
 <179717849287.1234987.9934051881040464121.b4-ty@b4>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179717849287.1234987.9934051881040464121.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX3cG8EyNu4L6C
 CkCFV9zBr1APysTpbKwuQG9jtLAGDggwjM3/kqsYwYB9syO/srKBgygfG18Ws3r8yWuriZ92scz
 TUMLd/1/JNALD9vmeKSWVG/+DEXdWQgl4dXfp4yTPGelDmkG3eLURP8QN9BmdOuDvQvupK3pYtV
 cP50tSPaVtSBO0IrI5uL27VQkO2HQ7RqqFZ+eoymsKeZvSklnhosVZKaCVMAYS35clz5uPMtCd6
 +j3NsXSwZAXeR8+vxy8sp/NXo0eTgYpx164to2GGU4t56KvNLy+0cE2VTqs6BO6x45vJe7VYiUN
 xbbmtr7Iwg+WO3FUxIQjaMtYljs4fF9FyXH9GPxgp726eQiVXBrVm/OADkvBgOV+AfWr3V4CDnK
 e/q9l6OxQptVX2QOecRT6c9isVduPhRqTLdr82fUnBO1bxdS02hvTGINmGRMFXvxS5BfcWahax8
 fZqWz+w1Wjiy2n+M8zg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MCBTYWx0ZWRfX2Glxeh3QZGNv
 PGO+O/KtY2sXoHjFJ8G72L9Xts2ISdel7JW/z/Osnx9hEcqoEcq6ytUNTMvEZtPsIJnOYc02B1W
 FE3AjWcWGORF6L3Nsh5qGv2hN0TZtjY=
X-Proofpoint-ORIG-GUID: WZjbgK_RvUUw32x_XU-SIGjRJEaF0WKd
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b2006d9 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=mKAEt_WvBhxFOPF00ysA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: WZjbgK_RvUUw32x_XU-SIGjRJEaF0WKd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_071018_671587_C6C96FF2 
X-CRM114-Status: GOOD (  11.36  )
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

On 12/13/2026 8:14 AM, Bjorn Andersson wrote:
> 
> On Thu, 10 Dec 2026 00:54:42 +0530, Mukesh Ojha wrote:
>> In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
>> public function, migrate every user to the new PAS context-aware API
>> qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().
>>
>> This series migrates every remaining caller of the deprecated APIs
>> (qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
>> removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.
>>
>> [...]
> 
> Applied, thanks!
> 
> [1/9] firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context
>       commit: ca0bc77b0b8a8d9714a42c1fb2596ab90392ee76
The cover letter says:
Requesting the Ack from subsystem owners to get this series merge
through Bjorn's tree.

Will you be taking the rest at some point, or do you expect them to go through
the individual maintainer trees? (I've acked the ath12k change).

/jeff

