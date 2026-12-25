Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3780D606A6AA
	for <ath12k@archiver.kernel.org>; Fri, 25 Dec 2026 04:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TP0ufxsD;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nmo9nFvj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hROYBYd+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1UIaEyoWfnZv8GT89Ku+Z7ODJKZXvAfb5MONt2o0CHs=; b=TP0ufxsDMAQVXa
	i1PW0DM0yG9u/31PC2FOI8PqgQ3P3uhfY5y9v31xueyFxw/9/yTg1zbBz+a4Z+FsdxPmsUbHIfETh
	ZaGvghs5FDZZvG+0aYBgzqFcygF7U5cLIIcSz5vrfvZm1wNRoZQYFeZVXaT6Uh2SPrsNUMmdGXi7n
	fxN30cHIPZKr5zStWPTaQq6wbSHTrsbK4M5sF5g8m9+wKA3xPKQ6ifqyvTeG8ltps6ODdxhYfx2Yp
	8R390yLkQHADU1KSiOcYwLJ023qSnqfP56vUdssIx7Ok3JOfBERgjWZYgFPRogUfYoeMK/gVRJfOv
	hh+NYpmjdkdK19NoqYiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgx3Q-0000000FyvF-3mRB;
	Fri, 25 Dec 2026 04:37:20 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgx3M-0000000Fytd-3olA
	for ath12k@lists.infradead.org;
	Fri, 25 Dec 2026 04:37:18 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP429nu2387450
	for <ath12k@lists.infradead.org>; Fri, 25 Dec 2026 04:37:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1UIaEyoWfnZ
	v8GT89Ku+Z7ODJKZXvAfb5MONt2o0CHs=; b=Nmo9nFvjaJUDVOspS8VgEl13t4s
	sQe4G6J9aN96BOdXHq6NExyMf/RfdIuoUvSLbho6TLYH+EaUpaB1+/x9gUFTR8ux
	hcIy2DHcXEuc5CvKw371SoAEHCGhA31S+I4XEf9x7HQfWr0saGEjTeTAiP6DzaTI
	qZyCC8QRZ580MG8aTsbCJfTc2cEPsoeuJw13gjNWgbI7t8lmioU1v8o1BT9upBD6
	4MmxYNLOtjPY8Rc9tIfUHrwmNGZR9VxYggfGmwSK+Qzj/OFy1xTu+3/Kn0xaSPd5
	l00nZjKa7HclDy7dtkQzfc/IFu/7RMgaApXAwHpgX8Sjevkx0A5Q32tLosw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1rnjdke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 25 Dec 2026 04:37:16 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce3e6d577ffso2377637a12.1
        for <ath12k@lists.infradead.org>; Thu, 24 Dec 2026 20:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173435; x=1798778235; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1UIaEyoWfnZv8GT89Ku+Z7ODJKZXvAfb5MONt2o0CHs=;
        b=hROYBYd+Vc4Ex64WKF2fpFyQzntpXpqfWCd6Dc8XKP7YsY2mLzk2hjqXOHkZNPB3cB
         vIVV/gwt9dVk0sNVZKTfFKabqW7seTJVbJ8J9gF9qWKH56v8pa1IZ6RqX7TJHmtX2TIT
         zgV8BKDoVfCBtdX5rEkv5djtV962h9R7Pp52pOXTaAA2AUtYMhN4B99tpQkrOHh2Oh2D
         tns4/pn/eGM0iqTsAXDjQHy8j/hoTsUol/HhM3xgpBgh5ylbbzoHCWoIVOeSt7GbKcYO
         1pSWsVk9aXCaohdUpm4zgJ/JB87ZeaSSIJR+T8xyAUi4zQe3Yf7Bq03e0BKeL9mZl1+t
         CRGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173435; x=1798778235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1UIaEyoWfnZv8GT89Ku+Z7ODJKZXvAfb5MONt2o0CHs=;
        b=qRN01JQVtXO/t58VwMc1wnU9ybvAclDZ7odK6dk7JfYJzvH+PMaTyQtHLNML5iD9Ir
         jlBdoOyG69jAKRios5nb2TZNNtfnWZdF1veBCsoEFVjW1ROWZhillBvrqr4G0PvG+naU
         CdounyL5XfVd1rUiY0NwM5jLW/eq1CscjX5xtxUz6FD22jwHQWxk96mlgmWm2BlQOmN2
         699i7PmN9wfsZkJI+hSR/W8mUEeO0YWICdtX5xMQOIQ82T+3u2I+RP9ZDi1K5w0cV9Ie
         zjyVQnBiqQTZ0+u4nK5+Ly0XKz1LAaRhtfzox7r25KqkpJXcCN3m9vE8/lmYtwvwoCNZ
         do3g==
X-Gm-Message-State: AB4q+uGV4NRmv+P6Hzn91uhnKNWljDdntis7jM+ozqFAZkvMvqoJYSbE
	2s5pkBhRmlGvA889B3kxiXFSrTXPez+o3C9DyUJ7Kzmuv2uleQS1VOtEm+1QdQLEvNj9Dy3fKCJ
	DkTjslHubhKdyvGxk/ez/SUXMWMPdM+0mWKYyY3Ys0XzZeNAxKLXp4XosebOpqXII
X-Gm-Gg: AZFdTZfPyfIYiMOFjegUQ4RijU2gD3ioOnhpVHtzZ4sDzLEDu4jH1vYIm7lC7+RW7qG
	bGJlJw1LVYyGN8bGXg+/BoMC6ln51Hv/N5e1P+cC+pgXC7HV01IF9XJqEJD9BgGACReKej/r3xQ
	4ygeIXw+RBjhf3WgXepipObYeUSqlGgBc2xtL77Zvn0hR+9oC8oTct1izrCdrQvmcPZ81L6FjYe
	dlUL1l6m618TuyRvGtOr87OTkOlC5MIPrsO/tOSQGE8v2q7NoN4GV3paIO80q1t2u4RbiyR9+1S
	HBsuL8kBpyQ0cUv8JGSMXpmXGAq6rNnRe1LYJtYbfUEnX1YFmfVmAR7A18g/q9OSDqDmrWQ1LZj
	LCsKuNV6ypP7AL98fIXm/IsvvaTs2FuAL+jKrEEkhbywI2fFD+HKcV/y8Edijd5Ius/iiIMA+Ld
	cnXZKVvkxIPZUbcEsL63UJEfK72ieFtua+UfcN9bHuDA==
X-Received: by 2002:a05:6a20:c793:b0:42f:4ac6:9980 with SMTP id adf61e73a8af0-4306cb72ee5mr8404188637.38.1798173435357;
        Thu, 24 Dec 2026 20:37:15 -0800 (PST)
X-Received: by 2002:a05:6a20:c793:b0:42f:4ac6:9980 with SMTP id adf61e73a8af0-4306cb72ee5mr8404173637.38.1798173434831;
        Thu, 24 Dec 2026 20:37:14 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:14 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 2/7] wifi: ath12k: send overwrite flags and AP MLD addr in MLO link set active
Date: Fri, 25 Dec 2026 12:36:59 +0800
Message-Id: <20261225043704.3915154-3-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
References: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX/CkuMGJmyhB0
 RUiqQzlcdYvihOBwfxjidSoY5gIzhAh+oZ9ycNT97JzlkNQtxsgiQPivmyRWjh50KwXo5oMWBMu
 H90P1BYJaRcfoWVglPUilOYS0PeQphVyAyRPdadik+t3RQHQRKLkJlWoo3YJMvt0NmTus6v/X21
 ji4/K7A0iUMvzgDznVWfkOyY0N8StI1rkf8AWqQsJEAOI4UK33YaRat/ygeZhQLA9a5nwvKHvci
 FW9QDY4w2fhPlPeJ58MrOZX4J57sACfMBLogbjKhR4MGucAKezqDVxSXvA12JGZQmSddOunyrYb
 Bgx5g6sGoD7uKN5eZ0LP0+vHQpHuY+KJyVsEY8YgPPBrV0zcTQUSBmI9a/MU8RG58NCF0FMJ1oL
 bZtReuJmvhbTOqdv8oXMzmJjl/o0/OljV2nA/WWkG0Bc+7KUSSyoZE4jzEMQGJd8FI+eH2NT/jm
 it+xzVNdGXw7SIMqodg==
X-Proofpoint-GUID: q3YEC46cgwslOVqTLqfo3M_E-svhOoNy
X-Proofpoint-ORIG-GUID: q3YEC46cgwslOVqTLqfo3M_E-svhOoNy
X-Authority-Analysis: v=2.4 cv=FPiOVOos c=1 sm=1 tr=0 ts=6b2df2fc cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=2wyP5r7tFOAPNzKROpoA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX8/lkvWIg1weW
 Aq+PI/MJBjpFfNSkg2DJ7CpvXRrsYzF2/HvHCMULrGWm5TCP2foIKzrDyjwj3riPQ8tfw7omDoC
 j+n55+AHCuIDcpjAfaW38dxPwTrm54c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 lowpriorityscore=0 phishscore=0 suspectscore=0 impostorscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_203716_952316_7EA1F6BE 
X-CRM114-Status: GOOD (  16.74  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 429925b6270d..3facff2b88c8 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -7703,6 +7703,7 @@ static bool ath12k_mac_freqs_on_same_mac(struct ath12k_base *ab,
 static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
 					      enum wmi_mlo_link_force_reason reason,
 					      enum wmi_mlo_link_force_mode mode,
+					      const u8 *ap_mld_addr,
 					      u8 *mlo_vdev_id_lst,
 					      u8 num_mlo_vdev,
 					      u8 *mlo_inactive_vdev_lst,
@@ -7715,6 +7716,14 @@ static int ath12k_mac_mlo_sta_set_link_active(struct ath12k_base *ab,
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
@@ -7813,6 +7822,7 @@ static int ath12k_mac_mlo_sta_update_link_active(struct ath12k_base *ab,
 		mode = WMI_MLO_LINK_FORCE_MODE_INACTIVE_LINK_NUM;
 		reason = WMI_MLO_LINK_FORCE_REASON_NEW_CONNECT;
 		return ath12k_mac_mlo_sta_set_link_active(ab, reason, mode,
+							  NULL,
 							  mlo_vdev_id_lst, num_mlo_vdev,
 							  NULL, 0);
 	}
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 655102c78450..79b58a4fa0b9 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -12232,6 +12232,7 @@ int ath12k_wmi_send_mlo_link_set_active_cmd(struct ath12k_base *ab,
 						 sizeof(*cmd));
 	cmd->force_mode = cpu_to_le32(arg->force_mode);
 	cmd->reason = cpu_to_le32(arg->reason);
+	ether_addr_copy(cmd->ap_mld_mac_addr.addr, arg->force_cmd.ap_mld_mac_addr);
 	ath12k_dbg(ab, ATH12K_DBG_WMI,
 		   "mode %d reason %d num_link_num_param %d num_vdev_bitmap %d inactive %d num_disallow_mode_comb %d",
 		   arg->force_mode, arg->reason, num_link_num_param,
@@ -12244,10 +12245,16 @@ int ath12k_wmi_send_mlo_link_set_active_cmd(struct ath12k_base *ab,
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
index a1dd8b2f023b..d431d595da8b 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -6499,7 +6499,9 @@ struct wmi_vdev_set_tpc_power_cmd {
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


