Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44612606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 10:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xhwVyolJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HFsSQB7A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQ4CJwgv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ochVpasl4yCtH2Kbd7kBkB78SW77EjPNSPQ2hsHGpWE=; b=xhwVyolJIP2xZx
	q71UtlLq5siWtcaYQGYQzDJ5/6vkXNnQSNGufyY1PSHMOk9UdRtWQzAujC4bYjLAdTmCZ03G29yYa
	uNIsGKnQyKviEjip7Px8rKnrK/h2afOJa+z0T89qPJ7GHgJ1e3C9K2ybWE3lQO8p1GWkKvAnZZI63
	Ci439QWB6KVsaj/mEsaUX2GBecwtxD0A4RPq2Q6GuFNcyfNv7LU48jMTcZ+FUo3A5x3PLgmvV1DPS
	wlRsxbmiXLwFSmWV5YeFRmaoKklVJ4roUSOq+VVfVKeMTtZ1dOrb9l4afDdkRUs5N5X3KRubN2MgZ
	3sQv9G7kOcLsCznSaPfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUrm-00000001xwQ-1A3k;
	Fri, 18 Dec 2026 10:07:10 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUrk-00000001xtp-0i8s
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 10:07:09 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIA4tjW3006894
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 10:07:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ochVpasl4yCtH2Kbd7kBkB78SW77EjPNSPQ2hsHGpWE=; b=HFsSQB7AtB9SnZzx
	IICN3NvP0LLsuyorCW4QuZjg0+pY5R7wY+bWlyjSt73wzvCc+ioVAArIWYNAPtIM
	VHiOrMR+q+D5WT/3wdbaqjKvvyLn3HukQJKZ8X4eVTHpTRJy9SyyUBYm+SHComhN
	n6nZWLP93bNTfWKXu9gD+5kYwi7nZ89xA0TwNNs0r6QO5DsXYFz2AhWqC9FR1K5t
	TzT4VSLm2+OQ3AkwkdDOkVFd+jWwRnxv312wgaZXTwBqVGMQ+GVLElktRXDS5Ob6
	+aor7ZxE+7Rxwyvb0evXXEWauZUkm6KGzfzqPVjdATnymeZ7RnSAxUgaHks6PGG+
	+fuipw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryg0br-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 10:07:07 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20fbb4420so7512685ad.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 02:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588426; x=1798193226; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ochVpasl4yCtH2Kbd7kBkB78SW77EjPNSPQ2hsHGpWE=;
        b=aQ4CJwgvmv8t8171A/y7+aTCaunXYiwA1yopfz68P3GBG412Rr47uJa+woKTw4wqJN
         ILoizgc8KqdkFlu3pOKtYonXEc9H7uT40sywQzjloyE/Q4sZyBnxm0IEY96l93qGHzmF
         Xpo4pZGERhuAa19r48NgwvU8a3kGspo0E9xS+ErLbn+pMPTuOpP/FZzhRkWYjDT91C9W
         CrU38jcivBYYKKMLI7bpI6CV4Z+/+b/sxBvtfcHKqy4V9kdDqcud6xGPPfCJVTxGXCNm
         r3aQAqaBBy4Yi12K7kNQ/ootcD4t1CQ3MOB3i3MWV+GJTsOtO/qRSuKrjlxetyVUul5I
         S1uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588426; x=1798193226;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ochVpasl4yCtH2Kbd7kBkB78SW77EjPNSPQ2hsHGpWE=;
        b=Jf+fN7o3qDnouquf6d6Sa4hLrfad9AC0kzKISyt4OoyFaIMiI9vtsm+0FxKpIIvjBH
         w5SJbCCrxPtUXnukvolvseCriC50tqXzmkc9eM+ZNG45rixGxNw98mUwVhCTLqMJr0ok
         lWdOgxlwK9VImqQIgy48bJpqwuf1sinLRducoQlvyT5JcW6NjZD/pFZIiEb/O3XsY47B
         aDxfpOrVnvfTdu9v98CDMHFsl8McC5B6Po5AH+LmLPrqRZoxsSguXRULuQlHVvducX5j
         UotehnOQMNYOEVvDoydLLdKabiVidXwR6fNfGaZzK4PsHk+MtDWGX2WwUzNbY81WismO
         XYXg==
X-Forwarded-Encrypted: i=1; AL+hErEOEo+ifUOcgFce2q+tmAvkH+MzgEBdjdVi3jDghKfL3vD0epSF02jgrnfhKXcP+VDYj77pZxo=@lists.infradead.org
X-Gm-Message-State: AB4q+uGSlRO8Q9/Hn9OctEhJHdZP3q3sZwmu8OkDnry0tA3lDmBqF3eE
	u9xF4uZnu0qa0h1pP7mwvYCWUrPJ03Y0ok5RXD0+g8N7QGdcYPaofcesnh+dRabaX6M7XWMvIqC
	ZrO57gGSvRH2zPUj/iXiuBftO08tlNuX86Bp1AwSkVGknYkCZjhGyUo6peisOGmE3
X-Gm-Gg: AZFdTZcYAHzaXGC5L7JJ+TEbhxDMY84QsUpzfcetJwkZCBVcUCZ3keZ5Gis+jI64ecv
	nfmr1HXaP7WbQTuCK60Ue9UM+MpGVsnRSpGafyCDx9dFsCkc1g3WVZH7qGCJrCKzq8ADGKjRyWO
	So7zJi1iW1HR7c1pfTTKd5J8FqYaqkCddB/4RKhupec+isvZbY0WA0Rm39mJPrXUZ1ZHmA4kute
	k7tOyfNv1H1UtNC2h0iHT1aNl2JvWWLMza7Wem6XFMoq9AaLhtMFtLEPD+Lgf8PIceeGDnpT+v8
	4jAXIGPJQTOmG9esSa0J7Mlm/PqgOBQDljeuS26h7yuYdWLk2izvT/y41IzhCqVwvWAJtNDuS1M
	1sErio63BQDTusZgCLDwK6LOa2sXbZmXP03oF0YcY3nAJ267QAAN102WLnfYEMi0nvnnNjq47Zl
	L1wulFOVH5bDYnr7AZVsMMZNH4k/GTNbEQEhWHzif6cWDS
X-Received: by 2002:a17:903:374c:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f548ca5555mr36478975ad.23.1797588425956;
        Fri, 18 Dec 2026 02:07:05 -0800 (PST)
X-Received: by 2002:a17:903:374c:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f548ca5555mr36478765ad.23.1797588425464;
        Fri, 18 Dec 2026 02:07:05 -0800 (PST)
Received: from [10.133.33.154] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc8213sm94544355ad.66.2026.12.18.02.07.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:07:04 -0800 (PST)
Message-ID: <469da655-adcb-4f34-8794-b6cc35b296dc@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:07:01 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH ath-next] wifi: ath12k: clear group registration state on
 CUMAC setup failure
To: P Praneesh <praneesh.p@oss.qualcomm.com>, ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org
References: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261218061733.2138292-1-praneesh.p@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: axTYhTIqGLah7C63m1Mg0Eicq-vpFSoi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXwzBSiIhpjyxx
 kPRZLZ/YiM3HgVDEV+0ZwylGZMRwkCBMvduoRJinILCju6f4mbPrWECCwgFdsiYki+H0syiuC7C
 sLGE8cl5VdEkTxADEZ8rg+NgRRBDeIvH5a0tZ8D64QjVowDa0hUv4n0pxZz/HJBA2ommCfpu1BK
 bJAJzAiuuStAfMobqB7XVQ/u+e1arigqha5SdknLEasG69HrDbVufd2gZzlZEEDnYiIye6clbUe
 5LyfvBZUCIKZ0izQz13GI5OH74gul7znDpLO6ErhmuHaoTb8pPhnw8miSfjpflzua2PsOxRCZAJ
 V+y3MNrTU7mTtp90GvrvPiOeSTojdYr28b9SwZiUW2FXg8LELrvwvJkjqprZqTazKxPt7eli6Tt
 HgJv3e8zx823PvxpL0QsVzaT9lXGDGjkd5JjTvkeQkXuqeLVFKtHFWShG4Bd2dxDP7YihKLH6zI
 q0i25aY0uEz+PB2S47Q==
X-Proofpoint-ORIG-GUID: axTYhTIqGLah7C63m1Mg0Eicq-vpFSoi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX+iYVH69/tlbW
 cgb0rDk+BehWfAS88lW9+3T4HSyEcABg/7TFp0VwEz2d0x9Z/a+3Z2K9gDJBD9teLjmGM8tAsKs
 a2muh8+2lreyi3jR6DKmXBtHDEG4cFg=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b2505cb cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=agKMZU7W3VNHJC5h4JIA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_020708_354222_7B03B6D2 
X-CRM114-Status: UNSURE (   8.94  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 2:17 PM, P Praneesh wrote:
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
Reviewed-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

