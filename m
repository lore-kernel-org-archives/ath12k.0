Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDF8606A32F
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 06:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tul0UNk9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mMrT34RL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ITc7JBip
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3GgGM/7dMi2Iejd0+9/1v1m/oojgteLMjFJ59QbNmgw=; b=tul0UNk938yqm0qmFNWp4l/EYe
	V8v939Acv4YWQ1VVkFTHrCljI9HLsMeY07sjymo7nL5NNHXsB3IbohNoCfe6Fw2FrlfMSJKOIND6n
	q+pXXC8cNEovCV5/Nchw0Mmya5AaBjrIFxPrw6+p0HHA/s0fHjxzJZKEGl/qtcoofPVd4r7xqaoKZ
	0ankVBf0ZTyh6ZLbRnsDvT9reUq6nw4s8G043228oeVfSoWvQULLDSjg9h1GcUy03OWKIMZ8mhc0N
	JRGcfGLZcXYnZTVYPPy9j6IWazpOg3+iul0kAJhAfC5yOdhgdhhlAvKiThyMGdPDpeHopOrzexHvn
	Gs2d/20Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRw6-00000001PKY-3ZDL;
	Fri, 18 Dec 2026 06:59:26 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRvT-00000001PDZ-3Ft3
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 06:59:00 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bFJQ2660763
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:58:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=3GgGM/7dMi2Iejd0+9/1v1m/oojgteLMjFJ
	59QbNmgw=; b=mMrT34RLGStMMoH3p/mwX9ozsDk1oBf6kyLDJXNRMjDyVlpZy4m
	PeBpxkbgzkZDNqMD7dPgrCCiOtZbjUFA0TsyAWkbInXs+Oj6Nub2G+W0wcFblUfm
	i1Cu1s/PFNTb5Uw7oF+ooOa/SzYEn36z34wXibm/7ACkXsfmVUKJS4Y7LIhDnRZy
	8d2gHLf6XxvTsKegIL/TXEysT8qs7E1haQqzl31gXaUsWuh6k2O/4UubLVU9o3al
	3AFJ9u1toC7zIl6WGjBqj6z8DCfS80QOcz9dm53p4SrxbDT/Q9j8Ai0yeq5Pz74j
	U5JNa3iGo/Hr3W9k4fiRDoGb+0tkIJtUoiA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm312wt0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:58:46 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5ffcf15feso817226c88.1
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 22:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577126; x=1798181926; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3GgGM/7dMi2Iejd0+9/1v1m/oojgteLMjFJ59QbNmgw=;
        b=ITc7JBip4EjdezguI7jgUrh1FKv3XR9vumHIkt7lzSZIeegnpUeT0lFPdGCgkKq7i1
         xdx6c6z7jKb7u12qRJWPgrz7vHcPw0yvsmCS81tq7dzccPd7P0a6xyIsAGqlvLR3RVjR
         OcBxnJeC0dsbMqvlrB8QYL4HyIfLueGj5jpEu5QHK5rBCuzMe9H4QigmljUvWxrMCFPZ
         joYZr9rjw33ZEhe/wbGNZIz/c2n1lAHhCRWnD5addya55o3EJ9urzzyFBsd3q6cv06YT
         cNoxj7OwAVFRJA+CDnmFuBxgZOOTxV9rYnREd9wKaCfOdTI8207YxkV0jybv+eY1YdHp
         YElQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577126; x=1798181926;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3GgGM/7dMi2Iejd0+9/1v1m/oojgteLMjFJ59QbNmgw=;
        b=OYKxHCzYKwKh0aieR5IDwQiPQOarPGotJBJVpVnZxkWz3EY2isq2G4lJWLOyawnUrc
         NrGOWjL6CJKpld+73OKfOuakqWSEOOjw88I0XmdZl7sic5/0SsV6z32DDQ8XGbmmi4Nk
         ImIMqAsyk9fTWrYZmSIJnPMwjgVhEzDvomUL/JRI4M/oYBY8bJagc33FxCxGMBGxDlUi
         +yQVtDZPHXro+rGqoEkVTWnFdo1rWGfSMxbLbea52JuzK327gj+moPDvm5/eovnWKH8a
         F+P14NLTMVkmDXirsp6hWCSbrOX7IN/+7PQyV0xxxfjeXO/LPpGIErCC93ngI2yQXmZK
         gmhA==
X-Gm-Message-State: AB4q+uGxbEetNpHMUFCpbMhyvbozfk9miaxD3A+F3SY/IRKY7A993trZ
	gNa+IqQMVhqphUY4Ppizlxk46Vc4/Q6YpxcCGw1GSOXJg2TTzAeO1IgDKrqANe8Mf/22gxDHGNs
	tMO4I1cFugyAE3InaSpY2pO1hd+Cmr0bM3LvXjaiQRzrcYkl1DilOy0LRy4xLKbY03BTdaQOq
X-Gm-Gg: AZFdTZdzdbylxnchrB0YrO4GiagrqEzP32IAkDzUBEzVG4oHCH812BPp1vT7CRKYl5H
	vdGbZN+eAVoFEb8L0HGE9IywuFEpFRvEpk7LWraH+qnq8RD3wyefBhdx4pmrIaZqgwlwd+lhQ0L
	uyEi3OfLgY2CAdfrfiD57hAw1eX+2e8eg88pfegeMAq5Qsn5VOS0qb9WSnkr82mHwj0lU8YsT7E
	ePpX+r9psrweUlvEXTt78USj9RYvkKlsrDnFTrAJ1kiavBZo+R514kBScIUGeF1YiF9EShb+Hoe
	3jCMNw9LrVnFx8R8gEc8hLq6GbQ+sqGZPgSYA0iZBv7J6bu0R5bUMeUJBpUd0AUipBbIn4lXtPo
	oNl/4otJurWDKj2yhOyG5ISU7ukvuB3mjNBr2LOHHQU8lKNtXvBwbU/Wv1vwUrROMcfFy7gdMjg
	rrvcJbvaurzeT/8SNpwnZBGkqo0C8a80BUK5xnGbwaQSE9vrOoOl2i5aVTSrNmtIOBKkvzJ7lv+
	2mI/Q==
X-Received: by 2002:a05:7022:b14f:20b0:1b6:29a1:ea2f with SMTP id a92af1059eb24-1bc07d5d087mr4135799c88.11.1797577125580;
        Thu, 17 Dec 2026 22:58:45 -0800 (PST)
X-Received: by 2002:a05:7022:b14f:20b0:1b6:29a1:ea2f with SMTP id a92af1059eb24-1bc07d5d087mr4135782c88.11.1797577125020;
        Thu, 17 Dec 2026 22:58:45 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:58:44 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 0/9] wifi: ath12k: prepare DP and HAL for multiple hardware generations
Date: Fri, 18 Dec 2026 12:28:11 +0530
Message-ID: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX2xFB03hAI6yx
 MaBiasbJ4mYS6TUybODdIRPjCGMfl1OKxtfm9twMs5cW1Z+Ef2BAGfkdUB2JbPI3F6sfQdQP+z/
 gvlHqoK8Wh8nDRaDj/vvrHjcPl0AOg8=
X-Proofpoint-GUID: c2DykmSs_VRtCQkvvjsIEsgaRRvSiOY3
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24d9a6 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=WP7xtfSdZ0J8w1N0rdwA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX1GDDckc7+1PD
 q7MKlhe3TgQ41jcQF70At9N5dxWcGw7kglq/NEfML9D3ZRa/71jT+UvFYBq8lHotCkJf/q/OTJJ
 UQwJtlBJxFiofekHF8NpTg1dz0AuAMtFSC0ktGriGjAsnrCJoTrYYCSCuQQ2hzW+UxaYQk7ImOd
 mW8joG6a3pKGmL5OZrG48YaaiHv0c8U0jGGEXOsGQeIpXFSwTU3PRljvWOYUOkN3s1zasLlNEY6
 3V2gyAHBkWXuicCkeu4tTxwiTtKBTtHV9+6NpNW/PBE8iDfshXAwz8iwrSmMv5AIcga52EAhBDq
 CF2SDyK6UK87ZH9DBkvBPXM5B4W+UiqZBlGTzB0sVwK/b+FXO4RayPc3VNDc+KPI2LNM36a6JxE
 RJeTMvjHQI1doBQs6vuXycUw5YtjzPfkv8Cas/9j8styuM+iL3KzG6V4sZ42Ilp2ZRgY7zdDH94
 ABMplJEWMpOiqQg7UKQ==
X-Proofpoint-ORIG-GUID: c2DykmSs_VRtCQkvvjsIEsgaRRvSiOY3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225850_206986_6C62BB43 
X-CRM114-Status: GOOD (  11.99  )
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

The common ath12k DP and HAL paths encode Wi-Fi 7 assumptions about
RBM selection, descriptor geometry, REO routing and resource setup.
Prepare these paths for QCN9575 (Wi-Fi 8) through chipset HAL parameters
and architecture operations.

Make SRNG setup unwind its own DMA allocation on error. Existing callers
already release the allocation through cleanup or device teardown; this
establishes the failure contract used by the refactor.

Move RBM selection and REO hash-map computation into the Wi-Fi 7 HAL,
make descriptor geometry configurable, and use completion-ring names
for the TCL mapping.

Correct DSCP-to-TID table programming limits from 32 to 48 for QCN9274,
24 for IPQ5332 and 8 for WCN7850. These are functional corrections
alongside the DP and HAL preparation.

Move Wi-Fi 7 device resources behind separate init and deinit operations.
Keep peer tracking, REO command lists and pdev allocation in common code,
and give Wi-Fi 7 ownership of its rings, tables and TX status buffers.
Run architecture teardown before common cleanup. Route RX HTT setup
and DP MLO initialization through architecture operations. Keep the
partner RX cookie-conversion loop in the Wi-Fi 7 MLO operation and share
the lower-level CMEM programming helper with common device initialization.

Run DP MLO initialization after MAC MLO setup and MLO-ready, and before
mac80211 registration. Firmware does not require partner RX
cookie-conversion mappings before MLO-ready.
Preserve initialization during recovery to restore partner mappings.
Keep the existing startup-failure cleanup: the caller stops the entire
group and device teardown releases earlier successful initialization.
Clarify this ownership in the error-path comment. Explicit DP MLO lifecycle
restructuring is deferred to a separate patch following reviewer feedback.

Allocate and free DP hardware-group storage in common code. An optional
architecture callback supplies the private storage size, defaulting to
zero when absent. Use the cached group pointer in Wi-Fi 7 RX paths.
Defer private group storage definitions to the Wi-Fi 8 implementation.

Depends-on: https://lore.kernel.org/linux-wireless/20261218061733.2138292-1-praneesh.p@oss.qualcomm.com/

This series is rebased on the master pending branch.

P Praneesh (9):
  wifi: ath12k: free SRNG allocation on setup failure
  wifi: ath12k: move RBM computation into the hardware layer
  wifi: ath12k: make link descriptor geometry configurable per chipset
  wifi: ath12k: move REO hash routing configuration to arch-specific
    code
  wifi: ath12k: rename TCL to completion ring mapping
  wifi: ath12k: move DP device setup and teardown to arch ops
  wifi: ath12k: abstract pdev lifecycle behind arch ops
  wifi: ath12k: align DP MLO initialization with hardware group startup
  wifi: ath12k: allocate DP hardware-group storage in common code

 drivers/net/wireless/ath/ath12k/ahb.c         |   2 +-
 drivers/net/wireless/ath/ath12k/core.c        | 100 +++--
 drivers/net/wireless/ath/ath12k/core.h        |   5 +-
 drivers/net/wireless/ath/ath12k/dbring.c      |   2 +-
 drivers/net/wireless/ath/ath12k/dp.c          | 351 ++++++------------
 drivers/net/wireless/ath/ath12k/dp.h          |  37 +-
 drivers/net/wireless/ath/ath12k/dp_htt.c      |   1 +
 drivers/net/wireless/ath/ath12k/dp_mon.c      |   4 +-
 drivers/net/wireless/ath/ath12k/dp_rx.c       | 156 ++------
 drivers/net/wireless/ath/ath12k/dp_rx.h       |   8 +-
 drivers/net/wireless/ath/ath12k/hal.c         |  28 +-
 drivers/net/wireless/ath/ath12k/hal.h         |  83 ++---
 drivers/net/wireless/ath/ath12k/wifi7/dp.c    | 311 +++++++++++++++-
 .../net/wireless/ath/ath12k/wifi7/dp_mon.c    |  12 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  85 ++++-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.h |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c |   2 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.c   |  29 +-
 drivers/net/wireless/ath/ath12k/wifi7/hal.h   |  14 +-
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |   1 -
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  25 +-
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.h   |  23 +-
 .../net/wireless/ath/ath12k/wifi7/hal_rx.c    |  22 +-
 .../net/wireless/ath/ath12k/wifi7/hal_rx.h    |  36 +-
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  17 +-
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.h   |  21 +-
 26 files changed, 824 insertions(+), 552 deletions(-)


base-commit: b23861d78e950564e593b39a42cfded93d87a1b1
prerequisite-patch-id: 78cf2e7fa803392d898f05fc2a8cf867dcdfa4e1

