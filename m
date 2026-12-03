Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD02D606A32C
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 04:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hA7LcIBE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYZXoMVD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EZKYgf50
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Os+tmITVb5ZuoyxBj90+J8IeSkEzSasRnK4OgyP4KHo=; b=hA7LcIBEtVr4MFxdabteQlqHKy
	DVg+Gxpm0TjZIPi0cCOt+MxPvFeueFYqkplO7QfxX1BrOPz23VlKONJtgeZq2ckHHeEL2p2UMRhLB
	UViWpsy3Y63NbXKQDxvXJJZiAyyhzsg4HJKL6BNj5idUPX/sduy0XFfaLd1cFkGFvElNGeM/WW/2c
	Nspi6vr690Tpe8gZE4hbcMaHsDYj6eLmGDS58vN3DJ/OS4WpvpEJKxhH2DrhI2Q1RW36ro3uyBiAK
	Tn6lka5+lOHWOpgR/bUTTQILyUjo0b8ckIQfK2efW7MCZ/hPv+Sv7U/yKBEPT+LcaeP8CG7+69VIO
	KYsnQahg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZI-0000000DVmA-3X6Q;
	Thu, 03 Dec 2026 04:37:16 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZG-0000000DVlU-0cDs
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 04:37:15 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336Jku098622
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 04:37:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Os+tmITVb5ZuoyxBj90+J8IeSkEzSasRnK4
	OgyP4KHo=; b=ZYZXoMVD4iH941WAkSobWqK2zQWpziLiZ1f/z3jV1o5h20J/DND
	kieJQHwJFoq+c8ePeZBDFGuXtVBUWyQq00Umm9ol2NJKrvne1kpA0AjaCoAgtpNW
	8t4eNUuCSoBt7Wdt6oRa66M/RUyZ6vNFehXWTY0lw6uyvvATUsmmGHmQKcWMN/YJ
	J3++kE7MXUVFq4X5UNqVbb6+h0+PQwvBRGtvI9z+TPT0HT0GZ6GSwvyKsOixuJK3
	DEulp455ubkwCgjAU2ETXZDTa4jANo+RJ+xeosYzZDZQrKKZvCsCqD+iubsx+Kr7
	ShlYq3LhLo1crCm+r3ShkUdjMg1ZRXmkjeA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdrkpg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 04:37:12 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5b37993ecso10352331c88.0
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 20:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272631; x=1796877431; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Os+tmITVb5ZuoyxBj90+J8IeSkEzSasRnK4OgyP4KHo=;
        b=EZKYgf50iPMr3QFCJN7SHiJlcvQU5RFewQHagXe3SkK7lX+Td4InjP9u5cotZIwvUk
         i+94AJJh1Wb8YxxgmXfcTQvvEVA3WA9/ovTjdLvqjKtmQRa5WYOz0PonKfAprCsNxo50
         rIR8ShnYRZ1Hjyc6zXj/FHSYyTOQUfjWYDXpnrpwdm5P910EZMQwtUBnEhW7Jb4sc49U
         ZCubcecRbdk0RgWvT65GfWRQBqPfX72tOsyyEF4b+g4S9uLiHwuBNWm6kUYahtlXntwC
         24rA81rC4+34n/b0TDDz10w47rUGDY6Qnd+1XXK7yAmKQom/HMrtFTKxPvA+AtbjdogT
         hijw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272631; x=1796877431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Os+tmITVb5ZuoyxBj90+J8IeSkEzSasRnK4OgyP4KHo=;
        b=0GHaalcOH6oIJiC7AjdwgtYhX1zv5RPHlTetaDCJrgELTWtZf8SlAJGO18nJnVehDi
         3FO7LGdWIEMRo8oVBFLSKBHondiq5FmeE0oOuqKs4Tbzj3kY2UrVgJRgfcSjO2Ae5JQa
         icKfow9FWaM15qTsKqGK8qDynHUz/7nYqULvp29MVCt8DvMFgIzMiwCHdn/8H6uNFP7W
         G4iKFPehfAzPweYUPcMXPiIUC4i6uni2/WqQxC0m9E7bz6Z/JMmMLxZMNJAuMwMfWYma
         LLIq4xhSZwuvIGRcvY2avBTC3ddp2uazfZoR1mFPqqOPeh9Jxn2NrDjYyLo5yZRq2s6g
         rHqw==
X-Gm-Message-State: APuU4Z8d0yM+sGzg4n8pFI6M5Px0t0HeEEMp0Rh27G/yXY0PkBlteXs6
	of0aZZnj83vitn5P/h/HA+9p3Ps/b4UGMvu5TNnH1FFKRe1um03iDgwlELpb017uvP1gGi/SMDw
	GMKMakcl/bpQWDvafmVxkblw1c0aIe2yyAgAlRUtnpQgOjJBOGKfEy0TbfifowZqTGqOjVf+z
X-Gm-Gg: AZFdTZfwbP6thhoNy7z2L7DIKX4kJvHbuC/K5jcnn7NjXLqypmPkYJ8HDeZu87QtbHx
	U4dKuv5aGCvi+Z7H7LB3NyCVc4LASQijVh7HSM9Y6YZF/4Xa8ctvayAIBratcJjltxsWe3NKoLP
	uhC7RWRGWTiNnRzoPHGQtobNIDcAHxHHDafVCgu4YlLljtuDBQI/uu3lWWkZZM/8syV0C3OSaeh
	ZMu6sQlM/Lo4a+WOAuRw8chH4DW0xkOnNqn7QdwjutzeF1potnt55YkS1mntNHlE/+i9L4VhMpx
	U1QigKbz6l5A4szcN2Jbh/+WjVBCO/tlbG9/P5kmKzWg59qKFlgg5oIYnob76Xh+jd6TkVm5yIj
	XjzeAxpgFHanWGqTC2AJqKzz8pU1drdVt4vtLPNM9uIp89u8ot69JQInlxAyTM7V8iYwPb83Ti8
	lbwofDkBWZSXiIaZhf5cmKgNlEEwhS+L6Nss2hv07YLxTK+v34RTtZC/Jdj8jwzCDRInR6jnR9X
	XkoXSY=
X-Received: by 2002:a05:7300:ce11:b0:381:a037:b060 with SMTP id 5a478bee46e88-3856e63b3dfmr43467110eec.9.1796272630775;
        Wed, 02 Dec 2026 20:37:10 -0800 (PST)
X-Received: by 2002:a05:7300:ce11:b0:381:a037:b060 with SMTP id 5a478bee46e88-3856e63b3dfmr43467093eec.9.1796272630233;
        Wed, 02 Dec 2026 20:37:10 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:09 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 00/10] wifi: ath12k: Prepare ath12k driver for Wi-Fi 8 Control path Changes
Date: Thu,  3 Dec 2026 10:06:55 +0530
Message-Id: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: weF6jWl6YKTN-xNZ9wymoKX43rKXxwq5
X-Proofpoint-GUID: weF6jWl6YKTN-xNZ9wymoKX43rKXxwq5
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b10f1f8 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=WChZmFRhkEACdj0NmxYA:9
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX7Md3r4TEdgEQ
 zrT5Xc+hn34xJdvMP8aZ0GZks4uvhp47x+1xAAgPWsLWiH1Y1mpwzIWzFsxBcs5ZbU1ojGmdtvF
 C902642BidpdGKhv2Wy+K2RXlwcfxmQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfXyv1SksPduc1k
 mOpNx+8bywL/sxkmQnrJtGl5oHO1kb5n2JBq2WgfSO3HLcIQgt8VwCPPmGzVSA+jlVLDpXrXB3h
 r+YfGQPP6fR94xh8mdOoKfCPakqneMpAT2t+we8+gRDFcKV1ts9ViYQeiDXNVnSj4dREbR5Bp4k
 XwpJt+sNBivHJKE/rCAHf6wg+3ggUgLq9J46FbXzVYkwurlse5RNi7h0qmzAMTzToqeEzj8zEqA
 GESWPpgS9i3t+41nvJB94izMuvsJH8yP4AILHje4rTNeTFJ7jNIqW8gdUI8z4C6Bg8DaICaE6Zj
 ndL8xnjrjYBC0JFbHfftZFf8pPhEeO3Djt8Diw5o7vv71bsgrtUxFcElW0jL9Pi6aVJ437J9Kz0
 T6HoJX+ZK2dqBnQ/YB1Ukd58iWYNQZoYzr0xT+oveyUb5gycqlhGngRWifTXqKscNlBveVC4S5A
 OkoWIzuddfhTc7GPNDA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_203714_331155_D6EBB3CF 
X-CRM114-Status: GOOD (  15.57  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series introduces the Wi-Fi 8 (QCN9575) control path peer management
and association support in the ath12k driver. Wi-Fi 8 firmware introduces
several architectural changes compared to Wi-Fi 7 that require corresponding
driver updates:

 - Peer lifecycle management is now architecture-specific: Wi-Fi 8 requires
   its own peer create/delete path while Wi-Fi 7 continues to use the
   existing common path. Peer operations are routed through arch callbacks
   so each generation can provide its own implementation without modifying
   the shared path.

 - Peer ID assignment shifts from firmware-assigned to host-managed: Wi-Fi 8
   uses a unified global peer ID space (sw_peer_id / hw_peer_id) allocated
   by the host before WMI peer create, eliminating the HTT peer-map event
   wait that Wi-Fi 7 relies on. A global_peer_id_supported flag on ath12k_dp
   distinguishes the two models. QCN9575 does not support peer unmap event as
   well, the corresponding link peer deletion will be handled in later series.

 - Peer create confirmation now comes via a new WMI PEER_CREATE_CONF event
   instead of the HTT peer-map event. A per-architecture map_event_required
   hw_param gates which confirmation path is used.

 - Multi-device group coordination requires CUMAC (Central UMAC) configuration.
   The driver selects one device as CUMAC via WMI_PDEV_SET_CUMAC_DEVICE_CMDID
   during hardware group initialisation, gated on
   WMI_TLV_SERVICE_PDEV_SET_CUMAC_DEVICE_CMD_SUPPORT.

 - Maximum NSS capabilities are now advertised by firmware via a new
   WMI_MAC_PHY_CAPABILITIES_EXT2 TLV, allowing hardware chain count and
   firmware NSS limits to differ (e.g. QCN9575 5x5 hardware with 4-stream
   firmware limit).

 - AP self peer authorisation is now required explicitly by Wi-Fi 8 firmware
   before traffic can flow. The driver authorises the self peer during vdev
   bringup; this is a no-op on Wi-Fi 7 (confirmed with firmware team).

 - Management frame flow queues (MSDUQ, MPDUQ) and HOL queue parameters must
   be programmed by the host via new TLVs in WMI_PEER_ASSOC_CMDID. Four new
   arch ops (peer_assoc, link_peer_assoc, get_peer_mgmt_flowq, get_peer_holq)
   allow the architecture-specific datapath to participate in peer association.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Madhavan Ganesan (1):
  wifi: ath12k: Refactor NSS handling to support firmware-advertised
    capabilities

Ramya Gnanasekar (6):
  wifi: ath12k: Refactor peer handling for Wi-Fi 8
  wifi: ath12k: Introduce ml_ready flag for ML peer ID registration
    tracking
  wifi: ath12k: Prepare WMI to pass peer id and STA id for Wi-Fi 8
  wifi: ath12k: Authorize AP self peer and use correct peer auth mode
  wifi: ath12k: Add WMI peer assoc queue parameter support for Wi-Fi 8
  wifi: ath12k: Add dp peer assoc arch ops and mac integration

Sriram R (3):
  wifi: ath12k: update peer index translation and ML peer ID allocation
  wifi: ath12k: Add peer create confirmation event support
  wifi: ath12k: Add CUMAC device configuration command support

 drivers/net/wireless/ath/ath12k/core.c        |  72 +++
 drivers/net/wireless/ath/ath12k/core.h        |  11 +-
 drivers/net/wireless/ath/ath12k/dp.h          |  92 ++++
 drivers/net/wireless/ath/ath12k/dp_cmn.h      |   6 +
 drivers/net/wireless/ath/ath12k/dp_peer.c     | 171 +++----
 drivers/net/wireless/ath/ath12k/dp_peer.h     |  39 +-
 drivers/net/wireless/ath/ath12k/hw.h          |   1 +
 drivers/net/wireless/ath/ath12k/mac.c         | 309 +++++++++++--
 drivers/net/wireless/ath/ath12k/peer.c        |  65 ++-
 drivers/net/wireless/ath/ath12k/peer.h        |   2 +-
 .../net/wireless/ath/ath12k/wifi7/Makefile    |   3 +-
 drivers/net/wireless/ath/ath12k/wifi7/dp.c    |   4 +
 .../net/wireless/ath/ath12k/wifi7/dp_peer.c   |  98 ++++
 .../net/wireless/ath/ath12k/wifi7/dp_peer.h   |  18 +
 drivers/net/wireless/ath/ath12k/wifi7/hw.c    |   7 +
 drivers/net/wireless/ath/ath12k/wmi.c         | 433 ++++++++++++++++--
 drivers/net/wireless/ath/ath12k/wmi.h         | 157 +++++++
 17 files changed, 1270 insertions(+), 218 deletions(-)
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.c
 create mode 100644 drivers/net/wireless/ath/ath12k/wifi7/dp_peer.h

base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
--
2.34.1


