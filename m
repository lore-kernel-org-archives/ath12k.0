Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911B4606A31A
	for <ath12k@archiver.kernel.org>; Sun, 13 Dec 2026 00:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NQf1iDNq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pYc2T95Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gUiuriD/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=U8Q287ljSeFgJv/72JhLHAhfYY1utF+UScmg9l9JbJI=; b=NQf1iDNqudN5/5
	ZSnfBD25XEOcXeaWJdRsYK56dDiFjpc766zPvJLXki+3Lz6ZZOBp3/92GlIwVbAoSUqFurtEYak1D
	QTi5ykAgaJGIsX0KEw0tRoC6ORKWE5WVbJHaV+nvix7u8rmOKbTUFGCG6koB+afGPvi0P36OHEQD2
	KUbSfEToU1mo1tY+pWgA+vFWSt7xuHiKqKa+7e39UpOpQ60e/yq4wdUjGhqveAY0dwLQDgtWVMYPz
	DDQRd5PJZE+wbRCRvOk9AdJE/G/OmD+9fozK2WlOIrBKV02oHylhSiw+iq88ERketxwvGlcR++WHi
	6w8iNXPKHbtRlIO+uvjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXW6-00000003njm-0sdF;
	Sun, 13 Dec 2026 00:32:42 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXW2-00000003njD-0coB
	for ath12k@lists.infradead.org;
	Sun, 13 Dec 2026 00:32:40 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIanqx072465
	for <ath12k@lists.infradead.org>; Sun, 13 Dec 2026 00:32:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U8Q287ljSeFgJv/72JhLHAhfYY1utF+UScmg9l9JbJI=; b=pYc2T95YxU6ija4R
	Z4bHmRZ1TPh4QeCzrl+yZx87gW4T6hkSZ6V7jCP0BlUvzpK6TiNcHVk2StXoNd78
	shMumgR3dcwcl29Rww9qu6hxpZoOfPcJbXwp1m4YMJ47wmP5yO+8W7nSA+apPzOD
	wkypElvqfokAQxYrdQzYfifQG+zotU5rZGq87ModT47G+tNEFzb8+P4qJ64HpdSa
	GJWRoJ8JVUebHYZD30JllZXCGOZuFg4INEP4a4UBYvKCwtPXqSqFDc7Zia0G0aaB
	2Q77nOYvRX5R56B746/EqdLyv3QeHG2OzodL4yMVxFqIc83yk1ln1kr5lWUwHtWv
	KALBEQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhksqcf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Sun, 13 Dec 2026 00:32:37 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38751f8cc15so3026524eec.1
        for <ath12k@lists.infradead.org>; Sat, 12 Dec 2026 16:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797121956; x=1797726756; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U8Q287ljSeFgJv/72JhLHAhfYY1utF+UScmg9l9JbJI=;
        b=gUiuriD/3by5VM2I/1XIXr0WJYSTsWbaRISVbcCR1PlGTR5jZjfStZ7MQabv4O+/TC
         ot/w44z91nTr2gHO/wGCaVthU/IK+4bj6qSpjs/3A4tAJygEzTChQ6eSU9h8NHZL6jMr
         e9sQoCA3X79hOjdIDBL6JAlWy2N34emXnb9kkRKsfN5nK0LOJ04sITQzkGd0IVHM/P9x
         XOhy/pYbp308KUul5BETzHEdu3gbNw3T/MpztxKQXidS4ENSbETtj20+ol+i2Y+gaxo9
         Qs6wI2HSMwPZOS0qZNRwwIWEGzVYsETlZuHawvcBaGlPjHtRDBo+/8cDGCJ5Suv+kA82
         e+TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121956; x=1797726756;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8Q287ljSeFgJv/72JhLHAhfYY1utF+UScmg9l9JbJI=;
        b=OFMHZEhOtVKn2Lax5a1i3dzeT1C2sjszTpln7kcWGnWqQUWR/wNA49dskfT3sy1Mka
         NYPrcNSHjKdCO9EBsPZPIqJNmd2N9zBvkJWJUEHhTbIrFhm5DgN5Oeg79myVIMiDDZex
         I/Z7D2Y0TegMficdKyyTYPVYysebzA2WtEURYFB8Iep70ZlHc5mTssrNUBnkrSoT1COK
         1A74X8duB0W1JZmGn1I05gA9GtKH1tJaplSG9LaDDYd8TQyuLHSuj7SoZ+xFewazmycw
         ddjiY8FVSkaX+6tJXKWxWkJNjdb9GaB2VcaJL2U/qqNBiLBVho2hDRyJAiTZsuT2sp43
         /6bA==
X-Forwarded-Encrypted: i=1; AL+hErEffcgKkPeZlpDFraIyOIykloPhccwN1r7QHuni4am23mOs9xqu8pu/eyS9uuzJjVhK67OyC1w=@lists.infradead.org
X-Gm-Message-State: APuU4Z+K82SYPNdP4WSyJrlrc69IgYfv/cFbW9x0bSEv60ezKS+f7N0O
	J3PQ0IEF49nisEyQVuYGYNAm98MtHf0bExtuYPtas5jXz18sw4SFgEZbd//qsFW+DTm11jTM4iO
	Zbpef4cJKi0fqlqfJDcX5vVmrOG04B9BFLch8DJD7aPxxPWwj2E+mzaqXmAh2MdE8
X-Gm-Gg: AZFdTZe2CSpL9KtaE64EMall6lgQgw8tB7k1LLQFJtOdFqKxL+nVi9zPAbcU7xzWslt
	rhEfIqBdNy/HVWBS2cTooPO1t0ZDzciej5eVRTJn9tPIDLF/5IBzbgGN1IrFi8uZOxADu5r5N5n
	XnlpTIOaC4iBmldHHv3Ikj2+As+XKnrXLu4PWVEcXTXlCuBTsG2FeP6IGnis/IzNA+NpoFkPxkc
	Jnu2fuEpybkc7Qw7/uNl3zBx8WumGszPvELZ+LDUFHKUBnhXK0tgRMRUjSC2PkT8Zdv1O3JtQry
	BLKQuoPRqfvvR1Q0uogZPW8126TfCMoAmi7Mxs6tLIArOZftNm8LsZqY3wbofKopCQOe9qahxHA
	d306HaDLLuZQ0+KvCEFK8BEc/zET6wIUEarysAglP1U5XBKAWU3zRri+lXtPgjRQdg588eKA0Fj
	CDyWrnD0A3O8ST3fwbBiSmNFLUzdc+pGr/63y8/cg=
X-Received: by 2002:a05:7301:290b:b0:386:a554:1074 with SMTP id 5a478bee46e88-389f63a9669mr3240981eec.25.1797121955801;
        Sat, 12 Dec 2026 16:32:35 -0800 (PST)
X-Received: by 2002:a05:7301:290b:b0:386:a554:1074 with SMTP id 5a478bee46e88-389f63a9669mr3240956eec.25.1797121955132;
        Sat, 12 Dec 2026 16:32:35 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm13729961eec.25.2026.12.12.16.32.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 16:32:34 -0800 (PST)
Message-ID: <825bceb7-f24f-4097-b697-26fd7df7d1e6@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 16:32:34 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] wifi: ath12k: skip hardware rfkill setup on the Xiaomi 13
 Ultra
To: zhongyuan026@gmail.com, Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        phone-devel@vger.kernel.org
References: <20261208-upstream-ishtar-ath12k-v1-1-c884a13a310b@gmail.com>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208-upstream-ishtar-ath12k-v1-1-c884a13a310b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwMSBTYWx0ZWRfXxQeJH0pMsfcM
 jKK9sVMvvI/88sO/iTzZ2S3p8UhGkgcx5EKm26RoBsQF2azv/Ot6MZZT+Uqz33bLAASNyO0PGCu
 fyPacYfEzUE/RpXKNw7S/QEpkPobn6Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwMSBTYWx0ZWRfXxKbKvtcSUt96
 4w287uEkLnpw7gRKpRFPMVUphzozpO4/5BQB52Pb6eHEovz46e7hYvY4KNl0Kyr+6X3LHxG8NYn
 n8KtRpZDJ30AGmC//OXi8o5dAbNP/Ekudz4/AVZG8o0Jm1X5D0vbFBmjgfDY2Vnnd8sVAFvgD4a
 AH8l7Kt3hNrd2l7XCko5fXPYl+E1dbx6XK5KWGlEWmoMHF4JDWcOka4Hz1Y+sC6XN5wMQrMuWSm
 9n1Wa0owSBXmW1MbvnMKbsMSFWtd0LwnNpkoFIP+MOSUEvCLjffH5t+4g2BYJlqXH3rvHHWKdtM
 OmIsJtt/FbGkI3Fv4q1MzP3iMpcRsJ39/FmBaXE7QgtDIimVnARhP7hRHuRDUWyF3GOuBXuYhHL
 MXOnkTyaNNcoXiFuXvvSCo8EqnZ1TUnXzwhGhqac2rIqrz72YhLJwbjqgRPRVLvHDIaEISLpGmR
 WoSZ3gnfMWgzuzhIiaw==
X-Proofpoint-GUID: F9peKCYjB5fSySRgoskespn_74Gbr8he
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1de7a5 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=rYHPdDU4gqV2XzmVaxkA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: F9peKCYjB5fSySRgoskespn_74Gbr8he
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_163238_318047_B7347ABA 
X-CRM114-Status: GOOD (  22.53  )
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

On 12/8/2026 10:46 AM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> On the Xiaomi 13 Ultra (SM8550, WCN7850 on PCIe), the WCN7850
> hardware rfkill input reads as "radio off", as on the Microsoft
> Surface machines already in the table, so Wi-Fi stays hard-blocked
> and the interface cannot be brought up:
> 
>   phy0: wlan soft=0 hard=1
> 
> Add the board to the broken rfkill table.
> 
> Tested on the Xiaomi 13 Ultra with next-20261203 and the board device
> tree: without this change the interface is hard-blocked; with it the
> block is gone, and the interface scans and connects to an access
> point.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Zhongyuan Zhang <zhongyuan026@gmail.com>
> ---
> The board device tree (compatible "xiaomi,ishtar") was applied to the
> qcom tree by Bjorn (commit d8c28a57051b, "arm64: dts: qcom: Add Xiaomi
> 13 Ultra"):
> https://lore.kernel.org/r/20261204-upstream-ishtar-dts-v1-0-b11242304cd1@gmail.com
> 
> Tool use (Documentation/process/generated-content.rst): this one-line
> patch and its description were prepared with an AI coding assistant,
> Claude (claude-opus-5-5), credited in the Assisted-by: tag, which also
> ran the test on the phone. I reviewed the patch and take responsibility
> for it.

you are using outdated information since usage of Assisted-by is obsolete
since commit 1e035297ffda ("docs: remove Assisted-by references")

no need to repost for this -- I'll strip all LLM references from the actual
git commit text when I apply the patch.

> ---
>  drivers/net/wireless/ath/ath12k/core.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
> index 6e0bb1fecc09..bfc0edfc3257 100644
> --- a/drivers/net/wireless/ath/ath12k/core.c
> +++ b/drivers/net/wireless/ath/ath12k/core.c
> @@ -87,6 +87,7 @@ static const struct ath12k_core_broken_rfkill_table {
>  	{ ATH12K_HW_WCN7850_HW20, "microsoft,denali" },
>  	{ ATH12K_HW_WCN7850_HW20, "microsoft,romulus13" },
>  	{ ATH12K_HW_WCN7850_HW20, "microsoft,romulus15" },
> +	{ ATH12K_HW_WCN7850_HW20, "xiaomi,ishtar" },
>  	{ /* Sentinel */ }
>  };
>  
> 
> ---
> base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
> change-id: 20261204-upstream-ishtar-ath12k-7cd165c6fa95
> 
> Best regards,
> --  
> Zhongyuan Zhang <zhongyuan026@gmail.com>


