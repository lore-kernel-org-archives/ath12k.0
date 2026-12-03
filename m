Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3BC606A33C
	for <ath12k@archiver.kernel.org>; Thu,  3 Dec 2026 04:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AyjX2h94;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfeKlyOf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SuFoCJi+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YcZ4uve6TEvULndPZaohVRwCo1C1uxiIXtNhGA52IAw=; b=AyjX2h94U1NlB5
	TKj/xqZuJ6cOBoqph7s30lXs45sw9/sTogOa1Ut4uu1QeQu01IWQfew4QjAN1Ie/AHFNV3GWx0KEN
	MrDLiTV4/FNeWUX+jjI8EIAqd0sF+cA2SxIuJeRK4oTDLqDJmKYvmCbCH0uJEjFpdo1Ylh3CzvNzU
	PHqZAv/xDqulCT74BpqvZRS/S6obQYouzf7Ms87u1Ijmv4Tt6r2sQWOJfgSd85nkA9MJYb+6vCdeL
	VumncvxSQ+frbu0havp8tr02SuO3SYRu79o93KYji0MH0B1ExCWeMXtJ1Fz8fvRKjIoz9me64tzNw
	zYZs7tDkfclfu4jf+NOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZW-0000000DVwb-18yk;
	Thu, 03 Dec 2026 04:37:30 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYyZT-0000000DVtH-1TjT
	for ath12k@lists.infradead.org;
	Thu, 03 Dec 2026 04:37:28 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3361sn1713210
	for <ath12k@lists.infradead.org>; Thu, 3 Dec 2026 04:37:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=YcZ4uve6TEv
	ULndPZaohVRwCo1C1uxiIXtNhGA52IAw=; b=WfeKlyOfmckStBUmo/tNM3bnynG
	ebsSq/LeeLgclGDg2PvIT2F39Edj+TjTcIrNQaNlLQSzdWnGpt8tTWM01UjSo3R4
	JOvTDj9uIkl2QTNF4rf3UQSkDKGwwCNhhH11tta6dm/IYpn5cD0QlnAxeC9utDCS
	u4DGkHgH7fu9W8JL5PiDheAu4CqBL9eB3JxTzElcLjd/W8chaupAYJiVu522yaYB
	0kdhR2YPlsohrqATmvUqwFZIMuV9fNTxpKTsoVGuxHgL0LPPB5XcsCBdXAr4UDMq
	L1LWla0w0d1ZZ461m3c44MAHZ/6Z62r8UInJAv3cCRA5ZbLNBajdYkk5sWg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx45rm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Thu, 03 Dec 2026 04:37:26 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38531c1a566so16470534eec.1
        for <ath12k@lists.infradead.org>; Wed, 02 Dec 2026 20:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796272646; x=1796877446; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YcZ4uve6TEvULndPZaohVRwCo1C1uxiIXtNhGA52IAw=;
        b=SuFoCJi+eNF/XaqSZSWkADtRPh5rmOf2DsUyZr4dWm/noLvPRgQZezt1VT9G8Qr9I3
         naGNnOBlDpfI1r3bkbZDYf6xcTBkH0IR4mwBZLzl0gydlYfDn7847r34Il6S1aDijsdO
         ZXVmsD/slDax0d4qgeacY7M+PsjMc79XqpGF4YwLbwTc1KSVYPlj2n51MXH3SRvU31Vi
         HuVnfXxRelpCXTFnkO26FJ77pohW1g068Zz23KpEM6ECv/m4e9tKMAemQFoJTU6sWjYJ
         ThTlHD0XuGfoLSNf+r3oJXoRxwIHLa8TIhGzUqB80fXaBtm/iqFVIDn/t09VpJ3skBFb
         v0KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272646; x=1796877446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YcZ4uve6TEvULndPZaohVRwCo1C1uxiIXtNhGA52IAw=;
        b=ribR/vCdjWjA3rtzKwA3dgAokdFVe5duoGYEnUpR3gzylHAl+7hX29EciVGIUX9yeQ
         Dl29Oyzrh40JVkJup23Q5S6xqZF19V84tMruQi4/9QV6w/s+58n1d4wFii6hdTI2QkM5
         Hyz9imORgMT52O0yiXNTbAPuxz1zLmjF1YCrtqfc5xRz40Q8a2oecC4jz3MM3pDupceC
         EDDcx1XqgXnu7M1o3sHQ0a3DNi0BRE6c4RgyX+pdBlVew41+i8oMUW/Wrtgl/iSmRhTz
         YrL0Pw2Ze1qHP1YYPZBYbr4hinQntcUlpCZFXKk9ML60Sej9drp5qT6hvsYvei+n7/yG
         7rkQ==
X-Gm-Message-State: APuU4Z+uVR3ukGnkJ7bp8Wn2Hbw9Jith8Xv0IxwxAZXdx1XzlkaXYUbK
	1T1SEoWI9tc9PXURqQrMunYlLmQqItZxleC7F67uLpf3cgm5ug4O2JpJwgig291AXoOGTS68EmK
	YC51egYoibQZPgIasx2vYP38d85MCE8UYlE6yautuKpE3Db3r9yCoyQz1oF5a1AyVRAU4DSmY
X-Gm-Gg: AZFdTZdlbi/gpV8uovgOjzMc9m2xVMTBdttxrFcZ988f094FtzZwTwNsda7zRnLkVzS
	VfhilfZ8WYr/JNq+RrwSh2ytACIBv2K/m4TRaacG/pHSEq06qqDfz61yYIj8FpAup2V6V+e9qie
	TMRUZAy20/Xq5Noip4b9UcL/uTtHK0nbDzdn+XHRpyft4qZbmj8rxgx0Q0KjFn38vLjoKUVPGUe
	q6kpwGWLVLFS3VDd5oaeS+YK3mWNBSgXHnSNifTp0LA2jZBopJVcTNTZKqvLxJbsauV0eJA0bqg
	7ZnY92DuFDe5rHJFkG/Pm782v9tUC1M44cO+9QqpGUEaJf4ylm/Rm8P7HAfoD10HBvNtJbc2aVi
	aLTVBsVYZ7JfXqleX54B2fX1P/JY0oO7by4sYZXdC7pnySvl6qlkLuCn50x/UctjA93Qfr669sP
	Mjm6K7VVjE5/TKSeZ1TB7Dgv2lBO12gq94SoL80BnqQ2qQ24JnMy7FPTSuUYRdGXrkxJrCNIz4C
	pSE8b4=
X-Received: by 2002:a05:693c:87d2:10b0:386:b5a8:1c5b with SMTP id 5a478bee46e88-386b5a82496mr32857103eec.18.1796272645799;
        Wed, 02 Dec 2026 20:37:25 -0800 (PST)
X-Received: by 2002:a05:693c:87d2:10b0:386:b5a8:1c5b with SMTP id 5a478bee46e88-386b5a82496mr32857088eec.18.1796272645267;
        Wed, 02 Dec 2026 20:37:25 -0800 (PST)
Received: from hu-srirrama-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm138718953eec.21.2026.12.02.20.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:37:24 -0800 (PST)
From: Sriram R <sriram.ramachandran@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 06/10] wifi: ath12k: Add CUMAC device configuration command support
Date: Thu,  3 Dec 2026 10:07:01 +0530
Message-Id: <20261203043705.2936613-7-sriram.ramachandran@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
References: <20261203043705.2936613-1-sriram.ramachandran@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b10f206 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=pYe198yvBL4qqNn9LMEA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: drJzdQBov8Mp7fhmzvOX-dLFmp6evkH-
X-Proofpoint-ORIG-GUID: drJzdQBov8Mp7fhmzvOX-dLFmp6evkH-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfXxCmLA5OnC/Xh
 t7VmerzAktYCowMhI5T+Vx7csphABQ8iMYkeMRxR8CfOa+zuf7VZRyqDq3t5gS0OH+xAR9wJ5mY
 sbo+e4q3czbIYywwjikxTVHFMzcoPQc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxOCBTYWx0ZWRfX/1QyrT5+pvXk
 UvKhiKshLfah82NhcvL84aYXNz5LKakeS6LBAseXNW7L7ZCLDRfXMTCLTX9JwdTIHl44vwcYxou
 b3Kb14FlpdttEJlmDy4lDF34loQGmuUmohRANQcytKSgJe25l/uVC5VoZVeAOW6ju2y1N0JDnFL
 QkgUjBHJaiFl8Swf9EE/GvJAu+aXdfD7SQLUTwLOMUQAshHnYc/+SvNWU9iArc9jagfYyWTvbTi
 6SeiAhNuVEzVOVAHpWeAowy7V6nOGOR1x8NzdiRbKzsXeXssrqFs6KlBFbzyeRtxDPLP3fe23BJ
 /jTN//z9ydVacjZO6+24zxAGzUkPeCdeaQaQKYwnZzxVJSepxmA0IbVIPJr7f9XMajjP19bjBK2
 bDLBe1e9m+RMF1hvdhNtltKmQRbrcb5Ze7F9nZnos73I5xmJ4nR6FAn3V5tLbh7G0kjdOQlKc4U
 phWBuZsLZzGJwhoDWtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_203727_429592_1021B99D 
X-CRM114-Status: GOOD (  26.01  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Central UMAC (CUMAC) designates one device in a multi-device group as the
master MAC for coordinating shared resources. Add WMI command support
to configure which device ID acts as CUMAC during hardware group
initialisation. All devices in the group that support the command receive
WMI_PDEV_SET_CUMAC_DEVICE_CMDID carrying the CUMAC device ID, so each
device learns which one acts as the central coordinator.

The driver checks WMI_TLV_SERVICE_PDEV_SET_CUMAC_DEVICE_CMD_SUPPORT in the
service bitmap to determine whether to send the configuration. When
supported, WMI_RSRC_CFG_HOST_SVC_FLAG_CUMAC_CMD_SUPPORT_BIT is also
set in the host service flags during resource config.

The first device is selected as CUMAC by default; selection logic will be
extended later to pick the optimal device. Failure to configure CUMAC
on any device aborts the hardware group start.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Sriram R <sriram.ramachandran@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c | 71 ++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/core.h |  2 +
 drivers/net/wireless/ath/ath12k/mac.c  |  1 +
 drivers/net/wireless/ath/ath12k/wmi.c  | 90 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wmi.h  | 23 +++++++
 5 files changed, 187 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 677eb6335008..1c2b7e4ee411 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1192,6 +1192,67 @@ static int ath12k_core_mlo_setup(struct ath12k_hw_group *ag)
 	return ret;
 }
 
+static int ath12k_core_send_cumac_config(struct ath12k_hw_group *ag)
+{
+	/* Select device 0 as CUMAC; selection logic to be extended later */
+	u8 cumac_device_id = 0;
+	int i;
+
+	if (ath12k_ftm_mode)
+		return 0;
+
+	for (i = 0; i < ag->num_devices; i++) {
+		struct ath12k_base *cab = ag->ab[i];
+		int j, ret;
+
+		if (!cab)
+			continue;
+
+		if (!test_bit(WMI_TLV_SERVICE_PDEV_SET_CUMAC_DEVICE_CMD_SUPPORT,
+			      cab->wmi_ab.svc_map))
+			continue;
+
+		ath12k_dbg(cab, ATH12K_DBG_BOOT,
+			   "cumac: selected device_id=%u as cumac\n",
+			   cumac_device_id);
+
+		for (j = 0; j < cab->num_radios; j++) {
+			struct ath12k *car = cab->pdevs[j].ar;
+
+			if (!car)
+				continue;
+
+			reinit_completion(&car->cumac_setup_done);
+			ret = ath12k_wmi_send_cumac_config(car, cumac_device_id);
+			if (ret) {
+				ath12k_warn(cab, "cumac: failed to send config pdev_id=%u: %d\n",
+					    car->pdev->pdev_id, ret);
+				return ret;
+			}
+
+			if (!wait_for_completion_timeout(&car->cumac_setup_done,
+							 ATH12K_CUMAC_SETUP_TIMEOUT_HZ)) {
+				ath12k_warn(cab, "cumac: timeout pdev_id=%u\n",
+					    car->pdev->pdev_id);
+				return -ETIMEDOUT;
+			}
+
+			ath12k_dbg(cab, ATH12K_DBG_BOOT,
+				   "cumac: config sent successfully pdev_id=%u\n",
+				   car->pdev->pdev_id);
+
+			/*
+			 * CUMAC config is a per-device setting. One WMI command
+			 * per device is sufficient. So break after sending
+			 * to the first active radio on the device.
+			 */
+			break;
+		}
+	}
+
+	return 0;
+}
+
 static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 {
 	struct ath12k_base *ab;
@@ -1200,6 +1261,12 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 	lockdep_assert_held(&ag->mutex);
 
 	if (test_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags)) {
+		ret = ath12k_core_send_cumac_config(ag);
+		if (WARN_ON(ret)) {
+			ath12k_mac_unregister(ag);
+			goto err_mac_destroy;
+		}
+
 		ret = ath12k_core_mlo_setup(ag);
 		if (WARN_ON(ret)) {
 			ath12k_mac_unregister(ag);
@@ -1212,6 +1279,10 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 	if (WARN_ON(ret))
 		return ret;
 
+	ret = ath12k_core_send_cumac_config(ag);
+	if (WARN_ON(ret))
+		goto err_mac_destroy;
+
 	ret = ath12k_core_mlo_setup(ag);
 	if (WARN_ON(ret))
 		goto err_mac_destroy;
diff --git a/drivers/net/wireless/ath/ath12k/core.h b/drivers/net/wireless/ath/ath12k/core.h
index 796d78f84bb6..359fda7e9eab 100644
--- a/drivers/net/wireless/ath/ath12k/core.h
+++ b/drivers/net/wireless/ath/ath12k/core.h
@@ -57,6 +57,7 @@
 
 #define ATH12K_INVALID_HW_MAC_ID	0xFF
 #define ATH12K_CONNECTION_LOSS_HZ	(3 * HZ)
+#define ATH12K_CUMAC_SETUP_TIMEOUT_HZ	(3 * HZ)
 
 #define ATH12K_MON_TIMER_INTERVAL  10
 #define ATH12K_RESET_TIMEOUT_HZ			(20 * HZ)
@@ -774,6 +775,7 @@ struct ath12k {
 	struct completion fw_stats_done;
 
 	struct completion mlo_setup_done;
+	struct completion cumac_setup_done;
 	u32 mlo_setup_status;
 	u8 ftm_msgref;
 	struct ath12k_fw_stats fw_stats;
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index a2cdcfd485e9..d97cb9877ecb 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -15309,6 +15309,7 @@ static void ath12k_mac_setup(struct ath12k *ar)
 	init_completion(&ar->scan.completed);
 	init_completion(&ar->scan.on_channel);
 	init_completion(&ar->mlo_setup_done);
+	init_completion(&ar->cumac_setup_done);
 	init_completion(&ar->completed_11d_scan);
 	init_completion(&ar->regd_update_completed);
 	init_completion(&ar->thermal.wmi_sync);
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index b51137193e1d..0bf199bc5b05 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -157,6 +157,8 @@ static const struct ath12k_wmi_tlv_policy ath12k_wmi_tlv_policies[] = {
 		.min_len = sizeof(struct wmi_peer_delete_resp_event) },
 	[WMI_TAG_PEER_CREATE_RESP_EVENT] = {
 		.min_len = sizeof(struct ath12k_wmi_peer_create_conf_event) },
+	[WMI_TAG_PDEV_SET_CUMAC_COMPLETE] = {
+		.min_len = sizeof(struct wmi_mlo_send_cumac_complete_event) },
 	[WMI_TAG_OFFLOAD_BCN_TX_STATUS_EVENT] = {
 		.min_len = sizeof(struct wmi_bcn_tx_status_event) },
 	[WMI_TAG_VDEV_STOPPED_EVENT] = {
@@ -4274,6 +4276,12 @@ ath12k_wmi_copy_resource_config(struct ath12k_base *ab,
 	if (ab->hw_params->reoq_lut_support)
 		wmi_cfg->host_service_flags |=
 			cpu_to_le32(1 << WMI_RSRC_CFG_HOST_SVC_FLAG_REO_QREF_SUPPORT_BIT);
+	if (test_bit(WMI_TLV_SERVICE_PDEV_SET_CUMAC_DEVICE_CMD_SUPPORT,
+		     ab->wmi_ab.svc_map) && !ath12k_ftm_mode) {
+		wmi_cfg->host_service_flags |=
+			cpu_to_le32(1 <<
+				    WMI_RSRC_CFG_HOST_SVC_FLAG_CUMAC_CMD_SUPPORT_BIT);
+	}
 	wmi_cfg->ema_max_vap_cnt = cpu_to_le32(tg_cfg->ema_max_vap_cnt);
 	wmi_cfg->ema_max_profile_period = cpu_to_le32(tg_cfg->ema_max_profile_period);
 	wmi_cfg->flags2 |= cpu_to_le32(WMI_RSRC_CFG_FLAGS2_CALC_NEXT_DTIM_COUNT_SET |
@@ -10459,6 +10467,57 @@ ath12k_wmi_rssi_dbm_conversion_params_info_event(struct ath12k_base *ab,
 	rcu_read_unlock();
 }
 
+static void ath12k_wmi_cumac_device_id_confirmation_event(struct ath12k_base *ab,
+							  struct sk_buff *skb)
+{
+	const struct wmi_mlo_send_cumac_complete_event *ev;
+	struct ath12k *ar = NULL;
+	struct ath12k_pdev *pdev;
+	u32 pdev_id, status;
+	const void **tb;
+	int i;
+
+	tb = ath12k_wmi_tlv_parse(ab, skb);
+	if (IS_ERR(tb)) {
+		ath12k_warn(ab, "failed to parse cumac complete event: %ld\n",
+			    PTR_ERR(tb));
+		return;
+	}
+
+	ev = tb[WMI_TAG_PDEV_SET_CUMAC_COMPLETE];
+	if (!ev) {
+		ath12k_warn(ab, "failed to fetch cumac complete event\n");
+		return;
+	}
+
+	pdev_id = le32_to_cpu(ev->pdev_id);
+	status = le32_to_cpu(ev->status);
+
+	for (i = 0; i < ab->num_radios; i++) {
+		pdev = &ab->pdevs[i];
+		if (pdev && pdev->pdev_id == pdev_id) {
+			ar = pdev->ar;
+			break;
+		}
+	}
+
+	if (!ar) {
+		ath12k_warn(ab, "invalid pdev id in cumac completion: %d\n",
+			    pdev_id);
+		return;
+	}
+
+	if (status == WMI_PDEV_SET_CUMAC_DEVICE_ID_SUCCESS) {
+		ath12k_dbg(ab, ATH12K_DBG_WMI,
+			   "cumac device id confirmation success pdev %d\n",
+			   pdev_id);
+		complete(&ar->cumac_setup_done);
+	} else {
+		ath12k_err(ab, "cumac device id confirmation failure pdev %d status %d\n",
+			   pdev_id, status);
+	}
+}
+
 static void ath12k_wmi_op_rx(struct ath12k_base *ab, struct sk_buff *skb)
 {
 	struct wmi_cmd_hdr *cmd_hdr;
@@ -10599,6 +10658,9 @@ static void ath12k_wmi_op_rx(struct ath12k_base *ab, struct sk_buff *skb)
 	case WMI_PDEV_RSSI_DBM_CONVERSION_PARAMS_INFO_EVENTID:
 		ath12k_wmi_rssi_dbm_conversion_params_info_event(ab, skb);
 		break;
+	case WMI_PDEV_SET_CUMAC_DEVICE_ID_CONFIRMATION_EVENTID:
+		ath12k_wmi_cumac_device_id_confirmation_event(ab, skb);
+		break;
 	case WMI_OBSS_COLOR_COLLISION_DETECTION_EVENTID:
 		ath12k_wmi_obss_color_collision_event(ab, skb);
 		break;
@@ -11996,6 +12058,34 @@ int ath12k_wmi_send_mlo_link_set_active_cmd(struct ath12k_base *ab,
 	return ret;
 }
 
+int ath12k_wmi_send_cumac_config(struct ath12k *ar, u32 cumac_device_id)
+{
+	struct ath12k_wmi_pdev *wmi = ar->wmi;
+	struct ath12k_base *ab = wmi->wmi_ab->ab;
+	struct wmi_send_cumac_cmd *cmd;
+	struct sk_buff *skb;
+	int ret;
+
+	skb = ath12k_wmi_alloc_skb(wmi->wmi_ab, sizeof(*cmd));
+	if (!skb)
+		return -ENOMEM;
+
+	cmd = (struct wmi_send_cumac_cmd *)skb->data;
+	cmd->tlv_header = ath12k_wmi_tlv_cmd_hdr(WMI_TAG_PDEV_SET_CUMAC_DEVICE,
+						 sizeof(*cmd));
+	cmd->pdev_id = cpu_to_le32(ar->pdev->pdev_id);
+	cmd->cumac_device_id = cpu_to_le32(cumac_device_id);
+
+	ret = ath12k_wmi_cmd_send(wmi, skb, WMI_PDEV_SET_CUMAC_DEVICE_CMDID);
+	if (ret) {
+		ath12k_warn(ab,
+			    "failed to send WMI_PDEV_SET_CUMAC_DEVICE_CMDID: %d\n",
+			    ret);
+		dev_kfree_skb(skb);
+	}
+	return ret;
+}
+
 int ath12k_wmi_alloc(void)
 {
 	guard(mutex)(&ath12k_wmi_mutex);
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index 513974b3b4eb..dd14bda5d191 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -384,6 +384,7 @@ enum wmi_tlv_cmd_id {
 	WMI_PDEV_SET_BIOS_SAR_TABLE_CMDID = 0x4044,
 	WMI_PDEV_SET_BIOS_GEO_TABLE_CMDID = 0x4045,
 	WMI_PDEV_SET_BIOS_INTERFACE_CMDID = 0x404A,
+	WMI_PDEV_SET_CUMAC_DEVICE_CMDID = 0x405D,
 	WMI_VDEV_CREATE_CMDID = WMI_TLV_CMD(WMI_GRP_VDEV),
 	WMI_VDEV_DELETE_CMDID,
 	WMI_VDEV_START_REQUEST_CMDID,
@@ -760,6 +761,7 @@ enum wmi_tlv_event_id {
 					WMI_SERVICE_READY_EXT2_EVENTID + 4,
 	WMI_PDEV_RSSI_DBM_CONVERSION_PARAMS_INFO_EVENTID =
 				WMI_PDEV_GET_HALPHY_CAL_STATUS_EVENTID + 5,
+	WMI_PDEV_SET_CUMAC_DEVICE_ID_CONFIRMATION_EVENTID = 0x4038,
 	WMI_VDEV_START_RESP_EVENTID = WMI_TLV_CMD(WMI_GRP_VDEV),
 	WMI_VDEV_STOPPED_EVENTID,
 	WMI_VDEV_INSTALL_KEY_COMPLETE_EVENTID,
@@ -2040,6 +2042,8 @@ enum wmi_tlv_tag {
 	WMI_TAG_RSSI_DBM_CONVERSION_TEMP_OFFSET_INFO,
 	WMI_TAG_HALPHY_CTRL_PATH_CMD_FIXED_PARAM = 0x442,
 	WMI_TAG_HALPHY_CTRL_PATH_EVENT_FIXED_PARAM,
+	WMI_TAG_PDEV_SET_CUMAC_DEVICE = 0x57A,
+	WMI_TAG_PDEV_SET_CUMAC_COMPLETE = 0x57B,
 	WMI_TAG_MAX
 };
 
@@ -2289,6 +2293,8 @@ enum wmi_tlv_service {
 	WMI_TLV_SERVICE_THERM_THROT_5_LEVELS = 429,
 	WMI_TLV_SERVICE_ETH_OFFLOAD = 461,
 
+	WMI_TLV_SERVICE_PDEV_SET_CUMAC_DEVICE_CMD_SUPPORT = 520,
+
 	WMI_MAX_EXT2_SERVICE,
 };
 
@@ -2578,6 +2584,7 @@ struct wmi_init_cmd {
 
 #define WMI_RSRC_CFG_HOST_SVC_FLAG_REG_CC_EXT_SUPPORT_BIT 4
 #define WMI_RSRC_CFG_HOST_SVC_FLAG_REO_QREF_SUPPORT_BIT   12
+#define WMI_RSRC_CFG_HOST_SVC_FLAG_CUMAC_CMD_SUPPORT_BIT  27
 #define WMI_RSRC_CFG_FLAGS2_RX_PEER_METADATA_VERSION		GENMASK(5, 4)
 #define WMI_RSRC_CFG_FLAG1_BSS_CHANNEL_INFO_64	BIT(5)
 #define WMI_RSRC_CFG_FLAGS2_CALC_NEXT_DTIM_COUNT_SET      BIT(9)
@@ -6793,6 +6800,22 @@ int ath12k_wmi_send_mlo_link_set_active_cmd(struct ath12k_base *ab,
 					    struct wmi_mlo_link_set_active_arg *param);
 int ath12k_wmi_simulate_incumbent_signal_interference(struct ath12k *ar,
 						      u32 chan_bw_interference_bitmap);
+struct wmi_send_cumac_cmd {
+	__le32 tlv_header;
+	__le32 pdev_id;
+	__le32 cumac_device_id;
+} __packed;
+
+enum wmi_cumac_device_id_status {
+	WMI_PDEV_SET_CUMAC_DEVICE_ID_SUCCESS = 0,
+};
+
+struct wmi_mlo_send_cumac_complete_event {
+	__le32 pdev_id;
+	__le32 status;
+} __packed;
+
+int ath12k_wmi_send_cumac_config(struct ath12k *ar, u32 cumac_device_id);
 int ath12k_wmi_alloc(void);
 void ath12k_wmi_free(void);
 
-- 
2.34.1


