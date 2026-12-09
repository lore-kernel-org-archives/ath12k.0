Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814CA606A32D
	for <ath12k@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2bjdjw5c;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Phjl0uvu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=klAYh7it
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zoEQL1NENhhIpvcfl9pANJnCtAsJtq3TQep56LuQZmw=; b=2bjdjw5cG1uPCM
	a0fFFHizulW8KTzHkpUt0AeEM+tvf19nrIcAq7TIL6iiwNHfnqalKQL6xh2O3jw2EsCXsueOL+arj
	hqcNcf3uVaD4TScb+RrWx/afq96dzgbenGF9dnD0nk6Bu18wahRjSDS2t261vwgxSi1cQWJl3mjAj
	pQAYYa/RAqeeBfu2annleCTe9WQk6cYz6aH1eXgnXa3LDqxpvxJ8edQFs6FT/wu1SKG3kquS6UpP/
	YbqaxPPNVYN+rCqheuwQymLsrZJiuoLg0AbxqTeViCygBvaMgMj/qWSipdlbRpaZ6gqHPeIU1PUi8
	E7zivHYfQkyVaC3hZV4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJI-0000000D6Tz-16Tf;
	Wed, 09 Dec 2026 19:26:40 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJF-0000000D6Rb-3BwL
	for ath12k@lists.infradead.org;
	Wed, 09 Dec 2026 19:26:39 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fg7Ra3018481
	for <ath12k@lists.infradead.org>; Wed, 9 Dec 2026 19:26:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=zoEQL1NENhh
	Ipvcfl9pANJnCtAsJtq3TQep56LuQZmw=; b=Phjl0uvua66SvXKM9WIfgHIwggk
	wASSgZ0be2JgKeI1rzbwQE8jRlALWWRT1u4hSOTfgdSHZ7ZT+NFNKQnWwnwk/Bfc
	P6bGILCrM1iu6gimTNZiemERub/66/FtskvUG1iLjh6/wU9ydvCtbHALhMnT1k7/
	+vrkibQ+JXRKKbjom1/Jzda6tyYxCiCetuZ68z7obJSvDk0b6iF8CfkpxPkDZcgy
	LCTgQgPxN1V4t3nzQwtgFtxREpDcR0glBnAeAifH4AUim59x9WnYQ2HqYYubH56a
	tVH/KGFJ63FUpsbeN4vN6CR4IKzPHl2QgwxLbB5mlhzkUzQARt+vledbi5w==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amk5yw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 19:26:37 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso799322a12.1
        for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 11:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844396; x=1797449196; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zoEQL1NENhhIpvcfl9pANJnCtAsJtq3TQep56LuQZmw=;
        b=klAYh7itla295efQqJU8dRtOac+iLvymI6+WM7plqx5CkHSdoinWva+i55Lv41zjWb
         LxeesOX2U8hwzxt4nTPl9K7obNqmcFdwkiRqdM0HnGzW1QQMfy8ql4nbZVoArFzhEMwt
         hm2zmcFEgzHLo7y1J+nMtemRRmTnJ2LNMh7Ru88Lzd1t45defclbPCT2aPXp8reMhsNA
         BpzX/JvwLaZ0oXUAOyqwmF+dbtDVWf1m99B5SmXiG8q/sOA92jKBMZPhtDSeUS8mL9aH
         qkapHUBxiq+/eK/dvqt8QyncqDJPMif2Nm0CJKx7ocNjCQX/SU5Y9WCBvoV8VOI6hp/o
         tPLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844396; x=1797449196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zoEQL1NENhhIpvcfl9pANJnCtAsJtq3TQep56LuQZmw=;
        b=kWTT3ZOlpCa87lc0x+2nTjcN6inXpIgTqGamoSpZp9WrSyKq7Elsz5OygY5Y//Vq41
         InNt1w/rv6SzrdzzVZv+/OSGsRv+n4aKFaViUi0fv6HOMIWWGcxuiJECCNFT93Mt2oBt
         ePcSx1M777Y7lRwsP5zLkDi2hd6GUlovTT00KcxIuxRkB8PgN/Vb0+fgfXlt3TAXxas1
         D9Ss2NYMLoir8wESsywnogQKPaM/A/pggez7gOi5GFOAOZEGkgeOHSJ9hhBT+oWmCgKu
         hCVlcNJvu/YTTl1qQfyCMw5z+uPBMDMaI0pSehoT+5jJIBieWt4OXiV+Tngc7E/A8WD2
         vuVQ==
X-Forwarded-Encrypted: i=1; AL+hErFRvlC35+5/TJAJTwKXQEQzb7UV8BL65eS0cKJTwTjSWJvPggKBY9xMSv5lk396zrXlo9v9d84=@lists.infradead.org
X-Gm-Message-State: AB4q+uERnQf0o9XxfdtkBoMiw5KycYKNXP27IgqLvhETuSX2aA5yeyQy
	/cPT50WBGY7CddMb2BHMR1MOP8wuRT/FLt79nmqQIY6obauiiJfKIoiyKdwjzdkz8PhKc4D+Gof
	ikg3Kjt285r+rsWxUumigCuTDs6xLBreb3K0eSIUlvcpQvVY8DRCDpQ063WLKAkDq
X-Gm-Gg: AZFdTZfODDaf7SeEqTKonUIPR8CGJK/F+xfkeY1LGf7oIow44JMeM6mVQtl8fQgpq9I
	+5FWCkcgkmxvtLN2rCUsjOGRzgx9AKUFQzJP9u9F7cVwZv6Vi/2+RZd9jM/s/BoEu+BXvy76cSx
	VNmdTQRLAGvA4rSYXbfWPbeziZWZh8uq0fcf7hD/hHrYdQFN4wIHX1Df2xhI73nI5u32ioSJUfI
	nvZwty+PPOvx9xVTR097uZb6mr1ycvuuDSkKmOmVUql0nER9F1HUgJ6i7Gi7UgjzBWsKyYpNr+p
	o/YMjL0rRkuFYJNJeyPq+3M1pwoZ/zx/Ci5b90Kh05FOyjuiSK3QFVc5t+5Iv5O2jDQZUas6yKs
	Laz1ZPI1puMqBuIyX6gBCcrrNQ0I/mF5i8BWsnfVpVup8cTs2koklazCUbUDBiGXBHq3B3jiR85
	q8
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b86f59700emr3661215a91.12.1796844396344;
        Wed, 09 Dec 2026 11:26:36 -0800 (PST)
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b86f59700emr3661189a91.12.1796844395769;
        Wed, 09 Dec 2026 11:26:35 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:35 -0800 (PST)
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
Subject: [PATCH v4 9/9] firmware: qcom: pas: remove qcom_pas_auth_and_reset()
Date: Thu, 10 Dec 2026 00:54:51 +0530
Message-ID: <20261209192451.2978605-10-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: P6ogw7KNqjk6ehaluttvoXWW_52pGF8E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX1Ep7xAXVkWip
 2Zrfa7jt6tBtehRU/CR3qTMG/z+eMMk56XF+1Eapa3u3lKR0UZb6rzU+tc5WHfTZm9raxVFeApl
 /Z2tUxM0GoJbiNu3Gcu9AVADKE6AQWnCL8UpU/WI2wyWH/mHYoT1NiBMdX9ELib7cuE0CEE9RBz
 DqrVxKPho2g6TElG90AE6SwPUACrVd4lGmOa2QMtVGKI+F1ZT4o4kfBIqnudFt+b0ToSyyEyOZV
 4k341iQSld+/71lLAEPhMX31D3OhPJMFUpOj1mVba46Wfbql5FNkYovEQTdmjIYi3HTp9B0XuXg
 59JHroHNQS0GfIj2QGcr/gFtiSpDn/7Txg0pVLlUL5NXsxuFSvXv/xW19Zk0NTVGY3KZ+uLahmk
 cktNstfuit2Hp6Qtw4WjSFAHkr+pjyRkPwg0Cf4GaAHFyLuE4vn6YOtg238nbpFNT+swJ1pD89Y
 OtwkOfJufgTdf1RW7Ew==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b19ab6d cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=sV0Ut8U-cAKt8JUqj3YA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: P6ogw7KNqjk6ehaluttvoXWW_52pGF8E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX0y9pd2bl0X6+
 tCB9Av30eTimjhBd/cvFfmk1nIoCFDIGxRxTqPziBl1Yl5+OXRfnYgJj+tIi1rUKOXbdaamLGta
 C1H5MxgSu8+l0BFiTbklED1DFAoKzO4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112637_813738_E5F3FD4D 
X-CRM114-Status: GOOD (  17.33  )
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

All callers have been migrated to qcom_pas_prepare_and_auth_reset(),
which additionally sets up a shmbridge over firmware memory before
TrustZone authentication.  Remove the bare pas_id-only wrapper, its
EXPORT_SYMBOL_GPL, the header declaration, the auth_and_reset ops slot
from struct qcom_pas_ops and both backend implementations.

The internal helper functions (__qcom_scm_pas_auth_and_reset,
__qcom_pas_tee_auth_and_reset) remain as they are called directly by
their respective prepare_and_auth_reset implementations.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/firmware/qcom/qcom_pas.c       | 16 ----------------
 drivers/firmware/qcom/qcom_pas.h       |  3 ---
 drivers/firmware/qcom/qcom_pas_tee.c   |  6 ------
 drivers/firmware/qcom/qcom_scm.c       |  7 +++----
 include/linux/firmware/qcom/qcom_pas.h |  1 -
 5 files changed, 3 insertions(+), 30 deletions(-)

diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/qcom_pas.c
index 7fb3eae7cedd..689dc10250ca 100644
--- a/drivers/firmware/qcom/qcom_pas.c
+++ b/drivers/firmware/qcom/qcom_pas.c
@@ -184,22 +184,6 @@ struct resource_table *qcom_pas_get_rsc_table(struct qcom_pas_context *ctx,
 }
 EXPORT_SYMBOL_GPL(qcom_pas_get_rsc_table);
 
-/**
- * qcom_pas_auth_and_reset() - Authenticate the given peripheral firmware
- *			       and reset the remote processor
- * @pas_id:	peripheral authentication service id
- *
- * Return: 0 on success.
- */
-int qcom_pas_auth_and_reset(u32 pas_id)
-{
-	if (!ops_ptr)
-		return -ENODEV;
-
-	return ops_ptr->auth_and_reset(ops_ptr->dev, pas_id);
-}
-EXPORT_SYMBOL_GPL(qcom_pas_auth_and_reset);
-
 /**
  * qcom_pas_prepare_and_auth_reset() - Prepare, authenticate, and reset the
  *				       remote processor
diff --git a/drivers/firmware/qcom/qcom_pas.h b/drivers/firmware/qcom/qcom_pas.h
index 481343669e1d..52a101fbd34d 100644
--- a/drivers/firmware/qcom/qcom_pas.h
+++ b/drivers/firmware/qcom/qcom_pas.h
@@ -18,8 +18,6 @@ struct device;
  * @get_rsc_table:		Peripheral get resource table callback.
  * @prepare_and_auth_reset:	Peripheral prepare firmware authentication and
  *				reset callback.
- * @auth_and_reset:		Peripheral firmware authentication and reset
- *				callback.
  * @set_remote_state:		Peripheral set remote state callback.
  * @shutdown:			Peripheral shutdown callback.
  * @mem_protect_video_var:	Optional video secure memory protection callback.
@@ -39,7 +37,6 @@ struct qcom_pas_ops {
 			       size_t *output_rt_size);
 	int (*prepare_and_auth_reset)(struct device *dev,
 				      struct qcom_pas_context *ctx);
-	int (*auth_and_reset)(struct device *dev, u32 pas_id);
 	int (*set_remote_state)(struct device *dev, u32 state, u32 pas_id);
 	int (*shutdown)(struct device *dev, u32 pas_id);
 	int (*mem_protect_video_var)(struct device *dev, u32 cp_start,
diff --git a/drivers/firmware/qcom/qcom_pas_tee.c b/drivers/firmware/qcom/qcom_pas_tee.c
index 1fca2712d791..525b8a02ae82 100644
--- a/drivers/firmware/qcom/qcom_pas_tee.c
+++ b/drivers/firmware/qcom/qcom_pas_tee.c
@@ -331,11 +331,6 @@ static int __qcom_pas_tee_auth_and_reset(struct device *dev, u32 pas_id,
 	return ret;
 }
 
-static int qcom_pas_tee_auth_and_reset(struct device *dev, u32 pas_id)
-{
-	return __qcom_pas_tee_auth_and_reset(dev, pas_id, 0, 0);
-}
-
 static int qcom_pas_tee_prepare_and_auth_reset(struct device *dev,
 					       struct qcom_pas_context *ctx)
 {
@@ -412,7 +407,6 @@ static struct qcom_pas_ops qcom_pas_ops_tee = {
 	.init_image		= qcom_pas_tee_init_image,
 	.mem_setup		= qcom_pas_tee_mem_setup,
 	.get_rsc_table		= qcom_pas_tee_get_rsc_table,
-	.auth_and_reset		= qcom_pas_tee_auth_and_reset,
 	.prepare_and_auth_reset	= qcom_pas_tee_prepare_and_auth_reset,
 	.set_remote_state	= qcom_pas_tee_set_remote_state,
 	.shutdown		= qcom_pas_tee_shutdown,
diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index e246749363ba..35a87ad25829 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -868,7 +868,7 @@ static void *qcom_scm_pas_get_rsc_table(struct device *dev,
 	return tbl_ptr;
 }
 
-static int qcom_scm_pas_auth_and_reset(struct device *dev, u32 pas_id)
+static int __qcom_scm_pas_auth_and_reset(struct device *dev, u32 pas_id)
 {
 	int ret;
 	struct qcom_scm_desc desc = {
@@ -905,7 +905,7 @@ static int qcom_scm_pas_prepare_and_auth_reset(struct device *dev,
 	 * memory region and then invokes a call to TrustZone to authenticate.
 	 */
 	if (!ctx->use_tzmem)
-		return qcom_scm_pas_auth_and_reset(dev, ctx->pas_id);
+		return __qcom_scm_pas_auth_and_reset(dev, ctx->pas_id);
 
 	/*
 	 * When Linux runs @ EL2 Linux must create the shmbridge itself and then
@@ -915,7 +915,7 @@ static int qcom_scm_pas_prepare_and_auth_reset(struct device *dev,
 	if (ret)
 		return ret;
 
-	ret = qcom_scm_pas_auth_and_reset(dev, ctx->pas_id);
+	ret = __qcom_scm_pas_auth_and_reset(dev, ctx->pas_id);
 	qcom_tzmem_shm_bridge_delete(handle);
 
 	return ret;
@@ -1015,7 +1015,6 @@ static struct qcom_pas_ops qcom_pas_ops_scm = {
 	.init_image		= qcom_scm_pas_init_image,
 	.mem_setup		= qcom_scm_pas_mem_setup,
 	.get_rsc_table		= qcom_scm_pas_get_rsc_table,
-	.auth_and_reset		= qcom_scm_pas_auth_and_reset,
 	.prepare_and_auth_reset	= qcom_scm_pas_prepare_and_auth_reset,
 	.set_remote_state	= qcom_scm_pas_set_remote_state,
 	.shutdown		= qcom_scm_pas_shutdown,
diff --git a/include/linux/firmware/qcom/qcom_pas.h b/include/linux/firmware/qcom/qcom_pas.h
index d80aa2b43def..417831df81d1 100644
--- a/include/linux/firmware/qcom/qcom_pas.h
+++ b/include/linux/firmware/qcom/qcom_pas.h
@@ -48,7 +48,6 @@ struct resource_table *qcom_pas_get_rsc_table(struct qcom_pas_context *ctx,
 					      void *input_rt, size_t input_rt_size,
 					      size_t *output_rt_size);
 int qcom_pas_mem_setup(u32 pas_id, phys_addr_t addr, phys_addr_t size);
-int qcom_pas_auth_and_reset(u32 pas_id);
 int qcom_pas_prepare_and_auth_reset(struct qcom_pas_context *ctx);
 int qcom_pas_set_remote_state(u32 state, u32 pas_id);
 int qcom_pas_shutdown(u32 pas_id);
-- 
2.56.1


