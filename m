Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B634C606A31A
	for <ath12k@archiver.kernel.org>; Sat, 12 Dec 2026 16:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pa1QM3Z1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C+poSLYY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q8yxvgdw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2jIsG9VHSkxqoco6X5B/K/YeYp/Tc9U/AZ9pN4/Pfgk=; b=pa1QM3Z19hRmkb
	5aD3ghsznRxwFprOzg51b+wg91UhO6ziTh3oiJKzcwNs1t6RvJ8Kut5wqxIPn//Az1pD5Gf80oIrN
	pB8n93FGVl8iYulxDdl8sz6n2w+6E0aE/MQhO+UqVzZe3OClCgvc7tTgktVkCF0HvWrM6vQNYU2M6
	CjEU32JIgErzuRpWQlM/cVBPC2g7vFpYdOJTsCO9als2sEnIcw/DwDWzlMnd299B19cJHJ/91bA5y
	1s1DyTF6LyB0Jszs+++BGGUiGbK6P+kZC/2IMnunUdJ0bvoTwvU4goZjdXVJ2S5XqAQHM/foSeJOG
	/C+8AD6u5apPtEY2fO6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPxP-00000003Jgp-3ghy;
	Sat, 12 Dec 2026 16:28:23 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcPxM-00000003JgM-4BGu
	for ath12k@lists.infradead.org;
	Sat, 12 Dec 2026 16:28:22 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58Y7P161207
	for <ath12k@lists.infradead.org>; Sat, 12 Dec 2026 16:28:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2jIsG9VHSkxqoco6X5B/K/YeYp/Tc9U/AZ9pN4/Pfgk=; b=C+poSLYYzaAf/rJK
	W4y9LcIH+pOGq07ucAIRyxMiv7Xxy/PGEw+Jht0kMGRI0wZ6XqfH7L5Vcg4Q4mQB
	sySqUqQi+VJNHzD/fwrJoguSqvl9t1m++Ycac7F7AdhfK+06ZIwndLsZUcQy8pqe
	b+mAx9f1rKzoPX3GJRun7rCdLX9sqWA2RVoBhkL+d+uObPdCt9KolEFC8Tt+2cFi
	jgjB20QH/WIhaVpC2VodSZVn/6zHy56Pw8LRMas+hVQsj7YVsBsVXmSBn5H8BJoJ
	eF551WHHNzvRO7/pvqhiiaLAL/DV2Sfq2tzZ16A8Zy8uMKbU2uB21nXSadiji78q
	VDU+sA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq12jb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Sat, 12 Dec 2026 16:28:20 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387568f8f14so2138193eec.1
        for <ath12k@lists.infradead.org>; Sat, 12 Dec 2026 08:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797092899; x=1797697699; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2jIsG9VHSkxqoco6X5B/K/YeYp/Tc9U/AZ9pN4/Pfgk=;
        b=Q8yxvgdwur8LGV53DUse0N1OsylHTPSmqMwJyQuEdGKRvH8HJONLM4uxc3JKuO3+za
         RqJ9jHuB90iBtDvrdwCoB8V2dkVKD8eYqwqoyLTjnfcODCubdAA3EIz+uHsLMRFtwkR+
         BWNZ/ge05xJDmY0xlMKwzqtSRV9R5XiYjFs13XeYEBV+PFsdwdzg8Zg0490lBHqJG2Gs
         vr6+/5faNwrA3Cta+EfHDxnIgXTYYwuYPIT+Ee7m9npmXln/s2nJ4ROZZAKhX2k1ytmn
         MdL7otlxrXXB922zcQU1oulUmm2VoV+vWYdhPxB4nQ0x8hS5vEMMYhKOLq9jw35zTNLG
         NHEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092899; x=1797697699;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2jIsG9VHSkxqoco6X5B/K/YeYp/Tc9U/AZ9pN4/Pfgk=;
        b=PklI/zXJTh/R2f6USiGAzTkyG+40JPpGyamfHDpQKUCFaXwTNj2f+wWPpFNlQfAQXU
         BsU2HpdI+FoAx8pQciH8iXqPLz9k+IsNRoAo0zVDdgIvEIdZ1eQWuorgqau5z7/3meut
         cZ6EM8E/WNdRHWGFDuXOrrsXT+PxtNZ6J2CXyRBgY/pmaN24+E3omQHROOZlK3Qbe7H9
         OU74z4R8wbEgumm7bBzfY7qxOOkyhseaqq+Pgcr9z5s8Ly9NrtceSXcdtiUbAFeTUBCD
         S8R+QnUV7g6jfjfmVveZUp9w9OgU0E8diSVRShtOYU3PZLTFnOtNEAXLOyF9vbUeVkcl
         w+3Q==
X-Forwarded-Encrypted: i=1; AL+hErHgWM3nFKaHNAYfq/MHI+4ImBMBK1TYKKp5Kebe+2VIEbZet8PpuRm8NMIuTmvfMEiq09GSkgE=@lists.infradead.org
X-Gm-Message-State: AB4q+uHjgCDDS8LvLmyaRSivIgqUCDBLFAFeZDn4B7vIJnLUCc4VX2Hq
	vkc3Y7tQLl1A/yH3LMHHfifcqpjZSTGM3ZctQxad7xXnWhJt5/ACv14i5nBirfD31NlyjBacW3A
	Um+GPQ2aIUWlE7/SZjM7MquzMIsZ4vS7hH8KmWhUqCJJFXCB0O1kvCwV+vJE88z0UGQyOAy5P
X-Gm-Gg: AZFdTZfJ88HE5epK5SV/6dKaJ8ZhdA1/0uZza2GDi54yKxRDM7eUXAm3tgFcPZV0aSg
	MC4uyIT924vmut3uZgTgNl6xqJt3S6OX5qjCLjH7IcSerHvPRV9G0Ek/8TMhxTnZMp+Y+YOBqSQ
	Nwc826AbvI9y2n76mCHLLuu8Z+WK4+kQN6NqKrEXAOLr5C1QFGR4BJYCIZ1vmpAyO6Kfi3T9b4m
	DQ5bzm1Gm0MjdPMMi9h+zuCZV2eG4C7b81OmeVEgjmWsp6eknL4pw7zoNaL57ONvs0jEF/6Wj0B
	tCVAJc6X71rGmS6QHFgyLpaarbWQJnfOsgulrR0rQd2Zb8FgAzxdLtp2ran5XgTuCpfVE5b0oWW
	TE2mcE/rDFGjD/nUKMdCH/pvOIPdWxt+bsWQMtMoRqdkKl9dPn/ue9qj4ZvK1g56dvmclQw/o55
	EIIM7cQJvAW+4NOcjpet3MYzOxNCo6Ojw9zT8y9bs=
X-Received: by 2002:a05:7300:1485:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-389fc93a7admr1260568eec.16.1797092899181;
        Sat, 12 Dec 2026 08:28:19 -0800 (PST)
X-Received: by 2002:a05:7300:1485:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-389fc93a7admr1260538eec.16.1797092898464;
        Sat, 12 Dec 2026 08:28:18 -0800 (PST)
Received: from [192.168.1.20] (39.sub-97-215-59.myvzw.com. [97.215.59.39])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7736b59sm9362295eec.29.2026.12.12.08.28.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 08:28:17 -0800 (PST)
Message-ID: <64b4af8b-f48b-4252-a07c-95b69a70240d@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 08:28:17 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: ath12k: WCN785x stalls ("time out while waiting for fw stats
 done") after AP channel switch, blocking rtnl_lock users
To: =?UTF-8?Q?Fran=C3=A7ois_Bouchet?= <fbouchet@pm.me>,
        "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>
Cc: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
References: <YaMqv8hcdyG7wvXzU0PvKiXimfTGLYy62IQGU9pCD7uQsFpYjTa7IB7IlpCKdxIHQRxxW3rZJxLrqLebsvGElVbjxdolQzxeO4YBq0vBbD4=@pm.me>
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <YaMqv8hcdyG7wvXzU0PvKiXimfTGLYy62IQGU9pCD7uQsFpYjTa7IB7IlpCKdxIHQRxxW3rZJxLrqLebsvGElVbjxdolQzxeO4YBq0vBbD4=@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2NSBTYWx0ZWRfX9YVCyqVjOpSU
 vbjXGJbhriLYyR4awrxBiP9PaG96PDD+HPDmF6+AWM9KMr/+7V2RSTbjTLRPmYzsYbA5Oy5/Tud
 zEAZVvHjwJagwCHDq1ly+WZxQK6JWSsACDl0kRjHK3obXyxgY2MyLsqXQcU1OV4AbHkeBdTktEi
 suvemGVMbhW1dKS6bg3q9LRLE7KXd2ODusqW/aqQ5Mx5QDp0UyMHQRxS1sghz7J/QjIOi6aeqV6
 3VDQjy6hppmzjhaGtSTlxxdh6iifv287k2Ij565KK0375cpBFBQMzoNu8rgrIA64LGr2Jr9KpRT
 fgBZ0T3i3a9mN2WDeh9ZH6dhP65/tbpwnqdoHxuRr7cI3bKaqZ08jsakypp3NJJdr1vT1IVrxuL
 CvmTDhpdEt7vCxXADOAuaIuYFuS0SgRt+QnDQqgk2aZctcmcEdov/HURNB2dvgzWtjRxap6xqW7
 0R24aDV31QTsAZBrtfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2NSBTYWx0ZWRfX/5VZD0iP58O4
 Rr/c2i2N599oCb2zjFmnJ2R87/0zasE0ccCS2sSmymT3rwUQ6i5ur/3xwYLzi3ubHe3QMg+YSW2
 09vJ8DK1yalzxT0BYjx788LKtCCJFCc=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1d7624 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=7UwXyAtrHAWG9Tdc5CO1EQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=bPoFPvW3rPCvA-k4O8kA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: JlmC6j6nP5tHw9uCeIyIrwsKBoHC-jz6
X-Proofpoint-GUID: JlmC6j6nP5tHw9uCeIyIrwsKBoHC-jz6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_082821_051174_D47FC167 
X-CRM114-Status: GOOD (  14.21  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 9:52 AM, François Bouchet wrote:
> Hi,
> 
> I'd like to report a reproducible stall with ath12k, triggered when the AP performs a channel switch (CSA). It reproduces with current firmware from linux-firmware.git.
> 
> Setup:
> - Card: Qualcomm WCN785x Wi-Fi 7 320MHz 2x2 [FastConnect 7800] [17cb:1107] (rev 01)
>   chip_id 0x2 chip_family 0x4 board_id 0xff soc_id 0x40170200
> - Kernel: 7.0.0-44-generic (Ubuntu / Linux Mint distribution kernel)
> - Firmware: first seen with WLAN.HMT.1.0.c5-00481 (2023-12-06, Ubuntu linux-firmware 20240318); still reproduces with WLAN.HMT.1.1.c7-00108 (fw_version 0x1103006c, 2026-03-06) from linux-firmware.git
> - AP: Freebox Ultra (Wi-Fi 7), two 5 GHz radios at 160 MHz with DFS enabled (36-64 and 100-128 blocks), MLO disabled
> 
> What happens:
> Whenever the AP moves the client to 5660 MHz / 40 MHz (channel 132, presumably after a radar detection), from either 5 GHz radio, the driver starts logging "time out while waiting for fw stats done" every 3 seconds and never recovers. NetworkManager ends up in D state and the desktop shell blocks in rtnl_lock, so the whole GUI becomes nearly unusable. Disconnecting and reconnecting does not help; only reloading ath12k_wifi7 restores normal operation.
> 
> Four occurrences, each with the first timeout 4-5 s after the CSA:
> 
> Old firmware (WLAN.HMT.1.0.c5-00481), AP on 5320 MHz / 160 MHz:
>   Nov 15 17:45:54 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5660 ht_enabled=1 ch_offset=1 ch_width=40 MHz cf1=5670 cf2=0
>   Nov 15 17:45:58 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while waiting for fw stats done
>   Dec 10 23:06:52 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5660 (same parameters)
>   Dec 10 23:06:57 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while waiting for fw stats done
>   Dec 11 11:30:17 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5660 (same parameters)
>   Dec 11 11:30:22 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while waiting for fw stats done
> 
> New firmware (WLAN.HMT.1.1.c7-00108), AP on 5640 MHz:
>   Dec 11 17:45:11 wpa_supplicant: wlp7s0: CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5660 ht_enabled=1 ch_offset=1 ch_width=40 MHz cf1=5670 cf2=0
>   Dec 11 17:45:15 kernel: ath12k_wifi7_pci 0000:07:00.0: time out while waiting for fw stats done
> 
> Tasks in D state while stalled (ps -eLo stat,pid,tid,wchan:32,comm):
> 
>   Dsl   1409   1409  -          NetworkManager
>   Dl    2622   2622  rtnl_lock  cinnamon
>   D    44413  44413  -          kworker/u64:5+events_unbound
> 
> This may be related to the series "wifi: ath12k: harden stats/rate handling for WCN785x stability" (Feb 2026), which shortens the VDEV_STAT wait. In my case, though, the firmware seems to stop answering stats requests entirely after the CSA, so a shorter timeout would reduce the impact rather than address the cause.
> 
> Workaround currently in use: staying on 6 GHz (no DFS).
> 
> I'm happy to test patches or collect more logs (e.g. with an ath12k debug_mask).
Can you file a Bugzilla ticket so this can be tracked?
https://wireless.docs.kernel.org/en/latest/en/users/drivers/ath12k/bugreport.html

