Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B9E606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 06:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jSIK1z6c;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTMv/6Gf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f5hJRvxS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SQCAN/hB1j/9rejj+rQBgacSjdksP2ojyIUp6eFwG1s=; b=jSIK1z6cx1THYW
	VPOUFIOPGuJWnnHUW4utBXu93uPyETIneLNJZVIG7Ib99uqeOQ1dOrnYfNRjxxM4GAZmHH9FpLana
	1jG1321bW9X2aRdzVqFRR9c7fTTdR8ohoSOVDvoOddaGyFj/LQ3bcsiovtV1ws1Q18Kj8oF4TmE/E
	vohaP1pi+zqpewyWmqeYHAF0HbdtTg2WynqvnV+EZBTT3eokP0kRVQWcN11+O1PLie0yZ6MH5o4fW
	xEI0dYDhYA+2sUx4HR8TgvWr6F1EhMLoS3oV0znXaYjAO0NXlJQFOqMNhyllfHQxkk+Z29FC6kwE5
	y+VKYuzeZzRa+jlD20QA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRwO-00000001PSv-3G7L;
	Fri, 18 Dec 2026 06:59:44 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRvn-00000001PIn-2052
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 06:59:38 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bEC82660681
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:59:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SQCAN/hB1j/
	9rejj+rQBgacSjdksP2ojyIUp6eFwG1s=; b=XTMv/6Gf26OLER1gACX/TuyfuYk
	3zdhZPs3knRDEtDZrd39zgK7YLvDggroWULUY1F7iYkbM667lkNT0H41aQQ4bDYV
	9wFs9qU/1NPkkvFqZO8kq7jMEbAZSgwkO8tks1BB5Uh/Wrzzr72CCJ6UUAP6Qr0g
	4g9sdMWXMqrUi4CyrAvBdQd9rkFBi5djNMM2MgjgAE5g3TRyRWlIdQgO+Gj31vKl
	NZd1rbMifIWj0X+MW8dDgDnQbVJlDdLCtRd1Z0pCz48LKSNyP0azRNLGiuStzTOD
	cgBQAKJ7mAhr5S4CnjfGza9VLAJgytVDMZ6D9tVeU+REOxHuC50Auhx4kWQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm312wuk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:59:06 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b77be1cc6dso1715549c88.0
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 22:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577146; x=1798181946; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQCAN/hB1j/9rejj+rQBgacSjdksP2ojyIUp6eFwG1s=;
        b=f5hJRvxSM0/ekrllaJYrSCdjHM1NCM8hixqr35huS4R22B5mcgd00JYGm/VRPZS0AV
         Efm9cr+jdbE7BRFyZtg7tTErIUYhByR+sHQN3aVFF2bQik6yx8AV7itKgE/6970b9cV7
         tcw3ahAJkqftMA9y+SuECYVsVmfq/4W3vpLkIN7tckHpqo5otZPJSMEGwU1I6hJK2hr9
         9RL4pnIkc8w3UZ46b2UI8UiCjEERJ85FGJ2Ka3kINHCF/0bvSprikJmOouRU9wQ0ccB+
         I2fRg/rBzgeyeLUPDB5S4AoGaOAyGuU5zGQCtabvaH09qCFT6kVrfaLNvaxVLyH7Zno8
         ZDsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577146; x=1798181946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SQCAN/hB1j/9rejj+rQBgacSjdksP2ojyIUp6eFwG1s=;
        b=KyrU7SAPH9qNLJO5aSdiD+zVRXsY6gV6UY79LVY3u6tBSKFROC4AXKe8eTxWypw3Ak
         zBJJp/Ab+fILKSkb473Ss6slUBcU7Tb9gxW2BJiE6unFnIF6ASKxS2+N+A3bKFBfyhl1
         3EhCeFaHucQ4Aa67rnCZbQODo4r8mNgNeFJD99s8G0BTLaYQprioIY+jetUc4ZDVYXGV
         26BvQx465AwG5ZemjZ8pxofTiYsvmKUgH/LUsXqAf/Rst5lct49FzaVe4LkZWpjHzx1v
         5I1sHRy1inbZvv9InSCiY3Q2lcXojHPIyKYSJTXpYJvxrztNLG95yFYZrdUJ8YXr/xYB
         ++Yg==
X-Gm-Message-State: AB4q+uHlbDdsNIBTQ3sQgqZ4xcipA9cUxf2dtvDo+AJeqJdDXEKAP67h
	jMtTCM2chi8LudlzUce9zoLs2ZjSGYfL8ZGn12zoRFQJgZ8XsNb+VC7G6SBEeUdZkOi5I9oF2nx
	xRxptBn49btwQNjYYhBUFlKgZnf4rzBApsYz/mNwZj5dDgFj4WZrP2zoXl6Kc/KfYt72o6Nim
X-Gm-Gg: AZFdTZf8NAIh+Hbn2NLoYTDEI2nHz7J5RIwBRsl6FgMxJlrnigi1lbjlFiYs4I+lfq/
	Bh7gPz3bB//kuBkbMBNgyXtVBQKbPiLQ+xh00ndYXkJUDoptA/IPIrY9H6OBW2J7NaRSB+jwX9d
	c7GTaQhBdNiteIrL1BBP1Itki9E9QKAGrAwQ5QL/nMhksLlUVHVMXgH6mlTQK7pfJ57MmbZEdx2
	DIjnm+TfEQ/Q0DbwZctTFo1QENOVBW6Is+lX3CUUWa7+Ghn5ghdMPPgduSbxcBj0+aMQ634M5mr
	aLLANB4odM+KERFjzAll7SFBQzokjXSeDSual5/12YJDgM4F6B5ThxX7VzL3D3th1yS1yQfrvXn
	vq94xoDvO9Vep4QgWBnVpy7W/7yB53B73w27okAY00UlSR1EAEjv+xikHoWvV3wbpYt/IZAosp/
	hzSTJLH8d59Nfcati5R7n5eiKnf0jvFwYSsTAqkJVoeiByzzGQWsfKVAFYSl5x7+txLyx14dP1U
	FSUZw==
X-Received: by 2002:a05:7022:b182:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1be979380e0mr1112924c88.11.1797577145595;
        Thu, 17 Dec 2026 22:59:05 -0800 (PST)
X-Received: by 2002:a05:7022:b182:20b0:1b5:227:7d1f with SMTP id a92af1059eb24-1be979380e0mr1112901c88.11.1797577145066;
        Thu, 17 Dec 2026 22:59:05 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.59.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:59:04 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 8/9] wifi: ath12k: align DP MLO initialization with hardware group startup
Date: Fri, 18 Dec 2026 12:28:19 +0530
Message-ID: <20261218065820.2192534-9-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX3adole9qpa3V
 Na9Yi/hT0gAngpTYzB8Q363+2J8m/UvyVpKSpXvdSkL1iDfY0JTs+KVePFi+H5vvCci/JzwkY41
 hUubNRBm/I05m8r/kT842+O08r0nGD0=
X-Proofpoint-GUID: iElAq-QRXPm0RCyroYOiH-NPoCf2jZh5
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24d9ba cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=KxSg6yJO7S2UR2O0JSYA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfXxwMKAnadK7bK
 D210q5tHLShC3grRVFLRGd5CYNWMgUX7o/JKdWspE9HDZBiec8A9J9PTa6g6mEDBXeqgaE0pRC5
 KW92A+grxFKt8wyLE64Q5evwvqO4QjKz33f9fKCzbsdtYsJSsXam6xPxdzJ4oGkoYozbonggCXx
 /Qxa8JgYX0NVSugONsOG/8WmpCap8VDgaZVCgVcapCiy3wUD8zuqnWeqrAPFhmLe/ul7FGIUBTP
 g5rn5BAJrO9ynylgsUXM7QZMqy4AxdJ9CWwyrgpjspEwvNAcPFN3N9WVVm4v7n3koaQt8gnJhi1
 PjKjYXZA0wZLPoJg3wf6Y8BM5aX/vGx+mjXU1fGOSXl98J51rzZ84YVqBslmnePl6bjXfOlHmIA
 SbZzRvw3y2kjnp03rxoSWk7OeTrSqqUcQEqNt8BXQCfL+T80LZp57meMd5OxoCyvvV02arbR0QD
 95hZQx+onpN04zKxGpQ==
X-Proofpoint-ORIG-GUID: iElAq-QRXPm0RCyroYOiH-NPoCf2jZh5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225915_295631_723BCBA7 
X-CRM114-Status: GOOD (  16.71  )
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

DP MLO initialization runs inside MAC MLO setup, between the MAC MLO
setup and MLO-ready commands. This mixes stages that manage different
resources.

Move DP MLO initialization to hardware group startup, after MAC MLO
setup and MLO-ready, and before mac80211 registration. Firmware does
not require partner RX cookie-conversion mappings to be programmed
before MLO-ready.

Run DP MLO initialization during both initial startup and recovery
so partner cookie-conversion mappings are restored after the DP
tables are recreated.

Share CUMAC configuration and MAC MLO setup between initial startup and
recovery. Allocate MAC hardware only before first registration, and
unregister it before destruction if recovery setup fails.

If group startup fails, its caller stops every device and releases DP
resources during device teardown, including resources initialized by
earlier devices. Keep this existing cleanup path; architecture callbacks
must unwind their own partial allocations before returning an error.

Preserve the registration-state cleanup supplied by the MAC MLO and
CUMAC recovery fixes while sharing the startup error paths.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c | 74 +++++++++++++++++---------
 1 file changed, 48 insertions(+), 26 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 3199f4be22f2..7546d7de5b1a 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1147,10 +1147,39 @@ int ath12k_mac_mlo_ready(struct ath12k_hw_group *ag)
 	return 0;
 }
 
-static int ath12k_core_mlo_setup(struct ath12k_hw_group *ag)
+static int ath12k_core_dp_mlo_init(struct ath12k_hw_group *ag)
 {
+	struct ath12k_base *partner_ab;
 	int ret, i;
 
+	if (!ag->mlo_capable)
+		return 0;
+
+	for (i = 0; i < ag->num_devices; i++) {
+		partner_ab = ag->ab[i];
+
+		ret = ath12k_dp_arch_mlo_init(ath12k_ab_to_dp(partner_ab));
+		if (ret) {
+			/*
+			 * No local rollback of earlier successful devices is needed:
+			 * the caller stops the entire group on startup failure and
+			 * releases their resources during device teardown.
+			 * Architecture callbacks must unwind their own partial
+			 * allocations before returning an error.
+			 */
+			ath12k_err(partner_ab, "DP MLO init failed for device %d: %d\n",
+				   i, ret);
+			return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int ath12k_core_mlo_setup(struct ath12k_hw_group *ag)
+{
+	int ret;
+
 	if (!ag->mlo_capable)
 		return 0;
 
@@ -1158,12 +1187,6 @@ static int ath12k_core_mlo_setup(struct ath12k_hw_group *ag)
 	if (ret)
 		return ret;
 
-	for (i = 0; i < ag->num_devices; i++) {
-		ret = ath12k_dp_arch_mlo_init(ath12k_ab_to_dp(ag->ab[i]));
-		if (ret)
-			goto err_mlo_teardown;
-	}
-
 	ret = ath12k_mac_mlo_ready(ag);
 	if (ret)
 		goto err_mlo_teardown;
@@ -1244,36 +1267,32 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 
 	lockdep_assert_held(&ag->mutex);
 
-	if (test_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags)) {
-		ret = ath12k_core_send_cumac_config(ag);
+	if (!test_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags)) {
+		ret = ath12k_mac_allocate(ag);
 		if (WARN_ON(ret))
-			goto err_mac_unregister;
-
-		ret = ath12k_core_mlo_setup(ag);
-		if (WARN_ON(ret))
-			goto err_mac_unregister;
-		goto core_pdev_create;
+			return ret;
 	}
 
-	ret = ath12k_mac_allocate(ag);
-	if (WARN_ON(ret))
-		return ret;
-
 	ret = ath12k_core_send_cumac_config(ag);
 	if (WARN_ON(ret))
-		goto err_mac_destroy;
+		goto err_mac_unregister_destroy;
 
 	ret = ath12k_core_mlo_setup(ag);
 	if (WARN_ON(ret))
-		goto err_mac_destroy;
+		goto err_mac_unregister_destroy;
 
-	ret = ath12k_mac_register(ag);
+	ret = ath12k_core_dp_mlo_init(ag);
 	if (WARN_ON(ret))
-		goto err_mlo_teardown;
+		goto err_mac_unregister;
+
+	if (!test_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags)) {
+		ret = ath12k_mac_register(ag);
+		if (WARN_ON(ret))
+			goto err_mlo_teardown;
+	}
 
 	set_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags);
 
-core_pdev_create:
 	for (i = 0; i < ag->num_devices; i++) {
 		ab = ag->ab[i];
 		if (!ab)
@@ -1292,14 +1311,17 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 	ath12k_core_hw_group_stop(ag);
 	return ret;
 
+err_mac_unregister:
+	if (test_and_clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags))
+		ath12k_mac_unregister(ag);
+
 err_mlo_teardown:
 	ath12k_mac_mlo_teardown(ag);
 
-err_mac_unregister:
+err_mac_unregister_destroy:
 	if (test_and_clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags))
 		ath12k_mac_unregister(ag);
 
-err_mac_destroy:
 	ath12k_mac_destroy(ag);
 
 	return ret;

