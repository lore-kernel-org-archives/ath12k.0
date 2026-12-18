Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86414606A32D
	for <ath12k@archiver.kernel.org>; Fri, 18 Dec 2026 06:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WgMjRM4z;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+mCAL6D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QMuxAItB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x3zQetBf45/PcAJx9KZKPNE9BkuNZOu5/6iTj0w8p1g=; b=WgMjRM4z1RMZlE
	l87Yy85mhE1rHME6yjDyexZE9bD6HSglRG44/JiJjw35aQtB/4urM7eJ2X7dm+M1jp5rWt1uT3Et0
	u/19qWfRQ2MXkW6fTKg6KsmAIzj8KpW/E++cwpanKiGYhzMJCDxLh67Yt+YrADGAAWLdyzA5OlGrh
	Nvb3ixgeZzVFqddUd1X+3FPi0Ny1JAiJicDOSpFmHIQSO89n5qEDxTzmAOeacxSL7/ZN2o4A0qN1u
	qDiqny1Nsmogo2fwqcEr//dlAyItyjwSeKp1R6S+XZSpIUfCxpGpuXTG7In8b74nSXDSWo9+NKe/S
	FAztxJ9eu/LKIA/ma0Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRwO-00000001PRY-0fwS;
	Fri, 18 Dec 2026 06:59:44 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRvV-00000001PDn-3lOl
	for ath12k@lists.infradead.org;
	Fri, 18 Dec 2026 06:59:26 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bl5B4144762
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:58:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=x3zQetBf45/
	PcAJx9KZKPNE9BkuNZOu5/6iTj0w8p1g=; b=F+mCAL6DhuOSPaVC+lqqJ9o3gMX
	F9aCcpDcuYR6KlHhIZLNDKVSJGPdeLEc64XBAP9vpQOO4IhSfN1VRYVTaUqm3OqY
	Vu1IYem3qeJezgKziJc2IvJfh1kRZz44x6LlK+2ZeS4g//kEFxANSQAutPhj7q3A
	Z8lElXONnafriOVKGQsVWA2y5L52hpglxLlz1d6kNDak4BjkZMJYdAxRfkORKYBv
	GQg5AnNtRXAEsKzz6S9AnOZoQPNYqpOoFDOqzT/RT8lma7MfEhq7CCrKQfKFFuL+
	GIgUJULCsBOgXr+BaFrKcBdm6rFbs7xZfLZMEk83e3o8abTr85ak90v2Ppg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hab2c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 06:58:48 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso1487575c88.1
        for <ath12k@lists.infradead.org>; Thu, 17 Dec 2026 22:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797577128; x=1798181928; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x3zQetBf45/PcAJx9KZKPNE9BkuNZOu5/6iTj0w8p1g=;
        b=QMuxAItB936AiMDD9GJyqeU9p5CPOjVzfk5CsAdQ9ilNthCPK5jQFcZ2kRdxqyBupt
         ZwcyPe7QbXABwqKBeW+3GzWU2mSXpIbrv2R7FJ2zVHCcnjof8xMseqSZuXXNwHM785ch
         n19LpknizjMsnHq/BjynSQ3u5koi7fWnLc9gVc1imb2cD2YuaPk0eHJEDwQqoGS/P7DA
         id0O6lsR1SX0MOx6MV+obRA5D5TvvSE7VjURW47bvVEyyYYM4rhryFIVEF7Q4SLzKWng
         p3ZRMB6X+8i6ClkRho5BQnOjEAxLOLvk6agaOCN4mB/cXObMJDz5avS27DI0sJhFpqiP
         +EmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577128; x=1798181928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x3zQetBf45/PcAJx9KZKPNE9BkuNZOu5/6iTj0w8p1g=;
        b=WKdlHVuObRXKajb/2H13gyySFtxl506rHcaoGzc8sMd8NgR+QTOkjo2M/bR23sWeW8
         lellp9mjys/t6Xh0CwMa4N5RIqZKUR7UMK6nHDGkXW7TrNAtEFgbMPgTyeaMs/kKnO65
         kSEfQpsJynHCDPfT6vDof5t2p4dLoINkSsiqh8uMR4q4JrxrDoWJwdVUT1bPLzuz08f4
         Xyably+MTzzVpTQVKErobEFHUv8ZVXHs/4MlmTzGra/EexvqyB9l5Bci5P7Q5H3ZUv6K
         20CpMULIXJCc9tzy2PZ0XBk9gLSAtpLumQXSlYTTJqa6omgmPSvajhrLolcSI0MpbkbY
         HkzQ==
X-Gm-Message-State: AB4q+uFUPcRmDPEhuzxURCzilRor03mAP1ykSKLYfo6KgWsTy9YnPi7R
	jmQMdVyqGjwhiArHB00umBl3mhSHa5dUefbc0GDzj6flAnt1GXFuygqQWhOzGGnpXOSKma5uUU0
	ZzEjvUkRa2KUzrLYLBHow6su5bfQ4TXEldSV+0vdRyylemgVlbqrvjrMHwiwvi71gEAMTmhqP
X-Gm-Gg: AZFdTZeMYO9yTJEbI6czAYk7Swe9E6eNkSXtZhRJOZEoUVc+2auJk8CNxw2gR5fTVEq
	sxuTRdC0AX8C2Tb9nDeVrdzkemvsdlQqayPRuZ4ZXv2nO5qMRl/QCsXT/UwuwsTuRqu8D5Q5GV6
	b+NVFIKEBJwptQRihEWnSKx/G7pDJ3OBkBm6Eew2YL0cutzPAMkWw0bLpKPyIpO4kpzeNUCW7Pp
	drIogDTxnI7YANph99lHVa1P9IQ1lguGTbIgHfRhMrpJSzazM535qsBAblwFGeOc8BMZDj9mCqH
	tlI7HAqpEUfkloEh1TvoQEWAswiBusp5HY84DUBepbNCK5Xhoyn2NwWWT02zYvOUSh5IubJTF+Q
	2y+d2JqrLpJk+Pkc5ReBm+FXnyK6jiDmUmm9xCDKwuEBuYB+JEvhkzfQ7Jix1F/KldozWlAGps3
	pXswy8LB094vEEaXXLTkgJL4F3ieacWrnLQKoAIXiaeZJEb+3DwcFjY8i+8JYpAZ1o8oOqS/X2S
	hwAcg==
X-Received: by 2002:a05:701a:6957:20b0:1b6:2426:d846 with SMTP id a92af1059eb24-1bc08327a2fmr4148976c88.17.1797577127967;
        Thu, 17 Dec 2026 22:58:47 -0800 (PST)
X-Received: by 2002:a05:701a:6957:20b0:1b6:2426:d846 with SMTP id a92af1059eb24-1bc08327a2fmr4148964c88.17.1797577127458;
        Thu, 17 Dec 2026 22:58:47 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d8409sm22627279c88.12.2026.12.17.22.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:58:46 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 1/9] wifi: ath12k: free SRNG allocation on setup failure
Date: Fri, 18 Dec 2026 12:28:12 +0530
Message-ID: <20261218065820.2192534-2-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
References: <20261218065820.2192534-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfXzvNq/kiee6sj
 7VyDEhibAXgVV9+hAH+o4Ec1pmnZsYgUa3ykwebnRyd+GnZ4JjxDn7mtEFBHtFJ2JH/qquYepUF
 DyB5rDI1Thds3ELaxUiF1isdLQJOVYzIzVzr2pc0uWZbzzmrmjAdnfNTIjZlwEtXG8qObzoCrGG
 xVQRgKhIF50lMY+Lm+KDZsC1DNfJpdx+demDcG3Nhc4+aGymrydthF5XhoatPV1m2/APAsX9lUz
 MwbT7fpopzBC6ZCfhbA6QggLql1DG6RG5EE+5o5yp7uca5pfhmE5BEYQ+Hn1AlrO0jQzMjPysD2
 6FdCxBOnfiVjV9f74dta8ax2lobPVdEb9+By8j2Yo7dcwx4ggKw1jgq9UeTk0z/F4i6/fyxM0AH
 36muG2iWUeysGiYYIAbEv5nL8Ex+tZsCm4B/qsyYggv73n6ZfsIC+Pd4sdxtaFl7sa5AabcAcyl
 /jDsilVInzf/vUoojXA==
X-Proofpoint-ORIG-GUID: 1B5h-wbZE2yYrUcM_vUZ-ZO7DeTDwBDE
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24d9a8 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=_L6H9NsnjaSOj343Z64A:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNyBTYWx0ZWRfX1UI2f7Hu5udF
 Oqbyvj/B6zeh0ivU7M+bmaBYwrpNqZCun9F427nSeKocg7C+BU96VTQjqXyh/DLXmxsP8DDGFrf
 kh6mpl0yi7MH9R8vJYpai3BS7yi9PIQ=
X-Proofpoint-GUID: 1B5h-wbZE2yYrUcM_vUZ-ZO7DeTDwBDE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225850_280134_B0C6AFE1 
X-CRM114-Status: GOOD (  14.18  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_dp_srng_setup() allocates DMA memory before configuring the ring.
If the ring type is unsupported or HAL ring setup fails, it returns an
error without freeing the allocation. Existing callers release the
allocation through their cleanup paths or device teardown, so this does
not currently cause a memory leak.

Free the allocation and clear its pointer before returning these errors.
This makes failed ring setup unwind its own allocation and allows the
architecture-specific setup paths to return errors without separately
cleaning up the failed ring. Existing cleanup remains safe because it
checks whether the allocation pointer is NULL.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index fd23f49eb69b..442765315ac1 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -321,19 +321,24 @@ int ath12k_dp_srng_setup(struct ath12k_base *ab, struct dp_srng *ring,
 		break;
 	default:
 		ath12k_warn(ab, "Not a valid ring type in dp :%d\n", type);
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_cleanup;
 	}
 
 	ret = ath12k_hal_srng_setup(ab, type, ring_num, mac_id, &params);
 	if (ret < 0) {
 		ath12k_warn(ab, "failed to setup srng: %d ring_id %d\n",
 			    ret, ring_num);
-		return ret;
+		goto err_cleanup;
 	}
 
 	ring->ring_id = ret;
 
 	return 0;
+
+err_cleanup:
+	ath12k_dp_srng_cleanup(ab, ring);
+	return ret;
 }
 
 static int ath12k_dp_tx_get_bank_profile(struct ath12k_base *ab,

