Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AC0A606A31D
	for <ath12k@archiver.kernel.org>; Tue, 15 Dec 2026 06:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PE27W/oy;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JkcBWFZP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fO51oSli
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gILwLFxQ3yKCi5BnaIs2zeSEErsxEuCXa+uYLGkB73g=; b=PE27W/oyXc2Oya
	CapwLO7t38XNT0ypiVPqMzzBNCdMrWN8RRDbfUf+ynry8ELT3VDUYvmeRsxZ5hBGLjF6KvhpI0KFP
	aZlH40JGJq61IibhlXVYh+VMboJCEJCwVC+jlTygPEC9IA9d/xP0TqIYr4sfgkgG61mAYC0OIMSgo
	hFLP+jpAgiiyLFvYT4b8FSOoQgeyYW1YNe8qqHOLaQ3MHsuny9hHj0wA3CbX6h1DibHOxUD2fFLgO
	+kyi/5U+Dsir/qdnFakTJtyqwOFaAoTK8hdleArMjOh2go5MhbGyaVe4fIp3LefSpzTRnfwgpZMkO
	Fi/Y6cdwcQoetqsUULdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMIs-00000009kFe-3mN0;
	Tue, 15 Dec 2026 06:46:26 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMIq-00000009kFK-0nHx
	for ath12k@lists.infradead.org;
	Tue, 15 Dec 2026 06:46:25 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53K11144823
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 06:46:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gILwLFxQ3yKCi5BnaIs2zeSEErsxEuCXa+uYLGkB73g=; b=JkcBWFZPKeIZh3C5
	ehKkyFSxq2IUEuHBEWEvCdffuxbFQjV20U2fyIATxmXicfhhoTfTWIvb9H/whtbV
	mAjBp3b5CrN4bw/T9gl5kbuW7vQCP3xclcr0v6mDSumAFA9sGi+L+LNZcmRCQJC9
	09zG8ipq43vGlKJbztPaNnnBsNkr4IlEViM61rro6z+LHsAj3I52mcbDqHym8dcE
	DmRwVjCaJNxNUtd9sQe/VAREhGhivFVgHBPR5zwMpDxhQ7VIHTvZS9uUNVdrWD+n
	aMECGeDFenQvCl52T/yunzqiHcOPEN++mv8DViUrMAPoJqLTcP1ef1+iuQdOOxnO
	TbcLFQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgaxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 06:46:22 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f022026e60so6456075ad.0
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 22:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797317182; x=1797921982; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gILwLFxQ3yKCi5BnaIs2zeSEErsxEuCXa+uYLGkB73g=;
        b=fO51oSligKe0GtuTyklNXz+V7HDXDjsGTPEoK45Cqfsv1vz6XQ0ZsoIeOi9Gbvc9Wg
         AmlU72UKh1Cfz+OPN8LwlES/OTC/CUSdjffb+EYirZAV3NlneQzRBVjl20dsWRdp9+Ao
         zNGIZtJSEo+0A4GmrVGv0A+OhMGgoKC0TzUmEb8ng80HijSIByzN/3qGTuWmoIVM9LQP
         O3tKxJc7wJ91GG5csngqO5NAnLpjMgqYulJQBfPqwv9qJs7QxHk22N73g2UwpLogHA4E
         VkZD4vw5BVLPyI9M2FK41CtCatWTGIP/htnV8rvHRytCm6PuDlwlTeZxsEV5yoynMfVk
         IAQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797317182; x=1797921982;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gILwLFxQ3yKCi5BnaIs2zeSEErsxEuCXa+uYLGkB73g=;
        b=cjKcHn1NcCoSGhpAoxVfKdVU9NDJkSSW/M/PCBiJzDSUKrO5rDxOc3bZU6s13oC10F
         mnec9VGQKc3jfhntFz8aAXRhJQSL/BKU0w8B3Ow3FSDZhx8pU7GUZmsrWcHL/m3uI7I0
         HGg4nEwm89fSBKoGI0RreKQfoq62fEOzuKbEEmt1K9XtZcUaLAXGuGD9KJplqbJpwwKw
         zr41aqs0Dh3n4/OR3MlEpU3uyS2j6WXNMtmLjLJKEZDSKrXkdUfI+6KjQh8UK4eyhtqP
         sRnTOHIi+43EkhZOGUJG+IuuaoCLa+JvBYEDgdSctB/KDl+zjjKdBbJLnlFUIRYg608b
         zzeg==
X-Forwarded-Encrypted: i=1; AL+hErHl01kuME83KGAnlP/TTSEj0Hj1OZS8CrSbJGduVBcomJnLrckOdzy6OzO661Oiz5fszTb7oT8=@lists.infradead.org
X-Gm-Message-State: AB4q+uEddZlFEW35fg2tvZvIskC9ezpz2Y1/+dn82q6nGqzj9Cb14BGY
	T88coDowYcmemtL0UAyDKmeD6aA3zmOD1+rgwkTie9m/UlEcRTTzpp4DWIfOOGZRIZKgtjYFBfo
	yY7ylaGj1tC0b7Vq8ILldw91Q4hYXn3rnhvPAnBlel1kg7vs9HZRQGZAWTwIkLR4x
X-Gm-Gg: AZFdTZdKFH2oHpdFTeRtPP/SX1R+EzyKLjFxnE0VmRuTUCh+1ng823XcA1qdRzwKGm8
	mQa/DI7xhzmoKD3qQBKF9c/mw2U3v0wVkzBQQlKQ98kfLvqQahhL/LoItEveDVmlyUCvNQ8d0Jr
	t5tkHvQjRhKMzQ9hgxMyFkrnRYqTLBfVxf2rp+v0ZCWMezhHM2uGap3nuO7TgFUQpvX8Nhcfc4d
	9370aUlQD3KAs+gZLXWNYA00mLTOrHjr10KdibWvL+Zlfdju3rBDPc4eX1JFs71gJwI4m858j6Z
	eV2UULJAwhVfaXpSjM2Pag/Ql6vpLelK3BZo34KwB96zWcOrnEGA1gmaa371mlwnkrebS2MD2yy
	eRbokpWKvurMl8GydEgkQHAqJ4X+rmhsRjkNPQSA+g7fYfZPtOizbiaj16pdTgbmKJyJB3L0GqB
	bKbcYNuLwtEtZsUuq05aMJ0+u8GuxpB90b
X-Received: by 2002:a17:903:1547:b0:2e7:67ad:8e9d with SMTP id d9443c01a7336-2f50416cfedmr9022325ad.30.1797317181802;
        Mon, 14 Dec 2026 22:46:21 -0800 (PST)
X-Received: by 2002:a17:903:1547:b0:2e7:67ad:8e9d with SMTP id d9443c01a7336-2f50416cfedmr9022235ad.30.1797317181258;
        Mon, 14 Dec 2026 22:46:21 -0800 (PST)
Received: from [10.133.33.72] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f50dc468c4sm7055425ad.40.2026.12.14.22.46.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 22:46:20 -0800 (PST)
Message-ID: <dc60f1b1-5353-4e8c-b128-1b2d4e13a233@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:46:18 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: Avoid unnecessary reference of hw
 object from ath12k radio object
To: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
        ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261212023521.570304-1-karthikeyan.periyasamy@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212023521.570304-1-karthikeyan.periyasamy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: AxF37c9esFJv_o2c8b0nVR1nuby97X0M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNiBTYWx0ZWRfXwJn9/V1nzZZT
 jYSPhdXvpDNa7s5NkdMVIDQVP9Aav4l1xgBkLtGDzT1TTCMRfXW8UTOo4LWsjHfcQLSVLsdWadc
 aGwwRFIwCE2+UqkmLiVvPG+VAIlK0JA+3nf24qZDh1aIIoIWSIAjeBI3cX1ra2fnvZbfg5yN/VI
 cqwazSsMZnnLpI0AHFTXnZNp/grF+4nZBy49vFsBa2+kAax01tpiZlpoMtcxCUmAVMtCYFAAjbX
 qM8oieZLLSECd9etJb/cOpiFZ0/5IjEzEHCl6rzQMEjyUx24x9hsrFEVXSEU/lnNluBjB6vUtFk
 PXtLXsmKJqCh2q9xQ+nkvkgJfV6ERl/SDAvKQFDZFtAeK12+paoFjv4oukyy3mimYQbBfXm8Dlw
 b+iYtJhYMd+RhD8V01MF006mvexiLBkYpa9UOnkJ/kpbtRTnn1Dlmk8iRsQL60Rtpa2k3wPlIhp
 y+EKZGdCGvFq6mFQbCA==
X-Proofpoint-ORIG-GUID: AxF37c9esFJv_o2c8b0nVR1nuby97X0M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNiBTYWx0ZWRfX/Y0/8IOykIpS
 kPuw34u4zKYgQhRQsei7kZJq5TRFhyJDgFDC0ko5NpLAZ0q8FXo9fbTbqz24+6OiOdwAvrCr3j3
 uRGfc0DJvaSMhIzZ3z+Tzx/DFVPeOxo=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20e23e cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=6tD5pRgg3ilNykwOf-UA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_224624_380327_4F207673 
X-CRM114-Status: UNSURE (   7.21  )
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/12/2026 10:35 AM, Karthikeyan Periyasamy wrote:
> Currently, the ieee80211_hw object (hw) is accessed through the ath12k
> radio object (ar). Avoid this unnecessary access, as hw is already
> available in this function.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> 
> Signed-off-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

