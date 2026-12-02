Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF45606A685
	for <ath12k@archiver.kernel.org>; Wed,  2 Dec 2026 07:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BM6N10hb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Pcc2yD4Z;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTGo6iOw;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GIvkxNOe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Xd0PPOTv6NW8c0NTz4vrsu7c52kFfK4QOH5G5aWMoJk=; b=BM6N10hbP2/l/1
	JQDYW4k30RaNRl9bplpNOsr6+KdMZMePBickzYpRoi924sxVln+po+vjf8F4BWGmDbnY264F162U0
	lOWP7bAmXbNHQZeFWZnyBOWtUXtWDHsHFkFrILlz4q/MPZn7o+eNQotKw8T00AfPAcVEs5XnqmzUd
	RW16r21JzRKVxdyEXM8MUaAV/5EdSdNPHfFMQcCtVUd8IWHPYeZZAi4LCAluiAswiPhfood6etyF5
	60QuInd5vQqghk8PbjkZeSTAaKOJ1fmh1QPqbKZ5IesCYH/CUIJUwYU7mr2yaBNKz6Nw9CAQrOYpa
	5I05G9DTgDQMGoyPAgKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfFD-0000000Aayd-0CJY;
	Wed, 02 Dec 2026 07:59:15 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfFB-0000000AawU-36Xo
	for ath12k@bombadil.infradead.org;
	Wed, 02 Dec 2026 07:59:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Xd0PPOTv6NW8c0NTz4vrsu7c52kFfK4QOH5G5aWMoJk=; b=Pcc2yD4ZvK+mBmRKzwCSLSvfKT
	69Xqifu8b99WLFwNZEdKw78DfgXXzH6Qa43/GC2dLg+vdDWoXghCiFysGH9jNP7LZfDvrEP2y1k0L
	9sZoSHe8fwfObF03eebwqV091uL96D4vvjhHp7ihHPjApYucr+CrGzidN+oswD2lmOGgUh5czjkN9
	cz75sIf8Fjz7xugHS8cIBeMHpO4KvTeFGGxeuSRIOSMUMAk+4XXrqn4fXbQPK+5DnWTnr7MKrz9bY
	sJdRZfjaPKSUJ11RyYh7+i38vCciz0lfh778wF1T3GatDqvTv6X/tq0W+P7XNirpJSfjI7Nq+X1ah
	WpZjMJaA==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfF7-0000000BxZ0-1o5L
	for ath12k@lists.infradead.org;
	Wed, 02 Dec 2026 07:59:11 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pBoI3684826
	for <ath12k@lists.infradead.org>; Wed, 2 Dec 2026 07:59:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Xd0PPOTv6NW
	8c0NTz4vrsu7c52kFfK4QOH5G5aWMoJk=; b=JTGo6iOwq3p3aB3+e9ffF6DUdSv
	ImuPGCezxE8AnWvqAoPnmIU9oiDeNr/NV+4aV1A4LFv5l8wNeEIbdhmBhQrbLEPi
	HHDCeVZOAY+z3gQRk/aXif22pH1hNT8ApGmqF7DBjsYhwk9ekG4Py5NLI784WQ58
	dR7IO27nGh6xPJfvScOaqZpe6CuWcyLUA9k9O04nT323MvVW+3qt6bUMP7TfhkPx
	IHA8RXKTyxTKesIfiiDl0Au9l31WzTW5yiqEc2GrVjptAkF9F5/dYWZT9WdVABWE
	o+WbzQdINS57Hw8woH+V3DGQZZmf21jdnPyJQkyUMF1NQZQhT1UawJBdkiQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1af5t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 07:59:05 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8d3a6306dadso3468685b3a.3
        for <ath12k@lists.infradead.org>; Tue, 01 Dec 2026 23:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796198345; x=1796803145; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xd0PPOTv6NW8c0NTz4vrsu7c52kFfK4QOH5G5aWMoJk=;
        b=GIvkxNOe6kyS9/1MJE5sUDvi3/8WxLx0ETZhxr9IVzoWz1hkWOaypgQ2xU5QlvXzVM
         IwF/+HJX3Hpg7Yg17lSesnvcmIa50k0RT/9h/PWuL6bMdFCZqQvWnpmoYpNd1CnhKUjH
         f1QgacsOlesA9PCQAV+16ZPQUL68kjAjiMBeGTJ5usADtf+Frg0ALWAJ3EnLrNM3CYKG
         +KR1+64b2pxAkGAJqT0poL4zNf2Zz25jffKMlijscj8c4b4yVqoUMamIro6+tbO5UxJC
         A4n58TnTqg8kKT/GZuFEBai3dPvq0cl+aPjtopes5+GYji4Si13vjL7ah7/1yhn5BDVM
         QLeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198345; x=1796803145;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xd0PPOTv6NW8c0NTz4vrsu7c52kFfK4QOH5G5aWMoJk=;
        b=iWobkSyIa8njRTJcG5JgXK5PFFTxGyIQhgCrDm1UhZA/8xYk7ZNi0Mwyd1O7fwTpjZ
         XUkOo4uISywwT38A2USPr7Hc35pwmM9jYLWvqfj9AooC8oK8Z2CHKkk/RGcRgl7cpNhn
         OKLpxXPEXBt1VnOV169Wp1IEj3VcU4BiyJGJ24zdh+7vt/jHQX1OLytMTGlVDzG2cRcc
         AOngqytCQv3p9JO/h1qoS6s+RnOIECcbYWF1eW+rln7Xb5ZL9bJqtPazlgA+4sQi+alS
         mXpFbSTaKnooK1mvs2RkqUsiJlXkVZDsjZu5K7WhVURVD327JkxoaywS+JjK6zlLgDu/
         GLFQ==
X-Gm-Message-State: APuU4Z8YW1lPgSgqlJiKwkDga1qjhI1ivs/uJ7Kq/vpG8Y0KG4RgfpwP
	XopmuxRaCLToDIJ/jP/U+VtVUXQa3SZ16TN2Xo8sh1eJKKLUVWfcyHDHK76rkZS+DUp/Rbqbwqb
	9rwjGuI+f4IKVaKL6MFrj6eSol12FzbF4d5sTzWOClGUPaa92Ratko0yvbl91vPkS
X-Gm-Gg: AZFdTZfi56XFZGyIQWCk3GDdY7BSC/MfRD19HzI+HsLyk3s9VpP+Ciz12r1EEMzHLYm
	teDLvZcxKRLMXMyidqXI5GzeQCQhoLd3LVCjqhMBtUjnG8gJLIo+foeSvoSbfmFMwJ6kU/Jr+v2
	rjZdHqbxgfv6UiNJElbXy0FNB8Zznwv/qS20ZIMgtdE0EG4rRZsZbzRCLsuvAP/QuTW+xvGSfkC
	19tEeQ3E7viXKf0pwCq77+Zv5sFOeVIo8GVCSFCVPoR92WEwdDukCRatukRrVC3dFO/u6uSp+ab
	z2Q2XEVKfJIybzacdP6c6R2X6Iiz0QfC3PTkliMznc5Cs7wi13p2pN6s6T6v5KgRYnRpGJtTOK5
	tCV3O4Ef23xwW0IFCgExFkSNjTCZWeeASq8YrXaJov9xL2hHOXIxHqb6JW2eUUflpcxgJ1c1jd2
	HCiP9AhYdGXu8UA0ht3sLqP82eI9wqWKs=
X-Received: by 2002:a05:6300:8941:b0:3e1:e757:205e with SMTP id adf61e73a8af0-4014da5ea9dmr43605821637.42.1796198344754;
        Tue, 01 Dec 2026 23:59:04 -0800 (PST)
X-Received: by 2002:a05:6300:8941:b0:3e1:e757:205e with SMTP id adf61e73a8af0-4014da5ea9dmr43605801637.42.1796198344290;
        Tue, 01 Dec 2026 23:59:04 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm15810382a12.26.2026.12.01.23.59.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:59:04 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v3 2/7] wifi: ath12k: send overwrite flags and AP MLD addr in MLO link set active
Date: Wed,  2 Dec 2026 15:58:49 +0800
Message-Id: <20261202075854.709417-3-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
References: <20261202075854.709417-1-miaoqing.pan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: VMThcj-XJPj9nQaPJVr_91aEGO1ilyU-
X-Proofpoint-ORIG-GUID: VMThcj-XJPj9nQaPJVr_91aEGO1ilyU-
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fcfc9 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=2wyP5r7tFOAPNzKROpoA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfXzYPR0XhZ7s43
 kpwq0ONjcJr9dbw1ZgVcGw5kpUU3WRLwtyYu9/Kp8mEA2GDGyVFXa7IjOUIXsdNbJ+IjNwG+xPW
 lT8BvWoAlzKKIs5tJY/P/3GfiKGC+ujOa1+57lfRTOCk8w9JKTyn5303EU+R/FpX4P/45xFl8Tb
 Be2z+nSjAEyh8+ShV7pw+StKzuja+0WEZQIfmAjQ2cMs92kY/vc2In4xvdoG1+63g0n4hudsCMc
 2nCMRp95Kg9vmS0kv+IhZlK9+iD0PAqsME6ZIjgO6UaOfsLdw9imvuCtAKi9PeYDbVCOiBORvSC
 5hQUJbtLZ2b3kiaFZH3S6NdR6dbHPuTD3fQnxi5zBmg8k18dJji3t8gWrq8viwIT3ReVpHvCDkX
 IkETtrII5Fx0u2xA453wbK5Mp6AhpDqFnhlQGOC2X8/sA9+x7NoGHdnoYJrdHCk5ebu6z3o3wTw
 KdRK6yGopbU3YNJUrdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX1OhuMyC/0Ehg
 vPlX6ou+oJh9SKGlniYst1BbJG6hTTj4oeErYWLpFnaK3n08tEv5j/EJXFOCctY8On3D9PfiCQi
 wwujg1LqZ4MZpFpy5Ab55sDGETfYPNU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_075909_857126_C1FBD007 
X-CRM114-Status: GOOD (  19.02  )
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

When CTRL_F_OVERWRITE_FORCE_ACTIVE_BITMAP or
CTRL_F_OVERWRITE_FORCE_INACTIVE_BITMAP is set in ctrl_flags, firmware
replaces the existing force link bitmaps rather than OR-ing the new bitmap
into the accumulated force state. Without these flags, successive commands
accumulate: forcing link A active and then forcing link B active would
leave both links forced simultaneously, making it impossible to clear a
previously forced link. With the overwrite flags, each command atomically
replaces the force bitmap, giving the driver precise control over which
links are active.

Encode the two overwrite flags in WMI_MLO_LINK_SET_ACTIVE_CMDID, and copy
the AP MLD MAC address from the argument into the command. Also fix the
CRTL_F_DYNC_FORCE_LINK_NUM typo.

ath12k_mac_mlo_sta_set_link_active() takes the AP MLD address and sets
both overwrite flags when the mode is FORCE_ACTIVE_INACTIVE. The existing
caller passes NULL and uses INACTIVE_LINK_NUM, so its behavior does not
change.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 10 ++++++++++
 drivers/net/wireless/ath/ath12k/wmi.c | 11 +++++++++--
 drivers/net/wireless/ath/ath12k/wmi.h |  4 +++-
 3 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 51ee44e72abf..0411e8a4e309 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7575,6 +7575,7 @@ static bool ath12k_mac_freqs_on_same_mac(struct ath12k_base *ab,
 static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 					      enum wmi_mlo_link_force_reason reason,
 					      enum wmi_mlo_link_force_mode mode,
+					      const u8 *ap_mld_addr,
 					      u8 *mlo_vdev_id_lst,
 					      u8 num_mlo_vdev,
 					      u8 *mlo_inactive_vdev_lst,
@@ -7587,6 +7588,14 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 	param.reason = reason;
 	param.force_mode = mode;
 
+	if (ap_mld_addr)
+		ether_addr_copy(param.force_cmd.ap_mld_mac_addr, ap_mld_addr);
+
+	if (mode == WMI_MLO_LINK_FORCE_MODE_ACTIVE_INACTIVE) {
+		param.ctrl_flags.overwrite_force_active_bitmap = true;
+		param.ctrl_flags.overwrite_force_inactive_bitmap = true;
+	}
+
 	for (vdev_idx = 0; vdev_idx < num_mlo_vdev; vdev_idx++) {
 		vdev_id = mlo_vdev_id_lst[vdev_idx];
 		entry_idx = vdev_id / 32;
@@ -7685,6 +7694,7 @@ static int ath12k_mac_mlo_sta_update_link_active(struct ath12k_base *ab,
 		mode = WMI_MLO_LINK_FORCE_MODE_INACTIVE_LINK_NUM;
 		reason = WMI_MLO_LINK_FORCE_REASON_NEW_CONNECT;
 		return ath12k_mac_mlo_sta_set_link_active(ab, reason, mode,
+							  NULL,
 							  mlo_vdev_id_lst, num_mlo_vdev,
 							  NULL, 0);
 	}
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index dde7721182af..7e06dbb1e884 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -11832,6 +11832,7 @@ int ath12k_wmi_send_mlo_link_set_active_cmd(struct ath12k_base *ab,
 						 sizeof(*cmd));
 	cmd->force_mode = cpu_to_le32(arg->force_mode);
 	cmd->reason = cpu_to_le32(arg->reason);
+	ether_addr_copy(cmd->ap_mld_mac_addr.addr, arg->force_cmd.ap_mld_mac_addr);
 	ath12k_dbg(ab, ATH12K_DBG_WMI,
 		   "mode %d reason %d num_link_num_param %d num_vdev_bitmap %d inactive %d num_disallow_mode_comb %d",
 		   arg->force_mode, arg->reason, num_link_num_param,
@@ -11844,10 +11845,16 @@ int ath12k_wmi_send_mlo_link_set_active_cmd(struct ath12k_base *ab,
 					 sizeof(*link_num_param) * num_link_num_param);
 	buf_ptr += TLV_HDR_SIZE;
 
+	cmd->ctrl_flags =
+		le32_encode_bits(arg->ctrl_flags.overwrite_force_active_bitmap ? 1 : 0,
+				 CTRL_F_OVERWRITE_FORCE_ACTIVE_BITMAP) |
+		le32_encode_bits(arg->ctrl_flags.overwrite_force_inactive_bitmap ? 1 : 0,
+				 CTRL_F_OVERWRITE_FORCE_INACTIVE_BITMAP);
+
 	if (num_link_num_param) {
-		cmd->ctrl_flags =
+		cmd->ctrl_flags |=
 			le32_encode_bits(arg->ctrl_flags.dync_force_link_num ? 1 : 0,
-					 CRTL_F_DYNC_FORCE_LINK_NUM);
+					 CTRL_F_DYNC_FORCE_LINK_NUM);
 
 		link_num_param = buf_ptr;
 		for (i = 0; i < num_link_num_param; i++) {
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index 68dd13cafe51..6d590b30ecbe 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -6385,7 +6385,9 @@ struct wmi_vdev_set_tpc_power_cmd {
 	 */
 } __packed;
 
-#define CRTL_F_DYNC_FORCE_LINK_NUM GENMASK(3, 2)
+#define CTRL_F_OVERWRITE_FORCE_ACTIVE_BITMAP   BIT(0)
+#define CTRL_F_OVERWRITE_FORCE_INACTIVE_BITMAP BIT(1)
+#define CTRL_F_DYNC_FORCE_LINK_NUM             GENMASK(3, 2)
 
 struct wmi_mlo_link_set_active_cmd {
 	__le32 tlv_header;
-- 
2.34.1


