Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65998606A31A
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 08:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A0Q16Cg+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CpGsAxnP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C3Oz8FFT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=; b=A0Q16Cg+dPphYi
	bxp1hW45mR8RO7MTyQU8tv0LggHxQVdsNrzx47qnCJu6JWJ8oYR1/UxMFwccMa7mom+eUVIpOeYEH
	K/07C+ykMdwmVP9OLlG4txGD9IKxoOAOLvMO3mWzmekdnci7FS5Wpwdw0Ohtc9BNb/3uchD3tQxmG
	9YMZsjeAyiyE6xOktx/kmCoi9i6TPN4kgTtDVcuNTQlwOD0nyRWl9nm1U4qscxDl2jd8K+3Ra+j6F
	1lPkoUS3bSxhtBzGXvG91XzJUEe3flwZt+rkDpRA4aU/C1goMyIEgIoC1QxA81FAqDkeVt3uC73JI
	MX/LRKFCn6X1kX6Eh9Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZf8-0000000EBVl-1lCH;
	Thu, 10 Dec 2026 08:38:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZew-0000000EBQ9-2s0r
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 08:38:01 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6XZ342749078
	for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 08:37:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=; b=CpGsAxnPxsJ6q96R
	H2J+b+0IqwznvpsC7GfW6ZAWqq2diH8W4Jd2E2A1p/nrghxSCD3fYglhcIXJc/c9
	8ZnD7oiV6MyOz7M9skeh86QB9ngKxfAuA6M5qxouR/bQOj2GXpeUSUMO7z1mvcDl
	zYPJGmc/NeRhIsp/jk85QMLBjtn/YnuTdVb64q8c6ndReueAnPyVwDtl/KMQjoje
	QjyexRRsHUIOHBDAzQbtSuDal1y7mJALiCB+Tz5/BkqlFXh2YfIL0OYBcSC8a9ya
	minMRfvNsAjI6fDH83Klsfo9dovTc5hgpjYh7PwvKzcFdHdqYbbSZmh2pQcG2DLD
	e6dO0g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bbamt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 08:37:49 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso1734870a91.3
        for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 00:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891869; x=1797496669; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=;
        b=C3Oz8FFTgXSd7uZ+EcPB5UO2nrpDHu2wAhU5Ax7jbaOlqN5StDZDcM7yMZA79hAIav
         RQ1N/ajRRencV6v0E+s4+LTF/j/l1eweUsYovJvYN8A2+QbkA2s121zMxH4BY4b+Qxkz
         ceEtpD+MRdu7VjvDZmXRol/O9sey2Lt8NNLpnThLL3iFxTDXJN8o9QC/4XKGnIbipcGS
         P0ds8RY9Fry2FEjJ/AFKIQo8BE/Y0cdcL6pgO21bHU2DSOdIzhlTQ1bLGLvNmU8dIUJ2
         OqYFLk2dWGi+p9eUDh5+jc0ZtSWGcXDdVG/njFO9yX+DbxTjOZtPYWGGm9KT2J5M9cK0
         B97A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891869; x=1797496669;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xka3lh+IZ7wEhIN4CJbqdeR4jNeuUrTzsHa1UuwJJU=;
        b=ahoJ/V6NMiUVW7oMmLt8CVpVL4Z4ZUU4tf4Y5TFwj2CmsRVQZn2e2C9AOTbCm+bMHV
         p5Vk1BLYSN+DbJAQvfijKFbtYw7XhWluYRi2YOYmsOJAAMERy3Xo2/1DpFT8QGEfqkE1
         7kIUSf5uDqzqOMUerXvivjN4bCx+A3h0NU3AM5+SiV/R+JnduReY4GAf2PQLPgLfGrhZ
         VQx/u8qSWPEfVA/x7Hjou+iWGj6TXFd5qvDHit4NXanXKI3sdqWIeVWGM9OA0S5iYmDh
         uxX0MzHo8BVlz/XE0PHKexZeJwT8Aqkmb/7NqGTqelCa3m/t5QknlYHM9He5VQnIkrMU
         jx5w==
X-Forwarded-Encrypted: i=1; AL+hErHAPnmRVw6IcZhR/2vue+EQ3kSvuL/vGRXPfE/rVLvzahOdpkrn8A39ssnIZW6BIL1thr3onU0=@lists.infradead.org
X-Gm-Message-State: AB4q+uH9tCjbrQL3hob9j+5h/RYNAYO/kGhUa4baWfBXKTtNPpd7Ukvo
	W35FpqrNJwpB4ydgDLjfxs09u2I4hX9mjV8GWG5ZdzpJ6CnJz96V4li/tFV+u1ld6l27wljR6lG
	vXWGHwnxvQUW7MG6nGNAwhlNiEPHrBi5yZVZkiYNKPpkUXCzhlkP9NlxFsA1JsZAE
X-Gm-Gg: AZFdTZcKTSWjE+TBuH+QZ0msAy/ZgRLcth0BIoMdBG5E6gmLpyVK3cHOnKdCI7loM7o
	ldoVPWetZyMXXqm0NykjAgZvvRUEnOP7qbdbC09dO+PWHMCUZ4dxQdli5dm9xa0cbE+QesB5nR9
	GK8CsyjdNLZzMwmlWKYOlWNOKrdja+JjXLnToGYPXF9a5IpYnUhxv91/z3egyxfAvv6BcvHkscm
	xe4TgNmlrrvplvl8Yc8MOX5Pttxb47woVvGya0Od6rK6SDKlIhAzL6p4PIINX+hythrKNYSY49k
	5IPZmuKh2jrSV5mQq9NA0ynKjzMh9t+i/MS2wlzFNUYk7iyKTSivCWak4wmUADuiRI+uQTmRp3n
	93mWqiL6PVFA5p1gU00ouVBYP1mlQ9rRvW2tkLnhNC4xaema+ycbY1DxoH2yhhA9dvNTIVkDZsU
	JlrYw=
X-Received: by 2002:a17:90b:5688:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b86f310e2emr4836261a91.27.1796891869117;
        Thu, 10 Dec 2026 00:37:49 -0800 (PST)
X-Received: by 2002:a17:90b:5688:b0:3b5:32db:116 with SMTP id 98e67ed59e1d1-3b86f310e2emr4836221a91.27.1796891868611;
        Thu, 10 Dec 2026 00:37:48 -0800 (PST)
Received: from [10.204.100.22] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3fc1fasm33896555ad.68.2026.12.10.00.37.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:37:48 -0800 (PST)
Message-ID: <f61397d4-f932-47cd-829f-bf773c2396b2@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:07:38 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/9] media: iris: migrate firmware loading to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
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
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
 <20261209192451.2978605-5-mukesh.ojha@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261209192451.2978605-5-mukesh.ojha@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX4UFFeMJo2+cO
 5bdUmVDx+t32JMiTXIU7DLspG0yzykBx9bq4yYEb5Yw6tAlFQueU3ovci/9uwK5UsSeU/Uz2QU6
 RzhjDazjaSuuhK7BCFlff/ebjMLHcRQ=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a64dd cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=IPW1HvjAi2Ybnx4YxLQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: _wr8PpGOafDzyshhh4ClPzw5V8O1XW20
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNCBTYWx0ZWRfX4LtlgDxuXNQU
 pWUYMCTEDrK7xHfb7M6ee/Wm/vnrF3aN8oCLvJYZcRLiBCTBCfSh5boMsj+YrR5cLUb8BLKh8zw
 sFXM1R4UVIU4Eoxzdf6dUkRAuQ1wZu8jVHrx311AihuQpHtXfJKrOiqRC73Nif8q9B4DCWH9XLq
 YJbTX4Upv29Z9orzqq3V+jWa9BwjUnIFp093iLishXICgD1mPxdDgrJqDAf/tVfzAyaajbmrkGA
 upuaNvd0J0mzpifpeR2TW2GRuSFJE1wmoU9vaKoN6Bmr8NzeMX5xZzcLDJEJZGNdIQb0Prg5pUp
 NAT0ZWLscnuoR3wZrC6Ug5kbqp6M7AEoVtdKD2jwAsMpChOIJ+eBHHQv+Nq7xs65V0o8x6RZILI
 GVRcVs0Hht0wsE6UdBkcvMsAe4PpdWFib0N3BzGB1GLpVTEX/nhZgUSceoZZmrPSyW9J+sNE9Zm
 u48znNxyTXV7iyJvX3A==
X-Proofpoint-ORIG-GUID: _wr8PpGOafDzyshhh4ClPzw5V8O1XW20
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100034
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_003750_793295_BA2D9293 
X-CRM114-Status: GOOD (  25.40  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/2026 12:54 AM, Mukesh Ojha wrote:
> iris_load_fw_to_memory() calls qcom_mdt_load(), which bundles
> metadata initialization, memory setup, and segment loading into a
> single API that does not expose a PAS context.  iris_fw_load()
> calls qcom_pas_auth_and_reset() for TrustZone authentication,
> which is the intended behaviour. However, a new
> qcom_mdt_pas_load() has recently been introduced that works with
> a PAS context and can handle everything qcom_mdt_load() provides,
> along with additional functionality such as shmbridge creation
> and retrieving memory from the shmbridge buffer when the same
> remote processor needs to run while Linux runs at EL2.
> 
> Embed a struct qcom_pas_context directly in struct iris_core and
> initialize it with qcom_pas_context_init() inside
> iris_load_fw_to_memory() on each call.  Replace qcom_mdt_load()
> with qcom_mdt_pas_load() and replace qcom_pas_auth_and_reset()
> with qcom_pas_prepare_and_auth_reset().  The
> iris_detect_firmware() scan retains a separate memremap window
> after qcom_mdt_pas_load() completes, since it needs to read back
> the loaded image data.
> 
> Reviewed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_core.h     | 3 +++
>  drivers/media/platform/qcom/iris/iris_firmware.c | 9 +++++----
>  2 files changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
> index 3e4cf652bf39..01d1e4377812 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.h
> +++ b/drivers/media/platform/qcom/iris/iris_core.h
> @@ -9,6 +9,7 @@
>  #include <linux/types.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/pm_domain.h>
> +#include <linux/firmware/qcom/qcom_pas.h>
>  #include <media/v4l2-device.h>
>  
>  #include "iris_hfi_common.h"
> @@ -82,6 +83,7 @@ struct qcom_ubwc_cfg_data;
>   * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
>   * @inst_fw_caps_enc: an array of supported instance capabilities by encoder
>   * @iova_state: a pointer to an array of dma_iova_state entries reserved for restricted IOVA region
> + * @pas_ctx: PAS context for firmware authentication
>   */
>  
>  struct iris_core {
> @@ -129,6 +131,7 @@ struct iris_core {
>  	struct platform_inst_fw_cap		inst_fw_caps_dec[INST_FW_CAP_MAX];
>  	struct platform_inst_fw_cap		inst_fw_caps_enc[INST_FW_CAP_MAX];
>  	struct dma_iova_state			*iova_state;
> +	struct qcom_pas_context			pas_ctx;
>  };
>  
>  int iris_core_init(struct iris_core *core);
> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/media/platform/qcom/iris/iris_firmware.c
> index 16e19c65c7ba..b0f07a9e5a05 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -200,6 +200,9 @@ static int iris_load_fw_to_memory(struct iris_core *core)
>  		goto err_release_fw;
>  	}
>  
> +	qcom_pas_context_init(&core->pas_ctx, dev, IRIS_PAS_ID, mem_phys,
> +			      res_size);
> +
>  	mem_virt = memremap(mem_phys, res_size, MEMREMAP_WC);
>  	if (!mem_virt) {
>  		ret = -ENOMEM;
> @@ -208,9 +211,7 @@ static int iris_load_fw_to_memory(struct iris_core *core)
>  
>  	memset(mem_virt, 0, res_size);
>  
> -	ret = qcom_mdt_load(dev, firmware, fw_name,
> -			    IRIS_PAS_ID, mem_virt, mem_phys, res_size, NULL);
> -
> +	ret = qcom_mdt_pas_load(&core->pas_ctx, firmware, fw_name, NULL);
>  	if (!ret)
>  		iris_detect_firmware(core, fw_name, mem_virt, res_size, desc);
>  
> @@ -232,7 +233,7 @@ int iris_fw_load(struct iris_core *core)
>  		return ret;
>  	}
>  
> -	ret = qcom_pas_auth_and_reset(IRIS_PAS_ID);
> +	ret = qcom_pas_prepare_and_auth_reset(&core->pas_ctx);
>  	if (ret)  {
>  		dev_err(core->dev, "auth and reset failed: %d\n", ret);
>  		return ret;

Comments addressed.

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>

