Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E68606A322
	for <ath12k@archiver.kernel.org>; Fri,  4 Dec 2026 14:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rn+Md8qk;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fi8EbBUp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Loqp7PNh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AXOitfLfDwD/vHhoWGY3yBq1mLIKoPooRkHdkSJfuGY=; b=rn+Md8qk8bz52LiVaWgc2eTxWh
	9YFMxiJ7edT4PNFoGyECfe501J9Xr+WcnHAkvpyvmSHCjGkIohlcyKIqnRv9qSP1Vp14TY+3w+mAj
	w3NWJ/YFc/2ElZ1drJ+DCP0G5PwbyRpnj8jNd9S0AnEGh6aLp9BoMXmz3Sw7o2rrr4K9pPctCJrim
	hGfZnASZyI+zfbjF3YlYJaWc3fYOYYsxQUFcbbVYUhGdp4/wBZPCjbBFAsYhAhrJLka/UqXqRlaaB
	2MpHnOxQL7rFdRFGaVLrhlDbTjgB2BhC6pbs3elpaxvQHKFkrhT/slRoyHdD9I1umOebS526vQPn3
	CuTa7jpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUTK-00000000eIK-3DSk;
	Fri, 04 Dec 2026 14:41:14 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUTB-00000000eHQ-2hj9
	for ath12k@lists.infradead.org;
	Fri, 04 Dec 2026 14:41:13 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4ER28i1414150
	for <ath12k@lists.infradead.org>; Fri, 4 Dec 2026 14:41:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=AXOitfLfDwD/vHhoWGY3yBq1
	mLIKoPooRkHdkSJfuGY=; b=Fi8EbBUpB92VWoBGYg0F8bFZ2Rj2bbFcXAK5qj22
	jRtKQ30sz/gtoBL3ZUbH7Esdqh5OeF7wtxIcO6qaqnlSqRTqUH5kkjUT7Xgtkdfp
	GpUhUzlRytVuDWpVQ0jAPJsH7t506S8boBC0mSRpdXDJr40Bm1LRdv3da8+Uw64c
	opPsFbuQr7SYNRW/ojd8Lpru3crA8Nv3COKfvyvEWGWkiZKcxSX3Vu+z/WwJf+D8
	uLt9JE1ra4oRz9v8Ed6hlPBmN1v/DgMqTSx5m16BbRM9gtXADWlK3+Yz6MxZPVUW
	wpq/tmWerS/tgTBSxLW2mz7zQ/0wPEEMUi33EsZhpidPnA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r1mu9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 14:41:05 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f3969a2a7so138190385a.2
        for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 06:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796395264; x=1797000064; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AXOitfLfDwD/vHhoWGY3yBq1mLIKoPooRkHdkSJfuGY=;
        b=Loqp7PNh713vfFGQUVJgAx+YDsEkIDWtqo2AVxqYPYnwcwXj19ByTsoSDhLWxABFgV
         OoOZh4pwg+5T7K99VOxPUha7R+9YBqUz4nXsHNGoYUmswEe4OLzUFwqyKtUVla2VqHyA
         Jwola3RV311p5Un0m5d/wYd6/fjTXlQWu7iDTqtKpCnzb0VoxMmRjTU3btl0Q9TNrb1S
         38N5P5JGREsFG5RGGd4MNRFLMoct1t5pqQ2qAJ3I1IzQNV9DRjozINPfe8mocpExVhP4
         Hp9bSpdgQ4aZH8Cdb3Cf9qUDbb0QZX5MgNradq8aGI7WRvboKUZJqisbA12TzOce/SJa
         ZKzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395264; x=1797000064;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXOitfLfDwD/vHhoWGY3yBq1mLIKoPooRkHdkSJfuGY=;
        b=X7aarYTfUDXnKmR4K/GVwYLFP7driyuD3z5rXtNElu6d9RBhSNCcvQkP+InQTcIBCS
         VWl2xdx2ZTyWyb+/w11DNwUHvtPGtIzCklLQ5Y0z02cbTZNTboaw8VRaLsYNKUw0YsLr
         +HMUH0VRZPcoTLht9k0WzT3ozAy6NrnGwdnXe7YP1FxCHZnpeBvo0TnsVYhx9ZCRRTa2
         pdmgJ6io1n7WeKEyj+mgdBiAxNKzyhQzQgWPyBsvTHRJBd/3E8TJHno6LEd0N/xClwB+
         4gcgb5BasK9c9T1aSsukVbEOxOasMD8Qrquw29LSVLVdO2jX0Opfpz+CIeIa9qXWb3Km
         etzw==
X-Forwarded-Encrypted: i=1; AL+hErFl/U7tNKHUaYTIw7iKYlEZqldEUj4A4r57a92JOrr3edJuBFf2vPROi55H8UiPOGQ46ODIXLs=@lists.infradead.org
X-Gm-Message-State: APuU4Z9S/GCVJ8b8F50Cd/YLTHXxmh7ec/do8oIN5TX+tAtHvNXxfdJV
	vpYecW2v4XgmEVJfQiKDAId4901XLRTnP99anfH2dDXRyaPmlLeSojkw0ZjAPnVLKXLgGTizsUT
	KsRRCgx7ymt4qmf+gqeh87i6s0JJSbHotsSCj6eCP3mMOjOsjQkx+T8grKQ+k6x/t
X-Gm-Gg: AZFdTZcdQCCNXsFFxrAuIlwSQPZ27jSHC2Awpb6tVzQuUer0ULCsRTYoLT6BgWh43Yp
	wQcUpvz1rmfpiACtq/3mj2ARN/GvQzHPZ6IPLKwdKbXmr2wMJQuTJwstTOiHxGR9TiHNx7oeTrA
	Etmoaqq05k9qWq2TAz4DT4Ie5w6t0BgQZ5yNdr6ezIFWcZxRaBVVaM9iHJNrdrjkwRlGor+khok
	ROW/236agt7DmfVK0lYtnbaMlc4TSbCkGub0UPVDDDgTKgOS70IJcODsFb+j7g9xMoVz2UPM4SH
	goxZro3CTar2k4bPc1SNh2fBGtz4PzEsNF+We+dF1Ha90MPf5xUMr47RnKt/TY5RSLkrFovn9t2
	w20M0vhiIizoVB5SZivN7WYtAonx1eOe9Wvizx3OgbwK2Hw9e2HyI1SuY7ZHcvA==
X-Received: by 2002:a05:620a:880e:b0:949:7497:7c1c with SMTP id af79cd13be357-94a82f1fd13mr324965085a.60.1796395263995;
        Fri, 04 Dec 2026 06:41:03 -0800 (PST)
X-Received: by 2002:a05:620a:880e:b0:949:7497:7c1c with SMTP id af79cd13be357-94a82f1fd13mr324955785a.60.1796395263024;
        Fri, 04 Dec 2026 06:41:03 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64c040sm122686866b.81.2026.12.04.06.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:41:02 -0800 (PST)
Date: Fri, 4 Dec 2026 15:41:01 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>, Kalle Valo <kvalo@kernel.org>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
Subject: Re: [PATCH ath-current] wifi: ath12k: fix DP used for WBM error
 buffer refill
Message-ID: <axLQ_Z5zbmEQZ3YX@lore-desk>
References: <20261017-ath12k_wifi7_dp_rx_process_wbm_err-fix-dp-replenish-v1-1-21eff2270080@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="ucd8YTV4CsbUMQmt"
Content-Disposition: inline
In-Reply-To: <20261017-ath12k_wifi7_dp_rx_process_wbm_err-fix-dp-replenish-v1-1-21eff2270080@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfXx6ZdrcVb/s0G
 TBrrv+a2YUq5WMt7CxEa/7g4dYpJ0MpXSz+MGH5KHMY0lnq879dX3gJ3z9TinEZUzPFtc0Q0v3b
 zJ5Mfy2O77GEPWVWedrYGFxk2g/yAVw=
X-Authority-Analysis: v=2.4 cv=bIaDs/+Z c=1 sm=1 tr=0 ts=6b12d101 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=2NkOiLrFIAxAN-kG7esA:9 a=CjuIK1q_8ugA:10 a=Dbb02v_TdBqjwh6La2YA:9
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: CmjC6Ln3bT_0GNAc1bAdWMwQx40dCqHX
X-Proofpoint-GUID: CmjC6Ln3bT_0GNAc1bAdWMwQx40dCqHX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX6Ts3T7eNdAw+
 s6m27iTCpuQtOsTqjf/uDJ5lfV8dW5tvdsm4f2DNgCHmpdb7YMKOHPmkgnXVhqTJ3rqePcEAgVV
 /uGBDDlqde78jD/npLCZZVSmy+hq51WdNb5D/AS9hTwvKO8gbh3g1BE95W6h81hCHVsiMXKLOUs
 XKmrsF9GKjoUyR47/QRMdOYl20mUwcCZ+iS4efywvLSbv1bQjW6Jp33IgX2cY17Ib1SPXxaqlOn
 rQZd2SGTpIarof7COfMB7IgIniHh8OEHokcqFzyb5nbH9OSawh//M43j6fuzZB8piRXCK+z0H9B
 onxyqrRlMf2RVrG7mgTRuFbtt32M+CxOYw1pyF/OEx4H8PqY9BMTUXN/inLHEnAJzHsxTE8ouyj
 ZtPct+AdooPDwkkFD+B9nZslLIq9PG60nT2m7LIsGSEiYwsvMnkvhz+6uZyCGr0Jj7H9o4ElMNU
 myT+KdZah3PrTZW2xHw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 impostorscore=0 malwarescore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_064112_724351_624788F2 
X-CRM114-Status: GOOD (  19.52  )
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--ucd8YTV4CsbUMQmt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> ath12k_wifi7_dp_rx_process_wbm_err() replenishes RX buffers belonging to a
> partner device, but passes the current device's DP object while using the
> partner device's refill ring. This can map replacement buffers with the
> wrong DMA device and access the wrong RX descriptor state in multi-device
> setups. Use the partner device's DP object consistently when replenishing
> its RX buffers.
>=20
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_S=
ILICONZ_UPSTREAM-3
>=20
> Fixes: 1d18b197bc4b ("wifi: ath12k: add partner device buffer support in =
receive data path")
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> ---
>  drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Hi Jeff,

do you have any update about this fix? Thanks in advance.

Regards,
Lorenzo

>=20
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/=
wireless/ath/ath12k/wifi7/dp_rx.c
> index 95d87dd67872..c3e4ec0ac281 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> @@ -2052,7 +2052,7 @@ int ath12k_wifi7_dp_rx_process_wbm_err(struct ath12=
k_dp *dp,
>  		partner_dp =3D ath12k_dp_hw_grp_to_dp(dp_hw_grp, device_id);
>  		rx_ring =3D &partner_dp->rx_refill_buf_ring;
> =20
> -		ath12k_dp_rx_bufs_replenish(dp, rx_ring,
> +		ath12k_dp_rx_bufs_replenish(partner_dp, rx_ring,
>  					    &rx_desc_used_list[device_id],
>  					    num_buffs_reaped[device_id]);
>  	}
>=20
> ---
> base-commit: 08a3f02fea636e97a7422d1512f76dacdb5b0887
> change-id: 20261017-ath12k_wifi7_dp_rx_process_wbm_err-fix-dp-replenish-2=
c7ec293f37e
>=20
> Best regards,
> --=20
> Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
>=20

--ucd8YTV4CsbUMQmt
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxLQ/QAKCRA6cBh0uS2t
rJ1RAP9Fris/BmDFBSn086F0Jg4FQm93yHsdwYBxL8I/Jr4pxwEAqKvB81Lv2OtY
KsXymE0t1ygOTnrI5cuj7vF1S1Y6AAY=
=b0sb
-----END PGP SIGNATURE-----

--ucd8YTV4CsbUMQmt--

