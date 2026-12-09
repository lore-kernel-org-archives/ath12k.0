Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D30F606A31D
	for <ath12k@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nTSVMsb1;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=idX8oFrx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LZ4fHBms
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J9zelvfkRzWDv38uYA7r4ylfWsriF8ohaU82kQQxNhM=; b=nTSVMsb1k8D/N6
	+HSm/pgOP5DzizveINSKkMbpyj2KAbDq+NZFQVeWI7SliCi5kyhDmkMXsIe0zRJyEjqtZK9xm5U6/
	v7jtq7Vkyuwli91ioHyRUUsWmajCUU88DmD2oN80M6leVn3fc4FrqplqsAbLAy1b7xhpit3gxZCS4
	P2BX0dApsqR2LvVhk6Uc/fAmWFrtxbgJcxAldlt23cFsZc+es0SQa3uYflQYFnSh3qPUjhqOwmWxn
	08ZS/ZsKDRu5VfrHIDAe0ghiQild75gFvUn9fgr8c+3fQDwzhJF63szg/6F2q0r5MiZQ0JU05m20y
	uEecdfEuSTr37I8ppNHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJA-0000000D6MR-0h7m;
	Wed, 09 Dec 2026 19:26:32 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJ6-0000000D6Iw-3lZC
	for ath12k@lists.infradead.org;
	Wed, 09 Dec 2026 19:26:30 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9If76V008136
	for <ath12k@lists.infradead.org>; Wed, 9 Dec 2026 19:26:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=J9zelvfkRzW
	Dv38uYA7r4ylfWsriF8ohaU82kQQxNhM=; b=idX8oFrxtP+tRdNiZW0Q8n7gh9a
	Qldf/jWlTY5C2soimiW739BlXQlabxOhcIDe1Z5V34J7l1UNwgxWCvnYj6qWGq0l
	7vAUI2LAqV9qgW8CWU8cilXHAIEFdpoxKpUulcNrkj83FSogooMIy1lkTd2RJZu8
	hsksGD3xfnYsL72/PpA/NQ+mCuey8ccpgrM8peUnJVn0BfDZtqvbgl0N6ebTitSs
	HmOqOM95tggpvrIrlo8D1HV9bsOGIMgY3BhMTI2C1EgTS+HDYeluqyg/mAWiEsKV
	Ha28X/Wq2vF8X5FK5Tpl62i4mKL1eESJtvZmGMg3wT788nlCRMYiQrRtVbw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg005n8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 19:26:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so639308a91.2
        for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 11:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844387; x=1797449187; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J9zelvfkRzWDv38uYA7r4ylfWsriF8ohaU82kQQxNhM=;
        b=LZ4fHBms+bPDcbz1CdvlLVOMNEIuxK9IT6xYd+axa7vjw7Suyu705kawrz2ciWzAda
         C6QMw0i7BOZUj66VD97UQfeuttrDJzEEA2Akiz90a9IB3q2iEnJlxgCgL+PBVyUfYU8X
         Q97SedkmiZU9U7jqO239OCBpL/8j+OHGg++vkuf796onjRsHuIT492r+JqW55kkeY32o
         mMKBIEx4I2nrsPwClMb6sPIK0Gezcf/YxplNaLQKHYXujfxsHWJ7g08U8Oc10KxxXN/U
         jfS7DWvKgTZOsAZrcbsUma8LPS7D8SlnECLeBz13dNBr9Jb43SBMnGGRIq/0ByQjNxDV
         3xzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844387; x=1797449187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J9zelvfkRzWDv38uYA7r4ylfWsriF8ohaU82kQQxNhM=;
        b=PvIXZfpwfqAlPok9Dbmakhp6yRH/0YAKLuv1Rd/qIQjey61y/Jak1x1wOWYtOq4mTo
         68FsNSpDlPh60JQmPQBkIFlaYRr1T5Hf1fhuVliR8Rm33gz2wEtbY7kRBAqXyhko6vJ3
         SArq55/nRcw9sd1F1MjgISZn7YLQBvex0G+LUs43GG6Bs3Huu9MNwEYw9xBzSO4JQwxR
         lOfvldvEV31Mct25z8YVdnBH1Xy2IOqTQtSgdWTp+bVsE/FyheL9aR/S1O0spAQ/cYr4
         DsJEYQRR+4V+Gxs0qe1kvYlADTT81C0768qjXX7qGcZSHqBvDFZoertlOXZy9P+VR0Y+
         DRmw==
X-Forwarded-Encrypted: i=1; AL+hErHjyHhq3ECopCPQV6ESr79i2E7O0N7TcNv5DhFCAcrToYN6hnYSB+WB6w5X6/4QBPqsECzAt2k=@lists.infradead.org
X-Gm-Message-State: AB4q+uGVDXCoGy8PFer7g/Kft8bVLtzhWxAoYASL8qJ1qI/jLkCWhDZh
	/+uUmetTM87DKXYb91hL4tiN2Uts80qsM92oOjPk5xl4RQiXovQF53ipSGXa2t8zpB5+WOoKno/
	WONnbp6LZ8HiZOBsRWPtTAAUiN28k67spD+HDHcgjF5onO/3jFyh8h94gYIYCbTsi
X-Gm-Gg: AZFdTZeDLzK3bSA/JMbc3RNLGH3lu1CEr26MahC3J/g2M45BXeTWzudNJeQHzpdDk4j
	jSoZG/o2sSVQ+tCmelg0Y+YS/FOUU3Y3EKaTZcirickQb4r8BevdLCzKHkb0iY/ljufoNDuyNox
	uGpfZQ++Egx2sHLz76hKeGb9MxwCUJncQNHGw/aE6iyBrjAz4lp/SRipqBeLo4Xhy33ey6ofamR
	pJhYPwvQiUBbDcU6eqA0dHe8T/dVpavRlFZCaAU2ZkG5kHOs9PqRezfIxwXfOfwCkciRQFmFD0E
	ocrRfq5NIXPFutBFweJSXcsJtG4d4ZSw1/B3tqFPJlK2nvBA2lVnmzeZuYsdVjbClLfg8YLBJMj
	DGe+aZJ4k90lwIyxOxEHCu3cLWVLeVQOvfvg8TFJ2iOx+YUhNcTp24acE9jwm25ttADjdh0J6ZZ
	aq
X-Received: by 2002:a17:90b:4a8b:b0:3ac:adce:60be with SMTP id 98e67ed59e1d1-3b86f361753mr4188141a91.21.1796844386535;
        Wed, 09 Dec 2026 11:26:26 -0800 (PST)
X-Received: by 2002:a17:90b:4a8b:b0:3ac:adce:60be with SMTP id 98e67ed59e1d1-3b86f361753mr4188116a91.21.1796844386024;
        Wed, 09 Dec 2026 11:26:26 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:25 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v4 8/9] soc: qcom: mdt_loader: remove qcom_mdt_load()
Date: Thu, 10 Dec 2026 00:54:50 +0530
Message-ID: <20261209192451.2978605-9-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: d_m_AxsRqzQ2cQj5L7pRiATZO2x4CzaX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX9RRFd+AOAH9C
 LDxBUH/gOGRAC6ss2OeblPlzSTvA3OszgGLGPnGSUa2F3X94FfipG/T8Y5Hwlk2AoK9tZChGKZR
 Jqpp9pwmrKsOf6mSWbv3aP8tbcW8kYLFJu2cdfyEDrq6UWrsAqt2XTlDLCzB7ZlAn0tybm9glUK
 76A+eog7jCA1UqHIZ1r8pdEAs0z3zt4SIYEZbOVjPwuQZyA0Q8Q2gvGw+ARHrGp4MmWCKiGAElL
 n7Vr0I24ofnRFdHpJpRaaCZgXZzkJBnBYxAizUAwfmlf7hJfTydGrAYpudylAcfneFYxLQKTF9R
 giz5tcdW/EZ/bTENKEknodZtq1zRn/x1QMqm4jE93VlMNZXCco1LvzAL+465MLicVFlLoHGUXIG
 pmCsdISgdz+R8NcfoVU7kbIDBGRez2YVXvWyLehF7ZckXNmWJ8/hlFIQiOBwgmb/+JdeVAemNM/
 ntOO8uPClcOv7CfL3Rw==
X-Proofpoint-ORIG-GUID: d_m_AxsRqzQ2cQj5L7pRiATZO2x4CzaX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX77BjK7kCyDPz
 wqT4tnSFLxoUYPZXH1rykZCk81FD80GzyFbdVjOpGh8Ik7BfErkYDq56K9ARy+3npTo4Oy4myiM
 WmzT4ms9FfJV7kUFsjyX89UvaHeza5g=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b19ab63 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=GTbpKQ6npsRNubDcNtEA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112629_065744_54D59161 
X-CRM114-Status: GOOD (  18.19  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

All callers have been migrated to qcom_mdt_pas_load(), which takes an
explicit qcom_pas_context instead of a raw pas_id and delegates memory
setup to the context.  Remove the now-unused qcom_mdt_load() wrapper
along with its EXPORT_SYMBOL_GPL and header declaration.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/soc/qcom/mdt_loader.c       | 59 ++++++++++-------------------
 include/linux/soc/qcom/mdt_loader.h | 12 ------
 2 files changed, 19 insertions(+), 52 deletions(-)

diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
index c6ec67e1da09..fd638833b17e 100644
--- a/drivers/soc/qcom/mdt_loader.c
+++ b/drivers/soc/qcom/mdt_loader.c
@@ -329,7 +329,8 @@ static bool qcom_mdt_bins_are_split(const struct firmware *fw)
  * @dev:	device handle to associate resources with
  * @fw:		firmware object for the mdt file
  * @fw_name:	name of the firmware, for construction of segment file names
- * @mem_region:	allocated memory region to load firmware into
+ * @mem_region:	virtual address of the memory region to load firmware into,
+ *		or NULL to have the region mapped internally with ioremap_wc()
  * @mem_phys:	physical address of allocated memory region
  * @mem_size:	size of the allocated memory region
  * @reloc_base:	adjusted physical address after relocation
@@ -344,6 +345,7 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
 	const struct elf32_phdr *phdrs;
 	const struct elf32_phdr *phdr;
 	const struct elf32_hdr *ehdr;
+	void __iomem *mapped = NULL;
 	phys_addr_t mem_reloc;
 	phys_addr_t min_addr = PHYS_ADDR_MAX;
 	ssize_t offset;
@@ -353,12 +355,22 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
 	int ret = 0;
 	int i;
 
-	if (!fw || !mem_region || !mem_phys || !mem_size)
+	if (!fw || !mem_phys || !mem_size)
 		return -EINVAL;
 
 	if (!mdt_header_valid(fw))
 		return -EINVAL;
 
+	if (!mem_region) {
+		mapped = ioremap_wc(mem_phys, mem_size);
+		if (!mapped) {
+			dev_err(dev, "unable to map memory region: %pa+%zx\n",
+				&mem_phys, mem_size);
+			return -ENOMEM;
+		}
+		mem_region = (__force void *)mapped;
+	}
+
 	is_split = qcom_mdt_bins_are_split(fw);
 	ehdr = (struct elf32_hdr *)fw->data;
 	phdrs = (struct elf32_phdr *)(fw->data + ehdr->e_phoff);
@@ -437,39 +449,13 @@ int qcom_mdt_load_no_init(struct device *dev, const struct firmware *fw,
 	if (reloc_base)
 		*reloc_base = mem_reloc;
 
+	if (mapped)
+		iounmap(mapped);
+
 	return ret;
 }
 EXPORT_SYMBOL_GPL(qcom_mdt_load_no_init);
 
-/**
- * qcom_mdt_load() - load the firmware which header is loaded as fw
- * @dev:	device handle to associate resources with
- * @fw:		firmware object for the mdt file
- * @fw_name:	name of the firmware, for construction of segment file names
- * @pas_id:	PAS identifier
- * @mem_region:	allocated memory region to load firmware into
- * @mem_phys:	physical address of allocated memory region
- * @mem_size:	size of the allocated memory region
- * @reloc_base:	adjusted physical address after relocation
- *
- * Returns 0 on success, negative errno otherwise.
- */
-int qcom_mdt_load(struct device *dev, const struct firmware *fw,
-		  const char *fw_name, int pas_id, void *mem_region,
-		  phys_addr_t mem_phys, size_t mem_size,
-		  phys_addr_t *reloc_base)
-{
-	int ret;
-
-	ret = __qcom_mdt_pas_init(dev, fw, fw_name, pas_id, mem_phys, NULL);
-	if (ret)
-		return ret;
-
-	return qcom_mdt_load_no_init(dev, fw, fw_name, mem_region, mem_phys,
-				     mem_size, reloc_base);
-}
-EXPORT_SYMBOL_GPL(qcom_mdt_load);
-
 /**
  * qcom_mdt_pas_load - Loads and authenticates the metadata of the firmware
  * (typically contained in the .mdt file), followed by loading the actual
@@ -489,21 +475,14 @@ EXPORT_SYMBOL_GPL(qcom_mdt_load);
 int qcom_mdt_pas_load(struct qcom_pas_context *ctx, const struct firmware *fw,
 		      const char *firmware, phys_addr_t *reloc_base)
 {
-	void __iomem *mem_region;
 	int ret;
 
 	ret = __qcom_mdt_pas_init(ctx->dev, fw, firmware, ctx->pas_id, ctx->mem_phys, ctx);
 	if (ret)
 		return ret;
 
-	mem_region = qcom_pas_ctx_map(ctx);
-	if (!mem_region)
-		return -ENOMEM;
-
-	ret = qcom_mdt_load_no_init(ctx->dev, fw, firmware, (__force void *)mem_region,
-				    ctx->mem_phys, ctx->mem_size, reloc_base);
-	iounmap(mem_region);
-	return ret;
+	return qcom_mdt_load_no_init(ctx->dev, fw, firmware, NULL,
+				     ctx->mem_phys, ctx->mem_size, reloc_base);
 }
 EXPORT_SYMBOL_GPL(qcom_mdt_pas_load);
 
diff --git a/include/linux/soc/qcom/mdt_loader.h b/include/linux/soc/qcom/mdt_loader.h
index 74886f772d46..f49de7b388bc 100644
--- a/include/linux/soc/qcom/mdt_loader.h
+++ b/include/linux/soc/qcom/mdt_loader.h
@@ -15,10 +15,6 @@ struct qcom_pas_context;
 #if IS_ENABLED(CONFIG_QCOM_MDT_LOADER)
 
 ssize_t qcom_mdt_get_size(const struct firmware *fw);
-int qcom_mdt_load(struct device *dev, const struct firmware *fw,
-		  const char *fw_name, int pas_id, void *mem_region,
-		  phys_addr_t mem_phys, size_t mem_size,
-		  phys_addr_t *reloc_base);
 
 int qcom_mdt_pas_load(struct qcom_pas_context *ctx, const struct firmware *fw,
 		      const char *firmware, phys_addr_t *reloc_base);
@@ -37,14 +33,6 @@ static inline ssize_t qcom_mdt_get_size(const struct firmware *fw)
 	return -ENODEV;
 }
 
-static inline int qcom_mdt_load(struct device *dev, const struct firmware *fw,
-				const char *fw_name, int pas_id,
-				void *mem_region, phys_addr_t mem_phys,
-				size_t mem_size, phys_addr_t *reloc_base)
-{
-	return -ENODEV;
-}
-
 static inline int qcom_mdt_pas_load(struct qcom_pas_context *ctx,
 				    const struct firmware *fw, const char *firmware,
 				    phys_addr_t *reloc_base)
-- 
2.56.1


