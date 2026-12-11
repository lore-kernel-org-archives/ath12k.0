Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806B0606A31D
	for <ath12k@archiver.kernel.org>; Fri, 11 Dec 2026 00:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y+8WjQH6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jPdf4JVB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NBsfaHyZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YARicz2BVb7xMVGFam6KGA2TugizdOoch3lfsANIMPU=; b=y+8WjQH6iBh36w
	SmvU8unvaVHwlnkXO4hfVRVZnNx9UzuZWU87fSiqkuzl3ZZzTU3IY4+p9e8S3dF1nRSRCSsTvLTf1
	pVwnn89Yhwapbj3UM1ocTvzEzQoaBEYsqVr2KcXjiPOoArbPLcqLL54rrSGaGIkd0scBC9LetIwpC
	3SYc7LFQQJTSiAfnm9SF60S/YyAsIktfWgamOSwYjVe68uXkMt33FhgDpmtHX+CCERNAVEYu05BtP
	TZhK6bMBWGpu4sZSyYjdQO5v2Pq8sAzqWh/xlYk/mmX8qQc+QeiyrzQMzv1D6aeUcJZyZKhhPM9u/
	njBB82l2K/f253QmmWBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xboAd-0000000GuDy-0VSh;
	Fri, 11 Dec 2026 00:07:31 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xboAa-0000000GuCv-06ql
	for ath12k@lists.infradead.org;
	Fri, 11 Dec 2026 00:07:29 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAJkCcW1778365
	for <ath12k@lists.infradead.org>; Fri, 11 Dec 2026 00:07:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YARicz2BVb7xMVGFam6KGA2TugizdOoch3lfsANIMPU=; b=jPdf4JVBX7lwQwrh
	0OXFs7hKOmLP+XaceGpuB/OSNcPtObdaEHG+2n+XzG2gLYC/brYQBHVi77a0M3ph
	gx816rtRC0o4PBj67ljmYWqTv97r6kpRSMX+4T4Lzvgw9VeXQnt0sMiUnVygd7Zs
	70Zn1o6X5hj1rFY1KH4Re6nc0ApCazuC8lsEXjujaVAeIICV2+Ado73kXS76uyfG
	mbu+Cn2LPdFAuLYtIp+qerAmorwrKv8Iq8Sl5aZbdSyfoYQmcLbSIUBDTr8KjC62
	ni0kKtVwDo5Th3UCyc2dIghLe7vCjJ8UxIQPbKjgJ5ZUINMn6NNMC6r/AI2S1e86
	aTrFGQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hd8uub-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 11 Dec 2026 00:07:27 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so273717a12.1
        for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 16:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796947646; x=1797552446; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YARicz2BVb7xMVGFam6KGA2TugizdOoch3lfsANIMPU=;
        b=NBsfaHyZthdCyB+/08fRZvSNMHfsgdy8iZB9h8MumL9xhfhJEKQ4ZESOUfAaq3cqYs
         ZNNSBG9Y/CxNWhiI7v7daDP0JIofPE7N2yZM51a78sf0uK1g4FcVgeHnmGu7sA03y9+u
         4Js2MpT3UZr15B9CTxdKBolp5pI828ohayZ7IcVBb1RiX1oRQiaBZbVXXXlDOK8mWKfs
         e+G1t78U1y8DER/ziV+uOIylqrEZoh2jJTbcx6TWT1XJaPeqa82VKpu0vD5cldFGW2QN
         OBJWdmemj0EM61wAdJNeK0SSJTxBj6yyE+yy7Cvj0DdHaP4eeM7Crm04NIZqUpBeTsJY
         TWdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947646; x=1797552446;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YARicz2BVb7xMVGFam6KGA2TugizdOoch3lfsANIMPU=;
        b=z2/Coulpmytw9dOuVl+jGEH+g4qquP5IyXRrMHn94HfcyoxrFZthIcKeoz5Wfy0JID
         b4K+gbGoKe6a4Gebz2RUeNOxz5tWBU4mw8YOCZ54f63E9CyqqfNznSi1d6BE9mLZZCKg
         SJHTFn7GUqqfkeKOxX+nKPnMD6vGV2Te3vYIZHwbRnzCcYPX+0KsdCXZ9o5bpOeBk32c
         Ia3TtRIP8RAgjD9KzdL7geJjnBIRr2dm/na+ct1EOtZLlsxBWE0grpEYvSwSulDSKA50
         tsR0MHO3IS53sckJ1FxtqaiEcrGy+vyin4Wx8FlV1sDWDICfaOhs5IDx0x5iNAbtQNp8
         5JRw==
X-Gm-Message-State: AB4q+uFufG7mdnPxM+h2Xcp8r1zeghTsytWbyfjSrHLoepA9IfCQfC9f
	7Ao+aUJlHJ/O2/mzd1U1VwiLunarnRKVtsYkpcagSf5PDZ8a89DCQg8yodtwHephouoc/gRVs+k
	naDrqlnbxwuwDqb684VpJs9ORu+JUUmsFBztw7eYxNt0agPMkrZtg3x2/QG9kYv/i
X-Gm-Gg: AZFdTZfh7MEECtm0cVzXdYtrw7CbSmJz4q1bwnptnYA5TWk1/z9W7kkC/MIlGJDefMe
	aMBhmuceVqwziRNq5tsXs6CVPCvkfHlpgBPLmELYbjLgBEye8U4BW3DjN+Gs0uKmC49eNtZKcA3
	cUUWiLVKbbnzmFPJa0bMuWvOvUYTL5kHZhYvFMtY46hDRGoF1vVbDO5bEjtQahVQxidlS2OdfGr
	7/7g7eAOd7ypm9as5RXo1N/rlWy37kEUl7bhgGKah8fAovTGvvGZiGIOZrJsvbF3PE+JYhWQ4F3
	euMLdzXY5fhO80jf0XOa5aOGwa283kR+XDBLP05JQcs0eilfdILrG+ZSyA3X/vroHmPBuzo5PFu
	72IJbYC1Wgkye6M3rJB8PUS1kpMi3nzQR19ap2eKOkAyKNTe9tKDDbYkVjJUFuHR4N3ZWMSCuZ4
	Qg1CSSogA5Jty67vvDQNLQLV5dhfE=
X-Received: by 2002:a17:903:1a84:b0:2e2:dfb8:818a with SMTP id d9443c01a7336-2f47bb23591mr8403335ad.62.1796947646059;
        Thu, 10 Dec 2026 16:07:26 -0800 (PST)
X-Received: by 2002:a17:903:1a84:b0:2e2:dfb8:818a with SMTP id d9443c01a7336-2f47bb23591mr8403125ad.62.1796947645492;
        Thu, 10 Dec 2026 16:07:25 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99247bsm3103805ad.40.2026.12.10.16.07.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:07:24 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: ath12k@lists.infradead.org,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
In-Reply-To: <20261210005456.719612-1-prasad.kumpatla@oss.qualcomm.com>
References: <20261210005456.719612-1-prasad.kumpatla@oss.qualcomm.com>
Subject: Re: [PATCH] .mailmap: update email address for Prasad Kumpatla
Message-Id: <179694764443.3313214.13106469759830681511.b4-ty@b4>
Date: Thu, 10 Dec 2026 16:07:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: 9uA9eR0a-TPjuxI_0yN0nITLguB2zpZF
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1b3ebf cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=lDO2hRPSAWEmaTUtm24A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: 9uA9eR0a-TPjuxI_0yN0nITLguB2zpZF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfXyG5MWlzWxhqq
 J6BqqO2f70dtF7HAqORrXDG8J/XbdWpGyTeW/UYVIG1HCL250pct8C3kLf4PE2fCmF4AwNUDO0N
 pM9rL6zsge2I0NZZDE6V8UdX3V/1L6bhChYBhrFzDfegJ6Q4ctUl0vydLLaDQMFtTykuGI8yuBt
 Hd1+Vgp9dc+J7LtYMr2tQfNEcXnztO7v3zVS3ejYaz20AYeI5zHmPUVW5uJurBwF01IfaWPqWdb
 78qZ3Y0pIvqI3Ix4sJjdxJ3vINs1NpJ2b9sVvnIeRxBE0PfkgvixO0JDWb63MiEfrV2yYAoiwcp
 BNMJUII/OmoGxJMbJNOVxE2TQ8oFmMmYg2YGZNTgrrn5CEBNwzvOR68M97sOGmi1ONRK4o7y0wK
 O283OMnerMTHMWcU0Wn4CI4TLfimPCqsPraHeWMcAUGZsTaPPCemnnvnyQqmbNIYSKKE2w8ZD5s
 enO9CCAvlNXzbZby+hA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX6HAeYP66zKmu
 4xFFD7NbI3BZ9v7aVroryOj/6+5mPOQbMbDnKCnJc9U5E90/5wl/CPp2qVS/DUFACyogmhD7SNk
 dotqgH2crGX8C8NWSlCieHreQCRrE5g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_160728_187843_F281A0A9 
X-CRM114-Status: UNSURE (   5.99  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 06:24:56 +0530, Prasad Kumpatla wrote:
> Map past iterations of my e-mail addresses to the current one.

Applied, thanks!

[1/1] .mailmap: update email address for Prasad Kumpatla
      commit: 245fd8f69a86b1d364c96b2ab60d67d9857651bd

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


