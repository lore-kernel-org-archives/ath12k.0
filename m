Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB2E606A31A
	for <ath12k@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DeuOHM85;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IAKhT7mc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VaG6mvQh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oR5QqeePKOsUJv2rELItWrQEZPCtOmE2QZKBghNtt4g=; b=DeuOHM85kGlm+W
	xJnJjor0wlMhhBFWCq+BcDsi+u/AaXVo1M89hrzqyCc1X51qQXqoky2mERDt19bgbPOLXF2hPRop/
	mlP9Tya0YFqXsP+N0cMq0/0Ij539uFT8RF5JO1Aq+5ipkHAMx7yo1/gyTkTt3powlYv7vG1xpUNQF
	nx2tSMosfMUmjjZinKyxqERXZF9sMngpuxdtMRPt+HXZzR+jFe+2WQ10ePpmnUicwKuT3/YnAEC6I
	E+DzWQX88tUdHCXgAUywSRCxHQoid0DzGruc70xFINdqvpY3BxmIJvYx77Q/8UhZiTbvsTkTnI8D2
	1WrssehN+OCYwM4enkHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNJ1-0000000D6Ed-407m;
	Wed, 09 Dec 2026 19:26:23 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNIw-0000000D69u-3TXt
	for ath12k@lists.infradead.org;
	Wed, 09 Dec 2026 19:26:23 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ImTuW2019486
	for <ath12k@lists.infradead.org>; Wed, 9 Dec 2026 19:26:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=oR5QqeePKOs
	UJv2rELItWrQEZPCtOmE2QZKBghNtt4g=; b=IAKhT7mcDaanM4mV5IA7CpPaM3B
	m2L9E4yHwcewKl3kKdVb/ehZpFFNy/jMmH/8dNZkjIWE1cQT/UXjOkK6gAxgfgM3
	iDIBQaLUB1+sSKJe8JitB92G7DRU0V5WAxGUmWPlb7zgpjuozAMW/OCK3WG9SHWG
	G1iFleo0ef2HXQ3Tih8kqjWOii7c+16NEwIn/4zSII3C2iKmR/9c8UJ4No60FDOn
	fCcTEgdmy1MBGKndOWt4uTzRXybaa5Vxpq8tBoYsIEQtJ+1VQQxrOmuEA2FpbmuF
	jBco/duqKKkUOvsK4oAVFUEBRL6NOewJnedQNzjC/rrOAPDjYmNzAt6Sr3Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn9jw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 19:26:17 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso1224585a91.3
        for <ath12k@lists.infradead.org>; Wed, 09 Dec 2026 11:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844377; x=1797449177; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oR5QqeePKOsUJv2rELItWrQEZPCtOmE2QZKBghNtt4g=;
        b=VaG6mvQh6cBgioOdbQwqmIa0wuPP/SRmP6inFd5SLX06b13wVtuBI8zIR4SOQtZeHd
         T9xECGNaDiQ9iG0kq6ttDmvqBTEIR/kiDYN6g9uA0mpVw4OeO0N1o/dwgNS2rmLixdFm
         k2DslQz0RkQ6lCXgaMW7bUD6DtwN1mElpp94GShq3NENyAvXWrO4lHjxI1sBP+146ZfJ
         we2Nb7Re8xO/wDIHlNkfXTOAxuwf6lLLJI127LkA4GaMOEuYyxgTF/q/uucOEgE3A58/
         TSm3av+ZH2YFbCyaqDcTGpbMTGNLHGwFs2HKuWsSClEvNuHHehscdH/A2THSngpWNXwb
         K5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844377; x=1797449177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oR5QqeePKOsUJv2rELItWrQEZPCtOmE2QZKBghNtt4g=;
        b=wfoglaNbqUPTpDHZqepKJY/Zx8nLR6FJmjrH+wl9HYTfWAqut5NOWGV3VmSwPZbNBm
         ItrrUwoQ0MyNDdOkMVW00rZnvBtZfqTrb0jh9RGPWE+0HI4/n7SHyw8DPbkYI225lfva
         kPQe1tVjBw48MRYwIM3DVcImv7JGtL6HNyfHYcuufN6Y/dnPLxYcIROOfqZ17D4pZbn2
         JcoNrD+PPn4RpwyUU3nMsKNPnF4yrdKNAYsAn8jbK1VEVgqCXVperkHr3ZP2AP3ovFft
         0CiDhud07v+74PeZTA8W1hojPguXEPFClNwDy/BxCvTIISpPGbj8o359zwKrFo7Q+ods
         xhMg==
X-Forwarded-Encrypted: i=1; AL+hErHl1WjIrd3Mg2XWmdlGWOaZsE9b+JrWb+i+fTGxbf8NimhYCrgQXSBP90w9qTQsS6ZvM3W3WVE=@lists.infradead.org
X-Gm-Message-State: AB4q+uFbhwwwDLwD+qQhEEtxgngu+9rsBEKUtv8L6GJpKcc5rP/IHp/s
	wRttVVNMmF0nPDFzQ3oqb9eu8zdVXOwzcXgkdawfh9DQEQNae4t44Ia5ixwNuZy8moEgoRCRwMz
	kRHXDaDbGAo6fW3c0miV4RESrKK75GEH9lGbqX6JNnByk2PCZQtwlVlWwCK2cSQcR
X-Gm-Gg: AZFdTZePCDAChE+TMSZ8TZnpmORHocvlX0LcMtm9vYf3y01c51k01sW8hv5vNRFrhfs
	Jc5qsPxY/zyod02YUbZ/7Hh6TvSkKokQ0BDPvXBzKaWy/wFflRzVu5oFUcp9G2NoU0jRG9aUH7V
	BvamWsoXi1j/gyU3esISIzybuytm8CCuoOuTIT+QtZ1KTWg5W5V7kaN6eFIRRUof5YWAdQySotd
	WcrEcapKRpNTxkO6hz5pmH+DS3vxtoQqXchunSWtP33vuPvCg/Xh09y16p+uPla7YNjW8LEh3fJ
	bd2Vzepcp6/PBLGTJhJ8NKc2vkgop1lDsdxoGv4cqIV5UhyG7+je1GnDPZUqLQrtiwDRCKNSiry
	1X9Z7UHW2RGpxkg/BEYjscV++rzIT12X00r4HKXjTfzACTtKwoPpfPxt083QZPrvMViAJY9o1M2
	Ze
X-Received: by 2002:a17:90a:da8b:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b86f0eb7fbmr4090321a91.1.1796844376773;
        Wed, 09 Dec 2026 11:26:16 -0800 (PST)
X-Received: by 2002:a17:90a:da8b:b0:3b4:22d:e078 with SMTP id 98e67ed59e1d1-3b86f0eb7fbmr4090301a91.1.1796844376256;
        Wed, 09 Dec 2026 11:26:16 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:15 -0800 (PST)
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
Subject: [PATCH v4 7/9] wifi: ath12k: migrate firmware loading to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:49 +0530
Message-ID: <20261209192451.2978605-8-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 8dW5DgSHweChcLPLAFeYancasR7-U_Zn
X-Proofpoint-ORIG-GUID: 8dW5DgSHweChcLPLAFeYancasR7-U_Zn
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b19ab59 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=tFPd4D2tFowRDCwbfnIA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXzShqrWwDlyGm
 AjdtBRT1jObN0tZ9tj1z+xvakw5SvEQsg3NYdZ0nnoie2JoJayJnQ0x2bWUk0u8xmt9jgpu32Ar
 klwypAoeRLvpVQnQlckRSOkvLuO0MpQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX+AiLmQzKPPDZ
 MbOdBJMXiPENONfcWkJQ63559hvyIMl0HipVdThxPqcC9ZuUENPzwdK75dy/ltVkq/vTGgxBZVw
 wlWoQco1nYfL23YYAZc/5KGGaQfqmhlKXU/tAAt5DF69tspjsg+juxX4E2V+Ocpm5qs9wDn4k/A
 X8W+kqa557McxQVPdrrfj59NyeMkkRdAzXEX1Lxs7I1oVdhI7U44jSsHVPDVeXleA3pSYFEIysb
 4HCgdzxLtehUOeuKz5L1Y8dIaMnXjEGBMghSXsT1sVanWCWjtmdrq5JiPHnrTuY/9qEZxW5jbc2
 M4DKbFTsjfFrNEBznHAxuH4qFQzsWvZ4pU6RBBUyMRD5hkHDC2+RHGkAvMnBkU0lk2jRFqOp4lI
 ei3eRxBshI4OkL4PhxFzFN9XAsOa610WSmTUwR4WYxbN0yS11LPnldH0PEnSIFw0RUjt4H/12oC
 vkruAeQUNEwv/HZraHg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112619_024656_AD69CC12 
X-CRM114-Status: GOOD (  17.31  )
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

ath12k_ahb_power_up() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context. Later it calls qcom_pas_auth_and_reset() for
TrustZone authentication, which is the intended behaviour. However, a new
qcom_mdt_pas_load() has recently been introduced that works with a PAS
context and can handle everything qcom_mdt_load() provides, along with
additional functionality such as shmbridge creation and retrieving memory
from the shmbridge buffer when the same remote processor needs to run while
Linux runs at EL2.

Replace qcom_mdt_load() with qcom_pas_context_init() +
qcom_mdt_pas_load() and replace qcom_pas_auth_and_reset() with
qcom_pas_prepare_and_auth_reset(), using a stack-allocated struct
qcom_pas_context in ath12k_ahb_power_up(). The non-scm_auth path
retains qcom_mdt_load_no_init() with the caller-provided mem_region.

Apply the same pattern to ath12k_ahb_load_auth_shared_fw() for
consistency.

Acked-by: Jeff Johnson <jjohnson@kernel.org>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/ahb.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/ahb.c b/drivers/net/wireless/ath/ath12k/ahb.c
index 8a3919675134..75d3141f968f 100644
--- a/drivers/net/wireless/ath/ath12k/ahb.c
+++ b/drivers/net/wireless/ath/ath12k/ahb.c
@@ -418,6 +418,7 @@ static int ath12k_ahb_power_up(struct ath12k_base *ab)
 	struct ath12k_ahb_rproc_info *rproc_info = ab_ahb->rproc_info;
 	char fw_name[ATH12K_USERPD_FW_NAME_LEN];
 	char fw2_name[ATH12K_USERPD_FW_NAME_LEN];
+	struct qcom_pas_context ctx;
 	struct device *dev = ab->dev;
 	const struct firmware *fw, *fw2;
 	unsigned long time_left;
@@ -451,14 +452,15 @@ static int ath12k_ahb_power_up(struct ath12k_base *ab)
 		ATH12K_AHB_UPD_SWID;
 
 	/* Load FW image to a reserved memory location */
-	if (ab_ahb->scm_auth_enabled)
-		ret = qcom_mdt_load(dev, fw, fw_name, pasid, rproc_info->mem_region,
-				    rproc_info->mem_phys, rproc_info->mem_size,
-				    NULL);
-	else
+	if (ab_ahb->scm_auth_enabled) {
+		qcom_pas_context_init(&ctx, dev, pasid,
+				      rproc_info->mem_phys, rproc_info->mem_size);
+		ret = qcom_mdt_pas_load(&ctx, fw, fw_name, NULL);
+	} else {
 		ret = qcom_mdt_load_no_init(dev, fw, fw_name, rproc_info->mem_region,
 					    rproc_info->mem_phys, rproc_info->mem_size,
 					    NULL);
+	}
 	if (ret) {
 		ath12k_err(ab, "Failed to load MDT segments: %d\n", ret);
 		goto err_fw;
@@ -492,7 +494,7 @@ static int ath12k_ahb_power_up(struct ath12k_base *ab)
 
 	if (ab_ahb->scm_auth_enabled) {
 		/* Authenticate FW image using peripheral ID */
-		ret = qcom_pas_auth_and_reset(pasid);
+		ret = qcom_pas_prepare_and_auth_reset(&ctx);
 		if (ret) {
 			ath12k_err(ab, "failed to boot the remote processor %d\n", ret);
 			goto err_fw2;
@@ -1056,6 +1058,7 @@ static int ath12k_ahb_load_auth_shared_fw(struct ath12k_base *ab,
 					  struct ath12k_ahb_rproc_info *rproc_info,
 					  const char *fw_name, u32 pasid)
 {
+	struct qcom_pas_context ctx;
 	int ret;
 
 	const struct firmware *fw __free(firmware) = NULL;
@@ -1074,14 +1077,16 @@ static int ath12k_ahb_load_auth_shared_fw(struct ath12k_base *ab,
 	ath12k_dbg(ab, ATH12K_DBG_AHB, "loading firmware %s, size %zd\n", fw_name,
 		   fw->size);
 
-	ret = qcom_mdt_load(ab->dev, fw, fw_name, pasid, rproc_info->mem_region,
-			    rproc_info->mem_phys, rproc_info->mem_size, NULL);
+	qcom_pas_context_init(&ctx, ab->dev, pasid,
+			      rproc_info->mem_phys, rproc_info->mem_size);
+
+	ret = qcom_mdt_pas_load(&ctx, fw, fw_name, NULL);
 	if (ret) {
 		ath12k_err(ab, "failed to load RO firmware %s: %d\n", fw_name, ret);
 		return ret;
 	}
 
-	ret = qcom_pas_auth_and_reset(pasid);
+	ret = qcom_pas_prepare_and_auth_reset(&ctx);
 	if (ret)
 		ath12k_err(ab, "failed to authenticate and boot shared firmware: %d\n",
 			   ret);
-- 
2.56.1


