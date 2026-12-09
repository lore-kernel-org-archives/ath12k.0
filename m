Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5BD606A31D
	for <ath12k@archiver.kernel.org>; Wed,  9 Dec 2026 19:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WnM81GMV;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ff0JHgYs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KC5OsMA/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y35nbdR78=; b=WnM81GMVyYVHc3Khfu92pqOgga
	r8JZrf4AGYlRY7aH1QU2XAkfYGaTh8SDdcNGJchpg3pkqa97i8Bw1BsynrVIthaI4XNsWUgrRt90u
	EG0BG9PibI9xyUUNf086CFnJLIyn1gk6eHaKTa+9qZTG2Jdw8yN4qb3JhGs8CiSLJWm4/xQZ7CjB4
	6K7SNev0C4O2sBSMrTlAqChcK8gNCjlEoTCnJntV8VCEyS7a1MsY2ELr/K/YG3dn1PxuEU0BW89Jt
	scMsI7G8xVrcToUWp1KFjUTpqBlCTeaxO+qtsDLJIYTc9soqxGidMO82RECPnSqmY1a6ho2fF32aK
	egBmtQeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNHv-0000000D5XX-2UN1;
	Wed, 09 Dec 2026 19:25:15 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNHs-0000000D5Wz-3pRg
	for ath12k@lists.infradead.org;
	Wed, 09 Dec 2026 19:25:14 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9I8EgY513318
	for <ath12k@lists.infradead.org>; Wed, 9 Dec 2026 19:25:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y
	35nbdR78=; b=Ff0JHgYsB1ptGU0n0IGPTttIt2R64k8hpsPHLOBsSoJkAmWV+qs
	iEfbse1jwri2Lpq8Pqg7I38/OaEPTEiex07IJGXqTnIh9WHvOFDY/TXIJlHLWm8a
	g9QAD5iEtz0xBFqCA3fxLUitDeEwXG/b288G+m2IFBVnpfmKQMYv61GQpphhhd1F
	BqWMBbHQXSMFYXoUM0YZXFCqlb6omZpeTGBn+WqGIn6VcCD1Zlk3IAIaHbmySdC1
	NPX3xE/P6cb2T0o4Ekjx6aL9hhA/QRs7EzXO5bWBfeiWjOujvrUb8swRj8l+WjnX
	AKpkM+YVodfcTMS/0CMJRRU9+aQtOCqkiag==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k0aa2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 19:25:10 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e263eb939aso1400692b3a.0
        for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 11:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844310; x=1797449110; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y35nbdR78=;
        b=KC5OsMA/FaojXkoZOU7D75DfsyYRqB4fGoAKvnBE6Buxoit7W4cTsVhpiQMUQH+xjK
         f/HDaj8VQmDUN7k9MoORS63I62x9HqnxTdyUwJJg328+W9mK72It/+9/sgq25klgk3/+
         ba1wbfSjLYmrdcAkCI5kpFg9mE6AEV6rmrnw2HW5EN53CUgu+QO7eXFZR/tK8WHkgjbu
         FnYwLJJOolNY5Kvwk+yBdGsornOfDFm4ZcXw5Khskyi+CojCamftY64tPGaLG6padmBl
         ADC2evyWsohlsqrrFpyeq/77JFLyeQ52B518QJYBamh8vk2K53TDMVAlo66bqEQk3ktb
         wamw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844310; x=1797449110;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FMTMtdgg9boP7EJ3u4v4vOV0Q8qPIv0721y35nbdR78=;
        b=swgplkNUMLbemQ3gaCbZ1LAZvPK5oNDkTjibfq+Xe7NBPCL27VgfHdq2UHFaZYyRL5
         5zw+04yD5AQHujlmyp2I39pVjK/YFfkiE8IfKdBXN+GyfEW021d/efMAYNBoUamgAnR3
         dll4XCC8N5seqkhbi0T24Pp9RnM2f1iZkLZg5Oq7NcgjaroNFcb/wSXfTyln5Xh0y6Nl
         esePDF07uIA1x4JU0thCBN/bDOz2qXDHYfJHrw4f69I3sS8KGLMZ4vTcEU2GeorcMp0a
         Wpk/TJi4SWrqD1HJqQnB6JInWz2zGKdF7rClZMIizilw8tmtSKaQFbBu4yDEWoKQHYx1
         z9sQ==
X-Forwarded-Encrypted: i=1; AL+hErH3kaOUgvHwo+P+uJRSWORbs3Mo8swX1D4Rl08cul1ltOEkWx9yoyzsZWCx+vNStcPDlh14/Cw=@lists.infradead.org
X-Gm-Message-State: AB4q+uGIMah0uXhgaqoiW0jAosLQGnC40D3JHDigqEVDqiFJlM1NGFm1
	v2mTwyFJVCKTy+ZbqPSLc6kmj8mUJVqutoKnZa1p+RuSoTCLrehFJOru86FDX7FCuf5ul8mGDCc
	rNgPkbiiLAHkLU+M5Riu1nwyLewrw/mxgKatv2hLDQaELgvF2qAleIdqJmNkEoNOw
X-Gm-Gg: AZFdTZeWSIyvXWfWGm8h0kqDn5hSfPlG7eEgPe7J+4Jz62E0FyiiSVSIUvhNA6DoZYX
	oyVzeVzo259F8YOeryqIJ6eHwQj3TTUFod/k+8r2gQskp6aL/+ywreA+yVAj4NG42A6vCkhfaqi
	5YVRW6B92YTDDB14IrGweBxnNj8PU4JcY+U3qszrGDu/mrLekQZ7pXS6eqfmh4E+lUthdt+E/0l
	7A8K0TYv73h0gUzHWtZBH02Zl88FbfrGi3x2pBkz8Cmbezp+VAaWtoE5Yof/0xpJNBSe5Jel7cL
	/MD1a8yceUqxXTEjDOqQOrrR6r8vfaPSc5mORs6fB6EJglbK1S7sbDM5zL44DD/c4/y6aC2REhw
	uCyuOebvsCsce64YkqnrRbPXdBhReBPEUSUWtNI+ph43QmqiEeGTbMMYBWJcXabWN2QnqVI8GlK
	J8
X-Received: by 2002:a17:90b:6cf:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b86f504d87mr3925216a91.25.1796844309455;
        Wed, 09 Dec 2026 11:25:09 -0800 (PST)
X-Received: by 2002:a17:90b:6cf:b0:3b7:e56e:49b3 with SMTP id 98e67ed59e1d1-3b86f504d87mr3925165a91.25.1796844308823;
        Wed, 09 Dec 2026 11:25:08 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:08 -0800 (PST)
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
Subject: [PATCH v4 0/9] Migrate PAS clients to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:42 +0530
Message-ID: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: KRwTHnVdZHkTuFxRTmdVsSeVyZ-pogYX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX2JbmGa+HgazU
 Uo6ClM+uB174PvAz7XCrseoRxqsVwZoOPazxKr2FoXXK4GGh0SnLSAF4A4gRVVOj58x/7ziTc4U
 Qz0vhc3Xi9SYEsoL6h9vexlpFG3bXP0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX3IHR+IwFb6yC
 xrFn/qQ4G7mAikYmRFENPMZOhQrv7gV3wcLQBpiXjhDmTCPywteMSCN/yMBS/ySSFkaH582GOLC
 LKk6/BXGwScm5diFx7E3RCqtjxD0Q+/HBajk0P1Ke/+HEDwR0vDOspKSlN3SfI5NzgTpORJWO8L
 eEOZxtR5sUPNg2+DtDOUPxeVhEGuHvC0pBnpga3m3mSaeALxJy2djJDnxsl7NqKBKncMtmtIBRP
 0PEyXJdd/RudlUBjtiQXDq81aZ7jLlBDUGVzOiBWPV0ziCNLPET68y4XjoNlmxhqLtfavuTUstD
 PDDN5vGtgXeZREjOYdkdQV3Wh8b7VMxjCgGe8MmtbvdLikQkLC7Jf+Z+t395DlXuKcs6mHyslA+
 +qdXV3SES/98jsJyHrUVkW359Yx/gPZLaa46gSTi+sztTgvpLuzehJHrtNeRRiZR2wOvJV5MYn/
 Jc9Irw4/V0/yB2hOWfg==
X-Proofpoint-ORIG-GUID: KRwTHnVdZHkTuFxRTmdVsSeVyZ-pogYX
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b19ab16 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=HLFs0uR_R7ZgEvxmAyIA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112513_078081_7EDCA077 
X-CRM114-Status: GOOD (  11.62  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation to remove qcom_mdt_load() and qcom_pas_auth_and_reset()
public function, migrate every user to the new PAS context-aware API
qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset().

This series migrates every remaining caller of the deprecated APIs
(qcom_wcnss, adreno zap shader, iris, venus, IPA, ath12k) and then
removes qcom_mdt_load() and qcom_pas_auth_and_reset() entirely.

Requesting the Ack from subsystem owners to get this series merge
through Bjorn's tree.

Changes in v4:
 - Addressed Sasiko comments and added new R-b tags.
 -  Link to v3: https://lore.kernel.org/lkml/20261116162148.2864501-1-mukesh.ojha@oss.qualcomm.com/

Changes in v3:
 - Added Acked by tag.
 - Fixed build warning.
 - Link to v2: https://lore.kernel.org/lkml/20261113185009.157893-1-mukesh.ojha@oss.qualcomm.com/

Changes in v2:
 - Addressed Sasiko comments.
 - Addressed Alex comment and added 1/9 as new patch in this
   series and use the  API to other patches.
 - Commit description change.
 - Link to v1: https://lore.kernel.org/lkml/20260925155737.4161358-1-mukesh.ojha@oss.qualcomm.com/

Mukesh Ojha (9):
  firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated
    context
  remoteproc: qcom_wcnss: migrate to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  drm/msm/adreno: migrate zap shader loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  media: iris: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  media: venus: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  net: ipa: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  wifi: ath12k: migrate firmware loading to qcom_mdt_pas_load() and
    qcom_pas_prepare_and_auth_reset()
  soc: qcom: mdt_loader: remove qcom_mdt_load()
  firmware: qcom: pas: remove qcom_pas_auth_and_reset()

 drivers/firmware/qcom/qcom_pas.c              | 42 +++++++------
 drivers/firmware/qcom/qcom_pas.h              |  3 -
 drivers/firmware/qcom/qcom_pas_tee.c          |  6 --
 drivers/firmware/qcom/qcom_scm.c              |  7 +--
 drivers/gpu/drm/msm/adreno/adreno_gpu.c       | 22 ++-----
 drivers/media/platform/qcom/iris/iris_core.h  |  3 +
 .../media/platform/qcom/iris/iris_firmware.c  |  9 +--
 drivers/media/platform/qcom/venus/core.h      |  2 +
 drivers/media/platform/qcom/venus/firmware.c  | 29 ++++-----
 drivers/net/ipa/ipa_main.c                    | 23 +++----
 drivers/net/wireless/ath/ath12k/ahb.c         | 23 ++++---
 drivers/remoteproc/qcom_wcnss.c               | 12 ++--
 drivers/soc/qcom/mdt_loader.c                 | 63 +++++++------------
 include/linux/firmware/qcom/qcom_pas.h        |  3 +-
 include/linux/soc/qcom/mdt_loader.h           | 12 ----
 15 files changed, 109 insertions(+), 150 deletions(-)

-- 
2.56.1


