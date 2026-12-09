Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1691E606A31A
	for <ath12k@archiver.kernel.org>; Wed,  9 Dec 2026 19:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yOchpH3V;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JVQNlW8q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=appV7LBc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9J0xFFKYLz52QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=; b=yOchpH3VjkNwZU
	1ND9nPIV+RvAz/UnAl1evKbAorASnKw6/HehXJ+UdiVLlK8bWFyPctf5cwd4gIFKatQhqF9RlvYHG
	VC1Zze82eCU+YR7F4epVdvrQvu6rvq7uTjPgFklcvZOaQs6P8Xwx7bYE6PffEdNxDj7Lxvt1VZADS
	I2vxmB9FB36oV1GTvFaXrqHUwDcoMLDyfU/MPDzPw0m7p8z1OcevyFutMYpe0nX3Md1Gcf4EVmhKX
	lm+i+oKikLzIzwyNwfmMy5H3djjozLiU8rSUOGxPB/cZP5k7Mhgc2R2bXmmqUjObB4ky/mtJxAk52
	byIByIjRhs8lv8+ZaUWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNIC-0000000D5e1-3SuD;
	Wed, 09 Dec 2026 19:25:32 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNIA-0000000D5d0-1Xin
	for ath12k@lists.infradead.org;
	Wed, 09 Dec 2026 19:25:31 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FnTff715016
	for <ath12k@lists.infradead.org>; Wed, 9 Dec 2026 19:25:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9J0xFFKYLz5
	2QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=; b=JVQNlW8qRJKZoVNGOgxl1K3zfOq
	OswQV0P4TTHH2pBU/579kxcSJepTNPqz2ipfmSWgg66jYWHS5LLE0ilNXeUtUTbq
	Y8MsbdphHg9ewKPnKgrW5Jt1uPXym9L+SDYj5xnCUA4aI7xQmSPmxIalPmDtTybM
	569btF7ll1EZlHljziKnJffvFCqhXSxxXpYMPHwsRN5zz8UeMFRv98XohB6h5wk3
	bYoOWsKLj8v6FZdWxsIVnC/e0t1mpWxCkOg5jukh8aBaGOMqoLaXKS6vB29x08xR
	3ONHxt5c9pF6X6mC6caaLqBTspnxCY1yolxX/H/PIFOmRVuvA4GHACUPhyQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591a8vj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 19:25:29 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so609900a91.0
        for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 11:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844329; x=1797449129; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9J0xFFKYLz52QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=;
        b=appV7LBctUh/FghRrGhsrnEU6bvRh3H80SuJWHBMCrG5agG+M3xUcmKAuuEeGmSvls
         NHgar3aGqwOOK6RPDYZCGwyHsaJXAdcgWm8WZ73FecgEoeRVi7+ZJJyoqHRsBKaJbraP
         sW0EhLyKcEG/nvwdhb65P6S+TMy5WhwTyTtIJJcBXG5mt0cnjrydPOMLQ9Wcl9AweSZ9
         xjAfyuHcBKVoj3dom/5GZ8gb4y2i4pd6zyIq+6+/2j25UhgazDJt0JhvHxV3kMT3tIID
         kA3q0jd3RPPlu+5wHpKyu0Ede1FhHV0ovnFP+DUOLGwsyi8IzAqr5dY3dsIz6Iv0uS4o
         dLBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844329; x=1797449129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9J0xFFKYLz52QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=;
        b=I8siLhaOfpE1LqkZhE+Ky50FvmEbVwHyeo+NmcBhsHKdsk66B1SKJ5tSL1SaVbeu4F
         myzNcktWtzpCNFR741Vrvv5mP5OOTI9aXDW1pkTMQY4Cidtpk4Qs7K/ZYQht2+WuB3ZC
         TffdBMN8lkSy/lQ0d06YDOOEj9H/y8ivoOyOthFGwI7a18c1fj/LK0Ea8LJqb9dZt5aM
         U1vlndgb/XXQd0zggRLOyFFoGWVoPfatn8oAXoN/MWFu8QtLRwcvIUpyDito3kvISyOi
         eWjyhNgXRY9JA/tSa8xSuGC/3HIz4ZP+K7AGUGp/v40IcagAIXAffW9rBGzzTOI8SjOe
         fLVg==
X-Forwarded-Encrypted: i=1; AL+hErHXdQaV0n7QChNfB9YZ4++mlV37Mh9NOXOfioCq9lDGnj496EYeom6NU5ZdrOCI5q7oN4GlOxA=@lists.infradead.org
X-Gm-Message-State: AB4q+uGqZZdtrU1UFpdi0wZKCqDkm8bjblo+dODzWs757YD+bWl1uJL4
	vojdeQwQw5+dXZcvHKvnASJAtgWyz6ti5DcuEz/IF1wW6JS7GXtLtIqwlueJqp97DX6wn1ckHyA
	yfIsB/mYwCdzF/AkZKxs5MudI3/XpeVxs4nUkDCZ+5K54lABR+X9mho6Dj+AeM8rj
X-Gm-Gg: AZFdTZdRyoSLvjFKas9gfnKvQX9SGtaXw/rByNScCWAMFX/l3UF4dNjPIXKsqY5uK2H
	a6xqK3gbY286cj9KSI2ZcBvrC+a+e7LDOwfal3w0vPTwr1C6YX0UamFghdIvuvyXpYDvVNTvosE
	VJf5pbegN/rTb6HxrLGr9JCghkLmzQVYGOZanJZvvXiCGbxodFv4s5DutENFW4Un1hS/P/a4+st
	TYMXapdM+3RK9fb1QsImbtnNQ/HgiN+v14OItGBcggRNzw9Ubtm4Slg6Mx92Kb1oOwqcMm35XeK
	TUxYBAWRFqdHrJIJQSY2REx9zXX2didMR85xCYsydhv6e9kYVnTd9QCOsKVZHj/CUGQZtccdr5l
	rEMMujsUIYEBN09EMcwEsleCX4J51DxY0oB9gD65uKqvab/rlorOrRCycyEef5BD8c4grkp7s77
	TG
X-Received: by 2002:a17:90a:e7c1:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b86f4f9603mr4499534a91.53.1796844328782;
        Wed, 09 Dec 2026 11:25:28 -0800 (PST)
X-Received: by 2002:a17:90a:e7c1:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b86f4f9603mr4499524a91.53.1796844328368;
        Wed, 09 Dec 2026 11:25:28 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:28 -0800 (PST)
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
Subject: [PATCH v4 2/9] remoteproc: qcom_wcnss: migrate to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:44 +0530
Message-ID: <20261209192451.2978605-3-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: vAeOdSVJWU0OaTz7vWiVtLylsSaQ1k2n
X-Proofpoint-ORIG-GUID: vAeOdSVJWU0OaTz7vWiVtLylsSaQ1k2n
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19ab29 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=BENypEIf3hN4rM3MEzYA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX+ShNzAkiuvRJ
 84O/NsU4VfkRE+ekDyqONZMFMZt2Xm8TYHWJwzaRJrnCw+FnhHoFsflggWMAvPpoFvXXp4HXfmo
 gehqHsR6YHDd920JqkYkQj2WA8/qStA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX3VDYqRwFmdTE
 3ncbZYoWVT79bmeerpSkKmNQ5Jvhv2BiH0BFrcHLjH6bdkNPnMeK6okL1UCOkIuixRXWqXnCexe
 y+IXOk+gD9Am/axmVxNZt349ApdqS5Ek+4X9PnPORUgsL2OKtVwj8eTuN7oXSVHZyz7/Tp9W4Kc
 mARh8i78H5Rz44FzlggJ0oad90J99QLipYOu00DexZe8ZP6iDzyiOCBGgG7CC8yTZc9aHk9N6uP
 LsqiSvV//GBJJt71IVKFsfH9wZDetgusf+4cQsYTGzGpAhXBKUjFope9d2Q8I5wm0Va/HlsalO7
 oLhNyA50A8wEWbcxQDov+iSMcrJ+zP/ktSEKjshZQgGKdBlcsMBWavMcpbj4Zm+2FG59c+rm/9e
 Z1hcdwMMEB+TYrFLIkgLnMuwZmKBdpJJqPv5HfqQ/flGpUbyIUmcy+SwpbOQ+rt3zy0WFrmAFYd
 TdgB3qpgGBL2OKutr+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112530_416987_09220CA2 
X-CRM114-Status: GOOD (  16.88  )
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

wcnss_load() calls qcom_mdt_load(), which bundles metadata init,
memory setup, and segment loading into a single API that does not
expose a PAS context, and wcnss_start() calls
qcom_pas_auth_and_reset() for TrustZone authentication, which is
the intended behaviour. However, a new qcom_mdt_pas_load() has
recently been introduced that works with a PAS context and can
handle everything qcom_mdt_load() provides, along with additional
functionality such as shmbridge creation and retrieving memory
from the shmbridge buffer when the same remote processor needs to
run while Linux runs at EL2.

Allocate a qcom_pas_context in wcnss_probe() via
devm_qcom_pas_context_alloc() and store it in struct qcom_wcnss.
Replace qcom_mdt_load() with qcom_mdt_pas_load() in wcnss_load()
and replace qcom_pas_auth_and_reset() with
qcom_pas_prepare_and_auth_reset() in wcnss_start(). The existing
devm_ioremap_wc() mapping is retained for wcnss_da_to_va()
address translation.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_wcnss.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/remoteproc/qcom_wcnss.c b/drivers/remoteproc/qcom_wcnss.c
index 02f38fe29f20..840fa67a6928 100644
--- a/drivers/remoteproc/qcom_wcnss.c
+++ b/drivers/remoteproc/qcom_wcnss.c
@@ -96,6 +96,7 @@ struct qcom_wcnss {
 	phys_addr_t mem_reloc;
 	void __iomem *mem_region;
 	size_t mem_size;
+	struct qcom_pas_context *pas_ctx;
 
 	struct qcom_rproc_subdev smd_subdev;
 	struct qcom_sysmon *sysmon;
@@ -157,9 +158,7 @@ static int wcnss_load(struct rproc *rproc, const struct firmware *fw)
 	struct qcom_wcnss *wcnss = rproc->priv;
 	int ret;
 
-	ret = qcom_mdt_load(wcnss->dev, fw, rproc->firmware, WCNSS_PAS_ID,
-			    (__force void *)wcnss->mem_region, wcnss->mem_phys,
-			    wcnss->mem_size, &wcnss->mem_reloc);
+	ret = qcom_mdt_pas_load(wcnss->pas_ctx, fw, rproc->firmware, &wcnss->mem_reloc);
 	if (ret)
 		return ret;
 
@@ -257,7 +256,7 @@ static int wcnss_start(struct rproc *rproc)
 	wcnss_indicate_nv_download(wcnss);
 	wcnss_configure_iris(wcnss);
 
-	ret = qcom_pas_auth_and_reset(WCNSS_PAS_ID);
+	ret = qcom_pas_prepare_and_auth_reset(wcnss->pas_ctx);
 	if (ret) {
 		dev_err(wcnss->dev,
 			"failed to authenticate image and release reset\n");
@@ -599,6 +598,11 @@ static int wcnss_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	wcnss->pas_ctx = devm_qcom_pas_context_alloc(wcnss->dev, WCNSS_PAS_ID,
+						     wcnss->mem_phys, wcnss->mem_size);
+	if (IS_ERR(wcnss->pas_ctx))
+		return PTR_ERR(wcnss->pas_ctx);
+
 	wcnss->pmu_cfg = mmio + data->pmu_offset;
 	wcnss->spare_out = mmio + data->spare_offset;
 
-- 
2.56.1


