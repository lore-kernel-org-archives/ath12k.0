Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F917606A685
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 15:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eX7LcfwK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KEyuGCNt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VyOJMSNi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M7ZbwilgIdkWJaw6daadLy6LzyDh+cMDnYeqFAsKp7o=; b=eX7LcfwKbpBRIE
	MDIIyX2zbz28CjhOpQTvwDx7dhlDi+MCJby0Jjx2W9l+T+NlqBVwkp/oI1FgRRZ8BbVSchZGMi3od
	rx2dvCc4lGH+XEQNDFqc7xGeXSMCJi+HZeiJPr7m7v6cnUHbJLMIgRlfx4ZKpk1xH/6PyoydYX6ZQ
	Z1GulFAcqq4lKLDLKeki9Vp/PUgVxTnCoBpXF34QbeJ87leOkawLxpb68g6Xd/ikIv/Rnl24BRFYO
	PTAxxFnVWWWevK2MZBMLCcAtU1W+3ZW3OGB9XXBj/WwY15DBMsLtvWtO/kU4kSZ4kRC8qwBYQCLQs
	ExkTJelSVg0aQTpg/Gpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaMb-000000031C5-2jM6;
	Fri, 18 Dec 2026 15:59:21 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaMX-000000031Aq-0sIg
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 15:59:20 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu1Dn755640
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 15:59:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M7ZbwilgIdkWJaw6daadLy6LzyDh+cMDnYeqFAsKp7o=; b=KEyuGCNtvSv4zj6V
	hpRDDsGdyy8uR3SqyWO9AMMBU/QnE/2Y0476cxe/xnCpFswQBYAfD+YQFBCdKJ8j
	mAIgTRkTKdPBN5HO9vRoYoqMVSDMuYTn9TQADkE4/1+4MQ/iXwDxtnCczVMQMp1w
	dFmy6TJx528LEue6sNY2xJsVfksNB9zX18ZISByrhZeVZdHzF1of1rGf/ld7gW6+
	DSKNG3+NICZo95AubVmZibPF7B90C8iMpbl+sdnqU5FWHtivUC4cmX7GPPstbr4T
	yK7oDCe7OOGrCUBzXOmS2OKx0BooDSvHDkMu6AmRPsBaHClaDmD7p1qakLJtc9tq
	xveB9A==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0qp0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 15:59:15 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so2744090eec.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 07:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797609554; x=1798214354; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M7ZbwilgIdkWJaw6daadLy6LzyDh+cMDnYeqFAsKp7o=;
        b=VyOJMSNi6gTUFvC43fpZQ+VdMu0+HMHD4dqPOWwShM7ZFFGMOZVTzghzkyk+4p4P1Q
         al/o3S8EVi2ErF7Yi3XLxJHSKZFceNmQJZfNEUK1SY3DqQk+e14mYmu6Fa1Rv6vLgKLI
         EcfM/g4CnKoQLjXuttaZIS+ofIeG33M4VREEUkExppnIjklGuOW+dTHNorRDoCTAsr6a
         g/w52/6D0n/TGnbkr9Uv7wVu2rTs83IS8mpldz8JrJhHD/Mvn7EgLtKANQgtbPUBh8BL
         scB4VKHvov3r4kF6l8pOLZLIesJ++3zC5DKfEXaN9Qm90BTzVkcAGq7mnKVx6nO4VKjD
         bKRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609554; x=1798214354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M7ZbwilgIdkWJaw6daadLy6LzyDh+cMDnYeqFAsKp7o=;
        b=wtwYDpyp0cXIWF2yKPoIdzJW+38/hJFuemKp+oOF+mTG7sKp1dFrUAAcafGJ4I0e8H
         z7zW0sTrmi22XIj2r2Y6HJIhCF1Dvci/K2SPTvNJvEgU+0WXtnec3NGr7nf2lKcEkuSj
         fsNfnIEB3VB1BAY/FgYCXDvYcYVDOxl/6E92tecCIwVP9NyneIzg8acXYpK8qcKrrKjQ
         1/FmxKqiN7dV3sc5We10ESsRFFKWcckHbqTRs11emi/LtDb1HF06FvKnawm9yVuHtTWr
         BtaIhG3xJtTmI3XgPcDwUyzNXcfratR5aWAOSrv9+qoDdcY7DhseQclr+ARGAhuTN76F
         DxKQ==
X-Forwarded-Encrypted: i=1; AL+hErGuTTPgv9Gmti9qbqOBjzPjQwVmZjq9VvtdsyRigihRG3GZ4E7tXhuZc35rn/uZeqi4oL+d6KU=@lists.infradead.org
X-Gm-Message-State: AB4q+uH2bpurE0BW9fWWfRMP09JDytRxCeWDbbnv7WSVMBeoYYpCJkYV
	NG8qLfNTPIF9Zl4CuHLVDRh7CCsaO240gCfHT2VebhKkvWdkZasskeFJ1rEbQsFm43nrOUlI0gD
	x5KZC0jRF4kPMxutOEfQ7czmmZSZtHHxsmg1qEjh1oLN24tofpt3ju1aiiU1GlbKAknwxRMWJ
X-Gm-Gg: AZFdTZdSP2uMjFhXFEqxTpfIq40DmdNsfusma2XgHinA0Y9NuTgevxC94YrgSwnj33u
	wf/W3gimnQKBIUgcTmU5Da4cE5RQsdH1an945E/5El3aUSKoM1cAYZxbis3fQbL5JAdiG6wM0YW
	FFhGcE+vx6Di2oo+xPSYZ7A53VVqw3zetQxw3vMyeUYg0/UUNBnDJ1FbBOeYdmoPgqwghLcnXKt
	VKT3saQBavezyahebhiNgsIJGBcBmVVh1fwlR9DiB92UMx7J3lD1aJphUNFYGdQyoPeEfdWPueb
	JChaB5MabGzLhO6jP2tcSw/Na9aLgP8VUqRGHZxXCDBM2kWtHAbV7vR8YHhl8EOYR1nypDSCQnt
	VNF1eDbLFORFLAybHV1l+wCSHbQ/ORq3P21ggqX+FVTodhwcOIjHT0iO8DwkfJaO7W9lZRoFqTR
	runngCaqR9BkmRaFBddJMMIBK0KovUDjiFUktxbDU=
X-Received: by 2002:a05:7300:f60b:b0:389:f672:a6af with SMTP id 5a478bee46e88-38a726a8166mr7034377eec.25.1797609554422;
        Fri, 18 Dec 2026 07:59:14 -0800 (PST)
X-Received: by 2002:a05:7300:f60b:b0:389:f672:a6af with SMTP id 5a478bee46e88-38a726a8166mr7034341eec.25.1797609553769;
        Fri, 18 Dec 2026 07:59:13 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm29546029eec.5.2026.12.18.07.59.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:59:13 -0800 (PST)
Message-ID: <a1537b4f-3a53-488c-aab9-79aa73dda595@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 07:59:12 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next 01/15] wifi: ath12k: pair DP MLO initialization
 with teardown
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
 <20261218113907.2492733-2-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261218113907.2492733-2-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b255853 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=MxQ3LWT2z68HZqQHMGkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: KWQ5dFFJuHWzoQ5CmePKmUlFvtqYmGuw
X-Proofpoint-ORIG-GUID: KWQ5dFFJuHWzoQ5CmePKmUlFvtqYmGuw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX3Vn5t1ZYmBXJ
 xo2TUOd1XXI6Cw5BuuVrzWqj/aijyZu5l3oSrAopCHhhge4bvCBBxjZc+dTCXXw7F7/25FKo/eN
 MIMrOdJSIQQPMoJdUbnIU+6PjX7IC4SC+QQnmxr3HVA4cSo1dyLbOiuYh+w9Db2fbpYkHvCPGTo
 uHfY9i+PHqG/y1R4X7gI1Hyi/8sp2ffR1bP9L16B8yOvLLrwKpwmta98+vD+WxlFhQVw/OiZZAp
 DpcGDUETETwvBeCqOiX+64y7ZHfW84wNxfbadSEcJVeUjmp4/jW0xbrwEqB5QrRqR4H+2Dbxv5j
 R37eAX6JuQH1DP6wCRNCz0VFWb+onhrIyugEvpQfH3+cKGX3M8RDOmd/R/VVnERKxL77oqkN6ax
 uNav1FKEAA3w8Bcpw/VQKGtxuhycvLqILjsv77+5dZyR6PXBbYOJ9ESLeJ3mXemIhzraQjXVEwj
 jgkJoA+V2+zK9SZ74HQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfXzHkDcmkVvsEU
 JkT6XHcFDUNIVvoUv90Zgu1RZefYBIdEb0vDU3zumfcTYe/X91AoDxdaSTXy54cD+w7Y6MOBHJs
 0lbd0tqsH7KS2YHZHSQtBpMPf2dUFWk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_075917_253424_D762119E 
X-CRM114-Status: UNSURE (   8.83  )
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/2026 3:38 AM, P Praneesh wrote:
> +static void ath12k_core_dp_mlo_deinit(struct ath12k_hw_group *ag)
> +{
> +	struct ath12k_base *ab;
> +	int i;
> +
> +	lockdep_assert_held(&ag->mutex);
> +
> +	for (i = ag->num_devices - 1; i >= 0; i--) {
> +		ab = ag->ab[i];

My review agent has a concern:
core.c ath12k_core_dp_mlo_deinit() dereferences ag->ab[i] with no NULL guard

ath12k_ab_to_dp() is literally return ab->dp; (core.h:1494) — a NULL ab is an
immediate deref. That ag->ab[i] can be NULL is proven by the siblings in the
same hw_group_start() call path: ath12k_core_send_cumac_config() guards if
(!cab) continue; and ath12k_core_hw_group_stop() / the device-setup loop both
guard if (!ab) continue;.

If valid, my agent believes:
ath12k_core_dp_mlo_init() (core.c:1156) has the identical unguarded
ath12k_ab_to_dp(ag->ab[i]) deref. The fix should add if (!ab) continue; to
both functions.

> +
> +		ath12k_dp_arch_mlo_deinit(ath12k_ab_to_dp(ab));
> +	}
> +}
> +

