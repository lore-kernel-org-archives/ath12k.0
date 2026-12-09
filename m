Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492CE606A325
	for <ath12k@archiver.kernel.org>; Wed,  9 Dec 2026 19:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2EPFYZA2;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p49g7ZSb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TBFdSAh2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qC2Ve+aFDHrCUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=; b=2EPFYZA2o5upsZ
	5rdG0hSvpXhW+iC75QPaCSn32fR4pPaNoA17tqFkKCRTTld8/PQGssPRvVfcaw0aqqyWQ5cwOKWzP
	RP3fAlRpQ/7VXLcAUa0hbDMybNiCl54UrRWHKl7FBWWeu8gfUMmfnkgRqzwe+HqjduJUT0+h87VVf
	NpII0WA1kZOR9fUaOKWpzTvRIrQMen5p/UBLf/L9p8rGyUjGRWvxA9k45nRlMamo2RUSKN+8AJE2Q
	TC/5xW75P0xMPpLJmewKORCgq+9SNbL6zorq71IMHlgaL5i6E2V+Aufhl+2sOxJH0gA5GkV0aFpiW
	6rxa3VrpKEoc5UEEJrjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNIW-0000000D5oo-07Th;
	Wed, 09 Dec 2026 19:25:52 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNIT-0000000D5ml-2xhh
	for ath12k@lists.infradead.org;
	Wed, 09 Dec 2026 19:25:50 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9I8E9B513247
	for <ath12k@lists.infradead.org>; Wed, 9 Dec 2026 19:25:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qC2Ve+aFDHr
	CUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=; b=p49g7ZSbIju1rW6Nk4BU33zIoOB
	ovlzXgEi5b5zrkU9/eyar3fFKhw5b61awP7evkRlw7C/S5/8y4FLhJrHZPEjTkYY
	iU5o8LlvFzDwHeWlBFaEk1STgAdZUKQZCh8OzB1Yy8q6b8NR5Y4SKM+E89i6cWrY
	OB/zdx15wQf9A/fkBEr2aJdw8nQpclit4637TzFSrbeERHSoFuSThZfzQOBTZPP7
	FM9l7rKUAee/v1cjduu4ITkN9kXL58U0MKjJV4B10KqPzJnkNEpAu8mnEgCZbTLl
	gABgdQnbrNU/EwBowGoRlf1Y3hMdUiXS7CEMUMMK+8KUFS85Yo4NZaxKDMg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k0ae2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 19:25:48 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so1111031a91.1
        for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 11:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844348; x=1797449148; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qC2Ve+aFDHrCUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=;
        b=TBFdSAh2NZ7hDCrPlHe7pX273BWzfUS3pV65CXD5KDl4hzb2vSMGALyQCwtC/6fJjW
         1VUBpIRRctVweWer2Tjg3nEgdQHSFqX7Gpo5BjYmC4lGU5CkaicFBO2e/unSZls55ADr
         KeKbltcz1kiOmkmxpwCdCoYcDt76aiUoWVZIhcIeJPeDZlHJAoLvo0Y0SnpBGFLFh2FV
         4oBIqbN5i9DDOUKsKQArWjg5QamNsV1HctmMwHb/81FYtEDKsK5umnl4UztcZFc3vWcf
         s9hOWdiRkR76UY1wr3h11jWAMLaXkm8J23LXNN7DnZfVRla91K+4ypMZtr8iGN8Kc/sx
         jI9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844348; x=1797449148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qC2Ve+aFDHrCUFuttd6zXBarStZ3Fr0x3OUCQZDwAiA=;
        b=gwwH8iSUxlmBJk7zsgxiKvQWNUrenzIDhTLTu+fdJYPcZQO9ldhFRQ8nj+rNVHgbaa
         SozutKwAbkEPcHT1mV8ksvsQY7bgNrMjjVRhnYM93uYMzoAubL906yJ0R6oGyHS4UmT8
         BjFOqLOQ32U7MdeueDIQmMc9FmRGejMEEgrjhM9BWmhmKLGP645+rpu+3jj6McywGMAL
         eYoVOwyuucJpC0L7aJqupnRs3Mv7JhZx8PAEMkC2zw7YF5NfXp9JMxjDA+4vDctO3Z5N
         ivPXVeS0tDwNDpzTyeUUdmdwaysXwvFyoUrgxRfRJpYeMNFi7+tuTV3GSYR89aZa3rb2
         VZtQ==
X-Forwarded-Encrypted: i=1; AL+hErEHdgG33N5sL7sP6hpwgaeZMsl98n+1Rw5+L4WZXnypoklnnc4y9r7sQF70kEVozpsMxkWXJno=@lists.infradead.org
X-Gm-Message-State: AB4q+uHdGi16wS3WtwJRltOq/X4MzSij9kWbzebptoczNwssHmW6tN9c
	v2Z6KAWzYd+pF7YkOq0rAoxE6eyp5T6EDDp1mvn5MzlrFe+o9SBtCrRUMSX+JGq8BkZPsAORU2j
	7dKaAwfcEpJ53orNhdn0j6lwfzmwnqNALgl6pOQhOD5323rWkhcHrY4xVvCO0CGvZ
X-Gm-Gg: AZFdTZdR1SlxiKAJtj4nYsQtBO6Q72FXvP/Pw7laiwu7q13vn4hyGMltP9P0SmeE5aW
	02CsTjwBOlt0zQrj/BkeD6WtT41nP3lz1x1dLFp2tATH2rv6lRil7/ZlajoWYwy970oOii2QPSb
	Qs5To8DR0/VjAb1Ogh/D3sIb5BtYyet2Qtv3G79JBiENi0xeHFjwLGJTaXr8SdMQfyymLS9wwDa
	byc1tTCGDkciFa2T1/U768gxf1DhENzmpzfxDr9LXX3qqcIBKzsoaEy1WGCyT06cqY9Cd13kQ0F
	o+Z2OPwHWYUFZvHWcyHMj4xK0+0twvhIpS97ciYrLrF3yYYkNwM65GcfF3HOT4RDM9b1WL4fnRg
	r1bvvyYR4NDYumHuSm2EnRhJ+zdPNcAO/ZYjnF/u8E9gS+pzB1jWWzHw0YwcsFOXudpBFRLeRQ/
	0d
X-Received: by 2002:a17:90b:1652:b0:3ab:189b:6981 with SMTP id 98e67ed59e1d1-3b86f35ed02mr3924141a91.48.1796844347717;
        Wed, 09 Dec 2026 11:25:47 -0800 (PST)
X-Received: by 2002:a17:90b:1652:b0:3ab:189b:6981 with SMTP id 98e67ed59e1d1-3b86f35ed02mr3924096a91.48.1796844347156;
        Wed, 09 Dec 2026 11:25:47 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:46 -0800 (PST)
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
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: [PATCH v4 4/9] media: iris: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:46 +0530
Message-ID: <20261209192451.2978605-5-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Ch9clc4OD0fVKH_vg-Jk96vldQfjjUev
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX2tajqB28Nj1S
 qQekGT1OMBcf8PurfV70IchUuNfUI4RWj4BKFKP6+Y5CGrLmL0URgmbsPR9TbP8IA9cirUxVUyG
 N6+S66YD6TGitoJ6rzdeypUkNwr0u8k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX1HJEbp3e+fdD
 +7bKmWj8TvsMyR4RsQGqQyCf0judzLRfEA0UASnedEDRpFnS1ncB7e0ENEr6KRcKvIKFKVdNhXe
 cllZioebhJskTfKwEOv4FbuAG9ark+K+AaBpqzwUXfmjNAtHz7k1jHiXi7GV8Cc3OTgvrW5sBmt
 icj3Q28A8btmBWLNHL8YF7mIulxicJGPKMkv0bz2Ge8R4tvvV4ifT6FWmUnKzgBSdTK1owq9Vg6
 F/HMsHhNvZR3XFBPhkJ6qGVObDz2o9o3bqqAVKF0kHiXYFA7TaIp4egNuHmTSamGKmS0A7sVXSc
 sGwjezfuyZUzfxxON3Z3B2hq/FSn/7tijrzkynP6x5cBAeCMDHPp3puX9RlwxbpnHX00bZWjOoX
 uObrXLqunLJRALNLW6wCvauOLtvM3FJxMFVZhy0OgOU4r7ny7PnaSqC0NQG3vTTZh9M7hxmTfHA
 +bQrfUBTYU7i7iVb+7Q==
X-Proofpoint-ORIG-GUID: Ch9clc4OD0fVKH_vg-Jk96vldQfjjUev
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19ab3c cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=0taKFLn-hLWpjNWZEgwA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112549_878367_277F6DB5 
X-CRM114-Status: GOOD (  18.44  )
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

iris_load_fw_to_memory() calls qcom_mdt_load(), which bundles
metadata initialization, memory setup, and segment loading into a
single API that does not expose a PAS context.  iris_fw_load()
calls qcom_pas_auth_and_reset() for TrustZone authentication,
which is the intended behaviour. However, a new
qcom_mdt_pas_load() has recently been introduced that works with
a PAS context and can handle everything qcom_mdt_load() provides,
along with additional functionality such as shmbridge creation
and retrieving memory from the shmbridge buffer when the same
remote processor needs to run while Linux runs at EL2.

Embed a struct qcom_pas_context directly in struct iris_core and
initialize it with qcom_pas_context_init() inside
iris_load_fw_to_memory() on each call.  Replace qcom_mdt_load()
with qcom_mdt_pas_load() and replace qcom_pas_auth_and_reset()
with qcom_pas_prepare_and_auth_reset().  The
iris_detect_firmware() scan retains a separate memremap window
after qcom_mdt_pas_load() completes, since it needs to read back
the loaded image data.

Reviewed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_core.h     | 3 +++
 drivers/media/platform/qcom/iris/iris_firmware.c | 9 +++++----
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 3e4cf652bf39..01d1e4377812 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -9,6 +9,7 @@
 #include <linux/types.h>
 #include <linux/dma-mapping.h>
 #include <linux/pm_domain.h>
+#include <linux/firmware/qcom/qcom_pas.h>
 #include <media/v4l2-device.h>
 
 #include "iris_hfi_common.h"
@@ -82,6 +83,7 @@ struct qcom_ubwc_cfg_data;
  * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
  * @inst_fw_caps_enc: an array of supported instance capabilities by encoder
  * @iova_state: a pointer to an array of dma_iova_state entries reserved for restricted IOVA region
+ * @pas_ctx: PAS context for firmware authentication
  */
 
 struct iris_core {
@@ -129,6 +131,7 @@ struct iris_core {
 	struct platform_inst_fw_cap		inst_fw_caps_dec[INST_FW_CAP_MAX];
 	struct platform_inst_fw_cap		inst_fw_caps_enc[INST_FW_CAP_MAX];
 	struct dma_iova_state			*iova_state;
+	struct qcom_pas_context			pas_ctx;
 };
 
 int iris_core_init(struct iris_core *core);
diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/media/platform/qcom/iris/iris_firmware.c
index 16e19c65c7ba..b0f07a9e5a05 100644
--- a/drivers/media/platform/qcom/iris/iris_firmware.c
+++ b/drivers/media/platform/qcom/iris/iris_firmware.c
@@ -200,6 +200,9 @@ static int iris_load_fw_to_memory(struct iris_core *core)
 		goto err_release_fw;
 	}
 
+	qcom_pas_context_init(&core->pas_ctx, dev, IRIS_PAS_ID, mem_phys,
+			      res_size);
+
 	mem_virt = memremap(mem_phys, res_size, MEMREMAP_WC);
 	if (!mem_virt) {
 		ret = -ENOMEM;
@@ -208,9 +211,7 @@ static int iris_load_fw_to_memory(struct iris_core *core)
 
 	memset(mem_virt, 0, res_size);
 
-	ret = qcom_mdt_load(dev, firmware, fw_name,
-			    IRIS_PAS_ID, mem_virt, mem_phys, res_size, NULL);
-
+	ret = qcom_mdt_pas_load(&core->pas_ctx, firmware, fw_name, NULL);
 	if (!ret)
 		iris_detect_firmware(core, fw_name, mem_virt, res_size, desc);
 
@@ -232,7 +233,7 @@ int iris_fw_load(struct iris_core *core)
 		return ret;
 	}
 
-	ret = qcom_pas_auth_and_reset(IRIS_PAS_ID);
+	ret = qcom_pas_prepare_and_auth_reset(&core->pas_ctx);
 	if (ret)  {
 		dev_err(core->dev, "auth and reset failed: %d\n", ret);
 		return ret;
-- 
2.56.1


