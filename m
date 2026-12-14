Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE99606A329
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 17:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NsmDmpqe;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F1Om7jnU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TZB+ahjM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Dz/gYPCNgvWr4eQ26UerfgxNjhj57MgijNMwVmgUBE4=; b=NsmDmpqeoY24YD
	MfFQHos/r6DSOFJmOB2z2nwcZpw03zK0eNEbIDd/c3ZMDBb66nhCXoAEu9z3Y4hAqhqZmmXKGuv4C
	qMA2Qpwe0+jRHFGLRpu9NcPp1dL5wbycPkFtIaLEWSTOY03eNFz5BkuJ0ShDsGNqixmfgR+QCG4v3
	ffFJJs/gBIR6c9vmbx9tX4scK6vtSXcvd7PFm78FPE+orX44V4ssTl8vJL97tYc7psZcvTMhLt7Cf
	tfMrGhIF7jzI+qTZsutB4rA773wajMwdOGebhw8Xpz6RLqFcHuEwaullZNp4MdKZPtdlYeqjCWdZr
	nLzfn+CWVR6tjpvdH2bg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Sk-00000008KA3-3Huk;
	Mon, 14 Dec 2026 17:03:46 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Si-00000008K78-01br
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 17:03:45 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBMpB4010520
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 17:03:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Dz/gYPCNgvW
	r4eQ26UerfgxNjhj57MgijNMwVmgUBE4=; b=F1Om7jnUAYcnO+YsJC0OLvgrXm7
	KFkEsVg126xNo1zPwSrUok+J9R3JdpUdBeGTAH+Fw3BaOFrd3pbSZcif5AjBHo5a
	dCtsrBgE2HNnsvLMnBj/f1X6mbOGTqP7nbGXHh1c/Evn0JjI53oSTqaCU+1pZVmh
	BJ3LPOsdAqyDz+R1YyunVJBeD36uovWUrvfhisXkT2MwMKbSSZY/g+DQdsjUY1iw
	drzNuclswMO1Tmmvp8a/aAIqJopb6VPCFPIFsRQCHN5Tyx5prnsHWYae8yRvJve3
	NSrvL8m51uk1/QV8Nd2D/RbJgJenz57VOEvG/6yR2zb+tUqHfNSqP9Dyx8A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ksft7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 17:03:43 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso256356a91.1
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 09:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797267822; x=1797872622; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dz/gYPCNgvWr4eQ26UerfgxNjhj57MgijNMwVmgUBE4=;
        b=TZB+ahjMzGbrF6Q9OqtLR5HxliFQTL2hPiSIxsyWsNYiwJoDFPksbtdCOOLHhr5fjr
         cLFh+n4EoM0SSF6d1fXP977QaAhQQCZ0w4Lh5GhZjaGJZnHHNE/SiG7zCDoxYHKd23Sn
         4HaHPUaMrnb5Pf8J6NC3A1ja0O2rI3vS64ZGHBQFzt1RWpl4D2AW6QU/WuI4r5Cgv9YJ
         z3nqBNVZoBTVUQuMK0dBBmQ3JS/rmD2eyTih6yYop57JKUjCqQ1nKH0q+qb/UUlDaV9T
         hicRcm6UTQ0ZuP4BuI26/6AKrJ+ta6p8bACNwRp8aVfwbuZHgCCBugwpOQp1XpSqCbrh
         4B8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267822; x=1797872622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dz/gYPCNgvWr4eQ26UerfgxNjhj57MgijNMwVmgUBE4=;
        b=xxExlZRywie0TBwy3j177XQb/e3ovCtU2IN+vJCZQEeC2J8fJiIINznwP1CPEf3hKb
         FHUB3ahDd+qIGN1uk3dpYlWr0zUQt6pm1GjV9zhUq83NVEnAydQHj46EMIDbKZGePuaB
         ZUWPyUYxd6J+7wXiIT3/CVcXDWsLKv8wo1PA6i/bU5hP9ZK+nzH8n34iEZxH7b+gNeTr
         akDXveHVlaqXP2NKfxNCmPIrklVCJdVbb3RO/o/b2y3b7hK7No7bBEHrVCj9qNkPLr0q
         cMw9fz16ayEXb1rf9mj2gW7yeOvbAYSlRqsIuc9D0qZTgPDVoJoXqV44iIm0YeNhblZs
         fmgw==
X-Gm-Message-State: AB4q+uFijVUK6Vkq9LDJ8MaEY47VRpMOF7LM2KQmaw3IHUn4PRb7mfZw
	ho4Pd1nEGjrt/o6Lq88P06Xz/cQx7KZl2WkNzPLljjTzjFCNOaAE2526F3srHSkYoPj3tKkanWf
	J+kUXkkrgkNRwKKHJtIeuSCnOWAAk9xDC0hIEynURv0/tIz8lq2PvbBy5v8y2gfZfL3JJaMuX
X-Gm-Gg: AZFdTZcvB3f70CgKICg1uy+/8wFbTSjheZjjmQP7/HlrcmblNDHlUbl33vuEfPhZYwd
	5oIuOXj4E44rYtZt+rdiLrgf5fbIUjK6r61z6gBr5FiMDZJvn3Hh+c37YFxEgE0l1btFf0Qh4wO
	XjaYco6Z5m71Dn9pIqXNKBHSVVhvE3FW5OYgkdre1KvqcGxXgOf9nUWR98oFAa2VICDIpUq/owJ
	0q/1nJp2J9DAtSnEu+mN2lddJS3dtgmP7YxCkZvVL6VYVxi50anD9XNnS4tI4iipRpyHtSjBgnF
	fYAdTj2pZWN0Q4nSK6Fra56Kf3LZfoB0h634TjQ/1kBY6C48zO3A7BIs5q7Na82VC++lMY4mi27
	MC8rUL6vssbCkyDgWdmLPxu+bahWMe1HrPcjZ7lBDI/8s4VV4Ddz49vInSFAwGdGNxudZ0WrkEL
	OOWMEpQAZsBaTTaP0fPCNSdDXJg/3oGXbr+mwz5qXKY51n6+1zqrgY0Dcy75jZrzT7ew==
X-Received: by 2002:a17:90a:d2c6:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3b92b40e85dmr490445a91.29.1797267821942;
        Mon, 14 Dec 2026 09:03:41 -0800 (PST)
X-Received: by 2002:a17:90a:d2c6:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3b92b40e85dmr490420a91.29.1797267821334;
        Mon, 14 Dec 2026 09:03:41 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b55a3c4sm802474a91.1.2026.12.14.09.03.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:03:41 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 4/4] wifi: ath12k: fix MLO setup failure unwind
Date: Mon, 14 Dec 2026 22:33:08 +0530
Message-ID: <20261214170308.676922-5-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
References: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX5qKolTF2Evmm
 2yGyEE1tpTB7tLCUYHFw+riZT5a3sxc86s6ZvHVaN+EEUkQbe2kOt7SOHgJmTAf/EVFjKOilGzW
 TV8piwWK8MWiXfoucfktXnaSjqS7G/1iVRttLvWRlAPZR73UN2+KJZkNfSHWiZMZdhQvzOA8RTw
 sFnrlVOYranvtXgfqXov6zrIwLzteOyI7aQEAOuFTKm3+9tKBkGoTknsTmonWYiLgdQH6GTTjAj
 0t+WZeNEtcyDKGsnxnA9rqo9JtN5mm+FJkCrrDZzrP7gYIYpyILpFDHNXnrckcqzd3sVGzTOFCd
 SfPuchCA+u8HAG3KFLUZOoOJ2GWmRZjJK3ZUktkweA2bDGAIIHfCCUEmn+3aoui0KfblfUHMaTk
 s9g1qWs1jvgnEUaEdi+ekTVeCPuTEBJob+8bLcUl54kApoqh6dhRKQukTUx2vowLLlRwE9Hl2Ws
 ADWpSQvwultS5J8+dsQ==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b20216f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=BgPYdIiOcGAfHdBmW64A:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: JK0tOxl0G7YNfO54kalGebrP7VEHdl5U
X-Proofpoint-ORIG-GUID: JK0tOxl0G7YNfO54kalGebrP7VEHdl5U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfXyy41LKDuA89L
 H/LVFFifE3Q2zMIO3pJN6yf9YhmgXJTgvNriBs0v/EmbY+FdThT8JCJOtaa6To0ooYTTAplxcF0
 ddEwsldKK7GtcX9f2T+DZBh8QNZaM2w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_090344_167974_7C5DF41E 
X-CRM114-Status: GOOD (  13.87  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If MLO setup fails for a radio, the error path starts unwinding at the
previous hardware instance. This skips radios whose setup succeeded
in the current instance. It also reuses the failed radio index when
unwinding earlier instances, leaving some successful setups without
a matching teardown.

On a setup failure, tear down the successful radios preceding the
failed radio in the current hardware instance before jumping to
err_setup. Walk earlier instances in reverse order from that label
and use for_each_ar() to tear down all their radios. The iterator
initializes the radio index for each instance and matches the normal
MLO teardown traversal. Keep the original setup error and continue
attempting teardown for all previously initialized radios.

Fixes: b716a10d99a2 ("wifi: ath12k: enable MLO setup and teardown from core")
Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/mac.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index fc0e30c5162a..9427f709684b 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -15587,6 +15587,12 @@ int ath12k_mac_mlo_setup(struct ath12k_hw_group *ag)
 			ret = __ath12k_mac_mlo_setup(ar);
 			if (ret) {
 				ath12k_err(ar->ab, "failed to setup MLO: %d\n", ret);
+
+				for (j--; j >= 0; j--) {
+					ar = &ah->radio[j];
+					__ath12k_mac_mlo_teardown(ar);
+				}
+
 				goto err_setup;
 			}
 		}
@@ -15600,13 +15606,8 @@ int ath12k_mac_mlo_setup(struct ath12k_hw_group *ag)
 		if (!ah)
 			continue;
 
-		for (j = j - 1; j >= 0; j--) {
-			ar = &ah->radio[j];
-			if (!ar)
-				continue;
-
+		for_each_ar(ah, ar, j)
 			__ath12k_mac_mlo_teardown(ar);
-		}
 	}
 
 	return ret;
-- 
2.43.0


