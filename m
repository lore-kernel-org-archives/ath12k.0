Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1C5606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G70rS1gd;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bgqjp78z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bRZ/CfWU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hO09QnuOWVBuprKbEv8aULgXDvBZ1uGJuPZtWHMKhtU=; b=G70rS1gdlPEQWy
	PK4HVyBlwGwDgAm/FNXSooACgAHjw57PV8eobnRnF8XHMr+7xuSSkYGVJXr9nIbxvBCOBgCUhdl7G
	lt3wJl4Q6+56QghaRknsXvVIK4cQMYvnonH2tM1P9oYGSYhSzqkDZjNEbPGciDdftvTkCsajxnHbj
	YUuEqUz2oDneK0mqdkyquSBfWOG2AfNHzJDGe5lFm0VM6jkQksqkn+Poz6jo0iKAqnYDETa1zqx/A
	LfBW968d54uzYFEK8L0zQkcEfDQBo6t6l0MQQc0mctENHSjGhHjkS2uIOcAOLaB8KBHCQEdSvFIce
	AoqsA/xohRQJVe+34ERg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWKU-00000002DGs-2m9e;
	Fri, 18 Dec 2026 11:40:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJu-00000002CVm-1HzU
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:40:50 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Psu62852072
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:40:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=hO09QnuOWVB
	uprKbEv8aULgXDvBZ1uGJuPZtWHMKhtU=; b=bgqjp78z9rkMl/b4emUnfcRODMu
	eRosQ+US1P6aGKQ2eXI5hgZDmtTKpSM1xqM7yWVB+cZbYQ6VInnBRWVE+WN4LPD8
	lPK+gYg23eoJ6CjuRUdBs9erePrpWNXORuyxof6BOgGTk/3JegP9wYO2uIfBNF37
	TRq3FsqG8cS0lzm1HPIBxux9sbEOdfd4FAk0bDr/uygWOCSV2p9FB15J6cN79V6P
	3qBiRSQQRaLvho3cdXAaAJJqJz4Hl0dKf1ZM/ZETHB7oqRhECg2PTI0l4zUvu85h
	QkVVSCUoRftXS6JCYpJwfhGNiL75kiovtU7EOMzu0zT/L9gNnNz+MLt/Sdg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9841-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:59 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2266234eec.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593999; x=1798198799; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hO09QnuOWVBuprKbEv8aULgXDvBZ1uGJuPZtWHMKhtU=;
        b=bRZ/CfWU01V/bWeUInXLoXFzK766wg0/XArHarGDkvu2WiGBfsLlVcjd7/PfZABfkL
         LVU0IG96+nAnQMzhN5CdErMCnrvrCIThbYQ+RzCCLwmSxBjguCm3tslSh0wpJAjNvrbD
         wgZRz3dohPpedY+Te1Yq1cQ48UW28cJNResdCJUf0kzG887MV110T+W0yiUnprRijiwt
         GvhuJv4rIsC+qPOkvStWPcQJE5dT4jt/P6ynekJFlqxJL6hqj6LwgvYjekYlJ5HmiMdf
         EMHUHzrVH+D04FtSBfT2lyrK6ePlWPRHSAEAxYZXC4GCUZ2SjugzPqy2bI5LMK5Su9mY
         5uow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593999; x=1798198799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hO09QnuOWVBuprKbEv8aULgXDvBZ1uGJuPZtWHMKhtU=;
        b=o5xUzNEi+xis1LKf4GQazDfW0fKLMEh2ibVFJS3ED62i3oIeFnwcqth2kRP8ZLmtaH
         oKKhXtosm0M2LwqrWIm0nlXzRGouitSEE3Mzlpl7ReKRhaUqXBykDaqrEBlr3FdTtIrN
         KiM7Sd5hlbcf1wv0yY6tclw+4mu4ycucuWYRo9YAP3hl7hXB6j/RcedD2carwuK1dH/T
         DZVnqllsVJX+03Us54dCjdO3z16jkseNz6zY06dzeaaJKee7ijLskoNp6ui7hKl+Tsnf
         oyd03WfV7+uHuxaevAu+tF6dTsIoibiR5wvMLUzdsThK0O+jTK7iknX0kqhk4qa4BMOQ
         0Y1g==
X-Gm-Message-State: AB4q+uHMIa3IJnSOYdgJdXCK0w2NODSNryKoR4wttxwSHATyjSKSu+xe
	bvz88RnU8cdEJqTPhQINiYx+xJH0SD7KBnoZ9Hqg5yxr6KEhz5c6lQ8HVv2G2Xd/uLIqiaqJycr
	AZMa4CLu9DLVf5aQ3xff4ezkufxfCSu7EgwRy/N6D3grHLP57sUsNWKSwwI1pR3bKonc0nsdj
X-Gm-Gg: AZFdTZcmYgL4I5jxw/OSewgZgClCKJkI1PTxk9Xv6+kZd7Sj3bB/aAX305lAwUX5vyZ
	qthkFhZiq4FzNPatdf5WdDKvu0tIZ0IAKj1zRr43rh8K2qhmfjWTSGQ82B0n8/fekXrtMSYTAg7
	wxmNqQ44oI4P0fK/DFiUUTHhyKNv3oNckZdoMsRwccLexEJgk3l69D7H91yMIvYj/5S0h7QZ3Gu
	CrXoPoZqRfrRQ5dULp8e2/ESZi2To+577k5P2b0ZNYBf2AgQ8Esnas2UZ/bCcjVGd3SvO2PuOIC
	beZl8HmBIzQEa8ahUGQtEcZCOmeONJNaRTlaBmjVOx1fnjQtb2D0N+sQ76vjqVjzYte2Yt7mpwf
	PoUiz1XrnqMTSTEJw2Gs6iM5e5/ZHMSlsKIEa6cnrzfOmbTNVCIdMpSKUxD4esUMlIXQt/Olmod
	AOvdKioGyPjjMT2q58fpxnLIQyo+BnCJPCevjRzafU2GBCqDrzwL0ecywLPAi7Ml+kmiJaCU+kj
	YS9
X-Received: by 2002:a05:7300:6d15:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a726168f2mr6473371eec.22.1797593998239;
        Fri, 18 Dec 2026 03:39:58 -0800 (PST)
X-Received: by 2002:a05:7300:6d15:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38a726168f2mr6473327eec.22.1797593997300;
        Fri, 18 Dec 2026 03:39:57 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:56 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 14/15] wifi: ath12k: initialize QCN9575 central UMAC datapath
Date: Fri, 18 Dec 2026 17:09:06 +0530
Message-ID: <20261218113907.2492733-15-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: zP540V66-WA70WowGhwgI8guCIumQKxt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX9K/d/u0ZvoUo
 k2pr+fNKzQabNjVzmKi6y/X8cyRSE2QhHQQO3DBkLBGt5LH3VaqLnZHEvJHkRVE/BEtzW7rH9jr
 LiC8DID/zctUli3DWXc2JX4f61IuO/w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfXx3IYLnp/Jy78
 u1DPqw1XOXXOz9I1/Q1N/wpjqiwit6qigT4Iz7dM/TZeHjBKixu3PAzykYKxh+5rqv4YuqDnFRx
 9IvoO4j0A4uZAWcoYRvP3dxuOHoJQM3iqQyjPVKpuaVCuXKjr6FHxfUCGxNTbujUT4fMd70q8Ma
 62KGh2V6S4B8yjsoVJHQyveVX3MBjrxiWCwPq85ze5ySS4edcZDlk3ohjRAirCX5bB2ec13tMJJ
 BSo1SRQ2+FGuZ5ntfxbpi0HOkvwjqRbSZvyqkmsqVIGQBvoZFsu/BcSmarc4UYafd4fnJS4pCyB
 Y9K794mabVqjaVWBe/5WEXckw/yb0xyygGwB9Ba2TIK/IkUU7QoCuZby4eTVmK3EdfSIMRuWdtf
 +Nba1b8D8KNjxr8U3Lyb1yT0iiul2V23Rh0AM9k1t1kwUSKG2AGUrZ/KkOGgzg+02pHQgLQuTj6
 1Es6qiUiL+qQxguhzFQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b251b90 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=s4GZ6PALoq4ZL7H1Mq8A:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: zP540V66-WA70WowGhwgI8guCIumQKxt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_034018_974299_A95D9A89 
X-CRM114-Status: GOOD (  21.69  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QCN9575 shares upper-MAC datapath resources across a hardware group.
Initialize them on the CUMAC selected by the control plane and confirmed
by firmware, rather than assuming a fixed device ID.

Add architecture-private datapath storage and PCI lifecycle callbacks.
Use matching DP MLO callbacks to initialize and release shared TX/RX
rings, cookie conversion, REO lookup and TCL resources after MAC MLO
setup. Hold the hardware-group mutex, publish the central owner only
after successful initialization, and unwind partial allocations on
failure. Device init/deinit callbacks allocate no per-device resources.

Use the published central datapath pointer to identify the resource
owner during teardown. CUMAC selection state and ownership of allocated
datapath resources have separate lifetimes. Release resources through
their owner even when the selection flag is clear. Datapath teardown
runs before hardware-group unassignment, so the group pointer remains
valid throughout cleanup.

Reset any programmed REO LUT addresses before releasing their DMA
buffers in MLO teardown, preserving reset-before-free ordering for
early startup rollback.

Publish CUMAC selection after all participating configuration commands
complete successfully. Clear cached selection on hardware-group stop,
startup failure and recovery of the selected CUMAC under the
hardware-group mutex. Preserve ownership-based resource teardown when
selection is invalidated before all devices have released their resources.

Configure WBM buffer pools, watermarks, the default TCL bank and
chipset-limited DSCP tables. Reject an empty initial RX pool. Share
RXDMA selection dispatch and add the QCN9575 HTT filter setup in the
Wi-Fi 8 RX datapath using compact descriptor offsets and RDI source
masks. Configure the shared ring from CUMAC SRNG parameters while
sending the HTT command through the calling device.

Extend the HTT RX ring-selection command with the RDI source bitmap at
the firmware-defined dword 28 for WBM buffer-ring routing. Preserve the
existing field offsets and zero unused fields. Older firmware processes
the original 68-byte prefix and ignores the additional fields.

Skip WBM ring-selection configuration in FTM mode, where the shared
CUMAC datapath is not initialized. Retain the missing central-datapath
error during normal operation.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c        |  25 ++
 drivers/net/wireless/ath/ath12k/core.h        |   1 +
 drivers/net/wireless/ath/ath12k/dp.h          |   2 +
 drivers/net/wireless/ath/ath12k/dp_cmn.h      |   2 +
 drivers/net/wireless/ath/ath12k/dp_htt.c      |  50 ++--
 drivers/net/wireless/ath/ath12k/dp_htt.h      |  17 ++
 drivers/net/wireless/ath/ath12k/hw.h          |   7 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |   2 +-
 .../net/wireless/ath/ath12k/wifi8/Makefile    |   3 +
 drivers/net/wireless/ath/ath12k/wifi8/core.c  |  21 ++
 drivers/net/wireless/ath/ath12k/wifi8/core.h  |  14 ++
 drivers/net/wireless/ath/ath12k/wifi8/dp.c    | 222 ++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/dp.h    |  77 ++++++
 drivers/net/wireless/ath/ath12k/wifi8/dp_rx.c | 218 +++++++++++++++++
 drivers/net/wireless/ath/ath12k/wifi8/dp_rx.h |  20 ++
 drivers/net/wireless/ath/ath12k/wifi8/dp_tx.c |  94 ++++++++
 drivers/net/wireless/ath/ath12k/wifi8/dp_tx.h |  15 ++
 drivers/net/wireless/ath/ath12k/wifi8/hal.c   |  52 ++++
 drivers/net/wireless/ath/ath12k/wifi8/hal.h   |  33 +++
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.c   |  20 ++
 .../wireless/ath/ath12k/wifi8/hal_qcn9575.h   |   6 +
 drivers/net/wireless/ath/ath12k/wifi8/hw.c    |   4 +-
 drivers/net/wireless/ath/ath12k/wifi8/pci.c   |   3 +
 23 files changed, 891 insertions(+), 17 deletions(-)
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/core.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp_rx.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp_rx.h
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp_tx.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi8/dp_tx.h

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index a714782b3c1a..5d7b1c2f2f5d 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1014,6 +1014,20 @@ static int ath12k_core_device_setup(struct ath12k_base *ab)
 	return 0;
 }
 
+static void ath12k_core_cumac_config_cleanup(struct ath12k_hw_group *ag)
+{
+	struct ath12k_base *ab;
+	int i;
+
+	lockdep_assert_held(&ag->mutex);
+
+	for (i = 0; i < ag->num_devices; i++) {
+		ab = ag->ab[i];
+		if (ab && ab->cumac_chip)
+			ab->cumac_chip = false;
+	}
+}
+
 static void ath12k_core_hw_group_stop(struct ath12k_hw_group *ag)
 {
 	struct ath12k_base *ab;
@@ -1040,6 +1054,7 @@ static void ath12k_core_hw_group_stop(struct ath12k_hw_group *ag)
 	ath12k_mac_mlo_teardown(ag);
 
 	ath12k_mac_destroy(ag);
+	ath12k_core_cumac_config_cleanup(ag);
 }
 
 u8 ath12k_get_num_partner_link(struct ath12k *ar)
@@ -1183,6 +1198,7 @@ static int ath12k_core_mlo_setup(struct ath12k_hw_group *ag)
 
 static int ath12k_core_send_cumac_config(struct ath12k_hw_group *ag)
 {
+	struct ath12k_base *cumac_ab = NULL;
 	/* Select device 0 as CUMAC; selection logic to be extended later */
 	u8 cumac_device_id = 0;
 	int i;
@@ -1226,6 +1242,9 @@ static int ath12k_core_send_cumac_config(struct ath12k_hw_group *ag)
 				return -ETIMEDOUT;
 			}
 
+			if (cumac_device_id == cab->device_id)
+				cumac_ab = cab;
+
 			ath12k_dbg(cab, ATH12K_DBG_BOOT,
 				   "cumac: config sent successfully pdev_id=%u\n",
 				   car->pdev->pdev_id);
@@ -1239,6 +1258,9 @@ static int ath12k_core_send_cumac_config(struct ath12k_hw_group *ag)
 		}
 	}
 
+	if (cumac_ab)
+		cumac_ab->cumac_chip = true;
+
 	return 0;
 }
 
@@ -1307,6 +1329,7 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 		ath12k_mac_unregister(ag);
 
 	ath12k_mac_destroy(ag);
+	ath12k_core_cumac_config_cleanup(ag);
 
 	return ret;
 }
@@ -1501,6 +1524,8 @@ static int ath12k_core_reconfigure_on_crash(struct ath12k_base *ab)
 
 	mutex_lock(&ag->mutex);
 	ath12k_dp_cmn_device_deinit(ath12k_ab_to_dp(ab));
+	if (ab->cumac_chip)
+		ath12k_core_cumac_config_cleanup(ag);
 	mutex_unlock(&ag->mutex);
 
 	ath12k_hal_srng_deinit(ab);
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 522e87dbcc81..bc1ae4571151 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -992,6 +992,7 @@ struct ath12k_base {
 	struct ath12k_wmi_base wmi_ab;
 	struct completion fw_ready;
 	u8 device_id;
+	bool cumac_chip;
 	int num_radios;
 	/* HW channel counters frequency value in hertz common to all MACs */
 	u32 cc_freq_hz;
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index 0ef0e066847a..fa7dd2e9765f 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -581,6 +581,8 @@ struct ath12k_dp {
 	struct rhashtable *rhead_peer_addr;
 	struct rhashtable_params rhash_peer_addr_param;
 	struct ath12k_device_dp_stats device_stats;
+
+	u8 arch_data[] __aligned(sizeof(void *));
 };
 
 static inline u32 ath12k_dp_arch_tx_get_vdev_bank_config(struct ath12k_dp *dp,
diff --git a/drivers/net/wireless/ath/ath12k/dp_cmn.h b/drivers/net/wireless/ath/ath12k/dp_cmn.h
index 8be1d92e1b65..20ded77ef1b5 100644
--- a/drivers/net/wireless/ath/ath12k/dp_cmn.h
+++ b/drivers/net/wireless/ath/ath12k/dp_cmn.h
@@ -38,6 +38,8 @@ struct ath12k_dp_hw {
 
 struct ath12k_dp_hw_group {
 	struct ath12k_dp *dp[ATH12K_MAX_DEVICES];
+
+	u8 arch_data[] __aligned(sizeof(void *));
 };
 
 struct ath12k_dp_link_vif {
diff --git a/drivers/net/wireless/ath/ath12k/dp_htt.c b/drivers/net/wireless/ath/ath12k/dp_htt.c
index e320b5b7a38c..c5b2db814232 100644
--- a/drivers/net/wireless/ath/ath12k/dp_htt.c
+++ b/drivers/net/wireless/ath/ath12k/dp_htt.c
@@ -786,6 +786,10 @@ ath12k_dp_tx_get_ring_id_type(struct ath12k_base *ab,
 		*htt_ring_id = HTT_RXDMA_MONITOR_DESC_RING;
 		*htt_ring_type = HTT_SW_TO_HW_RING;
 		break;
+	case HAL_WBM_IDLE_BUF:
+		*htt_ring_id = HTT_RXDMA_WBM_BUF0_RING;
+		*htt_ring_type = HTT_SW_TO_HW_RING;
+		break;
 	default:
 		ath12k_warn(ab, "Unsupported ring type in DP :%d\n", ring_type);
 		ret = -EINVAL;
@@ -997,36 +1001,34 @@ int ath12k_dp_tx_htt_h2t_ppdu_stats_req(struct ath12k *ar, u32 mask)
 	return 0;
 }
 
-int ath12k_dp_tx_htt_rx_filter_setup(struct ath12k_base *ab, u32 ring_id,
-				     int mac_id, enum hal_ring_type ring_type,
-				     int rx_buf_size,
-				     struct htt_rx_ring_tlv_filter *tlv_filter)
+/* ab selects the HTT recipient; params may describe another device's ring. */
+int
+ath12k_dp_tx_htt_rx_filter_setup_with_params(struct ath12k_base *ab,
+					     u32 ring_id, int mac_id,
+					     enum hal_ring_type ring_type,
+					     int rx_buf_size,
+					     struct htt_rx_ring_tlv_filter *tlv_filter,
+					     const struct hal_srng_params *params)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	struct htt_rx_ring_selection_cfg_cmd *cmd;
-	struct hal_srng *srng = &ab->hal.srng_list[ring_id];
-	struct hal_srng_params params;
-	struct sk_buff *skb;
-	int len = sizeof(*cmd);
 	enum htt_srng_ring_type htt_ring_type;
 	enum htt_srng_ring_id htt_ring_id;
+	int len = sizeof(*cmd);
+	struct sk_buff *skb;
 	int ret;
 
 	skb = ath12k_htc_alloc_skb(ab, len);
 	if (!skb)
 		return -ENOMEM;
 
-	memset(&params, 0, sizeof(params));
-	ath12k_hal_srng_get_params(ab, srng, &params);
-
 	ret = ath12k_dp_tx_get_ring_id_type(ab, mac_id, ring_id,
 					    ring_type, &htt_ring_type,
 					    &htt_ring_id);
 	if (ret)
 		goto err_free;
 
-	skb_put(skb, len);
-	cmd = (struct htt_rx_ring_selection_cfg_cmd *)skb->data;
+	cmd = skb_put_zero(skb, len);
 	cmd->info0 = le32_encode_bits(HTT_H2T_MSG_TYPE_RX_RING_SELECTION_CFG,
 				      HTT_RX_RING_SELECTION_CFG_CMD_INFO0_MSG_TYPE);
 	if (htt_ring_type == HTT_SW_TO_HW_RING ||
@@ -1040,9 +1042,9 @@ int ath12k_dp_tx_htt_rx_filter_setup(struct ath12k_base *ab, u32 ring_id,
 					 HTT_RX_RING_SELECTION_CFG_CMD_INFO0_PDEV_ID);
 	cmd->info0 |= le32_encode_bits(htt_ring_id,
 				       HTT_RX_RING_SELECTION_CFG_CMD_INFO0_RING_ID);
-	cmd->info0 |= le32_encode_bits(!!(params.flags & HAL_SRNG_FLAGS_MSI_SWAP),
+	cmd->info0 |= le32_encode_bits(!!(params->flags & HAL_SRNG_FLAGS_MSI_SWAP),
 				       HTT_RX_RING_SELECTION_CFG_CMD_INFO0_SS);
-	cmd->info0 |= le32_encode_bits(!!(params.flags & HAL_SRNG_FLAGS_DATA_TLV_SWAP),
+	cmd->info0 |= le32_encode_bits(!!(params->flags & HAL_SRNG_FLAGS_DATA_TLV_SWAP),
 				       HTT_RX_RING_SELECTION_CFG_CMD_INFO0_PS);
 	cmd->info0 |= le32_encode_bits(tlv_filter->offset_valid,
 				       HTT_RX_RING_SELECTION_CFG_CMD_INFO0_OFFSET_VALID);
@@ -1135,6 +1137,8 @@ int ath12k_dp_tx_htt_rx_filter_setup(struct ath12k_base *ab, u32 ring_id,
 					 HTT_RX_RING_SELECTION_CFG_RX_MSDU_END_MASK);
 	}
 
+	cmd->rdi_based_source_cfg = cpu_to_le32(tlv_filter->rdi_based_source_cfg);
+
 	ret = ath12k_htc_send(&ab->htc, dp->eid, skb);
 	if (ret)
 		goto err_free;
@@ -1146,6 +1150,22 @@ int ath12k_dp_tx_htt_rx_filter_setup(struct ath12k_base *ab, u32 ring_id,
 
 	return ret;
 }
+EXPORT_SYMBOL(ath12k_dp_tx_htt_rx_filter_setup_with_params);
+
+int ath12k_dp_tx_htt_rx_filter_setup(struct ath12k_base *ab, u32 ring_id,
+				     int mac_id, enum hal_ring_type ring_type,
+				     int rx_buf_size,
+				     struct htt_rx_ring_tlv_filter *tlv_filter)
+{
+	struct hal_srng *srng = &ab->hal.srng_list[ring_id];
+	struct hal_srng_params params = {};
+
+	ath12k_hal_srng_get_params(ab, srng, &params);
+
+	return ath12k_dp_tx_htt_rx_filter_setup_with_params(ab, ring_id, mac_id,
+							    ring_type, rx_buf_size,
+							    tlv_filter, &params);
+}
 EXPORT_SYMBOL(ath12k_dp_tx_htt_rx_filter_setup);
 
 int
diff --git a/drivers/net/wireless/ath/ath12k/dp_htt.h b/drivers/net/wireless/ath/ath12k/dp_htt.h
index 1d192bde0c29..80a950faf735 100644
--- a/drivers/net/wireless/ath/ath12k/dp_htt.h
+++ b/drivers/net/wireless/ath/ath12k/dp_htt.h
@@ -8,6 +8,7 @@
 #define ATH12K_DP_HTT_H
 
 struct ath12k_dp;
+struct hal_srng_params;
 
 /* HTT definitions */
 #define HTT_TAG_TCL_METADATA_VERSION		5
@@ -92,6 +93,10 @@ enum htt_srng_ring_id {
 	HTT_TX_MON_MON2HOST_DEST_RING,
 	HTT_RX_MON_HOST2MON_BUF_RING,
 	HTT_RX_MON_MON2HOST_DEST_RING,
+	HTT_LPASS_TO_FW_RXBUF_RING,
+	HTT_HOST3_TO_FW_RXBUF_RING,
+	HTT_HOST4_TO_FW_RXBUF_RING,
+	HTT_RXDMA_WBM_BUF0_RING,
 };
 
 /* host -> target  HTT_SRING_SETUP message
@@ -798,6 +803,10 @@ struct htt_rx_ring_selection_cfg_cmd {
 	__le32 rx_mpdu_start_end_mask;
 	__le32 rx_msdu_end_word_mask;
 	__le32 info3;
+	__le32 rsvd1[11];
+	/* RDI source-ring bitmap for HTT_RXDMA_WBM_BUF0/1/2_RING. */
+	__le32 rdi_based_source_cfg;
+	__le32 rsvd2[6];
 } __packed;
 
 #define HTT_RX_RING_TLV_DROP_THRESHOLD_VALUE	32
@@ -832,6 +841,7 @@ struct htt_rx_ring_tlv_filter {
 	u16 rx_tlv_offset;
 	bool drop_threshold_valid;
 	bool rxmon_disable;
+	u32 rdi_based_source_cfg;
 };
 
 #define HTT_STATS_FRAME_CTRL_TYPE_MGMT  0x0
@@ -1561,6 +1571,13 @@ ath12k_dp_tx_htt_h2t_ext_stats_req(struct ath12k *ar, u8 type,
 				   u64 cookie);
 int ath12k_dp_tx_htt_rx_monitor_mode_ring_config(struct ath12k *ar, bool reset);
 
+int
+ath12k_dp_tx_htt_rx_filter_setup_with_params(struct ath12k_base *ab,
+					     u32 ring_id, int mac_id,
+					     enum hal_ring_type ring_type,
+					     int rx_buf_size,
+					     struct htt_rx_ring_tlv_filter *tlv_filter,
+					     const struct hal_srng_params *params);
 int ath12k_dp_tx_htt_rx_filter_setup(struct ath12k_base *ab, u32 ring_id,
 				     int mac_id, enum hal_ring_type ring_type,
 				     int rx_buf_size,
diff --git a/drivers/net/wireless/ath/ath12k/hw.h b/drivers/net/wireless/ath/ath12k/hw.h
index f83e690c1f02..e74dd25d3455 100644
--- a/drivers/net/wireless/ath/ath12k/hw.h
+++ b/drivers/net/wireless/ath/ath12k/hw.h
@@ -295,6 +295,13 @@ static inline int ath12k_hw_mac_id_to_srng_id(const struct ath12k_hw_params *hw,
 	return 0;
 }
 
+static inline
+int ath12k_hw_rxdma_ring_sel_config(const struct ath12k_hw_params *hw,
+				    struct ath12k_base *ab)
+{
+	return hw->hw_ops->rxdma_ring_sel_config(ab);
+}
+
 struct ath12k_fw_ie {
 	__le32 id;
 	__le32 len;
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 0597c48a89ab..3d2a6ba2bc0e 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -1708,7 +1708,7 @@ int ath12k_wifi7_dp_rx_htt_setup(struct ath12k_dp *dp)
 		}
 	}
 
-	ret = ab->hw_params->hw_ops->rxdma_ring_sel_config(ab);
+	ret = ath12k_hw_rxdma_ring_sel_config(ab->hw_params, ab);
 	if (ret) {
 		ath12k_warn(ab, "failed to setup rxdma ring selection config\n");
 		return ret;
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/Makefile b/drivers/net/wireless/ath/ath12k/wifi8/Makefile
index 52ae9053d8e2..c5b4f30d8950 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/Makefile
+++ b/drivers/net/wireless/ath/ath12k/wifi8/Makefile
@@ -2,6 +2,9 @@
 obj-$(CONFIG_ATH12K) += ath12k_wifi8.o
 ath12k_wifi8-y += ce.o \
 		  core.o \
+		  dp.o \
+		  dp_rx.o \
+		  dp_tx.o \
 		  hal.o \
 		  hal_qcn9575.o \
 		  hal_rx.o \
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/core.c b/drivers/net/wireless/ath/ath12k/wifi8/core.c
index 9253ef9d9cf5..72a0239be124 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/core.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/core.c
@@ -5,8 +5,29 @@
 
 #include <linux/module.h>
 #include "../pci.h"
+#include "core.h"
+#include "dp.h"
 #include "pci.h"
 
+int ath12k_wifi8_arch_init(struct ath12k_base *ab)
+{
+	struct ath12k_dp *dp;
+
+	dp = ath12k_wifi8_dp_device_alloc(ab);
+	if (!dp)
+		return -ENOMEM;
+
+	ab->dp = dp;
+
+	return 0;
+}
+
+void ath12k_wifi8_arch_deinit(struct ath12k_base *ab)
+{
+	ath12k_wifi8_dp_device_free(ab->dp);
+	ab->dp = NULL;
+}
+
 static int ath12k_wifi8_init(void)
 {
 	int ret;
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/core.h b/drivers/net/wireless/ath/ath12k/wifi8/core.h
new file mode 100644
index 000000000000..6ecf2aa74745
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi8/core.h
@@ -0,0 +1,14 @@
+/* SPDX-License-Identifier: BSD-3-Clause-Clear */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef ATH12K_CORE_WIFI8_H
+#define ATH12K_CORE_WIFI8_H
+
+struct ath12k_base;
+
+int ath12k_wifi8_arch_init(struct ath12k_base *ab);
+void ath12k_wifi8_arch_deinit(struct ath12k_base *ab);
+
+#endif /* ATH12K_CORE_WIFI8_H */
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/dp.c b/drivers/net/wireless/ath/ath12k/wifi8/dp.c
new file mode 100644
index 000000000000..ca6eea023fdd
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi8/dp.c
@@ -0,0 +1,222 @@
+// SPDX-License-Identifier: BSD-3-Clause-Clear
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "../core.h"
+#include "../debug.h"
+#include "../dp_cmn.h"
+#include "../dp_rx.h"
+#include "../dp_tx.h"
+#include "dp.h"
+#include "dp_rx.h"
+#include "dp_tx.h"
+#include "hal.h"
+#include "hal_desc.h"
+
+struct ath12k_dp_wifi8 *ath12k_get_dp_wifi8(struct ath12k_dp *dp)
+{
+	return (struct ath12k_dp_wifi8 *)dp->arch_data;
+}
+
+struct ath12k_dp_hw_group_wifi8 *
+ath12k_get_dp_hw_group_wifi8(struct ath12k_dp_hw_group *dp_hw_grp)
+{
+	return (struct ath12k_dp_hw_group_wifi8 *)dp_hw_grp->arch_data;
+}
+
+struct ath12k_dp *ath12k_get_central_dp(struct ath12k_dp *dp)
+{
+	struct ath12k_dp_hw_group_wifi8 *dp_hw_grp_wifi8;
+
+	if (!dp->dp_hw_grp)
+		return NULL;
+
+	dp_hw_grp_wifi8 = ath12k_get_dp_hw_group_wifi8(dp->dp_hw_grp);
+	return dp_hw_grp_wifi8->cumac_dp;
+}
+
+static size_t ath12k_wifi8_dp_get_hw_grp_priv_size(void)
+{
+	return sizeof(struct ath12k_dp_hw_group_wifi8);
+}
+
+static int ath12k_wifi8_dp_umac_init(struct ath12k_dp *dp)
+{
+	struct ath12k_dp_hw_group_wifi8 *dp_hw_group_wifi8;
+	struct ath12k_base *ab = dp->ab;
+	struct hal_srng *srng;
+	u32 n_link_desc = 0;
+	int ret;
+	int i;
+
+	lockdep_assert_held(&ab->ag->mutex);
+
+	if (!ab->cumac_chip)
+		return 0;
+
+	dp_hw_group_wifi8 = ath12k_get_dp_hw_group_wifi8(dp->dp_hw_grp);
+
+	ret = ath12k_wbm_idle_ring_setup(ab, &n_link_desc);
+	if (ret) {
+		ath12k_warn(ab, "failed to setup wbm_idle_ring: %d\n", ret);
+		return ret;
+	}
+
+	srng = &ab->hal.srng_list[dp->wbm_idle_ring.ring_id];
+	ret = ath12k_dp_link_desc_setup(ab, dp->link_desc_banks,
+					srng, n_link_desc);
+	if (ret) {
+		ath12k_warn(ab, "failed to setup link desc: %d\n", ret);
+		goto fail_wbm_idle_ring_cleanup;
+	}
+
+	ret = ath12k_dp_cc_init(ab);
+	if (ret) {
+		ath12k_warn(ab, "failed to setup cookie converter %d\n", ret);
+		goto fail_link_desc_cleanup;
+	}
+
+	ret = ath12k_dp_init_bank_profiles(ab);
+	if (ret) {
+		ath12k_warn(ab, "failed to setup bank profiles %d\n", ret);
+		goto fail_hw_cc_cleanup;
+	}
+
+	ath12k_wifi8_hal_tx_configure_bank_register_default(ab);
+
+	ret = ath12k_dp_srng_common_setup(ab);
+	if (ret)
+		goto fail_dp_bank_profiles_cleanup;
+
+	ret = ath12k_wifi8_dp_tx_ring_setup(ab);
+	if (ret)
+		goto fail_cmn_srng_cleanup;
+
+	ret = ath12k_dp_reoq_lut_setup(ab);
+	if (ret) {
+		ath12k_warn(ab, "failed to setup reoq table %d\n", ret);
+		goto fail_tx_ring_cleanup;
+	}
+
+	for (i = 0; i < ab->hw_params->max_tx_ring; i++)
+		dp->tx_ring[i].tcl_data_ring_id = i;
+
+	for (i = 0; i < ab->hal.hal_params->dscp_tid_map_tbl_max_entries; i++)
+		ath12k_hal_tx_set_dscp_tid_map(ab, i);
+
+	ret = ath12k_wifi8_dp_rx_ring_setup(ab);
+	if (ret) {
+		ath12k_warn(ab, "rx alloc failed ret = %d\n", ret);
+		goto fail_reoq_lut_cleanup;
+	}
+
+	/* Initialize cumac pointer in hw_group */
+	dp_hw_group_wifi8->cumac_dp = dp;
+
+	return 0;
+
+fail_reoq_lut_cleanup:
+	ath12k_dp_reoq_lut_addr_reset(dp);
+	ath12k_dp_reoq_lut_cleanup(ab);
+fail_tx_ring_cleanup:
+	ath12k_wifi8_dp_tx_ring_cleanup(ab);
+fail_cmn_srng_cleanup:
+	ath12k_dp_srng_common_cleanup(ab);
+fail_dp_bank_profiles_cleanup:
+	ath12k_dp_deinit_bank_profiles(ab);
+fail_hw_cc_cleanup:
+	ath12k_dp_cc_cleanup(ab);
+fail_link_desc_cleanup:
+	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks);
+fail_wbm_idle_ring_cleanup:
+	ath12k_wbm_idle_ring_cleanup(ab);
+	return ret;
+}
+
+static int ath12k_wifi8_dp_mlo_init(struct ath12k_dp *dp)
+{
+	int ret;
+
+	ret = ath12k_wifi8_dp_umac_init(dp);
+	if (ret) {
+		ath12k_warn(dp->ab, "dp umac init failed %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void ath12k_wifi8_dp_umac_deinit(struct ath12k_dp *dp)
+{
+	struct ath12k_dp_hw_group_wifi8 *dp_hw_group_wifi8;
+	struct ath12k_base *ab = dp->ab;
+
+	lockdep_assert_held(&ab->ag->mutex);
+
+	dp_hw_group_wifi8 = ath12k_get_dp_hw_group_wifi8(dp->dp_hw_grp);
+
+	/* Selection alone does not imply that shared resource setup succeeded. */
+	if (dp_hw_group_wifi8->cumac_dp != dp)
+		return;
+
+	ath12k_wifi8_dp_rx_ring_free(ab);
+	ath12k_dp_reoq_lut_addr_reset(dp);
+	ath12k_dp_reoq_lut_cleanup(ab);
+	ath12k_wifi8_dp_tx_ring_cleanup(ab);
+	ath12k_dp_srng_common_cleanup(ab);
+	ath12k_dp_deinit_bank_profiles(ab);
+	ath12k_dp_cc_cleanup(ab);
+	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks);
+	ath12k_wbm_idle_ring_cleanup(ab);
+
+	dp_hw_group_wifi8->cumac_dp = NULL;
+}
+
+static void ath12k_wifi8_dp_mlo_deinit(struct ath12k_dp *dp)
+{
+	ath12k_wifi8_dp_umac_deinit(dp);
+}
+
+static int ath12k_wifi8_dp_device_init(struct ath12k_dp *dp)
+{
+	/* Shared resources are initialized after MAC MLO setup. */
+	return 0;
+}
+
+static void ath12k_wifi8_dp_device_deinit(struct ath12k_dp *dp)
+{
+	/* device_init() allocates no per-device resources. */
+}
+
+static const struct ath12k_dp_arch_ops wifi8_dp_arch_ops = {
+	.device_init = ath12k_wifi8_dp_device_init,
+	.device_deinit = ath12k_wifi8_dp_device_deinit,
+	.get_hw_grp_priv_size = ath12k_wifi8_dp_get_hw_grp_priv_size,
+	.rx_htt_setup = ath12k_wifi8_dp_rx_htt_setup,
+	.mlo_init = ath12k_wifi8_dp_mlo_init,
+	.mlo_deinit = ath12k_wifi8_dp_mlo_deinit,
+};
+
+struct ath12k_dp *ath12k_wifi8_dp_device_alloc(struct ath12k_base *ab)
+{
+	struct ath12k_dp *dp;
+
+	dp = kzalloc_flex(*dp, arch_data, sizeof(struct ath12k_dp_wifi8));
+	if (unlikely(!dp))
+		return NULL;
+
+	dp->ab = ab;
+	dp->dev = ab->dev;
+	dp->hw_params = ab->hw_params;
+	dp->hal = &ab->hal;
+
+	dp->ops = &wifi8_dp_arch_ops;
+
+	return dp;
+}
+
+void ath12k_wifi8_dp_device_free(struct ath12k_dp *dp)
+{
+	kfree(dp);
+}
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/dp.h b/drivers/net/wireless/ath/ath12k/wifi8/dp.h
new file mode 100644
index 000000000000..30d232102fb7
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi8/dp.h
@@ -0,0 +1,77 @@
+/* SPDX-License-Identifier: BSD-3-Clause-Clear */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef ATH12K_DP_WIFI8_H
+#define ATH12K_DP_WIFI8_H
+
+#include "../dp.h"
+
+struct ath12k_base;
+struct ath12k_dp;
+
+#define DP_WBM_IDLE_BUF_RING_SIZE	12288
+#define DP_WBM_HIGH_WATERMARK		0x00001000
+#define DP_WBM_REFILL_RING_SIZE		512
+#define DP_WBM_REFILL_RING_MAX		4
+
+/*
+ * CUMAC (Central Upper MAC) is the device that owns the shared upper-MAC
+ * datapath for a hardware group. The control plane selects this device
+ * and sets ab->cumac_chip after firmware confirms the configuration.
+ * It initializes the shared TX/RX rings and associated REO, WBM and TCL
+ * resources once for the group. Other devices retain their per-device DP
+ * state and reach the shared resources through the CUMAC's DP instance.
+ *
+ * DP references and resource ownership:
+ *
+ *   device 0 DP       device 1 DP      ...      device N DP
+ *        |                 |                         |
+ *        +-----------------+-------------------------+
+ *                          | dp_hw_grp
+ *                          v
+ *                 shared DP hardware group
+ *                          | cumac_dp
+ *                          v
+ *                 selected DP (CUMAC owner)
+ *                          |
+ *                          v
+ *             shared TX/RX rings and REO/WBM/TCL resources
+ *
+ * cumac_dp points to the selected device's DP after shared setup succeeds.
+ * ath12k_get_central_dp() returns this owner for any device in the group.
+ * Only the owner initializes and frees the shared resources.
+ *
+ * The owning ath12k_hw_group's mutex serializes shared setup, cumac_dp
+ * publication and teardown, including recovery. Per-device HTT setup
+ * looks up the owner while holding this mutex. Callers must quiesce
+ * resource users before teardown; the mutex does not protect runtime
+ * ring or list operations, which use their respective datapath locks.
+ */
+struct ath12k_dp_wifi8 {
+	struct dp_srng tx_exception;
+	struct dp_srng tcl_cmd_ring;
+	struct dp_srng tcl_status_ring;
+	struct dp_rxdma_ring wbm_refill_ring[DP_WBM_REFILL_RING_MAX];
+	struct dp_rxdma_ring wbm_idle_ring;
+};
+
+struct ath12k_dp_hw_group_wifi8 {
+	/*
+	 * Published after CUMAC ring setup succeeds and cleared on teardown.
+	 * Publication and teardown are protected by ath12k_hw_group::mutex.
+	 * Other devices use it to locate shared rings.
+	 */
+	struct ath12k_dp *cumac_dp;
+};
+
+struct ath12k_dp_wifi8 *ath12k_get_dp_wifi8(struct ath12k_dp *dp);
+struct ath12k_dp_hw_group_wifi8 *
+ath12k_get_dp_hw_group_wifi8(struct ath12k_dp_hw_group *dp_hw_grp);
+struct ath12k_dp *ath12k_get_central_dp(struct ath12k_dp *dp);
+
+struct ath12k_dp *ath12k_wifi8_dp_device_alloc(struct ath12k_base *ab);
+void ath12k_wifi8_dp_device_free(struct ath12k_dp *dp);
+
+#endif /* ATH12K_DP_WIFI8_H */
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi8/dp_rx.c
new file mode 100644
index 000000000000..cf907bf87ba3
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi8/dp_rx.c
@@ -0,0 +1,218 @@
+// SPDX-License-Identifier: BSD-3-Clause-Clear
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "../debug.h"
+#include "../dp_htt.h"
+#include "../dp_rx.h"
+#include "../hif.h"
+#include "dp.h"
+#include "dp_rx.h"
+#include "hal.h"
+#include "hal_qcn9575.h"
+
+static int
+ath12k_wifi8_dp_rx_wbm_idle_buf_config_qcn9575(struct ath12k_base *ab)
+{
+	struct htt_rx_ring_tlv_filter tlv_filter = {};
+	u32 hal_rx_desc_sz = ab->hal.hal_desc_sz;
+	struct ath12k_dp_wifi8 *central_dp_wifi8;
+	struct hal_srng_params params = {};
+	struct ath12k_dp *central_dp;
+	struct hal_srng *srng;
+	struct ath12k_dp *dp;
+	u32 ring_id;
+	int ret;
+
+	dp = ath12k_ab_to_dp(ab);
+	central_dp = ath12k_get_central_dp(dp);
+
+	if (!central_dp) {
+		ath12k_err(ab,
+			   "central dp is NULL, skip WBM idle buf ring sel config\n");
+		return -EINVAL;
+	}
+
+	central_dp_wifi8 = ath12k_get_dp_wifi8(central_dp);
+
+	ring_id = central_dp_wifi8->wbm_idle_ring.refill_buf_ring.ring_id;
+	srng = &central_dp->ab->hal.srng_list[ring_id];
+	ath12k_hal_srng_get_params(central_dp->ab, srng, &params);
+
+	tlv_filter.rx_filter = HTT_RX_TLV_FLAGS_RXDMA_RING;
+	tlv_filter.rxmon_disable = true;
+	tlv_filter.pkt_filter_flags3 = HTT_RX_FP_DATA_PKT_FILTER_TLV_FLASG3_MCAST |
+				       HTT_RX_FP_DATA_PKT_FILTER_TLV_FLASG3_UCAST |
+				       HTT_RX_FP_DATA_PKT_FILTER_TLV_FLASG3_NULL_DATA;
+	tlv_filter.offset_valid = true;
+	tlv_filter.rx_packet_offset = hal_rx_desc_sz;
+	tlv_filter.rx_mpdu_start_offset =
+		ath12k_wifi8_hal_rx_desc_get_mpdu_start_offset_qcn9575();
+	tlv_filter.rx_msdu_end_offset =
+		ath12k_wifi8_hal_rx_desc_get_msdu_end_offset_qcn9575();
+	tlv_filter.rx_mpdu_start_wmask =
+		ath12k_wifi8_hal_rx_mpdu_start_wmask_get_qcn9575();
+	tlv_filter.rx_msdu_end_wmask =
+		ath12k_wifi8_hal_rx_msdu_end_wmask_get_qcn9575();
+	tlv_filter.rdi_based_source_cfg =
+		ath12k_wifi8_hal_get_rdi_source_cfg(ab, SOURCE_RING_CTRL_DATA);
+
+	ret = ath12k_dp_tx_htt_rx_filter_setup_with_params(ab, ring_id, 0,
+							   HAL_WBM_IDLE_BUF,
+							   DP_RX_BUFFER_SIZE,
+							   &tlv_filter, &params);
+	return ret;
+}
+
+int ath12k_wifi8_dp_rxdma_ring_sel_config_qcn9575(struct ath12k_base *ab)
+{
+	int ret;
+
+	if (ath12k_ftm_mode)
+		return 0;
+
+	ret = ath12k_wifi8_dp_rx_wbm_idle_buf_config_qcn9575(ab);
+	if (ret)
+		ath12k_err(ab, "WBM idle buf ring sel config failed: %d\n", ret);
+
+	return ret;
+}
+
+int ath12k_wifi8_dp_rx_htt_setup(struct ath12k_dp *dp)
+{
+	struct ath12k_base *ab = dp->ab;
+	int ret;
+
+	ret = ath12k_hw_rxdma_ring_sel_config(ab->hw_params, ab);
+
+	if (ret) {
+		ath12k_warn(ab, "failed to setup rxdma ring sel config: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void ath12k_wifi8_configure_wbm_rxdma_watermark(struct ath12k_base *ab)
+{
+	u32 low_wm = DP_WBM_HIGH_WATERMARK - HAL_UMAC_WBM_LOW_WATERMARK_DIFF;
+	u32 wbm_base = HAL_SEQ_WCSS_UMAC_WBM_REG;
+	static const u32 wbm_watermark[] = {
+		HAL_UMAC_WBM_DESC_RING_CFG1_0,
+		HAL_UMAC_WBM_DESC_RING_CFG1_1,
+		HAL_UMAC_WBM_DESC_RING_CFG1_2,
+		HAL_UMAC_WBM_DESC_RING_CFG1_3,
+		HAL_UMAC_WBM_DESC_RING_CFG1_4,
+	};
+	u32 wbm_val, val, i;
+
+	wbm_val = u32_encode_bits(low_wm, HAL_UMAC_WBM_LOW_WATERMARK_MASK);
+	wbm_val |= u32_encode_bits(DP_WBM_HIGH_WATERMARK,
+				   HAL_UMAC_WBM_HIGH_WATERMARK_MASK);
+
+	/* Enable watermark configuration before programming thresholds. */
+	val = ath12k_hif_read32(ab, wbm_base + HAL_UMAC_WBM_MISC_CTRL);
+	val &= ~HAL_UMAC_WBM_WATERMARK_DISABLE;
+	ath12k_hif_write32(ab, wbm_base + HAL_UMAC_WBM_MISC_CTRL, val);
+
+	for (i = 0; i < HAL_UMAC_WBM_MAX_WATERMARK_CFG_REGS; i++)
+		ath12k_hif_write32(ab, wbm_base + wbm_watermark[i], wbm_val);
+}
+
+int ath12k_wifi8_dp_wbm_idle_ring_buf_setup(struct ath12k_base *ab,
+					    struct dp_rxdma_ring *rx_ring)
+{
+	int entry_sz = ath12k_hal_srng_get_entrysize(ab, HAL_WBM_IDLE_BUF);
+	int num_replenished;
+	LIST_HEAD(list);
+
+	if (WARN_ON(entry_sz <= 0))
+		return -EINVAL;
+
+	rx_ring->bufs_max = rx_ring->refill_buf_ring.size / entry_sz;
+	num_replenished = ath12k_dp_rx_bufs_replenish(ath12k_ab_to_dp(ab),
+						      rx_ring, &list, 0);
+
+	return num_replenished ? 0 : -ENOMEM;
+}
+
+/* The caller must initialize cookie conversion and RX descriptor pools first. */
+int ath12k_wifi8_dp_rx_ring_setup(struct ath12k_base *ab)
+{
+	struct ath12k_dp_wifi8 *dp_wifi8;
+	struct ath12k_dp *dp;
+	int i, ret;
+
+	dp = ath12k_ab_to_dp(ab);
+	dp_wifi8 = ath12k_get_dp_wifi8(dp);
+
+	for (i = 0; i < ATH12K_DP_RX_REGULAR_RING_MAX; i++) {
+		ret = ath12k_dp_srng_setup(ab, &dp->reo_dst_ring[i],
+					   HAL_REO_DST, i, 0,
+					   DP_REO_DST_RING_SIZE);
+		if (ret) {
+			ath12k_err(ab,
+				   "failed to initialize reo destination rings: %d\n",
+				   ret);
+			goto err_rx_ring_free;
+		}
+	}
+
+	ret = ath12k_dp_srng_setup(ab, &dp_wifi8->wbm_idle_ring.refill_buf_ring,
+				   HAL_WBM_IDLE_BUF, 0, 0,
+				   DP_WBM_IDLE_BUF_RING_SIZE);
+	if (ret) {
+		ath12k_warn(ab, "failed to set up wbm idle buf ring: %d\n", ret);
+		goto err_rx_ring_free;
+	}
+
+	ath12k_wifi8_configure_wbm_rxdma_watermark(ab);
+
+	for (i = 0; i < DP_WBM_REFILL_RING_MAX; i++) {
+		int entry_sz = ath12k_hal_srng_get_entrysize(ab, HAL_WBM_BUF);
+
+		if (WARN_ON(entry_sz <= 0)) {
+			ret = -EINVAL;
+			goto err_rx_ring_free;
+		}
+
+		ret = ath12k_dp_srng_setup(ab,
+					   &dp_wifi8->wbm_refill_ring[i].refill_buf_ring,
+					   HAL_WBM_BUF, i, 0,
+					   DP_WBM_REFILL_RING_SIZE);
+		if (ret) {
+			ath12k_warn(ab, "failed to set up wbm_refill_ring %d: %d\n",
+				    i, ret);
+			goto err_rx_ring_free;
+		}
+		dp_wifi8->wbm_refill_ring[i].bufs_max =
+			dp_wifi8->wbm_refill_ring[i].refill_buf_ring.size / entry_sz;
+	}
+
+	ret = ath12k_wifi8_dp_wbm_idle_ring_buf_setup(ab, &dp_wifi8->wbm_idle_ring);
+	if (ret)
+		goto err_rx_ring_free;
+
+	return 0;
+
+err_rx_ring_free:
+	ath12k_wifi8_dp_rx_ring_free(ab);
+	return ret;
+}
+
+void ath12k_wifi8_dp_rx_ring_free(struct ath12k_base *ab)
+{
+	struct ath12k_dp_wifi8 *dp_wifi8;
+	struct ath12k_dp *dp;
+	int i;
+
+	dp = ath12k_ab_to_dp(ab);
+	dp_wifi8 = ath12k_get_dp_wifi8(dp);
+
+	for (i = 0; i < DP_WBM_REFILL_RING_MAX; i++)
+		ath12k_dp_srng_cleanup(ab, &dp_wifi8->wbm_refill_ring[i].refill_buf_ring);
+
+	ath12k_dp_srng_cleanup(ab, &dp_wifi8->wbm_idle_ring.refill_buf_ring);
+	ath12k_dp_rx_pdev_reo_cleanup(ab);
+}
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/dp_rx.h b/drivers/net/wireless/ath/ath12k/wifi8/dp_rx.h
new file mode 100644
index 000000000000..72c61b4ac682
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi8/dp_rx.h
@@ -0,0 +1,20 @@
+/* SPDX-License-Identifier: BSD-3-Clause-Clear */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef ATH12K_DP_RX_WIFI8_H
+#define ATH12K_DP_RX_WIFI8_H
+
+#include "../core.h"
+
+#define ATH12K_DP_RX_REGULAR_RING_MAX	5
+
+int ath12k_wifi8_dp_rxdma_ring_sel_config_qcn9575(struct ath12k_base *ab);
+int ath12k_wifi8_dp_rx_htt_setup(struct ath12k_dp *dp);
+int ath12k_wifi8_dp_wbm_idle_ring_buf_setup(struct ath12k_base *ab,
+					    struct dp_rxdma_ring *rx_ring);
+int ath12k_wifi8_dp_rx_ring_setup(struct ath12k_base *ab);
+void ath12k_wifi8_dp_rx_ring_free(struct ath12k_base *ab);
+
+#endif /* ATH12K_DP_RX_WIFI8_H */
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/dp_tx.c b/drivers/net/wireless/ath/ath12k/wifi8/dp_tx.c
new file mode 100644
index 000000000000..bc1a8cd8a03a
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi8/dp_tx.c
@@ -0,0 +1,94 @@
+// SPDX-License-Identifier: BSD-3-Clause-Clear
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "../core.h"
+#include "../debug.h"
+#include "../dp_tx.h"
+#include "dp.h"
+#include "dp_tx.h"
+
+#define DP_WIFI8_TCL_DATA_RING_SIZE	2048
+#define DP_WIFI8_TX_COMP_RING_SIZE	16384
+#define DP_TX_EXCEPTION_RING_SIZE	512
+
+int ath12k_wifi8_dp_tx_ring_setup(struct ath12k_base *ab)
+{
+	const struct ath12k_hal_tcl_to_comp_rbm_map *map;
+	struct ath12k_dp_wifi8 *dp_wifi8;
+	int i, tx_comp_ring_num;
+	struct ath12k_dp *dp;
+	int ret;
+
+	dp = ab->dp;
+	dp_wifi8 = ath12k_get_dp_wifi8(dp);
+
+	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
+		map = ab->hal.tcl_to_comp_rbm_map;
+		tx_comp_ring_num = map[i].comp_ring_num;
+
+		ret = ath12k_dp_srng_setup(ab, &dp->tx_ring[i].tcl_data_ring,
+					   HAL_TCL_DATA, i, 0,
+					   DP_WIFI8_TCL_DATA_RING_SIZE);
+		if (ret) {
+			ath12k_warn(ab, "failed to set up tcl_data ring (%d) :%d\n",
+				    i, ret);
+			goto err;
+		}
+
+		ret = ath12k_dp_srng_setup(ab, &dp->tx_ring[i].tcl_comp_ring,
+					   HAL_TX_COMPLETION, tx_comp_ring_num, 0,
+					   DP_WIFI8_TX_COMP_RING_SIZE);
+		if (ret) {
+			ath12k_warn(ab, "failed to set up tx_comp ring (%d) :%d\n",
+				    tx_comp_ring_num, ret);
+			goto err;
+		}
+	}
+
+	ret = ath12k_dp_srng_setup(ab, &dp_wifi8->tx_exception, HAL_TX_EXCEPTION, 0, 0,
+				   DP_TX_EXCEPTION_RING_SIZE);
+	if (ret) {
+		ath12k_warn(ab, "failed to set up tx_exception ring :%d\n", ret);
+		goto err;
+	}
+
+	ret = ath12k_dp_srng_setup(ab, &dp_wifi8->tcl_status_ring, HAL_TCL_STATUS, 0, 0,
+				   DP_TCL_STATUS_RING_SIZE);
+	if (ret) {
+		ath12k_warn(ab, "failed to set up tcl_status ring :%d\n", ret);
+		goto err;
+	}
+
+	ret = ath12k_dp_srng_setup(ab, &dp_wifi8->tcl_cmd_ring, HAL_TCL_CMD, 0, 0,
+				   DP_TCL_CMD_RING_SIZE);
+	if (ret) {
+		ath12k_warn(ab, "failed to set up tcl_cmd ring :%d\n", ret);
+		goto err;
+	}
+
+	return 0;
+
+err:
+	ath12k_wifi8_dp_tx_ring_cleanup(ab);
+	return ret;
+}
+
+void ath12k_wifi8_dp_tx_ring_cleanup(struct ath12k_base *ab)
+{
+	struct ath12k_dp_wifi8 *dp_wifi8;
+	struct ath12k_dp *dp;
+	int i;
+
+	dp = ab->dp;
+	dp_wifi8 = ath12k_get_dp_wifi8(dp);
+
+	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
+		ath12k_dp_srng_cleanup(ab, &dp->tx_ring[i].tcl_comp_ring);
+		ath12k_dp_srng_cleanup(ab, &dp->tx_ring[i].tcl_data_ring);
+	}
+	ath12k_dp_srng_cleanup(ab, &dp_wifi8->tcl_cmd_ring);
+	ath12k_dp_srng_cleanup(ab, &dp_wifi8->tcl_status_ring);
+	ath12k_dp_srng_cleanup(ab, &dp_wifi8->tx_exception);
+}
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/dp_tx.h b/drivers/net/wireless/ath/ath12k/wifi8/dp_tx.h
new file mode 100644
index 000000000000..3a8635bff1d2
--- /dev/null
+++ b/drivers/net/wireless/ath/ath12k/wifi8/dp_tx.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: BSD-3-Clause-Clear */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef ATH12K_DP_TX_WIFI8_H
+#define ATH12K_DP_TX_WIFI8_H
+
+#include "../dp.h"
+#include "hal_desc.h"
+
+int ath12k_wifi8_dp_tx_ring_setup(struct ath12k_base *ab);
+void ath12k_wifi8_dp_tx_ring_cleanup(struct ath12k_base *ab);
+
+#endif /* ATH12K_DP_TX_WIFI8_H */
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.c b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
index ec96ca372cda..b21969e8fb3a 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.c
@@ -11,6 +11,14 @@
 #include "hal_qcn9575.h"
 #include "hal_rx_desc.h"
 
+static const struct ath12k_hal_tcl_to_comp_rbm_map qcn9575_tcl_to_comp_rbm_map[] = {
+	{ .comp_ring_num = 0, .rbm_id = HAL_RX_BUF_RBM_SW0_BM },
+	{ .comp_ring_num = 1, .rbm_id = HAL_RX_BUF_RBM_SW1_BM },
+	{ .comp_ring_num = 2, .rbm_id = HAL_RX_BUF_RBM_SW2_BM },
+	{ .comp_ring_num = 3, .rbm_id = HAL_RX_BUF_RBM_SW3_BM },
+	{ .comp_ring_num = 4, .rbm_id = HAL_RX_BUF_RBM_SW4_BM },
+};
+
 static const struct ath12k_hal_rdi_mapping qcn9575_rdi_mapping[HAL_WIFI8_RDI_MAP_SIZE] = {
 	{ DESTINATION_RING_CTRL_SW0,    SOURCE_RING_CTRL_DATA },    /* 0 - DP ERR */
 	{ DESTINATION_RING_CTRL_SW1,    SOURCE_RING_CTRL_DATA },    /* 1 - DP REO1 */
@@ -55,6 +63,7 @@ static const struct ath12k_hw_version_map ath12k_wifi8_hw_ver_map[] = {
 	[ATH12K_HW_QCN9575_HW20] = {
 		.hw_regs = &qcn9575_regs,
 		.hal_ops = &hal_qcn9575_ops,
+		.tcl_to_comp_rbm_map = qcn9575_tcl_to_comp_rbm_map,
 		.hal_params = &qcn9575_hal_params,
 		.hal_desc_sz = sizeof(struct hal_rx_desc_qcn9575_compact),
 		.rdi_mapping = qcn9575_rdi_mapping,
@@ -71,10 +80,29 @@ void ath12k_wifi8_hal_init(struct ath12k_base *ab)
 	hal->regs = ath12k_wifi8_hw_ver_map[hw_rev].hw_regs;
 	hal->ops = ath12k_wifi8_hw_ver_map[hw_rev].hal_ops;
 	hal->hal_params = ath12k_wifi8_hw_ver_map[hw_rev].hal_params;
+	hal->tcl_to_comp_rbm_map =
+		ath12k_wifi8_hw_ver_map[hw_rev].tcl_to_comp_rbm_map;
 	hal->hal_desc_sz = ath12k_wifi8_hw_ver_map[hw_rev].hal_desc_sz;
 	hal->rdi_mapping = ath12k_wifi8_hw_ver_map[hw_rev].rdi_mapping;
 }
 
+u32 ath12k_wifi8_hal_get_rdi_source_cfg(struct ath12k_base *ab,
+					enum rdi_based_source_ring_selection source)
+{
+	const struct ath12k_hal_rdi_mapping *rdi_mapping = ab->hal.rdi_mapping;
+	u32 rdi_based_source_cfg = 0;
+	int i;
+
+	if (!rdi_mapping)
+		return 0;
+
+	for (i = 0; i < HAL_WIFI8_RDI_MAP_SIZE; i++)
+		if (rdi_mapping[i].source == source)
+			rdi_based_source_cfg |= BIT(i);
+
+	return rdi_based_source_cfg;
+}
+
 static unsigned int ath12k_wifi8_hal_reo1_ring_id_offset(struct ath12k_hal *hal)
 {
 	return HAL_REO1_RING_ID(hal) - HAL_REO1_RING_BASE_LSB(hal);
@@ -539,3 +567,27 @@ void ath12k_wifi8_hal_tx_configure_bank_register(struct ath12k_base *ab,
 {
 	ath12k_hif_write32(ab, HAL_TCL_SW_CONFIG_BANK_ADDR + 4 * bank_id, bank_config);
 }
+
+void ath12k_wifi8_hal_tx_configure_bank_register_default(struct ath12k_base *ab)
+{
+	u32 bank_config;
+
+	/* All ones match any link when the bank's link ID is selected. */
+	bank_config = u32_encode_bits(0, HAL_TX_BANK_CONFIG_EPD) |
+		      u32_encode_bits(HAL_TCL_ENCAP_TYPE_ETHERNET,
+				      HAL_TX_BANK_CONFIG_ENCAP_TYPE) |
+		      u32_encode_bits(HAL_ENCRYPT_TYPE_OPEN,
+				      HAL_TX_BANK_CONFIG_ENCRYPT_TYPE) |
+		      u32_encode_bits(0, HAL_TX_BANK_CONFIG_SRC_BUFFER_SWAP) |
+		      u32_encode_bits(0, HAL_TX_BANK_CONFIG_LINK_META_SWAP) |
+		      u32_encode_bits(0, HAL_TX_BANK_CONFIG_INDEX_LOOKUP_EN) |
+		      u32_encode_bits(HAL_TX_ADDRX_EN, HAL_TX_BANK_CONFIG_ADDRX_EN) |
+		      u32_encode_bits(0, HAL_TX_BANK_CONFIG_ADDRY_EN) |
+		      u32_encode_bits(0, HAL_TX_BANK_CONFIG_MESH_EN) |
+		      u32_encode_bits(0, HAL_TX_BANK_CONFIG_VDEV_ID_CHECK_EN) |
+		      u32_encode_bits(FIELD_MAX(HAL_TX_BANK_CONFIG_LINK_ID),
+				      HAL_TX_BANK_CONFIG_LINK_ID) |
+		      u32_encode_bits(0, HAL_TX_BANK_CONFIG_DSCP_TID_TABLE_NUM);
+
+	ath12k_hif_write32(ab, HAL_TCL_SW_CONFIG_BANK_DEFAULT, bank_config);
+}
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal.h b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
index 460588bb5360..ce4bd8bc5357 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal.h
@@ -26,7 +26,37 @@
 #define HAL_SEQ_WCSS_UMAC_WBM_REG		0x00f04000
 #define HAL_SEQ_WCSS_UMAC_TQM_REG		0x00f08000
 
+/* WBM buffer descriptor ring watermark configuration */
+#define HAL_UMAC_WBM_HIGH_WATERMARK_MASK	GENMASK(15, 0)
+#define HAL_UMAC_WBM_LOW_WATERMARK_MASK		GENMASK(31, 16)
+#define HAL_UMAC_WBM_LOW_WATERMARK_DIFF		32
+#define HAL_UMAC_WBM_MAX_WATERMARK_CFG_REGS	5
+#define HAL_UMAC_WBM_WATERMARK_DISABLE		BIT(13)
+#define HAL_UMAC_WBM_MISC_CTRL			0x00000040
+
+/* Register offsets within WBM for per-pool watermarks */
+#define HAL_UMAC_WBM_DESC_RING_CFG1_0	0x00002300
+#define HAL_UMAC_WBM_DESC_RING_CFG1_1	0x00002304
+#define HAL_UMAC_WBM_DESC_RING_CFG1_2	0x00002308
+#define HAL_UMAC_WBM_DESC_RING_CFG1_3	0x0000230c
+#define HAL_UMAC_WBM_DESC_RING_CFG1_4	0x00002310
+
 #define HAL_TCL_SW_CONFIG_BANK_ADDR		0x00f130e0
+#define HAL_TCL_SW_CONFIG_BANK_DEFAULT		0x00f132e0
+
+/* TCL transmit bank configuration fields */
+#define HAL_TX_BANK_CONFIG_EPD			BIT(0)
+#define HAL_TX_BANK_CONFIG_ENCAP_TYPE		GENMASK(2, 1)
+#define HAL_TX_BANK_CONFIG_ENCRYPT_TYPE		GENMASK(6, 3)
+#define HAL_TX_BANK_CONFIG_SRC_BUFFER_SWAP	BIT(7)
+#define HAL_TX_BANK_CONFIG_LINK_META_SWAP	BIT(8)
+#define HAL_TX_BANK_CONFIG_INDEX_LOOKUP_EN	BIT(9)
+#define HAL_TX_BANK_CONFIG_ADDRX_EN		BIT(10)
+#define HAL_TX_BANK_CONFIG_ADDRY_EN		BIT(11)
+#define HAL_TX_BANK_CONFIG_MESH_EN		GENMASK(13, 12)
+#define HAL_TX_BANK_CONFIG_VDEV_ID_CHECK_EN	BIT(14)
+#define HAL_TX_BANK_CONFIG_LINK_ID		GENMASK(17, 15)
+#define HAL_TX_BANK_CONFIG_DSCP_TID_TABLE_NUM	GENMASK(25, 18)
 
 /* SW2TCL(x) R2 ring pointers (head/tail) address */
 #define HAL_TCL1_RING_HP			0x00004000
@@ -394,5 +424,8 @@ ath12k_wifi8_hal_ce_dst_status_get_length(struct hal_ce_srng_dst_status_desc *de
 void ath12k_wifi8_hal_cc_config(struct ath12k_base *ab);
 void ath12k_wifi8_hal_tx_configure_bank_register(struct ath12k_base *ab, u32 bank_config,
 						 u8 bank_id);
+void ath12k_wifi8_hal_tx_configure_bank_register_default(struct ath12k_base *ab);
+u32 ath12k_wifi8_hal_get_rdi_source_cfg(struct ath12k_base *ab,
+					enum rdi_based_source_ring_selection source);
 
 #endif /* ATH12K_WIFI8_HAL_H */
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
index ff6f61f6d65a..a1e0f0f0da70 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.c
@@ -6,6 +6,26 @@
 #include "hal_desc.h"
 #include "hal_qcn9575.h"
 
+u32 ath12k_wifi8_hal_rx_desc_get_mpdu_start_offset_qcn9575(void)
+{
+	return offsetof(struct hal_rx_desc_qcn9575_compact, mpdu_start);
+}
+
+u32 ath12k_wifi8_hal_rx_desc_get_msdu_end_offset_qcn9575(void)
+{
+	return offsetof(struct hal_rx_desc_qcn9575_compact, msdu_end);
+}
+
+u16 ath12k_wifi8_hal_rx_mpdu_start_wmask_get_qcn9575(void)
+{
+	return QCN9575_MPDU_START_WMASK;
+}
+
+u32 ath12k_wifi8_hal_rx_msdu_end_wmask_get_qcn9575(void)
+{
+	return QCN9575_MSDU_END_WMASK;
+}
+
 static const struct hal_srng_config hw_srng_config_template[HAL_MAX_RING_TYPES] = {
 	[HAL_CE_SRC] = {
 		.start_ring_id = HAL_SRNG_RING_ID_CE0_SRC,
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.h b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.h
index ad90c89a09ef..889a7c5e3e48 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.h
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hal_qcn9575.h
@@ -8,6 +8,7 @@
 
 #include "../hal.h"
 #include "hal.h"
+#include "hal_rx_desc.h"
 
 /*
  * Each DSCP-to-TID mapping table maps all 64 DSCP values (0-63) to a
@@ -29,4 +30,9 @@ extern const struct hal_ops hal_qcn9575_ops;
 extern const struct ath12k_hw_regs qcn9575_regs;
 extern const struct ath12k_hw_hal_params qcn9575_hal_params;
 
+u32 ath12k_wifi8_hal_rx_desc_get_mpdu_start_offset_qcn9575(void);
+u32 ath12k_wifi8_hal_rx_desc_get_msdu_end_offset_qcn9575(void);
+u16 ath12k_wifi8_hal_rx_mpdu_start_wmask_get_qcn9575(void);
+u32 ath12k_wifi8_hal_rx_msdu_end_wmask_get_qcn9575(void);
+
 #endif /* ATH12K_WIFI8_HAL_QCN9575_H */
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/hw.c b/drivers/net/wireless/ath/ath12k/wifi8/hw.c
index 8c683c6a1e9c..77506ad3cc24 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/hw.c
@@ -16,6 +16,7 @@
 #include "../mhi.h"
 #include "../testmode.h"
 #include "ce.h"
+#include "dp_rx.h"
 #include "hal.h"
 #include "hw.h"
 #include "mhi.h"
@@ -55,6 +56,7 @@ static const struct ath12k_hw_ops qcn9575_ops = {
 	.mac_id_to_pdev_id = ath12k_wifi8_hw_mac_id_to_pdev_id_qcn9575,
 	.mac_id_to_srng_id = ath12k_wifi8_hw_mac_id_to_srng_id_qcn9575,
 	.get_ring_selector = ath12k_wifi8_hw_get_ring_selector_qcn9575,
+	.rxdma_ring_sel_config = ath12k_wifi8_dp_rxdma_ring_sel_config_qcn9575,
 };
 
 static const struct ath12k_hw_params ath12k_wifi8_hw_params[] = {
@@ -106,7 +108,7 @@ static const struct ath12k_hw_params ath12k_wifi8_hw_params[] = {
 		.supports_shadow_regs = false,
 
 		.num_tcl_banks = 0,
-		.max_tx_ring = 0,
+		.max_tx_ring = 4,
 
 		.mhi_config = &ath12k_wifi8_mhi_config_qcn9575,
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi8/pci.c b/drivers/net/wireless/ath/ath12k/wifi8/pci.c
index 44335b66f65c..87d17f9384ae 100644
--- a/drivers/net/wireless/ath/ath12k/wifi8/pci.c
+++ b/drivers/net/wireless/ath/ath12k/wifi8/pci.c
@@ -10,6 +10,7 @@
 #include "../hif.h"
 #include "../mhi.h"
 #include "../pci.h"
+#include "core.h"
 #include "hal.h"
 #include "hw.h"
 #include "mhi.h"
@@ -83,6 +84,8 @@ static struct ath12k_pci_driver ath12k_wifi8_pci_driver = {
 	.id_table = ath12k_wifi8_pci_id_table,
 	.ops.probe = ath12k_wifi8_pci_probe,
 	.reg_base = &ath12k_wifi8_reg_base,
+	.ops.arch_init = ath12k_wifi8_arch_init,
+	.ops.arch_deinit = ath12k_wifi8_arch_deinit,
 };
 
 int ath12k_wifi8_pci_init(void)

