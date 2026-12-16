Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7E7606A31D
	for <ath12k@archiver.kernel.org>; Wed, 16 Dec 2026 05:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f4agIGmp;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XggZKPuT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ig5YnoiV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BU0owKRrBA6wZRtj96A0DjIXwAIlNk03ph0efIT6zso=; b=f4agIGmpLlDYJE
	gPgGFf537WnqTAWOdJMHNYO2tGIFz7/fxnM45/1DPNjx5+vPf2gbSHeixmILrFECpr6uyRSdgQALQ
	l1LKLe8URLHsnvj0IdkD4XKUyGrZbsUHecGzLfmdsuXqaQ5b2EQUiCOj9z3rfg2F9bNcskyyDvXNL
	maTPrUchQ6WEWC1b747fYvP0ApcAUXj2anqaPG1y3P7Y2y7ubsrEqFIH4LmhT2zjhPOAiQLaqzf/p
	dmNMdRaugwWoPoocntcBdgcUxWz/hB+hjh9OAZFxwmGVr+B1+k4qgIzBnyztmpKON7VozfzxogmwE
	BU3M1fQHqdzLSjlMjlVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdi32-0000000CfrD-1BRG;
	Wed, 16 Dec 2026 05:59:32 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdi2y-0000000CfqZ-2HZy
	for ath12k@lists.infradead.org;
	Wed, 16 Dec 2026 05:59:30 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1b34C2548634
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 05:59:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BU0owKRrBA6wZRtj96A0DjIXwAIlNk03ph0efIT6zso=; b=XggZKPuTLOqqWwR3
	fO9EXkhcam8hANeKTcJzzy7X4OW/LR1c60tXlNbm75LXVb+FWX8ykkjEeRMdhked
	eeDWnHAYOyQSPzmHRRQrUYjGbs6Sg3/Bebf5RUikZrbFWGZvGL+asYUC29av3Odc
	ctCmEQx8HmmwLvO6jU6FLdp4zmABYXGjGrnZxlIlcitWKmdpYACBTmnWreg74snW
	VIgsbJiyubEUTCe7Tk2bcTlqN107gwe+JDE+oUyzPncN4ug0TbPyLuMnOsMkUWlT
	D91eto4HxJPVHIhQe+ykID5Zw5jacNTDcTJlR7hG9fqpz0LMxlovyg2mxYVkYgoA
	LPwRfA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh1062-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 05:59:27 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso1402323a91.0
        for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 21:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797400767; x=1798005567; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BU0owKRrBA6wZRtj96A0DjIXwAIlNk03ph0efIT6zso=;
        b=Ig5YnoiV9B1VKqTKJ+FI4sJJ2iYN9oeFq8Pr1Tj5FtWe11F689sLShuJRs+wUpemBf
         J/Sjl2lMkjugewDf5h347MG1lOUhNumLq+ACbHDclaBl5eFWpnG0BioSSFG3+QODLWes
         eL4yFjNg6eR0eDSgmavUou4kCxuLRfLLl6zAKpB4v0ZkUaUz5ZxpgaXRSjENVlAnJvrz
         YPBPqn0ewZ1io+A1qTiaZxpvdf6YfqSXKrgpNamRXf/D6b8QlCnQeuagOdtCb40HWe0L
         G7lEv7/g2hNpintSgkLpLsS2Ur+9jgcQ4yQPE6Gq7zmoTe1TV0sDORaLyo5lPdCWnUug
         Dfgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400767; x=1798005567;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BU0owKRrBA6wZRtj96A0DjIXwAIlNk03ph0efIT6zso=;
        b=C38s0RW8Vy3VoMVkUi29els0Ff8fJap8Imj7JNSVbFUajVitm4r60TQhl2qVEez/BB
         L7uaT+Uyp3+ebK7OK2uA4PBlvn25RiVyV6eTr/sIREP/Uzd6fqJIcV9ZP1Ok/nM1mKRK
         KKom54rEe1erW/0+IsFzRVP5gavX8dsTIlfFcf8covG6iQpklxtkrGpczZgjK+w0Kzir
         ERtEKr41/zz8sZ/WaYsamk+6FcdKLvE95SNdr0M0iH48C7L55b57MbzoQMIMLbr4psKY
         eF8rlESGcMyyhmUWHlk3vAzcjhrK9csJ2SUuJtQHPxyu6nBMTJHiS/QTs6p/mVW+BQnw
         J7hQ==
X-Forwarded-Encrypted: i=1; AL+hErH09CDP6WR49jCwL0pVqzFH+g2emeEHldAVTEKiAV56fqmNGLW5ltYyaP8/7ozNryJwd5zxEtA=@lists.infradead.org
X-Gm-Message-State: AB4q+uHKNj41ftTdPe9h6G5TLiteSRNV5RoFksq5bQykTPGvAcWuMB2U
	Kp7zuHhDoUBo6HL4Y+/vqyMe919vswRg4o1li9KLCAlxUbLnsJXcU7Awb3p4vW8TERTFL5txn1e
	3XeTziwbRUlDB8mXzWYiLUQszjBYL024KQDXMDoIfuKU/ONbs9dXpN0qlYbcQ9Jv8TaC0OAcG
X-Gm-Gg: AZFdTZcCovWgBdnfOKAEYkC64ILQJAJt1yhEnOr7vf2ksI+m6pLOK7I7jpH5VxbqfMV
	EPnHsioOVSAyw7MzpvGhKECB6+zRQX/ThWixnGOgfXdiSmfumKeQoA3lsxh6wabC6UpX6M3jB/G
	FSxqtIkJcIbC2phuRMDEF5fkqprDQwiRSiJptdq2LS/ZfDH9DRlc+qInXqHTVsSqmqCOjP/6V1V
	dXtDXjq85/uJwOzATrWuOpEFf2vSeMIbxl2meD3E8aSmOl6TwLAkvAy6VxsOK+CTGLMhxD8Yv8B
	E6ldGTT29iW0J9LhCd5fX1lUHHio61V9DfJ3EhOE04ohXeMhp9CeCqBRJbiT5zmwJpRO1ShSkQ0
	ClViO5mIdkbkyVKVamlvGzf9BEphlvYG5/vt0eIrNyvnv0fMix5NQYqCSuFIuVxpbmzwOG+jh6S
	RBgSnrr/0EmJqQxsFnFtBhybAT2pTOe+tJ
X-Received: by 2002:a17:90b:3c0d:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b945e61a39mr1515794a91.7.1797400766988;
        Tue, 15 Dec 2026 21:59:26 -0800 (PST)
X-Received: by 2002:a17:90b:3c0d:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b945e61a39mr1515783a91.7.1797400766498;
        Tue, 15 Dec 2026 21:59:26 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b94aefd74asm1178523a91.4.2026.12.15.21.59.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 21:59:26 -0800 (PST)
Message-ID: <f76be4e2-be2f-4560-9a1d-dbabeef61026@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:29:22 +0530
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
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261216055432.1613538-1-maharaja.kennadyrajan@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JyUI_veLo2wdYNnrSTgDltF1z0DMk4Hc
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b2228bf cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=xkXas9ZGZ0Bi1HDZmxgA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: JyUI_veLo2wdYNnrSTgDltF1z0DMk4Hc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMyBTYWx0ZWRfX9YYdgVKW2Z1t
 tQs0D/+P1MvMLEXo8XudxXJFxA0Ten20U1Yj4J2hDJQ19Ir2X7XiJ0evYht7t57i74twU6r9t3e
 IS1ubnkKtT1bkHa2w/ac+PUz2K8j81k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMyBTYWx0ZWRfX474gWOhMDGGo
 QSF/fn+GoM15Kd+9XNw+Z7cyS8eVu2hFVXSLL4NJU8YPpItUM98M5UsJJZ0Aqp4ULFVufdkeJE8
 DxIYVeK9gIs5rcnwHjTVo7ZYmFW22OvF6FR92C6z53JpHq3x6tC/T7pCdaL0pnf1EkUjagD+LoA
 dLAb7chlAE6Iy8w4HhXwzv23RsvbhXwxHSzF9qRr0Jc+7vR8lJcrQUB3wPPM4zutTeCTH1MzhJ7
 vj08WmXCoGJ46XcvG/z/m3BdVvDtgabdizW0WlG01rf9Bq2Hy+JNSvSuNzfV/OQTmOCCIREJyVs
 71Cp1E53GpTnQ9Xvc7a8mTb1oSyJWV13F3d1vxvwhfaWu28vXKpECugDgrO24FiL0r5J1i9m1dm
 toFt8e8JAq0I5U5bbAc2vMn453DwzO93zhMg4ayMEv/GKt/EWEowZjPy1UskuNCphjBFRI2LD9O
 IS+dA5NBXN1A9vdLrng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160023
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_215929_019534_7D082686 
X-CRM114-Status: GOOD (  12.01  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 16-12-2026 11:24, Maharaja Kennadyrajan wrote:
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

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

