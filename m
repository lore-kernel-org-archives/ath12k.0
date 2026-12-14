Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EF9606AA1A
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 14:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jsd7XIHh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o4rYG31j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=COs9zQMy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GVFnZRza+F18JWt2nBxptObG5q0J32OGnVCGubGnMaE=; b=jsd7XIHhv/3R11
	QWrTaUKjHjxYZT6PhBDloggiqvTD4bWTNGEoALWrDbU5ZSIkVWYRsL45OJRg0IjMyiArVk4EsLkra
	UtSkUN3PHHjOO5ks0kuq6CkeXE82Nvv9I4Wij8wiGGRuMrfLdnvJwfx9znEfA+U8mSz4zEa9HjjlJ
	R27MP9TApBAWLEussMAfZC1crh1d97CaABfCpRX8UoOMRSW4xKh+XuojqMyfwg5T2D4KY2CFH2CzJ
	2XAKc2niSZpfQsUDIawX+A2sXw8h1IUMhGy8o2FUUf/fyxeo6xKwKs5fff1UvQbVO5rE+RXzAW81d
	CNKjVAggFZL9s67NB3oA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Mi-00000007suS-25yj;
	Mon, 14 Dec 2026 14:49:24 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Mf-00000007stM-0Agr
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 14:49:22 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk4rk2297944
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 14:49:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GVFnZRza+F18JWt2nBxptObG5q0J32OGnVCGubGnMaE=; b=o4rYG31jqecypOqy
	QaWeUi4LRzZFUAzj0OWSGCQzSVMG4gfFQtg20HmIokVuomWu470tWiFqOewqTnKx
	rpu1mXb2XxxGpq3S9v2u4YUoQtL+QBio2oA5TtG0F5GK9BxHwvG3yc87eETiL4vU
	ao27ZsoluAtEURKCDTjSwyJeU6eJv1zFZslAhB7BSgOZrM1diWT0oaFaiDD0cUXt
	ZtFNsQp47bKMipQjFl5Wvwe6McBywaxRJvwX3bXuhycH4U9Famr1aAGJM/f5wX37
	4hXrn7cmDhn3BfCWPhMPeKOQ/QQo9DhbPzOnL3Cz7955mKyBAlFXjXlqj55NRHG2
	KAI6/w==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu96rs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 14:49:20 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-139b62317d0so9891243c88.0
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 06:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797259759; x=1797864559; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GVFnZRza+F18JWt2nBxptObG5q0J32OGnVCGubGnMaE=;
        b=COs9zQMy++yJRlArp6oBKGFrkT4t7Ac/Q3h2RB+LzKc2HbFFyp9kfzVcdKNJTvDNGn
         LupcUnm8nQQJSpADUozBghaP9WA/3SBYZA0+s2KEtHIIUfzvsraFBwVmrSbr1w3HcMTo
         Fsi+aBFqDXph2P3S2QgOvXCfIX2qU5/CrmjOkkdWe4RLa8nqZM8ZRzBe4pEPyFzogcI9
         TLp74RTSIJRzt9RcqD5OIN63uT9tKHyi66p4U/bjS8scr85z0ERsodIYnWW91YQrze2t
         QmGCdlMz55T+seS7TjKnGx7gWrIvtrp5fDHAN4EjBbA0VFlvcfntBFCHCJRPHZOjq25L
         cPUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259759; x=1797864559;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GVFnZRza+F18JWt2nBxptObG5q0J32OGnVCGubGnMaE=;
        b=JNEWcGKzCxqmbSSsj6pqvcJGO0ZhuPzUlLu7wb7a3CQmerJ195N7I6v1Bge7Uobuii
         N/MfDC1WeDwcyDNKgTqAGXHfRF+CHfHsGlas+6rPHuHj4hTHgqCZlr8vT2XHiUErFkeN
         m7yQqV+fln7dmSAkzTjGn/YoA2H4/YoM8zuOVB8NNmKgwo/X5Vob9XgYfzv5ZSM1MT/h
         AvQK5/Nl8IJteBds/NZBjyFN2kIa5AtAGcE4EROBN2Ob1DlNawCWhoktPflQqV+ims4I
         6yM34Z1c/yojlyrFOpG3QswEYyqO0OpGK6N3fb4iZiv+wfSqNqa8mh3da0JyHDjlRIiY
         5cOA==
X-Forwarded-Encrypted: i=1; AL+hErGhG+7m8Rp3HCRraABC6V9hYx14H6WxHkrYGZ84AIa2+dnQPW/i7d59oW8WqUAJV2fXM/dSzVg=@lists.infradead.org
X-Gm-Message-State: APuU4Z90GqQukZLNDAc0FMj65Yp03uC0WYI7r68JI7Ip3FX5Ar2gGjMS
	cEX6PCRn4zV1FXL11gaCVDjD92GsfuCFeU7gRNwQxk+snjHoJ1df6bour8x3LOD0IfotKE45mg4
	gthi1wCWhDGFHoHk4dGOnrWiI6XcJ2Or15zRd0henRxX1HJ9ilyjqMcBLvhGOiXgG
X-Gm-Gg: AZFdTZc0vs5L8+zdeclnHFoiIUwecgFmZk5qPjrXZALZnORGHkgfPqZd7/Qiefjbzig
	JeLRTCJpOuOUbP62In067+0sPYBMOpPd1e3N+lVDX5KkM0GAxN69lfl99Mz5UUaok4CLAKuJo6O
	Mi7qfGfVsXCJzM3zKMCG47SKLIMsZgIPZq2jk/NIcV+NuJR0PnTJApKS8lq8VqYQ8Tcxz+CzA1m
	xzp/4mX4mh7/ZCGLfHGX6hz0toR05uyhJFiqFe6ODap6C4kiggjttBAiuRBP1Ie3zQraoxKNR4E
	veEiLiZoyNNnYyNOLV9jHIB8DS6GV22ca7SZwwxs2famoOHi1XwTSxD7q8YvfdA9jtY8Ot567Tb
	Sqw+EeDS4tdFnX/XdWii2nLX0HbHivCIF/0xUqSh9L0eVPSNbqzLgdZ8+TQf4CjL9yMxL+8uMd9
	0IburqQcYD0GU3n1UJAZrnjST9KSsjGriZnXALhQ==
X-Received: by 2002:a05:701b:4190:20b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b62529eab5mr5384746c88.14.1797259758937;
        Mon, 14 Dec 2026 06:49:18 -0800 (PST)
X-Received: by 2002:a05:701b:4190:20b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b62529eab5mr5384543c88.14.1797259753709;
        Mon, 14 Dec 2026 06:49:13 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm22813952c88.9.2026.12.14.06.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:49:13 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, Goran Sustek <gsustek@gmail.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
        Nazar Mokrynskyi <nazar@mokrynskyi.com>
In-Reply-To: <20261110002121.90167-1-gsustek@gmail.com>
References: <20261110002121.90167-1-gsustek@gmail.com>
Subject: Re: [PATCH ath-next v3 0/2] wifi: ath12k: accept what newer
 QCN9274 firmware requests at boot
Message-Id: <179725975271.517218.5663929056742720802.b4-ty@b4>
Date: Mon, 14 Dec 2026 06:49:12 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX+FvbspU5zX5C
 j9HcmkeY5vfG/VuOLU1BJZVcc8WBRObqbV6REGSlUF5kToAPovUUtJwtthfGfcT/v/3TZEv8hrC
 k1Nx26NDb1VKFNjvL301RdCjOLAUprW/BOWUxm/gbjckIiPWZwng+aPx9VsEXyx4YUkRXuKCzRO
 PTqTVMvHqHbqlFYDSwxwpHKmgi6lfpBGeKQERrfTJO502G9nc6CB4DTiarl0OqDPmhONmwE/lfx
 i8ACxXh0zAEFJqfIHmsv4KyHxYGuTyP/wRJbkvYMAdiILoJ209focWT1ZkjAzhAxrZR2XkVQo2s
 +RLhvy0eJOuvYS/x0SPT5QNaDt6eVTJhX1apBd5kl7YTqtq1XrkGISacBIuLIbNo0QOgcVvpCLy
 0J2ix4Om7CHMfDcZRB3MaQOSbTZpUU/1I3ou8zN4C4oHfm/Z6p5QsphEVa3hAjRVt8p+hVH2jkQ
 wWjyl8RkAoOvdOcXlCQ==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2001f0 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=NJ0bJ9J5PgJ0_RB5AcwA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: RygRxZgudI0pYoC5Z1kxyDJw22RINJuk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OCBTYWx0ZWRfX9SbkrbZTeoDx
 DrlJyS6dHNDuplnEo3VulhKpoSKr2KFi9I4YXu/6bpsN/EYdQzT2fDcwIH4W3SPc8nbq4Y+PxuQ
 OkhhDHBWsNPjuhvqSB6o2hNF2UcibnE=
X-Proofpoint-GUID: RygRxZgudI0pYoC5Z1kxyDJw22RINJuk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_064921_222615_6B1B476F 
X-CRM114-Status: GOOD (  10.30  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 10 Nov 2026 01:21:19 +0100, Goran Sustek wrote:
> QCN9274 firmware WLAN.WBE.1.6-01243 requests two things at boot that
> ath12k does not implement: a target memory segment of type 0xa (AFC)
> and direct buffer rings for module IDs 2 and 3. Neither is needed for
> operation. Today the first gets a wrong answer and the second aborts
> the parse of the service ready ext event.
> 
> Patch 1 answers every unsupported memory type with size 0. Patch 2
> skips unknown ring module IDs instead of failing the parse. Both keep
> a warning, so the gap between firmware and driver stays visible.
> 
> [...]

Applied, thanks!

[1/2] wifi: ath12k: report size 0 for unsupported target memory types
      commit: 824978e229de404073e5bed742c5c5cd6f387afc
[2/2] wifi: ath12k: skip unknown direct buffer ring module IDs
      commit: 17a772fb6ab72d983f92542bc5d524a38de06153

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


