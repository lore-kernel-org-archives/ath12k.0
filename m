Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07176606A31D
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 05:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4xWZNJmZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0G0ijLv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wm3Vd/Bv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GaASmNRi4xq7E2NMQv7t8ePEgDrZNxs1XSqUbyLmmVs=; b=4xWZNJmZZXPkmK
	ci3EmPW83A+H3A7xudv8upUf5L2lcTaKHiIJ2KoKN17uBXjsdpbKF5hE0+XW99ypstqe0RmmmlXUe
	/2A2G4qCUrhTyHGMYaQxu9fp087pckFXsiPF1rGlp39dzkUlmLJZUUq7midClyUeigVKfVn8bKiWr
	MGPTzM/wZs/ndGO6V3f4yvyoaJz0BwVdqhkYMtGZovjClI6WIXi4IEDCk+/DXHh4xxx3JNUcVvbTT
	O7UZeCv/GMViubKtfR/oYEsq4sanbVZ/D+xecvORFmafBkvRtO7Wb/wc5sF3duoB2VLRXm5F2ZxyH
	OGPAgEyLxUDf7dGta+8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyWi-00000006FiY-3Axr;
	Mon, 14 Dec 2026 05:23:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyWf-00000006FiC-3IV3
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 05:23:07 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fsA1945899
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 05:23:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GaASmNRi4xq7E2NMQv7t8ePEgDrZNxs1XSqUbyLmmVs=; b=O0G0ijLvGDYrFJVy
	EjkxvjRIvu/i+8sKPLtyg11XEBVIUgxN99poTvUOaoKUEE6haKObNWojfRbyV2Nd
	55k49p9DguDgvWi17ZSY4Nri3v8IKzbYhVG/YEHEkPZcEgbtDmJ85WnNwJWFQyG8
	hlfa8XDs5BNihJgWxRcfNKSCK4LuH/ZKAfWeJjyJPGJ6Wt4xMz0G/yOa65ZtHycn
	sxzPWb6/A61aelGgiG4cqxpbg6a59bhOdAIMVudXx7sqfcebcG1HMf/qdkwXcy+7
	unxYjgKFn67RMPacv5b3avz2A3XSmJ7PlkwKkRoBEsl4KL1xZBTIXSJQihr0YDnW
	HKwDpQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhcgpy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 05:23:04 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e93df2e267so621078b3a.0
        for <ath12k@lists.infradead.org>; Sun, 13 Dec 2026 21:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797225784; x=1797830584; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GaASmNRi4xq7E2NMQv7t8ePEgDrZNxs1XSqUbyLmmVs=;
        b=Wm3Vd/Bvu2UDwVDhejHdT5rSGLeHjFZY0AWnKCC/5tegan/Kn3WfffZELHFZEHUy9X
         gcQlf85rQVFMugFhtmEN/WvIhMNEXH4oeVOvYMOLfNR06OPIazqlt6RzNrEKdq4saMbY
         mMyEKPVL4fIEhphW7Fr4GCLhNTC/D0GB/O0yOOHykpLoO1XdkJBjb4NvJwO3mGRyfPER
         apjJf2wWM4toY156OJYDyEXT0FlddTqmhYutqhSu049xOq+dKA6TXvJ8II+gnAPGRLHm
         1+twzvk7Z0aSFwwB4gZhnLwgaqenXAq7j83RjRdS3OaQYKNgoF+6Jl+pIMFjxogp18vX
         mWBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225784; x=1797830584;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaASmNRi4xq7E2NMQv7t8ePEgDrZNxs1XSqUbyLmmVs=;
        b=far2y8RA6T2xIECGRUDio++aqV0leqAg6t8tVDaCfSdHS1K3hH9RZmYNCQ7gsQJb5v
         TI/LCj2v1ldreKh7lbwO2b2ZiUI+cmChXz0lgGGlhQnKXx3GZ+jsVgUOiXXA6jWWzs42
         Zfw5fUKoIGcBFqm5gY0fHbuMh9Znuz06RNzZXMC+rTrhLoO1BkvZqdzvGK6vochev1yD
         cKFOOnTnhijIWCGQ/fLO02IItJYsq6RgPIZ5Z1vQPYSOksWZCGawnMFooi/q9TwYeYW8
         BarulWv6dE3AcHic9CGkbW4+kPlJMVNG97UTkj3vF0J4muEW5mE/Lk4ThvPh6olUiC5q
         Rpmw==
X-Forwarded-Encrypted: i=1; AL+hErHQxBeII4pUsflPKH6TXaVz08LTMa7DTMJZULczRGmgcSWEMtdoYoX4QZBgS7cfSzmETStuoXg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGd6D90P8r2z+UuoeCYpQgAl+2UuVCL5oD2IVFgbtVm3AoyWeF5
	Rca+SUo4FhfRKKSuso6/0OjI1YQm4boHBzGiG1bzwZJRKRAJk0poDq5deu0FyZ18lOAMYRq4/0f
	Gkr7gRXW+I3viAFenUJTJDvFznIGpWQ44gIWzcDaa0NS/WmYMF4QLUZUjHl0QZawr
X-Gm-Gg: AZFdTZdzGQR+SIUcRbo1ZnpOsSEowsCje/p6MYRPlheNGWsN3S2Z2TCq2q9Ji9vw5ZM
	5XF31zPFEiVcR3sRCMC7lsMfwI2CG+AZcFp+ESJJa73UIYVpUqIyMh3Agefi3qRVDkLYNDFxnjj
	NkG+BSsb7BBZ2fMVQaMcMn7xC8Woh56PVz670kJCAYJpXexoq7IezeKNRUpTLGLhD+lMytfFcJH
	SHC14hxkfJ8rILv+MWy1fJP+8LmizNhTuNAnRhtj5H76QxUJ17lpzZq7d7WzsqZvi3C2t4dmnCD
	clTksuEQPMYCBOAy4rqK+djvEz6//RfStg7TLHviDbWsygmD/bSWTJVPqKtAYMmYwldAonwBNKk
	y3U9o966bi5oXYcQvjWc6e3k5ju2aFWvkZhRhfG/21/237mVyo0na9/CgxJ63uzWdgozXyDWtII
	73yc119XNYHO3Rh02pZPqRHvyJObpOBUsp
X-Received: by 2002:a05:6a00:2307:b0:8a0:3336:4b45 with SMTP id d2e1a72fcca58-8e983577b56mr4697282b3a.12.1797225783565;
        Sun, 13 Dec 2026 21:23:03 -0800 (PST)
X-Received: by 2002:a05:6a00:2307:b0:8a0:3336:4b45 with SMTP id d2e1a72fcca58-8e983577b56mr4697266b3a.12.1797225783006;
        Sun, 13 Dec 2026 21:23:03 -0800 (PST)
Received: from [10.133.33.42] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422fef60sm2460354b3a.7.2026.12.13.21.23.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 21:23:02 -0800 (PST)
Message-ID: <864463e4-f0cc-4711-979b-df812776c3e9@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:22:59 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: ath12k: WCN7850 fw stats permanently wedge after AP channel
 switch (v7.1.3, includes 8f153eb74546)
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
To: Mike Garuccio <mgaruccio@gmail.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, jjohnson@kernel.org
References: <CACfdPNH1Hgz70gYNRFBupxzjpOyBAVBPdxF+f_OLRUwMwXmXFg@mail.gmail.com>
 <f9d0a06d-b7b0-4e51-8173-c53104c2a096@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <f9d0a06d-b7b0-4e51-8173-c53104c2a096@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMSBTYWx0ZWRfXy9TOq4tSAaEB
 JZ+FSwr8/yoYijkV8xbmjlyRlw4COeBiSJGCaovcuaVz4nBMtw6nQpoMdUF1ZE41wlWQpXlXqTx
 VVNK1j5v3mwqkcVKw3CMic8Rabq3vaE/m92nsX2o76mSgpWbHQAH/CQLWtFbDra2oxjKp4yzUks
 mHZXIZvvxvoto8v0AYSyOhkf9Ssz+yLm/t+CSmRCUBdKTxwEVMXdnBLOv6fBPXTGs9wAM3MiIAG
 +54np/ZTnP9oVOtnnBnqEyVX2zTIHTE3sXoktFiT80/y0fibdd2j2Ppk/nF+aYiJaybLIYtNv+q
 7+ZFBH4Cw1PlRc7opHkVxqH5khrXntGXAy2yeVfDGOF+7BleFh5SaSL1iCurh9d7a4AVh++RWJe
 OLHBlLbMfVlwL9NDDmxLjyP2n/AqOevltu89MFvsmSzCoBE3DuZjPMkEKe4T4sPyebHo+ZJ7eP3
 SWQRv0jPH7EK1f8G4kA==
X-Proofpoint-GUID: eEy93pRH7bz7N01Y14k1GM4MvgGUHiAK
X-Proofpoint-ORIG-GUID: eEy93pRH7bz7N01Y14k1GM4MvgGUHiAK
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1f7d38 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=v78xA5yOCfcQ-KO6VRQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMSBTYWx0ZWRfXxSkQ13heTjyb
 Fk8hCNuarfKqNsbS4s6Dbko/hSE4mY7VkfYbt2MDa0hAQfWZjHxFpqeWOn8d76bFZMdDlsoaCRj
 ZpHBUcD/u8gI6BPYY/LnHivjfzNc53A=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_212305_939185_0BF6325B 
X-CRM114-Status: GOOD (  23.85  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 7/16/2026 6:51 PM, Baochen Qiang wrote:
> 
> 
> On 7/16/2026 11:36 AM, Mike Garuccio wrote:
>> Hi,
>>
>>   On WCN7850, an AP channel switch (CSA) can permanently wedge the
>>   firmware stats path: after the CSA, every WMI_REQUEST_VDEV_STAT
>>   request times out with
>>
>>     ath12k_wifi7_pci 0000:0d:00.0: time out while waiting for fw stats done
>>
>>   repeating on every request until reboot or driver reload. The data
>>   path is unaffected (still associated, traffic flows). Because
>>   ath12k_mac_op_sta_statistics() falls back to the fw stats path exactly
>>   when the cached rssi_comb is 0 (the post-CSA state), every station
>>   statistics poll from NetworkManager then blocks ~6s in the driver,
>>   producing a continuous stream of these messages (~14k/day) and
>>   D-state polling processes.
>>
>>   Environment:
>>   - WCN7850 hw2.0 PCI, chip_id 0x2 chip_family 0x4 board_id 0xff
>>     soc_id 0x40170200
>>   - fw_version 0x1103006c fw_build_timestamp 2026-03-06 09:10
>>     fw_build_id QC_IMAGE_VERSION_STRING=WLAN.HMT.1.1.c7-00108-
>>     QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
>>   - Observed on 7.0.12 and 7.1.3 (distro-built stable kernels,
>>     CachyOS). I verified v7.1.3 already contains 8f153eb74546
>>     ("wifi: ath12k: use correct pdev id when requesting firmware
>>     stats") and 7259b1a0e54c, so the duplicate-reply issue fixed
>>     there is not the cause here.
>>   - STA mode, single vdev, 5 GHz.
>>
>>   Reproducer / correlation: three occurrences over five days, each one
>>   starting seconds after a CSA from the AP, e.g.:
>>
>>     Jul 14 03:48:01 wpa_supplicant[1403]: wlan0:
>> CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5765 ht_enabled=1 ch_offset=0
>> ch_width=20 MHz cf1=5765 cf2=0
>>     Jul 14 03:48:02 wpa_supplicant[1403]: wlan0:
>> CTRL-EVENT-CHANNEL-SWITCH freq=5765 ht_enabled=1 ch_offset=0
>> ch_width=20 MHz cf1=5765 cf2=0
>>     Jul 14 03:48:06 kernel: ath12k_wifi7_pci 0000:0d:00.0: time out
>> while waiting for fw stats done
>>     (then repeats every ~6s for the remaining 4h20m of that boot)
>>
>>     Jul 15 00:10:01 wpa_supplicant[1273]: wlan0:
>> CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5765 ht_enabled=1 ch_offset=-1
>> ch_width=80 MHz cf1=5775 cf2=0
>>     Jul 15 00:10:02 wpa_supplicant[1273]: wlan0:
>> CTRL-EVENT-CHANNEL-SWITCH freq=5765 ht_enabled=1 ch_offset=-1
>> ch_width=80 MHz cf1=5775 cf2=0
>>     Jul 15 00:10:10 kernel: ath12k_wifi7_pci 0000:0d:00.0: time out
>> while waiting for fw stats done
>>     (then repeats every ~6s for ~23h until I reloaded the module)
>>
>>   Boots without a CSA never show a single timeout. Uptime before the
>>   CSA doesn't matter (one wedge happened 40 minutes into a boot, one
>>   after ~2 days).
>>
>>   Additional observations:
>>   - It is always "time out while waiting for fw stats done", never
>>     "time out while waiting for get fw stats" — i.e. fw_stats_complete
>>     still fires, firmware is still sending WMI_UPDATE_STATS_EVENTID.
>>   - The WMI pdev temperature path keeps working while wedged.
>>   - Recovery: reloading the driver modules recovers immediately.
>>     From code reading, nothing in the SSR/restart path resets
>>     ar->fw_stats, so firmware recovery would not clear it.
>>
>>   Analysis: this looks like ar->fw_stats.num_vdev_recvd getting out of
>>   sync. In ath12k_wmi_fw_stats_process():
>>
>>     is_end = ((++ar->fw_stats.num_vdev_recvd) == total_vdevs_started);
>>
>>   num_vdev_recvd is only zeroed by ath12k_fw_stats_reset(), which
>>   callers invoke only on the success path, and ath12k_mac_get_fw_stats()
>>   does not reset it at request start. A CSA is executed as a vdev
>>   restart; if a stats event is lost/late or arrives while
>>   num_started_vdevs is transitioning, the request times out (no reset)
>>   or a stray event increments the counter with no consumer. Either way
>>   the counter is left non-zero, and since completion requires exact
>>   equality and the counter only ever increments, no subsequent request
>>   can ever complete — matching the observed permanent wedge on a kernel
>>   that already has 8f153eb74546.
>>
>>   Happy to test patches — the AP in question does a CSA roughly daily,
>>   so I can usually confirm within a day or two.
> 
> Hi Mike, great report and analysis. I think the root cause is the unconditional increment
> on num_started_vdevs even for the CSA case. In your single-vdev case: after a CSA
> ar->num_started_vdevs becomes 2, but firmware still sends one VDEV_STAT event, so
> ++num_vdev_recvd reaches only 1, is_end never becomes true, and fw_stats_done never completes.
> 
> Can you try below diff ?
> 
> diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
> index ae874114dc51..83b3c68f328e 100644
> --- a/drivers/net/wireless/ath/ath12k/mac.c
> +++ b/drivers/net/wireless/ath/ath12k/mac.c
> @@ -11447,7 +11447,9 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
>                                                    &arvif->reg_tpc_info);
>         }
> 
> -       ar->num_started_vdevs++;
> +       if (!restart)
> +               ar->num_started_vdevs++;
> +
>         ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
>                    ahvif->vif->addr, arvif->vdev_id);
> 
a patch doing the same has been submitted:

https://lore.kernel.org/all/20261020213505.31624-1-birk.skyum@pm.me/

