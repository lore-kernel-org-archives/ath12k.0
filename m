Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313B0606A33C
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=enmotEn4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ppC/I4Nr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MRNIFUPW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XwROyLlPAOFhVdtgroaYSHZJ+PDMG3mvafgfqojPBuM=; b=enmotEn4TlAIpfXCJUbYMDeGIP
	nnb80uVHhNZGGcpCWMbqwBKoaWII2JVw1biQURVRS7x+iALibA5jJS/K0VxhA2YI4fPekAxOQdT7B
	Y1bQfFtUFBDS10/wW7lDJtT5uoDKV0MPcDbjzsYOCP7TDdj3HPJDc16x3DOxb6IzqMBzThMsrwqYm
	4f6UzC351dqwlMVYTdrapCj6Pp4IQz+YD8ZKk6k9QTGYCOcVRX8+EwQEVYWiejhITfknMkJ0XQD8z
	FiqnpJz6S4HeHOFqcyD6CvIMITpSbyydkf9jCaD6kXqlSSC2cWiFPRRh15Y5c6bbZUM0PNPj7CNCQ
	db0U28Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJC-00000002CQE-29po;
	Fri, 18 Dec 2026 11:39:34 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJ0-00000002CNU-28Rb
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:39:24 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBes1837334
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=XwROyLlPAOFhVdtgroaYSHZJ+PDMG3mvafg
	fqojPBuM=; b=ppC/I4NrWwn5kWKqy4jDlbhMeGyrOnlQi7Qy1Mn5cnV8DBWlD/c
	cox+uzB1GiJ5MvhZcSFOg/491HKfc3InNVp9nwrkcN8QnfvnOb16f3UIYf3hHkQU
	t/sBMzGUb0xlnZkaucIVIHOrCx7OE+1RVPUCtVHQvVYujYe/nRtb5uLoy7Rlh8x6
	RTXIvxDOMnRYIOxxlXCZOhPG1Qxjfux/QVHy/ZUay8NJb00lyODwuVPuDo0j5Wey
	3pqX773kKkLTt1avEhnrx79QI0RRcoSJBSdOaKGWmHc23zhGu4sspTPU0gC+GUrr
	rbeqoqXgb3hnmV4s9MwyeyPMv/GTBJQ9oDQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2cgx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:21 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so2242568eec.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593961; x=1798198761; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XwROyLlPAOFhVdtgroaYSHZJ+PDMG3mvafgfqojPBuM=;
        b=MRNIFUPW2waHMcqopXUEHb/Z8CwHHQcSYBv582YaDfGM+BzgMbRK/EDudQcxNAKYvc
         rcKzFXjSkMqfh4M1TD04DNgJRqp35IhPk1kvaTnfWGevJyyGHtZ3SBD+zDpbMQFkzax3
         J9cMrSkAghSHugsNhr1dNVHP+WpCf0pjetjNmWx/PLjN3kFoWpNZtCbkga87dxtcXejq
         Z8+rDF4FSxK5SJj7YpahUIOEg4t/xCgZBM10Dyes5xpi1QzBcCs1ilXpP4HdI9o5sFna
         dQ1qqAMVnUZ//LFOqGr5wyCFOdtxYWD+kTaPrx6fJNNUxii4U1cLYmZwdWMJUknK31oz
         kUqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593961; x=1798198761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XwROyLlPAOFhVdtgroaYSHZJ+PDMG3mvafgfqojPBuM=;
        b=PyVvKKaT6ii3NiGduBYvweQioqAR1U31B5nxqoTZMdZREvDNtBSaVGNHLyHQ5XUL7M
         /effCW3rEZdDp2vVMhjfWUu0iZ6nWktzLggSWaRNik5vSJ82H3i38upeqTecPv/12fNn
         XHAtc5NSPqIEwTrp9QLdATg/wxWHeje/giodV5+/94oLab3Bt7CsLLnhqalxhJzhLNy7
         WndXGFnv2sRUrLZp48pD3IKaMlmEzmoGMK1ODfA4sQnD2RWRUfHCHpXzWbRk7QoCws+8
         zB6yqRE/ZOCRBIJ652skssXPYKRZxYky5slJjOzUfTsorZ4WV8v3FLgkTBFEk8RHLLGY
         kA6Q==
X-Gm-Message-State: AB4q+uHotWh82sp74PlRtdK6fEXTJUU1VYA8jAXT2z5VIqC/UdpJwdhy
	qQTf0zUYxIfXHPrJItYJny2yOtMWpBhcVhGhDl9tbNk/AOvKOhlSRCnCGqCHa+O/iBaJPf8tgK+
	T+jpWUGimORvXhBxlYl+SNkxdg8qICnLPYzuT7W/Xax8EByKTyRMq+K26Sl6lR7C2BqIWgFB5
X-Gm-Gg: AZFdTZeRRM34HfI83TGHWcRFRCXu1mkTvScsyyPFpERbfq5JLtk9HjMvIaKAyHytOr/
	he8LbhwZeOjy5NfWqU3FjfLi7qFWl4ciP1zkWZHxUyJ1x0Y7mYLv0at8ttEq8ldLBwiKm9Heruf
	LSgJ/iYByI1nLkdAhdODdWpzcCixMbmT9sC8DJLJkWOWpj3ZQtQ0SwPQUufNkF480+PVcQ1rMKq
	4I5fYNmYcHRN/Hraw5BsNmv5fg7FAb/P+/6IzEgXjkKS5LGL0NfzXibGdS9cv1AcPK6r3thyg05
	sYQezAWdAPoxIQ3QgRInb5VTJcWUk251edwCrSbkRGXnJHQJLedoEzwkIVH3mppNLkLwP0YHgdy
	b/InTKXnACuGSt/xNzU9Q3IynWqvlM88I4sPf2AGxQ2nZDpZDJUaVx7kU/CDzo+7/uGMEXSgUIH
	xJS9TBVKCkimzRtJcLJI/HC6jqUAIhsA5kz80KPpgYwmEfJf9P4BtDKXeSCRhwwTVgI4B/ga2eB
	rH7
X-Received: by 2002:a05:7301:3c0c:b0:386:ea31:7123 with SMTP id 5a478bee46e88-38a7263258cmr6359518eec.25.1797593961179;
        Fri, 18 Dec 2026 03:39:21 -0800 (PST)
X-Received: by 2002:a05:7301:3c0c:b0:386:ea31:7123 with SMTP id 5a478bee46e88-38a7263258cmr6359476eec.25.1797593960462;
        Fri, 18 Dec 2026 03:39:20 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:19 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 00/15] wifi: ath12k: prepare QCN9575 HAL and central UMAC datapath
Date: Fri, 18 Dec 2026 17:08:52 +0530
Message-ID: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b251b69 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=aW3HnWEz9EdsSXqhWGYA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX4chqVSAgmqBu
 jfjBLmZlYoW/bBam6gHc551ukaRvlBnpd+RPZpsOaRd8oA7HlycMBLUjen39MGjhObvr4FVuhZV
 MAG5Vn9ausiDy496jT9RVb+FIBwBTMc+3oYYjaLwcnqzizzgYSpkRK/mJ10Fh00xRx7Fejl/0VA
 RwW8I8PuzQtF5IMFGqbAKJsv0hJ2wVU0V0jLPcU4YiQK0vEu/LBw8KY53iy812zlOSu0flmltMK
 EQaHfIJbdoNOShOYPBVOl49r8ZolcE2LjILhb417ZfhEEiH90dT0dsNilre2mTiY7jA+blTz85r
 78MMz5GJ0YWaaiIlRfWV950rIxY4C7DrzXqWdUGNgv85VJ1SPRsDMxRsqrPNIppa50i7kAJCsUu
 iudCKoI40T9fHDDOwpZCgMNAcbg0zrXbZuSTwbcNdzzOINijHH9GBKMM8qoMFi5q1I0l3v2pctk
 e24oscDXbAxuPWx5/4A==
X-Proofpoint-ORIG-GUID: 6pQvS3xS4gPS6ncRFm_vx7pMOKKVRvfz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX8xp7myrJnOeC
 /TWV/5G9mHRnnO4TPDvdCiWKppZb4cg7eiLeWrwfPh39oN4y5DjP5yjMh+2SE0h/1ctTRQMzAea
 vGfWR7DS1YTGdTD68hFJs5t6xWbo2rA=
X-Proofpoint-GUID: 6pQvS3xS4gPS6ncRFm_vx7pMOKKVRvfz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_033922_754152_3E4F5518 
X-CRM114-Status: GOOD (  15.04  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add QCN9575 HAL support and central UMAC datapath initialization on top
of the common DP and HAL preparation series.

The control-plane-selected CUMAC owns the shared upper-MAC rings and
associated REO, WBM and TCL resources. Device 0 is the current default
selection. Other devices retain their own datapath state and access
those resources through the shared hardware group.

The fifteen patches first pair DP MLO initialization with teardown and
serialize recovery datapath cleanup. They move shared register,
cookie-conversion, DSCP and descriptor helpers to common HAL, select
architecture-specific memory profiles and add QCN9575 ring configuration
and compact RX layouts. They then initialize central UMAC resources,
configure receive rings and HTT filters, and connect datapath setup to
the PCI lifecycle.
Wi-Fi 7 and Wi-Fi 8 use one common SRNG ring-ID enum.

QCN9575 HW 2.0 PCI validation used private firmware
WLAN.WBO.1.0-01142-QCAHKSWPL_SILICONZ-1 and a local PCI device-ID table
change to enable probing. The probe-enabling change is outside this
series, so QCN9575 testing details are recorded only in this cover letter
until that support is included.

Wi-Fi 8 packet processing, including the service_srng callback, is
outside the scope of this HAL and datapath initialization series.

Depends-on: https://lore.kernel.org/linux-wireless/20261218065820.2192534-1-praneesh.p@oss.qualcomm.com/ 

This series is rebased on the master pending branch.

P Praneesh (15):
  wifi: ath12k: pair DP MLO initialization with teardown
  wifi: ath12k: move register-table accessors to common HAL
  wifi: ath12k: share REO cookie-conversion setup
  wifi: ath12k: share DSCP-to-TID table programming
  wifi: ath12k: select memory profiles per architecture
  wifi: ath12k: configure QCN9575 transmit SRNGs
  wifi: ath12k: configure QCN9575 REO SRNGs
  wifi: ath12k: configure QCN9575 WBM rings and descriptor geometry
  wifi: ath12k: move shared descriptor helpers to common HAL
  wifi: ath12k: add QCN9575 cookie and descriptor HAL operations
  wifi: ath12k: add QCN9575 REO aging and RDI routing
  wifi: ath12k: configure QCN9575 REO error routing
  wifi: ath12k: select the QCN9575 compact RX descriptor layout
  wifi: ath12k: initialize QCN9575 central UMAC datapath
  wifi: ath12k: configure QCN9575 datapath interrupts

 drivers/net/wireless/ath/ath12k/core.c        | 115 +++---
 drivers/net/wireless/ath/ath12k/core.h        |  17 +-
 drivers/net/wireless/ath/ath12k/dp.c          |  39 +-
 drivers/net/wireless/ath/ath12k/dp.h          |   4 +
 drivers/net/wireless/ath/ath12k/dp_cmn.h      |   2 +
 drivers/net/wireless/ath/ath12k/dp_htt.c      |  50 ++-
 drivers/net/wireless/ath/ath12k/dp_htt.h      |  17 +
 drivers/net/wireless/ath/ath12k/hal.c         | 161 +++++++-
 drivers/net/wireless/ath/ath12k/hal.h         | 198 ++++++++-
 drivers/net/wireless/ath/ath12k/hw.h          |  23 ++
 drivers/net/wireless/ath/ath12k/pci.c         |   4 +-
 drivers/net/wireless/ath/ath12k/qmi.h         |   5 -
 drivers/net/wireless/ath/ath12k/wifi7/ahb.c   |   2 +-
 .../net/wireless/ath/ath12k/wifi7/dp_mon.c    |  13 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  12 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.c   |  67 +--
 drivers/net/wireless/ath/ath12k/wifi7/hal.h   | 177 +-------
 .../net/wireless/ath/ath12k/wifi7/hal_desc.h  |   5 -
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  14 +-
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  76 ++--
 .../net/wireless/ath/ath12k/wifi7/hal_rx.c    |  57 +--
 .../net/wireless/ath/ath12k/wifi7/hal_rx.h    |   7 -
 .../net/wireless/ath/ath12k/wifi7/hal_tx.c    |  91 ----
 .../net/wireless/ath/ath12k/wifi7/hal_tx.h    |   1 -
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  52 +--
 drivers/net/wireless/ath/ath12k/wifi7/hw.c    |  50 ++-
 drivers/net/wireless/ath/ath12k/wifi7/pci.c   |   4 +-
 .../net/wireless/ath/ath12k/wifi8/Makefile    |   4 +
 drivers/net/wireless/ath/ath12k/wifi8/core.c  |  21 +
 drivers/net/wireless/ath/ath12k/wifi8/core.h  |  14 +
 drivers/net/wireless/ath/ath12k/wifi8/dp.c    | 222 ++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/dp.h    |  77 ++++
 drivers/net/wireless/ath/ath12k/wifi8/dp_rx.c | 218 ++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/dp_rx.h |  20 +
 drivers/net/wireless/ath/ath12k/wifi8/dp_tx.c |  94 +++++
 drivers/net/wireless/ath/ath12k/wifi8/dp_tx.h |  15 +
 drivers/net/wireless/ath/ath12k/wifi8/hal.c   | 162 +++++++-
 drivers/net/wireless/ath/ath12k/wifi8/hal.h   | 390 +++++++++++++++---
 .../net/wireless/ath/ath12k/wifi8/hal_desc.h  | 314 ++++++++++++++
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.c   | 283 ++++++++++++-
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.h   |  23 ++
 .../net/wireless/ath/ath12k/wifi8/hal_rx.c    | 174 ++++++++
 .../net/wireless/ath/ath12k/wifi8/hal_rx.h    |  13 +
 .../wireless/ath/ath12k/wifi8/hal_rx_desc.h   | 355 ++++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/hw.c    |  75 +++-
 drivers/net/wireless/ath/ath12k/wifi8/pci.c   |   5 +-
 46 files changed, 3084 insertions(+), 658 deletions(-)
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/core.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp_rx.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp_rx.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp_tx.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp_tx.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_rx.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_rx.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/hal_rx_desc.h


base-commit: b23861d78e950564e593b39a42cfded93d87a1b1
prerequisite-patch-id: 78cf2e7fa803392d898f05fc2a8cf867dcdfa4e1
prerequisite-patch-id: c559130f9fc7285d7fa56da93b42ea8186dfaffe
prerequisite-patch-id: f8d116b0817a121454059f48b37272969127f39a
prerequisite-patch-id: 5b8c5c61928fc67aa48696f6c4059903a18af35a
prerequisite-patch-id: c563536c642a93eee9720cc69cdd4fd16ad26569
prerequisite-patch-id: 7cdd19d4ddea2b78b1d1f2f63622304d695c65dc
prerequisite-patch-id: b3f40d1bacf58f3959238f43ccab5d603df2e4c0
prerequisite-patch-id: 1c9ead30a355c4fec16e70cc90d5cea3cc941664
prerequisite-patch-id: c52201be1303870e88f3e70b6602888b91dd6f40
prerequisite-patch-id: 5632018526452489aaa3e28491941e4fa19003d3

