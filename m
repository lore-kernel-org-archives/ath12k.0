Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF71606A32F
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 02:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Za+AX/0U;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iTf1fDIJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RNqgAQOE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hJc4jIEqbN1Orkdo3vpZjeyJwUDU+LJXuz4zm/q5avQ=; b=Za+AX/0UNgJBtX
	PCQyiqm2RLSwDKoTHFs3UQ4RIbAwSlAtyoPjC2hz7xO1ctIuoz04PJJ4GwjqwOlPei50+KMPPojKZ
	mpo0qNAgg3OjmB36Gb6CTJohRPmfmWsQ2HadA9rdRwb2715kuS16pSnaVjCM6c1CtFBmbDS26JjPE
	EAQnzI9wLO3dgksaxFI1HvKTkBM7ByLpXoGIAjddwmLKb0ie5B/0e5loLuAsTpjUuc3fSbCEdTki+
	lhQD7H3kmLSBnw3eUC8B/hva3XhPauGw1CuD9GnXW+kAjyS0mu8wv6fhdJFZZ5cMoVIzsC2pTSBka
	nV4Pynszcru2Biy+yZNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek07-00000003vUQ-0Yj8;
	Sat, 19 Dec 2026 02:16:47 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejzv-00000003vNm-3HDy
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 02:16:43 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRP2q638219
	for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 02:16:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hJc4jIEqbN1Orkdo3vpZjeyJwUDU+LJXuz4zm/q5avQ=; b=iTf1fDIJOaCf0Ly/
	1B16jXyNMUynTyFHKDMGqa8ZD3J1c2lczVFLfFNjJAXzOxkigIn3pWD/8v/gUJI9
	cJCkFY4HndhNb/sWsy76kyIBxQBr5H2ClWkIuImQ6wb/nEorbN7h35+BBKsk3sPk
	a8h2cbR0HEnVvhPnGx21nQzsRiR4X8407ySy74ag7V7DR6A085szYrk7+wrvz9PV
	mRV3a23bK4G6itxbMcbVUImXVq2HZWoJ0BOqqFGdDSdN4OWpUDL4EJWMvD2+4pzp
	iOZkd/AZGMJWY3FTuE98FvAxfUKDSaBHfjbQN7xHqyiTSY2bqLrEcW4ryi8NLaaq
	3JtdAQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryk9sy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 02:16:34 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f033dc37cfso24955255ad.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 18:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646594; x=1798251394; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJc4jIEqbN1Orkdo3vpZjeyJwUDU+LJXuz4zm/q5avQ=;
        b=RNqgAQOEps87dGGh66HzPtt/hGvKmxHHMd0pvH3fmDAb58RRLaQoJb1h5bDBgFIq8t
         GA1CbGD703xMt4rHHPNNuO5IeGnEDegtA4zHOrd15e7P7vdP8io5lakodJaorvq44DY5
         1i2Wb+110fjY9WgmZOgh0Rfq3z/CwX7ArGU6XjCTRNkBj876nQ5AOJnmLscjmP4tAiiV
         E2Gz/l1w0rQBQ9Vpd0QhqUqioOd1CXNiw1W3rmQN2wfPZgpa1KU20xk6GSPkKwMaxShG
         MOItBTogSft2LjSP4JLQpaMp+0gHcElVWBLyyDr3gZ59YQgBHdic3cJdyIw8+y7omqnP
         k7PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646594; x=1798251394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJc4jIEqbN1Orkdo3vpZjeyJwUDU+LJXuz4zm/q5avQ=;
        b=gZMoc4J/KOudlNtLSQW/2mZNZW1JaBcPPT+3wzEV8JglWV7+IRrtcPr1VyN2IYxm4O
         3YTG7AbuNGpxImMAvWgu3H3btWhkKU/EtQq/9W/ScGVIVGV1ZvTc3yDx1kM5FGC2T0AO
         mgTKzwDDaWsuMZksDp1zciW1Smqh5uZnWdBHpEG0QeKTwVbCjnO6bJhVasDLrZASaLnQ
         o0c1A5SfGah9F/xgs35N0zDJQ+B52f3J3AbIXw1PcvKIZA4cZ4HreO4rXVlWXPfAtz/r
         r1P/feGO/HShnuHVHtUu+Yk8p9bEc+K6vsxFOrdRBhrThzECYQgo21QmuhkaCdSsCjSU
         sHUA==
X-Forwarded-Encrypted: i=1; AL+hErEyB28g7rM9EvU+cakUUicUVG2Ym6gpb7vmQDc8xLRQTBdhBieb/W/dsi253sOrt461uTZveVQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uGa6idZ28kdFerLGps3ecaJiUUHk1GWMO+plwL7n0JNzrF2TZ9G
	8D6rxw4dXPZOpeUD2I3PwKmBxFR8nG9NOyeVrMSri5bkOZrN92i1X3JmAa17kpPXW0/OUTP4+1i
	wcvnl6UAJFh/LENzsp/VfTDwkuXAuCLY6VyplPkTI6NVes/LiwE9ISYoTYuG6+R2K
X-Gm-Gg: AZFdTZd0Wk6tO0i75QEXDirtf0C2V6wX6AbmA1kCJvJxL5Mh24V7QNiuj0tC42UWiQE
	Ez7hghb0b1kYBiDB3Vp2zthKFTWMwYo4VwzDAe/f6r7AVAnBaYBPR4FYlYKZCMr8EaPJbJIlXDy
	aIxub+YyCNtidF2fIieVqu84uuYNvTmCybG9R0IPRngFSt20gq1jOMqH18CtXiG0RhZN6k2JrBl
	rP0YIJ9teJSlEoB50ngYJ5drGYHZtJV/dFWD/MPVsUFeKY68wxVmLJWzAFCz6PPoePtFRO8SoO4
	5Fp2ZPLcgB9X311bkCRyrCmkpBTSEjfEko1w6hmEDwv7fj9vekieDuAStVN/U3CbKVjVWgdg3ae
	KcF6ssSeYJSwzEeGy1TbXLTsKrNYsKqC4jTQN/inYBEJKDdKEDIlKz//ZS7tEo2dSbMkRgeDKyM
	EuDW8jDsIgD0p3JaML7NQ=
X-Received: by 2002:a17:902:fc4f:b0:2f5:323d:14f7 with SMTP id d9443c01a7336-2f58cfdaddbmr2685255ad.19.1797646593638;
        Fri, 18 Dec 2026 18:16:33 -0800 (PST)
X-Received: by 2002:a17:902:fc4f:b0:2f5:323d:14f7 with SMTP id d9443c01a7336-2f58cfdaddbmr2684905ad.19.1797646593145;
        Fri, 18 Dec 2026 18:16:33 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:32 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:45:58 +0530
Subject: [PATCH v7 2/8] PCI/bwctrl: Disable ASPM around link retraining on
 affected host bridges
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-bwscale-v7-2-060f9fa00d66@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=3513;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=LhfRApq+R6kHIHBM3q344LA5TuXMB1irqxpvxCLUEfU=;
 b=c/JookaMxgGUTs7ib2yfxDajZR1e0BZMIfxGXu1J+hYxUy3cq9ZuLaGntdS9ftfSvYtLKfXbe
 59IvLGk2whtDUCzOI8xdybqFhhMJfJEA3P6Hk871wg2P3ma190z1oUQ
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: 6BCgeE3_v2RRN1ypXB3C5tiqcG3NVvCU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX88R7cs3cEg3v
 X3MThoWmoe2918cT/5XGEHogUyxbko4EQVXkHoNG4zURoLe2ikf4VvSBUExDjp4TVYX4s9h315P
 zyoErjXNZiBMdryH7xxnnwxEY0rgFO0o7Ey3UIvdDrQFFnX2Lb3tyIuSF01tHLzCtlJg4tWHLJQ
 M5bukYuQOPG3dub5biq8WCxSuZB1weINaySsYMlVP10x52bs/RvaAr3p5oG32GXcc/Bb6Rd+qFz
 UNW2/yYo9rP3fNSvbsLKvMosL+2nKqkbtFk8aqrSqKqyx7gQr/NTyHHlv6Nz7GJFEHyfobGXdYA
 pUvmQGP2SOmfAMHggHOvgvRKiFTwjQ9tLZJxRV/ar0FXp1Jm6QdfvhNB+njGQsqpaIGaxZHgBV9
 Gj0O6ga66U8zKq2s3k9q5V3HE7Fy+kk4e+XoKdyrBvV58OIH9yBquRir+SCm2reiaVCgmb0W7XP
 +orD2oqh9xjpbmgWmHQ==
X-Proofpoint-ORIG-GUID: 6BCgeE3_v2RRN1ypXB3C5tiqcG3NVvCU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX6tGhxhutsx2s
 snMwTQ0RkHL5Ps2uns57/KACBho0TvbtmftPhxDOjTG+icHcvo0b3JWM/phVCfSKwLFlqD08wjy
 l/Aj+/flp/JTn/HEpcHTcPsyMHPYKZY=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25e902 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=WD2TCuZuvQOsyOAGIqQA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_181638_658797_CD23D94C 
X-CRM114-Status: GOOD (  19.90  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some PCIe controllers have an erratum that requires ASPM to be disabled
while the link is being retrained. This is not PCIe spec behavior.

Add a disable_aspm_for_retrain flag to pci_host_bridge, to be set by
controller drivers affected by the erratum. When set,
pcie_set_target_speed() saves the ASPM states of the downstream device,
disables all ASPM link states before retraining, and restores them
afterward.

The downstream device is used because the ASPM core ignores requests
made on the Root Port itself and configures the link through its
downstream device. The states are restored with
pci_force_enable_link_state(), as a plain enable does not undo
pci_disable_link_state().

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Tested-by: Val Packett <val@packett.cool> # x1e80100-dell-latitude-7455
---
 drivers/pci/pcie/bwctrl.c | 26 ++++++++++++++++++++++----
 include/linux/pci.h       |  1 +
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index 1c52559244dd..c1e749df5bbe 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -154,8 +154,9 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 	struct pci_host_bridge *host = pci_find_host_bridge(port->bus);
 	bool is_rootbus = pci_is_root_bus(port->bus);
 	struct pci_bus *bus = port->subordinate;
+	struct pci_dev *child = NULL, *dev;
+	int aspm_state = 0, ret;
 	u16 target_speed;
-	int ret;
 
 	if (WARN_ON_ONCE(!pcie_valid_speed(speed_req)))
 		return -EINVAL;
@@ -169,8 +170,22 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 	 * Host Bridge resources may need to be scaled for targeted speed
 	 * otherwise link might not come up at requested speed.
 	 */
-	if (bus && is_rootbus && host && speed_req > bus->cur_bus_speed)
-		pcie_set_opp(port, host, speed_req);
+	if (bus && is_rootbus && host) {
+		/* Get function 0 of downstream device */
+		list_for_each_entry(dev, &bus->devices, bus_list) {
+			if (PCI_FUNC(dev->devfn) == 0) {
+				child = dev;
+				break;
+			}
+		}
+
+		if (child && host->disable_aspm_for_retrain) {
+			aspm_state = pcie_aspm_enabled(child);
+			pci_disable_link_state(child, PCIE_LINK_STATE_ALL);
+		}
+		if (speed_req > bus->cur_bus_speed)
+			pcie_set_opp(port, host, speed_req);
+	}
 
 	scoped_guard(rwsem_read, &pcie_bwctrl_setspeed_rwsem) {
 		struct pcie_bwctrl_data *data = port->link_bwctrl;
@@ -196,8 +211,11 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 	    !list_empty(&bus->devices))
 		ret = -EAGAIN;
 
-	if (bus && is_rootbus && host)
+	if (bus && is_rootbus && host) {
+		if (child && host->disable_aspm_for_retrain)
+			pci_force_enable_link_state(child, aspm_state);
 		pcie_set_opp(port, host, bus->cur_bus_speed);
+	}
 
 	return ret;
 }
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 7978f159ce46..491f869ae581 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -675,6 +675,7 @@ struct pci_host_bridge {
 	unsigned int	msi_domain:1;		/* Bridge wants MSI domain */
 	unsigned int	broken_l1ss_resume:1;	/* Resuming from L1SS during
 						   system suspend is broken */
+	unsigned int	disable_aspm_for_retrain:1; /* Disable ASPM before link retrain */
 
 	/* Resource alignment requirements */
 	resource_size_t (*align_resource)(struct pci_dev *dev,

-- 
2.34.1


