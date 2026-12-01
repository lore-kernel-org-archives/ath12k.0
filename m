Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E3A606A320
	for <ath12k@archiver.kernel.org>; Tue,  1 Dec 2026 02:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V/U0oJR2;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NB78Y3Jn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J2l7H1Zy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1JqknzK7xDBDLZAfTjjF0n+Xp0Ad7WmbVTcWuyjotOg=; b=V/U0oJR2EZ1IAO
	1QCFPjEuxaLSv4iCsLHm7MUSzImGdKbwK4i/EaEJ51yprJ1Mbe0lx00X/FHcaSQDJ7njBU28MHCUN
	IHJoeiux2Fvb/ilhg0ZAbyuYqejlQhJwCy8IMmcNc8gOox0FYH0Ml/PvKjif2nKXW8JC9Hbre/aWY
	8h2I7ieharh3INTtfg9SZa/vx7ZRl1IBWjOC2XrobGsIZTGBnpyrcdOVYTVsLs2FSY16eHzvN6Mev
	3gMXVeYMGiljKG8O2lzMG94i2jBXvQqW3sosmwpn+vKsZBavi88eyxJlibXupUppaXyMVZLtfvJZy
	ymxCY4GQEX1diNW4mRRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDK3-00000006IFv-0RUt;
	Tue, 01 Dec 2026 02:10:23 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDJv-00000006IFQ-33es
	for ath12k@lists.infradead.org;
	Tue, 01 Dec 2026 02:10:20 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10WnEA3847353
	for <ath12k@lists.infradead.org>; Tue, 1 Dec 2026 02:10:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1JqknzK7xDBDLZAfTjjF0n+Xp0Ad7WmbVTcWuyjotOg=; b=NB78Y3JnHS+ufLtw
	RwyGDjsgXP1zobXUX2H+WHg8HLaA8vzI7vTh1OEuJDqFrQ0b/x5Jtd51i+pMvO6N
	mQqZWOdP0+Y3xwoBNqtkY+rCwyXi9slNgc1YX/Md2ET8onxYh1eyljHVigl5jKYi
	bhh0E+4d5zSrP8jGaJDQ7WT80TM9OMLI2DLnKGa1N++sTU8uhoJkGgEWh3x7gEI7
	rxiY1pHRWK4OheC19mCVbd19vdE8mbZcCF8amXGh7tf0TaVmE8JZ3Y6OGmU39i3H
	/AdNxAcpKwmSyuI/XwVH8rLDX58TnEbk3cN8yfht5S3ozxz+1kpbywZTJY8HQwJ7
	Zyubnw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793kjkx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 02:10:14 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f03a137f6aso95309945ad.3
        for <ath12k@lists.infradead.org>; Mon, 30 Nov 2026 18:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796091014; x=1796695814; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1JqknzK7xDBDLZAfTjjF0n+Xp0Ad7WmbVTcWuyjotOg=;
        b=J2l7H1ZyHujIrTyB/4J0wwkoR6HZW7gY3ZvohWOQ4q+gMPlgO7TIwF0+YqusSNmd0N
         i4TTY2XOMAa+0iH0KgBqzB7QJQy2uVVpYpfzxVuNC9BAFR+qYnQcPCq1sSKvF2wOCK4M
         q4i2XpM47/MnXJywgqUNXdM+8ImVsZLpDSgRksKYERokgsQNZRF1w2mMD/0ZBJBD0Hbj
         GUHJuYv8ZGM9Thx1jFZ5Dkj0mqrJyUgDiKJdC/+UhO14yP17TmVpKbHcb1+EYs6RBuMZ
         8HRYblf0LxTPyamUpofQqZsxFfU8ibZGDTfbMj5Yke5+ice703HtpY9stz7C2vEhPcVe
         hPPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091014; x=1796695814;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1JqknzK7xDBDLZAfTjjF0n+Xp0Ad7WmbVTcWuyjotOg=;
        b=E6qm6ovnC8bE8pN+E6Nn+ycqo86WOS3l6VDdW289r99TgJDLPLPgaukx1lqjHnCX27
         KaJ8SSomV0GSstPMS2OtAXiLA2tfg5/7cT9/ASwiYXyKnIUqy028iuk7wyqov0kZfebh
         uEzCoDx+VCquqHMQX5lleq0/IoZkL8a020uWSqR8OKvo72ednyIb78uAvj2Edj/ePMfm
         +DaxdMp97fRRU3bnIBSdB2i9xCJ+ZLjbsJ7MFxQikEwc+rZLo4/ljrj6C/LQ71RM29Kw
         nu5J+TqAA4AbdxZFMmYZ3ekAVfawYqAFfja0XLuSn2mPnXvKhcrNm+HYZ1xHLUSHrcbp
         8d1Q==
X-Forwarded-Encrypted: i=1; AL+hErFt3z1VtDpwvX72McL4jmN6mTYJF66XIz1ypn5LcrbK18C/rT3SGXtw1AcnuIV5D/ZaxzdEOhs=@lists.infradead.org
X-Gm-Message-State: APuU4Z8cFlPmuA85qqoqmFM0GcTlEQZIG/8B27MWHjw/jZZWZN5CVaUs
	QbCjtzIEHt0nyduidJ7DxF0HaSS0wcvJT+eY6WX7H4kTvURre4/Gi0wGKzAm07icayVF65jWNKM
	vSpjNTNcfK6S1WgyKZrxX/B+9L4iBmUu1dpSbT/Cucb7fqbTaCN5oZVsq3oagTEPw
X-Gm-Gg: AZFdTZeqg/+tTFkicW9QHR/OFU+Vq2uKNYw77VVaguI+ZkNCk+5E6p5EMSrhe9WPNtc
	OmOvU0NBHaJNRxSAaJm4c30OcUGuJiE/B90+ZIyW5Pq4bJO1Pl0JVwLy68uDXzWHEMjhWfonvON
	0/YixKQ8S9twCFhggqfc6krRZPbrhcLGplGv3c2EiMT+sxKUXeCKkYEdBb6Ormvre2S65QHUutk
	pRn6PF9dMbh7oP8vcwrfCGjy5zKaN5/s/C2d6D1dZS7L+Ds2p1tCGJo0oFhRvqMovkLpfJi8bLY
	zIbLVbDDb7yFKzNC2JM5xakLInTsG4GQTnT2t0izRH4T9KcTm5O7B3WbFw7yBBgYe3QUQIwOmrB
	M5jIVMvUNLWDmryD+1kaBZ+CITY2rvi+NpAlePX+M3iwKRHWffifMfySa/kJCTiTRYolQqz91Nd
	/H4SzrBacQqrWTE8fmM7Aup72+w7RoM4L72h4Cdj4rKIRX
X-Received: by 2002:a17:902:dacc:b0:2ed:3f47:9691 with SMTP id d9443c01a7336-2f03f18c744mr356362465ad.42.1796091013563;
        Mon, 30 Nov 2026 18:10:13 -0800 (PST)
X-Received: by 2002:a17:902:dacc:b0:2ed:3f47:9691 with SMTP id d9443c01a7336-2f03f18c744mr356362165ad.42.1796091013071;
        Mon, 30 Nov 2026 18:10:13 -0800 (PST)
Received: from [10.133.33.222] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42a6sm175657775ad.23.2026.11.30.18.10.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:10:12 -0800 (PST)
Message-ID: <648b9ad7-d77a-435e-8ca1-cba235726d9b@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:10:10 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: ath12k: board-2.bin entries for 12 QCC2072 and WCN7850 cards
To: Raw-IQ <raw-iq@raw-iq.com>,
        "ath12k@lists.infradead.org" <ath12k@lists.infradead.org>
Cc: Jeff Johnson <jjohnson@kernel.org>
References: <gBmR5y2F3Yq_RS_OAuo4qHeVhOzPpoxTpb74YNSuEtsYmWih3FT52_vvmXt0dZqtCJ_2u8qPMezY-u7AbkW-37PkQtS_fvvrYxX79HakE6A=@raw-iq.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <gBmR5y2F3Yq_RS_OAuo4qHeVhOzPpoxTpb74YNSuEtsYmWih3FT52_vvmXt0dZqtCJ_2u8qPMezY-u7AbkW-37PkQtS_fvvrYxX79HakE6A=@raw-iq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX2IHx1zmeNLUd
 Bs1FopHBD0sQDHMLeFePybfSYqIlDEOnFywOKuGvEVifuMOGKOO5zLHHZZiMWsZBghm0bDyD5iU
 R3avD3zyiayXCGKLlY/65Bv9eHcVb6s=
X-Proofpoint-ORIG-GUID: 4oiewPCaLgXwAw961mFGjoiVd-h1Cz9s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX83ZtHCqGotzf
 ea5I/PaMD+lxNHuRsPDw36ngk8Y7+HlMK9dC+RjSRlyxnzKG/z7J/Dg8qHBfRuq9ig03+OF3MGl
 DLhigHdf6QToFivzW5j68Z+6N8fwxJ9AZZntKIwqaEyqpNbtOVwm06W4KFeUJUQvkZ5zZKkrgbB
 2UVSZhxK55SM28YQXS/PDDgrEW2MNVM8BZ/Gsb+cppwq/z1JIquHVwiqgt3ONrsmZuP+MHhgZsZ
 8L8THPUAtIqQ9IxjzW7gPglp9qOdEqXJWyMPWJBcDdl26z5OUeOK6OjkESPSrobmhTG33Tr/NCC
 PC3A05ja5NaYY3hzM7I8teEILyGRau3SpQeAMVDh88sKV77GXeblH1dgTvr/G+Nk5XolteKWrBv
 ezqFU2ib4XFflmI5VUfs1t8bNWK/c7fTAL05jRdyb2GYoAdYmMsQljzbwp/oLqawsU+YIJZtTse
 IRNIiEg0NUlK1not1hw==
X-Proofpoint-GUID: 4oiewPCaLgXwAw961mFGjoiVd-h1Cz9s
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e2c86 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=gXTi0JvpuZcVZ48llK4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_181017_491513_C73F898F 
X-CRM114-Status: GOOD (  16.62  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/2026 2:53 AM, Raw-IQ wrote:
> In-Reply-To: <aaec7985-3e18-4c42-9359-a8eefe56729f@oss.qualcomm.com>
> 
> On 11/5/2026 11:39 AM, Baochen Qiang wrote:
>> Yeah, I remember this report and I saw the same VID:DID pair, but still want to know other
>> details to make sure nothing is missed.
> 
> Hi Baochen,
> 
> Just a heads up that AI drafted this message for me. 
> 
> The ASUS Zenbook A14 (UX3407NA, Snapdragon X2 Elite) has the same
> card, subsystem 105b:e14f, and also comes up without Wi-Fi. Its
> board ID and variant may differ from the A16's, so here are its logs
> from a stock Ubuntu install (kernel 7.3.0-31-qcom-x1e, linux-firmware
> 20260915):
> 
>   0004:01:00.0 Network controller [0280]: Qualcomm Technologies, Inc QCC2072 Wi-Fi 7(802.11be) 320MHz [FastConnect C7700] [17cb:1112] (rev 01)
>           Subsystem: Foxconn International, Inc. Device [105b:e14f]
>           Device tree node: /sys/firmware/devicetree/base/soc@0/pcie@1bf0000/pcie@0/wifi@0
>           Kernel driver in use: ath12k_wifi7_pci
> ÷
>   ath12k_wifi7_pci 0004:01:00.0: Wi-Fi 7 Hardware name: qcc2072 hw1.0
>   ath12k_wifi7_pci 0004:01:00.0: chip_id 0x21 chip_family 0x4 board_id 0xff soc_id 0x40292100
>   ath12k_wifi7_pci 0004:01:00.0: fw_version 0x100581de fw_build_timestamp 2024-09-11 23:52 fw_build_id QC_IMAGE_VERSION_STRING=WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
>   ath12k_wifi7_pci 0004:01:00.0: failed to fetch board data for bus=pci,vendor=17cb,device=1112,subsystem-vendor=105b,subsystem-device=e14f,qmi-chip-id=33,qmi-board-id=255,variant=UX3407Q from ath12k/QCC2072/hw1.0/board-2.bin
>   ath12k_wifi7_pci 0004:01:00.0: failed to fetch board data for bus=pci,vendor=17cb,device=1112,subsystem-vendor=105b,subsystem-device=e14f,qmi-chip-id=33,qmi-board-id=255 from ath12k/QCC2072/hw1.0/board-2.bin
>   ath12k_wifi7_pci 0004:01:00.0: failed to fetch board.bin from QCC2072/hw1.0
>   ath12k_wifi7_pci 0004:01:00.0: qmi failed to load bdf:
>   ath12k_wifi7_pci 0004:01:00.0: qmi failed to load board data file:-2
> 
> The variant UX3407Q is not in the device tree, so it comes from the
> firmware's SMBIOS table. On this laptop the
> Windows driver (qcwlancol8480 00685.13804.00110.00000) uses
> bdwlan_qcc2072_1p0_ncm820A.elf. With that file added to board-2.bin
> under the names above, Wi-Fi works on a 7.4-rc4 kernel.
> 
> I can test a board-2.bin on the A14 and send more logs if needed.
> 
the required BDF has been merged into linux-firmware.git, please have a try.

