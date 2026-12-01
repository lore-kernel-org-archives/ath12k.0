Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63DF606A31A
	for <ath12k@archiver.kernel.org>; Tue,  1 Dec 2026 02:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iP75SQyY;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XsDzu2QW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kVZgOrNK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x4g6ZKksscEu7B3fJeaNcnJNL6uTGZmX67ZP14ChopQ=; b=iP75SQyYMhDN9C
	3g88UogrskLfo4D0ZeA8Xp+LOTHPUIvZD+4j3n6ZMKT3QQw4HG8/6L6rqO345WbVh8EglC1BFPkDn
	X1v0Z2cHxkCZ2QmYXN81JP65DlWuK/q6FxNOMOuow8JZjbTarpOrNfbFSFdqPo8p6H8WBBNpLWBxA
	bzG1YS2ugsAy7uKOIA0GjWYFmG1bfojYNndt3pTecVXOItAkHJY7l11cKm8JRhZQztYDzGE6RiAFz
	cM5y+Uj/oGOYRQ1LZ+kL61f2ABnAp5jeHz471QsZARWZtnEhJdqB/8zXZfgvzTSPDJEdiehcwJVd2
	dLEq8mnZZEBO4HQk9IEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDO3-00000006IdU-0zc8;
	Tue, 01 Dec 2026 02:14:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDO0-00000006Ick-3BD1
	for ath12k@lists.infradead.org;
	Tue, 01 Dec 2026 02:14:30 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10Wc902550584
	for <ath12k@lists.infradead.org>; Tue, 1 Dec 2026 02:14:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x4g6ZKksscEu7B3fJeaNcnJNL6uTGZmX67ZP14ChopQ=; b=XsDzu2QWt4z1IFjh
	vKj+dH4gh2sedNyJ6OV9OzsToXKbJqziQ5diTCz+tbYkXlHVXL5/4UL1uHAYOx+N
	FlGKpyqxoVdmWGmooUSLOhUqsgM6WuBGa8bqQdwXTxpTaDFQjb0njrBgCtYtMd2b
	k2iDZWiQD8+p12wGvjdj3W9EQUcvbzGA8jeYQUKC3bwzE/CUo6uhR1YjGdveMilG
	3Iuau5gd4fpTKQ/EbpjLsMdS+t0guqzNdJP7xiBbzrbeEmWh8yn76NIRD6eE4dNt
	k8aAKVyQh8QjIxfBjP5l4g3Z0cW812BhHRPP124AB9pV96DgvzdC0l+sOzlso3Za
	MmU5Sg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx1dm4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 02:14:27 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b6463f95a4so8730843b3a.2
        for <ath12k@lists.infradead.org>; Mon, 30 Nov 2026 18:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796091267; x=1796696067; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x4g6ZKksscEu7B3fJeaNcnJNL6uTGZmX67ZP14ChopQ=;
        b=kVZgOrNKIqZi0AffAj92rmw0dK2DlrgCHgUzte40rSzWzTKS0KLURc73UAzUxXhubt
         dZuy4n2iFZU+aaElrF3KyrB+Vg9+u5VJ7baRNEcIft7xCR4FBp4wlx/sjr8DBm371ar0
         rKQPw0Jz7VCrJPS88kF4uLLJK+nMwfec8CkZbmFoXfvWtqwF0EfQUpdd/oksnW9Kv3Ql
         UHbVgnPbBKqM4qPzXgOEZgoPgeSLfA9OsPFJiWff9kPkU2oC+Yb3dAmsl3tijUrLOoAJ
         Bpe9vUZo0NOuEVuWCd7zzxLY9W+7mDiRgofW/Ql3Vvq5iU5/Bp+VcQfsgodskRGzNScQ
         zc/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091267; x=1796696067;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x4g6ZKksscEu7B3fJeaNcnJNL6uTGZmX67ZP14ChopQ=;
        b=0J8N8ZbyqV78l+UAbqaeI3zZgFzOO7O2VcdhY1JHekhmh8gzrZQgC4RqY8BXMpEPYh
         2Axf/CzgqxpEcSEQ7DTgGaXN9radd7pDaxsYXvP3Fu7VGpdku+RNDNj24hPEPojlmcCJ
         RWeB3n4O0VHT0qSEAs5u1rKzfQbKtcuXSVaUE9Ta7KOJOH4TAA4H7i2omCy2VfA0P+k2
         BinvbJ8rXTW53geqqJXOCll7fGQmaXzhSfCgNVOZElOjNplML7/BUF/B0sprRImPi8kD
         A7fr0xfEc1aMy0CZcDuwmWf7EZhhpio1POwI1+4o+iWf4Ig6XXUF9ypuLOVgpWT4gFmo
         QZUw==
X-Forwarded-Encrypted: i=1; AL+hErEwxr/+qjrpyT1H4Q+nGVdr02tSfFwQXSwgYX7kwOb9NUMKitiw4aYSn+am8SGPrqbvakQYGaY=@lists.infradead.org
X-Gm-Message-State: APuU4Z+eFkTd9oX+jMVL6xVDjdbirROCu3RrZQF/9sFNfDvI9363q0cR
	nhZ/j5Hx9GBqhpB3puUNg2l+d+Ta7pcXQLjz+nT5BIaJmky0vpMk4OT74fEMdaLo5vEJ4W7j7E8
	IdrXpPVTw6Bkd8IvOBvw4UC78N5QQtM8N4VKcLiy0HEKuEOUoIfF/6ntqXBbG9qZckjcsbKrZ
X-Gm-Gg: AZFdTZfdv/FpDpjSGq0c1IrshhBSgmK0VK76fHDM3UkKCemCfgf1XnhcN36t3Rz2YYl
	LEQ7qy/VRGtmXajuL4aKoaf5NNyymAJvjHTzCpd/LcUYX2uiCaUeA2QiJvql52cRso8pRddbQ/a
	YGWS/q0tbWQlN7hECLKSLU3xxjK47s4Rxo0vFJD9ak2lHkFHqzbNNdIdd2GFHHzd0Q2K+aEzQYX
	vnaJL3NvUfDlogn67mqUx85vKjmunQHPF6y2op3z9QCL/DH8icQ6jO5Q+Q2EpJR630ms0bwQvd2
	2xAAwz3WG7hBRF1Tds/S2DTvUTFGocMYURKO5QucLXv56F2MbgkhrjT8uiJcnk+XVAOC5/Fybdh
	RFEHBHNRzg2URmKZhv1h0PF1V7FL6Cy90xMzsmKs4oswpvjwBILyg6S3+Ll1nA2VMfixoh/b/Pl
	Z3YW0Viznw9bPa+hfaex5y8Z3gEN9KovRThPleoUJ8t0VU
X-Received: by 2002:a05:6a00:14cc:b0:8a0:681a:8f4a with SMTP id d2e1a72fcca58-8c87d8070b0mr33274506b3a.56.1796091266932;
        Mon, 30 Nov 2026 18:14:26 -0800 (PST)
X-Received: by 2002:a05:6a00:14cc:b0:8a0:681a:8f4a with SMTP id d2e1a72fcca58-8c87d8070b0mr33274470b3a.56.1796091266396;
        Mon, 30 Nov 2026 18:14:26 -0800 (PST)
Received: from [10.133.33.222] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4af1fsm19001793b3a.28.2026.11.30.18.14.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:14:26 -0800 (PST)
Message-ID: <c22768c3-8c48-4d6b-8e1c-4e523bda959e@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:14:23 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: ath12k: WCN7850: Missing board data for HP EliteBook X G2q
To: Tobias Heider <tobias.heider@canonical.com>, ath12k@lists.infradead.org
Cc: Jason Pettit <jason.pettit@oss.qualcomm.com>
References: <CAARv3RRwnmtaC7ZJVD0tEc3VVOWh8AaTpp+TuNzR+D1M-fQF-w@mail.gmail.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CAARv3RRwnmtaC7ZJVD0tEc3VVOWh8AaTpp+TuNzR+D1M-fQF-w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0e2d83 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=X-i0NKWl1Mpb32c1_IsA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: h8pa8ShoLpmRDIo7ftu3RnmWpSGHtQ1N
X-Proofpoint-GUID: h8pa8ShoLpmRDIo7ftu3RnmWpSGHtQ1N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX6piFTZKF3bpx
 WU0Qqed/sAjhYIZllU6VcqghfIX9reJ9ARj+/8FsQ9K8s+aTR638XTWTfGFKGQL9mbEx16bCFo5
 YgoC223rgH9AZC+6VZKlzY2iqt7XaT8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX+AMK/7vr6FNJ
 AHL77fE/AIbvFzcA2nJL2hRDLbuktFaQliW1r861bgwgNbsfPXGc87kYub9+oIFZ7btdDF3IsdY
 QPUV97K4acZxrxbBbKadJ2MK735SoxDDz8P3YcQB1v58tpAdNo/f/yWLHAcd/eNYmIxS16dBBfY
 yZQnQdxDaWV8SlRdFmgOnH4uoVgl8PvnSVFGOsHa5ttNn/vzeuF9Tge1/oTbFqW9IembOJBm6M8
 FaICcnFtmZRlFOZrNIsxqOoejHr5O/H3Qc3llNW8VHWCPM7eylOKPy9rSAje3SQs9pCBMkMZ692
 jVRCPVm1tXuik+jiFnawqL/Xtf+XwG0DcMxBOE1hzTTW/ozI8fX/Vei/g8aR5DmFkSviInlK+pw
 MF7OXxtIbqyi5464UOjWnaKrLvaBhEkMMG0ThkgJF2tblthVUJoU4XbVRDjgYcHOOwvGjF9Ogby
 kcRqBoiT602itkVSZSA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_181428_807095_C565BD43 
X-CRM114-Status: UNSURE (   9.90  )
X-CRM114-Notice: Please train this message.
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



On 11/18/2026 10:13 PM, Tobias Heider wrote:
> Hi,
> 
> I'm working on getting Linux working on a HP EliteBook X G2q Glymur
> laptop which is using a WCN7850 card.
> With the latest git linux-firmware I get:
> 
> [    4.939104] ath12k_wifi7_pci 0004:01:00.0: chip_id 0x2 chip_family
> 0x4 board_id 0xff soc_id 0x40170200
> [    4.939109] ath12k_wifi7_pci 0004:01:00.0: fw_version 0x1103006c
> fw_build_timestamp 2026-03-06 09:10 fw_build_id
> QC_IMAGE_VERSION_STRING=WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> [    4.958280] ath12k_wifi7_pci 0004:01:00.0: failed to fetch board
> data for bus=pci,vendor=17cb,device=1107,subsystem-vendor=103c,subsystem-device=8e64,qmi-chip-id=2,qmi-board-id=255
> from ath12k/WCN7850/hw2.0/board-2.bin


the required BDF has been merged into linux-firmware.git, please have a try.


