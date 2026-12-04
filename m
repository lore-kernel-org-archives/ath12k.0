Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35850606A322
	for <ath12k@archiver.kernel.org>; Fri,  4 Dec 2026 14:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UfAYbUnh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PJXCUuR/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPUgvlvr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jDcCWfnxVwcoy9boysoLnn+w44WTS0m4zolKLHNlDTo=; b=UfAYbUnhr+KstZoH5yNZrP8uWp
	zYnhzT+i0CJ/DBPMmlypaFh/ZN5yY99rVI8TmdhvbPjay2C4O+6JQzcQ9Dfxh4a7eenSV6CIxio5+
	CfKdnJOOpKPx+Na7Qz2DfZxSlPjdxO0suDo/z05cYzLjav90/Ba5HThhbPYYgpLEiDbv0JKFT1Y/M
	hxHXYcDL95kMsr2qJhHqM/oc5BSHPz0n2Gz75HO08Wo58KZCRu+Zg7Lz3mZHqsxp6ppV/O1WKBsLt
	WEl39h+afwDAyi3FBDahe1q0QN0DpqZmugjTChDwLvaMhbiu+U8ST31q1Gi4Bhc5NcrPWWvE0hhYK
	+LOL12Kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZULF-00000000cpP-0VQ1;
	Fri, 04 Dec 2026 14:32:53 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUL7-00000000cfQ-3xWb
	for ath12k@lists.infradead.org;
	Fri, 04 Dec 2026 14:32:52 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQm9w2871482
	for <ath12k@lists.infradead.org>; Fri, 4 Dec 2026 14:32:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jDcCWfnxVwcoy9boysoLnn+w
	44WTS0m4zolKLHNlDTo=; b=PJXCUuR/Y0fkwrynk8om9ssoxNzYjUPu4Us//8Rq
	R9pqu41/4m0HMt/AsmUfPBg7GMCrVp477gTGN8BnbG1iZ/PSoZWFQDD2PwEA/ifD
	fJq8kCEYfI/2wTW1rmkq5GBLT4tf9hgYDFxxSYG4W9fF+3+CeN8jQKfiuXs0ZlMM
	Bt1dMs33uER5SqkD+loy0HkvAFFbW1rZX1gn8yp0iei+FXb1FvlrRf6GUvQ5P52j
	sx3Tv9aYNakPaGet5O1IFkF0oYX3Xlv/9dg6LY1pMDMMgdO7xQaSW/OhTvsLhFmQ
	sqt1DA4qiy3bTA4B8QAL7+ocKR9F3n+TyC90YORxhgKKKg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xsp78-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 14:32:44 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b0d978e4faso16551527b3.0
        for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 06:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796394764; x=1796999564; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jDcCWfnxVwcoy9boysoLnn+w44WTS0m4zolKLHNlDTo=;
        b=VPUgvlvrmrSdjNMCBVJDNyTSbSQeOvThYhRMjzAEEx5IkcFPPEyfi/kPssep6+josP
         MXZ10RdMXqx8QZAUMIqULZxwgR37wYxLBavFAyN0wYukJtZJg0+vtjP7v3kWkacetDj2
         rTpvxstn3SFV6EFIe2y32Ys1nFffwYW9jh7I9mVc9PHmEW5nwTsv3JbCixKSMTmmLYZm
         xQ7/qq7+tl+ua8VLUu2nfQkTcKI82Pr8mUysFo5kIom/E8dcZWQeRqbHvxXlL7xv9Xid
         Tk+o6oSH9dZ6O/j8KX7umSDnyupwS+qK4icQaY1lOY5Plj+K0rMK+NrTn1EKViC6puUZ
         h0Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394764; x=1796999564;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jDcCWfnxVwcoy9boysoLnn+w44WTS0m4zolKLHNlDTo=;
        b=yepSnnoKmsHXNagfk6o/tdERol2Z5QTN9lhPGwly9V2AXka7dIc/7f6kC17z6kS6I1
         jXSbHrkn05pvWzLK/4b/UN3MeghLCMudrQ7SUTZWhidqWfMOpKXeOrO+SVIBg3Z0ab10
         SZgEPZi4X7KnCSaZL9192o7JeXxBlrv9gs7DEQVrSzU6sqZLCYxuEhiMtRVSIYgFASBt
         LAehFoVFnRet/RJeSy7qgk3kDBudeGQCRb2LhyqzTvb5Ones5cO7RXCmvcjh2ZYj/uLD
         HftLsgDHDV8ZHmxpyxABZKr7+df6GleEjFG0oV29qYgDyVCGp+A+ueZpo0tRStwuZFos
         wo8g==
X-Forwarded-Encrypted: i=1; AL+hErGlsvhuFsYvRNzGpfhfqY4MzpwblFiWgIaTkMSFWRkW5fGnYvmkFR5Y+azIQuCTRylp1s36jEU=@lists.infradead.org
X-Gm-Message-State: AB4q+uGuFMbHvgL5IbVc+3EsE3Ghoqh+b0xn23ob6DXHP99mbuDMesL3
	8Rb9PWRERlMCK4+mauhEKBAYtMrRL+aplMMGjWtRBJEnh6lurPBrsTaqxGEgROaDbsLnrBImjvL
	7my38H/Y2JlqdWlYd463cyKJBDkKOCo4UrZB7ojgYBKquOANo1HeuZ9nfyeqgy6ds
X-Gm-Gg: AZFdTZclLXH7u+XwsUdB96DMGgb/R4gG/8ZTg30y3lEdgHH08zO++xhM91Tj5XZLH0d
	BbiZUEcC/6f0Qjw+7j/94m1wxexX12L6sZmATDhtRk9b+FAqyt0jTbIeuXIeouAsiX5t++pkz6c
	etpHvqk60/YAIreicUZAcvwvBD4LqumTebLPgDkH4eOaNec94EFSri7KEDMmzdZNBprQWvUs+JT
	ElPVxBnWhWxXaCz8p3QKg+AnYYqotrBR5kPnSzNTHTpQ+wp9WTSTIFSDzgtoL4bbK57VGaO3XzV
	fD953cgRYUvsep5R7O8lpfkCv1fcjuYzTznmXsg1TJ8bpv8zbLA+oyzcCDP4uepjJc/kjssSZCC
	Zkb3c104W2C+qTnyxprdjWyO+Mezkv4xHxRm9bEe5jodeVUc31exk+NzGvZIy8w==
X-Received: by 2002:a05:690c:6201:b0:8b4:dba5:f12c with SMTP id 00721157ae682-8b660d53242mr12802447b3.28.1796394763795;
        Fri, 04 Dec 2026 06:32:43 -0800 (PST)
X-Received: by 2002:a05:690c:6201:b0:8b4:dba5:f12c with SMTP id 00721157ae682-8b660d53242mr12802337b3.28.1796394763246;
        Fri, 04 Dec 2026 06:32:43 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm5883098f8f.10.2026.12.04.06.32.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:32:42 -0800 (PST)
Date: Fri, 4 Dec 2026 15:32:41 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org
Subject: Re: [PATCH ath-next] wifi: ath12k: fix datapath lookup in
 ath12k_wifi7_dp_rx_process_err()
Message-ID: <axLPCfFtcjw2Iy-0@lore-desk>
References: <20261014-ath12k_wifi7_dp_rx_process_err-fix-lookup-v1-1-4670f8f98589@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="0LB29dq9kJBJYwfT"
Content-Disposition: inline
In-Reply-To: <20261014-ath12k_wifi7_dp_rx_process_err-fix-lookup-v1-1-4670f8f98589@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12cf0c cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=3KZFoJKSpRKhbBg6Nm4A:9 a=CjuIK1q_8ugA:10 a=rgLfd2eqPrxI30uWTO0A:9
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-ORIG-GUID: JWGpxuMqfiRfFDAlVBbsvpGoCpPLWFME
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1NyBTYWx0ZWRfXwnDNJdIC5Mx3
 FJCrNZv771yTERoGB8aUdRRFp105A+p0Y+62tHGo9Vz4uoKVltnT/2cdbPFVHHCxv6/IYvzRuEF
 aFjVecP6lieI4+QxB/iJAzju1acE0NvIeJUNGs+McJRJKitKLyg8AhmuaJ5Nmfazmgppju5g8SO
 GLmChkCq2S2P3ay7J2CMXBjKwY1AT4mU20YsjQSNLp7h318Pv7+URXrShERymYUcufI2auEnbQH
 y4jbCi36XbctT5+AVukU7sfRWyG1mg0EXkiSH3q9WD6NVCVK/hto2bITIjCeVPyXkZakiya4838
 uFZl8skcEW0FGETCFJy54QFf+67l/0zXyao6EHYgNX55pl7B32vbbxAIg3sXbw0Zk/kJkwJQPsE
 jy0QoqYPhGzFuFGQc4y9dYDTD1vbWrFSp+EFUte5CLe0I1VrAAt8+cZ30GA8BtrrPjDvlpjGnzH
 6SwG1RGvaterevYiCLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1NyBTYWx0ZWRfX9FKHn2uwiEUO
 hZLZHLstj/mxfwyZIrdCVij2VS0RJWnrTDVNFzXtrVsIeISuV48sLt8TlbWQqtdHowj0M2tRRei
 pIBAjAwu2QrZlAtZo5vw7QSCbGFMTfs=
X-Proofpoint-GUID: JWGpxuMqfiRfFDAlVBbsvpGoCpPLWFME
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_063246_181050_DB3504B3 
X-CRM114-Status: GOOD (  24.75  )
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

--0LB29dq9kJBJYwfT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> ath12k_wifi7_dp_rx_process_err() resolves the per-pdev datapath with
> ath12k_dp_to_pdev_dp(dp, pdev_idx), using the local 'dp', while
> 'pdev_idx' is computed from the owning 'partner_dp'. As dp_pdevs[] is
> indexed per ath12k_dp, this picks the wrong pdev when the REO exception
> descriptor was sourced by a partner device in a multi-device group.
>=20
> The error is currently masked by the drop condition that only processes
> same-device fragments (partner_dp->device_id =3D=3D dp->device_id), but it
> is still incorrect and would misbehave as soon as that restriction is
> relaxed. For this reason do not add a specific 'Fixes' tag to backport
> the patch.
>=20
> Look the pdev datapath up from partner_dp, as already done in the other
> Rx processing paths.
>=20
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_S=
ILICONZ_UPSTREAM-3
>=20
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

Hi Jeff,

do you have any update about this fix? Thanks in advance.

Regards,
Lorenzo

> ---
>  drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/=
wireless/ath/ath12k/wifi7/dp_rx.c
> index a32c804403e8..633cb91b9e5d 100644
> --- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> +++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
> @@ -1536,7 +1536,7 @@ int ath12k_wifi7_dp_rx_process_err(struct ath12k_dp=
 *dp, struct napi_struct *nap
> =20
>  		rcu_read_lock();
> =20
> -		dp_pdev =3D ath12k_dp_to_pdev_dp(dp, pdev_idx);
> +		dp_pdev =3D ath12k_dp_to_pdev_dp(partner_dp, pdev_idx);
>  		if (!dp_pdev) {
>  			rcu_read_unlock();
>  			continue;
>=20
> ---
> base-commit: cd026e68fdbf88b9cc522b76c7a9d92c9a41f709
> change-id: 20261014-ath12k_wifi7_dp_rx_process_err-fix-lookup-d1a2e08e6c96
>=20
> Best regards,
> --=20
> Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>=20
>=20

--0LB29dq9kJBJYwfT
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxLPCQAKCRA6cBh0uS2t
rAhsAP0ZJG8bPF6CuWPIkqqb6AWjW0QSjC6EXlP7wbMz9CbOPAD/YAmrMhyM/5B+
sw+/uyxadPsb709FCofqxjgEugMnAQo=
=eD7X
-----END PGP SIGNATURE-----

--0LB29dq9kJBJYwfT--

