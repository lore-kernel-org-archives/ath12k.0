Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E00E0606A33E
	for <ath12k@archiver.kernel.org>; Wed, 16 Dec 2026 20:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=06QvwRnT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H9Sq7v5c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jXQ0CPFk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ChBErLpFkwzppEfme5nNT940EUq1zaXkK2LtpQonL4A=; b=06QvwRnT4sDaTG
	UQmi/ZS/Vz9XYEk/0bRRhsytOsKJ9/IE1Uiwq7XXE5bN0K30E2jt8ZZUeYib4N4ldxWuUT+7AdFik
	hEd8Xe1lgD3sWwzz/HYc8Lx805jiBndeKZj83oOrWzB+p4okxBYHtGS2sxVoxYv9E1dYOgera+eBd
	u8e99ik6knJ2jZFzdF+4ADjQCUpvM+YFv4VItsIF+ln0kv65j1gpCSSONiRrQZiKi29FipgRYzB8N
	DBaolctY7qe1JXJTuqFxoIu8DmWgxx/QT18XaxRE57KDxZMuUftNZasLNf6MuGr8xs31w0cV5IIe+
	AOwIIGV3Uk/++4GNPU2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvla-0000000F7ab-0o73;
	Wed, 16 Dec 2026 20:38:26 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvlX-0000000F7a4-0uIP
	for ath12k@lists.infradead.org;
	Wed, 16 Dec 2026 20:38:24 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6Xia1242261
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 20:38:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ChBErLpFkwzppEfme5nNT940EUq1zaXkK2LtpQonL4A=; b=H9Sq7v5cLJ5glPms
	f+nY1FbZ8HBIDAg0TwovoI4t+ooYgOhFFdxy7gqon6j720fwN2eqL6QwkWneiAja
	N4yWVBrh6Cn5wm/YCEpS9gLqPg//BN0EbC1rk9EYEdVW2qYtwbn8T4LsOsbPtwgq
	bCX799TJ7KY6kfPhaQmRnKkUTLvmIIEoLAHePn/PykyNfdBfpSzprrGLshzqd2Gq
	r+pbaaIXzP/4Q6tfC5qNR/mxsWu/DLGNGSYyX7PAU4NmUXfazSII3QDqd+8us/P3
	GF12IHEiiBVoAUM9lF63+9N/za/YAIfuHVTPNs5pC5uxm7eUY+xOm/Yya9dyhaul
	7WJsew==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscstep6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 20:38:22 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b56c696405so6072710c88.1
        for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 12:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797453502; x=1798058302; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ChBErLpFkwzppEfme5nNT940EUq1zaXkK2LtpQonL4A=;
        b=jXQ0CPFkaJEhSlDV5FsSPrDkAuAvzLMC6dUjWqoP0fQx4lkJUv5dZrqBerLjNhZtkk
         tINjkNDkksVQJ/m05E79LJv1zaWdy8m2Cyd7ZwNQoi+1OtvYFPZDHWCUVT3cEWmMmqdh
         QiomrmCbYKt0wJIEdTVRvomWXJ2HWAzRWfJl8wweeNEZ85dMShNiIKTSzKzVlj43ssuN
         O2YMPnfaA2F/e5Viv6HWtkysPH/U5W36+jiVU4TF386ZMMNshSK+l9CEtiLPiAH1hTxQ
         R3DWno1izaeOLG8gHVbpsq/yibWF3TMK0f7uNyqEoj71/NiIAM+5OjKJXudFDUCmy5CK
         0iog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453502; x=1798058302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ChBErLpFkwzppEfme5nNT940EUq1zaXkK2LtpQonL4A=;
        b=ANHnPZb7qx4QoluXgJFZ+QRj9P1mI5Hq+HECd/FyAbACD+Mp6r1l8zl8mKkiNQ508J
         D6HK18AViPN5SruAgyhE7ecCih+4iNdGrq/GoIlXB35zw/ASljKIb7bkihAkwJ2cgk0O
         3nmZm7OGsWG+YV8wkNrR2rf6Ua569QAK7RdJlL4zAP6Ji4AMJKsWDRW0eKCwq/RKrEoY
         AaYb+8dAcAasnDc4+vNZ15WcEv7LNnppIw8li2UHmP7CkA9iYKA5hUagw3jjmBiTSfku
         7U3SIvxDbKV09tekgDWooL6vgBkzweFrgAR11/fMFDVsVIfiFfMJssAKevngZiK/5/fL
         Dmog==
X-Forwarded-Encrypted: i=1; AL+hErHOw5nOmaXz69BuxcPzWPINNYEgiHnszbs1jDlZX4Ewnz0+ASElcKJgg1VBtdLcb0qwUN74ydQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uFNVn4QANsvnVy2N3Zuk0zBXCIYp6YiWFsHi2jTq5AMfw9MnxnC
	Nu3onCKBU53jrZOt5PBMMosRgSW3r/3KNjG3E+nQX+nA/4r7JfUQNPjlcXiRS03kuGpu2iOZaQh
	yh9B1HNF0aVP3rsYHdfWMi+GPaiHF8W1P+cwJmEHrLMAZygjkKz+5xU4Qsiwd4NmQS7kEvl6F
X-Gm-Gg: AZFdTZdNN6WhShnbcrukCtVRNkgvFzLDzIBxQK6gVAt9kYACK+6VG0zKFGuW7yGizAj
	J+ceRCxPOiTD+OrHdQ6HC4njo8PGkkxFZXD3Zw5fAFQfYM3+epHGYblL2NLO7sC/Blf8jCNmCxN
	dlYn68y207aluToZ5/DhaXqki+/fRr49r+q6HreG1YpV9Z9Enx9emBGCa6kh32eaYXTI1ljRvcN
	OosYvbuYYCmamWHLMR+f3U6NJ/CjJFA+d+m6hxKD27abKWOsfksXU8VgtsgNG7QH+gTRLoFsyzh
	MaRqU1Bnse4sqIgwfEXEAKzk1ebllGuAeg4w+Cr4JHtJESKqV7GBB3PoUZR6II0CnNlvmo7Vwmi
	zjLXFPkFPJ0VQ24ZvMdg/1+QFALZNtUG81bbk2Zu7+x4e43bwOS5DdC1UKVNXXlqGnUaTYT7P4e
	E2c2m9R2QqxhFTHmRML6NATjZn3bf+cQdUMnsUgPEBTzj9
X-Received: by 2002:a05:7022:281:10b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b85234adf5mr4064117c88.1.1797453501883;
        Wed, 16 Dec 2026 12:38:21 -0800 (PST)
X-Received: by 2002:a05:7022:281:10b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b85234adf5mr4064089c88.1.1797453501243;
        Wed, 16 Dec 2026 12:38:21 -0800 (PST)
Received: from [10.227.105.111] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm13044835c88.4.2026.12.16.12.38.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 12:38:20 -0800 (PST)
Message-ID: <5ce2b7a5-6d71-4fed-999f-0d9551c1da28@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:38:20 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid direct reference with
 ath12k_ar_to_hw()
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Language: en-US
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
In-Reply-To: <20261212031952.597279-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22f6be cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=UKmI1CXlLNW5phcSImUA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: KvPaiB0Zp8I5gOgcteDdIDkKe7d-MHtk
X-Proofpoint-ORIG-GUID: KvPaiB0Zp8I5gOgcteDdIDkKe7d-MHtk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MiBTYWx0ZWRfX8pX7DQCZTlML
 +3zGQJUG3AJRT1spPTZxt6qfp/GSSaNcjTrxMet12J1wexxWjjzekO9BKZZWFrVYtlWOcPdEELv
 xj9nTH2ty1ni7xvnZxLO7tuXxEj/2jTxIsAlW+WMF3qm+DGLhQhZT1CBiKM946ZSKFo/kqKhss1
 4tNs9hBmuyyDN3nUHUS428rJJwP5JkiJRbPa4W6tu1Y8fGSvc7zvkOEib/Fl7ThGZYI/Jc8z+ze
 o4dDMbFgCMR8zN/ZrHpFH6H57YDnzAm6XJpYzauHbmEacObuMeGMEvY5RplLCB9f9E7mCkljHF9
 VD7DRFShCouI6AwEPxhw4hnp+CQdVyuXT4nVllx7uxezBBhFXAaXjyiaaasK/9bQB0Vl7N2j0DT
 BB1dyDeRp6fau7LWULnwnmMU/AemiP6y8k1pJEXb9w+LEjfUB2IzDgCjMoGnpqiMdfH/E7gxIB2
 Tftw52nLzfvZ8HEvK6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MiBTYWx0ZWRfXwhOS8Urb0jsB
 5ATlfFvSmUI2Fg/3a8VAog8/o5GHhRl4KRdvQSKbZOJ7k4OEQAViPa0snpsQLJhztUdnQe7GxO/
 97dZyRERIzhSIm0n7TeGk/jMeGnYCoE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160082
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_123823_269502_09A3E2C8 
X-CRM114-Status: GOOD (  10.56  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 7:19 PM, Karthikeyan Periyasamy wrote:
> Currently, the ieee80211_hw object (hw) is accessed with multiple direct
> references from the ath12k radio object (ar). Use the existing
> ath12k_ar_to_hw() helper to avoid these multiple direct references.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
> ---
>  drivers/net/wireless/ath/ath12k/debugfs.c  |  4 ++--
>  drivers/net/wireless/ath/ath12k/dp.c       |  2 +-
>  drivers/net/wireless/ath/ath12k/mac.c      |  9 +++++----

my review agent notes in __ath12k_mac_scan_finish() there is an unmodified
chain with an open coded version of ath12k_ar_to_hw():
		wiphy_work_queue(ar->ah->hw->wiphy, &ar->scan.vdev_clean_wk);

that function has a local hw so could just be (hw->wiphy, ...)

perhaps fix that in a separate patch since I already pulled this one into my
pending branch :)

>  drivers/net/wireless/ath/ath12k/testmode.c |  6 +++---
>  drivers/net/wireless/ath/ath12k/thermal.c  | 11 +++++++----
>  drivers/net/wireless/ath/ath12k/wow.c      |  3 ++-
>  6 files changed, 20 insertions(+), 15 deletions(-)

