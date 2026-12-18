Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9892B606A332
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 11:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TP67AFJ/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ljyswf4r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ALZ6SQSs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2UfR5SoVynxbL0OOmNeUOlH2/pttHCDOEQ21mO4SCE0=; b=TP67AFJ/nQJwXx
	jTbfz5WvUs4BcD3BoDjgDS1NeNzZZm1SXhmZl0G5/yGQEcnku5vGxoAkM4d6mgIB9kYRLyXdWP1MS
	CFDbnZy1ck2rWUOmRiVhmZFoH/8d5w5EYpbNcHH6Z26a+X18ClhYTt72IBUfpG9zy4z6DEe9zd1ux
	MDZvdvqnm97+JKHSktQnafG1NzJuQlDQhkFiSRF4eEsBqAMhSWoSeIbbhw2c5Sz9D2qp1xTXw/Lp2
	9pcUe6kSMr8ILZoCHBrVsx3i9OWGAeV5xtu8Nok23mjv/MQRYVnKmL/k7tlTC2SIZ5hMqpQWNIJO/
	0YQdPE61OFwpXBUd+uaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJf-00000002CXJ-1M6n;
	Fri, 18 Dec 2026 11:40:03 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWJ3-00000002CPH-0nrA
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 11:39:40 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0JT923039
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2UfR5SoVynx
	bL0OOmNeUOlH2/pttHCDOEQ21mO4SCE0=; b=Ljyswf4rZBUnHrGrGwikVSuDDWB
	tr1zOie92CmLqyg+syT9MI5kHSmzCiFMf3D81RUkROQW37MSrCnoo94+COwk0UMh
	IbGglQYee8tdZBfEwr3Nck9HDIelVPXJftnlRbwmzqWQQHTLj7CsWNT+kNcbgea2
	GJyRbj6LkjKOwQG040HULZ0nDvP5ZmMp8qqdqnp1AX7pG43zP95kmkhp5ZHwu1X4
	Oo3JyilDHKujEFBAaVd9dTffRFRQtUu1O0BTFMQpnx5ExMbTIiD2XRRFGQNaiY32
	PAYyPn9Tl4uwTaMf9n37cENt6HCMoqPhrM5D7gCUSlpkbEEERCFGDyDF/5Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hudc5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 11:39:24 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso2147028eec.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 03:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593964; x=1798198764; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2UfR5SoVynxbL0OOmNeUOlH2/pttHCDOEQ21mO4SCE0=;
        b=ALZ6SQSsQwDUBf6LbBHF3aAahyfyiZwPqMq/+bYMDMlh0+IPFdvxlZSkoysu6ajsNm
         S4HQE0aTvwYtnJufwL5RdgNEE1+ZX7ZcV6vBejwbyhcE8Z7P6Y+RYZFw2ze1ISbxXs7p
         nezLbcLq+gM+wvNuoXQbR1nlSuekD9zHJdg3bz8NjIgJvedUR8IEZMTbfNh2yNfLAqcj
         wcqOLZX+R1NGGBgq+qr4p1HxB3IN8lkguR4EnEcegguc9ebZhUj9F4Jw9vT2L4SVbhqh
         Du7BINCwgWuRk7EJvOVz/M7tefgyhltmZMfPpIxz4qTElec6zex4adQ+mj0tkk2IpFap
         I+Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593964; x=1798198764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UfR5SoVynxbL0OOmNeUOlH2/pttHCDOEQ21mO4SCE0=;
        b=kNEeVP0lw0ilGclGpJcYyd03EXsooSnTuaoIzf0PudQLgsaiq5ulPxhGHSty8CFgtA
         ESE8aj6J6gS+33Onp7k7aV4s4WIqHAd0tS5BKrXPH79NbQWzN0xghbsBgCIvJVd7fUYM
         oLX2a/h43EuNNPoDYSNqwmpvRFGjx2+QhUxLOAAInEZ+/EnS47Pog7REeVp/eF4IMn2E
         CNuEiz4wfZ2FUtoBazKGytT7Hi7lCRP74uOL3iNB0lk8ygWLqp++giFM5dKxMihROBLO
         nwXWGQTA9iK5kaUBbYUou7N6xcTjnmALF6rnKUwlbZ/MAcOBG9oVn4Hl5O3/rvuCuJIb
         ij5w==
X-Gm-Message-State: AB4q+uEF/JkSNVsfYJOtmtADAKwIpCjNSlto5GrJP37bnXG5Sttd5J+H
	X23tUgwJ71Aejbci2ftxN1+S3mscZ6w3XCpCOVOzjZQ2+xOWFPe808b0VtsgSKvWSGwr7wV0aWL
	AIVCkJhJImJ2UYSNRi1rg/zULPmc2wXHvzEZTLSTn5QEByfXDKVFFtrh8W3vgB3r5pT9oYFLi
X-Gm-Gg: AZFdTZesebwK5+Xn+FLni1ygbU6c4Eg4W+7spmbh/U3h5dI4mcYs02wElURCZOZZOE0
	xPuCRNET0WPGGNT30M17g0DVdnLLa+p2zuWg/6orhZATYPbEGyeYp4+yOdXFIP6YKYYzn5yNLUc
	E97ECgnF1Gm9ariLQ947zvyH3DVZBOOy3mhuVgbTBZxN/uszC3HDBpAIX1/asPzW5VXS24nBV7Z
	tS/qgKp9KtOhxjjVnRqpcqvu2mkh3QdXS8I0z0ipItRNUPZnarevFkGXmm6SDRbzGp9r5Y7MuZG
	jD9SGFCI+NIue9PnsNyQz6nWDcvAoPTQWT3VS8v+cyNCiBpLQR1wdppKP+jAdIUnC0Shh9HxQcL
	gAJawgil+34HRLe/RDDWgLWucVLUjl4OORctGOEaoCLsMziy4ffVFheTsu58glf3q8ueuD+b3Ct
	RQLeCChDeiVgkeGegnJ/QSgmZouKhedZgdaKr991+tQngsdwvx2NQ1V32L06c3dyikaql6FrN2B
	kEy
X-Received: by 2002:a05:7300:8c14:b0:386:b494:864e with SMTP id 5a478bee46e88-38a84d62e5emr2298000eec.15.1797593963833;
        Fri, 18 Dec 2026 03:39:23 -0800 (PST)
X-Received: by 2002:a05:7300:8c14:b0:386:b494:864e with SMTP id 5a478bee46e88-38a84d62e5emr2297962eec.15.1797593963094;
        Fri, 18 Dec 2026 03:39:23 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a8e6f0767sm699567eec.11.2026.12.18.03.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:39:22 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 01/15] wifi: ath12k: pair DP MLO initialization with teardown
Date: Fri, 18 Dec 2026 17:08:53 +0530
Message-ID: <20261218113907.2492733-2-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
References: <20261218113907.2492733-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251b6c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=oNA2nwUw3d0HJZo8fkYA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: NN57ZtTgSFqSAkHvEni0srKB6ri2_Ig6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX4rcTkQAy5Tq1
 Oj/8sRNiW3VDrZyLrN4t++6JzkDOMypwUaugDSBegO9aFdZHvohJD9DcBQDOCfCzNjZLw/OlS+j
 z7+P1/YpMsdif2J9dB2kx/VvgKzMA55ZnZ5lceF92fvoroeRQ1U8eGXtTdWjMTWPhR4rEQXuoiL
 93ksgdon7ek9onZDraVUYY0EMkjB/qsAtMrvfYUcGMFKXidwi75ZMfVXVWg8hZDw2X7HC0A3mb9
 L+f1iYd9EjyrHjNxZ7sZ6L4XsC0g1DgTisGIztu4Az43JF9ZtQJC5FDMmqVUP0qonlNuDIS0OLh
 Ir5cdiiZwxbJQHRjw2TnW+zAe1fLmmeDAluz/TQT/F2IiZScJhC341KHoW8aN0NlUtdOjkte6Vz
 Fox++CJvFdydB0h/LbruAYICUB+wfJV8Q5LHxjwQvOuXFYl7HQsrlXozGEwRyHDoph3oaCbG7yw
 uxpVS00/0GJHPecSdCw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX3gC/CACjD0bf
 Li31VH9JZ1T4haDq4+BVKbLCsUQOEwHvQWMvZCOQD/RyMxE22DGpzc0axWt/eRdmpL+xx0eSzky
 UkQs+JgOD3TIae7p9YnuuSIThTxVU6w=
X-Proofpoint-GUID: NN57ZtTgSFqSAkHvEni0srKB6ri2_Ig6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_033929_987917_57C08330 
X-CRM114-Status: GOOD (  17.89  )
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

DP MLO initialization runs during hardware-group startup, but the
architecture operations have no matching teardown callback. Backends
must otherwise release these resources through device teardown, and
cleanup of successful initializers is deferred when a later device
fails setup.

Add an optional MLO teardown operation and unwind completed devices in
reverse order when a group initializer or MAC registration fails. Each
initializer remains responsible for unwinding its own partial setup.

Run MLO teardown before architecture device teardown on normal cleanup
and recovery. Require teardown callbacks to skip cleanup when the
device owns no MLO resources. Add group-mutex assertions and serialize
recovery datapath cleanup with the same mutex.

Wi-Fi 7 partner cookie-conversion setup allocates no separate resources,
so it needs no MLO teardown operation. Its underlying datapath tables
continue to be freed by device teardown.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c | 42 ++++++++++++++++++++------
 drivers/net/wireless/ath/ath12k/dp.c   | 15 +++++++++
 drivers/net/wireless/ath/ath12k/dp.h   |  2 ++
 3 files changed, 49 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index c2efe535e44b..e3f0bcf87b92 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -1147,11 +1147,27 @@ int ath12k_mac_mlo_ready(struct ath12k_hw_group *ag)
 	return 0;
 }
 
+static void ath12k_core_dp_mlo_deinit(struct ath12k_hw_group *ag)
+{
+	struct ath12k_base *ab;
+	int i;
+
+	lockdep_assert_held(&ag->mutex);
+
+	for (i = ag->num_devices - 1; i >= 0; i--) {
+		ab = ag->ab[i];
+
+		ath12k_dp_arch_mlo_deinit(ath12k_ab_to_dp(ab));
+	}
+}
+
 static int ath12k_core_dp_mlo_init(struct ath12k_hw_group *ag)
 {
 	struct ath12k_base *partner_ab;
 	int ret, i;
 
+	lockdep_assert_held(&ag->mutex);
+
 	if (!ag->mlo_capable)
 		return 0;
 
@@ -1160,20 +1176,20 @@ static int ath12k_core_dp_mlo_init(struct ath12k_hw_group *ag)
 
 		ret = ath12k_dp_arch_mlo_init(ath12k_ab_to_dp(partner_ab));
 		if (ret) {
-			/*
-			 * No local rollback of earlier successful devices is needed:
-			 * the caller stops the entire group on startup failure and
-			 * releases their resources during device teardown.
-			 * Architecture callbacks must unwind their own partial
-			 * allocations before returning an error.
-			 */
 			ath12k_err(partner_ab, "DP MLO init failed for device %d: %d\n",
 				   i, ret);
-			return ret;
+			goto err_mlo_deinit;
 		}
 	}
 
 	return 0;
+
+err_mlo_deinit:
+	while (--i >= 0) {
+		partner_ab = ag->ab[i];
+		ath12k_dp_arch_mlo_deinit(ath12k_ab_to_dp(partner_ab));
+	}
+	return ret;
 }
 
 static int ath12k_core_mlo_setup(struct ath12k_hw_group *ag)
@@ -1288,7 +1304,7 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 	if (!test_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags)) {
 		ret = ath12k_mac_register(ag);
 		if (WARN_ON(ret))
-			goto err_mlo_teardown;
+			goto err_dp_mlo_deinit;
 	}
 
 	set_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags);
@@ -1311,11 +1327,13 @@ static int ath12k_core_hw_group_start(struct ath12k_hw_group *ag)
 	ath12k_core_hw_group_stop(ag);
 	return ret;
 
+err_dp_mlo_deinit:
+	ath12k_core_dp_mlo_deinit(ag);
+
 err_mac_unregister:
 	if (test_and_clear_bit(ATH12K_GROUP_FLAG_REGISTERED, &ag->flags))
 		ath12k_mac_unregister(ag);
 
-err_mlo_teardown:
 	ath12k_mac_mlo_teardown(ag);
 
 err_mac_unregister_destroy:
@@ -1505,6 +1523,7 @@ int ath12k_core_qmi_firmware_ready(struct ath12k_base *ab)
 
 static int ath12k_core_reconfigure_on_crash(struct ath12k_base *ab)
 {
+	struct ath12k_hw_group *ag = ab->ag;
 	int ret, total_vdev;
 
 	mutex_lock(&ab->core_lock);
@@ -1514,7 +1533,10 @@ static int ath12k_core_reconfigure_on_crash(struct ath12k_base *ab)
 	ath12k_wmi_detach(ab);
 	mutex_unlock(&ab->core_lock);
 
+	mutex_lock(&ag->mutex);
 	ath12k_dp_cmn_device_deinit(ath12k_ab_to_dp(ab));
+	mutex_unlock(&ag->mutex);
+
 	ath12k_hal_srng_deinit(ab);
 	total_vdev = ab->num_radios * TARGET_NUM_VDEVS(ab);
 	ab->free_vdev_map = (1LL << total_vdev) - 1;
diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index 9b7bfc8857c0..0c62dc29193f 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -51,9 +51,23 @@ int ath12k_dp_arch_rx_htt_setup(struct ath12k_dp *dp)
 
 int ath12k_dp_arch_mlo_init(struct ath12k_dp *dp)
 {
+	lockdep_assert_held(&dp->ab->ag->mutex);
+
 	return dp->ops->mlo_init(dp);
 }
 
+/*
+ * Called with the hardware-group mutex held. The optional mlo_deinit
+ * callback must skip cleanup when the device owns no MLO resources.
+ */
+void ath12k_dp_arch_mlo_deinit(struct ath12k_dp *dp)
+{
+	lockdep_assert_held(&dp->ab->ag->mutex);
+
+	if (dp->ops->mlo_deinit)
+		dp->ops->mlo_deinit(dp);
+}
+
 void ath12k_dp_peer_cleanup(struct ath12k *ar, int vdev_id, const u8 *addr)
 {
 	struct ath12k_base *ab = ar->ab;
@@ -1508,6 +1522,7 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 
 void ath12k_dp_cmn_device_deinit(struct ath12k_dp *dp)
 {
+	ath12k_dp_arch_mlo_deinit(dp);
 	ath12k_dp_arch_device_deinit(dp);
 	ath12k_dp_cleanup(dp->ab);
 }
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index 9066e8f63d9e..0ef0e066847a 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -437,6 +437,7 @@ struct ath12k_dp_arch_ops {
 	size_t (*get_hw_grp_priv_size)(void);
 	int (*rx_htt_setup)(struct ath12k_dp *dp);
 	int (*mlo_init)(struct ath12k_dp *dp);
+	void (*mlo_deinit)(struct ath12k_dp *dp);
 };
 
 struct ath12k_device_dp_tx_err_stats {
@@ -686,6 +687,7 @@ void ath12k_dp_hw_group_free(struct ath12k_dp_hw_group *dp_hw_grp);
 int ath12k_dp_arch_rx_htt_setup(struct ath12k_dp *dp);
 
 int ath12k_dp_arch_mlo_init(struct ath12k_dp *dp);
+void ath12k_dp_arch_mlo_deinit(struct ath12k_dp *dp);
 
 static inline void ath12k_dp_get_mac_addr(u32 addr_l32, u16 addr_h16, u8 *addr)
 {

