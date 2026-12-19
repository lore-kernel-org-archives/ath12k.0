Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFCC606A33F
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 02:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lrNP79A6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiJmfIQc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ct/NGgtO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=; b=lrNP79A6lVpTcb
	HWOjh9JVRs6wPuy/sa6XNZMXme4rM1hgcZ0u2B54RRq6W31LC/5dqe5O1TzBF2pH4o4yEGMlKlxBe
	+cGookcNRY2cqQM/RFtXY5mw28LKScqZIAiFep49WIAO7lbi2Mj2aygu1JuXlyCKAKVwZnKzKq+Ck
	2Ty3HWY4dpFrmGV/BZKX6V06Z1haDry/3ese7Z/bsbX0DkixwX1Fle99czueV43xlBLP2RCzrmn0w
	XffcZl5urXbTudiArnSdDEUYKvSYfJCoyDTmaxXUMraPEan56d6RKtTj0Nbd4Nexm4j2yXuq8d0aM
	F1Rwd0okqY7mNH1kad9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek05-00000003vSP-0aYU;
	Sat, 19 Dec 2026 02:16:45 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejzo-00000003vNa-2oI8
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 02:16:42 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQmPR862788
	for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 02:16:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=; b=oiJmfIQcirN/7/Qv
	PRcf38wQp0EfTEZA2r+Z5AT27aU9Ez46rauBTGJI9eMZ2MkRkfoFRqrtqvIaECD2
	+r5GcFbs1LgKBhaU+Pw1/FPSK4RNwRxwmpKoAuISdwbvkguTm5ANQx0bvfPliPVo
	L7jGdxYq3Qk0lCemOSdUKFEwcZQQB1AWbbQNqrEGx157j2uVK6tHf+YHwzG1hxlE
	hc4wX59v/IyznoeBcvTnntiAxZVUXUkmYxN7FBm+RsIZB5BO9IEyKqGeA5K5XWt3
	nKm1WVanby3PhEcqDMOskPZIFRyHr1kwOBXWnWOUK4TP87p+xaebwsi03LnU7mNK
	+Rkxag==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbc6w5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 02:16:27 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f583ef6a8cso3429115ad.1
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 18:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646587; x=1798251387; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=;
        b=Ct/NGgtOnnvdX4t5GTEb6QZdQpARMZvd/pS7iclfjj22l44aTqR2tjPUSaOhA4DgWK
         Fkg2/DINH80KuB7LQUpxNJdR1XPNAMbMhaV+OhKl/URDz1ryz4hk1g6gQbwMsvSL0zbB
         qr3rl6EGUNL0eti8k6Quf7P7JBJfBArMKewYkl3f4hZrR3ZyTA41JXaKa+qt5NM6CIXf
         llHYpLXlU8U2XGbHUOngw9m4DpiLovPQL3kdGkeV0CwMrExpdpXu6h0VNrnbtk5oGa77
         aKoZ3j79PMNLxrE3NGVrlRTfLNp7S/8fQO9voKwW7EQVdORCbHnPXrVc433kQ5lY3BcV
         AI/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646587; x=1798251387;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L+sjwdgGH0CpkGmQC2p2SXRAujDz4gEKcSfiEHxF5yw=;
        b=mCpliKJnqrkkGRtdEb+Mf38/h8hoEproosStLDB2wkmEwq1vMEXNKf2y4WynmYWtXg
         IAH4te7GIU983lihzWsS13RqnJGaRZGSiSKw4gTmS74xEyyQhmG+3MmR9EyeVzTxxbm2
         scTCajHNmxUKOyPBhpv2PsiopMSCJY4MKUdTCyvKM1Ll9yboYvDt8i44Pnp4DIeJ5WiU
         loyUM7hsdWycVjK2DR0tAsUThnYMpxq3O+ETmvr5f0mRcvU+hgK9+RftjSUJhEzkxEuu
         HQYdpXq+GBnnRSAAwjnX3m/4e+J7Dv90KzvCFB3NmVOA9nm9D5h2rofgCoafZmjB7DDN
         4qyg==
X-Forwarded-Encrypted: i=1; AL+hErFB1LcUhtWKO266z/LcWQIkugxIO4egNjiS59aXEEFr+vCRDNZt0GtJtY5NPnUWIZPRj/kKnh0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGwOMdItgFnLZG4A8e45xsGNfIPXdkqQNuJ/XcvS5+WvyjvIgk+
	ylIq9KtME2iR4OKvFdSnn99egSN+Njy161WHV1YtqVQreZSRnEWe/tThzL5VEkMka+xiFr9Anxa
	gdSZuO4MEKO+2Nu6O6w3X2prkHQf8c2fU5TI+d8kP/mOHkuT2mqbutAobuFMRB3P0
X-Gm-Gg: AZFdTZc52gw99mNg0REJWOzVrC0ot9U7zt9Wmw1tXBDF8DtznhGVOqRFD0GxThFbPGQ
	FeQ/0iJHUm9GtY/qpSdn/XJvUfaw/hPnapPpHD7ZNKdWHwHMBsKjbsnI6FLkt4F8pngf7vTmOpb
	FfOVPpgTAMZhcewlKmp71pwK4WjhQxo2a+kjUTc74kSLww16+WikgleogL4WCHNnnMfJGiVSuyB
	3uoK8eYoyArZtnM7BpqpM2lWuTaAPYOXNF5ywO0YxBOGy3BQCglRXqZzdo70fkAwc5+izEvGHAj
	2/f5L5vAnRFO5O7aNgm2d4gJ+7zoo9JKtZYwXr7Wg05AU6xGPCQKX24/pHEt+R/ZiUbDeECnbKH
	Wf6Mh0ILrl5Gs2mb3/Vk0S15AjfGbh5NwUdjPY5EW9M6gFHyHqYTJlo0SzDR2nhveSYc2gH58Pv
	d4KFfWUMjMyYmQ3omLW3k=
X-Received: by 2002:a17:903:1a08:b0:2f5:47c4:7f84 with SMTP id d9443c01a7336-2f58ccbd1cdmr2746595ad.34.1797646586657;
        Fri, 18 Dec 2026 18:16:26 -0800 (PST)
X-Received: by 2002:a17:903:1a08:b0:2f5:47c4:7f84 with SMTP id d9443c01a7336-2f58ccbd1cdmr2746445ad.34.1797646586177;
        Fri, 18 Dec 2026 18:16:26 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:25 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:45:57 +0530
Subject: [PATCH v7 1/8] PCI/bwctrl: Set host bridge OPP around link
 retraining
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-bwscale-v7-1-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=4115;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=n/co0BdSPMyk04HJHcrcEygQbaWj9Bss+uLstRUZ7h0=;
 b=Y4GueaumNvDmKZeEZWUM9d91HHnzH8mvuLUuLxsAJsCta7rDWtpKgm89wVCbVjnEFMxsD0oNP
 GSufIAleOfWCLZpEDe9D8NSll9HHDWIKDZ0majrb6Bblh9MP48sX9k0
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: xO5m1BACVBQ150umY60JNZEgOJwoCbcU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXynpKO7ldNfn9
 5eqfYtTTkmps7uxZcdxj/31OzMeNaPL3X4bwF6dh3jxlVLaaBzDqqn/BKAglKEwFMfkEs8oPjUQ
 0raoBDHzngxR+tfO+30LrOP6z6bvLuU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX74wnbw+PoN27
 US3hJmc+BzXe1XzaTZw7x3nqwlEvEJ0pCJZL+1nhKZycLwoLTSpdLeMwV85FcD2lF9npw/RR59U
 ttxpxRZCtmYeaN9ttji2BwN3mVB62LM3BcwNIpQn/zNzwVzeG4zrhFT9VdGzuRD1DAa9/jF1pH6
 kPWRD9o7EMDNyGYQlEYdKb+lyo6vhT/vA7Y0tkuX6ZdxrnZLRwbyh29oHDheWLjXeRnsVJS668h
 ZiI2siaZ71v3wYN0xyKzlZIIt90BJb5ueMixEHVS3f3JDkQ2ponKLJvZ8AtREn/7bc0SUSPVZ4u
 fTw45r1WtqFzxvrtI5pMMwBS5UztsVup8XDDcuUgMeuYIxcBtdmHkEdY6f/OhPFATp6iCS71KyC
 cDOhzQOr3TaPjdY1lSEr8d0XyLkwyI/7O3x6i3OaFMo1x7vB6PRlWl4xzMcAQKo8AiyZo9R6ajo
 69by0Yyu0J7FJcTmDGA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25e8fb cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=hUa5GYndBBsDDOPyP6wA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: xO5m1BACVBQ150umY60JNZEgOJwoCbcU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_181638_648613_3CCF8DB3 
X-CRM114-Status: GOOD (  18.89  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCIe host bridge devices may need their operating point raised before
retraining to a higher link speed so that hardware resources (e.g., RPMh
votes on Qualcomm platforms) are available at the requested data rate.
After retraining, the operating point must be updated to reflect the
actual negotiated speed.

Add pcie_set_opp() to look up an OPP on the host bridge parent device
using a key of (total link rate in kHz, LNKCTL2 Target Link Speed
level). The total link rate is the per-lane rate multiplied by the
link width, so that OPP tables can carry separate entries per generation
and width, e.g. Gen 3 x1 and Gen 3 x2.

In pcie_set_target_speed(), call pcie_set_opp() before retraining only
when upscaling (speed_req > cur_bus_speed), since only raising the
operating point requires pre-staging hardware.  After retraining, call
pcie_set_opp() unconditionally with the actual cur_bus_speed to settle
the votes.  Both calls are skipped for downstream ports of PCIe switches,
as those are outside the host controller's scope.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Tested-by: Val Packett <val@packett.cool> # x1e80100-dell-latitude-7455
---
 drivers/pci/pcie/bwctrl.c | 45 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index 3b1122461ffd..1c52559244dd 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -28,9 +28,11 @@
 #include <linux/mutex.h>
 #include <linux/pci.h>
 #include <linux/pci-bwctrl.h>
+#include <linux/pm_opp.h>
 #include <linux/rwsem.h>
 #include <linux/slab.h>
 #include <linux/types.h>
+#include <linux/units.h>
 
 #include "../pci.h"
 #include "portdrv.h"
@@ -98,6 +100,37 @@ static int pcie_bwctrl_change_speed(struct pci_dev *port, u16 target_speed, bool
 	return pcie_retrain_link(port, use_lt);
 }
 
+static int pcie_set_opp(struct pci_dev *pdev, struct pci_host_bridge *host,
+			enum pci_bus_speed speed)
+{
+	struct device *dev = host->dev.parent;
+	struct dev_pm_opp_key key = {};
+	int ret, freq_mbps, width;
+	unsigned long freq_kbps;
+	struct dev_pm_opp *opp;
+	u16 lnksta;
+
+	pcie_capability_read_word(pdev, PCI_EXP_LNKSTA, &lnksta);
+	width = FIELD_GET(PCI_EXP_LNKSTA_NLW, lnksta);
+
+	freq_mbps = pcie_dev_speed_mbps(speed);
+	if (freq_mbps < 0)
+		return -EINVAL;
+
+	freq_kbps = freq_mbps * KILO * width;
+	key.freq = freq_kbps;
+	key.level = pci_bus_speed2lnkctl2(speed);
+	opp = dev_pm_opp_find_key_exact(dev, &key, true);
+	if (!IS_ERR(opp)) {
+		ret = dev_pm_opp_set_opp(dev, opp);
+		if (ret)
+			dev_err(dev, "Failed to set OPP for freq (%lu): %d\n",
+				freq_kbps, ret);
+		dev_pm_opp_put(opp);
+	}
+	return 0;
+}
+
 /**
  * pcie_set_target_speed - Set downstream Link Speed for PCIe Port
  * @port:	PCIe Port
@@ -118,6 +151,8 @@ static int pcie_bwctrl_change_speed(struct pci_dev *port, u16 target_speed, bool
 int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 			  bool use_lt)
 {
+	struct pci_host_bridge *host = pci_find_host_bridge(port->bus);
+	bool is_rootbus = pci_is_root_bus(port->bus);
 	struct pci_bus *bus = port->subordinate;
 	u16 target_speed;
 	int ret;
@@ -130,6 +165,13 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 
 	target_speed = pcie_bwctrl_select_speed(port, speed_req);
 
+	/*
+	 * Host Bridge resources may need to be scaled for targeted speed
+	 * otherwise link might not come up at requested speed.
+	 */
+	if (bus && is_rootbus && host && speed_req > bus->cur_bus_speed)
+		pcie_set_opp(port, host, speed_req);
+
 	scoped_guard(rwsem_read, &pcie_bwctrl_setspeed_rwsem) {
 		struct pcie_bwctrl_data *data = port->link_bwctrl;
 
@@ -154,6 +196,9 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 	    !list_empty(&bus->devices))
 		ret = -EAGAIN;
 
+	if (bus && is_rootbus && host)
+		pcie_set_opp(port, host, bus->cur_bus_speed);
+
 	return ret;
 }
 

-- 
2.34.1


