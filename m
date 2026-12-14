Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C90D606A327
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 17:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dDK4YxBD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eAb82goi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FNG5iOf9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sOAikpon6R+cP51OjeepXtAe46d60NEkf0Bfyd6BmWU=; b=dDK4YxBDkhYEAVUBKdf5199kQc
	pGFQ5yNrfSIOl0otlHVTK29TVlto7BYCFH/gA5fxFKSScEWbI12P06nDqASyOxR1Ok36smKedL84B
	nn995uIru2mmPM9Aynxu0iZ1zjbQ7+2+oEl0VaBW++EfjmDo2bLaCD85SP56PfhuQwWq2GEMSQku2
	G1ApitjLeLl/8nxjABsRSFaG+7aDZXH/eWtQ8QGkAjPdHym5TwfydGNJPRWNue8fs24imdlY1G1Rg
	JA3ZIyV242TQxEZLW2NojesHvAI77MBM5QqxJMbWQGQaYLIvpQDVxD8kjLWf7Y8XYSDQAByJ6Kl78
	P362LX4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Sd-00000008K3G-1LrW;
	Mon, 14 Dec 2026 17:03:39 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Sa-00000008K1U-3ucm
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 17:03:38 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBEf14009991
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 17:03:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=sOAikpon6R+cP51OjeepXtAe46d60NEkf0B
	fyd6BmWU=; b=eAb82goiOZqQmcIi9ATZ/VMkgjua2DAOMVeVMLlEJbCcrmN6I4O
	9VI3ncsEmyuxRKhyw42SEzEa+IGz+0yfUECAUaom2WS0i+ORmzVEOXcj+B10i68S
	BSNmFxK88cE5SiT2fhZ8BRfsPh/SrguMHbf68S4sIyTSsecFMMtwika2R70xa5A4
	P4zhLzOavCWWmYxLGguI0FltoDJjGPyHXoFZjMD04Gn7gVmJW4CVvmzcta1QcDAX
	iUUcYDOd6hU3kqT8b7/6FGa+Ynbffah8gAUGjuoKqknkytIdIcGbdybUpXLLHP/b
	P9/if82tUKmo2qKtyBnrcTt+iW8jvaXr7tQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ksfry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 17:03:35 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso317388a91.0
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 09:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797267814; x=1797872614; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sOAikpon6R+cP51OjeepXtAe46d60NEkf0Bfyd6BmWU=;
        b=FNG5iOf9Q/ZoJM8gzs8DHFvbS/q2xTQ3EeyEdPAVd3+v4rE55nlWHqhlFlqwSeI4je
         HvtYItCfSLZYaZ7tUUwuBRdnSFnsgRfZ92/jcbi0zduPlL8WxMYMtwveFyktKV0zrynj
         khyAP6zXhVAjmIorWijjv7c29/EKyf1o6Ca9ZBCKPJCU08XvmwYI7qdbZ+GpZBNaPn0M
         8e/idu4Xz1cZdMwbSbU6CdhirRo82eArkN09DoTcyEXWsCvD2Rr1tNYXAPjt7AmablLC
         ptKKMl5L6fSO7GqIJb9snBpWyTD4Iyb16Z3+EsojId/gNwhM6oDNW2xIulCexCESjMNe
         EI8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267814; x=1797872614;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sOAikpon6R+cP51OjeepXtAe46d60NEkf0Bfyd6BmWU=;
        b=MQOj7ucGlFgZmU1eKVB59V6/yNy34eaf1WaHvoo62W37usjI3sfiYRJC+NI5py//sr
         j0AwUZt1rOo77e5V7cpbJUKT3ccakRYnm0gmYkXRMKFJB/VO6FGOyLRnawKACDsTMGPH
         CkvNUAdl3jcUuxjr8keDAhsvI9wJvj1is9dxPMOv/6CQ3PVWAEo5EhNoSb5skB5UDBul
         lgukyJyZn7CR4e/XYynPHMcdReVEjYNINRzJsVp1w7hRzlHzxfOhtg7QF5Vv9IU6tWRK
         pG0uRth/bWDoe13mp0SOQXZ37F6sc6ujDxyumm07huFKEh2hgZixNiUP/TXAp1ku6CWB
         3A2Q==
X-Gm-Message-State: AB4q+uH7Fd5HpDFJmJBoCmldIiSBz7mV081OSe37cTYrhCaT2jPlGKlF
	GYRBy7oaPpsipa7cOKhAHc1ycw+DsGPiH8xPyIbC8j0c98ASei6coUutTcXKdviOuBnItVEzfmB
	Ig+b8HCCNw1lLxOQl0Gr++lTGT59+4Ase04pf7Px3THu8JKiFgon350UCEO3r0d2P8uks/Uhk
X-Gm-Gg: AZFdTZerInJNhQc2O7Km2ujwpieHduK3jI/dy8J58+oW3blhE2YkwvFnDfsn+vWjCJ9
	S56LMTijE4nFln5Wgyr5sg+Stnz52HsVAIS1i1I/v0K2DqW0X+IWt2NmAVcx32wvyOQaUvdPtVN
	uHusDk5sXyYHkd0FAJPMy3gpcf58eRwFuK6e+817dRMsCHWgRHQNZL3UnotSjj//+uVbN6WUTTU
	xs8P90G/EBwdGb95JzrTpFtKqEbaOfZ6P9yyUVSIyxYEZaQfhf/COljtYGpgLJKe4OydC/+JNut
	N6RhbGCxRJ3M2T62JE/WNTqW43cWqEU8jcoEE2nx0ukYav0NBXc5sKFyjtzVJIBcYt5qAMj1bIf
	An87s7hKPlPwUuTBRHYUhooXZwAdGW/+DcxjPiMYE8PufYjAefuFLH6OFD2BkGcDgmkAmLQvwWP
	mG0rY/JAf93KbGKLrvD3t2cuLJeuGurkZ80Nlx2WGBiI2xcrEJftV8ZnbNaB49YqL1WQ==
X-Received: by 2002:a17:90b:4483:b0:3b8:a697:fc69 with SMTP id 98e67ed59e1d1-3b92b422ca3mr388888a91.42.1797267814039;
        Mon, 14 Dec 2026 09:03:34 -0800 (PST)
X-Received: by 2002:a17:90b:4483:b0:3b8:a697:fc69 with SMTP id 98e67ed59e1d1-3b92b422ca3mr388867a91.42.1797267813507;
        Mon, 14 Dec 2026 09:03:33 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b55a3c4sm802474a91.1.2026.12.14.09.03.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:03:33 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 0/4] wifi: ath12k: fix DP and MLO initialization error paths
Date: Mon, 14 Dec 2026 22:33:04 +0530
Message-ID: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX2xdJOD61UBab
 8s5FdfoycEZKEtvvYkFZllzFSlUPl5B1zqAr43p+an/Ay0/P97D0/IFuqa5SqiwRwpl18hyAqvk
 gYdCFwkYoDZHDUeoXvXJo71eljb7g6g6cy61esJiUnXVqH7m2cj69swvVlGm9W+WUGBNOABUuc4
 BtNwXW2e87j1JY3BHsNAVGtK8h1PMVziwKXJMSAY3kwjIjq1Iezz2GX447BC10lVyl8MoIcXa8v
 iAH5MzSLhchON/I7B0rH8rjl0+UtSlIuxulqVUrW5KBV2zRRVnxrhI0cRJtLd9gf4ALffkF+v9I
 1q1vnb2rOqm+8a6JQTriyqEOVo2UhNdpxPZRjoDysqqTWwAx6ZbdsOVEALQTvTTiNRojir5zdXx
 pfq7IhGR+6hYgWKv7NM2/LXggiOXsc94hdoldWBWRyp7Q6C+WTTojzez9pQcwo/FNnj4z/g9jVb
 Q+9zhKUIyD3YpEYvBVQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b202167 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=YBTDjeoFzLEeGGdlQGkA:9
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: CdWTi-okUX34NpVmBYk4g4uW9isahWVW
X-Proofpoint-ORIG-GUID: CdWTi-okUX34NpVmBYk4g4uW9isahWVW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX5d58I5QFXxoJ
 LU+D4ZXHLCkT2neKY0xq2QM5CLllvhkgx7xHdaydczJp8oqlFSzpSs0w2YApgSWS9FeOPMEYpLk
 bHy7X4zaTL8DvEoJ8blVg3Ophs7EjuY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_090337_099672_81A693D5 
X-CRM114-Status: UNSURE (   7.98  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Simplify the WBM link descriptor helpers, then fix DP and MLO
initialization error paths before the DP and HAL architecture
refactoring.

Reject initial RX buffer setup when replenishment posts no buffers,
while allowing a partially populated ring. This prevents initialization
from reporting success with an empty RX buffer ring after allocation
or DMA mapping failure.

Release the previously allocated WBM idle ring when link-descriptor
setup fails. Keep idle-ring cleanup separate from descriptor cleanup,
and call both helpers during normal teardown and later setup failures.

If MAC MLO setup fails after earlier radios have been configured,
unwind successful radios in the current instance before entering the
shared error path. That path tears down earlier hardware instances
while preserving the original setup error.

P Praneesh (4):
  wifi: ath12k: fail RX setup when no buffers are replenished
  wifi: ath12k: simplify WBM link descriptor helpers
  wifi: ath12k: separate WBM idle ring cleanup from link descriptors
  wifi: ath12k: fix MLO setup failure unwind

 drivers/net/wireless/ath/ath12k/dp.c    | 36 +++++++++++++------------
 drivers/net/wireless/ath/ath12k/dp.h    |  6 ++---
 drivers/net/wireless/ath/ath12k/dp_rx.c |  6 ++++-
 drivers/net/wireless/ath/ath12k/mac.c   | 13 ++++-----
 4 files changed, 33 insertions(+), 28 deletions(-)


base-commit: 08b74cea6b1234f1bd23f02424322b2c23ea2bcf
-- 
2.43.0


