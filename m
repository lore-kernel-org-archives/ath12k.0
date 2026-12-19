Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DE1606A32D
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 02:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q+NxArt0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ZBUaF6Gy;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bqu1+D5K;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LZLi62JB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=; b=Q+NxArt00Y5Ev4
	pdovt0FLgExr42ReUzUHw1Z3q4A0EijKYUa6We8JgIwl5Tye1gGIIHWLOPnSAuj+h4dTgQDgCNeGx
	qBY06VL1vZIXbGBjcjmd5eUSFW3NafM/tKcTBu7Xzfjvw/YGMg4+iq3ihnJ5UHOPtIsmgzHkfdzKk
	3QW49q+27wYp4p3qKQXHQ9+4Uw/rKfUwRi3vQBeyNsX9wf8K5MUHvhY6mB49GcgsMrAnFROtII6GE
	HMOHuFpIS1bguPCJtzHDvJrhf1flHEvqQGSiddntszZDYJcAdskFUg74Y20FLXVoA8i29JjUEcBj2
	b3g1iROlU8HNLCa/JNaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek0q-00000003w43-2kVH;
	Sat, 19 Dec 2026 02:17:32 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek0e-00000003vn6-47ho
	for ath12k@bombadil.infradead.org;
	Sat, 19 Dec 2026 02:17:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=; b=ZBUaF6Gyb+pXlZX7ZXgpI1+hTd
	7GgXiA/mHoC4knnIuROgUr+txewlKtIAJzaTP26JnhfdZqxhTtCxGr4jFwCUI95VkI6rFNvtXXsdJ
	SfVpmS+9t0UJ2SowZCnwhMYyJ4TFQ2Lj8pncZzh6LTRSaBs+heBIMNlCkrYyxAIZy+N3utCcUDC3q
	C6Dtp8tP8K+EFqduoNWaNSpeSSPSvxP5Cm8QYSBZiELzNCUliaSzTIe7LS5PDlLUCO91T95oSuFZq
	39mP50bYT+9Mrp4TKUZac+/1GjGP11oKs20cJzA54r80dzN4m/1+MJx6YTPbvdL5cUCyxErzwVEf9
	yDKUO2hA==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xek0Z-00000009CJa-1YXy
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 02:17:19 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQwPn2066981
	for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 02:17:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=; b=Bqu1+D5KJTAw5cnd
	HI6wp8JAL1CXjNROX0l8IHSTSApwTyKooCzh3PJGXpaaqYkpLxFWNo35Nwmj27uT
	oIhp/AAwY8hm80f4k6qDPl962KPz4MMKs4n32zGVTGaP3yk5Ga7yE/HL/aDMwR8C
	dhbOVFckbe4njyX+q7AmEBKBnBM1qOO/m63w+eELwKkE4zYXq7EzBV/yP1JyGDs/
	Ydi6DB+jgAgWenQFk9GEQEme/40LsW0MWkgtlbAX6R/qgtANocSoIzqipMii3Xb/
	cM9a3IrcpB/IwDu89bGozrqZG62IaJdpqwo4ZX+J39++KX45QksJzPdtF0Q7n4pV
	ivJaZg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r11vp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Sat, 19 Dec 2026 02:17:13 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso2132454b3a.3
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 18:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646633; x=1798251433; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
        b=LZLi62JB1zqGwp6xKAXl/OzsWtijDd5wXsU2uTbHcuZAJn32zGIAAsNSEpjcekZbXg
         3UwEDvjkr6qwtZGivfRjzLt2TncvJ3JzNcVJLBmVqSHbZPddEEm+I3Q9LWPJsJhOGxEj
         hZqL9tNXXjpNstjYJKCCTzNFlNroP0iiXNwE05PhdhIrWOlV9GZNSMbFuwc6rH8nGbOQ
         R6+PKfOYTm5DmTQ4ISSQX/XLaEecCz+CeFJ2tg7H9Guosyv4gPM14eIVSw/TiNuQQIhs
         BlIuw6OxZ2ibvEd9cjISTIbmlRiFHyqzZzuIu8oV+HIb+rCmaxmjsZD+IPcI1sb478QS
         H8BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646633; x=1798251433;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSckoYsQC+5BAB/GNK+u+Ehg8cfG/Xg6z6hrv76LuvA=;
        b=ncnF/XWZkqvbiZjswgCzy0YJgbbSLblHUnevi8Td3GZQJgzH4ZnCxMgTzdquP0pked
         cAFQjKTVklvuCbaGBKGuVmo5qcQT3PqAIowlY92LLe6tDoJDqUS9MIwgBW1n+pIBxeDa
         P8j+CH/aRf+i8/y6gYbGHrlWC3iQnP5vn0JZesTpdGjXqqkr5PZNQXYHdVBab6QZZv36
         KXjTIvykd6Ia9UAI+HVW8oXLec9bR6fBiqJs7IxdgFFFVnLtRCys++6QzPlHtUU8jaUG
         DrSQogT7F8GYXZnkGFl0iG1Rn7+RPTAn9O8OwYTyp/2on06JGRkludlo/ix+vy2nzFC3
         pxmQ==
X-Forwarded-Encrypted: i=1; AL+hErHzC/l2LV0HqSs0DU6uc8erbFNWEjv2J63CQEQbap4V0z9Q9BeqeFDs9vOA+AweRRhybwRQMVc=@lists.infradead.org
X-Gm-Message-State: AB4q+uEP38A44j1rO6DWULISgs4dmFnnR7UxHdDJ7OXkHRXOZtR1a61k
	zNG1PQKPwyF2gbdYIUCd+tmBPtWP3lcZZamhTX2l2J8oBuug6pRvnaha9Te92fpuvKVS2op0Xx+
	XRBIpUWzP6o4rQVg7LsRLV7Q9rjRYlhfGhc+FTHq3k9lr0YjHKMfp7fooGv4YiOikqRWyCBMa
X-Gm-Gg: AZFdTZeE+sgYWkQSFDE7DteDq5Kuya5myvlxVR4g4kE9JOzWCt3xCX74ZaOVWgJJfzb
	oqTW7yLBrqR1pd0WRETi3JwLJ2eAPF60/YEDfLsxZfNMEkgokj0JU6CNekpUIj3tsQZWHGWHiqD
	aOXmF8iL4ogIIndWVrJS5/AAoi4V5B+enUo8PaCwtN0R3kYq7XpHndDAgGIrAaD7VDn2oFViZPQ
	fFyx98TSlr4Cujaj5uombtwzgD9RIs6nbwYCiR9eGoiRZOpM25aTwSG91O2J2nA5oZGJbIv7pQ1
	KNKSWSD2v53qcbVPcQeoF75MNArvhr5vm2KJB+RNJdKgY+/tOa6gMIHuJUI95A5EIFFUH+UNGWX
	9Kx/3dZ6u5Owpbse6tfMD/enlmkkh4l9edRF1NhO//WqdDc967KPhEm/XmSvZpYBEthqH8p/RT1
	9mrcS/bP65LxQXlv5Ln18=
X-Received: by 2002:a17:902:f787:b0:2f5:4c9e:8f29 with SMTP id d9443c01a7336-2f58ccd6031mr2677145ad.41.1797646632598;
        Fri, 18 Dec 2026 18:17:12 -0800 (PST)
X-Received: by 2002:a17:902:f787:b0:2f5:4c9e:8f29 with SMTP id d9443c01a7336-2f58ccd6031mr2676975ad.41.1797646632151;
        Fri, 18 Dec 2026 18:17:12 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:17:11 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:46:04 +0530
Subject: [PATCH v7 8/8] PCI: qcom: Enable ASPM disabling during link
 retraining
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-bwscale-v7-8-060f9fa00d66@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=1054;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=i67JJonpgwfnxwDe7I+MDq9tUPpBUXXs5wrlDi9wsFQ=;
 b=YKAim5Zxr8AbRjqm5P54zO9n4+KcugyhTVS7FyNkinMqNzBDoaiGGAGLCwVNZfW4XMZ6yMLJ0
 475RZ+LzOwdCiq6qBc1eyglcZqZbIzGUDZLByFeg+5mUputFzoogS6c
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX/0PQWcoFrY+f
 9fvpoYlhABxRZVm3iia0A6MQwJXg5ZKZ9MipMzlDhd+xIFg8a7EmSK+076iF2sm5oX/PzY112bL
 YzWwxKEuOCpegRZBJZmn3onlvpIxPJc=
X-Proofpoint-GUID: icdJ99uzt78PTTlgYUcCrqxK_gseGi5e
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25e929 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=HRYS-n0XVFqaSR6kwB0A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX+IWbFZdyCTaU
 c3S3bqbduKsxRww0r1DPOedHESBhWgOWErjUrgSZ9xSBa6FT2zS6aPDxw0NWUnYKuDgOmuTQ72Q
 CPOBYRmOI1wSDq1879l7QoJk/Jq8LEfMDoOfgE+QqLfVqoCGAdW54MvQFnnAwoAvnr+g89RrBuR
 4b/191evixn85GC7u1Gi+TZg0K//dEIqpE9gytbWxKPJ0UVcyICFRRN4KqU/DXjYQwX8CeNmjI4
 QNtWEMDeWxHvstkyOeHUJ6x0UNUVg1b8HQN1UNdsoHVeezBgPmtu0nSLfQLEd3vZx5Y68F8ZMjf
 GXAzpwgmunPyK9zsRxrtW4zGlOVN+SoZuWnyGfPneZtXB6yTg5vescJ/WMtMm63SKacvZVAhv0y
 gWa2nw02qBALHzwcw6juQjrCDVIw/MUlm9+c8SN37MFTU6iNPziKr6KzhmlLV2WIiJraNyLEyNG
 f20vkrAhGsqCZc+HTXw==
X-Proofpoint-ORIG-GUID: icdJ99uzt78PTTlgYUcCrqxK_gseGi5e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_021715_711253_3EAB5722 
X-CRM114-Status: GOOD (  13.26  )
X-Spam-Score: -0.9 (/)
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

Some Qualcomm PCIe controllers have an erratum that requires ASPM to be
disabled while the link is being retrained, otherwise the link state
transitions during bandwidth scaling can fail. Future targets fix this in
hardware and will not set the flag.

Set the disable_aspm_for_retrain flag in qcom_pcie_host_init() so that
the PCI core disables ASPM around link retraining.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index 3b30e483874d..43b91c9e0adb 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -1522,6 +1522,8 @@ static int qcom_pcie_host_init(struct dw_pcie_rp *pp)
 
 	qcom_pcie_perst_deassert(pcie);
 
+	pp->bridge->disable_aspm_for_retrain = true;
+
 	if (pcie->cfg->ops->config_sid) {
 		ret = pcie->cfg->ops->config_sid(pcie);
 		if (ret)

-- 
2.34.1


