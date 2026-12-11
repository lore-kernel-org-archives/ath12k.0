Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524E3606A33B
	for <ath12k@archiver.kernel.org>; Fri, 11 Dec 2026 08:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3V8l5R2P;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bDAQ1n0p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMbp1k/l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7cyH9Sr8qqvA786DC4O2FpjvwIhAihQPSxzaKsYOxww=; b=3V8l5R2PZoQVpu
	GINxsdhMxnT9FGhZ91a/wD4aM22qNhRIkpPCpzKs4+ekuCmJwIp6ycn/z/7u7GK91ZIUyvxPnlEgA
	lMTXd11rVKb7ZuIYgC0FX54UMefAqcgN6E6B02BCElWLaE28x9w0AI48Rj0vZF2KeW6bV8IJw9qkS
	ma79wW+svAyi6Zo3mUUa7bPCaZ4Gg3JTZpGuHSY45rkkzSojPL0r+S2Nz4lUurTnfAas2wKm2CFPR
	QaBSHm0Xt9dw23Og9CFE5KDDZCTlhjBLehilJILJzFrHMeEk/l5NsSt8Cvo1CyZBRGgjoWQgI73+E
	t445ztWfADc5OUPg+L9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbw0W-000000004LO-0yr2;
	Fri, 11 Dec 2026 08:29:36 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbw0T-000000004Ko-1utJ
	for ath12k@lists.infradead.org;
	Fri, 11 Dec 2026 08:29:35 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6M96P1148079
	for <ath12k@lists.infradead.org>; Fri, 11 Dec 2026 08:29:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7cyH9Sr8qqvA786DC4O2FpjvwIhAihQPSxzaKsYOxww=; b=bDAQ1n0pUhxJWCLg
	9JotLoyKf0TfP5LqKTbNUz1RgYeEQzhrBzKovXk3UJudcP7MVlmB1GJey5OpXhnm
	/5K3xfPfCIAsrSJ0wRr94xRhmnvwTTPiiBkBOrUbyLo/rxu3d7hWznYQ/7w3Ga8E
	q8l5wYYht14BEBth9190U0NxIAjXDIXCbMunuyT7ho2YoycMtEhIJhTaALkpW+U8
	n4tpM7vNZjCZ8TkD8dvrb3cd9pLojinTSNg0DfGj40TXgqY8w4TGb/qo1E4yAA+p
	Ojvar/BhAqOUMqYX7mcjOa2BFYxZBk5jUOHYexhFq/MCthhZxw8Sh3LVscdPNjS3
	YS6iDQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgdqn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 11 Dec 2026 08:29:32 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921dfb7ca12so12799356d6.1
        for <ath12k@lists.infradead.org>; Fri, 11 Dec 2026 00:29:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796977772; cv=none;
        d=google.com; s=arc-20260327;
        b=HgzVuR5PLVDj4ztY6AsbfWjHdU7IcckV9tEhurJe1gnKMU6nXj7+2kXe8ZwKf9HIFS
         7CAjm7a2J7/tRcO7E9h7CUhtHUmF9t3X07NQ5pXzf9fVUcNQDFPUtILltt7aN8nLtVgi
         kZAiaMbhXhRDS3oHdbI3SW6eolJodv3jdq3hi3/c1b11zSSMj5cYJpeaT2c6ZI5fRJh7
         NfzgRnov4hM5oZI8KVDpQuI7/dq6gmgYw7XZ8CwaYOcjpzoYHzeOh3in7q/B/KJr9v2d
         JFk8TpcCmY4kGKFr2/wj3eyuVKtxP0gFiNDhRWl1pQMrs+6ZWh2xscePX/FYq+t3GoMZ
         occA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7cyH9Sr8qqvA786DC4O2FpjvwIhAihQPSxzaKsYOxww=;
        fh=6+vCB8d3INcldmP7eMoLvVSwdgQ60QHUqR4cE4BM9cU=;
        b=IHHJZnRz/b78DReetTir8bIQGlWT5Tu6t5dgCRP5JRtKrRD75/6euboX3OAQ3bdSF6
         Lfv2A+sUSODM+xmdNYpb0JVdlvmFKNeXNhDCkajPRK2SC0hwat/SgaCDsOsdIxHDfMdv
         41qqo5bRTMVtkzExb7Sguwe1shf4hTp2B77xqhj07DKdnJNPmfLaZ+Sqg5AavryavMaK
         brlAqDmMrrsLDCv5UNzjuC92NQzqURSygpSnkOzf7lkvvKZuMqtu2J/4BRclh0CvK5EU
         0utYg64CeKxEQBX7+MxO7MdHlLGDT/h3Yc3TGe/2txe0b79OHJa+KEtXMS4IZJcZxWlS
         CIsw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796977772; x=1797582572; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7cyH9Sr8qqvA786DC4O2FpjvwIhAihQPSxzaKsYOxww=;
        b=WMbp1k/lyntU5xyd+7Ix4ixONXuhImJDZ87icBzQYhqyWGLwQdM1W2XaD+ytn9kAQ2
         fmhd72dq3MXKjCizc2u0oAbEaVqOMF0WSHXsHluoiHiUriIw+fYUYIKfWRATLEATjI1X
         5NMPsjXyMJIuZdjQ4tzOS22xIuIgVMlDaI7vVqJFROSpDfcWyGG1KqEJCuG8s091xJ8a
         d5ZuOvKuGwD3V48dPFnOmJWbkiiuzrhAizYHNtXd5qMMfDJggNK2gJSwCOtqdQpFHMt+
         CUmsTVK6loQUUtQSb5jFJiMl/V0+3gWFhoaHklRzG6mEsWlzzeXcYsRgLnNv57Gqb1YW
         0g7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977772; x=1797582572;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7cyH9Sr8qqvA786DC4O2FpjvwIhAihQPSxzaKsYOxww=;
        b=XzaOQSFK/UlnU+GQh7K08igKrayyW2i02xACuEc8NQIWZpQwCqKCR+/0CzycXtGf6G
         QfRHMdGs+yVp8IR8ZJzy7Z7dMyXSOMmI5BSEi1thqgCysrO0NlCvZO2ftVB+2r3thvdd
         +KpMbN9zVcJFme8BaLsFlUsdtyG5jxX8Y1X8m50vr0568NhDA+nPfbR1I9YdO0z5MJ99
         Ucs6ADGYH4KFXhmJAZFbF9f1L1Wo7CdWFoqcPpggwSL/z4nHpiGbkXCu+eYp1OdM1LE5
         mIL/TJ9QuTWD07J7LoLq5YLudHXxLkO3h1WQXm2txqWw5+tgvCViSBBNYc+MoXEE0cBF
         15Ng==
X-Forwarded-Encrypted: i=1; AL+hErEqQT6EBsUOQ6XwuwgaGiCORyLSWO1uc3PNpzqrY6CDnc2TCbVYaSXZMDu4Q2R//BqdMShtQMk=@lists.infradead.org
X-Gm-Message-State: AB4q+uHq7EsrQ8ri51ymPxgQljg2fD6i5UtmERB26Mziakr6YtQPg2WP
	+s5AsKgjJteZSwqUuXnfT0BvasO68NIY8Qafv8Lb3bylFbSpjYLwRfrtCD4Xh1WhaYWzIpJNqeq
	YwI98UV3gOU8ngjkgkABErgKSl6gmOtGT27alplRxl1Fwa9KbjHZ5gfiCUL/aTKPxG4CPnuaue7
	N/DTZ++uL0B81iWzCTXIPldP335w6D2bIxU+UTmXo=
X-Gm-Gg: AZFdTZcvOAkMxz5s5LrfxolLhL1fwrbKo/hslPjpzHIkJFbR/0e1G9Af2FAaWt3KsAY
	9KiGF+PqazAin47ZbC1RLW+wYE7gpcmv2oYAeYyTbYnuPgvHarHRNPtSUFghyfalHWCfum9lriP
	ZTfXoIkFDwc3oOmIaa2CVAxXzSpEa3ddRuuutbgELMD/NrwREQOgCqTsX8b0BYFDkVgKBb4Mlep
	ct4TVZ9k3KhmYLW+0L0UxaSRer2P0si4+sDSNOVlocxSTzTYQTeta4cJ0Gv7CcaOyFL92PtF+Lx
	R6aAuX/9RQ==
X-Received: by 2002:ad4:5f0f:0:b0:91e:b546:7b4e with SMTP id 6a1803df08f44-923e49d2202mr22013966d6.4.1796977771839;
        Fri, 11 Dec 2026 00:29:31 -0800 (PST)
X-Received: by 2002:ad4:5f0f:0:b0:91e:b546:7b4e with SMTP id
 6a1803df08f44-923e49d2202mr22013816d6.4.1796977771256; Fri, 11 Dec 2026
 00:29:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-ath12k-dbring-atomic-v1-1-4bf6581d8006@oss.qualcomm.com>
In-Reply-To: <20261210-ath12k-dbring-atomic-v1-1-4bf6581d8006@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:29:19 +0100
X-Gm-Features: Aa3M54rM4TJ2l070HYNNXC-8p08BL3KyGTqqgaDWfdGws4XQj4PgXOls5ug-jdM
Message-ID: <CAFEp6-2m=B-5Fq7iEE0KDwM3BF4FiccBxnyUNUu+U702J4eTPQ@mail.gmail.com>
Subject: Re: [PATCH ath-next] wifi: ath12k: remove gfp parameter from internal
 dbring APIs
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: fsy6e8SMUdgtepy7HUgEe8tFMzdu3yXO
X-Proofpoint-ORIG-GUID: fsy6e8SMUdgtepy7HUgEe8tFMzdu3yXO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfX7bTiXeHbfa6e
 guvtQujgTsSP29+wBUdBS5JJcrxT2d+hxSt9/8POcIC1akHTkG7mi3mp930L9Yb35YL9msBxXPa
 F6God7LyFc+p1M5IN+bKw44ME7agGioQLXyYJRKjHRNIqLTyI4Fdt9VOIr9afbrqnMZCSXCkLyP
 cA88ryNhx5B/Ry/XnJqUvfBxmrmkj5SvtewaBAR6Oowqke3fcwGkjFIPoDs/oZxya6Hv3VnYnJM
 49nS/5YYa4Ah8lpljyHSTyEKJh2se+3bFRE+mkiNUdk9rFKfqA8aBVdFSZYdNFH44Vbfa6jXEEi
 ahEUefC+gcIO9ebGBEalUM/M1CTHM2jaobxs+/2gcLXGHVsecDjbzX5ZCJLZh2E4o7C5mraCQDH
 q8iqww5izv+FW13QhjYvFYfUIUbQR3Mus873fBaZnIuu8gfUVlUQoHC+uycMAC6z4VQA78gB9qO
 MMoLaq136wKVKCMEM2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMyBTYWx0ZWRfXx+8J3YkQop47
 XVYd0M2bjZCO1TarDZKMvBNlQLiNvWHwIHPdf78c6/rjHsX+4zx2hJjA2nzTkjzjyAJsaJB23vV
 h4Q56oQEkPgvooDxh1JgvmTnhpAewts=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bb46c cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=F3euMUs-xCNkIXLnUBYA:9
 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1011 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_002933_611555_6DC970CE 
X-CRM114-Status: GOOD (  20.16  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 8:59=E2=80=AFPM Jeff Johnson
<jeff.johnson@oss.qualcomm.com> wrote:
>
> ath12k_dbring_fill_bufs() allocates buffers with kzalloc() in a loop
> while holding srng->lock, and the ath12k_dbring_bufs_replenish() it
> calls allocates an IDR entry with idr_alloc() (and asserts srng->lock is
> held via lockdep_assert_held()). Both allocations take their gfp mask
> from the caller, and ath12k_dbring_buf_setup() passes GFP_KERNEL. A
> sleeping allocation while holding a spinlock can sleep and deadlock.
>
> Both functions only ever execute in atomic context: bufs_replenish()
> requires srng->lock to be held, and fill_bufs() holds srng->lock across
> its allocation loop. The gfp parameter is therefore a false degree of
> freedom - no caller can legitimately pass a sleeping gfp mask, so the
> requirement for an atomic allocation belongs to the implementation, not
> the API. Drop the gfp parameter from both functions and use GFP_ATOMIC
> directly at the kzalloc() and idr_alloc() call sites.
>
> Compile tested only.
>
> Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> Issue found by automated patch review and fixed via an LLM. The patch
> was verified by me.
> ---
>  drivers/net/wireless/ath/ath12k/dbring.c | 16 +++++++---------
>  1 file changed, 7 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath12k/dbring.c b/drivers/net/wirel=
ess/ath/ath12k/dbring.c
> index f71ec2a58469..ae3413419787 100644
> --- a/drivers/net/wireless/ath/ath12k/dbring.c
> +++ b/drivers/net/wireless/ath/ath12k/dbring.c
> @@ -10,8 +10,7 @@
>
>  static int ath12k_dbring_bufs_replenish(struct ath12k *ar,
>                                         struct ath12k_dbring *ring,
> -                                       struct ath12k_dbring_element *buf=
f,
> -                                       gfp_t gfp)
> +                                       struct ath12k_dbring_element *buf=
f)
>  {
>         struct ath12k_base *ab =3D ar->ab;
>         struct hal_srng *srng;
> @@ -37,7 +36,7 @@ static int ath12k_dbring_bufs_replenish(struct ath12k *=
ar,
>                 goto err;
>
>         spin_lock_bh(&ring->idr_lock);
> -       buf_id =3D idr_alloc(&ring->bufs_idr, buff, 0, ring->bufs_max, gf=
p);
> +       buf_id =3D idr_alloc(&ring->bufs_idr, buff, 0, ring->bufs_max, GF=
P_ATOMIC);
>         spin_unlock_bh(&ring->idr_lock);
>         if (buf_id < 0) {
>                 ret =3D -ENOBUFS;
> @@ -74,8 +73,7 @@ static int ath12k_dbring_bufs_replenish(struct ath12k *=
ar,
>  }
>
>  static int ath12k_dbring_fill_bufs(struct ath12k *ar,
> -                                  struct ath12k_dbring *ring,
> -                                  gfp_t gfp)
> +                                  struct ath12k_dbring *ring)
>  {
>         struct ath12k_dbring_element *buff;
>         struct hal_srng *srng;
> @@ -95,11 +93,11 @@ static int ath12k_dbring_fill_bufs(struct ath12k *ar,
>         size =3D sizeof(*buff) + ring->buf_sz + align - 1;
>
>         while (num_remain > 0) {
> -               buff =3D kzalloc(size, gfp);
> +               buff =3D kzalloc(size, GFP_ATOMIC);
>                 if (!buff)
>                         break;
>
> -               ret =3D ath12k_dbring_bufs_replenish(ar, ring, buff, gfp)=
;
> +               ret =3D ath12k_dbring_bufs_replenish(ar, ring, buff);
>                 if (ret) {
>                         ath12k_warn(ab, "failed to replenish db ring num_=
remain %d req_ent %d\n",
>                                     num_remain, req_entries);
> @@ -179,7 +177,7 @@ int ath12k_dbring_buf_setup(struct ath12k *ar,
>         ring->hp_addr =3D ath12k_hal_srng_get_hp_addr(ab, srng);
>         ring->tp_addr =3D ath12k_hal_srng_get_tp_addr(ab, srng);
>
> -       ret =3D ath12k_dbring_fill_bufs(ar, ring, GFP_KERNEL);
> +       ret =3D ath12k_dbring_fill_bufs(ar, ring);
>
>         return ret;
>  }
> @@ -324,7 +322,7 @@ int ath12k_dbring_buffer_release_event(struct ath12k_=
base *ab,
>                 }
>
>                 memset(buff, 0, size);
> -               ath12k_dbring_bufs_replenish(ar, ring, buff, GFP_ATOMIC);
> +               ath12k_dbring_bufs_replenish(ar, ring, buff);
>         }
>
>         spin_unlock_bh(&srng->lock);
>
> ---
> base-commit: 851c0117ee50b0e5c417cb9f85f14b43c369fb70
> change-id: 20261210-ath12k-dbring-atomic-b686833c1ae1
>
>

