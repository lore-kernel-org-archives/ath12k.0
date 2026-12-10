Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37257606A31A
	for <ath12k@archiver.kernel.org>; Thu, 10 Dec 2026 00:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H+N1cd01;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IQo9guBX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=N6iZc3f9wb10W9mbuAf4ICWwhsR9PyJ3teGpqj/7AR4=; b=H+N1cd01GjBMnS3qzSDW8zMNl3
	T3AxBW1hBmPXENWciQWeuGlFISAG4XAQpIzI0gqAYuzEL6l++27Xazs3EsSXVdU0EBf57fEi2uV8B
	huucE/ZhijD0VgMcdCEDWvbSKjDmbZ8nHlxkeYQzDIqIAUMAOzDVS3GanRgc1CjIFKqTG7hCL5gxQ
	hltvrISLhR7ZLxUPB4rOHN8JrfnOA1MznQq1iQtu2mPCU30UGz00dIVRUdCKsSuVo2+0hSnj4RjyC
	rR1KSOmMRIYdWaS2+IpBys5n9phFGEm3qVsGnBH0piEsRaS9dRvMzhPbjI0ktVTcd31sfidQGsbIA
	4uPMoH5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSR8-0000000DaEY-1svW;
	Thu, 10 Dec 2026 00:55:06 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbSR5-0000000DaEF-2lDj
	for ath12k@lists.infradead.org;
	Thu, 10 Dec 2026 00:55:05 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NP4iJ2749104
	for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 00:55:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=N6iZc3f9wb10W9mbuAf4ICWwhsR9PyJ3teG
	pqj/7AR4=; b=IQo9guBXzT2omyHnh4Bma7PZLUpqrBw1r6it3wldTmq9t9eAXmD
	EFkonvMVNNXf5vCTHOxtSo3oXX9+Q5bNqNeFOKLQSadbUvwooiuetFoaqG7pdfB+
	WWMx7anhiG70vwFFthsf4NHlSt3i/hHcpvoOUh+gcjsfg3tIAkJsTXcxbLEj+vlH
	d+P4Mane7ovMSc2m0+IuztJJhNH2bGr/rKWdarCjDM1E0LfUbQx9MA9mu1VqnjhJ
	wjvyC8OWHrBX3AEA82k6T82JEAK+O9AZAbu3Z+26Ygv/AuOzwzYuuizEPTX21VDf
	Ke+7/wrYWpCEoWt922iLRpyI0n1mpWIUwzg==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b9rsm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 10 Dec 2026 00:55:02 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA0sxBq3836872;
	Thu, 10 Dec 2026 00:54:59 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-pkumpatl-hyd.qualcomm.com [10.147.245.204])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BA0sx8T3836863
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 00:54:59 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 3914174)
	id 31D70645; Thu, 10 Dec 2026 06:24:59 +0530 (+0530)
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: jeff.johnson@oss.qualcomm.com,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Subject: [PATCH] .mailmap: update email address for Prasad Kumpatla
Date: Thu, 10 Dec 2026 06:24:56 +0530
Message-Id: <20261210005456.719612-1-prasad.kumpatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwMyBTYWx0ZWRfX0V2uxyOupFUQ
 3yt9hP0tHXkL1k075rzWkkQaeXtlw7/69ks7t1oo1V5+EV27A+pPsUKFxkjK+h3ZIVSsKF41j3M
 BSnGY4jxnW6IsuHYDwJU/pM16x4JB9w=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b19f866 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=8b9GpE9nAAAA:8
 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=COk6AnOGAAAA:8 a=LpQP-O61AAAA:8
 a=7CQSdrXTAAAA:8 a=zMqgFnQWW24czSXJCR8A:9 a=T3LWEMljR5ZiDmsYVIUa:22
 a=TjNXssC_j7lpFel5tvFf:22 a=pioyyrs4ZptJ924tMmac:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: kPbjpXhbX6P1oAVbN0XwyU5IIprhO1fz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwMyBTYWx0ZWRfXzVIracqCZiDh
 a8E+E7humt8d2NEoKO7fypDLYdkMsLfyZSVnYbK+E+KEW/k74nFaehulKvuqD5nQ0vFVdJFuH8e
 w/vZr/8E1i+UHlcBScDf6mBIPO3+wOIWrxYPEQMQHXKuHxAzkJhBkBXlgoW49jL0dwA5+1tuaGr
 992qz0opssjKjbxvyzKphijJ4mowYkUe6rTG6Vlq2IqOc+tqmZvQq/nzgZeNrycaoGkh4Edfr1z
 5PoCmpnxNYd2GX2+jtvtzIC5txFlKVEEmyXZM4uwQAvcoTF/uFFM11iFm2SeAWdNQOd6gPKVOZi
 qlTxnjXlHvttDCp1SlfqbCWnqVg3PnqU77/mb2E48fGU1FAc3SqWnWJ28m4EgP7nWdESCxUDxQr
 GidZrbhZ5J2zxYPSHI6Wq5YRpikvzZ7HgfxIIIJr9PMetowwZK0McDj9lcEEv8jdavBlIiau3cX
 rGCZAwAak8Agw0qxu2g==
X-Proofpoint-ORIG-GUID: kPbjpXhbX6P1oAVbN0XwyU5IIprhO1fz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100003
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_165503_711392_15D08870 
X-CRM114-Status: UNSURE (   8.05  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.7 (--)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Map past iterations of my e-mail addresses to the current one.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index e6c8ca50be85..da51dd2595e6 100644
--- a/.mailmap
+++ b/.mailmap
@@ -808,6 +808,7 @@ Pratyush Anand <pratyush.anand@gmail.com> <pratyush.anand@st.com>
 Pratyush Yadav <pratyush@kernel.org> <ptyadav@amazon.de>
 Praveen BP <praveenbp@ti.com>
 Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com> <pradeepc@codeaurora.org>
+Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com> <quic_pkumpatl@quicinc.com>
 Prasad Sodagudi <quic_psodagud@quicinc.com> <psodagud@codeaurora.org>
 Prashanth K <prashanth.k@oss.qualcomm.com> <quic_prashk@quicinc.com>
 Punit Agrawal <punitagrawal@gmail.com> <punit.agrawal@arm.com>
-- 
2.34.1


