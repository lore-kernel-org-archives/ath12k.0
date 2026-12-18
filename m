Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428A6606A32F
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 07:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iF7Sajt0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fgOk3PG9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hkkODZDz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vNFhBmeL2es4MBVK5ZOKsqLfhDOOKGCay6+iH64iAok=; b=iF7Sajt0E5FjgW
	Uh3hB29k9mHPiu6uXKz6SVx0gKxNHsyFVfPwwXKGIFaczNU8/CAvpORNqOhv3WcXxm8lhrtNnzBZU
	qDImcftjW9kXwvrsIf1ZEi4C1jAQuvUXPZUr7HF7/huUBpy8XLU8QeljjM4PE3T4cSNkd/88IRUix
	uhMxdSqrMJY3YUkl/JIqWOOAPGyjO6DjdCMVvKcMiOQ/oBBER55eB8qc7AFrX7rOMbY8yQe6cicBO
	yagapr6GGNukm8PXCIIhPgAbkvsuReyiweh71RiMIfqSLCZ4BfOM92QWC9Q2GNIxSHBsCz6yO0O/J
	PKlusprLM24u14SfZl4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRwq-00000001Pfn-3Y9u;
	Fri, 18 Dec 2026 07:00:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRvj-00000001PIP-1biW
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 06:59:44 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bPAk1483521
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:59:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=vNFhBmeL2es
	4MBVK5ZOKsqLfhDOOKGCay6+iH64iAok=; b=fgOk3PG9W0TqpWjWJSH+2sTMvs0
	LAV5pG5aeJY8C7HrhmXgoiQFVIY4YFelcvhe5x/0sDPKpPKJSRYJWneAI3aRbA4/
	TAO3xmQcMXlNe93xjmXfgWLrKQtRvTXLixUnz1pfrvg5Of6rkK/2wAhpiJWpB0d1
	jL8ceIN6D1zKOQQK7sNwzcso3gNAYl0We9EOsPK100zsjBI2YNx7bt+vOSv0sfS5
	A26qvi5HQGRYwxL6CCjI4/66zXUCETmUZmLScpoxkIFUlUSOngaO43uh6hYzoZxK
	A2YRKr6TTpUmiLfN4GTNrdRk2BiX1txEYxYrTW5vTDc7qxtN2xuFg/lZcnA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aabms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:59:02 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5fdc87860so1950463c88.0
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 22:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577141; x=1798181941; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vNFhBmeL2es4MBVK5ZOKsqLfhDOOKGCay6+iH64iAok=;
        b=hkkODZDzW1heH185o2ziFOLweMc8JIKglFdzQTU4Iac82d/Kvsq6e3XpTrVWdrqqUq
         VQhUTze382CKUpW3wRs9qRFsYunjP61IF51LGfyc6MxrQtcXF25pDwpegMnPMX5WukKC
         7jxw/EIRWPPOLMS537tjM2aJmuCLyr8kUUp/46xBefmx9D4mu2MjJB6Z0utcjdpuN1Bd
         XCeRIQn20rWVZPfT6j4+/WUxiGEJU8IqIEmEtl7PAiqeUy4Hwl/xdm1kcA5m16xpqXyh
         cA9JDrgvPFYutUcXF268QewmwooXBgBggKO3ONEn6utEa8quLxN6QPC5fRaEj4k+VtV0
         9fwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577141; x=1798181941;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vNFhBmeL2es4MBVK5ZOKsqLfhDOOKGCay6+iH64iAok=;
        b=17F4PCQ3KEUKQmuPIDCAb6FBdmoCLJjrnbsVwDrhBnrSdX7UYQ6V8il7BphXw5f3oX
         IhnnT2Dn3KrZri4jgcNwQbQryKMsDaakQENCHaIu5g4w8hfZEbCA2S+n9uTZzVEgSVfD
         qkwcRl/xOpeJwrY/3BoIIkrDO8sLszxfBdGgf7XIQfJ3wBgdHR/cbzlCDnP5uV12f0Yp
         lQ5Y5aGb8KR2VI3Tzh5QEolXg3b1q6ZUNoXimmbNRZ9AEAqhcw3kiayZIMiqAgl5YaC7
         PDPSI6TQsee2MqxHKW9yScKsQRNR2JqCqw6rUqhWT8QJirtexo7psH54HJCZpho+oYl3
         lQHA==
X-Gm-Message-State: AB4q+uHnCRCa+kKcD7QJHcQDzjr8/E84N9eSBYEkkT5nDRLPck/uOuL+
	XjA1P3MMTFlSGlSPL4UcyraWR7nA1G0YhiPe9Buk/8SiYsIjwq4pGlXX/wxGkl5EgK484mA99it
	m5HnYLy+n+ceuyzGeUaikcB40TQjF579Mscs0R5HME1mWoNjX2eVJNWJsqGHznQQarIvN8u2d
X-Gm-Gg: AZFdTZcttLO2go7k+UHwASMOral+JhwInQjelVEZjBB9jF0UWHiW9WFEJOrWH5UEjQT
	1lO7rslbbssebbZc4u/TKB0BM5HgiOG3Fqm0KKjZBGDrdwf8m3xvhQfUe77+RIDprbROq3YT3Tv
	0/PFr/4NCBYofjJVGLrUozclAglAxjB19qxIVyWK9nbf2EPRaiAlmmrLuKAvoFizTEwddJwHI1i
	elgFgOYOK6QFAo9U+hquwXRM6gzKcxc7gnHCsMrdzE9BxDUEIpVl0+jUDG25CdXDDMbeYIPtAFg
	PMqqvqdp0uwF6wt4QyzPpytKunfJbEr2SYYGB3K3FnNwCFYagsn+4UwTx90L5ojsSCyQK7By4pP
	TwtFc2pPWLzYtCWtvnI34adx6t6bCPdHYHccgNDf5hf8x+Lz+tRsqlUlCXBlhNYQiFRch8cK/ge
	yq6UzPcwqaoDbKz9SE3AQc+SrSChwIbD35kFz+jiDCyUJc4wnTryp06zLzAz6+zeeQ7Stho9Y3R
	ITi2w==
X-Received: by 2002:a05:701a:cb85:20b0:1b5:c472:7e83 with SMTP id a92af1059eb24-1be986b0bd0mr1097616c88.11.1797577140866;
        Thu, 17 Dec 2026 22:59:00 -0800 (PST)
X-Received: by 2002:a05:701a:cb85:20b0:1b5:c472:7e83 with SMTP id a92af1059eb24-1be986b0bd0mr1097593c88.11.1797577140160;
        Thu, 17 Dec 2026 22:59:00 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.58.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:58:59 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 6/9] wifi: ath12k: move DP device setup and teardown to arch ops
Date: Fri, 18 Dec 2026 12:28:17 +0530
Message-ID: <20261218065820.2192534-7-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24d9b6 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=UNwM_zI7qITL8LP3JG0A:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX4LIYkW1zDEQe
 lqnN4rre3svX2SK1ZMmguYbhMWeNFFH0VReX/7z2FcEtGYG0FbdYmxfwpmyA6Gbe9TF69yHeLhu
 RVFmSnmmHHHp7LJdumT3aqIKnfrDxBs=
X-Proofpoint-GUID: 5M9RZFHcFKhrkpi2yHqnyQfL3uNCbsWF
X-Proofpoint-ORIG-GUID: 5M9RZFHcFKhrkpi2yHqnyQfL3uNCbsWF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX4g5gLyXszpw3
 KVKv9ztyWifAJ9PZJ1GJlvSR5fCf3T/qjqCfNKanp8AKOxB7lnLE3Jmu0ffXNYoqJpMmdRBlcmm
 M35w3/YpDPKm7rK9i6ocCddq14rUEajHBA+wj25vNHijYRGsbGmkhel5t8YSjSXAqOopK+9GgfZ
 +8fsZDtZ0fGPgT/rQEDCUslg+R/SVeGSFbcw4xItivspVn9oKJP+ZBJDCQ/aiQ8AEuvCdSm9Q0Z
 Y6pIZ28LWieqn0UG4TnNfkD+Mqb2jw71a/1x3Zj/Z6yA4fYf+JHYCcVf+lWXENxSDWavvW6jOJg
 5+VhR22Wlc8nB9IOra9XTayO17W4V3Gi6ayHYPB3VE1W+qODMj98ajEJiS0mKBiD0zg+eh8Hkxe
 QRFSoFp7Uiu5IX4yzkgwGP6xwmdZVoU0ZkE8/1aBUXuX+VxL+yMxOvgkNJK/O6DECJHLgFEb3sX
 lEYMlYrDJ1/E/FbFCrw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225917_716988_9A016D3D 
X-CRM114-Status: GOOD (  17.60  )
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

Common device setup and cleanup directly manage Wi-Fi 7 rings and
tables. Other hardware generations need different resources and setup
sequences.

Move Wi-Fi 7 resource management behind architecture operations.
Keep peer tracking and pending REO commands in common code, and release
architecture resources before common state.
Keep REO command-list initialization and cleanup in paired common helpers.

Remove the stale export TODO now that the DP allocation helper and its
caller are linked into the Wi-Fi 7 module.

Keep RX ring setup and cleanup together in the Wi-Fi 7 device lifecycle.
Preserve TX status allocation failure cleanup when moving these resources,
and retain idle-ring release if link descriptor setup fails.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/core.c     |  18 +-
 drivers/net/wireless/ath/ath12k/dp.c       | 221 ++++------------
 drivers/net/wireless/ath/ath12k/dp.h       |  15 ++
 drivers/net/wireless/ath/ath12k/dp_rx.c    |  80 ++----
 drivers/net/wireless/ath/ath12k/dp_rx.h    |   7 +-
 drivers/net/wireless/ath/ath12k/hal.c      |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp.c | 290 ++++++++++++++++++++-
 7 files changed, 384 insertions(+), 248 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/core.c b/drivers/net/wireless/ath/ath12k/core.c
index 26ebbfb3f7ed..7196d0fae308 100644
--- a/drivers/net/wireless/ath/ath12k/core.c
+++ b/drivers/net/wireless/ath/ath12k/core.c
@@ -725,7 +725,6 @@ static void ath12k_core_stop(struct ath12k_base *ab)
 
 	ath12k_acpi_stop(ab);
 
-	ath12k_dp_rx_pdev_reo_cleanup(ab);
 	ath12k_hif_stop(ab);
 	ath12k_wmi_detach(ab);
 	ath12k_dp_cmn_device_deinit(ath12k_ab_to_dp(ab));
@@ -974,23 +973,17 @@ static int ath12k_core_start(struct ath12k_base *ab)
 
 	ath12k_hal_cc_config(ab);
 
-	ret = ath12k_dp_rx_pdev_reo_setup(ab);
-	if (ret) {
-		ath12k_err(ab, "failed to initialize reo destination rings: %d\n", ret);
-		goto err_hif_stop;
-	}
-
 	ret = ath12k_wmi_cmd_init(ab);
 	if (ret) {
 		ath12k_err(ab, "failed to send wmi init cmd: %d\n", ret);
-		goto err_reo_cleanup;
+		goto err_hif_stop;
 	}
 
 	ret = ath12k_wmi_wait_for_unified_ready(ab);
 	if (ret) {
 		ath12k_err(ab, "failed to receive wmi unified ready event: %d\n",
 			   ret);
-		goto err_reo_cleanup;
+		goto err_hif_stop;
 	}
 
 	/* put hardware to DBS mode */
@@ -998,7 +991,7 @@ static int ath12k_core_start(struct ath12k_base *ab)
 		ret = ath12k_wmi_set_hw_mode(ab, WMI_HOST_HW_MODE_DBS);
 		if (ret) {
 			ath12k_err(ab, "failed to send dbs mode: %d\n", ret);
-			goto err_reo_cleanup;
+			goto err_hif_stop;
 		}
 	}
 
@@ -1006,7 +999,7 @@ static int ath12k_core_start(struct ath12k_base *ab)
 	if (ret) {
 		ath12k_err(ab, "failed to send htt version request message: %d\n",
 			   ret);
-		goto err_reo_cleanup;
+		goto err_hif_stop;
 	}
 
 	ath12k_acpi_set_dsm_func(ab);
@@ -1016,8 +1009,6 @@ static int ath12k_core_start(struct ath12k_base *ab)
 
 	return 0;
 
-err_reo_cleanup:
-	ath12k_dp_rx_pdev_reo_cleanup(ab);
 err_hif_stop:
 	ath12k_hif_stop(ab);
 err_wmi_detach:
@@ -1498,7 +1489,6 @@ static int ath12k_core_reconfigure_on_crash(struct ath12k_base *ab)
 	ath12k_dp_pdev_free(ab);
 	ath12k_ce_cleanup_pipes(ab);
 	ath12k_wmi_detach(ab);
-	ath12k_dp_rx_pdev_reo_cleanup(ab);
 	mutex_unlock(&ab->core_lock);
 
 	ath12k_dp_cmn_device_deinit(ath12k_ab_to_dp(ab));
diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index 25f6362f06dd..c2b15e682e9a 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -17,6 +17,16 @@ enum ath12k_dp_desc_type {
 	ATH12K_DP_RX_DESC,
 };
 
+int ath12k_dp_arch_device_init(struct ath12k_dp *dp)
+{
+	return dp->ops->device_init(dp);
+}
+
+void ath12k_dp_arch_device_deinit(struct ath12k_dp *dp)
+{
+	dp->ops->device_deinit(dp);
+}
+
 void ath12k_dp_peer_cleanup(struct ath12k *ar, int vdev_id, const u8 *addr)
 {
 	struct ath12k_base *ab = ar->ab;
@@ -112,6 +122,7 @@ void ath12k_dp_srng_cleanup(struct ath12k_base *ab, struct dp_srng *ring)
 
 	ring->vaddr_unaligned = NULL;
 }
+EXPORT_SYMBOL(ath12k_dp_srng_cleanup);
 
 static int ath12k_dp_srng_find_ring_in_mask(int ring_num, const u8 *grp_mask)
 {
@@ -340,6 +351,7 @@ int ath12k_dp_srng_setup(struct ath12k_base *ab, struct dp_srng *ring,
 	ath12k_dp_srng_cleanup(ab, ring);
 	return ret;
 }
+EXPORT_SYMBOL(ath12k_dp_srng_setup);
 
 static int ath12k_dp_tx_get_bank_profile(struct ath12k_base *ab,
 					 struct ath12k_link_vif *arvif,
@@ -400,15 +412,16 @@ void ath12k_dp_tx_put_bank_profile(struct ath12k_dp *dp, u8 bank_id)
 	spin_unlock_bh(&dp->tx_bank_lock);
 }
 
-static void ath12k_dp_deinit_bank_profiles(struct ath12k_base *ab)
+void ath12k_dp_deinit_bank_profiles(struct ath12k_base *ab)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 
 	kfree(dp->bank_profiles);
 	dp->bank_profiles = NULL;
 }
+EXPORT_SYMBOL(ath12k_dp_deinit_bank_profiles);
 
-static int ath12k_dp_init_bank_profiles(struct ath12k_base *ab)
+int ath12k_dp_init_bank_profiles(struct ath12k_base *ab)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	u32 num_tcl_banks = ab->hw_params->num_tcl_banks;
@@ -429,31 +442,25 @@ static int ath12k_dp_init_bank_profiles(struct ath12k_base *ab)
 
 	return 0;
 }
+EXPORT_SYMBOL(ath12k_dp_init_bank_profiles);
 
-static void ath12k_dp_srng_common_cleanup(struct ath12k_base *ab)
+void ath12k_dp_srng_common_cleanup(struct ath12k_base *ab)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
-	int i;
 
 	ath12k_dp_srng_cleanup(ab, &dp->reo_status_ring);
 	ath12k_dp_srng_cleanup(ab, &dp->reo_cmd_ring);
 	ath12k_dp_srng_cleanup(ab, &dp->reo_except_ring);
-	ath12k_dp_srng_cleanup(ab, &dp->rx_rel_ring);
 	ath12k_dp_srng_cleanup(ab, &dp->reo_reinject_ring);
-	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
-		ath12k_dp_srng_cleanup(ab, &dp->tx_ring[i].tcl_comp_ring);
-		ath12k_dp_srng_cleanup(ab, &dp->tx_ring[i].tcl_data_ring);
-	}
 	ath12k_dp_srng_cleanup(ab, &dp->wbm_desc_rel_ring);
 }
+EXPORT_SYMBOL(ath12k_dp_srng_common_cleanup);
 
-static int ath12k_dp_srng_common_setup(struct ath12k_base *ab)
+int ath12k_dp_srng_common_setup(struct ath12k_base *ab)
 {
-	const struct ath12k_dp_profile_params *dp_params = &ab->profile_param->dp_params;
-	const struct ath12k_hal_tcl_to_comp_rbm_map *map;
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	struct hal_srng *srng;
-	int i, ret, tx_comp_ring_num;
+	int ret;
 
 	ret = ath12k_dp_srng_setup(ab, &dp->wbm_desc_rel_ring,
 				   HAL_SW2WBM_RELEASE, 0, 0,
@@ -464,29 +471,6 @@ static int ath12k_dp_srng_common_setup(struct ath12k_base *ab)
 		goto err;
 	}
 
-	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
-		map = ab->hal.tcl_to_comp_rbm_map;
-		tx_comp_ring_num = map[i].comp_ring_num;
-
-		ret = ath12k_dp_srng_setup(ab, &dp->tx_ring[i].tcl_data_ring,
-					   HAL_TCL_DATA, i, 0,
-					   DP_TCL_DATA_RING_SIZE);
-		if (ret) {
-			ath12k_warn(ab, "failed to set up tcl_data ring (%d) :%d\n",
-				    i, ret);
-			goto err;
-		}
-
-		ret = ath12k_dp_srng_setup(ab, &dp->tx_ring[i].tcl_comp_ring,
-					   HAL_WBM2SW_RELEASE, tx_comp_ring_num, 0,
-					   ath12k_dp_tx_comp_ring_size(dp_params));
-		if (ret) {
-			ath12k_warn(ab, "failed to set up tcl_comp ring (%d) :%d\n",
-				    tx_comp_ring_num, ret);
-			goto err;
-		}
-	}
-
 	ret = ath12k_dp_srng_setup(ab, &dp->reo_reinject_ring, HAL_REO_REINJECT,
 				   0, 0, DP_REO_REINJECT_RING_SIZE);
 	if (ret) {
@@ -495,14 +479,6 @@ static int ath12k_dp_srng_common_setup(struct ath12k_base *ab)
 		goto err;
 	}
 
-	ret = ath12k_dp_srng_setup(ab, &dp->rx_rel_ring, HAL_WBM2SW_RELEASE,
-				   HAL_WBM2SW_REL_ERR_RING_NUM, 0,
-				   ath12k_dp_rx_release_ring_size(dp_params));
-	if (ret) {
-		ath12k_warn(ab, "failed to set up rx_rel ring :%d\n", ret);
-		goto err;
-	}
-
 	ret = ath12k_dp_srng_setup(ab, &dp->reo_except_ring, HAL_REO_EXCEPTION,
 				   0, 0, DP_REO_EXCEPTION_RING_SIZE);
 	if (ret) {
@@ -537,6 +513,7 @@ static int ath12k_dp_srng_common_setup(struct ath12k_base *ab)
 
 	return ret;
 }
+EXPORT_SYMBOL(ath12k_dp_srng_common_setup);
 
 static void ath12k_dp_scatter_idle_link_desc_cleanup(struct ath12k_base *ab)
 {
@@ -695,15 +672,17 @@ void ath12k_dp_link_desc_cleanup(struct ath12k_base *ab,
 
 	ath12k_dp_scatter_idle_link_desc_cleanup(ab);
 }
+EXPORT_SYMBOL(ath12k_dp_link_desc_cleanup);
 
-static void ath12k_wbm_idle_ring_cleanup(struct ath12k_base *ab)
+void ath12k_wbm_idle_ring_cleanup(struct ath12k_base *ab)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 
 	ath12k_dp_srng_cleanup(ab, &dp->wbm_idle_ring);
 }
+EXPORT_SYMBOL(ath12k_wbm_idle_ring_cleanup);
 
-static int ath12k_wbm_idle_ring_setup(struct ath12k_base *ab, u32 *n_link_desc)
+int ath12k_wbm_idle_ring_setup(struct ath12k_base *ab, u32 *n_link_desc)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	u32 n_mpdu_link_desc, n_mpdu_queue_desc;
@@ -738,6 +717,7 @@ static int ath12k_wbm_idle_ring_setup(struct ath12k_base *ab, u32 *n_link_desc)
 	}
 	return ret;
 }
+EXPORT_SYMBOL(ath12k_wbm_idle_ring_setup);
 
 int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 			      struct dp_link_desc_bank *link_desc_banks,
@@ -827,6 +807,7 @@ int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 
 	return ret;
 }
+EXPORT_SYMBOL(ath12k_dp_link_desc_setup);
 
 void ath12k_dp_pdev_free(struct ath12k_base *ab)
 {
@@ -976,7 +957,7 @@ void ath12k_dp_vdev_tx_attach(struct ath12k *ar, struct ath12k_link_vif *arvif)
 	}
 }
 
-static void ath12k_dp_cc_cleanup(struct ath12k_base *ab)
+void ath12k_dp_cc_cleanup(struct ath12k_base *ab)
 {
 	const struct ath12k_dp_profile_params *dp_params = &ab->profile_param->dp_params;
 	u32 pool_id, tx_spt_page, tx_spt_pages_per_pool, num_rx_spt_pages;
@@ -1105,8 +1086,9 @@ static void ath12k_dp_cc_cleanup(struct ath12k_base *ab)
 	kfree(dp->spt_info);
 	dp->spt_info = NULL;
 }
+EXPORT_SYMBOL(ath12k_dp_cc_cleanup);
 
-static void ath12k_dp_reoq_lut_cleanup(struct ath12k_base *ab)
+void ath12k_dp_reoq_lut_cleanup(struct ath12k_base *ab)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 
@@ -1127,17 +1109,7 @@ static void ath12k_dp_reoq_lut_cleanup(struct ath12k_base *ab)
 		dp->ml_reoq_lut.vaddr_unaligned = NULL;
 	}
 }
-
-static void ath12k_dp_tx_status_free(struct ath12k_dp *dp)
-{
-	struct ath12k_base *ab = dp->ab;
-	int i;
-
-	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
-		kfree(dp->tx_ring[i].tx_status);
-		dp->tx_ring[i].tx_status = NULL;
-	}
-}
+EXPORT_SYMBOL(ath12k_dp_reoq_lut_cleanup);
 
 static void ath12k_dp_cleanup(struct ath12k_base *ab)
 {
@@ -1148,20 +1120,7 @@ static void ath12k_dp_cleanup(struct ath12k_base *ab)
 	if (!dp->ab)
 		return;
 
-	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks);
-	ath12k_wbm_idle_ring_cleanup(ab);
-
-	ath12k_dp_cc_cleanup(ab);
-	ath12k_dp_reoq_lut_cleanup(ab);
-	ath12k_dp_deinit_bank_profiles(ab);
-	ath12k_dp_srng_common_cleanup(ab);
-
 	ath12k_dp_rx_reo_cmd_list_cleanup(ab);
-
-	ath12k_dp_tx_status_free(dp);
-
-	ath12k_dp_rx_free(ab);
-	/* Deinit any SOC level resource */
 }
 
 static u32 ath12k_dp_cc_cookie_gen(u16 ppt_idx, u16 spt_idx)
@@ -1388,7 +1347,7 @@ static u32 ath12k_dp_get_num_spt_pages(struct ath12k_base *ab)
 	       ath12k_dp_num_tx_spt_pages(dp_params);
 }
 
-static int ath12k_dp_cc_init(struct ath12k_base *ab)
+int ath12k_dp_cc_init(struct ath12k_base *ab)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	int i, ret = 0;
@@ -1457,6 +1416,7 @@ static int ath12k_dp_cc_init(struct ath12k_base *ab)
 	ath12k_dp_cc_cleanup(ab);
 	return ret;
 }
+EXPORT_SYMBOL(ath12k_dp_cc_init);
 
 static int ath12k_dp_alloc_reoq_lut(struct ath12k_base *ab,
 				    struct ath12k_reo_q_addr_lut *lut)
@@ -1474,7 +1434,7 @@ static int ath12k_dp_alloc_reoq_lut(struct ath12k_base *ab,
 	return 0;
 }
 
-static int ath12k_dp_reoq_lut_setup(struct ath12k_base *ab)
+int ath12k_dp_reoq_lut_setup(struct ath12k_base *ab)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	int ret;
@@ -1511,33 +1471,22 @@ static int ath12k_dp_reoq_lut_setup(struct ath12k_base *ab)
 
 	return 0;
 }
+EXPORT_SYMBOL(ath12k_dp_reoq_lut_setup);
 
 static int ath12k_dp_setup(struct ath12k_base *ab)
 {
-	const struct ath12k_dp_profile_params *dp_params;
 	struct ath12k_dp *dp;
-	struct hal_srng *srng = NULL;
-	size_t size = 0;
-	u32 n_link_desc = 0;
 	int ret;
-	int i;
 
 	dp = ath12k_ab_to_dp(ab);
 	dp->ab = ab;
-	dp_params = &ab->profile_param->dp_params;
-
-	INIT_LIST_HEAD(&dp->reo_cmd_list);
-	INIT_LIST_HEAD(&dp->reo_cmd_cache_flush_list);
-	INIT_LIST_HEAD(&dp->reo_cmd_update_rx_queue_list);
-	spin_lock_init(&dp->reo_cmd_lock);
-	spin_lock_init(&dp->reo_rxq_flush_lock);
 
 	spin_lock_init(&dp->dp_lock);
 	INIT_LIST_HEAD(&dp->peers);
 
-	mutex_init(&dp->link_peer_rhash_tbl_lock);
+	ath12k_dp_rx_reo_cmd_list_setup(ab);
 
-	dp->reo_cmd_cache_flush_count = 0;
+	mutex_init(&dp->link_peer_rhash_tbl_lock);
 
 	ret = ath12k_dp_link_peer_rhash_tbl_init(dp);
 	if (ret) {
@@ -1545,99 +1494,12 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 		return ret;
 	}
 
-	ret = ath12k_wbm_idle_ring_setup(ab, &n_link_desc);
-	if (ret) {
-		ath12k_warn(ab, "failed to setup wbm_idle_ring: %d\n", ret);
-		goto rhash_destroy;
-	}
-
-	srng = &ab->hal.srng_list[dp->wbm_idle_ring.ring_id];
-
-	ret = ath12k_dp_link_desc_setup(ab, dp->link_desc_banks,
-					srng, n_link_desc);
-	if (ret) {
-		ath12k_warn(ab, "failed to setup link desc: %d\n", ret);
-		goto fail_wbm_idle_ring_cleanup;
-	}
-
-	ret = ath12k_dp_cc_init(ab);
-
-	if (ret) {
-		ath12k_warn(ab, "failed to setup cookie converter %d\n", ret);
-		goto fail_link_desc_cleanup;
-	}
-	ret = ath12k_dp_init_bank_profiles(ab);
-	if (ret) {
-		ath12k_warn(ab, "failed to setup bank profiles %d\n", ret);
-		goto fail_hw_cc_cleanup;
-	}
-
-	ret = ath12k_dp_srng_common_setup(ab);
-	if (ret)
-		goto fail_dp_bank_profiles_cleanup;
-
-	size = ab->hal.hal_wbm_release_ring_tx_size *
-	       ath12k_dp_tx_comp_ring_size(dp_params);
-
-	ret = ath12k_dp_reoq_lut_setup(ab);
-	if (ret) {
-		ath12k_warn(ab, "failed to setup reoq table %d\n", ret);
-		goto fail_cmn_srng_cleanup;
-	}
-
-	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
-		dp->tx_ring[i].tcl_data_ring_id = i;
-
-		dp->tx_ring[i].tx_status_head = 0;
-		dp->tx_ring[i].tx_status_tail =
-			ath12k_dp_tx_comp_ring_size(dp_params) - 1;
-		dp->tx_ring[i].tx_status = kmalloc(size, GFP_KERNEL);
-		if (!dp->tx_ring[i].tx_status) {
-			ret = -ENOMEM;
-			goto fail_tx_status_free;
-		}
-	}
-
-	for (i = 0; i < ab->hal.hal_params->dscp_tid_map_tbl_max_entries; i++)
-		ath12k_hal_tx_set_dscp_tid_map(ab, i);
-
-	ret = ath12k_dp_rx_alloc(ab);
-	if (ret)
-		goto fail_dp_rx_free;
-
-	/* Init any SOC level resource for DP */
-
-	return 0;
-
-fail_dp_rx_free:
-	ath12k_dp_rx_free(ab);
-
-fail_tx_status_free:
-	ath12k_dp_tx_status_free(dp);
-	ath12k_dp_reoq_lut_addr_reset(dp);
-	ath12k_dp_reoq_lut_cleanup(ab);
-
-fail_cmn_srng_cleanup:
-	ath12k_dp_srng_common_cleanup(ab);
-
-fail_dp_bank_profiles_cleanup:
-	ath12k_dp_deinit_bank_profiles(ab);
-
-fail_hw_cc_cleanup:
-	ath12k_dp_cc_cleanup(ab);
-
-fail_link_desc_cleanup:
-	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks);
-fail_wbm_idle_ring_cleanup:
-	ath12k_wbm_idle_ring_cleanup(ab);
-rhash_destroy:
-	ath12k_dp_link_peer_rhash_tbl_destroy(dp);
-
 	return ret;
 }
 
 void ath12k_dp_cmn_device_deinit(struct ath12k_dp *dp)
 {
+	ath12k_dp_arch_device_deinit(dp);
 	ath12k_dp_cleanup(dp->ab);
 }
 
@@ -1649,6 +1511,12 @@ int ath12k_dp_cmn_device_init(struct ath12k_dp *dp)
 	if (ret)
 		return ret;
 
+	ret = ath12k_dp_arch_device_init(dp);
+	if (ret) {
+		ath12k_dp_cleanup(dp->ab);
+		return ret;
+	}
+
 	return 0;
 }
 
@@ -1686,3 +1554,4 @@ void ath12k_dp_reoq_lut_addr_reset(struct ath12k_dp *dp)
 	if (dp->ml_reoq_lut.vaddr_unaligned)
 		ath12k_hal_write_ml_reoq_lut_addr(ab, 0);
 }
+EXPORT_SYMBOL(ath12k_dp_reoq_lut_addr_reset);
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index 7a16aa74d624..884f01af844a 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -427,6 +427,8 @@ struct ath12k_dp_arch_ops {
 	int (*get_peer_holq)(struct ath12k_dp *dp, struct ath12k_dp_hw *dp_hw,
 			     u8 *addr,
 			     struct ath12k_wmi_peer_assoc_holq_arg *holq_args);
+	int (*device_init)(struct ath12k_dp *dp);
+	void (*device_deinit)(struct ath12k_dp *dp);
 };
 
 struct ath12k_device_dp_tx_err_stats {
@@ -664,6 +666,9 @@ int ath12k_dp_arch_rx_tid_delete_handler(struct ath12k_dp *dp,
 	return dp->ops->rx_tid_delete_handler(dp->ab, rx_tid);
 }
 
+int ath12k_dp_arch_device_init(struct ath12k_dp *dp);
+void ath12k_dp_arch_device_deinit(struct ath12k_dp *dp);
+
 static inline void ath12k_dp_get_mac_addr(u32 addr_l32, u16 addr_h16, u8 *addr)
 {
 	memcpy(addr, &addr_l32, 4);
@@ -849,4 +854,14 @@ struct ath12k_rx_desc_info *ath12k_dp_get_rx_desc(struct ath12k_dp *dp,
 struct ath12k_tx_desc_info *ath12k_dp_get_tx_desc(struct ath12k_dp *dp,
 						  u32 desc_id);
 void ath12k_dp_reoq_lut_addr_reset(struct ath12k_dp *dp);
+void ath12k_dp_deinit_bank_profiles(struct ath12k_base *ab);
+int ath12k_dp_init_bank_profiles(struct ath12k_base *ab);
+void ath12k_dp_srng_common_cleanup(struct ath12k_base *ab);
+int ath12k_dp_srng_common_setup(struct ath12k_base *ab);
+void ath12k_dp_reoq_lut_cleanup(struct ath12k_base *ab);
+void ath12k_dp_cc_cleanup(struct ath12k_base *ab);
+int ath12k_dp_cc_init(struct ath12k_base *ab);
+int ath12k_dp_reoq_lut_setup(struct ath12k_base *ab);
+int ath12k_wbm_idle_ring_setup(struct ath12k_base *ab, u32 *n_link_desc);
+void ath12k_wbm_idle_ring_cleanup(struct ath12k_base *ab);
 #endif
diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index ba1f10e24557..f9554daa3e4b 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -231,8 +231,7 @@ static int ath12k_dp_rxdma_mon_ring_buf_setup(struct ath12k_base *ab,
 	return 0;
 }
 
-static int ath12k_dp_rxdma_ring_buf_setup(struct ath12k_base *ab,
-					  struct dp_rxdma_ring *rx_ring)
+int ath12k_dp_rxdma_ring_buf_setup(struct ath12k_base *ab, struct dp_rxdma_ring *rx_ring)
 {
 	LIST_HEAD(list);
 	int num_bufs;
@@ -247,20 +246,14 @@ static int ath12k_dp_rxdma_ring_buf_setup(struct ath12k_base *ab,
 
 	return 0;
 }
+EXPORT_SYMBOL(ath12k_dp_rxdma_ring_buf_setup);
 
-static int ath12k_dp_rxdma_buf_setup(struct ath12k_base *ab)
+static int ath12k_dp_mon_buf_setup(struct ath12k_base *ab)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	struct dp_rxdma_mon_ring *mon_ring;
 	int ret, i;
 
-	ret = ath12k_dp_rxdma_ring_buf_setup(ab, &dp->rx_refill_buf_ring);
-	if (ret) {
-		ath12k_warn(ab,
-			    "failed to setup HAL_RXDMA_BUF\n");
-		return ret;
-	}
-
 	if (ab->hw_params->rxdma1_enable) {
 		ret = ath12k_dp_rxdma_mon_ring_buf_setup(ab,
 							 &dp->rxdma_mon_buf_ring,
@@ -303,6 +296,7 @@ void ath12k_dp_rx_pdev_reo_cleanup(struct ath12k_base *ab)
 	for (i = 0; i < DP_REO_DST_RING_MAX; i++)
 		ath12k_dp_srng_cleanup(ab, &dp->reo_dst_ring[i]);
 }
+EXPORT_SYMBOL(ath12k_dp_rx_pdev_reo_cleanup);
 
 int ath12k_dp_rx_pdev_reo_setup(struct ath12k_base *ab)
 {
@@ -327,6 +321,7 @@ int ath12k_dp_rx_pdev_reo_setup(struct ath12k_base *ab)
 
 	return ret;
 }
+EXPORT_SYMBOL(ath12k_dp_rx_pdev_reo_setup);
 
 static int ath12k_dp_rx_pdev_srng_alloc(struct ath12k *ar)
 {
@@ -377,6 +372,19 @@ static void ath12k_dp_rx_tid_cleanup(struct ath12k_base *ab,
 	}
 }
 
+void ath12k_dp_rx_reo_cmd_list_setup(struct ath12k_base *ab)
+{
+	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
+
+	INIT_LIST_HEAD(&dp->reo_cmd_list);
+	INIT_LIST_HEAD(&dp->reo_cmd_cache_flush_list);
+	INIT_LIST_HEAD(&dp->reo_cmd_update_rx_queue_list);
+	spin_lock_init(&dp->reo_cmd_lock);
+	spin_lock_init(&dp->reo_rxq_flush_lock);
+
+	dp->reo_cmd_cache_flush_count = 0;
+}
+
 void ath12k_dp_rx_reo_cmd_list_cleanup(struct ath12k_base *ab)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
@@ -1579,30 +1587,24 @@ u64 ath12k_dp_rx_h_get_pn(struct ath12k_dp *dp, struct sk_buff *skb)
 }
 EXPORT_SYMBOL(ath12k_dp_rx_h_get_pn);
 
-void ath12k_dp_rx_free(struct ath12k_base *ab)
+void ath12k_dp_mon_rx_free(struct ath12k_base *ab)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
 	struct dp_srng *srng;
 	int i;
 
-	ath12k_dp_srng_cleanup(ab, &dp->rx_refill_buf_ring.refill_buf_ring);
-
-	for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
-		if (ab->hw_params->rx_mac_buf_ring)
-			ath12k_dp_srng_cleanup(ab, &dp->rx_mac_buf_ring[i]);
-		if (!ab->hw_params->rxdma1_enable) {
+	if (!ab->hw_params->rxdma1_enable) {
+		for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
 			srng = &dp->rx_mon_status_refill_ring[i].refill_buf_ring;
 			ath12k_dp_srng_cleanup(ab, srng);
 		}
 	}
 
-	for (i = 0; i < ab->hw_params->num_rxdma_dst_ring; i++)
-		ath12k_dp_srng_cleanup(ab, &dp->rxdma_err_dst_ring[i]);
-
 	ath12k_dp_srng_cleanup(ab, &dp->rxdma_mon_buf_ring.refill_buf_ring);
 
 	ath12k_dp_rxdma_buf_free(ab);
 }
+EXPORT_SYMBOL(ath12k_dp_mon_rx_free);
 
 void ath12k_dp_rx_pdev_free(struct ath12k_base *ab, int mac_id)
 {
@@ -1683,7 +1685,7 @@ int ath12k_dp_rx_htt_setup(struct ath12k_base *ab)
 	return 0;
 }
 
-int ath12k_dp_rx_alloc(struct ath12k_base *ab)
+int ath12k_dp_mon_rx_alloc(struct ath12k_base *ab)
 {
 	const struct ath12k_dp_profile_params *dp_params = &ab->profile_param->dp_params;
 	u32 monitor_buf_ring_size = ath12k_dp_rxdma_monitor_buf_ring_size(dp_params);
@@ -1694,39 +1696,6 @@ int ath12k_dp_rx_alloc(struct ath12k_base *ab)
 	idr_init(&dp->rxdma_mon_buf_ring.bufs_idr);
 	spin_lock_init(&dp->rxdma_mon_buf_ring.idr_lock);
 
-	ret = ath12k_dp_srng_setup(ab,
-				   &dp->rx_refill_buf_ring.refill_buf_ring,
-				   HAL_RXDMA_BUF, 0, 0,
-				   ath12k_dp_rxdma_buf_ring_size(dp_params));
-	if (ret) {
-		ath12k_warn(ab, "failed to setup rx_refill_buf_ring\n");
-		return ret;
-	}
-
-	if (ab->hw_params->rx_mac_buf_ring) {
-		for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
-			ret = ath12k_dp_srng_setup(ab,
-						   &dp->rx_mac_buf_ring[i],
-						   HAL_RXDMA_BUF, 1,
-						   i, DP_RX_MAC_BUF_RING_SIZE);
-			if (ret) {
-				ath12k_warn(ab, "failed to setup rx_mac_buf_ring %d\n",
-					    i);
-				return ret;
-			}
-		}
-	}
-
-	for (i = 0; i < ab->hw_params->num_rxdma_dst_ring; i++) {
-		ret = ath12k_dp_srng_setup(ab, &dp->rxdma_err_dst_ring[i],
-					   HAL_RXDMA_DST, 0, i,
-					   DP_RXDMA_ERR_DST_RING_SIZE);
-		if (ret) {
-			ath12k_warn(ab, "failed to setup rxdma_err_dst_ring %d\n", i);
-			return ret;
-		}
-	}
-
 	if (ab->hw_params->rxdma1_enable) {
 		ret = ath12k_dp_srng_setup(ab,
 					   &dp->rxdma_mon_buf_ring.refill_buf_ring,
@@ -1755,7 +1724,7 @@ int ath12k_dp_rx_alloc(struct ath12k_base *ab)
 		}
 	}
 
-	ret = ath12k_dp_rxdma_buf_setup(ab);
+	ret = ath12k_dp_mon_buf_setup(ab);
 	if (ret) {
 		ath12k_warn(ab, "failed to setup rxdma ring\n");
 		return ret;
@@ -1763,6 +1732,7 @@ int ath12k_dp_rx_alloc(struct ath12k_base *ab)
 
 	return 0;
 }
+EXPORT_SYMBOL(ath12k_dp_mon_rx_alloc);
 
 int ath12k_dp_rx_pdev_alloc(struct ath12k_base *ab, int mac_id)
 {
diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.h b/drivers/net/wireless/ath/ath12k/dp_rx.h
index a78efa1d9569..011d61b8d447 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.h
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.h
@@ -230,13 +230,16 @@ void ath12k_dp_rx_peer_tid_delete(struct ath12k *ar,
 int ath12k_dp_rx_peer_tid_setup(struct ath12k *ar, const u8 *peer_mac, int vdev_id,
 				u8 tid, u32 ba_win_sz, u16 ssn,
 				enum hal_pn_type pn_type);
+int ath12k_dp_rxdma_ring_buf_setup(struct ath12k_base *ab,
+				   struct dp_rxdma_ring *rx_ring);
 int ath12k_dp_rx_pdev_reo_setup(struct ath12k_base *ab);
 void ath12k_dp_rx_pdev_reo_cleanup(struct ath12k_base *ab);
 int ath12k_dp_rx_htt_setup(struct ath12k_base *ab);
-int ath12k_dp_rx_alloc(struct ath12k_base *ab);
-void ath12k_dp_rx_free(struct ath12k_base *ab);
+int ath12k_dp_mon_rx_alloc(struct ath12k_base *ab);
+void ath12k_dp_mon_rx_free(struct ath12k_base *ab);
 int ath12k_dp_rx_pdev_alloc(struct ath12k_base *ab, int pdev_idx);
 void ath12k_dp_rx_pdev_free(struct ath12k_base *ab, int pdev_idx);
+void ath12k_dp_rx_reo_cmd_list_setup(struct ath12k_base *ab);
 void ath12k_dp_rx_reo_cmd_list_cleanup(struct ath12k_base *ab);
 int ath12k_dp_rx_bufs_replenish(struct ath12k_dp *dp,
 				struct dp_rxdma_ring *rx_ring,
diff --git a/drivers/net/wireless/ath/ath12k/hal.c b/drivers/net/wireless/ath/ath12k/hal.c
index 2a97fe4c05ed..9b9936f6cf0d 100644
--- a/drivers/net/wireless/ath/ath12k/hal.c
+++ b/drivers/net/wireless/ath/ath12k/hal.c
@@ -55,6 +55,7 @@ void ath12k_hal_tx_set_dscp_tid_map(struct ath12k_base *ab, int id)
 {
 	ab->hal.ops->tx_set_dscp_tid_map(ab, id);
 }
+EXPORT_SYMBOL(ath12k_hal_tx_set_dscp_tid_map);
 
 void ath12k_hal_tx_configure_bank_register(struct ath12k_base *ab,
 					   u32 bank_config, u8 bank_id)
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp.c b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
index fbdcb5bf05ab..6cc98fe96959 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp.c
@@ -140,6 +140,293 @@ static int ath12k_wifi7_dp_service_srng(struct ath12k_dp *dp,
 	return tot_work_done;
 }
 
+static int ath12k_wifi7_dp_rx_ring_setup(struct ath12k_dp *dp)
+{
+	const struct ath12k_dp_profile_params *dp_params;
+	struct ath12k_base *ab = dp->ab;
+	int i, ret;
+
+	dp_params = &ab->profile_param->dp_params;
+
+	ret = ath12k_dp_rx_pdev_reo_setup(ab);
+	if (ret) {
+		ath12k_err(ab,
+			   "failed to initialize reo destination rings: %d\n",
+			   ret);
+		return ret;
+	}
+
+	ret = ath12k_dp_srng_setup(ab, &dp->rx_rel_ring, HAL_WBM2SW_RELEASE,
+				   HAL_WBM2SW_REL_ERR_RING_NUM, 0,
+				   ath12k_dp_rx_release_ring_size(dp_params));
+	if (ret) {
+		ath12k_warn(ab, "failed to set up rx_rel ring :%d\n", ret);
+		goto err_reo_cleanup;
+	}
+
+	ret = ath12k_dp_srng_setup(ab,
+				   &dp->rx_refill_buf_ring.refill_buf_ring,
+				   HAL_RXDMA_BUF, 0, 0,
+				   ath12k_dp_rxdma_buf_ring_size(dp_params));
+	if (ret) {
+		ath12k_warn(ab, "failed to setup rx_refill_buf_ring\n");
+		goto err_rx_rel_ring_cleanup;
+	}
+
+	if (ab->hw_params->rx_mac_buf_ring) {
+		for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++) {
+			ret = ath12k_dp_srng_setup(ab,
+						   &dp->rx_mac_buf_ring[i],
+						   HAL_RXDMA_BUF, 1,
+						   i, DP_RX_MAC_BUF_RING_SIZE);
+			if (ret) {
+				ath12k_warn(ab,
+					    "failed to setup rx_mac_buf_ring %d\n",
+					    i);
+				goto err_mac_buf_ring_cleanup;
+			}
+		}
+	}
+
+	for (i = 0; i < ab->hw_params->num_rxdma_dst_ring; i++) {
+		ret = ath12k_dp_srng_setup(ab, &dp->rxdma_err_dst_ring[i],
+					   HAL_RXDMA_DST, 0, i,
+					   DP_RXDMA_ERR_DST_RING_SIZE);
+		if (ret) {
+			ath12k_warn(ab,
+				    "failed to setup rxdma_err_dst_ring %d\n",
+				    i);
+			goto err_rxdma_dst_ring_cleanup;
+		}
+	}
+
+	ret = ath12k_dp_rxdma_ring_buf_setup(ab, &dp->rx_refill_buf_ring);
+	if (ret) {
+		ath12k_warn(ab, "failed to setup HAL_RXDMA_BUF\n");
+		goto err_rxdma_dst_ring_cleanup;
+	}
+
+	return 0;
+
+err_rxdma_dst_ring_cleanup:
+	for (i = 0; i < ab->hw_params->num_rxdma_dst_ring; i++)
+		ath12k_dp_srng_cleanup(ab, &dp->rxdma_err_dst_ring[i]);
+err_mac_buf_ring_cleanup:
+	if (ab->hw_params->rx_mac_buf_ring) {
+		for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++)
+			ath12k_dp_srng_cleanup(ab, &dp->rx_mac_buf_ring[i]);
+	}
+	ath12k_dp_srng_cleanup(ab, &dp->rx_refill_buf_ring.refill_buf_ring);
+err_rx_rel_ring_cleanup:
+	ath12k_dp_srng_cleanup(ab, &dp->rx_rel_ring);
+err_reo_cleanup:
+	ath12k_dp_rx_pdev_reo_cleanup(ab);
+	return ret;
+}
+
+static void ath12k_wifi7_dp_rx_ring_cleanup(struct ath12k_dp *dp)
+{
+	struct ath12k_base *ab = dp->ab;
+	int i;
+
+	for (i = 0; i < ab->hw_params->num_rxdma_dst_ring; i++)
+		ath12k_dp_srng_cleanup(ab, &dp->rxdma_err_dst_ring[i]);
+
+	if (ab->hw_params->rx_mac_buf_ring) {
+		for (i = 0; i < ab->hw_params->num_rxdma_per_pdev; i++)
+			ath12k_dp_srng_cleanup(ab, &dp->rx_mac_buf_ring[i]);
+	}
+
+	ath12k_dp_srng_cleanup(ab, &dp->rx_refill_buf_ring.refill_buf_ring);
+	ath12k_dp_srng_cleanup(ab, &dp->rx_rel_ring);
+	ath12k_dp_rx_pdev_reo_cleanup(ab);
+}
+
+static void ath12k_wifi7_dp_tx_ring_cleanup(struct ath12k_dp *dp)
+{
+	struct ath12k_base *ab = dp->ab;
+	int i;
+
+	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
+		ath12k_dp_srng_cleanup(ab, &dp->tx_ring[i].tcl_comp_ring);
+		ath12k_dp_srng_cleanup(ab, &dp->tx_ring[i].tcl_data_ring);
+	}
+}
+
+static int ath12k_wifi7_dp_tx_ring_setup(struct ath12k_dp *dp)
+{
+	const struct ath12k_hal_tcl_to_comp_rbm_map *map;
+	const struct ath12k_dp_profile_params *dp_params;
+	struct ath12k_base *ab = dp->ab;
+	int i, ret, tx_comp_ring_num;
+
+	dp_params = &ab->profile_param->dp_params;
+	map = ab->hal.tcl_to_comp_rbm_map;
+
+	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
+		tx_comp_ring_num = map[i].comp_ring_num;
+
+		ret = ath12k_dp_srng_setup(ab, &dp->tx_ring[i].tcl_data_ring,
+					   HAL_TCL_DATA, i, 0,
+					   DP_TCL_DATA_RING_SIZE);
+		if (ret) {
+			ath12k_warn(ab, "failed to set up tcl_data ring (%d) :%d\n",
+				    i, ret);
+			goto err;
+		}
+
+		ret = ath12k_dp_srng_setup(ab, &dp->tx_ring[i].tcl_comp_ring,
+					   HAL_WBM2SW_RELEASE, tx_comp_ring_num, 0,
+					   ath12k_dp_tx_comp_ring_size(dp_params));
+		if (ret) {
+			ath12k_warn(ab, "failed to set up tcl_comp ring (%d) :%d\n",
+				    tx_comp_ring_num, ret);
+			goto err;
+		}
+	}
+
+	return 0;
+err:
+	ath12k_wifi7_dp_tx_ring_cleanup(dp);
+	return ret;
+}
+
+static void ath12k_wifi7_dp_tx_status_free(struct ath12k_dp *dp)
+{
+	struct ath12k_base *ab = dp->ab;
+	int i;
+
+	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
+		kfree(dp->tx_ring[i].tx_status);
+		dp->tx_ring[i].tx_status = NULL;
+	}
+}
+
+static void ath12k_wifi7_dp_device_deinit(struct ath12k_dp *dp)
+{
+	struct ath12k_base *ab = dp->ab;
+
+	ath12k_dp_mon_rx_free(ab);
+	ath12k_wifi7_dp_tx_status_free(dp);
+	ath12k_dp_reoq_lut_cleanup(ab);
+	ath12k_wifi7_dp_rx_ring_cleanup(dp);
+	ath12k_wifi7_dp_tx_ring_cleanup(dp);
+	ath12k_dp_srng_common_cleanup(ab);
+	ath12k_dp_deinit_bank_profiles(ab);
+	ath12k_dp_cc_cleanup(ab);
+	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks);
+	ath12k_wbm_idle_ring_cleanup(ab);
+}
+
+static int ath12k_wifi7_dp_device_init(struct ath12k_dp *dp)
+{
+	const struct ath12k_dp_profile_params *dp_params;
+	struct ath12k_base *ab = dp->ab;
+	struct hal_srng *srng;
+	u32 n_link_desc;
+	size_t size;
+	int ret;
+	int i;
+
+	dp_params = &ab->profile_param->dp_params;
+
+	ret = ath12k_wbm_idle_ring_setup(ab, &n_link_desc);
+	if (ret) {
+		ath12k_warn(ab, "failed to setup wbm_idle_ring: %d\n", ret);
+		return ret;
+	}
+
+	srng = &ab->hal.srng_list[dp->wbm_idle_ring.ring_id];
+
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
+	ret = ath12k_dp_srng_common_setup(ab);
+	if (ret)
+		goto fail_dp_bank_profiles_cleanup;
+
+	ret = ath12k_wifi7_dp_tx_ring_setup(dp);
+	if (ret) {
+		ath12k_warn(ab, "failed to set up tx rings: %d\n", ret);
+		goto fail_cmn_srng_cleanup;
+	}
+
+	ret = ath12k_wifi7_dp_rx_ring_setup(dp);
+	if (ret) {
+		ath12k_warn(ab, "failed to set up rx rings: %d\n", ret);
+		goto fail_tx_ring_cleanup;
+	}
+
+	ret = ath12k_dp_reoq_lut_setup(ab);
+	if (ret) {
+		ath12k_warn(ab, "failed to setup reoq table %d\n", ret);
+		goto fail_rx_ring_cleanup;
+	}
+
+	size = ab->hal.hal_wbm_release_ring_tx_size *
+	       ath12k_dp_tx_comp_ring_size(dp_params);
+
+	for (i = 0; i < ab->hw_params->max_tx_ring; i++) {
+		dp->tx_ring[i].tcl_data_ring_id = i;
+
+		dp->tx_ring[i].tx_status_head = 0;
+		dp->tx_ring[i].tx_status_tail =
+			ath12k_dp_tx_comp_ring_size(dp_params) - 1;
+		dp->tx_ring[i].tx_status = kmalloc(size, GFP_KERNEL);
+		if (!dp->tx_ring[i].tx_status) {
+			ret = -ENOMEM;
+			goto fail_tx_status_free;
+		}
+	}
+
+	for (i = 0; i < ab->hal.hal_params->dscp_tid_map_tbl_max_entries; i++)
+		ath12k_hal_tx_set_dscp_tid_map(ab, i);
+
+	ret = ath12k_dp_mon_rx_alloc(ab);
+	if (ret)
+		goto fail_dp_rx_free;
+
+	return 0;
+
+fail_dp_rx_free:
+	ath12k_dp_mon_rx_free(ab);
+fail_tx_status_free:
+	ath12k_wifi7_dp_tx_status_free(dp);
+	ath12k_dp_reoq_lut_addr_reset(dp);
+	ath12k_dp_reoq_lut_cleanup(ab);
+fail_rx_ring_cleanup:
+	ath12k_wifi7_dp_rx_ring_cleanup(dp);
+fail_tx_ring_cleanup:
+	ath12k_wifi7_dp_tx_ring_cleanup(dp);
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
 static const struct ath12k_dp_arch_ops ath12k_wifi7_dp_arch_ops = {
 	.service_srng = ath12k_wifi7_dp_service_srng,
 	.tx_get_vdev_bank_config = ath12k_wifi7_dp_tx_get_vdev_bank_config,
@@ -156,9 +443,10 @@ static const struct ath12k_dp_arch_ops ath12k_wifi7_dp_arch_ops = {
 	.rx_tid_delete_handler = ath12k_wifi7_dp_rx_tid_delete_handler,
 	.peer_create = ath12k_wifi7_dp_peer_create,
 	.peer_delete = ath12k_wifi7_dp_peer_delete,
+	.device_init = ath12k_wifi7_dp_device_init,
+	.device_deinit = ath12k_wifi7_dp_device_deinit,
 };
 
-/* TODO: remove export once this file is built with wifi7 ko */
 struct ath12k_dp *ath12k_wifi7_dp_device_alloc(struct ath12k_base *ab)
 {
 	struct ath12k_dp *dp;

