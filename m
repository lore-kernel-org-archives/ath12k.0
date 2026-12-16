Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45BB606A31D
	for <ath12k@archiver.kernel.org>; Wed, 16 Dec 2026 05:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bhYeDjR7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ntG8iDDt;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loVWLiJM;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IQLKY0aw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Z6kd0seF4d+UyQ9ePkrxyMFKKPUuwijgfw2vdTjKiBU=; b=bhYeDjR7UCAaVgciGaJL7v2w+o
	Xb6S3xWSYXs6rQ9J49flvv4MExYxIpPYq1nEv6REHNeZg2xP+0FIU3F8rmbdIaJ/aQe8Sfxc0LaH6
	S79nOF9GayAmtxxexPfBvyHXEjSoEzmXms8VbmOt8M99QPITs8TouA8WZ2oyd97S1TaB0WiZrWNYt
	cPJhGfGSY0ZQj3zk2spklJFxwH4yBPgZbA41pcabHgzpnZ2EK7Ucy6ap9IiKY0AoLARy/fAujLpiV
	wWPCw8s64G2RL2po6d/SavK2/T61qrFEjo1IFvj3gFtnOF6qg4dvrfs/thF7N+Ismcym9in0R2zW+
	zMAClpoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdheP-0000000CXHm-2eEZ;
	Wed, 16 Dec 2026 05:34:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdheM-0000000CXC1-0Geq
	for ath12k@bombadil.infradead.org;
	Wed, 16 Dec 2026 05:34:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:In-Reply-To:References;
	bh=Z6kd0seF4d+UyQ9ePkrxyMFKKPUuwijgfw2vdTjKiBU=; b=ntG8iDDtpw9BKAyMOieSIkFS9D
	gzcRDLEwkb0y6JZ/ffsVoPvHVWr2FMIGJYgS3Zra0ln9CcEOKO3Ha+UjhU5QM0RuaQfSDdIH8yByU
	Uam8F9uJX+Adnf69qznE57sRti17PirXjtsPWX2mNWfKJxVOxhEPgTjHF3Xah3mKOypgdQTxTJxeQ
	qgcFp2GqbXwK3Q0N6WSBBwT9n/B+W5C6G4I5IDiwu1EvX8HRBjRNZv3Ju2e1GCMfvHHobMsgkQtTV
	1K6QZJx66zRYxgJSppjdo2TgAJ7/tzB5TP/aIOqC3c7xsNzeUuO2Q5cNqYcuo2MJXaP78hkkZ6JEU
	+STicOtQ==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdheA-00000006C66-0Z93
	for ath12k@lists.infradead.org;
	Wed, 16 Dec 2026 05:34:00 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bIKt1573640
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 05:33:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Z6kd0seF4d+UyQ9ePkrxyM
	FKKPUuwijgfw2vdTjKiBU=; b=loVWLiJMe5SdR7GSLOnBOMHnCVZpUq7bK9SZJF
	XFuiDZLnvzB/Udw23e7gegJYhvwiSKaIaTOpAgw8Sw8Z6cz9TiT7y8S7eGa/uGwF
	MQG6oytkaVYhXRFcoyWTQq5HzsVIy6iZGJ7GGJuKL69Vag2homme66e/WHHfBKAK
	Q5nMtyaiaTvo3t8s1u/zHRE0sTOzuIOz/TYFb6unMtQgJ9RCbrUCpcBSrktk45wR
	bqRb3YBVbtYx6D8ULa50QjDyiuqHexLGBObti6F3iqHjnhQVhr0FVSa1YmKeckNW
	YyNmzFeAqUzE/0mclumY7WUxAKBCZcMgAIt7URihOJdAwnTQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8u36v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Wed, 16 Dec 2026 05:33:44 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f8d587a0so1226912b3a.2
        for <ath12k@lists.infradead.org>; Tue, 15 Dec 2026 21:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797399223; x=1798004023; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z6kd0seF4d+UyQ9ePkrxyMFKKPUuwijgfw2vdTjKiBU=;
        b=IQLKY0awa8fyvmytOj5/ZzTDvsT7tWcm0nOzTc+oJESgrlZniUM1QfJC8s25VN/dn0
         8iQnn/XCPDzXQ8lA1yKnag8pDKGkkTGxtLhLhPYyRouLQ2l4GqsofHel3T99dX3M9WhX
         XPD/Bn1nubTjgyu1s1X5TGzyMePumISyELR36yfrHZDbM7KEXwdsGCAJh68BaU5gd46I
         /AiupnV+97tH7b/TkAvzzms2qzsC9FOmSilxyF31yUNLkavNnzsk1SWtWlBcV1accuU4
         ePHSXNc+myoy2KIXccOqcJaod964YdW918LJKehYD+qUR20l5mbDrmCo9zQeaLmNvNhV
         RQRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399223; x=1798004023;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Z6kd0seF4d+UyQ9ePkrxyMFKKPUuwijgfw2vdTjKiBU=;
        b=MP3rUPccMy4iRgEQhzft+b7GbJYmHvlW9qOmHaoLqmqlXwXUpZSoDiJh1Oq+xU/g9k
         46t1xljq7ReDJwp6gmtqi5PowsVxAl/KyAAq0GjceKB4RPh1Are+VVVmZ+QxkRlP3eSB
         4PvI9TdOBHllK696UqUbgXAJn5IhWaM51zIw/nfndqUyEWNVVvmb9cwY/mUKnYv8I7VX
         8DS4f8H4FfyAgDyqwD5cRUY0SyDUoEWr56aZNskLNk6PdCBaIA3NlAtWAhT3brAD/wc5
         QZTuvHNBHJ7MaxNERjKxJ7PRC0SlJOQKJIOk498D30q4VgNvGdA3vEeCFN0SUOgFv119
         Qfrw==
X-Forwarded-Encrypted: i=1; AL+hErF/udhMNQvOhZa79a3d2wjkekCT4KRVsFgdpbfu+b7WBAPyyRqcvYpRLh5OSTNX7rZX/W6eRf8=@lists.infradead.org
X-Gm-Message-State: AB4q+uG7UhD6x/HPAnfvHZpVKcrzf6j4Q1IK+RpuEDx+1XVjGBs2cqWC
	DAN1cbJ6W7EYNFOZWojyE/7ZHq1MvxYgTXqvDE87LaPIOD10wvUVvCMFOqye9e3I6EpzlVzKLNE
	xrlpVmAv9a2P5PU4GPrrFrgR+jgEbRbXIF9teX6K0s4jpQHrX4wGUHab5rIf5yU41
X-Gm-Gg: AZFdTZfdaSnqbQXA2vCrnJcob9EtUcS2CIG6PYqML1/W2buoPuUMtjPVAOBdAF+iEE4
	qPo7n391maGuEem3T0gSVWYe1tPUTnW3NHExjsBjHOUBcK5L5HbTrVGXT/TeyFT4n3XNqm3JtEd
	DUVNPj6NN8jJWh79WIEplcV+Vsjj6LIv+YrfJBwh7J70CS9P/bKKBwq4XTwVvhaaTAEASC5Qd70
	m3+GyYaUzvZ7VjUmiYOhJ3QMkTd7RHVffQBTn1EbW9HoeOFpg5B3Bg0SwAYrJvaeaAMIXFk61a7
	xHTfJcq/tI6pfq4S1uiTtbBgK+2jGbEQvagvBWI/cL5+aOGRkxKN36xZGJJUOGLeqwZdz5xhX77
	szRvt+5cWY1m2imtVyTGcQeeRet5C6LsqbI9buxGr8I8ef1nWdEImyk9Pu9j6m27K4EcbKHWCfm
	/nBCfJHePUVNUsuJD7ju5gsmvk51SSVGnCpD0uf4W+LIXGFBp1rz43tdtXmH4oTzRW7H5xRd0oE
	6tJf3wVQqM=
X-Received: by 2002:a05:6a00:3c86:b0:8dc:85d4:56b with SMTP id d2e1a72fcca58-8f0a1fb880emr999484b3a.38.1797399223232;
        Tue, 15 Dec 2026 21:33:43 -0800 (PST)
X-Received: by 2002:a05:6a00:3c86:b0:8dc:85d4:56b with SMTP id d2e1a72fcca58-8f0a1fb880emr999467b3a.38.1797399222713;
        Tue, 15 Dec 2026 21:33:42 -0800 (PST)
Received: from hu-aarasahu-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef72f71456sm3907372b3a.0.2026.12.15.21.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:33:42 -0800 (PST)
From: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 11:03:36 +0530
Subject: [PATCH ath-next] wifi: ath12k: Clear spawn state on power-up
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-clear-spawn-state-v1-1-b61f3ac3736d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAK8iImsC/yWMywrCQAwAf6XkbGCzh/r4FfGQrlkbkbVsUi2U/
 rurHodhZgWTqmJw6lao8lLTZ2lAuw7SyOUmqNfGEEPsKVKP6SFc0SZ+FzRnF8whD3s6BorpAK2
 bqmRdfs8zsI9YZHG4/I3Nw12Sf5ewbR8uqm/JfwAAAA==
X-Change-ID: 20261216-clear-spawn-state-f0fb719012c8
To: Jeff Johnson <jjohnson@kernel.org>,
        Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Raj Kumar Bhagat <raj.bhagat@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2222b8 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=9jUCgkYR78EaxrMQXHsA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: 0F62n6mjtbmQIDyDNqVcm2pn1p_klhiI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfXwLuySxFI8gkA
 QYT7VHSOOluUYMcy83HafyWFmDosCewqHar4yv8tUGsbCG3et1BdgnQlirYca+UyMKQ+MhHOQ/E
 Y2bku8hqWSpXb9n1GV1cWS0VYZscEls=
X-Proofpoint-ORIG-GUID: 0F62n6mjtbmQIDyDNqVcm2pn1p_klhiI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX2GRiry8doznh
 0ljxLwMbHB/99FtZIGAw0oWNxDmdtRh1fJfwGa7Cimn17hH3iK5Omg6kqGu0eE+JSDLJGFv/ABR
 jrOYRjMlhXKeonpSeY+XEFlWqrSTGhlPFdrzeicCN424j7IVZoULd0gBTH55hSB1GWhYDT6ve2p
 zlxtfPH83Qc9Wk3Bq1aAHO0BqucTLWYJdXxr3RkKCU+3wDbSlWo88X+9xKid8xQmGPRGtyIKJte
 7w6MkE+1yRrLgcqw8Xzgtg1GY27k7MBt1zOYVfAph05KuvB7M0TozUos+AmFYmnQBmveMwVHaHQ
 /SuyHjYNiaeud98NoUWE8vCdx9bFWZaDash8BJnQk5yYvs+PA++F6kVCZLw/Fo19A2nFXyxHq/l
 o+2FFoaKGg1vAY9uK98Pk0GdzLC9dJ5Gfs8lGSiTJ3wCXGK3GRfKz1y7vmcCW0MZUbquGoH31Ez
 fw8O7+5kGkrbiGA80gQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160021
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_053350_820600_5F6FD7A0 
X-CRM114-Status: GOOD (  12.84  )
X-Spam-Score: -0.9 (/)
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

Tested-on: IPQ5332 hw1.0 AHB WLAN.WBE.1.6-01322-QCAHKSWPL_SILICONZ-1
Tested-on: QCN6432 hw1.0 AHB WLAN.WBE.1.6-01322-QCAHKSWPL_SILICONZ-1

Fixes: c01d5cc9b9fe ("wifi: ath12k: Power up userPD")
Signed-off-by: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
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


