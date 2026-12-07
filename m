Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3325606A33B
	for <ath12k@archiver.kernel.org>; Mon,  7 Dec 2026 15:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iJ/6UoLh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BtTu9cCY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d5RjYTWy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zo+Mob6vRRi8WVH0bg4yGR7LT+WRyVpzfLrwGGjLoUw=; b=iJ/6UoLhgUjgLp
	mmoQomzhwYTu5K6NILXWnLWm9svw4nm9bLKE7PENAgY7tIUg08LVzSmICuP5lMScp5rVD1Iz+A+wa
	FaC1d+pypXs43eY5OuGScQiSfEnDiDoyO+vqWhkYLe5jlbdTj/EaazKgPLkxTu+oksKj8e78H61Ms
	Y3murJeQtvZC8xbW/dwo1osUv5CYprnFGJYdBSuZXaU1v2DEsmJOdkDdZGa7vH1/26qldRnOfCem6
	quWDGmGoBKmG5MYRmK4qOslRK9orz/0mBkEqiQWyuY9bedfkRFw0AzRwWQXDjl2GM20ipd8dNuXB4
	WghkNTk/Fz1JA3KPAPUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaZV-000000069TR-1Rci;
	Mon, 07 Dec 2026 15:24:09 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaZR-000000069SB-3z1Y
	for ath12k@lists.infradead.org;
	Mon, 07 Dec 2026 15:24:07 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7CdNl43642050
	for <ath12k@lists.infradead.org>; Mon, 7 Dec 2026 15:24:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zo+Mob6vRRi8WVH0bg4yGR7LT+WRyVpzfLrwGGjLoUw=; b=BtTu9cCYMX5j5D3H
	fjRCKykWkj/yYMyjZU8+lbwFuXnYI0MEl4RQQY4zAPccSjj6GRt1EOiaBDGO9LVu
	bZpdB1DJEFH5RLxaJfErLv4Tj7cRbpuU7mjgiErn8y0UpJnLx27OZWYBH2PC85tZ
	8m2vFNyh4aX2uEAXpI3h3FgZzBMsCkOkwoGkC0mQz2h+FvBjvfP7FREwGIH4kYxh
	D1vtspGHxs9HZxqfFGKY/Yp8pFVY8kHoxH2yJtzncrBYiGeKlrugGRoFeG2C90fY
	dpPaU7MN1UsLNQgomknkL7LZLtiboGIvpAZns9H0m8CSHIhHOpoFnR0tQjU+udy7
	RO/S4g==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e8n02-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 07 Dec 2026 15:24:05 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso4857420c88.0
        for <ath12k@lists.infradead.org>; Mon, 07 Dec 2026 07:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657044; x=1797261844; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zo+Mob6vRRi8WVH0bg4yGR7LT+WRyVpzfLrwGGjLoUw=;
        b=d5RjYTWykZvqpEXEEnSjGWk8Vjq1xwv6T2xRTshjFXyRqhO001mrBRH5UfF8oOYyMj
         d1uoicAD6FAhJqus+n2Ej3Y/Fk2XzO40xik0fy3A3msnnywWdKxIifT6BsQ5rR8I4JIn
         rkdZzzrp9Y/wzDiN73KNieDUUWNuaQe9rTDO4IGu71S+JQ6T/z7hgU/5V6ItWnJjnTEo
         zX9H4eQ+Ru49VdjeXw2OvsCKeHjEmVr69GPddRjamiH7bwWTl7fQIgB8YrH/DdzPgUPD
         uKSWd3TP0t+cAJr+YbWCx4JPg28NxBud4WOfo4tRP3FtRsNdC4gv2cVKvsDFTrCRBYgT
         JK8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657044; x=1797261844;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zo+Mob6vRRi8WVH0bg4yGR7LT+WRyVpzfLrwGGjLoUw=;
        b=lgUEnnexIEMTBJ5V+5fwLifaqBqpztBhZCjeQlHS+Y9mDyo2iR331uDXrEzBit5HZA
         IszAtnFUu//ywaESZ9dKPR+r7os6DqfhAsnXyVaS413ctT0iQmomgTkfIWy/evOuzUYq
         kHFnS0OeBy15uXM7GtcQF6I8ASIwf7oOgNmhEwLKAseKZ4L8EvLuHCgtGthvNHcp2TDT
         wIvrUDSgkQS5CVjni3yDz5OY7dplycjNxU3rvK81gkpsdDPY78uKkJTpHmBSvFkylz01
         h8foU/RksiKrrK+4cUgOr3iWve9eufoYkzjZi/WRGvkXTVPzx3e8FCV3wHycdBorMV9w
         vZjA==
X-Gm-Message-State: APuU4Z9eTLxCYaUpyfj4ho3PNyYz1w/ErO674EWGuRxsf2g6XiG741L6
	jo+3TwTqVtZpNyvkIv3pihYaxEy57jNV59mUvWkZdUVHtg1OU1s7Tdj18zO0InL1DUhOC4TOBda
	apUohiVfM2O1ol0ljh6L+oTpd/FIOJZ5EjViCwsgdz4YldWcUaIlsPXZlf9vVqMKT
X-Gm-Gg: AZFdTZeW2ffbF5ww9YKQBDfTmM0jJ/v4sFru0XvEYQQlVz2vD7g1+fphgf9O310SCqq
	Fmyd4wlRPkB0wmzznxKy9admeehbl1q+cbyWvXJtW0Ro4CTwxvHCakFhjnoeJjpoI0tudJT8OES
	ZhgNinSv4samEH16Xw03pIxqggk83rRbZjAFPyo4wRJ5EIas0ju2p2EoiUE9LMd7wqhza2WR4fx
	LtKvaSAxuw6/f5pSS3ukWNs0WEJ7GAdLdVl1N/pdjKzRkOM8dV+zKJ9pWxjtlAxE5k6336FXv0J
	YIrJnlr4V3Zvo+5BRyZsG8SgRSutaRU2qnUiUbzUKqhHyI57dittv8uPuGsGRVnKxHV52SYjrEa
	QQGd1q98usAFPRcu22yj5FwkA5qBhepI0pZlr2d7AP5aoDV0n65GsKukUa0s8baGWoZxfKki9Co
	mSgpwF3S3JPy7YNzitdE302fcaPB0=
X-Received: by 2002:a05:701a:ccca:20b0:1b2:373c:997 with SMTP id a92af1059eb24-1b5d7104e9cmr10196320c88.25.1796657044059;
        Mon, 07 Dec 2026 07:24:04 -0800 (PST)
X-Received: by 2002:a05:701a:ccca:20b0:1b2:373c:997 with SMTP id a92af1059eb24-1b5d7104e9cmr10196287c88.25.1796657043327;
        Mon, 07 Dec 2026 07:24:03 -0800 (PST)
Received: from hu-jjohnson-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm36570845c88.9.2026.12.07.07.24.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:24:02 -0800 (PST)
From: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
To: ath12k@lists.infradead.org,
        Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org
In-Reply-To: <20261203030601.2294890-1-karthikeyan.periyasamy@oss.qualcomm.com>
References: <20261203030601.2294890-1-karthikeyan.periyasamy@oss.qualcomm.com>
Subject: Re: [PATCH ath-next v2] wifi: ath12k: Avoid using dev inside the
 HAL object
Message-Id: <179665704258.2137848.15232052770332211735.b4-ty@b4>
Date: Mon, 07 Dec 2026 07:24:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: n4R6T1TjqcrcxwAiax3JVKresPxcSzLp
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16cf95 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=w7FdJDglYFwi-1TkrEAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX/npn5ts+UL8N
 yXs6c2Pf2PN6ogFQnPLoGZ0O5BoaV8IAsJd/MZj59Mvmu/HuwQIJt3OdeCfj54Cvh0l6mOBotU/
 8+0OA1xFprVGvYeefxVWQMRMGzpqhmu9cLTBfawuv7bLkqmgkxxrcJa+JsI8TdDn8Sfyy5NnlgN
 1nTLBTQt1q/q7C1SvkOP2aPHRz5al0tA5hM2zC/9mdrL074CZt1/4+ppgUJMDPqV1DLN/wUHNz5
 46Hd0ENWxJkMDSuM5s4PwigfiilkIdp+QQJT/pSKczmm5YL+tHqE34P/sUVDv4trESTHQuyfaYG
 y/1Myb5ePmgTQ4zssCL2o4kEjiWmGOOelVStA4zPIB28uAOu5S+laDADFoQ7zj2FOb+nEm9wjGc
 PNSgI7IVY1FoAiiNn2GWrvoMAdKAVA+at8+6E89n6IkF4YqxOcg1KhUmCD5U134RGFkFFLyL4vs
 SDocb+NHs/JDfmoe3bA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX0U4WlhXKt71i
 3WSRXODzy5gYlISCGsz6jvFmpC4CwbcHhuAQuqzamRb1kEN43ZFgGLlKMwemWTO0v4wafS58fli
 bfKnHTArGekW5zJZCh0zr1elQdAY6bw=
X-Proofpoint-GUID: n4R6T1TjqcrcxwAiax3JVKresPxcSzLp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_072406_020245_4E239D92 
X-CRM114-Status: GOOD (  10.92  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 03 Dec 2026 08:36:01 +0530, Karthikeyan Periyasamy wrote:
> Currently, the 'dev' pointer is stored in the HAL object, but this
> is redundant because the HAL object is part of the 'ab' device handle,
> which already contains a reference to 'dev'. Remove the duplicate
> 'dev' pointer from the HAL object and update any 'hal->dev' accesses
> to use the reference in 'ab' instead. Also, pass the device handle
> 'ab' to ath12k_warn() rather than the HAL object.
> 
> [...]

Applied, thanks!

[1/1] wifi: ath12k: Avoid using dev inside the HAL object
      commit: 5a8133e555325daad4cb4638887a5dc55e9e7ed8

Best regards,
-- 
Jeff Johnson <jeff.johnson@oss.qualcomm.com>


