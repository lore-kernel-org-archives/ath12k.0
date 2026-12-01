Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B746606A336
	for <ath12k@archiver.kernel.org>; Tue,  1 Dec 2026 00:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dd4NGUoX;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W1iAUzT1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uy5s/5KX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NTg1pWnKdR+yRGeX9JF9/8qx+k15T7xCVDdXBArWP6M=; b=dd4NGUoXAnrQr/
	/RRAZMVj5vmAUBOvuVw5/nCkAsVtbhEQ5XSftDO/SIAi+jUj0vxFu6tc/LABhmjdkj+6vvxWVmh6e
	kSGdSddXoM0IqTOFmgYpUgv/PEmbG4ZBqax1dkVyoMZEjeClTZpVAOZEe+7IGIQhOPnPMB3TZcCVD
	peFdmnwgynz/0cKf2VNwO0vl1/zb2Qe+gLxsR9ZK633tjZAuk0FtbIaSQFgeCZclLIOtuWodaxHc8
	rPqN77hwd2mlfMtrddoDO1lQdf1YgqgqujUpc7ahOmnSeh6GzfxSHgKVylZPD1ASqGDZFb8Fefj1J
	1yfG0HZY2ytIkR1lXpJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYC4A-000000069Be-1Mw2;
	Tue, 01 Dec 2026 00:49:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYC47-0000000699z-1pAk
	for ath12k@lists.infradead.org;
	Tue, 01 Dec 2026 00:49:52 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10Wq5Y164633
	for <ath12k@lists.infradead.org>; Tue, 1 Dec 2026 00:49:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NTg1pWnKdR+yRGeX9JF9/8qx+k15T7xCVDdXBArWP6M=; b=W1iAUzT1UIWyZNru
	+3YXujQnW6LfwoL57X+8gUb7wi9tMlyT4o/1A8/mv3dWKLLxD03SF5WmlM0TMW6t
	XlLcbqDNPKWyB+307GXkgyHxxC6DIpL9/G4ishzf0iqif5nMx8M0liLZUcp2WAaZ
	J4Z6IEQFwh4VxnBfg/iBS4DQx8UGf2kqaFTM6j1tpn/7KU2iHKJJ6hTk/+S/b4DP
	Vr+/SGWrizjJhQkd7tI8GWsyMT5aASbacnvAFcvMTNEv4bTpZq08aXo/Ud+Cb9fk
	T2IFSrusJ1NZAoucNLRKVc4Kgi6Au1hWHE0o6Zho5IY4r767v6mm/ouv+qnjlgD5
	bdrbiQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0ufy5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 00:49:50 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so12070116eec.1
        for <ath12k@lists.infradead.org>; Mon, 30 Nov 2026 16:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796086189; x=1796690989; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NTg1pWnKdR+yRGeX9JF9/8qx+k15T7xCVDdXBArWP6M=;
        b=Uy5s/5KX8flw/zXi8EkYXNgigbX1XvjoipxRumT4CLyXUye+Jk4DeccLsaMS/Doxgg
         CgVKJU0FWdt4v2633xL6Dj0nzkbzlzvOWNgdlHh69XAYA8SVbcgTVC/iBTN6YAcw/WUb
         zB7J+g0PjDIj49OvO0LJrVcrBevLXAkKZ91PoSa2/EV1FiwcB/E6TbZvg8+dyMAz+3Ck
         kYfHEhlDWZPIxcLbcyGY6k9Za/arhZzQql9znWhKOKzHcgsF3kQ3YCSwb2aY6uZBSsWe
         xGcr2Q9LFkftJJmJf478h0v9cgP4gD7YeF2VquKLuJLWqsfjIbKVQmm1p5TVpim85035
         FDNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796086189; x=1796690989;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NTg1pWnKdR+yRGeX9JF9/8qx+k15T7xCVDdXBArWP6M=;
        b=fOtmpQT3yKuYpPmAcPVVrpndA+hZICEuoxvq66ihukk45A+e1vkeX2u3mWDCHRuf65
         gJqYD1S8CElWqv5Qh0NQsExWBJe9kTzc35v7hfgmDaefyCFCuddmTbZmG10+sSboQkoG
         m6uQWowE0BwTNH8UVOesAXe+VTlfv/0VFpRv1t11cnrHFM9/h8QNM5m7+SWuG6CeqGQ+
         7jW9buq79R8gC2fe92c94ruMjEpCGxczPbz7vbxtKc+vNkBRl3iX0melfs9t1LTSGHcK
         +2xudgdsfQ2HIRsZ+rAJKihZhdekzNuS7hVixGT/3T2gdboDtTmOSsDdEJRcjucVd0PU
         H3WQ==
X-Gm-Message-State: APuU4Z9jwykj7SCx1IFVJPQVG5swJrDJM5sNzGTZ1r8KSGGh4qtxq9Tv
	Earpjpz7H6oyOyInrVYDyoNNK/k+F9efU8T0qFfYrVXGzsNHg5wak3Cx1I7cJTmA0oWUiLCBRGS
	xOyWkQmBfYK5tFck65Fa8kRFICBQw0L9OHEED9RPN3Bcw4PGeXGIXiXT7eFkLibpLlaEyExd5
X-Gm-Gg: AZFdTZewuT8HPEgfN0DulX1vOsasGf9Ltn4+o5s2xQbuT+9qrPiIykZ6Rx2GqK35iqM
	5VmbTl6yDxlPv6q+HxFONowWFVa098mRecpsnKfMf+lsHY01z8vRIYpY17wLG7NxG93+NKtnxBM
	5RphHtgF8cnkpDpHViDOt3y03jJ+Hj2HdTM8kxutkOUMUqOyKMh/Np/INQ6ZuEUIgQKpuAmc9Fa
	VdX3kXSdT2OeGAUiBre9mtCtLINGDZ9Z0rVmFIZmRtUmqX3ltsZRZJrfRQp/wDOQaCaN212WsaF
	uhiMFBJdo4wg6xZ44lYL4bJaCLKu/upr55BzXKNN4QEi+jswrUT36hTtdudCr1GNcbyvp+8mC9i
	9LWS9JEk4FrL489Rf9Ggd6z0uXfmBzT4KzEfMdYButb2nLqIEOSCuT6GTPR4uInrBR0rrJjNmng
	WSnCdOvUwPaRSYWMLxKoLYyMgB7kg=
X-Received: by 2002:a05:7300:430a:b0:382:7375:1306 with SMTP id 5a478bee46e88-3856fc603eemr46410911eec.14.1796086188982;
        Mon, 30 Nov 2026 16:49:48 -0800 (PST)
X-Received: by 2002:a05:7300:430a:b0:382:7375:1306 with SMTP id 5a478bee46e88-3856fc603eemr46410886eec.14.1796086188336;
        Mon, 30 Nov 2026 16:49:48 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm96292198eec.7.2026.11.30.16.49.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:49:47 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: ath12k@lists.infradead.org, Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>
In-Reply-To: <20261124-raj-mailmap-v1-1-eb94fd73c492@oss.qualcomm.com>
References: <20261124-raj-mailmap-v1-1-eb94fd73c492@oss.qualcomm.com>
Subject: Re: [PATCH] .mailmap: add entries for Raj Kumar Bhagat
Message-Id: <179608618744.2256147.4364075559120196055.b4-ty@b4>
Date: Mon, 30 Nov 2026 16:49:47 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: ZDMu_fZ3BR4oHlx1ANaWoLExOXjguUY8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwMiBTYWx0ZWRfX0JLEBvkKsKwR
 KgGhe4tgDcumSxGhBforAyix96Lw+xZ5wg066xd1NNfjK7ICrhR/PExeyZhZ9IpaZe9wif8/IxF
 Su0ARwjDjFqncMbxO5tHmt5B9YaO56A=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0e19ae cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Z3aJ9AncTt6e-7OjGH4A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwMiBTYWx0ZWRfX/2E44k09xyfx
 PrYDDS+w2oIYOBnT6aPEvj8+PcYFeTz9LR5Rk4VlMO4wgZuPt9qVriFVepITfN7kcqSc8L+cPoy
 qNR1WRjicXBV8rxtiTtpxSvO2zeDr9Lw2Ftpvc3A2SFwFop5uXTBXXLWay5DfgzH/Cqr6XA3V6j
 xbSzw/q1MOS1I+Kn2ab1DUgMs5Lj8iCdvLasY7Sau+sxFfezT2gEirAD7FS7doeUev9KJ+9ESEt
 SfJP1+0Q8kHN/NqiBhn9WoHNBW5CdnaOOPxuqSQbuckT9e7oRrxsb9UDF2R+/9OqCOZUmtGyMXv
 E4nw4rmqbVy7ddZy6sgBGjkCA89CsDnVh/o4ojucXZiXpCuSxGWgRAU7EAoF29YTerIgwe2txtD
 /bbpoNZyN4AaRsbF9Jm2DiKoHWbklHcvvNzUbg5I1MxZdIe29+/sj6oZ5nDugP9MHMeYD/QGpfg
 epNWTyASzTZNcOFxubw==
X-Proofpoint-ORIG-GUID: ZDMu_fZ3BR4oHlx1ANaWoLExOXjguUY8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010002
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_164951_594436_8DB5686D 
X-CRM114-Status: UNSURE (   6.36  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 24 Nov 2026 10:23:16 +0530, Raj Kumar Bhagat wrote:
> Map past iterations of my e-mail addresses to the current one.

Applied, thanks!

[1/1] .mailmap: add entries for Raj Kumar Bhagat
      commit: 634354d00da498bcfa84bfe2edfd5298294cd6c9

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


