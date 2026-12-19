Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC02D606A32D
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 02:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0oNk+/iz;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nx6cE/nu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dTPJRROK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GRjRo6kULlreV/hGoTyhpH/PYTKAu0acaiZAbEg2IIE=; b=0oNk+/iz4hsvIM
	20Kox+O7ls9PPBTzLJeZnxIp35lHtNW4A4yIi0yI9m+r4/jSJP7jkkZwPX3uTJU/lSGk3ZcaXAoAY
	NUMHYc+IgdHzukOiYVLuZuwgRSzBxYcyQhW7u8xjjfs+3lYxByM1RPQKHwviCtyZDwvYXSQ5y/XCZ
	XHddABT98on0BcLdjlw+bJW80bqMBxx2j6E5CvE/QpsX0j58DeNWinUOBqPEeNplb5y3SJlk/0sg8
	tl0uFmRGTOx5k120Mo2fkXKBzcBpVgbGhkdIqElBtmIcr7fGHVgb0eljs6TjzNJXPGIXULA+tiJnU
	gmiTEgGPlxka+DZ+fGpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek0r-00000003w4W-0mRR;
	Sat, 19 Dec 2026 02:17:33 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek0S-00000003vio-3fct
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 02:17:23 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2BmMa217311
	for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 02:17:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GRjRo6kULlreV/hGoTyhpH/PYTKAu0acaiZAbEg2IIE=; b=nx6cE/nuCfeaeAKT
	qFNyTgu263Cb2DUKXmasfwc41NbCm+ONTQ8I1rt+2wFP72GvSn8WT8y2PgwqpDul
	rPtUZ+xE4cknCIIcJjwO2YQESPzBu/bFKLmWN542rXXc8ozkpoLsBjlz9SHClPdR
	ekLJvTnkGAXJtlXiux/JKNLvu05/UtNgUZkbHeZVS25sqXgHLlrCadglnvy6eDe1
	wQixRZ4HPSLaSp4oGUOhnTctm6blE+gd4rWvDqVBhg/1NR3BSF2Dlna/wbnkgORY
	np26SvmdR6TQ1X8CxFuib0Lyjhj+ocfRybxvzuQdR3AHmCY+e+PXlXGexRH0abU5
	wpEhZA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6g0bg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 02:17:07 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f3fd180b58so39988435ad.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 18:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646627; x=1798251427; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GRjRo6kULlreV/hGoTyhpH/PYTKAu0acaiZAbEg2IIE=;
        b=dTPJRROKT5ZdKny5ag7vodzggxyHIQ8C8If0PPqyei916oQ/ei4xph+H8mPowKmASx
         aGXL3Oydg7dvfFkGWyN9vU0V6pU7uowe0qlMIkHtk86GkcRUsj0RfdzqmojFy2GRVbtA
         Xw1S76gfARHEeyDLmqQ6yda7AzhoOup1Iq1uEJM+TStLlIBI3tQIyJzd1V16xrJnxGNo
         RV/nhsQ/gYWVKi69MZSjObAdp9/T1rrYhaQI5q1GR5PpfcqAsGUZUazeFfNwgtMHudHk
         pSjOgRy93l3yvUf5eTaqnMkVDtr1t7Bf026K/Sk+xssVyHI5Ml3SWEOGuxUbbhuo1Dlk
         P+0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646627; x=1798251427;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GRjRo6kULlreV/hGoTyhpH/PYTKAu0acaiZAbEg2IIE=;
        b=caFJbJm6eRLVHtMqUtohcJ1+bQ6x+Lf90gcTG+ceADxcCTuEthugQ5y5q011e560fT
         VGMQPeV7exhJSU2rGgJZL+pFBFQnDjvwNNQ5cXMPSqW9fmXNJjMYCzz4WsnQEGANfjOY
         IixwQKn/k3ubF4acYidGY+bRfNfFH1uKzyjNirHdWb2ttBVDUtHWHGjcumnQZ7I6O5rE
         K7k5JuTaf4NyyoUJ6lRnGoDpy0f8g+/cipRnzzs2+PxFs0Wfb+1xFICs0XYNPbnkvf87
         6xKirNhhOW9/g/9M4uTNJImZxDVNDtmV+spCrTLG6Z6P0YekONGXy2Pi0eQocl04TVEn
         3/MA==
X-Forwarded-Encrypted: i=1; AL+hErE/OWCrwAvo99mW2PEM1wB0yM+64gr/5eEpIRKMhXt8ul3k6QcT1T21qqZicIvAVsBwcdIPuPQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uGxhB1ODaQeqCdWkyjVCUIeWn9qruD+pbveEl+5WpTRpledXkmZ
	xz2XEEI0a4hrk2E7yh8ovHJjB2S5qK1MtctM7srJc547QZAIsi2L1mmobgzVGS1gUo0BzOU9YqL
	vyjtIl2POdehz06OLrinhtgYLQWKQ7lUwwkq7EvKWNDgmUmuhkNa6ziiGQDLEwmLM
X-Gm-Gg: AZFdTZcaT+LZA+5g0ZGi+Qoww+TnrDVH69OoptWWjaP75qHWOrXuhPGeT3sYqY6NtYi
	1x662KKQupKk8EZ2xk+aWiQfVffJbd7+2Edk/PHu3LzIY2JW6SM8T1JkltCEPX9w2h7c58F5Ax1
	zYc+ApwbD14Gex1MUEUGpzKBySc2CiOkBU5k2Q2jCs/wJjMULUVOBD2QIdVrgiR+AUfnUN+Bh7a
	l0IsvveLj6rMEf4Ufhb8GOuSiC3e/ziwQV8VtExMSrUQtOADmpU9wEOHV2yH22pFqok960uDClP
	bQBFQBoEu8wkVntzEa3GDqZNTPOkTt9MdJzd4v9gWDVXcwpa2jTGbmIHdp7D+o9IgyaB3BN/ee/
	aDxCXe8LylZXk9nZbSvLr3hvER3FcqaoAtdVi7gTQK0EPk9eCAFWNDBOuGF/mCBJEX0MQCYKRtz
	0vg+fQxl4MpF2udfcGEmQ=
X-Received: by 2002:a17:902:cec8:b0:2f5:38f3:3f1c with SMTP id d9443c01a7336-2f590b334bfmr2111105ad.21.1797646626684;
        Fri, 18 Dec 2026 18:17:06 -0800 (PST)
X-Received: by 2002:a17:902:cec8:b0:2f5:38f3:3f1c with SMTP id d9443c01a7336-2f590b334bfmr2110655ad.21.1797646626128;
        Fri, 18 Dec 2026 18:17:06 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.17.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:17:05 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:03 +0530
Subject: [PATCH v7 7/8] wifi: ath12k: Add support for MHI bandwidth scaling
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-bwscale-v7-7-060f9fa00d66@oss.qualcomm.com>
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
        "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>,
        "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=6572;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=HPklanjGM+/P65w4fs/BwTBrfoqpZNF9+sCU9IkxdLM=;
 b=2EF5rnpBmtDYW1zHXq47FYBzY0JmuVAeFtIpRrJSP8uxGCFcAhpudZ2dC6uEGIiyIgy9FjZU/
 DsYSM3RpitdCxq7vhVWsZWK6Y+KQRrDAWWSofBn5AkHHfVUmj3n6enP
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX1/JaMy09emB+
 cZqvrFZXE5gVSDAx6WsLfSw6GLY91E4sZTJI6IFN9Y53rsIYboOIy7WCmI8Qw6kyxDOQrYtGoIb
 luJ8Ibm0hqWeyHE8aPqc3CKZam7RgfR0f4A+GRxejpZASI0VeUBD1Wji3u6ezV9QBr1JibaPwKq
 HmQRkv1TZSs+e6LfzjEp3k6HCuiaKpPuhcxIg4mKYaw4dpo//IqC9LH9nJTTW6VgyqcG/X3WV0p
 v2DrNhx8QLv13LCb7Q+KpzODnUNxTsy2zlwVuEwRdckY4XQZt9itjoYKROnTDmWbVRM7Us9giTu
 Iklr7gYyV33Hi2wYIPCun41Qd4iSlEbMau/DpOxC0i6t6H3mmnt+E3VGD2eIivXYpHFi2Rhoy32
 doRNIaaXA43RF3wX/K+wuBzcoCwHuPrQek69De977O4jbGpLNNkfgZYfeCwJNM4qeFNAZSdQ0oz
 pfHUId5pjovO+CQbYsA==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b25e923 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=da0l1OyhfkgnnV86IXkA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: y5febBSmhNEG7wg593kx_hf11vNZsR-8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX0F70UC7Pm1kK
 d3moZQcYUMWceZv5a4ZAOwrDnNhRWs9LpDrP90Q2sPslqQ98pxMQbi639cO6RmFFrNzUO+TX6B8
 dMhWbjDQt2kdKGjolhQ6exxTJxC0i1U=
X-Proofpoint-ORIG-GUID: y5febBSmhNEG7wg593kx_hf11vNZsR-8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_181713_945289_730EAECB 
X-CRM114-Status: GOOD (  18.02  )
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

From: "Yu Zhang(Yuriy)" <yu.zhang@oss.qualcomm.com>

Add support for MHI bandwidth scaling, which reduces power consumption
if WLAN operates with lower bandwidth. This is only enabled for WCN7850.

Bandwidth scaling is initiated by the endpoint firmware based upon the
bandwidth requirements: with high bandwidth data the endpoint requests
higher data rates, and with less bandwidth it requests lower data rates
to reduce power. The endpoint initiates this through the MHI protocol.

WCN7850 firmware also requires the PCIe generation switching capability
in WMI_INIT resource configuration flag1 before it can select the link
generation according to the connection. Without this capability, the
device stays at Gen2 even for an EHT320 connection with two spatial
streams on a host that supports MHI bandwidth scaling.

Add a hardware parameter and enable it for WCN7850 hw2.0. Use it to set
WMI_RSRC_CFG_FLAG1_PCIE_GEN_SWITCH_CAPABILITY, bit 31 of flag1, when
copying the resource configuration. Other hardware leaves this
capability clear.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Yu Zhang(Yuriy) <yu.zhang@oss.qualcomm.com>
Co-developed-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/hw.h        |  1 +
 drivers/net/wireless/ath/ath12k/mhi.c       | 16 ++++++++++++++++
 drivers/net/wireless/ath/ath12k/mhi.h       |  2 ++
 drivers/net/wireless/ath/ath12k/wifi7/hw.c  |  1 +
 drivers/net/wireless/ath/ath12k/wifi7/mhi.c | 12 ++++++++++++
 drivers/net/wireless/ath/ath12k/wmi.c       |  3 +++
 drivers/net/wireless/ath/ath12k/wmi.h       |  1 +
 7 files changed, 36 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/hw.h b/drivers/net/wireless/ath/ath12k/hw.h
index 52558dd126a0..cd42845dad1d 100644
--- a/drivers/net/wireless/ath/ath12k/hw.h
+++ b/drivers/net/wireless/ath/ath12k/hw.h
@@ -195,6 +195,7 @@ struct ath12k_hw_params {
 	bool reoq_lut_support:1;
 	bool supports_shadow_regs:1;
 	bool supports_aspm:1;
+	bool supports_pcie_gen_switch:1;
 	bool current_cc_support:1;
 	bool supports_cong_ctrl_max_msdus:1;
 
diff --git a/drivers/net/wireless/ath/ath12k/mhi.c b/drivers/net/wireless/ath/ath12k/mhi.c
index ee87f00bc5de..16d3f299c47b 100644
--- a/drivers/net/wireless/ath/ath12k/mhi.c
+++ b/drivers/net/wireless/ath/ath12k/mhi.c
@@ -184,6 +184,21 @@ static void ath12k_mhi_op_write_reg(struct mhi_controller *mhi_cntrl,
 	writel(val, addr);
 }
 
+static int ath12k_mhi_op_bw_scale(struct mhi_controller *mhi_cntrl,
+				  struct mhi_link_info *link_info)
+{
+	enum pci_bus_speed speed = pci_lnkctl2_bus_speed(link_info->target_link_speed);
+	struct ath12k_base *ab = dev_get_drvdata(mhi_cntrl->cntrl_dev);
+	struct pci_dev *pci_dev = to_pci_dev(ab->dev);
+	struct pci_dev *pdev;
+
+	pdev = pci_upstream_bridge(pci_dev);
+	if (!pdev)
+		return -ENODEV;
+
+	return pcie_set_target_speed(pdev, speed, true);
+}
+
 int ath12k_mhi_register(struct ath12k_pci *ab_pci)
 {
 	struct ath12k_base *ab = ab_pci->ab;
@@ -261,6 +276,7 @@ int ath12k_mhi_register(struct ath12k_pci *ab_pci)
 	mhi_ctrl->status_cb = ath12k_mhi_op_status_cb;
 	mhi_ctrl->read_reg = ath12k_mhi_op_read_reg;
 	mhi_ctrl->write_reg = ath12k_mhi_op_write_reg;
+	mhi_ctrl->bw_scale = ath12k_mhi_op_bw_scale;
 
 	ret = mhi_register_controller(mhi_ctrl, ab->hw_params->mhi_config);
 	if (ret) {
diff --git a/drivers/net/wireless/ath/ath12k/mhi.h b/drivers/net/wireless/ath/ath12k/mhi.h
index 367432676385..7187394458c1 100644
--- a/drivers/net/wireless/ath/ath12k/mhi.h
+++ b/drivers/net/wireless/ath/ath12k/mhi.h
@@ -17,6 +17,8 @@
 #define MHICTRL					0x38
 #define MHICTRL_RESET_MASK			0x2
 
+#define MHI_BW_SCALE_CHAN_DB			126
+
 enum ath12k_mhi_state {
 	ATH12K_MHI_INIT,
 	ATH12K_MHI_DEINIT,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index b1c17cc197df..4bcf3447f470 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -528,6 +528,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.iova_mask = ATH12K_PCIE_MAX_PAYLOAD_SIZE - 1,
 
 		.supports_aspm = true,
+		.supports_pcie_gen_switch = true,
 
 		.ce_ie_addr = NULL,
 		.ce_remap = NULL,
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/mhi.c b/drivers/net/wireless/ath/ath12k/wifi7/mhi.c
index 988affafcfd1..c482f0e04742 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/mhi.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/mhi.c
@@ -120,6 +120,18 @@ static struct mhi_event_config ath12k_wifi7_mhi_events_wcn7850[] = {
 		.client_managed = false,
 		.offload_channel = false,
 	},
+	{
+		.num_elements = 8,
+		.irq_moderation_ms = 0,
+		.irq = 1,
+		.mode = MHI_DB_BRST_DISABLE,
+		.data_type = MHI_ER_BW_SCALE,
+		.doorbell = MHI_BW_SCALE_CHAN_DB,
+		.priority = 2,
+		.hardware_event = false,
+		.client_managed = false,
+		.offload_channel = false,
+	},
 };
 
 const struct mhi_controller_config ath12k_wifi7_mhi_config_wcn7850 = {
diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index 75b259990c79..d585c624b5ca 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -4202,6 +4202,9 @@ ath12k_wmi_copy_resource_config(struct ath12k_base *ab,
 	wmi_cfg->flag1 = cpu_to_le32(tg_cfg->atf_config |
 				     WMI_RSRC_CFG_FLAG1_BSS_CHANNEL_INFO_64 |
 				     WMI_RSRC_CFG_FLAG1_ACK_RSSI);
+	if (ab->hw_params->supports_pcie_gen_switch)
+		wmi_cfg->flag1 |=
+			cpu_to_le32(WMI_RSRC_CFG_FLAG1_PCIE_GEN_SWITCH_CAPABILITY);
 	wmi_cfg->peer_map_unmap_version = cpu_to_le32(tg_cfg->peer_map_unmap_version);
 	wmi_cfg->sched_params = cpu_to_le32(tg_cfg->sched_params);
 	wmi_cfg->twt_ap_pdev_count = cpu_to_le32(tg_cfg->twt_ap_pdev_count);
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index b508aa759bd8..fbf09fe61161 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -2580,6 +2580,7 @@ struct wmi_init_cmd {
 #define WMI_RSRC_CFG_FLAGS2_FW_AST_INDICATION_DISABLE	BIT(18)
 #define WMI_RSRC_CFG_FLAGS2_WDS_NULL_FRAME_SUPPORT		BIT(22)
 #define WMI_RSRC_CFG_FLAG1_ACK_RSSI	BIT(18)
+#define WMI_RSRC_CFG_FLAG1_PCIE_GEN_SWITCH_CAPABILITY	BIT(31)
 
 struct ath12k_wmi_resource_config_params {
 	__le32 tlv_header;

-- 
2.34.1


