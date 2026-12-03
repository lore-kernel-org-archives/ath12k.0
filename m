Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D06606A32C
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 06:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eFDpYUQ3;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cp5EMNFA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=; b=eFDpYUQ3AmTucp
	H7Efz7t6giHfffji3q7MtacyRLuHu5Bh/oPUzysBs39uSsOXk+YKJDNVoM/goIKxXeei6hexRRM74
	PlzvyzcRif/7zeBLvvrpWnff4LEKv0JQPdsiZRLyw4QYus1wGrkMzGMF1J9IipokxnDjVIrAroRRf
	pZlufabhV5wmPrWvs38R68YkOjE9dcqZ4t3GDDdLbtq6/LGSFyEsESbSl0kaB9CJBHTwiQmqHv4tG
	l9aC4Krj7FBHxCvuljUcXFt+uIVqcadscKHDL8SQaRXRnki4lmF0fIMB5nNTjzhbATl4fFeE1gNk+
	cGV7jwrIhq4mhlwPJauA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0YS-0000000DgkR-08QU;
	Thu, 03 Dec 2026 06:44:32 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0YP-0000000Dgk5-0bAZ
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 06:44:30 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3363VV2727111
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 06:44:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=; b=NMz5P7cQTwj/+5BP
	Y9ZBtBKMSXOYtWJ2E87CxRSqhLh5t5EJaQRQwXUoq4CVBQ3J8+C+lAYy2Lr1i8yC
	3ZVShWVdBDbvAX+VobIH4+Czwgt9jL0FMW3JyfgJkfHIsXSx7iJBvOmZeUDG1jnG
	E4aMMbUl8Dla6EZxKWLUw3t9xiVB8aTV9shlbQtrYl+geJlyq+oTOPOX889mbR8n
	NJI7OUSYqTeS+d+lMWXkBypOQEj39SbohrRagxtB2UVOYZ0CRGzTtcb0wxf/Vgry
	d8D8srH6uDXsh4eyZhkt40f+AbNcHJ8WGC9u88XNEplfTj0U/hVKi83djQEjK1Sa
	+c61iA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyuun5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 06:44:27 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4bb8bf464so228347127b3.2
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 22:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796280267; cv=none;
        d=google.com; s=arc-20260327;
        b=f61wXc6MinOnncOY/jIFbouUGP+DRwvVAleurIPLjvdPNcKAHMopAb7OtksQTypkot
         yE5oVy16Xb5O5G024BIngfraw8ua5oLAVWCBgn6C0VFaa6L4cO32h8orwtk4oYJrWHs1
         ztPYeJ7ylMkZMIIF7KrCEWFXaWUpyN8IMUWnBFqRc6TMCGa0o1Jo/Zdw/5vdJGIRE/4z
         Vr+MhTk2amoJluJTXS6qJZ+hXhoFimH9hsN1z3IXzJ4EKG+Zm6rUDqD/pyGCGjmZtbV/
         ixXa1smeg+SoWNxP1fTFx97vmwkGn1zf+ELrg+X1GEJNgUXQRWoDK0U9pZYbDT7hau1n
         Dxew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        fh=bz5tnbujNA71U87s6R7IsOX1ekEHJX9zxtA1Ss6ffy0=;
        b=IFk2tN598F84Oahy+7UEZ2rFGvlv+tYp7wW1RsfUUgJkEYgKNALXk4su+qklAjo624
         DUlbNZKegBtjjEYe7mxcu83caYuQBo33Wd3QEDnYb3Pzg6HzUZTnpM3Ezb67X0AlmhNZ
         EurZnQi61FIr9FRrk9jltUV6jAz0CtmJUHiHr0+x1n7gTJUC9FtWTda60TdzW6+1hmGD
         caTy/xWhNxJ3mlkUF2VvzR4whvC5LUNsCzcupVtx3UpCB5ncUNIrWOpa8QrB/jYetiDm
         VGSnH5vtSZDDrMtPwY2hmjSLuZ2VbU2WStJ8AvHo8MMOEQY98zdoeU55PGlTbzqfrDr6
         EAJQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796280267; x=1796885067; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=cp5EMNFAS989lm7/gxnpbTweOWBNGHzqRehcWR2P9yUgGPIXKUL7ASkg5HM4b+fUcM
         SR0KJWZSgR558OsGJ/nnjS4AwYdFY93GXj3yruxOsfY01it/Hwgh8k6VqTEaBGhbQNFU
         tZDmWdX2M9+5Xajgw17/56ZSMCIqXIkh3O7GxNER7z5ThoH+52aazZBMgKLD6DK6Bt/w
         j95Zbil0ovzy0sfrbUd/EFa9Lkj2nZUar+lDmK+ieUh8lAAouHNqclzSIa+JYlK9pnO9
         0keOezPuAMYNbGWN04gaw3Yj7Oy9DTWC5jKMryMQ6QkQnxofN8Q4IAPtPkO3yobEeGkB
         PPsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280267; x=1796885067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=D3+3R57nUaaz0RFNN9GSS+SOUDhxoCm4rttdoNK68Uyu2xxSsFLTG+/IAlfgQRtEYC
         JxW+bi9It5V3Zu4QwC8Rhaa3hEilmhhZfOHJtYo0tWvu9RoHOhHrocos0kW8xRamyIZj
         1A3pJTZkXOm4s+tCDNTamgdCpCqUPhzMdg3EarU/SSh2meQ2gglqvWaX+5gcwncy2FMK
         RvC5zqFTn5nORk7a/OYVqY5U5Q88hfEADOjhIaHqOskE84wsVLoDR5GaQ/khefOyXQC2
         VOgyLbxtfuLrFp1HXgIqmhOhnrIFYJ2KJgV86ijumb0615zXCahn9FgwMazJh1AVaw3D
         ppUA==
X-Forwarded-Encrypted: i=1; AL+hErGtxAQn0kBUSuQoDB8DpB3WpTL6uBxIxFRQ+SS4oatKatNPTu20iZb1w0Wuv+/zQqNs8ZBsY7E=@lists.infradead.org
X-Gm-Message-State: APuU4Z9Kl2pjwxb0MWs3DVpwEPkSv/w2mNbQlcOLIbtDfBpjGya6prEC
	2nIdZyX2Ge35D2R+6x435SMZ4eNSjt9riKm2OQMM6winjq0FaXOP/UhQwcWhXQDMwPhXYIh51tR
	BoTKgI3WIJvvZ0yVP4QEdi1cdQnKqAWFvxLYIuvWtpSmq0Fos5+7Rs/zh3e6uki95JtWPsyAXdG
	vLSxs9Hp3F8ogcyXjFev2LMhfQySBR4UmW0C3Vx68=
X-Gm-Gg: AZFdTZffqhytFCy5OCMC37UYL8adeaMUMuJvxzeuB+AmNsQUM9zYAehJdxWEqbEUHbn
	VPPdW2Z5oW43U0rw2rUDxEUTgVUfYz8EX9mMCqxK2ZCEfoBtJFMhwHep6oxPkMi86GQFqY/6+D1
	O6119mHI19HOKGggvM1YQlwI7t3LesGJ0s0PIvqgyBZdgEOkrSR9XDLbbcfQ==
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id 956f58d0204a3-67e8a56393cmr6062433d50.156.1796280266878;
        Wed, 02 Dec 2026 22:44:26 -0800 (PST)
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id
 956f58d0204a3-67e8a56393cmr6062408d50.156.1796280266444; Wed, 02 Dec 2026
 22:44:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
In-Reply-To: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
From: Sumit Garg <sumit.garg@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:14:15 +0530
X-Gm-Features: Aa3M54pCcydkJ-vKt-pZjD57HrWz73ChIvZIpjgfLRVnzhpN5FP4g04TvlGSzD0
Message-ID: <CAGptzHOqYRK9c4iQTzX9rpwWuiy2u84CUwOtC=jSSg3_FS7L-A@mail.gmail.com>
Subject: Re: [PATCH v10] media: qcom: Pass proper PAS ID to set_remote_state API
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, bod@kernel.org
Cc: Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        robin.clark@oss.qualcomm.com, sean@poorly.run,
        akhilpo@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, vikash.garodia@oss.qualcomm.com,
        mchehab@kernel.org, elder@kernel.org, andrew+netdev@lunn.ch,
        davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
        jjohnson@kernel.org, mathieu.poirier@linaro.org,
        trilokkumar.soni@oss.qualcomm.com, mukesh.ojha@oss.qualcomm.com,
        pavan.kondeti@oss.qualcomm.com, jorge.ramirez@oss.qualcomm.com,
        tonyh@qti.qualcomm.com, vignesh.viswanathan@oss.qualcomm.com,
        srinivas.kandagatla@oss.qualcomm.com,
        amirreza.zarrabi@oss.qualcomm.com, jenswi@kernel.org,
        op-tee@lists.trustedfirmware.org, apurupa@qti.qualcomm.com,
        skare@qti.qualcomm.com, linux-kernel@vger.kernel.org,
        gourav.kumar@oss.qualcomm.com, Eric Dumazet <edumazet@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: E1ewTPqcuzQ_8X_LQNCydX5PgM9BnRfe
X-Proofpoint-ORIG-GUID: E1ewTPqcuzQ_8X_LQNCydX5PgM9BnRfe
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b110fcb cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iTN_uy6KaVb--KMa9i0A:9 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfXxi0/QA0Qu8T3
 pnPFLF3jRKtgVTw88LnyxkFnUWA+UW/uSpxHrhadfeZ7xb9GiQJ1q7fHl+ghb3zIuZaCxI0VFE2
 s/ezGS/GhREXYQlnNAX7IJo1T1jqwzM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX0f0uQ5/WO1aO
 VKvlnBMmfyfEdf5M6/rSwsHXYr1UF22AxJDb1qWsigMfZ/uJXQ5iBh4Zn/SJwH8ERhiBS3bv60F
 Yn4T2Q2Gu0q7X4S/ACddXhmmhKVqSZHwBecPjhjCX8aTuIp1zOl4HdFLzU65q2ERQrySEkVeClV
 MVLHxTSBWm+2prR5rSK+C76A47d9XsBVvwYJJiEQXMnRX6Rd58GD6T7rwVl+otvbip1Y5Qtgo2Y
 wAOpYr7epIBV74BzQEeFhPDc/xYMYNI7sslPRwTQKeA8R+T/LMvNCdYcODiDoI6XKDH+t157Ivy
 lf39pTAgb0qQr1Mj3LanvPT7Qfq6ZinQQgIEQ7c30PVscV0hyDLtzx6Uos8QAHpBu9sGOcNia4B
 G25N8WvjXC/7+8xTwu5N+YKqfYOb7m7L1+gy87k7R6S36ZwEInaMZ2Fw/nFbQb6PSPjpmo1x6CY
 5zBzdOMhDeCukCAruiw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1011 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_224429_304157_5430C5E0 
X-CRM114-Status: GOOD (  20.11  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bryan,

On Tue, Oct 27, 2026 at 5:32=E2=80=AFPM Sumit Garg <sumit.garg@kernel.org> =
wrote:
>
> From: Sumit Garg <sumit.garg@oss.qualcomm.com>
>
> As per testing the SCM backend just ignores it while OP-TEE makes
> use of it to for proper book keeping purpose.
>
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Tested-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com> # Lemans
> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> ---
> Changes in v10:
> - Resent standalone, as all the earlier patches of the series are merged.
> - Link to v9: https://lore.kernel.org/all/20260702115835.167602-11-sumit.=
garg@kernel.org/
> ---
>  drivers/media/platform/qcom/iris/iris_firmware.c | 2 +-
>  drivers/media/platform/qcom/venus/firmware.c     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>

This small patch has missed multiple release cycles and not been
picked up. Are you fine for Bjorn to pick it up via qcom tree instead?

-Sumit

> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/m=
edia/platform/qcom/iris/iris_firmware.c
> index 21f57d37da18..ed2bd0e83797 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -262,5 +262,5 @@ int iris_fw_unload(struct iris_core *core)
>
>  int iris_set_hw_state(struct iris_core *core, bool resume)
>  {
> -       return qcom_pas_set_remote_state(resume, 0);
> +       return qcom_pas_set_remote_state(resume, IRIS_PAS_ID);
>  }
> diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media=
/platform/qcom/venus/firmware.c
> index 3a38ff985822..3c0727ea137d 100644
> --- a/drivers/media/platform/qcom/venus/firmware.c
> +++ b/drivers/media/platform/qcom/venus/firmware.c
> @@ -59,7 +59,7 @@ int venus_set_hw_state(struct venus_core *core, bool re=
sume)
>         int ret;
>
>         if (core->use_tz) {
> -               ret =3D qcom_pas_set_remote_state(resume, 0);
> +               ret =3D qcom_pas_set_remote_state(resume, VENUS_PAS_ID);
>                 if (resume && ret =3D=3D -EINVAL)
>                         ret =3D 0;
>                 return ret;
>
> ---
> base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
> change-id: 20261027-pas-id-media-7cc70fc5716f
>
> Best regards,
> --
> Sumit Garg <sumit.garg@oss.qualcomm.com>
>

