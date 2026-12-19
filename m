Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E96A606A32D
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 02:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gPQQOqqY;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3O3fRBi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LiLt2pvR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=; b=gPQQOqqYKokVYy
	nXPMb1KR6Ana9NKokJIBT9xJj76Db4eviIUfIg8ntAhkXaAO2Gr6bw0pTlBiit5XsU0ZNDOphL65N
	jP1OyNpN+bWTXJHSIoaYPbkwccfDaB0CPXN3+0eoz/YptZ6BTm2Btp6Uv25lgPy8rXjFgoq0+NcpO
	bzDz3d/FX4Wj8k/GdYW3gX400SqPDLA1niHWn87ZjY+oRwQABqSwgYODWFOzmFpOE00vjK/JlYEsu
	/BLoLz4XkZmoBzIjS53UgMzcq9Ilp2hsOWum8R3XM3RtO5xcE4s8IHqqraUoY485Es5dgT7W3Bn5j
	GTnj+k1LuCDTvxq7YdOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek0G-00000003vUw-2q0C;
	Sat, 19 Dec 2026 02:16:56 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek02-00000003vQj-2swY
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 02:16:45 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINR8sJ013783
	for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 02:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=; b=L3O3fRBia46uTPDm
	OVkuGCJW2xC+nJxCk/swsTacERw2m4vCrIm8Jf/pK/xyC2AJ2Qr+fUzTIiuRtrin
	ht8w0zQyU5kr7Ijn+DX8Xh+zugopCJhjx0rBc/dYkNtXwpqaeVupJ9gOKBK7Xuq/
	C7zpjArf+ZEEO8w32dpoClmKcRwlclTpmJmsg7qNu+WD0s6D82HOmYkRCDo7hnm7
	w6i4ZoUtJXS/6FF1TABq79nXktN6SfpKlleQgMMBALLtgwS9w1mnb9LJVxyRsT3t
	3HP9OQzCjfoXanr4D23ollbKf/UdQqa4axFv4rY5B2JX7Ta+LFIgtGyBeGTSFdGg
	KWUUXg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf1p8s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 02:16:41 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0329e57eeso23576695ad.3
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 18:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646600; x=1798251400; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
        b=LiLt2pvR+pFIjfEhrt+gNS0LE7mvDx0vuznvJ7K0uS83IBRjLfnIl27S38qvUmY2b3
         iowsMnSDaSOl/s5AU10vmr42LIfFYfl/lCPXouOjztMfV+8smwh0TeyUsiVt5fb2bozY
         tbXmh6MBSn4lo+MwvaTYVZnuDSKGWvf/ewN3RMg+w2UVyXTSydPsvRRoz7rx9Ict5IzU
         aMRsgw/N3AOqNiC7fF6PfB+cSmUxnv7jIxqXbSI3GwFIhografSDvbgMBRgydAMyyrnZ
         1fR866M3BUuUfQXhI0Ay9t5BsljG0S0z/Xuinip9KogMBSQQKDfNpXPssYRfV4TmOdfZ
         fNMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646600; x=1798251400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2gsj6NElq1RQBtnmc2W/WCQVxk49n9YipMmerbX6OtA=;
        b=iK5Sdyab8QRX7DszNdz0A5kuypvWbvlgMnF+12MmpCG+Gq/wyBk8C/wj3w0slPzSXy
         Z8cxX5gCycvqQFLSgnDn+R8wYj9oRVn+XBk9CtMXnv99Vvqv+R9KhQJxB5zMoYHMyblT
         BFbDLgXP/FB5nJWLjAQhfrvLJVn8ZWRSfDAN4mFkf+9KAvuGNXElzBDIdf6eN0MZOmag
         EXXxSPxpcV+/ZzQRtYeMFSbTTA422CXskC5tgTNW+aBZPvJwu2yH0eTrOyEKpOv5wULK
         0AK7DgAvPrHh+NB/EF6e7PywDeHIx8uE4R88ZeJIb+8zIAjZ9A8HtYMLOCMmuHJxQuEZ
         37qQ==
X-Forwarded-Encrypted: i=1; AL+hErFcq5iHHxmlG7fjg6stB6TvrN3wdbaNioEMD1rfKQNrLR/UWk+0LXMQIpocr4a0g5eaNSfmq3Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uEGtpXEsKHA+V1RFbLaIq3yJIVJvWi9SPFtPxXsFG5X35bo9ZQw
	QhBq0Fqpte/3664Hj4xCraD9mC9KyfElB4Sm4fylstUDuFkqMXwDVW1gAx9jiw3VlOnl5jHuHyl
	dcjZlFDX51uFuFVurNsJIba461Ur/Xv9qVr2JuugKK7l8fxSrHEhv+lHDLoOysHuG
X-Gm-Gg: AZFdTZdeCLLMG5RCgmXvimr5/iegpCVbujINRgp/Qgqw09NujxphlM/Hds+1chlBru3
	cwvKowRHyz5IM4rLE6FQktSUpHqc6sU4MQyBCUrsGbheKMfDeOzTajnRUHUOVq0FuvtjuuHc1d+
	jZ6jurVMcNmBTqK/FaSXoCDca4eVIJYsV9DDdx2d8v4lyGna3gdyTl8gEGqa463Ch9yNbWrr+DQ
	bQyfxZFXibPsIAF0dJEgXI9uioBLznaRAKO//ue+C/FN3otltq2YGsmjoOViS2Z7pYATaroGBsf
	KXBwKbycx0wv0PT9hGBD+PMb4K+cKnyJ3VeetsqNljFboSqeSiedi13AaL+clAGpyr1YfSbDtWI
	4pyU0M0ux/9GOkCRF795CzsQsxtCPS4PX2ITjwm9pY/DIIUEeB+4sZFWW2tKzpNQHcHCf7qiGyP
	YFI96WP1XGRcvwzrVTdfE=
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr1685085ad.27.1797646600328;
        Fri, 18 Dec 2026 18:16:40 -0800 (PST)
X-Received: by 2002:a17:902:ec81:b0:2f5:3278:9cc with SMTP id d9443c01a7336-2f590ebdd1amr1684855ad.27.1797646599848;
        Fri, 18 Dec 2026 18:16:39 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:39 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:45:59 +0530
Subject: [PATCH v7 3/8] PCI: Export pci_set_target_speed()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-bwscale-v7-3-060f9fa00d66@oss.qualcomm.com>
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
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=855;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=RNGh4QKQMRokvWRWN14LUTJO1uMA5RhMSgp1CUm30h8=;
 b=stBIS5zhWJvZue1U6YyJTZa4yarR6bzad8+xwYGFYWIMEgq9hTD7TCxdnplfksrTMNrK5JdCt
 D8VMkhWkSRaDTZPnEPZWy3z7ydkbe7c16x4MCS89TTI6SuDbLLu4436
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25e909 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=1XWaLZrsAAAA:8 a=dU_qYTB3Ykt35GqUzKMA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX2Rj0pPGQwlru
 VOsQxe+AYcfZh4kXaRLad+8VDsCEHQ1++VnJOS3Vx5yVNaMV+yNvuyP2j7JSp8KUE81zFPQ8cKu
 rUHqRmNEAWMix14I9TO4l1YVEKGXhjg=
X-Proofpoint-ORIG-GUID: jIWcftD6PUnC4YIhmN3aRSCAMkloU_Lv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX7M0M0eyx+2+E
 dIrNP5Bjc7VqVoAINxOHmSgSdhvkQFMK4hEZShpWBvRfs0mptxM2gX/cmh1XYP3/ErhvBIMxqvS
 GV2TBh2KD7ERDr1hpzk3CwpxhLOJXWKPlqskE5Ic50v+LKeZaWLTLz1swdkluLh5gztW51RHwWW
 2bCjS/sakHRa5RqV4y/GGfpHpof5hmsjLHDqkfayoWd/8E5xyGJKDJborm6oTrd6Ml/r2nb+EwS
 wUzbIW2ybfk6yp50VlGcM0mfNpK+Ayph6U3O4Q6Ud216ztuNuiaEYPCsthIszAo5eNXZq7L8BHM
 Ez7HN+/exPsuTuVXlMwhhPLgb6oaEFuNlyXZijF4ogA1yj15XSE0lr9Gyl8ahHb5VpYK0C3EhI9
 oyf2Fs/xnc6OEApcCOX2huGFniz8pZTHCf5LZVwgwxKWlDfJcDO1N0Hk6fN4BG/sTpcPxNqzijo
 Xr3M0yOGZRaNOgoO61A==
X-Proofpoint-GUID: jIWcftD6PUnC4YIhmN3aRSCAMkloU_Lv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_181642_871627_1753E51D 
X-CRM114-Status: GOOD (  10.17  )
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

Export pci_set_target_speed() so that other kernel drivers can use it
to change the PCIe data rate.

Acked-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Acked-by: Bjorn Helgaas <bhelgaas@google.com>
---
 drivers/pci/pcie/bwctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index c1e749df5bbe..0512ec62dd5b 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -219,6 +219,7 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 
 	return ret;
 }
+EXPORT_SYMBOL_GPL(pcie_set_target_speed);
 
 static void pcie_bwnotif_enable(struct pcie_device *srv)
 {

-- 
2.34.1


