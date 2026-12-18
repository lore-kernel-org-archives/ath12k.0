Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98217606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 09:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m4r/Xuw+;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=alrYPxnm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VwogE2CU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=k+kPA1BTOyhC//XOl4GtTP3xvgnclEJj413FLAhgP30=; b=m4r/Xuw+TTpvCw
	gfA1v+3eEe9DlXNbYtMVz8iILZ3zGMFQjn8UYttmak4JYgpTeoev6PDnYO91jo0343RwfzRvAkutz
	CJaiyOuJR8XdrA/t8ZO/3PsEHbICb8CO55FJl74Zg3mFCcrb2dW84BDxlBLElsPT5BiN6PVgv/g7H
	xZnPxW8LG00MfiQbJIG1GMmqmlrh1fGTMhBoZqXzU9vJXnHikxtPhKfjrAmYhUoUXyMa66QGVHB6j
	FyechkE8KFV+ze1+JmrI+7fWzmMvEedIW+Zn4x0JhXjqFSW7LKldqaknLgHwZWFhPzyRpVFT9e+U2
	fn8HHgLI7QjsbiqfTwJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUcU-00000001tKQ-2u1F;
	Fri, 18 Dec 2026 09:51:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUcR-00000001tK1-2Ji7
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 09:51:21 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q695923386
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 09:51:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k+kPA1BTOyhC//XOl4GtTP3xvgnclEJj413FLAhgP30=; b=alrYPxnmt8ddDznr
	FuFUKGWj9StXv9Ab9zztvGWiXDt2+QoO8uAph0LhDM6Ef4Yez+4ofFLRwa/s8IcI
	VgbA7PZW7xF1C4opBs1VQrzqvtoG3z3S4ApuTaKbneoAzf6tKzqFuapoDOuI41KI
	iJxGDZzI6PXG06fHDOYsO3AFIw5KRrRpuOdWax6AyBzsDSDD8rLfEBHygn2KzHUe
	dYqs9dAfrNghN/3jNSnDqPp57f8FvhEMnwIwmi9WKXPFeOwWVI0PN2E9xas9eVbb
	jJAuCF/fN7rSmXq1OGwn8cdxrEmpRsSOYiibnk+ITGytfX+5hxe3+OufEJBZgFrS
	ZXfDYw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu0n7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 09:51:18 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2438848a91.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 01:51:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587477; x=1798192277; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+kPA1BTOyhC//XOl4GtTP3xvgnclEJj413FLAhgP30=;
        b=VwogE2CUTyTqXjXXTBcSdjD5jlp0lNWp6uc8WqIWeN8gPtZAVn+XYNEw68i0BnUYpw
         eH1imFrBcYwquKVKPm/Vwmit34P3iQG92NcZYUplv9vlqr6BySbuRuq1r6kLiALfpFst
         zCQ86t+FgoLemBSbS7Kgy86xba5zXo12tkg/N6BakDuuhgJViUcrMjmNpvm7tEoKvPM+
         jRa/l3kaqlELdpAjoTUQfMIRg9FeGQw9KnJi3xf6eFApBxJmGtzW0pcezH74tRtgHmwq
         PAYw3hhskCSWXv2OvgY+bNvDnTQ4stIeaZInzUoKnW8DGi9amIUfdDt+CBvWxyIHbXd3
         TRAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587477; x=1798192277;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:cc:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k+kPA1BTOyhC//XOl4GtTP3xvgnclEJj413FLAhgP30=;
        b=wWrfbJSCmdcptoK/KBwTV047y4uy59l3Vacrnv/280Kz9xtFJHR3uiqwaBTXiUoiDF
         CmDZgGg9uzw2h2yGoKR1yh4yf7DK0Vjs2miHmIKUsFy5J3Y4MQz1LW6OOfgO4JSNFNmK
         ZzkSQPPvAmIJy0b/4ii1WiZEHQ54YNYx1vIUshTCXM25VhK9HbXTjmybpA/HPRR5VxwS
         rBSxCMV6eCfM3zGMIWJYYRRaSBhhh0RdBTuzLlm5mQnY08IA5F7Af+n+usZI/2pg4/Hp
         3dUpSEOqV0Pi7mTD2q9AFnSadUQnzJ9i+8hKg5h3P73npJQG/CW3ilwb+PZ+EGc3Ocyx
         KXDw==
X-Forwarded-Encrypted: i=1; AL+hErHqZzJZ98PD7TswEQIFlfMiDHmNkA9vwGF8w/gSGOCyJYNpF7hyZUA7+Jy+wCQuObYbHN+0Ze4=@lists.infradead.org
X-Gm-Message-State: AB4q+uEk/BKWfhB1DhVAq9RrfxG/ONO0Bm/+OtaTzmo1xICpoP5BfwA8
	k9fQpn/ags5AQH5KxCsO9S4XbnD4n+AXS6L9coDrg3zfOZ55yMrIoKWPNlzZVYwEogIu4HVqJPq
	gyoiHk9/8rqxv7fvba/3OygD97PNPAFeSd45dS0t1Jr/ecOnjuirJsxXa0k23oJgh
X-Gm-Gg: AZFdTZfDKpKgoVeqqj2sUi+3hLRhy9sr5YG+XQqY/54qKR8vho4MLdu4zdORA0V+Y5K
	ERZTFIYElfMq4aJMk8XkKj8bX6m/b6ZXfOXqf8hKvU4a0p4NxBz3Q8LSwURxfnMfJTdGeTW6I/e
	6DakFAtwCmijV9Xl1/ySO+hxbV8aGe0nu5OR+aiTu5AbN8KGYQZt9CUPzLYRoOwcjj2rMxhtOJa
	xneD9lSx2EKRtQ/2Jjp91PEI6rISXVZcm/b/lcK2u8dYNw/5xRcgK8bufEeVa4uKSB3pRVSIAoH
	0vW34d5OvTx74U4JC1JgDU7HwyS84FcvJgbRUKgWO57r8pUKYW/LO7dE863W5+Klw6VRzS41ErG
	Rl6V9iYeKcHg1VFqfR25aqndCGyVQIvmOeirztMFDIMLqZYmcc9VDx48BJ7MI10Bb+wuljvF4Kr
	ov2hv9qDhYRb5FH5HypUtj/e/nEAD2
X-Received: by 2002:a17:90b:2dcd:b0:3b9:5cca:745b with SMTP id 98e67ed59e1d1-3b98f6bf3dfmr1387577a91.53.1797587477298;
        Fri, 18 Dec 2026 01:51:17 -0800 (PST)
X-Received: by 2002:a17:90b:2dcd:b0:3b9:5cca:745b with SMTP id 98e67ed59e1d1-3b98f6bf3dfmr1387560a91.53.1797587476760;
        Fri, 18 Dec 2026 01:51:16 -0800 (PST)
Received: from [10.152.204.133] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm21433738a91.11.2026.12.18.01.51.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:51:16 -0800 (PST)
Message-ID: <c9789c7e-8e6a-453e-bcd7-b814f542d8b1@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:21:13 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: karthikeyan.periyasamy@oss.qualcomm.com, linux-wireless@vger.kernel.org
Subject: Re: [PATCH ath-next] wifi: ath12k: clear group registration state on
 CUMAC setup failure
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
References: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
Content-Language: en-US
From: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
In-Reply-To: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b250216 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=tv0Spy5T0UeZHDHi4c4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: FQrGPOiFkctCRnldzgUOeTKcIF8kM_bQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXzjcKGTEPxymj
 nB2AFqKg5X/UzSv4r7yLbp7b0FDpyXrbbDsw5wutmAX0Itx5qwgjClvn0dK5594mrMNMN9949Y2
 HvzDsCYEJ5Jm+oG7YpXuXgkwnxSIXg4AVz9GRn7jwK/Yo1v2Jd/Hv8W4pVaZOzfdUYuzCfpL+V3
 4kCuQXbUiPaS+zqqyacbdZ5Y/KgrSvhgxepdfTnGrFb1A8FkHu4FLnSM/zpu9MzdemSMvgWeWHD
 hBYHbjEjKO50pWa5iDDTmKsZe1XDWKao5ZgP+d00ru5732yjPWDlIRqzbbr7UjfIRsjx1sclmPv
 oCUW7bppf0qL3LTs/WqD9tT+cIrMEFjdfB5bynvDpVz93yrK7yZaMKfY77des4Ojoevieogd24Z
 ARvY/8mHVwCG6Ifi2KXQWUYncAiaZgvAvWNABv2kDHIsLY160MVJ5aER/cj5FD11pEexzJnjcD6
 DRNJN0ho3TYfpV1RKjQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX+oSUCJDXEYK3
 RemE9cOZR5NrahDeBtLMfTvRzfEn5h0NwUC72pKHwI91rbXU071uIy48Z4CX/aRRj8o+UnOjrXQ
 Gt31mqvFIKWktnAMEBq1rN62GUv2SEM=
X-Proofpoint-GUID: FQrGPOiFkctCRnldzgUOeTKcIF8kM_bQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015120_147741_80DE1796 
X-CRM114-Status: GOOD (  17.51  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 11:47 AM, P Praneesh wrote:
> During recovery, ath12k_core_hw_group_start() reuses the registered MAC
> hardware. If CUMAC configuration fails, it unregisters and destroys the
> MAC hardware but leaves ATH12K_GROUP_FLAG_REGISTERED set. A later group
> startup can then incorrectly skip MAC allocation and registration.
> 
> Route CUMAC and MAC MLO recovery failures through a shared cleanup label.
> The MAC MLO recovery failure path already clears the registration flag;
> reuse the same cleanup for it without changing that behavior. Use
> test_and_clear_bit() to clear the flag and unregister MAC hardware only
> when it was registered, then follow the existing destruction path.
> Preserve initial-startup cleanup and the original setup error.
> 
> Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
> Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
> 
> Fixes: d38f1af852dc ("wifi: ath12k: Add CUMAC device configuration command support")
> Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
> ---
> Note: This change is rebased on the master pending branch.
> 
>   drivers/net/wireless/ath/ath12k/core.c | 17 ++++++++---------
>   1 file changed, 8 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
> index 291c2be0c8a7..26ebbfb3f7ed 100644
> --- a/drivers/net/wireless/ath/ath12k/core.c
> +++ b/drivers/net/wireless/ath/ath12k/core.c
> @@ -1254,17 +1254,12 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
>   
>   	if (test_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags)) {
>   		ret = ath12k_core_send_cumac_config(ag);
> -		if (WARN_ON(ret)) {
> -			ath12k_mac_unregister(ag);
> -			goto err_mac_destroy;
> -		}
> +		if (WARN_ON(ret))
> +			goto err_mac_unregister;
>   
>   		ret = ath12k_core_mlo_setup(ag);
> -		if (WARN_ON(ret)) {
> -			clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags);
> -			ath12k_mac_unregister(ag);
> -			goto err_mac_destroy;
> -		}
> +		if (WARN_ON(ret))
> +			goto err_mac_unregister;
>   		goto core_pdev_create;
>   	}
>   
> @@ -1308,6 +1303,10 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
>   err_mlo_teardown:
>   	ath12k_mac_mlo_teardown(ag);
>   
> +err_mac_unregister:
> +	if (test_and_clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags))
> +		ath12k_mac_unregister(ag);
> +
>   err_mac_destroy:
>   	ath12k_mac_destroy(ag);
>   
> 
> base-commit: b23861d78e950564e593b39a42cfded93d87a1b1

Reviewed-by: Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>

-- 
Karthikeyan Periyasamy
--
கார்த்திகேயன் பெரியசாமி


