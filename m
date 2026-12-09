Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E09A9606A33C
	for <ath12k@archiver.kernel.org>; Wed,  9 Dec 2026 19:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CYwxvpou;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iNJVaI5d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WFU0pg2u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=; b=CYwxvpouMoCAvf
	bELEOO29eAlCai93LbJje3EHpmDTD9ialdDMNJcrSs750uwqI6ZMC3HbUi66qWYpXQGXIKyn9ibWo
	fxnr3nDkbW7evzRfqoKQdBWXIBD3OqaUzVc5JaOsKzdAhQZE65XSFOIDBzlUBOW3hRSJnECYD/R9X
	pX8uHR502gQdyPGUwo5GpeDgVlb1Em33fGelqfWds9jHhBkJ8ncUmTEAlgrwjiN/25EgWvLk2pZZc
	nxGTZU2mKUwLEUOPMjZ/Pf1mFIdVHTBHlxrAVDngRMusZfOjYtC1v3kC0iB1n+tXOC/fGUiY0/wvP
	ZC3KKp/wELY/hoWsWHNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNI2-0000000D5aQ-2qbl;
	Wed, 09 Dec 2026 19:25:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNI0-0000000D5ZP-2eqZ
	for ath12k@lists.infradead.org;
	Wed, 09 Dec 2026 19:25:21 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H5qsJ2749070
	for <ath12k@lists.infradead.org>; Wed, 9 Dec 2026 19:25:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=RL9ykVM85/x
	p8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=; b=iNJVaI5dwrg874I9g0X1fGaVZPJ
	edDtKGa2iQC3xoG/USuinATy6g0t+eSiM8jOC84rubPstRkiwJ7Y9B9p91Gpa2W2
	Se8lK1xdPogdqEyWBWFKlFBgdzW+9pWpzvlqyjqv5mOAmSu0Azvnf3qEekep3R+H
	vASttRZokf3hBgz6g1dxl1oNa5lWvpj9pUNcKQahvt/VVq7SPEGKDM+UWslnLnun
	TXZviL5dyJGnkcr/FZFDL3hCBhR8IMYKKsCmQCa0PB34DlSs0PnndP7NuT2a725C
	4YNq6KY0faCMg60xwHK9g36EGrb9P3goFImA/jDakpiwfmYcHSCc7TcSMJQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b8r74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 19:25:20 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1179517a91.2
        for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 11:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844319; x=1797449119; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=;
        b=WFU0pg2uKtMjwJhylp7C5xvW8iE0iV/GA/C0SN10tM+FNzdBHlHn7x9bz2/8wXGpst
         1A44qLsjSeUoQ0tJoJjud6DmmmGE7t34Gn3bt1yAVqSPBkkma2SsQHjWWwEsFqUPIOtQ
         lsnrJeeGzXq7ucwfEjrcefwgkGNEnejmSRh1Rus5cyMd0+3UvGCDGD3letQBdFWApHDf
         7qU4tCEKLoCBsRqQ5PDMOOUyf7S+AsFNrYRnzp117rkvOBbYx1l91BTfLLpozuLEqjmi
         LG1KV/HTWP03nhv2gmgJRqRunkTOjC5ybBF92UqSXusL4Vrcd+VluebSiuSIO2TkgilD
         pkqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844319; x=1797449119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=;
        b=EbV+c23t/1HoILGg39X9uWEe7TVgyf3vH1ql4Mt52Zwgl46iUAEbpaOS0hdxyJlS9u
         IppMjtZqs86ArNDOo6unYVTZrmctdpcOkqbkaCfSf66G72pw+mzz0fTgVFwO+6yM0mC9
         s+ZDm3bhSq7ev9r9KKwgCtASkBuz4L/2Co3wxNvLN0w2GZtmAL8aOs1o0D/koVB1tnO9
         H+7bCr4JJ3Bmcbu0NXtyfLyr9sJSgfMcT7Og8o0wYQtg/7mTap4/sNhzUXq598J6e0sY
         s2H0i9xSz8qNl8wnOE1EqH70VtH4yWFbGzEEw7ln/NCdg3qQ72S5PmcFtq1qQB7PQc+Z
         I+sw==
X-Forwarded-Encrypted: i=1; AL+hErEIlKn4SpgblHPtVmjQcxoFN7Uujnk6qq2c6v+L89Tj6uuQ+Ifx4KFGZv1iZKr8+r6PpyzaR60=@lists.infradead.org
X-Gm-Message-State: AB4q+uFnnDXH9mLRHy+PM5X5oWmLnEJixH65+kE471UDpx9TaWt+087Y
	KwlcpIGI8pgvpXc8PoZefm0xG7QxJQPqTMImpEFD9W+c1hE8kbRXtNEyZvWeL1s3ZZmcNc0cbSY
	2CRFtr4GpVRJ0XRXxe51DEqXwinTxXwYmmxIghT1aPI+WL6b6G9oN+nX6KUT3Ja1+
X-Gm-Gg: AZFdTZca1o5nuG6tSoXfVvfImgQnsOxCTbNpEOGCpFINZA06f088Kxp/JiChqVgA62d
	jYU/YCRZ8yNOb/+d+b+amseMh8wkuLMjFuL2zwjkkDsf4pNExh4YtFmv1aZ6V4zcgubEYh/QCla
	X4oRsLqUDigGGqXpd1hyYiBIMy9T4l1UmxXxHFcxGGmFv1t+cpycZST2hjQQvM/S5LIFWOT+WN0
	xNAtmLbW4JgI4+33QIyGC38bkejOAjkShVLvBj2wsMU/UfmIq+R/jJA5TY+xafzJplOvTOR6juN
	+5Oe5WDlX5dv66DmXck14ajJoG3jcIC0pMCcJP4g4Q3R4gZ/z4zdNYYccZReu0wjn3RySmLnfG8
	GrTd1smfwhMXEYq0hNcEL9H7lHPQF1ku3o95Jrj3rVvyB/SqVOtItweqZ4RJh5zQH1A28gc3Tds
	MV
X-Received: by 2002:a17:90b:2ec4:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b86f35a6afmr3561761a91.42.1796844319429;
        Wed, 09 Dec 2026 11:25:19 -0800 (PST)
X-Received: by 2002:a17:90b:2ec4:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b86f35a6afmr3561720a91.42.1796844318829;
        Wed, 09 Dec 2026 11:25:18 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:18 -0800 (PST)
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
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Alex Elder <elder@riscstar.com>
Subject: [PATCH v4 1/9] firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context
Date: Thu, 10 Dec 2026 00:54:43 +0530
Message-ID: <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX8z3ijcwt8bUa
 rnn1T/tjfecFWA1DkC8cGssx2aCHZ9xaFJ0XI+6alI+tEGg/Yrd7LJAcJyHqHLSlSCkvjpMiuBl
 jq8bgl+rNbcVQVmxfFDHzVUAgW5BYKI=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b19ab20 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=ee_2aqc6AAAA:8
 a=EUspDBNiAAAA:8 a=A8JJMgtFIkyHT4jqAlUA:9 a=iS9zxrgQBfv6-_F4QbHw:22
 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-GUID: n-1XQoi5qfT9Zey8WP3i8fzZAKIa_KP2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX4P43e8gf9upR
 nsPZwsKfMOtzs8NAM9G+ztgBtdzYVoYGAcJdnZAKDL/nR4d4SE18ivWbybRkKg286FCEvI+91Fw
 +QeNKK6z0a8joG8UmrQ/A9/zEjEW6Cr4UZYlNkL3UAuJuS4sLbb0Nn8WQ7ZOEVWOs8Tdim/ldms
 jYMEyzMK+JWY3qU+DqKFAkJdWtH25kr6/3QSuG37pRB2B6PgWDQXMx4ezq5ibFfoLPZ0NM4q93n
 N05/QggxULo1lqdTW+gZIhdyzGE7GTeRArSmHyno19NjBR3Zo10ear9/cAWLgnaFAQNWhqcKB74
 maI3mMGhXxOBOkSOpIaWnvB3iwfpyDi6IMOZpwxji676JBTsaqfQAkThK1a0wVC7fBLalF4OuSh
 MPzNDvtuForMxEUXLoaHkqufiJRjPyHwtDGgaC76w074igRm2cmLFbNYXfeKuhwQt14z7fk7yOk
 Mg3wFm7to2qZ02v3+oQ==
X-Proofpoint-ORIG-GUID: n-1XQoi5qfT9Zey8WP3i8fzZAKIa_KP2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112520_681412_C292A2DD 
X-CRM114-Status: GOOD (  18.22  )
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

devm_qcom_pas_context_alloc() allocates and initializes a struct
qcom_pas_context using devres.  Several callers, however, either live
entirely on the stack (short-lived helper functions) or embed the
context in a larger structure that is already managed by other means.
Forcing those callers through the devm allocation path is wasteful and,
in the case of functions called on every power cycle, causes a devres
entry to accumulate on every invocation.

Add qcom_pas_context_init() that initializes a caller-supplied struct
qcom_pas_context in place using memset + field assignment, with no
allocation at all.  Rework devm_qcom_pas_context_alloc() to delegate
to qcom_pas_context_init() after the kzalloc, so both helpers share
the same initialization logic.

Update the kernel-doc for qcom_mdt_pas_load() to reflect that the PAS
context may now be initialized by either qcom_pas_context_init() or
devm_qcom_pas_context_alloc().

Signed-off-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/firmware/qcom/qcom_pas.c       | 26 ++++++++++++++++++++++----
 drivers/soc/qcom/mdt_loader.c          |  4 ++--
 include/linux/firmware/qcom/qcom_pas.h |  2 ++
 3 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/qcom_pas.c
index 567b8e64ffd6..7fb3eae7cedd 100644
--- a/drivers/firmware/qcom/qcom_pas.c
+++ b/drivers/firmware/qcom/qcom_pas.c
@@ -14,6 +14,27 @@
 
 static struct qcom_pas_ops *ops_ptr;
 
+/**
+ * qcom_pas_context_init() - Initialize a peripheral authentication service
+ *			     context for a given peripheral
+ *
+ * @ctx:	  Caller-provided PAS context to initialize
+ * @dev:	  PAS firmware device
+ * @pas_id:	  peripheral authentication service id
+ * @mem_phys:	  Subsystem reserve memory start address
+ * @mem_size:	  Subsystem reserve memory size
+ */
+void qcom_pas_context_init(struct qcom_pas_context *ctx, struct device *dev,
+			   u32 pas_id, phys_addr_t mem_phys, size_t mem_size)
+{
+	memset(ctx, 0, sizeof(*ctx));
+	ctx->dev = dev;
+	ctx->pas_id = pas_id;
+	ctx->mem_phys = mem_phys;
+	ctx->mem_size = mem_size;
+}
+EXPORT_SYMBOL_GPL(qcom_pas_context_init);
+
 /**
  * devm_qcom_pas_context_alloc() - Allocate peripheral authentication service
  *				   context for a given peripheral
@@ -39,10 +60,7 @@ struct qcom_pas_context *devm_qcom_pas_context_alloc(struct device *dev,
 	if (!ctx)
 		return ERR_PTR(-ENOMEM);
 
-	ctx->dev = dev;
-	ctx->pas_id = pas_id;
-	ctx->mem_phys = mem_phys;
-	ctx->mem_size = mem_size;
+	qcom_pas_context_init(ctx, dev, pas_id, mem_phys, mem_size);
 
 	return ctx;
 }
diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
index 0d55e9e0af3f..c6ec67e1da09 100644
--- a/drivers/soc/qcom/mdt_loader.c
+++ b/drivers/soc/qcom/mdt_loader.c
@@ -476,8 +476,8 @@ EXPORT_SYMBOL_GPL(qcom_mdt_load);
  * firmware segments (e.g., .bXX files). Authentication of the segments done
  * by a separate call.
  *
- * The PAS context must be initialized using devm_qcom_pas_context_alloc()
- * prior to invoking this function.
+ * The PAS context must be initialized using qcom_pas_context_init() or
+ * devm_qcom_pas_context_alloc() prior to invoking this function.
  *
  * @ctx:        Pointer to the PAS (Peripheral Authentication Service) context
  * @fw:         Firmware object representing the .mdt file
diff --git a/include/linux/firmware/qcom/qcom_pas.h b/include/linux/firmware/qcom/qcom_pas.h
index 6a5a3860f174..d80aa2b43def 100644
--- a/include/linux/firmware/qcom/qcom_pas.h
+++ b/include/linux/firmware/qcom/qcom_pas.h
@@ -36,6 +36,8 @@ static inline void __iomem *qcom_pas_ctx_map(struct qcom_pas_context *ctx)
 }
 
 bool qcom_pas_is_available(void);
+void qcom_pas_context_init(struct qcom_pas_context *ctx, struct device *dev,
+			   u32 pas_id, phys_addr_t mem_phys, size_t mem_size);
 struct qcom_pas_context *devm_qcom_pas_context_alloc(struct device *dev,
 						     u32 pas_id,
 						     phys_addr_t mem_phys,
-- 
2.56.1


