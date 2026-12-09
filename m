Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6DB606A31A
	for <ath12k@archiver.kernel.org>; Wed,  9 Dec 2026 19:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a18scese;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H5iSf9Vo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vd380ywH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=; b=a18scesecGaDgz
	t18QvGbjCiRsCQ9wqeRYJy4UQuHrmDsbkdd7GYg41nn3MqXFzOTdPuAv0q0uX2rJwpkwPhVW9xE10
	pkBul9mTfYORSuImNDfIafl/V8QNEkYLgFhOlhFtDLuHqG5JuiKU9s1P2gKoLvSCKGKLJTL2t4zmo
	7BhAws5Fmk+9QUPCKAJsUBJksc9yvIKuTrNJ6bGQngWFqoNzszTKvSrW+L/gC16/2WKpBkFp835bN
	AdyuJlGgTfCm2Z/sDi/TgT7pps3r3vbZsB8u9snKup5wd27HD6hjLqAgUw1foAOQn3ozvC64N/QD5
	VHjKq3L3Cy0YadRL+Lkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNIL-0000000D5iX-3u2P;
	Wed, 09 Dec 2026 19:25:41 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNIJ-0000000D5hT-2jA4
	for ath12k@lists.infradead.org;
	Wed, 09 Dec 2026 19:25:40 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FmVrl712984
	for <ath12k@lists.infradead.org>; Wed, 9 Dec 2026 19:25:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=raA8N23KTyt
	51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=; b=H5iSf9VouDzspnm6Izpb82yMAIs
	zhjtV+FHuLqoJ5wm2NWkFkB/W3HezmvvzWFT0EBmwMvIHxjw6rHxnfA6GVEWtCOm
	uwK+2laLWiwScFYgz2jRl/dcQENWFYeaw9426Y3UILqRCBjXrZbq3fK4QVh6zTft
	3bwSaWN1jZb4Cqy5WQBB5ujYDFRDgE2L6R9yBdOPo2U8Fzyq2IRdBv3/b98WmTrC
	Ip1pthT1fKVK97PfMjcAOalEEDz2+DqWGmyMnA0ExRHBxdom79onNRvhE264w6p/
	mkt2Cnt1fgCWYEu/HR2uw/mIFIT+7Rw/N9q2rUGkQCKkFN8PclO82TB+YTQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591a8w6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 19:25:38 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1062801a91.1
        for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 11:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844338; x=1797449138; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=;
        b=Vd380ywHihEmzeqA77OjoqrWiIcetqI7GQIQ1RbsB7M2fVVXHSgqExq7fQ6xmgDB/N
         mQQHsNaexynpeN35ngG22C0P3zWAian4EhxE3eUKucAq8LPlmL/4SlAlgXYqcVJffUL8
         sEcLOO5/zVHG8ust58GcZnSp84BwzIQ8yVMNtG8ccEPVJjARDHcfT6OLcIFMnQcfxfcf
         BF+xP2IdzNRC5brmINQMXfQ+FzcDtTMMkTGd1Co6FNK2Qpi6uQXh0xifFymqBgQZ/4CN
         cGqb0cPxr0573XBSHnT7jTfr9icI/4CAMjM3/x8fW+D1nfBS/8j++eqVijKgRM3VoqVa
         thYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844338; x=1797449138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=raA8N23KTyt51Uo57ZWV4DhwcUMb75H8CO2sfTWj0lg=;
        b=w6cVR2xHdt1i0mZOWBaLTezTMVsXm3XMGzcLL0QK2No1C+57LrFjgxz7a90mphkO8E
         RxwKyeeaT3GNTrXxelhNRxLHes9ytcqg72VSzYb+gULCX+GDzZQRcADYvMKrOcCpi3d9
         bv/yDACvH7SsHXKXxZOzJca4VN3i0QEpHUsI7FG4Zs4CfSWgTtpLn4C70xxlU7Hb+vaP
         1BnTH4fqcBdI5zcWH2/x82PUQoe4KYEAcfwOd24eG8yME2Xg/e2Z4cy9YhqFiAc59F6s
         W16m/7wBhtt1L+MGbgKoeBbo8cqNmAjItNF4Q49K7qhY1dcTBi/7DcZIUm7La6pzJAAf
         z7gA==
X-Forwarded-Encrypted: i=1; AL+hErF32rGkFHV6asQbE54/yFAHU6S0g9eNMfG3E+1XGsu9UsHmRcCMbgPbdKtJIXJggO7Cb4dqqPQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uENpZY7taCfx8jVtSXb3G0Gvm4JRyAZ3dslyk5daIdpfW+NQEXe
	iP9YezeEBWFdnzoIhWY2kjNqVdsaegSlAhX2913wVOL0oGNXUqhDpX459Se2auwqfPzKTHYSI6e
	/Y8D/LnxrI3sknEq/aWe9JEUeB9MFmHp1HjaCZUyx5ituqVd9On4D0JcoyNqMicZY
X-Gm-Gg: AZFdTZd3LjzCp+OPoLH8QcF5o68Yt3jSLWUmEK/iHR7QOpuiykjjeira6aGqD0iQsCq
	8WwY1lupyHkwwVl2xc0ft0PbsqBeWEjsvLq2iT3KnHw0/qqAq1sluuHGOXX0AnLLYMzCa9OwCMQ
	/Yx9YLZTtWGsyUplK3wyzt5DmDO3V2ViAP995QnMfJ5ZhwRKcjvlWncu7EDTFflPTa2J5yvI30z
	h35NvTRnj6VEpkons97fp+wm7Ve7UoeWSvsqY0l6Dg/XhDr0v1KkDwfcYvy/2mxQ4TLobuhkRpe
	fRDjCAsgqynevn12w3ZrRw2Dl514fKeIfi7qBVpLaFUoFRP8HhfhOawadirq9rkGlOUrWyfdb97
	5dXcDOPk8PxRf4uXnD65zzuZAg+KVNvBrrCnfDOlwNWV2QHo/m04vajDJybyU8uEGr5g00gkjnO
	Ts
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr3953861a91.32.1796844338291;
        Wed, 09 Dec 2026 11:25:38 -0800 (PST)
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr3953828a91.32.1796844337615;
        Wed, 09 Dec 2026 11:25:37 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:37 -0800 (PST)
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
Subject: [PATCH v4 3/9] drm/msm/adreno: migrate zap shader loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:45 +0530
Message-ID: <20261209192451.2978605-4-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ee-66W7pyTrAYYAzTOsM_o3o0nw_l_lo
X-Proofpoint-ORIG-GUID: ee-66W7pyTrAYYAzTOsM_o3o0nw_l_lo
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19ab33 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=zg618T-2U28-L6wfSYIA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX4kU37BnqHah5
 aHUUlClHDtMT1I3YdDmwEwAIx5eoCW241gQPY0sUh7A0o53t1w0FIyRBx74YtbjaCNjCjkBTcTQ
 LlQmCRq6LtV7bM1Pxpt9Geu0QFSNyfo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX0bhIks0ZmJFB
 B3ex7km1Wjn1SKyefiKijnzKs0v2PsrbJ3kIJ1oRNHmTVVD6wZmkFLS7BWogFMpx5nCdRbT/WFR
 kW4mJeAT/BVIoKus0v801XKNKKTZLfnmih5qIdq+EPfeDnMyxUBHsGPiDe+7tndAKkd1VQWBHsP
 5gIQ8MXKYjYnjBiIQ80q7Jl4QKOLwG9zt8fgjWW6aQkBhxTDI/Rbcd37FhNDTxIo4xA9J91LlUb
 30ZFcwy3B2tJi1y979ZLRGqjtEZWVZ18dtSWQppK06gQG7Mi+UwXrMZdawDzGSLuxcnKVM7qnGY
 dPZRvoQcteyMPpwYNXg2aEryRT8S7C8GL5Fd3ThIIf7aPPvtmjEDUlOtDRWWNrbKsUomfopRsFs
 1Wdrm8SIV5YfXYJZiJyttcTqVtfS85Vfk62GdRBofwGJ8ndOfg8eKuAIYpWfwScdfkKAm0nAOuq
 A87FlNivBXhH7pmX+tw==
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
X-CRM114-CacheID: sfid-20261209_112539_693805_29B1A171 
X-CRM114-Status: GOOD (  21.71  )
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

zap_shader_load_mdt() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context.  zap_shader_load_mdt() also calls
qcom_pas_auth_and_reset() for TrustZone authentication, which is the
intended behaviour.  However, a new qcom_mdt_pas_load() has recently been
introduced that works with a PAS context and can handle everything
qcom_mdt_load() provides, along with additional functionality such as
shmbridge creation and retrieving memory from the shmbridge buffer when the
same remote processor needs to run while Linux runs at EL2.

Replace both with qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
using a stack-allocated struct qcom_pas_context initialized by
qcom_pas_context_init().  zap_shader_load_mdt() is guarded by a
'static bool loaded' flag so it only runs once; the stack allocation is
sufficient and avoids any heap overhead.  The manual memremap/memunmap
pair is removed because qcom_mdt_pas_load() handles memory mapping
internally.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index f527ea1aaab9..63a572a15620 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -34,11 +34,11 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 	struct device *dev = &gpu->pdev->dev;
 	const struct firmware *fw;
 	const char *signed_fwname = NULL;
+	struct qcom_pas_context ctx;
 	struct device_node *np;
 	struct resource r;
 	phys_addr_t mem_phys;
 	ssize_t mem_size;
-	void *mem_region = NULL;
 	int ret;
 
 	if (!IS_ENABLED(CONFIG_ARCH_QCOM)) {
@@ -121,39 +121,32 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 		goto out;
 	}
 
-	/* Allocate memory for the firmware image */
-	mem_region = memremap(mem_phys, mem_size,  MEMREMAP_WC);
-	if (!mem_region) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	qcom_pas_context_init(&ctx, dev, pasid, mem_phys, mem_size);
 
 	/*
 	 * Load the rest of the MDT
 	 *
 	 * Note that we could be dealing with two different paths, since
 	 * with upstream linux-firmware it would be in a qcom/ subdir..
-	 * adreno_request_fw() handles this, but qcom_mdt_load() does
+	 * adreno_request_fw() handles this, but qcom_mdt_pas_load() does
 	 * not.  But since we've already gotten through adreno_request_fw()
 	 * we know which of the two cases it is:
 	 */
 	if (signed_fwname || (to_adreno_gpu(gpu)->fwloc == FW_LOCATION_LEGACY)) {
-		ret = qcom_mdt_load(dev, fw, fwname, pasid,
-				mem_region, mem_phys, mem_size, NULL);
+		ret = qcom_mdt_pas_load(&ctx, fw, fwname, NULL);
 	} else {
 		char *newname;
 
 		newname = kasprintf(GFP_KERNEL, "qcom/%s", fwname);
 
-		ret = qcom_mdt_load(dev, fw, newname, pasid,
-				mem_region, mem_phys, mem_size, NULL);
+		ret = qcom_mdt_pas_load(&ctx, fw, newname, NULL);
 		kfree(newname);
 	}
 	if (ret)
 		goto out;
 
 	/* Send the image to the secure world */
-	ret = qcom_pas_auth_and_reset(pasid);
+	ret = qcom_pas_prepare_and_auth_reset(&ctx);
 
 	/*
 	 * If the pas call returns -EOPNOTSUPP we assume that this target
@@ -165,9 +158,6 @@ static int zap_shader_load_mdt(struct msm_gpu *gpu, const char *fwname,
 		DRM_DEV_ERROR(dev, "Unable to authorize the image\n");
 
 out:
-	if (mem_region)
-		memunmap(mem_region);
-
 	release_firmware(fw);
 
 	return ret;
-- 
2.56.1


