Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4D7606A332
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 01:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wDJ654Dt;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXNfe/pv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOi6NIwX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:
	Subject:Cc:To:From:Date:Message-ID:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YbI9ZkT20PKBZ9N39l8hFL3YOBjoItfIIVzEuztMVpo=; b=wDJ654DtvgiodjhrDGyY5AlqfA
	aBIj5YioC4jTgp5+TJWC2hz1r2lc+2k8R6RS1zutCGo3J8lyKFoV/MV/V0lo8CJrx1ewyDQHUOVO6
	R6IG6Jt0mEUNyTXXyV2k1W+pcsGo1uieX33J//RBkEHVFVKDHTrB/6+4Z2dz9LG5VbqcryM+VLnAo
	PbLMwiAtwXe+PUDVzBgcZTmY/33t90KvXMUmaoJeCiOhZKkZ7Ba/p4hV4UAyuBIqg37cTQTlQDVMv
	zYWkrNoIuqdckNARA0zrAN2x1poZ3pBpEOOvCtqJDRWi2Xzhs3m9D0xDEIs+gm6Otfb4onIJJwnas
	tO8Lt7oA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvdp-0000000D7mo-1Ie4;
	Thu, 03 Dec 2026 01:29:45 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYvdm-0000000D7mS-3qDz
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 01:29:44 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B306Y6R3876979
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 01:29:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=YbI9ZkT20PKBZ9N39l8hFL3YOBjoItfIIVzEuztMVpo=; b=UX
	Nfe/pv+e4pAj4MfUA8hTzK1E7l3xqYhYy7bk6wLRYcfOB/G92jOaKACVeHTnEvXd
	5wj+hSj3LSVVVRGdwSv+alaJQRVCNG+fL31p/bXuu9pY/qXW2a5tJVxkhXLbyvBT
	bl8U/jaF2YN2pxA/4o+nYQskJFtlOGeK9yXLrCaG/atBBnrRYXekj9ndMcfa2N7v
	55zTHrQqpyHq/07HacQ0Vjnz269bZexzMeoFZ27E6Y47YsEfS3EN2d7zv6w96dqH
	c4D0Uqc3Eexb4woxAGvCcpAmIUaVW++o3FMn1NfTjxhWHj9RZLoW+LRx4ZQSXaP8
	YKzSvS4zkvSS8NOUcyeA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56k6fh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 01:29:41 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f045e399acso125805535ad.2
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 17:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796261380; x=1796866180; darn=lists.infradead.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YbI9ZkT20PKBZ9N39l8hFL3YOBjoItfIIVzEuztMVpo=;
        b=GOi6NIwXeiS8JlVTfaWbzv31WnUvS8kELV0yR69H/xjWXGUXDQ/q3zXKasVj8Bbmq0
         WxoiLF0iWkOaVx+SNLuco+nQXXtpIJR5iYsShNIkZw4rkDvyv+se+/Qm6iQegMYtvNKX
         mYc8NKhWZ+/WrcRbbNXkrIVsc/RMPELrxP3BARxKNJMlTbXtuQw9sh9SfjKxZqVgqAxo
         srlgLVMixXVW5isDIEbgsh8gSdYpEJtvIA3U3vCCZGnzzKuIjvnnfRmL/DaqCDwA+AXX
         LVkRIGJI/Dczou6EN2Au8VfWlwrAldKcMOHyvBdA4r6SBi+8pjZ3eN345ET+1+KLzgqR
         Ws/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261380; x=1796866180;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YbI9ZkT20PKBZ9N39l8hFL3YOBjoItfIIVzEuztMVpo=;
        b=HwyKCBdHlGn52xMjBiVrmS5742pmmQN3a8PeNpgkyR1HLOQZlhLnJKthntB1P/Ut/K
         rK/+OTz/OFTiZQt8DCRM/fR4cYZpbVuVAvKGBdB5oZFyoM6lgknXHZWIbUSrlrssjPO2
         sq6pzCP4/O67/pcGWPBHqSIba0HoM3vlCcLIKx3TtqPS1mghMzgIp9RvvU1oraj3OPrg
         8jksUfzZ6ZPBA0eAzw81cN+grMFgG9e+W9tDs2I4/hpCB24xbkLG5xdMDxZYL/vxfRe+
         febl/FRceXQs02IFgiV4EVuGmminu8U1IPBVvw2WB1pyTwY2FnPl0pSYQZh1FlDETWwM
         g//w==
X-Forwarded-Encrypted: i=1; AL+hErEaLMBsoRtJzwvkvRXg6uSDPBnlmTvvYu3Fn9WovSlF/pT6DPzSn5gIbRRrH6isTIt6kMag7Bs=@lists.infradead.org
X-Gm-Message-State: APuU4Z8yuo52g11+LxQDGyFZHeVnVfAgGNn4TWJ+MZDEbRp89KgzpOcA
	WdN80Y72L3r8poclQ3g4U9KJ2NeB0WQ4JwSlqoC6/OaWmN+krq/EEsAbGUa2dqJytkASVso+gzA
	yCob78GYURtP1+zFS9DJTlZD0nCLzk6Ip6prTN1tdIDUVG+6vpczddtuYlmocGLr8
X-Gm-Gg: AZFdTZfhHU+n0sMZxPevNxur1pk6HUqm7Sx9yiKNTlbKnxRt6/rRrTlDNsfhuoYoq/b
	dqLkup0wphwVJeSGPkXMnrtA8GhSlScj6RIVKwUV0Qe6+XFJzV7tDVbRFRu8nsN9ZaLSelJH7Ir
	rkowpHHixmaz5rTIzLnUPNrFe8PBaMI/IG5wDeYwQViQ2d8e+j2i+L3uhHrXAyiTMcA2b/VvdER
	VxdNq/wvIhFM51GzsoBc/Kj693ttiSC0Ahr8SXj8ywpJgMOUjfJhEIs2tHEv7NGZe57n0qfVrPa
	WRsnJX9VYn9D1XWKwuFPscQnaD/lFZXwoNGhlEFF4FlMfBUU1bah1yDBig412TYVIWJLO5XV9FY
	u8doTNSPec6Qxz/6eH7rHYfSH+yb212K8k1Q=
X-Received: by 2002:a17:903:4586:b0:2f0:1f25:a4f1 with SMTP id d9443c01a7336-2f03f1cf6f1mr458594245ad.15.1796261379943;
        Wed, 02 Dec 2026 17:29:39 -0800 (PST)
X-Received: by 2002:a17:903:4586:b0:2f0:1f25:a4f1 with SMTP id d9443c01a7336-2f03f1cf6f1mr458594055ad.15.1796261379370;
        Wed, 02 Dec 2026 17:29:39 -0800 (PST)
Received: from [127.0.1.1] (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120016sm211352935ad.58.2026.12.02.17.29.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:29:39 -0800 (PST)
Message-ID: <6b10c603.0695fad3.107196.47a7@mx.google.com>
Date: Wed, 02 Dec 2026 17:29:39 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: christophergriffin05@gmail.com
Cc: jjohnson@kernel.org, baochen.qiang@oss.qualcomm.com,
        rameshkumar.sundaram@oss.qualcomm.com, ath12k@lists.infradead.org,
        linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/6] wifi: ath12k: fix MLO capability
 advertisement and peer association
In-Reply-To: <CAKobHXAUZmEwOqNe8hjt34aXfTrqw4n9xBgYJ46JvgcVVQCZ0A@mail.gmail.com>
References: <CAKobHXAUZmEwOqNe8hjt34aXfTrqw4n9xBgYJ46JvgcVVQCZ0A@mail.gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwNSBTYWx0ZWRfX7IvQU7x9A+1k
 98U9QrKJMB3iWCWMaZiNXcy61nQY+awJvJ17e/sBYaKj1Im6ZREhsmlM/cqxXkU6ASseNDlIlZ5
 X0Am2OzNDaxw5Bq8te2tvQbQVYlF0Jtvzbd/CzdfCkgu8OB/fzhDhSAMmId29DM8eo3IHKUHv2+
 hEi47JVQwU/EqWVUAwNHpC3dnAd7iTosxevOKqMsjEmIGrhsy5PByLzej6YUBLDA8UkvTbq67Sn
 9Vu83ZDQrzlq70vQ7at0DkYuBBPkutS8q4FBqrW9dLLlwYCtd7Wdg04kXji6gXXIgUaCs6qTNis
 YYzY2+hSgkqSTq/dQWifjjM4ixZaWBin0SHavjeD+78IvhKrKBwf+46bvTp9dOWCgU/kEpXBFOy
 HqGla86OUDTXJBUToTkoj93ccP+q2oxzDj5SNpc33pKPxaDsRGz4audFkB8Qig+EpcP8VGIXRX4
 rg66EmXkNu/1ter4CnQ==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b10c605 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8
 a=z5DgdikIm05F9_nAy7oA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: RY0-g2eODGrLOaHjoqNSjR87ugv8a8fk
X-Proofpoint-ORIG-GUID: RY0-g2eODGrLOaHjoqNSjR87ugv8a8fk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwNSBTYWx0ZWRfX5bd8+HKk4o/d
 GPJc6LGf98icUl+8SuKwELw/KFr9DyreLZ8BzpSE62rc/eZi5gEHtAjUDUTouyJfjNtlWPLBEFx
 epbUdrhk7wQdDUxZiQ9Ricq+oaNxQUs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_172943_072216_62CDD9FB 
X-CRM114-Status: GOOD (  21.13  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>


On 2026-12-02T23:34:44+00:00, Christopher Griffin <christophergriffin05@gmail.com> wrote:
> Hi Hangtian,
>
> I tested the series on QCN9274 as a non-AP MLD across chips, which may
> be useful since the posted tests are on WCN7850.
>
> Setup: an IPQ9574 access point (Arista C-460) with three QCN9274 hw2.0
> cards on PCIe, joined into one hardware group by a WSI ring in the
> device tree, so one wiphy with 2.4, 5 and 6 GHz radios. I applied all
> six patches to the ath12k in OpenWrt's backports 7.2 (Linux 6.18.60).
> Only one hunk did not apply: the wifi7/hw.c hunk of 2/6 for a hw_params
> entry that tree does not have. QCN9274 hw2.0 gets
> mlo_max_simul_links_by_num_radios = true. The station was an MLD on the
> 5 GHz and 6 GHz radios (two chips), associated to a third-party Wi-Fi 7
> AP MLD over OWE.
>
> Results:
>
> - Advertisement. In the Association Request's Basic Multi-Link element,
> the unpatched driver sends MLD Capabilities 0x0000 and no EML
> Capabilities. With the series it sends MLD Capabilities 0x0022 (max
> simultaneous links 2, from the three radios) and EML Capabilities
> 0x406b (EMLSR supported). Writing 0 to mlo_max_simultaneous_links
> and eml_capa_present takes effect on the next association: MLD
> Capabilities 0x0020, no EML. The AP lists the station as STR and
> EMLSR capable with the defaults, and as neither with 0/0.
>
> - Throughput, iperf3 TCP, 4 streams, 30 s, both links at 160 MHz. In
> the same boot with the same driver, changing only the debugfs values,
> uplink was 2.15 and 2.16 Gbit/s with the defaults (two runs) and
> 1.75 Gbit/s with 0/0. The unpatched driver gave 1.83 Gbit/s in an
> earlier boot. Downlink was about the same in all cases: 2.1 to 2.3
> Gbit/s average, about 2.5 Gbit/s steady. The AP split its downlink
> across both links whatever we advertised, so I read the uplink gain
> as coming from 4/6's peer-assoc link counts. With 6 GHz at 320 MHz
> and 5 GHz at 160 MHz: 2.50 Gbit/s up and 2.54 down (2.7 to 2.8
> steady).
>
> - Stability. Module reload over the running driver, six associations,
> eight 30 s runs: no WARN, no oops, no ath12k error.
>
> Side note, not about this series: with the station split over two
> chips, device_dp_stats counts "Frame OOR" on both chips during downlink
> runs (805 to 3,394 per 30 s run with the series; about 12,900 in one
> unpatched run). TCP retransmits follow it. I have not looked further
> yet.
>
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
>
> Tested-by: Christopher Griffin <christophergriffin05@gmail.com>
>
> The test runs and this report were done with Claude, an AI coding
> assistant, on my hardware.
>
> Thanks,
> Christopher
Thanks for sharing the test results Christopher, the debugfs entries may
be temporary, I raised another set of series extend NL80211 interface to
allow userspace (wpa_supplicant) to override mld_capa/eml_capa which is
under internal review. Please stay tuned.


