Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8365C606A31A
	for <ath12k@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oNUP2mF8;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FUSi+55i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KNt8E1vq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FCuoIVuyeQ+B99Tue11amol9a30EwKS8qHtjtE399aQ=; b=oNUP2mF82Mg+iW
	jQJtG4JNPynYuofs5Ia4xzVOpk4XpFl/j5TwIdZGo/LkEAEqRN0ZOZd3kpVH1l8eVhv5FRgphLCWL
	foeiHCUEjNQ14ewC8DhPW6wuS4FMSe8rMLDB1VpX7lxgeH9D0fVyfh6EBMGKl40ov1B4e8nVGMc4p
	59ZfGvLHE0kIQPkhS5WNMSph+Y2rCEaZwMhVhabcfBTEg4+AJw9UWnywaXuNJHKeBK5qOLiGjjQHv
	2rfG+Z7rLsbDy2qmDyu6vRbnG5Juv2gLs6fOESeSYVgTwyjptXyh8QSdZeUTRndDlWKjYUjr+9eRT
	JjXCq4ObS1fjmTk1zpOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNIm-0000000D61O-12cW;
	Wed, 09 Dec 2026 19:26:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNId-0000000D5ul-3Mpk
	for ath12k@lists.infradead.org;
	Wed, 09 Dec 2026 19:26:06 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9IfCPB008777
	for <ath12k@lists.infradead.org>; Wed, 9 Dec 2026 19:25:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FCuoIVuyeQ+
	B99Tue11amol9a30EwKS8qHtjtE399aQ=; b=FUSi+55inDpwt92xnfthbLfrEU1
	/NY+qA986K5DMRZZmh/Tw7eg2mj3WTIVmSE0fZkQCpFDrk9Yr1FahSmVbXOJ5Rkr
	0SYiVAFl89NEuI08evldf2NDdr4CmrW6NVoL3sXbeKkiU5QKkcuvJdRYdts5SW1G
	9khbO17JG7sD8waVYd7QfRHKcFn8nFnJZKZtUQwnqyLbsbGMqR96/tadgjZh42uf
	CeOB7T1mlf5qYjb6f+ZwO7FYchkSMbKt8fSH2glGczEp4d03XfwEpzN5OlWqPcw7
	21f7HLC4u3XRafgYXUVuLzdsPWn8i+oZT21Z2u4u1jriB0by4YceeqZFxFQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg005jn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 19:25:58 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso1170991a91.0
        for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 11:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844357; x=1797449157; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FCuoIVuyeQ+B99Tue11amol9a30EwKS8qHtjtE399aQ=;
        b=KNt8E1vq57cQGjOhGZoEIf/N0979HF8F+Vln8KxPJMDjXev9SFWoytP67ZZzkaY88+
         zrbzv8m2l+X7rX50l9rbSC3527ilQb5iNfaRQLd9CZZ4/GjWdwyKanWVe9zy6Se05/Wl
         R7ODti4nNCKR2FMrSuApMTvBNCaMbgs5XE4kAmzYGBqgMB05fA15POkWb32xgBDoBBo7
         fyGlx/4KMj2ry2ydxxZ53sOyJnivSScAZZx3Xn9ehbSK2fwPyb5bp5gVfCVyQq3BnnLi
         udHPUyXqxEV1KE+MJZraK8Z/9IjQGqlOPRYHOhWMQnt5YiebLrDhkD86ybYlNmH1X2MU
         pdTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844357; x=1797449157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FCuoIVuyeQ+B99Tue11amol9a30EwKS8qHtjtE399aQ=;
        b=W0IYGkxxJeB1g73kYcUl7lnD0ASXMrp54nMx2Vt9OnUPrRLPrbs+yChcU/92AmPPZi
         Jl6dQuol8McS+jo12UiTFaO8PGEau7/vsABnATZHDMm0I5kepAT7VULWkGGl7ciV17hL
         9LToJEED0XA0erVBDcRAZ0xb+KAk7WNhPoweIcb5Gminw2XQkL68kZ8nPqnm7tZcr9QY
         y8ZItSMgaurHiZ84JZt0CACI2diEMdgICNiutspvVnjvdDfMsp3hqHs7mkV+qi00ZT45
         klFC09wuv5S2xEa4Qbkm0rVskilnzEWwOx2kGlpGhEUrzZM8WQ7VnLI+atIXG+uIMDnX
         sxKQ==
X-Forwarded-Encrypted: i=1; AL+hErHL43AYa3TRm5n0HwGRdwxX1mgfRxHdfrvJKD1YXGbQJpbyQUWdsSeKMCG4n7NFG/bx9Whe6WE=@lists.infradead.org
X-Gm-Message-State: AB4q+uFmhr7eE7+nouaDpdBX6Dg4Yu7NfRuaHxam2T1jR13BunKjviJB
	m2L2/4Uyj3QP1Rbdt9pk4G3nvl8f16WIqHEB0HuUfTUszQOPYTQgvxPTtlI3trRpXXLABWSkMzt
	xGGlul+g3XOsgpnNhD5O4oTivhHnK7HRhdPfcPkGGXlhtggJKRn/nnMbL0GCZJ4tW
X-Gm-Gg: AZFdTZeRF/pRXmwmVV7BFyU7iebqIDkAFeb3NvALIOuHwsUyzm5I6gyPZ4rB9sb0nWO
	NTiUTU47HzkfGckmxxOgtGycC6U1XLT8OfaB0XRg1E2Lt5ENFelW41Z5bbkscDG0VEFTACca6lP
	EmguwUyJ/cQn7IGlgS+yQNnw+ViE+ndB7Jl6UP1IDgaEKgT9r4cg+zUPbRl+/y1ZHaRwBYMoDsX
	6CxauSGdcj2G3oa0G0reeAT7ZD7/Zi0KX7qeBMi0xJ5Pu5gUTN5Rdm9shJNuz/gLSWdgp7O8bma
	rgTmPqjXb8todorlbnek2ijdsmuHofW3LZyH27zHXez94uIQJRiiYEhOWe+P+c47uqk5mCIJEyA
	79shDRpSWwxNER+/hG3eDuF7MKE3T6n9ypdGtLzCHnjH5KHkHZyfkKotGaeEwjyaPueL+ykRJxF
	T9
X-Received: by 2002:a17:90b:580c:b0:3b8:6cd4:b060 with SMTP id 98e67ed59e1d1-3b86f7335demr3694241a91.64.1796844357181;
        Wed, 09 Dec 2026 11:25:57 -0800 (PST)
X-Received: by 2002:a17:90b:580c:b0:3b8:6cd4:b060 with SMTP id 98e67ed59e1d1-3b86f7335demr3694195a91.64.1796844356668;
        Wed, 09 Dec 2026 11:25:56 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:56 -0800 (PST)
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
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Subject: [PATCH v4 5/9] media: venus: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:47 +0530
Message-ID: <20261209192451.2978605-6-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: mIHSzGyA5jkU0bWYmz8StQWoi8Wp_kZi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX45yPf2qF1t1P
 CJKT7GTkUBHtSXDKuJJQ5p5WxKf9DzicRWBJyI4nmi6Uyi6GYaDEeNtozIjibmO0a34TILX5r/t
 Krd/0rtDFLQO+/zNwGHp9tk8Ij7qOvLev2Q/pLWLdTXm/MIO60gPbNpZO8p8QqCpBLhWlqKJp4r
 CjvlfL72XQIiiV6Mjv8pxYzq3prmNiaWs6U+Dt5U4JN3R5Dw8gt9oQUEI/ESlw4/CFq1YTZrX1b
 2nlZ9Yg5I+vlESHSzDc5lpWsObtBHAHKAZGFhUSz34crpDEF4VVLXCs6FVKBxmpHPjc74RG3RQc
 T2ZylO8Dr8v4aBzqpd/2S7opehD5Bo104SLZaNtrAR7o49tjy4+y6INUUuxP4xAkw2G+8A7l25a
 jR7BB33vNoCLToB1kdlOr24SdjKD3+eEtHrxHbMAZhhIoNLKlHS0yXrnC/guhiavo0YJdBfychn
 yiFNQ5xtb9c7p5pMRzw==
X-Proofpoint-ORIG-GUID: mIHSzGyA5jkU0bWYmz8StQWoi8Wp_kZi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX2DyFo5sVbQue
 Ipub6PS9GB4pOWKbjj0GndOUdHIzN/zEtkdKvCFTySrEXicGyYoeeYRqoZKmpeMShyIIi4jYoKJ
 2qMmHXTdkkdkBLTwUyKyr/WIezjUtSY=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b19ab46 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VuDNxQijsV4jnZh2Ru4A:9 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19
 a=iS9zxrgQBfv6-_F4QbHw:22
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
X-CRM114-CacheID: sfid-20261209_112559_957266_E4BC5B30 
X-CRM114-Status: GOOD (  18.32  )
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

venus_load_fw() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context. venus_boot() calls qcom_pas_auth_and_reset()
for TrustZone authentication, which is the intended behaviour. However, a
new qcom_mdt_pas_load() has recently been introduced that works with a PAS
context and can handle everything qcom_mdt_load() provides, along with
additional functionality such as shmbridge creation and retrieving memory
from the shmbridge buffer when the same remote processor needs to run while
Linux runs at EL2.

Embed a struct qcom_pas_context in struct video_firmware and initialize
it with qcom_pas_context_init() inside venus_load_fw() on each call.
Replace qcom_mdt_load() with qcom_mdt_pas_load() for the TZ path and
replace qcom_pas_auth_and_reset() with qcom_pas_prepare_and_auth_reset().
The non-TZ path retains its memremap()/qcom_mdt_load_no_init()/memunmap()
sequence since qcom_mdt_load_no_init() requires a caller-supplied mapping.

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/core.h     |  2 ++
 drivers/media/platform/qcom/venus/firmware.c | 29 ++++++++++----------
 2 files changed, 17 insertions(+), 14 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/core.h b/drivers/media/platform/qcom/venus/core.h
index 56a12d7ccff1..f1e852304756 100644
--- a/drivers/media/platform/qcom/venus/core.h
+++ b/drivers/media/platform/qcom/venus/core.h
@@ -10,6 +10,7 @@
 #include <linux/bitops.h>
 #include <linux/dma-mapping.h>
 #include <linux/list.h>
+#include <linux/firmware/qcom/qcom_pas.h>
 #include <media/videobuf2-v4l2.h>
 #include <media/v4l2-ctrls.h>
 #include <media/v4l2-device.h>
@@ -228,6 +229,7 @@ struct venus_core {
 		size_t mapped_mem_size;
 		phys_addr_t mem_phys;
 		size_t mem_size;
+		struct qcom_pas_context pas_ctx;
 	} fw;
 	struct mutex lock;
 	struct list_head instances;
diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media/platform/qcom/venus/firmware.c
index bf830d7d06cf..5547a342d2c7 100644
--- a/drivers/media/platform/qcom/venus/firmware.c
+++ b/drivers/media/platform/qcom/venus/firmware.c
@@ -116,21 +116,22 @@ static int venus_load_fw(struct venus_core *core, const char *fwname,
 		goto err_release_fw;
 	}
 
-	mem_va = memremap(*mem_phys, *mem_size, MEMREMAP_WC);
-	if (!mem_va) {
-		dev_err(dev, "unable to map memory region %pa size %#zx\n", mem_phys, *mem_size);
-		ret = -ENOMEM;
-		goto err_release_fw;
-	}
-
-	if (core->use_tz)
-		ret = qcom_mdt_load(dev, mdt, fwname, VENUS_PAS_ID,
-				    mem_va, *mem_phys, *mem_size, NULL);
-	else
+	if (core->use_tz) {
+		qcom_pas_context_init(&core->fw.pas_ctx, dev, VENUS_PAS_ID,
+				      *mem_phys, *mem_size);
+		ret = qcom_mdt_pas_load(&core->fw.pas_ctx, mdt, fwname, NULL);
+	} else {
+		mem_va = memremap(*mem_phys, *mem_size, MEMREMAP_WC);
+		if (!mem_va) {
+			dev_err(dev, "unable to map memory region %pa size %#zx\n",
+				mem_phys, *mem_size);
+			ret = -ENOMEM;
+			goto err_release_fw;
+		}
 		ret = qcom_mdt_load_no_init(dev, mdt, fwname, mem_va,
 					    *mem_phys, *mem_size, NULL);
-
-	memunmap(mem_va);
+		memunmap(mem_va);
+	}
 err_release_fw:
 	release_firmware(mdt);
 	return ret;
@@ -236,7 +237,7 @@ int venus_boot(struct venus_core *core)
 	core->fw.mem_phys = mem_phys;
 
 	if (core->use_tz)
-		ret = qcom_pas_auth_and_reset(VENUS_PAS_ID);
+		ret = qcom_pas_prepare_and_auth_reset(&core->fw.pas_ctx);
 	else
 		ret = venus_boot_no_tz(core, mem_phys, mem_size);
 
-- 
2.56.1


