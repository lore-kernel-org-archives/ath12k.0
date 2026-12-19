Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB2BF606A32E
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 02:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AV4mDysZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFw2BKVa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QBBca0NY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=; b=AV4mDysZ9M/P75
	k8aTRmNmltzRRC5S/dFEM4uCOwBDYlpa17SmX0Cy87yNMl++mLHzV66suSOPAGL9CsE++SZAoerzO
	P8Rb9B77GxmCf4/nIKMs8glh4Kuf1btevo0r1QRjpxXsk6UodR6rbA98Bgleh/r1Sl+WAmY2sLGId
	HiXBtqE6ih4WiCYZZi8UfnlGPBorTgjKKjMPbGv05TzDQXkw8fXdWFwK3CeJr9HQGZd7icbUq1foe
	0fxArkJDhUlmw+7iD8efeq9uUbm+ahRJXr9hVi3A/tg5gVcaFvZhuOzswqS1+9fq58sS+et+z8x0A
	WUdbBSyYUUWcyp0quAvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek0P-00000003vdh-0yKV;
	Sat, 19 Dec 2026 02:17:05 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek09-00000003vVQ-1apj
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 02:16:57 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRO8A014024
	for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 02:16:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=; b=oFw2BKVaA4xkh6ik
	kBc/+n8IcMZyUah2+tRuJyZfN8CCYRXRqJF2yL6syaJuacbuuKnZYFVZBIPN5pDU
	7wYUIdqMKPg8pE09xDT1G5pPkXGjcke68UQ8iK30Tfvm4VCvEkiN2wOxMslSf/ty
	w9ppsUKpofFS6eSBvgbkHi5WV3BMLBLB5sqxFdqQ8p8BnkJ4+Ey1h5ZcxDqLcONW
	diB3rKSTnhqn0ciYKJnFVWRbzm6RYiilunKswA87fIteN5oqiOf8rPLJMVWbfAIU
	zbVHXnMZ3LS5Z+pXaSQKtpaLpR/A0RxCR40VACsonq/oAql9E9bC7gV4s9FpwfbV
	sUGkzw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf1p96-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 02:16:48 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f3fd180b58so39984875ad.0
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 18:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646607; x=1798251407; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=;
        b=QBBca0NY1XxCGH6MAucJvUEdW8IMcfA7ndXewtxzVhj16WFJrYtGADEXrByfPQhYX8
         tEtOm9CHxa3xKJ5XTYLW4pxup1dGcg3PS9RfCh8j5DSUWIK+SgrMR6PKlRiIo9EoUHok
         3HocstnVM5+N78J8IB3PyAso+EP2peHzp+r/ts/4TN9VSedQWBue3M6U+tBhEbTggFn7
         q5QD/zgbVSaZtQFaAS+quR9Dfj/DG/8lMKLh+2r6tkYGoTAOxUvojulxgKZANkvqPyud
         +neqFyrRCnHaF8e7iTxQg36DI+a7j5CjTXuFyzaMwjTupLh/gPppSP7g9vXlnn0UezcK
         WQDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646607; x=1798251407;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=di7bA9a7wCLZWLgxUajRjQx5/b+JnTs2xU17OU7xrA8=;
        b=slP86766t4Qc2tkHAsHSL23GGOjuOOuCWaapP1lyjY9cTYHOhsdEdrUOCbZyyJyOR2
         +ZXWZL/Z1ZXo4SDdDpFTHFZUsC/4EV/e8vr0VBDPSLieEHKe8ACfRTeo9aszeD2I3U/C
         QLHWfO9dVjBi6bNGtGQe08VOaaVY7cVCIdNEq+HpHRtqVt0om7wTZak7wzwowe86a0Kd
         nqYkzJEuoCjHk+xobyQKhyamAF90w6V+OgV0MP5PHPAIx3wFxb/cA7uPZgxv4V8s0Oyj
         hsFTHJVmwjZkg8wx0jAH/TFaw1FTAPm6UapRV2p1s3yN+4k70DaywrwfuCpc6Cr8SJi1
         65NA==
X-Forwarded-Encrypted: i=1; AL+hErFEHYrcXmcbkgRMpKgT61xLZ4E+N3ixxRa1qV+xpLTz8u/3BSy+TGSxMNqEdtHgPszTU9wEgiw=@lists.infradead.org
X-Gm-Message-State: AB4q+uExfXuRz2R8HW2NAantPOkCZYdaGgEJeE+7G6lzrgeUEnBkljRF
	OFxutaPdF1Zx1cvF14iP7ptJEYMNnnPA4s+K4cWQNjS5tOc0bhbCxT7k6wy/EA3zjOlzkQc80db
	oEWIF8aRAaIQhuOxxWEqjwKbjEDVhp+lABM7hMbjJfyf2MjQQ8sq5SZ80V4CXgmuh
X-Gm-Gg: AZFdTZeahC/pa55HwqZZYm7kfkTUDQeX+3e4TmlbSH14nscAZwGzAGycRlPRQG1PWbk
	PbddN1dy693Y6sb86YSnMz0P/cjKxCXr1oY/eyAsbtoD13AWvF8hUWr0tjpPw2HfiVXdc4EHarw
	8RCeFObdjI9c+UwQ5V7UhVihzSsq7tHwzD+rSlaNGYH/J0eAzbwOTuhnbgeuyN69AswwDjEHfqw
	t8q8q4+cUP+7Eqw2TkjjCb38CPUcpKda+r7crM3zcJY8XW8YzhP7avPwWrZWArHQY0zX5Z6SHFt
	oUHhrts2g1t/MfvGT5dplANOf9gxn8qVxW2tK38xXtuNaCbLs5qdKDB08dGQFjT8qI8wlmK4Zay
	M2F56nRKb3nZdk+/3sGiPIGZTDJtMyHtNSrGJrMf6ucDU60Ip6YkrdXRly5lhytSJ+/f/5fcCBU
	omMEC/cRJEGtpk5JPn9tM=
X-Received: by 2002:a17:902:e949:b0:2f5:5c2d:e77 with SMTP id d9443c01a7336-2f590ee1f76mr1867485ad.50.1797646606810;
        Fri, 18 Dec 2026 18:16:46 -0800 (PST)
X-Received: by 2002:a17:902:e949:b0:2f5:5c2d:e77 with SMTP id d9443c01a7336-2f590ee1f76mr1867115ad.50.1797646606316;
        Fri, 18 Dec 2026 18:16:46 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:45 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:00 +0530
Subject: [PATCH v7 4/8] PCI: Add pci_lnkctl2_bus_speed() to convert
 lnkctl2speed to pci_bus_speed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-bwscale-v7-4-060f9fa00d66@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=1839;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=25GbCplTz9tc2HAlbt/7mgNTKr8qY3rqT5e2xyJ33Bc=;
 b=+c0KgqDbYPLs1Dy8PjyQn0hmeJgYvxFIbwzu0tXUGZxJR1Na7qgAGHoC5gD35B2RtJTkykemk
 pVwPQijxGeeDusCucvhrYV8FpvTRtpcQHrYj/rF1pHubS8pjvR2Abq2
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25e910 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=SiO9x_8Vkc_sJv-tJvMA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX5IvRtoZR8Z8g
 E4rLS2MuoTuQ2kg1HTks+9h0O+sRNX3bP7xg6GNvb0u2+SDC7ToUD571IpxkOO4n+DwC9ZbB3Qo
 360V4+fqPQYHx1Dft7y1CVx77+80bE8=
X-Proofpoint-ORIG-GUID: A_oILAvmftOaaRCEe2sHejYwjrgvrgZ0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX3uTs2Bt3TDg7
 7aalBNrCG5Wdh4B4o2izwol70kkfjX93kllnUZsUFcKO9Y9n2jpOX8xzxeY92iP11IJA9sl7wVZ
 E4cksNOZV4VEZ814fcaugwcEQi1Ee8HnFqkIXNo4jPV+pWNxhkY5wUHMNfyKyH/7y62NCRUeN02
 B4j3g3pXcdWZ+06EZQ4Y5FRq1syhGVmTs+sUXfS1VwQ+oyt0GKh+HJXeKlogxU7t+1QaGGG9Moh
 FKtrMP6jAQSOficw4UiTqe08WKgdOQnqz/5o6giRxGUlne8KKmaGGntNcG3txVex8YatYCvp3ga
 E5LoVkVqEIHdpxp6mVc4+P3/kL6/yvDzmcOAxqhzxsPONrygMHqzwASTfa1KKRgMjYEsmlmOmvR
 0W+bGmGqZGAD4K5BuLmr4sQDKeTyUTG4glUjz27wR3Xp+T48QLLw2zxoMDY9YR5k91P9dbnDhzx
 gvwekG07mX7HFz1Q2AA==
X-Proofpoint-GUID: A_oILAvmftOaaRCEe2sHejYwjrgvrgZ0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_181655_714587_FA128514 
X-CRM114-Status: GOOD (  13.12  )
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

Add a exported function to convert lnkctl2speed to enum pci_bus_speed,
so that other kernel drivers can use it.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Acked-by: Bjorn Helgaas <bhelgaas@google.com>
---
 drivers/pci/pci.c   | 16 ++++++++++++++++
 include/linux/pci.h |  1 +
 2 files changed, 17 insertions(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..06eb350b150c 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -6056,6 +6056,22 @@ int pcie_link_bandwidth_mbps(struct pci_dev *pdev)
 }
 EXPORT_SYMBOL(pcie_link_bandwidth_mbps);
 
+/**
+ * pci_lnkctl2_bus_speed - convert Link Control 2 TLS to pci_bus_speed
+ * @speed: Target Link Speed (TLS) value from the Link Control 2 register
+ *         (1 for 2.5 GT/s up to 6 for 64 GT/s)
+ *
+ * Convert the Target Link Speed (TLS) field value from the Link Control 2
+ * register to the corresponding enum pci_bus_speed.
+ *
+ * Return: pci_bus_speed corresponding to the TLS value
+ */
+enum pci_bus_speed pci_lnkctl2_bus_speed(u32 speed)
+{
+	return pcie_link_speed[speed];
+}
+EXPORT_SYMBOL(pci_lnkctl2_bus_speed);
+
 /**
  * pcie_bandwidth_available - determine minimum link settings of a PCIe
  *			      device and its bandwidth limitation
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 491f869ae581..07ea2ae07951 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -1741,6 +1741,7 @@ int pci_cfg_space_size(struct pci_dev *dev);
 unsigned char pci_bus_max_busnr(struct pci_bus *bus);
 resource_size_t pcibios_window_alignment(struct pci_bus *bus,
 					 unsigned long type);
+enum pci_bus_speed pci_lnkctl2_bus_speed(u32 speed);
 
 #define PCI_VGA_STATE_CHANGE_BRIDGE (1 << 0)
 #define PCI_VGA_STATE_CHANGE_DECODES (1 << 1)

-- 
2.34.1


