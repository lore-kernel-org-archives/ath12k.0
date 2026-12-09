Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7054606A33B
	for <ath12k@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=03mmb9Ml;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jbNXNDP6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TA+cYtyi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JurktW9Q5Pa3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=; b=03mmb9MlYESnEY
	fQ26drlYp69eEIjt90wBTKHj5A9g3zlTRYRPXfpigPBZf/uG31QNL86yNuofFkj4FiY465oDdIXeS
	3V67A+UpVKIAvv1eT3YxZoWLqmoYMGF0Bbgnaeli75gZqZYnSVKI0Tu9UHPDwh9rMRsIeyBZmlMGa
	D6vePaw4oe5Zg9UTdiI/VMCvzHIZS7jb0ux2Zgj/G4TIiizuASqVvgBDkk0Lr3gCnSuhjC6oHwe4C
	U/HyxMWRAs3NjDaqwtVnRwhaiG17c5c4XmxKLcfimmx8sCnesMcecKE2xknoPtGRhy2XHt6B46jXz
	SmzyRyWbZwPoM2MGLHqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNIq-0000000D659-1w0c;
	Wed, 09 Dec 2026 19:26:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNIn-0000000D61b-0VFi
	for ath12k@lists.infradead.org;
	Wed, 09 Dec 2026 19:26:11 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GjaZX1062992
	for <ath12k@lists.infradead.org>; Wed, 9 Dec 2026 19:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JurktW9Q5Pa
	3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=; b=jbNXNDP6cRsbi/EFq/QzjdJX6qE
	0kZmQ4xzigM51BMVJwM9Dmv737ag8Psb89riNWyTmXUXY7b/gDil0L5BEMXQUxnM
	fuE/kzTCAiZIjwqIeKLr34qULKF9iGKkYDzSfV9oBtPmW9dOAuLmRWmuIvRsMwFV
	3eFRhBh6dAEQp2P/DZpO3N0zpGu9y6crJxhduYn2QAupS9lM089zXsRn4/bk9gUN
	yrW8BOABGuQzSWLOJvK0Zh6zD5ngdWW1ATpl4kVd8vnqBpnBfsymTZlYzeaTKAx/
	VZRvODetj1OR+pHpWomQ8idzSUzP+ZBQUi3CCwbRF6rlbx1uCecL26vCiaw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqtd9x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 19:26:08 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b427e5a37dso1114446a91.2
        for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 11:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844367; x=1797449167; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JurktW9Q5Pa3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=;
        b=TA+cYtyibSK91uh03Um8QizRsXOnc7x1QGR6fM5qxtIxMyfIIwB+BRbBM6mNruCWKE
         CYbwEBTWaMKT29487LZLCiJkKb4N5aJpm8WG/35aLRQEhjO3lf0Gj0ixUCnB7/0LzCMI
         77bbfDEf/+f2/UCC6pmcgTFfFwKOIftV+LjWy/vB99jBo13p16eo5cIQzotN8JxkmeW5
         Io2Gra53jEGnX/KzUkcXxytRF5D0Tj8mTWX3F87n0iz7DLGmySjLR/XScqndo6P1ofKY
         WZaJU0KJ0Xyg8E1/wMN++5Gzw10yyD6BlUJsXHHEsyuhoUMo7P7dYS1wvqlb1KbTfZsF
         y5Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844367; x=1797449167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JurktW9Q5Pa3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=;
        b=uI9XEynwoYzAJd3oxlmrdVTgwEmOe9RamukBTfq5mZOtTr2EyA9l+kfUr5wrRVK2PF
         wLNZHfhiz8IhK4QDx4LJEbMP03CkKVvR0Mp6L5tEhCvi3aK2OghuGMyNqVpfENLwCn4T
         bCe7wZnc7Hdi4DKu/A6XV+QW7F2b+AO5HHg705FPCtt4YrYLHX197zBPcFr7nCSlzqYn
         jNQ7OdTLoZZPH/ATy5pEuY5ON3b5lYE5KlcAYoWtMEdfSNDx5/hX1t9Xyh6RtvZYcl3g
         86tTZwD5y5xbqiRjAaA2C+RCS7e5XJb/1cijK/KM9dnWu4gt6cgr9yuqDhg8qTUoZEL9
         ON9w==
X-Forwarded-Encrypted: i=1; AL+hErFiFCpLGKAiAtmQWzSXhvRO6tgVlVw4sEEL1t9pfNUgdYaGmoPTt2dSYJmo+fdrT9aQztZ0KlA=@lists.infradead.org
X-Gm-Message-State: AB4q+uEFo3nBomuUtVTq878Ok4OQmsNKbYb0xD5IYK+a1OB3QGQlj9uc
	Bf94a+nh3b3d7v3ok4Vh99iBOJElqQLftxueaq4b8Dm8Wi0U9KpG5EsxiUNeZ7JR2eaGKsxXpI/
	eh/hUHvp3aEwfs4T1r+N5uNijSsn4UBMTwBUWCRkrE9hnb42RPdnm/10c4E59yxzS
X-Gm-Gg: AZFdTZekW0QjmjcUyAr3Eq/Ud83n7r5XKCSuDxeymsl8jO8gwl4oTuGMOK13xXec5G2
	dtalKuNdRsDHptawtTTADvYDRZGe8tFp4pbh4y+WlLz+6r8+DFk2xdZTYvA1czFh7PcfWLOXALd
	W/CiSGsGV/Ts/7d4g/eIBu0fTzR474btaK2Ez9VYzXFNCi5rrpsPebruGn2vHhrPvF/k3FAha/Y
	qXHOuIVsb1TnvBmwBk7vahq2qNkcAm96gDEP3w+6hPd2+KB8n71ZQdB4RTCZOmrt1xtk7+fTtIY
	NFpyFRj1rZjEbvpizmV5WSTjIOmWDtVKFpqwGSYDKWj4u5LO+iCVemUydIxH1awpy45LxlK7RsO
	E+7ZRH9fxpuJQP+IL55BqAM30PuBVGIlGu5wHQR3Rqa5EFJ6ARl0f+dmmjtelYF87HWDEuwO665
	XO
X-Received: by 2002:a17:90b:590d:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b86f748988mr4316020a91.53.1796844367122;
        Wed, 09 Dec 2026 11:26:07 -0800 (PST)
X-Received: by 2002:a17:90b:590d:b0:3b5:29e:11a1 with SMTP id 98e67ed59e1d1-3b86f748988mr4315988a91.53.1796844366508;
        Wed, 09 Dec 2026 11:26:06 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:06 -0800 (PST)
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
Subject: [PATCH v4 6/9] net: ipa: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:48 +0530
Message-ID: <20261209192451.2978605-7-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19ab50 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=ee_2aqc6AAAA:8
 a=EUspDBNiAAAA:8 a=P8P2WCEqvqb6tQ3B-mUA:9 a=rl5im9kqc5Lf4LNbBjHf:22
 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX6UEWJE6m+u37
 nH0pBtNXct5j3NMDXM0J63OSObgLvzbYvgNu1AgRyn+rh7wVIMweK2y7ge5tRITaVhEq+pahKlL
 r5Ou/w2tzCjGVpr3NZu01tYMBGqLxTs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX5u/pDdwNaw86
 cKSQnLCKIT1UkBvEGprXLVhDDvqH0dkwRSJSQwpYN+rJP7dRyh4tIAP51AfAPPXQlzjPZYpPd14
 hPBOecD/sZ1zAz11ht9ZV7R9qCQaaUrriE7yKy90JYTWWrQDbwzaPldq/QCXKr3efp8mf32RGBE
 JQeUWW3GmLO5NN5goZ6qk/mZAIrVGkoSgrUNIue+zpUga/ND5HFB5z6OdtwN+R4Nik9DBnRAdft
 Gg7b9ixk+3DgYuJu7g+K4z2S2dWjf1Ui/eMmmUVKhtpGMbZ/37QvELCrnhD75XrFKsPokQq8KzN
 LMsA/ypBf/d4pN6WvyIpKySnbbYxb0h3R2DTbgyV4/dfjApqShBQ2muMw2H9+zOU50dQRbb8E+l
 Gh9j29PmHdzlwjHx40s18e+HY/fqFwXf30Ca+BKrZWblP/sdkrwtxvdtcTmrs5HgdNF1ozc4F7h
 RzLLgN87+gLfpMKsmHw==
X-Proofpoint-ORIG-GUID: 3jtZ6_OtlAafi5RnZSlrzLp3GTzUpBqV
X-Proofpoint-GUID: 3jtZ6_OtlAafi5RnZSlrzLp3GTzUpBqV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112609_286987_BEF1986C 
X-CRM114-Status: GOOD (  16.36  )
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

ipa_firmware_load() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context. Later it calls qcom_pas_auth_and_reset() for
TrustZone authentication, which is the intended behaviour. However, a new
qcom_mdt_pas_load() has recently been introduced that works with a PAS
context and can handle everything qcom_mdt_load() provides, along with
additional functionality such as shmbridge creation and retrieving memory
from the shmbridge buffer when the same remote processor needs to run while
Linux runs at EL2.

Replace the open-coded memremap()/qcom_mdt_load()/memunmap() sequence with
qcom_pas_context_init() and qcom_mdt_pas_load() and
qcom_pas_auth_and_reset() with qcom_pas_prepare_and_auth_reset().

Acked-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/net/ipa/ipa_main.c | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index fa26f36f64e5..883bafbc67bd 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -585,12 +585,11 @@ static void ipa_deconfig(struct ipa *ipa)
 
 static int ipa_firmware_load(struct device *dev)
 {
+	struct qcom_pas_context ctx;
 	const struct firmware *fw;
 	struct resource res;
 	phys_addr_t phys;
 	const char *path;
-	ssize_t size;
-	void *virt;
 	int ret;
 
 	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
@@ -615,24 +614,18 @@ static int ipa_firmware_load(struct device *dev)
 	}
 
 	phys = res.start;
-	size = (size_t)resource_size(&res);
-	virt = memremap(phys, size, MEMREMAP_WC);
-	if (!virt) {
-		dev_err(dev, "unable to remap firmware memory\n");
-		ret = -ENOMEM;
-		goto out_release_firmware;
-	}
+	qcom_pas_context_init(&ctx, dev, IPA_PAS_ID, phys, resource_size(&res));
 
-	ret = qcom_mdt_load(dev, fw, path, IPA_PAS_ID, virt, phys, size, NULL);
+	ret = qcom_mdt_pas_load(&ctx, fw, path, NULL);
 	if (ret) {
 		dev_err(dev, "error %d loading \"%s\"\n", ret, path);
-	} else {
-		ret = qcom_pas_auth_and_reset(IPA_PAS_ID);
-		if (ret)
-			dev_err(dev, "error %d authenticating \"%s\"\n", ret, path);
+		goto out_release_firmware;
 	}
 
-	memunmap(virt);
+	ret = qcom_pas_prepare_and_auth_reset(&ctx);
+	if (ret)
+		dev_err(dev, "error %d authenticating \"%s\"\n", ret, path);
+
 out_release_firmware:
 	release_firmware(fw);
 
-- 
2.56.1


