Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F85606A68D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 16:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hzh74Lcl;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=au0kudWd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hj6QvgVP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PAmS8WOD5Jzr9LkSoPPRFqwF0avUyyV9JdcIFJHvtKo=; b=Hzh74LclHe8Xmt
	19odrIAixlGz4FAu5KCnDRXhlfgdQrUrZAPgsoCk5Dy3HrkpNtQe6z3OWVnJKY6VJM6VHmm2GXB2B
	11i8IrgUW5KX+CJRcJbavLOPBXJdUxJ/qoViO9+VeJiKl0YYPpNJOotJ10/ZMbZPZNqKPF+ba3cQ2
	t0frE7dwCxgk0tGv8oKeqgAiKxFQ1UkTfNwtkLN2X7DiQc/5kjBEUKabnxF9xQlnx4f8jBP7AsCj5
	56BbcwDsljdIU4suJUzVMk/mJuS2zfOf6e7NhMDhYFdiPYFqwXciBUGukNIFt2fTSG5/WJ3Rn0S3M
	/ZVzqA0OYT/ElU8Twnnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeb4A-00000003CkO-1clK;
	Fri, 18 Dec 2026 16:44:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeb3r-00000003CUj-3qRS
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 16:44:05 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtwEx755580
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 16:44:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PAmS8WOD5Jzr9LkSoPPRFqwF0avUyyV9JdcIFJHvtKo=; b=au0kudWd45CmCQOC
	2AxScSkTRR33gkjJsDmC6RM3Ee4C6qgcYS2LbOzYFA7hXYeGQqwFeIOzZXz6nG2N
	8a/h+GA5ehIEMz7pGE5L5rcc7I7xY1lWRG3b9zWP1Nkjn65ZBHztaCq5LgFNC80U
	d5yLjJ5aXK/DCr65BENKHrG3NeZz06C98RwILDTJJyWvm25DhMupqS5GIVkd0f8X
	3A/NmnUkV4+zmAoT+oQHZCL0UgRdUgTJ8TL/UELJZgGqdR7Yh+hdQmblKDUAw+Li
	JBGDrWaL+hlDsApDrYo5jXU85DRs6i25ijbenZQXonxYPSSrpvoDOVF7Q3u0sR9E
	V60p9A==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0wd1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 16:44:02 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce412136b8dso247395a12.2
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 08:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797612242; x=1798217042; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAmS8WOD5Jzr9LkSoPPRFqwF0avUyyV9JdcIFJHvtKo=;
        b=hj6QvgVPTxBHtmfqFpjuSeJBO4VhVn/JXPl02priQ5JqnWGDGSNY0kyIsOkVGHG5Qm
         ehChAL2CxFjWjGrZniS8rbRrnB4nkynGedhx72XZwaUKwx6zx4comyl2tLHGrJ9LixUE
         nwlw3WtltFvae31wFrdeIupdOXES6X/eJ8E597girQ9kdJeoiJQEMxT6FXarnwL+e/Ym
         ShPRaTbn2qo3FybddNOsu22yepyshmo6HXhBfKu4270vHp/0GAoG6tycZUWrTvYKJC89
         eFQYRgN5x8jYlo3H9o/Nl/jP7GdumAngHv/CTYO4UCltawRGk5WLHC8swE9LYaATem+6
         V5ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612242; x=1798217042;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PAmS8WOD5Jzr9LkSoPPRFqwF0avUyyV9JdcIFJHvtKo=;
        b=luQLzfPlENmIvZ/6+fXfKUVC2sq9u4WZYHBZfDK2PDfWKceYelvrGzPrqP7Jcq1Yhp
         U2+tXQdtPR3gEdgS6c4TH+sbIAud8ZSHahVr78rQ7dCtt0RkO2hDOd/tq+0XlFMZKsiu
         WWlRwlmv3kB27VJlwuuYAMspeGLoR5T/S3cx4fxRYEv+GcTNxI0x9Ox8FH9FPKQD5gh0
         w8N7+8sl/hd2jTku7uArlR+Zn4FzPMXuqI0dcQ6/AhZf/azOhSZwyyfMEUpadHgq7Z5B
         Szj21PHT0vkIZp8GUwmLYvBMRu/itTWFSZm6GWfmuzv2Wsm9qD7pxHXQ6djak5Ck+Que
         ZLPw==
X-Forwarded-Encrypted: i=1; AL+hErE4v+mt0b9G3C0OMicSqPfKSez/0UUgB85+TfSCQdW9SVpaVA+Wa172i9Ql27mSbrklmIW5Pw8=@lists.infradead.org
X-Gm-Message-State: AB4q+uHsT6zK+MkdnYslRmhK0oRfe4+/h5Xy1cE/dr1u0vdzGopxPDUF
	p0P211SLz782q5sUYPUGmz1Rx3gJKaCZW8RUsUIhf8iZwnqyp5gM8MDjUuVpsny5GEqPu2u/xNp
	vQn5jF7lKgtviVvHMI8PhhY5s1Gx4aewq71c4PlmMxmyf5Sjxax+avTPn4MLNsvlR
X-Gm-Gg: AZFdTZfr5fmhlkmG8scyeryHoJKc/0I0xB7y2sXxbtIGt1Wh36IY4P60SRT6VQfAag9
	NOHDoq17wgc8LTvznJ7kxgvt/04pX8ll7M4p9OVZK+1g9O20kXVoLayzMbs7nT68U21skeGP43g
	x/vZRkGRxi2ixpFwxPn5GbkyIs+glkEpcU1XqzHw4Gp7FHvZwc9t/Ge+7Z9DdX5Zqrjr4SkoC7z
	ASlD/inUWlpt+t31NRU3wV0JYPkdg3A3gkJxEyI+5p73/UBGlIwWFWKSkNALIvASTzIzJ5ysfZa
	6fCsN3jq5ZbdSxPePS9H7pHuXXTPunFnRqEySQkKQap5AirNWCmptzxfuw9y6Qmt5Igjauw+qbR
	QACCSAk8Nb3UMUXsQhUz1HSmWD3v2BOBBB7lCDO57qWTtwJX9yGc4458klvPA6Cqj+6VDQ93CNv
	D7KOty5Flawf1FtIPtLZT0Ow==
X-Received: by 2002:a17:90b:39a5:b0:3b8:4e7c:ad79 with SMTP id 98e67ed59e1d1-3b98f6ad5d7mr2244891a91.37.1797612241722;
        Fri, 18 Dec 2026 08:44:01 -0800 (PST)
X-Received: by 2002:a17:90b:39a5:b0:3b8:4e7c:ad79 with SMTP id 98e67ed59e1d1-3b98f6ad5d7mr2244871a91.37.1797612241172;
        Fri, 18 Dec 2026 08:44:01 -0800 (PST)
Received: from [192.168.1.5] ([122.167.99.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a91253sm291875a91.10.2026.12.18.08.43.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 08:44:00 -0800 (PST)
Message-ID: <0c6da4c4-3957-4feb-8dce-ed2de3b571f9@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 22:13:53 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next 01/15] wifi: ath12k: pair DP MLO initialization
 with teardown
To: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
 <20261218113907.2492733-2-praneesh.p@oss.qualcomm.com>
 <a1537b4f-3a53-488c-aab9-79aa73dda595@oss.qualcomm.com>
Content-Language: en-US
From: Sriram Ramachandran <sriram.ramachandran@oss.qualcomm.com>
In-Reply-To: <a1537b4f-3a53-488c-aab9-79aa73dda595@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b2562d2 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=k2VTT+iQtd27DVfHp8YgzQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=G_ssCJIlbm_1mMCFyXgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: JnnOX2aEYS3_T85U4fvy-EOBb4GykKNv
X-Proofpoint-ORIG-GUID: JnnOX2aEYS3_T85U4fvy-EOBb4GykKNv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NiBTYWx0ZWRfX4YaQATEo790I
 KxP5JFDjJANyT+ro7HlSwOusnegi1bNA/0AMWRpcExy2VSZlLxmmM4UBG5TTS2aWFiaBiIImmyp
 ovahsHs11/m+xUh2i2hDQJZkyxhePamrM6GQmmGn3C9+HPzTGPh+8zHFVPtBT0lPfQCRmInvzMv
 YohGGojGrLvfZe0u5XaFc4+AAPjm35HeJ/pXhl/HVtLoKU3PoBc0+CaK+GijmQUsKaUTStYvIoE
 3q7TddBJhwaXVKSFwykZrPu7ikk0FBgUJEG/WL4SdpL0R3bBHCGkXnFHnZ6fBbOndsC7do43h9L
 /IJXHaZOkoB4k/ldTrqoJJ4u3eh3I2WoZM9tYrVFAYwLyrsFBm4rDiFKBnPkNUecdosxJNZ3q5R
 ajykOHBgmSCzMBVn/PBx9vf08LpEPuew1qPChASYDauwNGP0NWaMgruATiy4zb0VkHIv44/K8kF
 Zp/cZ2/wJAzBYYqFnQQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NiBTYWx0ZWRfX/b/k9ChySRcr
 WPqcf6w9qdzF9G5yrjmpTOUTaoqN+HLI2ptYgDKav/HU9cO09LyBEsBdKov0Ev6H6iV+eJvVhel
 /+p/kKlgcExlS1mL8b0mB7jpWn0ELXA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180066
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_084404_007399_99AE9C95 
X-CRM114-Status: GOOD (  13.93  )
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


On 18-12-2026 21:29, Jeff Johnson wrote:
> On 12/18/2026 3:38 AM, P Praneesh wrote:
>> +static void ath12k_core_dp_mlo_deinit(struct ath12k_hw_group *ag)
>> +{
>> +	struct ath12k_base *ab;
>> +	int i;
>> +
>> +	lockdep_assert_held(&ag->mutex);
>> +
>> +	for (i = ag->num_devices - 1; i >= 0; i--) {
>> +		ab = ag->ab[i];
> My review agent has a concern:
> core.c ath12k_core_dp_mlo_deinit() dereferences ag->ab[i] with no NULL guard
>
> ath12k_ab_to_dp() is literally return ab->dp; (core.h:1494) — a NULL ab is an
> immediate deref. That ag->ab[i] can be NULL is proven by the siblings in the
> same hw_group_start() call path: ath12k_core_send_cumac_config() guards if
> (!cab) continue; and ath12k_core_hw_group_stop() / the device-setup loop both
> guard if (!ab) continue;.
>
> If valid, my agent believes:
> ath12k_core_dp_mlo_init() (core.c:1156) has the identical unguarded
> ath12k_ab_to_dp(ag->ab[i]) deref. The fix should add if (!ab) continue; to
> both functions.

   Hi Jeff,

  My understanding is that all functions called in 
ath12k_core_hw_group_start() (including ath12k_core_send_cumac_config(), 
ath12k_core_dp_mlo_init(), and
  ath12k_core_dp_mlo_deinit())  do not require a NULL check for ag->ab[].

ath12k_core_hw_group_start() is only reached after 
ath12k_core_hw_group_start_ready() returns true, which checks 
ag->num_started == ag->num_devices.

Since a device can only be started after it has been assigned to the 
group (setting ag->ab[device_id]), this condition guarantees that all 
ag->ab[] slots are populated at that point.

The if (!cab) check as you have pointed as above in the second loop of 
ath12k_core_send_cumac_config() seems to be added as a defensive guard 
while coding,

but is not strictly required i believe.

Please let us know on your thoughts.
Thanks,
Sriram.R


