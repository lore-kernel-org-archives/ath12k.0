Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A797A606A327
	for <ath12k@archiver.kernel.org>; Tue, 15 Dec 2026 06:45:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DFs7xvOB;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jgo4Ot/u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DldpfSSK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B5ikFx/501xABvYjx6ya8RnMsLlTq5NbGoREpr0WZPk=; b=DFs7xvOBSJ750m
	ID2EIzTLEbRWIJ1G2EwkjKLTknMFfsG+nq8++MFd0OBwrJq5NZH6V2d9QNIiCw6MUs4HLOVeUKhdT
	iXs7Nl1isiS8I+xgN87oAUWJFEv0Qjny4uW9/2eW4mfmL42Zdi9t145LTOXo1LW8Cy+X4l8LPbpLa
	g+X0QoAhtj9+YA1jeusQrSYmyviEBxHF15BR9v8g74wQpJZiBppJlvPRWvfcTYp3exNPDtAalFV50
	RNQx2HYWLZ7dudv7p11c+NVBEVNy3349ozZZoP5UqCNUa/9CXkt2GWacs69iWw60wJbp9Qd9O3oyx
	Fm90zZSYjyIRV5oBIdZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMHr-00000009k71-2n6s;
	Tue, 15 Dec 2026 06:45:23 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMHp-00000009k6h-3mB4
	for ath12k@lists.infradead.org;
	Tue, 15 Dec 2026 06:45:23 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53OCS144938
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 06:45:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B5ikFx/501xABvYjx6ya8RnMsLlTq5NbGoREpr0WZPk=; b=jgo4Ot/uw1BsS2TU
	VCY4iTpR3CmCrCdrTw/leV/+DcCuaxdzVQC14gvlmUks6IsYXsMjH0XCVZT6zZt/
	ES31f+sK7rniMPcs8VKcyoNDv/Hy0Mb25ycMtQMSz0iCJeYYpPaPCvoDTWKl1aD/
	vC9Jh3A4dhWz4uYmx43OdAn9qdLg9e5kUDXvCskj3d7YiwY4BfKtST1I2/vs1XVd
	TUirECeizKzb7OHuDjZBhzDJi22Uj0L7mU87IkyxN5L2otv4ltFhidnn9L3fKml0
	m8OnTYbXTaxAiYhzk/ZzIjszaBCgPo9E+cTF0Gl624dQ1JH+xNzdKLCzLyxEf8ov
	H9dprw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgatj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 06:45:20 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so328723a12.3
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 22:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797317120; x=1797921920; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B5ikFx/501xABvYjx6ya8RnMsLlTq5NbGoREpr0WZPk=;
        b=DldpfSSKiZDR2kMY9+YyZzlYxp3akjrtJoWKj6WHwCfFNqz7XSourl98Qrz4oChRC9
         MxxiXzdxF5blRCS9BKBHb10T+HvTzXR+LWKYsBePfaql0lF4sHDh02c8dnu5Vbk6BTZJ
         76SrKtJeab5AzJt6obj24uts1wnuS7XhhKpxNxG6URNpIrHpteOX+TpVu1jhYAsVAKsO
         /GlLfpWolDd3uQzFzElPjg0p5VgJqkwLPY69rB9QVs1aXq1IgGzFDaPufZ+UEc9/U+45
         kVFqJpobibnan8Phm1W0d72PlFcndSUtlkB00/ogwmVBhAvPtrmdTY5hxTbeA5OW/RYQ
         7wzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797317120; x=1797921920;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B5ikFx/501xABvYjx6ya8RnMsLlTq5NbGoREpr0WZPk=;
        b=sWIqouNVuHwf2lY4hvGEMM/IJsSjzzko7vWwbVYoAPyEeOf4hs5NchZH63d7q+eXmD
         bi2LH0xUkRqwiyr8I4v9xCQRSnuwtLlFAL4htAOYjzRXLR1Z/5uwo2kfODQJ50E+Gvh/
         UB0BwDUtq21nd5gReLVJSPJJm6PtDQW7zGHcCwAngrQNJFqS/9Wf3/HL9XzAeH3OOb0h
         qDlHQBAKz55gnMfpt5M2nTXuvdcP7m99kU4qTjIhM43BGS5lBxPw4wLesPy3OcNSzaqv
         vA1xpnsPo0uRHw550VEblED/xc4l8NWaYtQXKBYzVZt+0qAH+90CTZMRMeXqWxHUP6JD
         ljqA==
X-Forwarded-Encrypted: i=1; AL+hErEVQrWIf9obtY2kR3MPmNId0twcOsFmjCCqd/YlFqdy/fC/8gGiocmOMpqkbjD0HspK/UTBgnI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEWImeO3b6X+cihibzUQD0KqilXpjH1Aiu40l5czmgxpQLZQ4+D
	WMX//Al76lz/d+/Qb/m1Fm/D9Yhsx5X0f0pkyvtZ+ZmSmefFWqDNUIG0T4mlWXv1eybQ6wJgcat
	JKYQQhM8qfBbmTOUXyVLCNPh8/ATEUf1FBeflQWHWjMHW/FdC5cgY5Lv/INq9nxP1
X-Gm-Gg: AZFdTZeHaot2jhd1/EMBFbLs8ggsvcKlwTPLO4OkngCopcE806YaG8VUf1EdRUMHk+J
	cbNVGWc4hiC+BBrZNE1BEuw0TCv6sYYz112yHTccOWarTdqhiMaBaw20z3bDU+MweiY8YYBX/OS
	8XxFFvxbhgfiqO8LmMdTppTUFz5Sb5dUA7bWy8wwEn1FmtQJiOqH47NjJ7lhpUV+5qdq1/rfgv6
	PaVrwZdIMuvnKT2nit3keQsQtC1C00AGmm7QbM3uzXs6723oEX59annFfUmRR8wUR1ij6BgnPtL
	8ptTJ2UxBaHcH88/k2DlLNyZEx0CQZ6pkEzIwjXIHGklQWjND2eFEN98yUN11cCb/f+HqfG1+0q
	AMiubZW3T13Lhln/2A40IvniOlMcAUQ6ebN9xeZAUUFpjJmmqQWzoNgFjNaOFV1DNkmtdJdqe+d
	kIF+RTY5zX7O2gu+3yIho3SZlVrKfJnRSV
X-Received: by 2002:a17:90b:4ac3:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b8ea012d71mr7831671a91.45.1797317119914;
        Mon, 14 Dec 2026 22:45:19 -0800 (PST)
X-Received: by 2002:a17:90b:4ac3:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b8ea012d71mr7831658a91.45.1797317119449;
        Mon, 14 Dec 2026 22:45:19 -0800 (PST)
Received: from [10.133.33.72] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8ac8sm909390b3a.23.2026.12.14.22.45.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 22:45:19 -0800 (PST)
Message-ID: <252aee02-ae1c-4a47-a18a-58aff088adc9@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:45:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid direct reference with
 ath12k_ar_to_hw()
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: sEisZT7MGORqjL-3HkIuIN3-DpTYL6BD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNiBTYWx0ZWRfX14Ja6Quax+zF
 gpXUpobZLmjbZrk72oxSV53k9d+Mb3SHjO57ssMk/u4g1dSHJoiiLqppuxCtIUB/8cn7i3Xqtyf
 d+Wtue/8tWhqobuy3IpNuz8svkc6sKiGOwEmDY0Sstj0eHmB3dy/rrL9f4XJGIt58dfYybuqg4w
 u7zGJs4ODb50CH+SnTzkm6aeX8a8oxHDt/4Nar0izGJEp1OYBa+XwSsoSOHWMBsBMcKLQoszEA9
 JMQkfKJV9iOi+djif1Sh2PlAWi/fhLW/bfVsPyckbME9t6bQiUDOi9fB9p0euoTN0roJ3+BxeTc
 VeQi+nzy4Gs9Ndbz41zg2aE24TJCdRu4tmppA3keuQrA41Xs/eeyi3k7fUWmj6pNTgb0zixjZpB
 N7u70VNjBoEcwuQQIIA+aeU1CeOuZAKVnffadmiF8oE1y3wswpBmblHB31k0DHn9ldoJE3NFe1k
 ISOuN7RxWV58rheW6Ng==
X-Proofpoint-ORIG-GUID: sEisZT7MGORqjL-3HkIuIN3-DpTYL6BD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNiBTYWx0ZWRfX4Jz9SrppnEme
 HnjPcWMd1W6GR3SalNmCuWcZu1wWfxpVsP2V+zmMn9FBuopE14j8OeTj+8X1OZ9I6E+U+Z2trHy
 Y38G1msAFOJdtbahQY/Cmq+0UN/85LE=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20e200 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=OZc-PO7mriSotr2SygwA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_224522_068617_A081FD4E 
X-CRM114-Status: UNSURE (   5.97  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/12/2026 11:19 AM, Karthikeyan Periyasamy wrote:
> Currently, the ieee80211_hw object (hw) is accessed with multiple direct
> references from the ath12k radio object (ar). Use the existing
> ath12k_ar_to_hw() helper to avoid these multiple direct references.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>


