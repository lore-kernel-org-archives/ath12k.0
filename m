Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511EF606A31F
	for <ath12k@archiver.kernel.org>; Wed, 16 Dec 2026 10:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EkMw6Z9H;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mfOiEyfF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpFigjTW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LlYAo3fq4qRFcoPIHSv4M0FTqE0mjxHEWOVgiBdW2ys=; b=EkMw6Z9HLmTsIySe6FVj9Gnj4W
	9jRLPrSwM3DWLA48kKmUXdcVMhHSSbhvY+3SBFsGt1f/X1KYb/w0QZTYt9YoXf8AsDF3qZxnrhZ/A
	c059xjyKh/UruxO/6LqfmsVSnz0EBbtsbQEO1pG2ZgYkI6DSrGib+s2Xikq7KeBiF1gSArqLpuBrY
	gSFQlXbE8odC4gtRkxigNZExVdX4jAlKlcxcFSGzpCqAEiAwLlPsVZjRXAayMiTfiepo2QY2CjxaN
	QB9fxTnQxx3r93Vo7f3rBgnXSPfJEUYiCDotPNbvmgCdxc0Ov1/46ZAwDWyKUkaA98iuvr7pyYVEc
	cvV/foRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdluH-0000000DJil-0eOW;
	Wed, 16 Dec 2026 10:06:45 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdluE-0000000DJhY-3o6O
	for ath12k@lists.infradead.org;
	Wed, 16 Dec 2026 10:06:44 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BF25974055
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 10:06:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=LlYAo3fq4qRFcoPIHSv4M0
	FTqE0mjxHEWOVgiBdW2ys=; b=mfOiEyfFoE+OLbmS6QvtN5l1kam1U+nYkaXiyG
	PHZLUf8qGJFAms5/asEgcxyDNqVwX9bXV6fGkyfXZs2SDJpTWh/nBnOsd35tNY/S
	hilrvRLtREW6wMYngtgO7qZuBtd8bBBRZBdBz6VtCexc/64jfNK0X/h3Ns+pF8o5
	k+MYqI0jwx3BB2r/deyUiN1yRNOTQzYRDgz+rh7EXhnmk+X1SZPr4pcMTqlD91Od
	sfaxteJc0NPOqgrK+k3Yh1y48/hb3JyhwVhd4Q8T2TxRPC6D4Y+yCvmEe20tfJaV
	7ronroR3QkGcNNF71cWxHy4Ev4lH0Bf6H79BA4ZWmrNeLfxg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvk78f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 10:06:41 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9511fb4efso510025a91.0
        for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 02:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797415600; x=1798020400; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LlYAo3fq4qRFcoPIHSv4M0FTqE0mjxHEWOVgiBdW2ys=;
        b=dpFigjTWNyu3A9d3FKfvErkJb7rceSMaa13SBA+OZ5iWxAcLiGGgt5F6uuCpOckdLw
         S7bu0KoVYud6USfT1sxyP4YAFuQ4d+2sNjYlylCyA/4GDstmhDflzgOx0jGYlwv6/bXV
         qVb4Thm5eHC7eY4OcdcRBU0s/wIo1hboS4KQnYV0rhikoKe9xTYujlhxxia0/0Jnz4RG
         hUwBSi344gWDU4kvMB5iMyCDomZMO3+Fzck2ugJPfW/uG4dCuTgWtd9vX6Li6F1EgZ8A
         eyvu10wU9fOkeUID+XW4K8hfPG9Q7XCEtQDSAKL2Q8wZpqBXTTiKUR5FMhgWUGEBujCM
         gz+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415600; x=1798020400;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LlYAo3fq4qRFcoPIHSv4M0FTqE0mjxHEWOVgiBdW2ys=;
        b=iBDh6cwGem3KSYBvs19dIrAZxkbjXz+X4stk7JTFdp3RLrt5JLQrrhmrjEksjNRVe7
         zhhk8gbLDMO3QrRafdUtp7zlSX8QT1uu40typgCQPgOCk7AUpHCpqwiy+Op3BiEfZztL
         md//mB770zrasLcZTuo2Mvhevhf5rW3MZdoQ4TrZs5Y3uWjXtZ26Y/+5AxxD4tR1xReT
         wY/w4vRRTUpYNBewjWSFT58U8VExMbwA6oXtxbhKS+BpZOlIBfxlCSce2wUExJA1v4cJ
         oVd7y3x9IlTuP+qjj38EBeXwSjpl602QiP0jJ6gc8boubWSFQXEQPLMr1W/0umi83iP3
         SH5w==
X-Forwarded-Encrypted: i=1; AL+hErGk1wkxZL1rX9IugXMe6ZaToX060FF+XoWOaoSu3MDReAqzgd0/sJ8hAUcKZdYdgnu7kzfnRlA=@lists.infradead.org
X-Gm-Message-State: AB4q+uGinLpQPoFuWpR8QhZd3X8nFL6Q4pvPTGmGk+RFKaXPN9z92aus
	iOw7GjHQEfnRyk23RaADQv3N11RR5b7h8yG2tV7yI+S+FHNrCWLyiia/oGMLgtrQde3rNSpZF7v
	XD/qrDr9YORdnG4VnW7heiDMHXBVYbSM55ddZyKufwYhvZmVn2J5sYwxTuj1m0Wg7
X-Gm-Gg: AZFdTZcddw+OfWvVIPauy+8qCxML6JbzlbSjhs3fC5CQ5t2aqFPzn6wjCooicbD2zvk
	401MFcxQP1eiSGtQbwV+1Q4v3fMrq7kjur5hPlnIOsfLH/hehskJO5yB8bBGfg9ql98b64MPWNP
	OD8h3+WKwZARYhC7RGPDewyXbiFlvsmWMTFYtk65yQNkSRq0hKvoJNtWgAmquqR6leDmYj7xCQM
	l06tcWPVAxDkUTFKGFoYywB9VmuwgUYfPHUBdNCB8akJrZYaYueEe3j8RRx5mjaIdnEuBZh6Tyn
	hmE7uJ2j7bJK+rLUqozOBtYxeFD8B31b+aSiWYZInDNAL4vV5LlqzVHheErXw3ZwOJh/w7yvUUh
	WD9QDvSLSJXF8eahTnFyDs1uMjHcE9tpoCGwUMEv2HqRyFDthh6YcJspgIuwTP9doGdfEJCUtVS
	g/T7jzUmU69hH46FOfLswuYbXty8O55ufH7776vkUYb63G4wr3KAwzY0JC8f7BpyebO/Z2hCrJy
	m7nO1V4sA==
X-Received: by 2002:a17:90b:33d2:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b94c96e4e1mr1300607a91.10.1797415600272;
        Wed, 16 Dec 2026 02:06:40 -0800 (PST)
X-Received: by 2002:a17:90b:33d2:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b94c96e4e1mr1300592a91.10.1797415599774;
        Wed, 16 Dec 2026 02:06:39 -0800 (PST)
Received: from hu-aarasahu-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm9442731a91.16.2026.12.16.02.06.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:06:39 -0800 (PST)
From: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:36:34 +0530
Subject: [PATCH ath-next v2] wifi: ath12k: Clear spawn state on power-up
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-clear-spawn-state-v2-1-e09f6362a2f5@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAKliImsC/32NTQ6CMBCFr0JmbQktSVFX3sOwKGUqNdBipyCGc
 HcL7t285Mv7W4EwWCS4ZisEnC1Z7xKIUwa6U+6BzLaJQRRCcsEl0z2qwGhUb8coqojMFKap+KX
 gQp8h9caAxi7H5h1U7JjDJUL9c2hqnqjjPrlnO0vRh89xP/Oj8edp5oyzRnJTKl1WpWxvnih/T
 arXfhjyJFBv2/YFxs2109UAAAA=
X-Change-ID: 20261216-clear-spawn-state-f0fb719012c8
To: Jeff Johnson <jjohnson@kernel.org>,
        Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX17/v2jwkryOO
 JAOkeYMrlrWOCujZDJyxWB9Iu6YHgzSjR34DpaxSmq1kF8f1m6gv5c8+2Dw1UJ+cbqqhMAW/41N
 M+tG9pHCbh+RLcokwSxmAYFxFpLnfw8=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2262b1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=9jUCgkYR78EaxrMQXHsA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: -VNV5Q8GEAbrbQf0ilvNPtVbZ6NaM3A1
X-Proofpoint-GUID: -VNV5Q8GEAbrbQf0ilvNPtVbZ6NaM3A1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MCBTYWx0ZWRfX6ub9jaiZnciQ
 +vfJq3lMnj7fXBr2Z6/rU765eImf62TiwS1xySioyZzXRADbyNnxQ/ACK+w2XrZ56Ugmxb9/jEk
 OfaHlrUX6eyNj61JjEkAGm0tiaKrLlfl4i2D6igIVQ7g1/+mL7woHbExTO60yXClJNKz+hown2Q
 PD31CzDNOWXKrYWNfk5iigF4EI3bB+mirf3ADjLSqMVLRTtYCXj3CeTwLBg3Pa44d64eFJR47FG
 4DDDu+s/8RYCQUQIyFHf+YQdvCTxFt+flAyod/ZvDvgytIuLPvOULuH9GpPDxkpSdiO6sZIkT88
 fV38dAefL+yHopFdnwTI2gz85GbDE6JRSdddVYy38289slsA0d0kTz9siY/sPMeTKpsAaB6GZW+
 lijgm9n8m3+Fg38Ape+5DwDFkcuHKkudzziE9+asLcBzUYVo8Qe7Am3/pjkO3fDgrjk+G29YknT
 /Su/JapKQWtJXL78ZZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_020643_066843_1687DAAB 
X-CRM114-Status: GOOD (  11.57  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AHB power up sets spawn_state before waiting for the UserPD spawn and
ready completions. If either wait times out, the firmware is released but
spawn_state remains asserted.

This may prevent a new low to high transition when spawning the UserPD
again.

Clear spawn_state on both timeout paths before releasing the
firmware.

Tested-on: IPQ5332 hw1.0 AHB WLAN.WBE.1.6-01342-QCAHKSWPL_SILICONZ-1
Tested-on: QCN6432 hw1.0 AHB WLAN.WBE.1.6-01342-QCAHKSWPL_SILICONZ-1

Fixes: c01d5cc9b9fe ("wifi: ath12k: Power up userPD")
Signed-off-by: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
---
v2:
 -Updated the Tested-on tag.
---
 drivers/net/wireless/ath/ath12k/ahb.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/ahb.c b/drivers/net/wireless/ath/ath12k/ahb.c
index 8a3919675134..6ea875f13c66 100644
--- a/drivers/net/wireless/ath/ath12k/ahb.c
+++ b/drivers/net/wireless/ath/ath12k/ahb.c
@@ -512,7 +512,7 @@ static int ath12k_ahb_power_up(struct ath12k_base *ab)
 	if (!time_left) {
 		ath12k_err(ab, "UserPD spawn wait timed out\n");
 		ret = -ETIMEDOUT;
-		goto err_fw2;
+		goto err_spawn_clear;
 	}
 
 	time_left = wait_for_completion_timeout(&ab_ahb->userpd_ready,
@@ -520,13 +520,13 @@ static int ath12k_ahb_power_up(struct ath12k_base *ab)
 	if (!time_left) {
 		ath12k_err(ab, "UserPD ready wait timed out\n");
 		ret = -ETIMEDOUT;
-		goto err_fw2;
+		goto err_spawn_clear;
 	}
 
-	qcom_smem_state_update_bits(ab_ahb->spawn_state, BIT(ab_ahb->spawn_bit), 0);
-
 	ath12k_dbg(ab, ATH12K_DBG_AHB, "UserPD%d is now UP\n", ab_ahb->userpd_id);
 
+err_spawn_clear:
+	qcom_smem_state_update_bits(ab_ahb->spawn_state, BIT(ab_ahb->spawn_bit), 0);
 err_fw2:
 	release_firmware(fw2);
 err_fw:

---
base-commit: 851c0117ee50b0e5c417cb9f85f14b43c369fb70
change-id: 20261216-clear-spawn-state-f0fb719012c8


