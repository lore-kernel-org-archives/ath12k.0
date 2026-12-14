Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F54606A338
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 03:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MH3IujT9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kib2HHVh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsIu3qqx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5FPWct64TIlNyTiZvLCRWMebhpKJRNV3eZKRWyEnQ5o=; b=MH3IujT9NmRV1B
	+8DD3/x1etx1ddqpq37gZN8w3+0avJBFM2pMmFhKMrHRxQytdRjY22gh6X2nun2QPp14d7XKEkfBC
	sApyGlQIoPkrZcCHZQ/loFiOlRPq2uhUrjYFTxMRS1DBORdJboNSvyA98ZxUAMw8AsPQhRTvgERI5
	LSJeQ54ps2x0A6K7r7iQN/d+bx50BvAsnC5MpblmEpsYJp5xtna7cIPFSzAaZuufUqyOSBIcKRf9f
	h21HcCo9+wephCPgOTBdqWlmmwW5tzDVwaJ/0/ZLIGOl+gEXGiPHaVbFZ3Jpmmu30JMLko2skBDJJ
	LOTX954Ru89+hCflrQsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwdu-0000000670q-3O7A;
	Mon, 14 Dec 2026 03:22:26 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwds-0000000670I-0dHE
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 03:22:25 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE01baA3896783
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 03:22:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5FPWct64TIlNyTiZvLCRWMebhpKJRNV3eZKRWyEnQ5o=; b=kib2HHVh5AeCphSt
	BHBu8LIIOATya4Izq4fWULws8qSxdHJIeq+g8Rn1kGINQnEhfd+I8C9j+9zr31D4
	ROY8X52tJZgepfKpMxr/jkszHIJDUpejcjZoCuw0LMT035LZKbDNLkOWxkWDh2Yn
	Q57QCncr7OQqrspkRatkW7D+dCulXQVBp1J+AIvJD5pLzB3d7Nb9ZDKC1ZFnGFx/
	F7NHLSj/UK2g+l3yTfkPr9k6R0v8IkH76KFmMdKP9N9xduxyyl8nfG+cHh6rWMSi
	SpFwk4jTOszGBuJ7UNIbnt+7j2TtitrU8IdrWmXDVUiAgym2FFwY90uBWnyZR3GX
	GAJS5Q==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkv5vm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 03:22:22 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso1603894a12.0
        for <ath12k@lists.infradead.org>; Sun, 13 Dec 2026 19:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797218541; x=1797823341; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5FPWct64TIlNyTiZvLCRWMebhpKJRNV3eZKRWyEnQ5o=;
        b=JsIu3qqx4RaakG7mq7/vAljVDs22+vRe7hZD1LOlUCBHGysGtCxAmUXJ1UGnRol0nk
         AI0yu6cZtbJaCbHmFMb4bU8ZNeSDrXL9UUqgZZ6uaGIXoA+4xDSyzpwJIAOwYQB0bq/u
         MnfiKhsfOLsVPfeQN6AsrXGVP0vn0aUgxv3+DkQ0z/PPkO7dWPVMQDcJB2gOw3FQWuxP
         sNe6DUbIAdO0m4XXa2TOAPVTs97vYn4Ls9edityJLDuG2GnfT5iruTT7FXiD0g9CdgIU
         6QxiCjY72p6ON7f7I9qK4IElBSrr49BGdmCVvksLE7ZQ4sFdQcRBC3oSTj9x3PNcbCQU
         0JpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218541; x=1797823341;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5FPWct64TIlNyTiZvLCRWMebhpKJRNV3eZKRWyEnQ5o=;
        b=xUL8gVpHCwWKHB1tjlU0mjHBJXGxns+w7E2bFkKkHiEDu1teAfMKZVtx+/Kup1fHnW
         xJgaHk1e32qnqm0CqWwhMNvvfjpP35ly9GW2JTBDMawO+mmwM2I84L2KOIVUbBbdCKPe
         sfp8yP8fhU9dvNzNWkWqDnqQtLFOVbMaBv+XZVVXkChgQlHRxp/xF3oyLozwCquVUaE+
         n/ZooRaZ3PZB0vIo++qT5btHMgJwD9Y+qvFta2KrfnX6m2jgzgh41Fkxt74MUBRx566d
         6fCCEvvJREB2iF/VeLtdttrCoydAVqNwyU0jncbClqQGUNspzHaQfaJdMNowCzvFPeZo
         bc5Q==
X-Forwarded-Encrypted: i=1; AL+hErHDotX1XrVRystBN+BYy6NQcg684bTGX7LCqX5gUqtbVqTq+EqAbEvqiorm3LKBPSEL6yIRYF4=@lists.infradead.org
X-Gm-Message-State: APuU4Z+ZxUEBze22A9gMsbyZYnoYzpW4qPgG3Dmu7YV/1dKGvC1ZgeJC
	51zJEY0/oUFKX15I6balwFO32kl5JPhKbMUlarxNwG5fRN/EPuP+EVQlhJ1Znf3dTbF69I8ziwQ
	gu3zs0uUpoGSAFIgy97RjHW6LMuw2J85Kv6W2UN1dhgXbGwX+qsHDHWOT7/YDBR3D
X-Gm-Gg: AZFdTZcXsAm2OBHJHJlRNrK6FHqmpOazwE3WKXbfpaz7PueETL5Uvn8WDJdWulkWRlK
	Nhcvwze9+p7kdDvPWLWPyNx2nh6uwr6QgsgOfyyY3PwBzOrPXM1sb5v/Nqz0+SjkJPWx9HMF6AS
	PznCYO0bdfQhb0OL60273uMHbBZCmN7pjRV+A98KeHzK5pzx9WZWecUM9mzDaqU9BplQ1oST4Ia
	T0ZTLtLnnvuRZyTP+XduEerex4gYhEqPXgTQ/nxZEDeN1gOyXd9o4qKZ2TvBGLwniKZv5lnz1l3
	FwoW8Kz9AA0244hqRGM0XNTwptxLGtqcg269tRGRwAI0lDrlzSJ0btq/vTQzZp0HODO8UnIpm0m
	HJn8zgQudlCRT58YM3+TsNPCutRmBVKSbk/n8K5Erb/nqjj7JoLSssoUeOWg4BapnLuQzRJ4lE1
	99P5e5gbFM0/M9ea7zsPakrT9/x4rqLD1jZ+/08DhcOwYJ
X-Received: by 2002:a05:6a21:599:b0:423:eb8c:fd3d with SMTP id adf61e73a8af0-423eb8d5124mr2569044637.36.1797218541252;
        Sun, 13 Dec 2026 19:22:21 -0800 (PST)
X-Received: by 2002:a05:6a21:599:b0:423:eb8c:fd3d with SMTP id adf61e73a8af0-423eb8d5124mr2569028637.36.1797218540733;
        Sun, 13 Dec 2026 19:22:20 -0800 (PST)
Received: from [10.133.33.42] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbf1b89sm2017285a12.24.2026.12.13.19.22.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 19:22:20 -0800 (PST)
Message-ID: <dc8155f2-2c34-4749-9771-3c1f3f8284d3@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:22:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] wifi: ath12k: WCN7850 uplink stalls with MLO despite
 EHT-MCS15 masking
To: Birk Skyum <birk.skyum@pm.me>, ath12k@lists.infradead.org
References: <179710919348.14285.14055689815248648869@pm.me>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <179710919348.14285.14055689815248648869@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxMyBTYWx0ZWRfX+v5JTWlSjPH+
 cz5CP/+wF6wFex43bPww3E5IfSTCRdrkmg1ENHXg0cu8u2wPCoXjGRpZnVB46zscV2kXXJX1Mp3
 bAGyet3zYUden7gspH2Z4qg9zv+dwWM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxMyBTYWx0ZWRfX/T4WkJOCJPZ2
 45CeO4ZsnL5JtAJzjolyjnBRKfeuh4QssLn3wnauWG7+D0duIMcpUgqLAxHbu+GdG8PFztZOyuE
 OoHU3h8S04QfSJFkayqCTGLQE2FJ1AGSNcUm76pId+uDS38HyU0R0wWT1NNvLBYIFYhSf8yhtv3
 uoCNFXZfCbqU9q0hzwL0InrnORrIrR6jyekHM8rdh252r9GF3mUiWT3ZAcw6vTWBr+PgXCfd2wE
 l0CY/M9tKebcICaMhZBhZMVy4nrD9JRBBeUYjqI5IOXwq/Q3PGkDEkqPsOCacIu92Xb7yp10Ixi
 O7VGN3B6GiWKgWWNJGEQj2NA6Zc0Um+KRweNptH4gvnPmlqJ8f0EoGSO/2AF+Q/L0Dc2YxS9MPb
 MZbCkQpN1bTqqylRIW07Y6zj6sgUcqQgtVl3m+/CecT7LIBEyX8+uA4tnpgtb21/lWPXSxa0QN/
 /H4RT0KWtWkFZD2P7rg==
X-Proofpoint-GUID: BmAz6zUJKy0-X5_CfrY9ugkOhPxu5OJt
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1f60ee cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=j6FXQIZ2nzMYc7DNeK8A:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: BmAz6zUJKy0-X5_CfrY9ugkOhPxu5OJt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-13_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140013
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_192224_306353_30F96E3C 
X-CRM114-Status: GOOD (  13.63  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/13/2026 4:59 AM, Birk Skyum wrote:
> On an HP OmniBook Ultra 14 (arm64), simultaneous LAN transfers
> reproduced a temporary uplink stall with WCN7850 hw2.0 PCI.
> The AP was a Zyxel EE5301-00, SAE, 2457 MHz / 20 MHz plus
> 5180 MHz / 80 MHz. Station power saving was off.
> 
> Kernel 7.3.8-8-omarchy carries distribution patches, including

so please try to reproduce it with vanilla kernel, either ath.git tree

https://git.kernel.org/pub/scm/linux/kernel/git/ath/ath.git/

or Linux's tree.

> ath12k and cfg80211 changes. The driver source contains the EHT
> MCS15 intersection from bug 222136. The AP advertises MCS15 on
> both links and the local managed capabilities have those bits clear.
> I have not verified the actual peer association command on the wire.
> 
> Firmware 0x1103006c
> WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> The sequence was four concurrent 32 MiB downloads, then four 8 MiB
> uploads, then two 256 MiB downloads alongside two 128 MiB uploads.
> Both final downloads completed. Both final uploads timed out while
> the station remained associated. No driver reset was needed.
> 
> In the ath12k_wmi_diag trace, please look around 19913.580 to
> 19918.615 seconds (monotonic). Ring 2 completions were stationary
> for at least 4.834 seconds while another 126 packets were submitted.
> Other rings completed nine packets. At 19918.615 the TQM aged
> release counter rose by 231. The firmware status counters did not
> change in that sample. We recorded 329 diagnostic events during
> the stationary interval, with no reported trace buffer loss.
> 
> Can you check the selected uplink rate and PHY aborts, the selected
> MLO link, and per-TID scheduler and block acknowledgement state in
> this interval? In particular, is there evidence of MCS15 selection
> despite capability masking, or is another condition blocking TX?
> 
> I have the binary trace.dat and synchronized host counters. Please
> let me know how best to provide the trace privately for decoding.
> 
Can you file a Bugzilla ticket so this can be tracked?
https://wireless.docs.kernel.org/en/latest/en/users/drivers/ath12k/bugreport.html

