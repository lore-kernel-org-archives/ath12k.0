Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A374B606A322
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 03:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uc8z6m8j;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BUOhKHEo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cXkVA1lb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BG+ra9cnTm9v5QitEhybIMQhPlZ/taQkTEwi6ANfwBM=; b=Uc8z6m8jOkRzg0
	IQpu9FQqV0RblXRvwTNjfuI2YZnhga1rjziY+m3FFUmOyTxqctv8ptypb+vZ7kMJ+I33mm65QSbOL
	J3jhUr4/D9FYkl+KNtlSCzXqXJRYnkJXR8PMTkV7dmWNvxVlosAtbsLA8yNl3ppx2OMOy4s6Dbe6C
	3vPnRXFn3EjPI2YgUmvrfsvhj801+LMNt6GzVBcVS5zzd/C9GCgjIRDmD9a0ewZk5dwEQep0b4eJv
	/Um5mEnZPuwYt8ZLuK0b4topCy6ZJh3eqB4wpjbzAeS/Du5/28fVUJBRfF+Fw3uUt2zlRqK1fbdlp
	bufADar2AQJ8r/A8fohA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbPr-0000000A991-2cTR;
	Wed, 02 Dec 2026 03:53:59 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYbPp-0000000A98h-340x
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 03:53:59 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22uHMe3158808
	for <ath12k@lists.infradead.org>; Wed, 2 Dec 2026 03:53:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BG+ra9cnTm9v5QitEhybIMQhPlZ/taQkTEwi6ANfwBM=; b=BUOhKHEog2i5tx+y
	n36yBk/RVmWr1QVXGYw3VTI2rpUzQm6N+NqKdm6ZrX+NPLT0YAib5XptLrRHMsjl
	E3b+KyMY5qPoi0hFiGUbLOOGtwY2Iq+eHQ/Qksts011auUZ19nBRhLt0jLQA0KAN
	h4IQW2iCpioP7zuDbcicUj4k4w+JZ8dOEa8ERswXAciDsNNNSZsZ2APMCmP6JaZy
	b4lYv6R3F52kwDw81h6uqpmbxZBDO/jHH0t86dCpklYRF/kZ9efxBy4AYzzdV2PP
	TXzpbCjDT52HzbZAivuLpx5b0yl+yUUIoZpmWaBDSDUQn6GoMhoNfJgPa+2E0M/a
	Izq4CQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k19k5t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 03:53:56 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so11962006eec.0
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 19:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796183635; x=1796788435; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BG+ra9cnTm9v5QitEhybIMQhPlZ/taQkTEwi6ANfwBM=;
        b=cXkVA1lbvRQrrQtCSlKqxDiJ98Snfl6W1+Smeg/qX37Qilzv/y0S1oN5kOTtyYO1Ua
         P7aotm7kt5U4sH2VwZbpfpfd0T4cpzxtoRiatnwikFa0u7et283OdYQuJYN99VRckobb
         ZcIJ5uTsu2ftWHIt1nk5mDLCtS4f5VPWSydt77n/Lnc88HZj8P7Uged/wA6PKNTflMKH
         LzqxqXxGRQsBD4/CZAqfhGEzh14YWfZIoEgdbUI87IcHBoz0bjEpj47dwCSCdCvTQ0sE
         NGVhQTz9OjD5hvs/9uyQMTyIGPK1IwwmzUOS5ph4q0x7bF1l/hLxPe/YocF6m70uPU3S
         dAvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183635; x=1796788435;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BG+ra9cnTm9v5QitEhybIMQhPlZ/taQkTEwi6ANfwBM=;
        b=E+h7EdGV1KIO6d5Jax+O4PY0C66kf4JrGph0KL6vDyUsHFHAZoq/QE0gSRzzqxsu0U
         sYstKCShDnXLr8DtmiKn/A0N89QJr6/dxjjit+SokhriZh+k+iunhzDsWIwqzFnuX04j
         jufdP4NiWpjUsxJyok/J96wtRgkXHOzaAb/C78kGYGJ2tx2+QHZXraVDw69ttbFEhTH2
         isPuWasUU+k9PW/jxEbs6hfXUU1eBC7NAu72Bie/i2vAQIiY9Zhkxl8UqOJTP/8F4sY1
         MBSuhpUC40z5f/udkH6i4dvU+Jq0GNsGnubcvHDs+LDH42o7c2iyuBHD2Fbb65FycY2t
         X0NA==
X-Forwarded-Encrypted: i=1; AL+hErFu3LxNOIE8K0sdxnnEU3Hv1pr0ztg6bgV+R0lTBDTTxSV/uhbiWCyyYTRG0kr/iLPHn6TtDuc=@lists.infradead.org
X-Gm-Message-State: APuU4Z/wp//yr5WwX6k2o7cXiiqnj4H6UxaQurVK4P4fV61NodRJzMXr
	c+YTJvq47Iqxj19YpsUm53zwqDQM91KxAQwPseNLvnBiLdnHuTQsRrDSfB7CQKvwTRNWvfhAHAk
	KOE1Yv9mQlEZsQN7xqRapMNfbjC2FBOVYRnX3X/W79vlH/6CZkXUQs/06tvJhmSqYm5Morv8W
X-Gm-Gg: AZFdTZclFq9hAHigfaDx0TedhZjgUJ9XDCD7LqszglCLuTwFdSAcgVGFbLVVniqoBTA
	CiUcaiyhlhVv/BLuIssgjGik5oMHEJSHC0+l+IgdC4U52Xsg1QDPRC6i0C0nmZJ4HGRLUHrNA3i
	4epbA+irm2TTShPLB0YD9oh9MVGwQNlILw3acUR9T83SDPhxGdQJthCwspUNi3qUwqREiU1NZrv
	G9z1bsOGhNpZqUdRV3sO5FochxPS4XuOKQG479YfF+XtAOrUSCcmZtCnENJD5fqR1iPIbIX/8UK
	eH/IkR9Pn2hcgg3RjnnHqPDXuKIwR7V4sthnIloGWz+CTcYCr5g+Kpguy2lRJUcjE7QslpXJUKb
	OmTyaAsMxnK5TDe5Zd8XAdoGnLqtUticu37yMmASVdN2yxb5EyuqtZKu81UQ/cjYbbZNXd3tel5
	o3g3FcFIdpzpD/VyvTHBtD
X-Received: by 2002:a05:7300:6b0a:b0:382:75b5:e77 with SMTP id 5a478bee46e88-384b4a80eeemr41062057eec.25.1796183635265;
        Tue, 01 Dec 2026 19:53:55 -0800 (PST)
X-Received: by 2002:a05:7300:6b0a:b0:382:75b5:e77 with SMTP id 5a478bee46e88-384b4a80eeemr41062043eec.25.1796183634764;
        Tue, 01 Dec 2026 19:53:54 -0800 (PST)
Received: from [10.152.202.164] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm75577274eec.0.2026.12.01.19.53.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:53:54 -0800 (PST)
Message-ID: <3631b9df-738d-4742-92b3-0f5c419233b6@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 09:23:50 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid using dev inside the HAL
 object
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261201172547.1824986-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Language: en-US
From: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
In-Reply-To: <20261201172547.1824986-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: BbmN3VWqpWWPEm7z2_7OdH3WxagVZ-bQ
X-Proofpoint-ORIG-GUID: BbmN3VWqpWWPEm7z2_7OdH3WxagVZ-bQ
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0f9654 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=0urlGP4MbRKKAlfcIDQA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxNSBTYWx0ZWRfX+uvpyVEsPOZs
 Z+21ZaGPLTY4ZWSb/phrytYx3IaQ9TD5wPc9y47ZF7unlK0vvHAnarjsIJYk3XehZeumoZcg8Yx
 ZHRoyDGoYBTknhxTTGiedkitShL7jvFACMw3SZaLrJ15E0cvGbhUUwiXV9vHPUpjUrrM3aJJ34X
 D6cdkUCL8pou6fAgiFeUkAsVufgH4A5JZdOyIpMcjnLsGZjzxSqzTB9FPQDtTS0qeieakL/5RwE
 5kaxkxtpogvdeMA3wgjGLxXj2H4My09HqgXPn5MPOgVvM8RfG75c9DVe9Gw1OtEWJWQDAp8rh36
 tQpO+iRAIbZ8qn0W/3fhkIAirDQzr73+aB4UErrpStUqRObLglqMgr5vNzEly3c91L5DJZqOGry
 IgiEtPkU+wpeV6svLC8GX4bJvem+Cxm/PZe/Xd4HS7gVnlWRNyuqjMatKD66cYaiBZexX/Salcd
 RQi3qpKWb8wTtT4lypw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxNSBTYWx0ZWRfX2kF8RXV17Stm
 v8ffG+7wivLYCyznxThNnJn0QVfv4IF0C2mE1N0eTXumzRwzDNmDPMEyuSwwd2FHzF419VWldyP
 5sIHqDyNwlN2Zu/ITbhZZdBRguuxFdo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020015
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_195357_912201_F6ABAA94 
X-CRM114-Status: GOOD (  10.91  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 01-12-2026 22:55, Karthikeyan Periyasamy wrote:
> Currently, the 'dev' pointer is stored in the HAL object, but this
> is redundant because the HAL object is part of the 'ab' device handle,
> which already contains a reference to 'dev'. Remove the duplicate
> 'dev' pointer from the HAL object and update any 'hal->dev' accesses
> to use the reference in 'ab' instead. Also, pass the device handle
> 'ab' to ath12k_warn() rather than the HAL object.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

Reviewed-by: Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>

