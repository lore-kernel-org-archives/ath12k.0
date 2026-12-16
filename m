Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E26606A324
	for <ath12k@archiver.kernel.org>; Wed, 16 Dec 2026 19:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ex5WxfXE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TnXqfB2T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hvsSfD0e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rAy0ATOWWaADj6NJUUTCzckB3fe/J7axy9hzHFiF0SI=; b=ex5WxfXE12WTb0Lhrz/ps94yHj
	7fD2FADo8wBH3gjoRgo2XCTNfvQDb3phrJw/GdEwmKVX1rI8k9GV4cF444Sg1G3LM//r2U0vj9JrY
	ObEG5iqxFDbSeThXXMlq1pizcaPT8XkkRcGuYHM7ZZrxpincYJXzhjE4wjFAt8YlgFQADZnkJxcUe
	wQgh3Mcb4znzZq5bL9BdQlLl0BxpqpXNgpUDOL2O6fiHo7miVuoCWsWLOAll1HVK3JraKyl03rUtf
	Qacaqa+caCZFeG9LM/FQUAqls3A3A+WdLf3//vbhJsWK3g6J9khwpYvQHFTEQn2la9otPk5VI6nmU
	M9uqC5Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduX2-0000000Esel-1yzF;
	Wed, 16 Dec 2026 19:19:20 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduWz-0000000Ese6-2iK2
	for ath12k@lists.infradead.org;
	Wed, 16 Dec 2026 19:19:18 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGIXW3h1030842
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 19:19:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=rAy0ATOWWaADj6NJUUTCzckB3fe/J7axy9h
	zHFiF0SI=; b=TnXqfB2T0TfDgMUBVBlp6KnTALmOsT0ruwF5S6GQ41tYopejC/l
	BTEDQmRu36O7t0UvfqglNJk4QKtJLZlP+YTPuHFw4VjtgInvhr+g61Z51MeuuY0X
	kswYJr1m4BPqjpXbVn+gQ7IkPlLFQa5CzNPrq7AITpUPLEvtNmZQ73zY5/rBrgCH
	jn7g7sDVwwFCG0Q1VGA16qB49j8+GnDjNzWOsrPuyShtxMPZHn7xqg+s67Z+QAQ2
	S70F4vXLT+I+MDd8X3Vybp+QQBTShRJFrtV/PLydKEwxPOTffBPVBt8iFevJDAQz
	ZzM/5Y1gl6Qkp3x90/srdeNI5zFVF7TelTA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e07d9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 19:19:16 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso26659405ad.2
        for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 11:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448755; x=1798053555; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rAy0ATOWWaADj6NJUUTCzckB3fe/J7axy9hzHFiF0SI=;
        b=hvsSfD0eCWBTSa4FAVaa5l/ZI7mwHPUJCqN4J3kjFC6eb37vzb36TDnrdpn0ublzjP
         Upm82x5Pnhd3EtPHctFERbJ76/kY57RgUjzlbgvB2OP0s2qo7YIh3/+ygEokns2RaLK1
         To7Ek0nxFO0Wl0u/5O3GtotaK9kPIT5awRsPkEgeK3YXLg9MMPjJsWAXOPq6XfwI8Tmy
         ZWKhyUsDm5okjvfFyNEzll9cdJY/y9Zex+7/4B0SeQWOkWz58S52l6eEOSRlznLkONno
         jDiJm2oMP6FPq2cbdjD6VeU9MqyIMD+2rU1f33INmP7bP44R9aetjfk74+h+4gbpgOz4
         LnDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448755; x=1798053555;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rAy0ATOWWaADj6NJUUTCzckB3fe/J7axy9hzHFiF0SI=;
        b=o4p7zySzvumzfn7OQ0FDP6tJUcOq03JkI+PT57QEN3ctWxlpq8WQIbCgTZWThegvK7
         BGckka4VbSREg+Mlk/LukarHNSdpct3KIxxWAhX4EYIho19KBGjrS+xLYQVlkohCq5Kz
         9vCIbXqhshnd1CA4L5wDB3voEF/aPO2qLGadXJZ+urE2ONcgzW7hAYOfmLt8VkBUGsS7
         tXdgx3tST7j7rqaQPq5aMUmPPZwDBCGvFvIzaYoxaKKDT9RYBaxGl7aNwctLFYKK2HP4
         WX7DIjLqEd1MfrguTOXiXJbZdAhD9NuT9JW1fGF8XC1RBQHzHn4kAqL/s5aw+Xy71b/B
         tXaQ==
X-Gm-Message-State: AB4q+uHM6z1deOlDAs129E35MQ7HBSW0l0ZshSrahtjNzWyVp2ie4Wf7
	Ubsvvi/I/Y58zWXjTtoXOhHhxRtNND7D8r/7qU8zc6YjzsEHWEpfIdyfY8FEYXh0KGQ/jl2N5FG
	sDsOB2F+i2ds+AvDtx2ShNgEAUgtzPDAEdg3lOsIye/Gy6vHC0qVy76QZEQPUKNHKDanlfQ7s
X-Gm-Gg: AZFdTZeAw8WEj6VQp9x720D1StRUXmBcIourn8CD+MGJ5i7/VMI/QxzLLk99DQ3QZpU
	73p0Yrk4sdMwJ6fVnP/DBrySc8PhVAe1SHcfHHTKlBTZ0EwmTcJo6k1eeXLS7MvKyVONcd01vIv
	f1Lo6LEI4aNP4st4UGg+fDU+ykmKcLJVcHJA9dr3jPOI+ZJbBPyzdNRJaZZY3ObAT+T6eRwthx7
	g1JYtda3IAGNFdohmutRL78Yq7OYO5AH43cSvxzfT3obPTnrFSxhs48WPfOKs5AdrEdpMx8e2Mp
	WW1x3DuIWXR7rAay530gXAe/G6OwtXVLhaXOFJWbyRFQWs5MyotnTbg5pAw2hIFCIe0CoZzDFxt
	CWl5df6sSsWH8dTvyubExKtP8iGMCMbNGLZs8ogdqgFtod2jWQ3Xs7evlnPy7TY14Zkhidhj7YS
	fTFeL5dSSXxRWxvnkwduOg6Zi4/QPownsWa93s5xZgM8JHI12H9gjk24UFQFqpvNcpg2kq5DVN3
	CPx
X-Received: by 2002:a17:903:2341:b0:2ef:e59b:f562 with SMTP id d9443c01a7336-2f51ff0c286mr41786465ad.58.1797448755373;
        Wed, 16 Dec 2026 11:19:15 -0800 (PST)
X-Received: by 2002:a17:903:2341:b0:2ef:e59b:f562 with SMTP id d9443c01a7336-2f51ff0c286mr41786225ad.58.1797448754906;
        Wed, 16 Dec 2026 11:19:14 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cac2sm54593575ad.50.2026.12.16.11.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:19:14 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 0/2] wifi: ath12k: fix DP setup and recovery error paths
Date: Thu, 17 Dec 2026 00:48:56 +0530
Message-ID: <20261216191858.3801329-1-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b22e434 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=O7fxp-UiQrExhOH50QoA:9
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: _Pt13GCNaEnOhuJd8By4Y6mKt0-QFyVQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX3JqKjc696d+6
 0vupGQJPm2VkjAs9C0RT1Orm8czUTyNxjUazvjMgRLJ8nJlOo3hShQGyo6g/4tBthe5qI3rjqqO
 I59cvSxZSVQX2CSeCHvkBqabBpmNb1c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX/qmp0oZ//H3x
 l8eaQ7S2DVzMkuCBFQ1wn2GmSLlmsjUHMIxupHqnpZYPHl/NUeTPjnffnM8ZQmfbpOZNvd9PK38
 q1zPv0DHLMTCgq9J5zFx4ZCPpKkRAYPBX3xrDnVlCdU1iaaWVjNSJ5GcmAHaeYxOYwzrSYrseQv
 NOk7bE2nxQdvJesaWM5MTNk3KIjFScGSTYd9HgVsFJwgsH3mbtCUQDRidBoRhx/+BU9R8uAIsqc
 XnKn3tvx95ASA5f69danCFizDYVF3IAAtyTnBiIuBNQ66WbJlN90CdxJDe89dvwKtQVPQ3DVj43
 klCxe0UMjSVFfnADxzV8n80oqJ8J33nbFSM/0H8ZYO0ZqNBatfQ+4kTT1OHSLy9yv4JypVEwxHi
 Yvfalvh8lQOjUZ7KBl+a1cQqbOVsyOOVOB3RatFS6VBUJU5FZjDX4M1hteKbB7BsJvOKQzsH8k1
 DaaC3Usn99/NVbQUbwQ==
X-Proofpoint-ORIG-GUID: _Pt13GCNaEnOhuJd8By4Y6mKt0-QFyVQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_111917_798231_07A12040 
X-CRM114-Status: UNSURE (   8.97  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix two existing error paths in ath12k datapath initialization and
hardware-group recovery.

Free TX status buffers when DP setup fails after a partial TX status
allocation or a later RX allocation failure. Share cleanup with normal
teardown and clear the freed pointers so subsequent cleanup is safe.

Clear hardware-group registration state before unregistering and
destroying MAC hardware when MAC MLO setup fails during recovery. This
allows a later group startup to allocate and register fresh
MAC hardware.

This series was rebased onto the master-pending branch.

---
P Praneesh (2):
  wifi: ath12k: free TX status buffers on DP setup failure
  wifi: ath12k: clear group registration state on MLO setup failure

 drivers/net/wireless/ath/ath12k/core.c |  1 +
 drivers/net/wireless/ath/ath12k/dp.c   | 25 +++++++++++++++----------
 2 files changed, 16 insertions(+), 10 deletions(-)

base-commit: 1336367a89c8868dd3c5c82cc44016ec5f4f4656

