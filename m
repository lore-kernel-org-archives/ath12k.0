Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814D1606A332
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 07:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KpczYJNg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=NXnCugRh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2fRMLuu;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SeOejp15
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gnS69Thds2zbeafk7j3IXNjGjazPPBdJpuWvjeVAPgc=; b=KpczYJNgzaIe/H
	Q+Ev4Hn6T5cOQCtG0PlBO5Evn8LhxGup+6gAI/Lncq4AI7Rk1U7SxCrF5mBTNqPc5bSea8t0f7H8f
	kAjcHSuaq79ylj70vQUUEve9MrymVo6ee3QFNZFCK9ubhFkAW1gf8k7cmUzqLLmqB20syHU7nhmr6
	cNonqzcl9PjcbEOVGLOFqbM5NIgGm9q6VCKelljwijy1Gqd4dcE7S2FBF7jYtLzdkSfaXykahuVU6
	qjoZcsRTtonu5aJA+y2SvZAQT/+oOS9qdAJd0MBYYtdB8jCsNZ6dip6CcLbdKRwxoZFOjPxJaSl7C
	H35iDUyAmrPMdfHc+JkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfFI-0000000Ab3L-0rjc;
	Wed, 02 Dec 2026 07:59:20 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfFG-0000000Ab0p-3hJc
	for ath12k@bombadil.infradead.org;
	Wed, 02 Dec 2026 07:59:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=gnS69Thds2zbeafk7j3IXNjGjazPPBdJpuWvjeVAPgc=; b=NXnCugRhh30q21b1dgU4izCCeY
	eNwIrSKlgUMnGRoAv70kU16lGGjcSzz5USUN2ZXXO0WqgzJYAMGDslJSTsEfWxabV8qUdGZX2Edp8
	XhOMr8SCySLbm/woYbjAZd+3A/Mwa6MzJjfWRVMe35dVLOfhq79bN+suSJCovJRgwLqx+SUq90TLx
	rRz8Nxh/bUkj1lXl7cm/L+p8jd3qknHfdUF4P8/KC4LHz+v6ALYEa/0ExU0frM743Zt1+ClZlvPAh
	+q/MSypFWHoSN9KOfJGo9/OGrAuMexXqgPivxj4bjEqpunFnh7jZMtwuPL9QVCqg+57Y6SkcklGNu
	yxnNceEQ==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfFC-0000000BxZn-1voV
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 07:59:16 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJ0j672432
	for <ath12k@lists.infradead.org>; Wed, 2 Dec 2026 07:59:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gnS69Thds2z
	beafk7j3IXNjGjazPPBdJpuWvjeVAPgc=; b=T2fRMLuu66QcxfiA6ztgrheyS39
	k+tKI9TbAHW3IDyLJI/ce+inTxtVJOPdLzadi2UKTUVBLTlJNX4Y6Bat6PhRXX2d
	MjqjSbuFLbezOQVDXSpxKCb7RpygAEcAFkNx96aOdmsRCsqutqxKbyZ8ym26X5iP
	f70MQ1zf4H6XJE/WoRt2QIwLHrR1d6AgILdYjB8KhGhGSdWbhN32VoBmDIWl5F9w
	E4ba6eSvpuqlvtzFsKuTGI7vTjlBPDOZm3a5CJIZrZBPSadkNqC8R9ZFd2nIAuP2
	8+UAk9ilBcK8yCpw207t3hMidL5Z7CV7MHgchAeaQfNLv/gdI5V5RgpQq8g==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2ejb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 07:59:12 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd77f53db5so6373876a12.2
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 23:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198352; x=1796803152; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnS69Thds2zbeafk7j3IXNjGjazPPBdJpuWvjeVAPgc=;
        b=SeOejp15Rx5pEbvYDIrZBQiiwTeCA9l4G8kh/F1fqrpSBq/tKUL/+q2Ls3pbbFacQw
         8T4qs/SbHgud2ewMFuVJarlz0pF8zs8HGso/QHD3o82U1PqesExL9nNvfSJXYgsiwn22
         bHhuiptA4QSHkBB+Ir9DEjp3gvSVAbY4zRhOyHSnAwhp6gSVBanCoWMvkm0eD2p2uLzx
         T8eZYd1MiL5SxokHPHQEqyqTmcoLYoLDt5JMQvUNRaDqYqSKE8qG+cD3luhjZf5RldlI
         s19GFqbCj+KDDlTDFMep5caijEIvdTON+KROg0DOWstF+lJt1V0dIZd0cP7brVfTdyp9
         mzcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198352; x=1796803152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnS69Thds2zbeafk7j3IXNjGjazPPBdJpuWvjeVAPgc=;
        b=SS4ctb2LYYkq8X9ozGWJbDuk3GprBZIuVHGJIf0SrFRWE5gF4gX/s48JnbH4vfADCB
         fUblLTespPBk1dv22YBw2nBwO1PWWSrCka3hy/GsB+GKqlu5FYmMdNJ/X8FJNOu8y2Pt
         0CCqgF0MIl1jEcDtHbl1FvX0nsyrL4Z5wSw6XdMgMxozO3b4hhVHlYKdR7i8A4sh/jw4
         flXbf224dMmdvbR0QVAgAiURqOu3TYJ1ifPregK3r2vMiFuqpuUfESCP6ffG4QFbRxUG
         xFl8HKJno2GFn2jQmo8gMqcFq9RFbb0pSgzr5xKF7ZKQkptYo5OdT96pjlEn3A77cX9y
         VEBA==
X-Gm-Message-State: APuU4Z+vw6M9HicF2Tyvq9xLSu8uxTVTGcZuB87q0Coy0Ff145MuyKnL
	L3/JMXeJQmIMT2h/jYa09GiMwVnyy+5MYg48mVgRj5eOmMjXPOBgKe+f7HJI6uJZrgNzTsQM6un
	dMHCYZz88dC6wNy9Oztd45eFLXDwUN8S7+6YZFXbUY5oy9aRyzAuOT7FoIoWW/U31
X-Gm-Gg: AZFdTZdP/nqAw3RQHOgPHJGwOh3f/s87w7wS32ltYbZam6bNh0mEmXtIt0KxqDZAid+
	KLNJegajVrdKQqxa6mfWlMfIrYVExDH8nKevqAxsn2OPd11s11rYVk8uXsb7VHudFN1lwuJojlN
	Nb/Q/ITfYwtjITg61yR5I6+ibD83VzUnC59Q2xOWMvKlQxTtM5jSEl/yoQcCKnADkNzEqJon36c
	zsSnyOIJDsjodcVXftwjqrzZwgy8FZls2v1lm3N3Frw7iyaI7hjZ6Mbv2FeqNvO0zGO56Ae5l2v
	Par5Vs9LAtS9hJP3ZjJ3LcYahCY+RYfJh5lCFQc9LTWpZ4pvrePrCJCqp1Jg09qCr9CVDkAqp/9
	JlpSZFT5/YGh9ZSR83my0jYlU4tX4r4pyDlE2ITyZTCMFlZy15DJIZQbZ6dV5mmyChlLLrkilxh
	lJN520Z3Fc3RP+hi85AOHVPg787MuzSjI=
X-Received: by 2002:a05:6a20:b828:b0:410:cd70:188d with SMTP id adf61e73a8af0-410cd7019b5mr5272818637.40.1796198351736;
        Tue, 01 Dec 2026 23:59:11 -0800 (PST)
X-Received: by 2002:a05:6a20:b828:b0:410:cd70:188d with SMTP id adf61e73a8af0-410cd7019b5mr5272800637.40.1796198351198;
        Tue, 01 Dec 2026 23:59:11 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:10 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 5/7] wifi: ath12k: restart STA link vdev on chanctx assign if channel changed
Date: Wed,  2 Dec 2026 15:58:52 +0800
Message-Id: <20261202075854.709417-6-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
References: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX2gcZ1TIKDt4m
 ksxIPiseoPR07Uw/u+Yo/xda94mOgFVCsa7U1ul1MwSbZD0dtJOilopqT07YiU7fnBUSwhppUg1
 NwYKQFyiy/sgyDvwm9akvTcMR+r+OjQ=
X-Proofpoint-ORIG-GUID: Dc2rOlfMmph-4uYOS_ZWOXti81F6H-No
X-Proofpoint-GUID: Dc2rOlfMmph-4uYOS_ZWOXti81F6H-No
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX1CowsmgPY6+/
 CZPb3U9PKUKvYJ/0QNuDUK2QVFD5xC6hv4kw91jaRLHlH3d9dZAa3kxkdBC/bUzHXowAXM2AUZ9
 qfeJxs2286JxDdfopbzKQlLPhwnc94QJQRo4HtdO++V7wDjtXtENmkcRgzajHaH4hs9ljHGJK92
 xyRJD2gR8j6W369jdDeisFNU2O8+GJDIjVjH80E5AAXabqcdCyeHshXaSGykQ51eysbs2S3GosS
 eRvXkCsH7qEW1uFLtCCvev2P44x4X8bVxg9HzDEW/BAUVJLXNNiTXS4GpW0HbKxocQkeRbcnlvD
 9QvwfJzFVDyedK1fxXtFfvIUcK+PccF+3GIQo08bcJ9VJVbXuAdoWZBDce71DgXmI7oGFrf3wJe
 lZzl8ORjHM+CVdWeU0lECW5iavhoe7TQfS8sUHo72z7vSw3jNa+f2WwXVuqmCfH18prJMDb6CM/
 8q8m4SKVdAaoycESVvQ==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fcfd0 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=XL2xf8-uihB83E6xwaYA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_075914_811726_E3F60779 
X-CRM114-Status: GOOD (  28.35  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When mac80211 changes the active links on an MLO STA interface it calls
assign_vif_chanctx() and unassign_vif_chanctx() on the affected links.
A deactivated link has its channel context released, and a link that is
activated again gets one assigned.

Currently unassign_vif_chanctx() does not stop the vdev of a STA link,
but it still clears is_started. The vdev and the BSS peer therefore stay
in firmware while the driver believes the vdev is not started. When the
link gets a chanctx again, assign_vif_chanctx() starts a vdev that is
already running in firmware and counts it twice in num_started_vdevs.

Fix this by not clearing is_started for a STA vdev in
unassign_vif_chanctx(), so the driver state matches the firmware state
and the vdev and the BSS peer stay in firmware across an active links
change. Only non-STA vdevs, which are stopped there, clear is_started.
A STA vdev may already have been stopped, with is_started cleared, by
station removal, so the is_started check at entry is limited to non-STA
vdev types.

As a result, assign_vif_chanctx() can see a STA vdev that is still
started. Compare the new channel with the one the vdev was started on,
recorded in started_chandef:

 - Same channel: nothing to do, the vdev is already running on it.
 - Channel changed: restart the vdev on the new chanctx (vdev restart if
   it is up, otherwise stop and start), the same way
   switch_vif_chanctx() does.

A started vdev of any other type still hits WARN_ON() and returns
-EBUSY as before.

Since unassign_vif_chanctx() no longer clears is_started for a STA vdev,
clear it in ath12k_mac_station_remove(), where the STA vdev is actually
stopped, but only if the stop succeeded. Otherwise is_started stays set
after a disconnect although the vdev is stopped in firmware, and on
targets using vdev_start_delay (WCN7850, QCC2072)
ath12k_mac_station_add() skips ath12k_start_vdev_delay() on reconnect,
so the vdev is never started.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.h |  5 +++
 drivers/net/wireless/ath/ath12k/mac.c  | 47 +++++++++++++++++++++++---
 2 files changed, 47 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 3a92a4b03359..7c7057468916 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -331,6 +331,11 @@ struct ath12k_link_vif {
 	bool is_created;
 	bool is_started;
 	bool is_up;
+	/*
+	 * Channel the vdev was last started on. Used to tell whether a
+	 * still started vdev needs a restart when it gets a chanctx again.
+	 */
+	struct cfg80211_chan_def started_chandef;
 	u8 bssid[ETH_ALEN];
 	struct cfg80211_bitrate_mask bitrate_mask;
 	struct delayed_work connection_loss_work;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 4478a7ac5253..e3189aa96c95 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7185,6 +7185,13 @@ static int ath12k_mac_station_remove(struct ath12k *ar,
 		if (ret)
 			ath12k_warn(ar->ab, "failed to stop vdev %i: %d\n",
 				    arvif->vdev_id, ret);
+		else
+			/*
+			 * vdev is stopped in firmware now; clear the flag so
+			 * ath12k_mac_station_add() starts it again on reconnect
+			 * (vdev_start_delay targets).
+			 */
+			arvif->is_started = false;
 	}
 
 	if (sta->mlo)
@@ -11556,6 +11563,7 @@ ath12k_mac_vdev_start_restart(struct ath12k_link_vif *arvif,
 	}
 
 	ar->num_started_vdevs++;
+	arvif->started_chandef = *chandef;
 	ath12k_dbg(ab, ATH12K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
 		   ahvif->vif->addr, arvif->vdev_id);
 
@@ -12462,9 +12470,32 @@ ath12k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
 		goto out;
 	}
 
-	if (WARN_ON(arvif->is_started)) {
-		ret = -EBUSY;
-		goto out;
+	if (arvif->is_started) {
+		if (WARN_ON(ahvif->vdev_type != WMI_VDEV_TYPE_STA)) {
+			ret = -EBUSY;
+			goto out;
+		}
+
+		if (cfg80211_chandef_identical(&arvif->started_chandef, &ctx->def)) {
+			ath12k_dbg(ab, ATH12K_DBG_MAC,
+				   "vdev %d still started on same channel, skip restart\n",
+				   arvif->vdev_id);
+			return 0;
+		}
+
+		if (arvif->is_up) {
+			ret = ath12k_mac_vdev_restart(arvif, ctx);
+		} else {
+			ret = ath12k_mac_vdev_stop(arvif);
+			if (!ret)
+				ret = ath12k_mac_vdev_start(arvif, ctx);
+		}
+
+		if (ret)
+			ath12k_warn(ab, "failed to restart vdev %i addr %pM on freq %d: %d\n",
+				    arvif->vdev_id, vif->addr,
+				    ctx->def.chan->center_freq, ret);
+		return ret;
 	}
 
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
@@ -12529,7 +12560,7 @@ ath12k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		   "mac chanctx unassign ptr %p vdev_id %i\n",
 		   ctx, arvif->vdev_id);
 
-	WARN_ON(!arvif->is_started);
+	WARN_ON(ahvif->vdev_type != WMI_VDEV_TYPE_STA && !arvif->is_started);
 
 	if (ahvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
 		ret = ath12k_mac_monitor_stop(ar);
@@ -12546,8 +12577,14 @@ ath12k_mac_op_unassign_vif_chanctx(struct ieee80211_hw *hw,
 		if (ret)
 			ath12k_warn(ab, "failed to stop vdev %i: %d\n",
 				    arvif->vdev_id, ret);
+		arvif->is_started = false;
 	}
-	arvif->is_started = false;
+
+	/*
+	 * is_started is intentionally not cleared for a STA vdev: it is not
+	 * stopped here, so the flag has to keep matching the firmware state.
+	 * assign_vif_chanctx() restarts it if the channel changed.
+	 */
 
 	if (test_bit(WMI_TLV_SERVICE_11D_OFFLOAD, ab->wmi_ab.svc_map) &&
 	    ahvif->vdev_type == WMI_VDEV_TYPE_STA &&
-- 
2.34.1


