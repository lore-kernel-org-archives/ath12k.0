Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E120E606A31D
	for <ath12k@archiver.kernel.org>; Mon, 14 Dec 2026 17:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IyR6Rdn/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCQmRJW2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gLARm7kX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jklkwa6hTjjN0D7UVZAGae3iXpdVlR0I8yIx7/zyihk=; b=IyR6Rdn/WP+4WA
	jh+prkRZDT4QozLEn4Zv6x67F3GtaQ41eaSfIpy6cvqJmS+ypq1ULbCzHk0YqEHRcT3FsNyZQhWIr
	EHgqJzN1y8cWGU8JeGl2YDl34fmI2xZp60sgqOISzLH1XoijbdhJ9axY6K1rA4g2ZshgyjVUClV4a
	P3iaNZRmVxwK5OodxzipcIynnYVqoKLXqZVQF16eZnwmcf4uqry6YbJ62+5tPBZvs2rlEgB74cdDf
	lo9FZd85cJK4TTJ1v8IYLfSP/vZUZ9sNHM/hPDXqxa9dxXKgbwnJMoQ2VAlMtrhJPp1+KfGUf4g4m
	xOJIzHRi0Jo4PDjYV47A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Sj-00000008K94-2nU0;
	Mon, 14 Dec 2026 17:03:45 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9Sg-00000008K5Y-3X54
	for ath12k@lists.infradead.org;
	Mon, 14 Dec 2026 17:03:44 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBOYM3451129
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 17:03:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jklkwa6hTjj
	N0D7UVZAGae3iXpdVlR0I8yIx7/zyihk=; b=kCQmRJW2CTH1I+O0umO9ZmTrIO4
	j3vSO4YxExRznx3upJtE6f4f7YBQ1jtCJkk4qAIhtK2vvZmjMLTl/v0r+wEkvxMa
	Sws/XNvzCsBsUKKOW18vXtX9ZkMjL/GJHO71kBpCv6xUTbm8dJP7BT32OFg2/DMk
	pKjJ81gkoc3rWopKnFQ2vHgeo2ZVw4J1UANk9vtsT9T0rH1D41tP0HxEJ6ylGKhi
	/fPcARPxfp8Onms9NesiepUgWzK76kqc0yNq7+PJRpiRVNRRvCOKdGnlQUYXVv+s
	HmD/5DTzxjsqKegVlNU83lXvCRu7uyKZh1Z/mhfuULc5VkeHj6EKoNBL37Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfh3ps-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 17:03:41 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so5062098a91.0
        for <ath12k@lists.infradead.org>; Mon, 14 Dec 2026 09:03:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797267820; x=1797872620; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jklkwa6hTjjN0D7UVZAGae3iXpdVlR0I8yIx7/zyihk=;
        b=gLARm7kXqahkTNhEKAXdbMkLWmhh5Pb/3jN+xuDL3qYp6OFjzkl5oGD4HMIktFT3Y2
         d9RlynjDiXoABD8RDRUsQ1Mvz30RFgFsx+NYvj6+2ovdfQ1QKHorOpCv+5rR8LJ6msPv
         Wp6tM5sjmgZlRTs18oqZznkcnw3M4U2VVqGNYGATFVIs7wZvxsb6PVw5ucB/nNEfIz+Z
         ApAAslN9uSP51lSqloL7nqtC4wBaLX1lkfKQVR3Gvaz0wlR1FcmURgPfpgklbn18KdDk
         iBNAp4QJABFUyWsAKYuYL5jVK2+l+hZ5mtQUE5nPV9gdzCsg1V0gjoLJc3SctkSNKb1k
         5yOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267820; x=1797872620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jklkwa6hTjjN0D7UVZAGae3iXpdVlR0I8yIx7/zyihk=;
        b=tjvG6Sc3cq4g4j0aerIX4B4xw5UFuj4vIsCOvqDPRvR8F776w2Xib9se0bZR3e5aiZ
         Gk7kqs1lIdMtPHEOpxudnIcKX6HPRAvY/PhhemQKy4YfGJDmy3edumjcpsD/LC5p5b4Q
         J2qwZE+oK8a5GDKnkCpKtgW6q23HIAClI/3kydBehahFWZvY9u5qjBZSs+GZFhqYFLUm
         OHwJ7/nSX/sF3S4SE/yS+vVQ4WBpEwkcAd4TxkEPIhQF/yKKqEZh1xbVkToQleRRIHv/
         RLb5RnjDCYJKKB2Ol/gV0pVR4SOZIjVo3X1nPVee/JXSEQEvdDNVwU6EGt8qNqwL0FCe
         XEOg==
X-Gm-Message-State: AB4q+uHszzYZxiuIdakBEDwdRuc3MST9p+WejjEO5WFsjFW7QNqwNk9V
	GqT430z0T5/UKKfAmpbJyrApN38WQwKxftPlg7GxAHjLDLExZjCa6mwm4PH69tNmqXRJ2KbA927
	qNOKQdhd7QgqVixaHs6XZb2ViYbLC349zHLgo3ZaZBVrHDvSK7PgzJnEAuhcNDSjbSatNDBo0
X-Gm-Gg: AZFdTZcJsfpw6eTFu2G8nsRk5bzHLFLF9hVGW4biVCHuRGl3RbOLDA/lR9BhhUeFAhh
	TuwY8kpaYFU8OikD0DYfaafZipHdI38cPlKP2VqEvlRbOTMOMB4E9wkHuNc8x5KJAvQh/pyEFhW
	gcJCzLGVBuR2RBEnm6LSNo6q1P2jEkrLSSFTkpPiwWkWRUrMI2f6VDWWWfjgbqCXsymaoyLKhBA
	AammYN/IRgCbbtL/IduP8OtXNkROR2cRYofMWWvB364Pbzm0VIB78Z1eJFxrZxRg55Df8KC1LEa
	z1sMTbuOVNMXSVkC6jsxryLjqKbN4oo/H89G2Gn4VSVJMO4BSf//VWaFtrDdiHNynHnB6daw63s
	tOhxVBhMwmXwBVBF4869UOvyLguIl1GlbfGIC1fKtvzK3/QmPzFqy64DA9ufI7DgYxP33shv+Id
	W2P/LZR2Pt5NBuKFmf3PIZ81vrU8nki6oT3ihvzDZxrTwG++5a/igwwBGCn4cNV6MqdA==
X-Received: by 2002:a17:90b:39cb:b0:3b4:1714:5bfc with SMTP id 98e67ed59e1d1-3b8ea02f797mr5920123a91.61.1797267820041;
        Mon, 14 Dec 2026 09:03:40 -0800 (PST)
X-Received: by 2002:a17:90b:39cb:b0:3b4:1714:5bfc with SMTP id 98e67ed59e1d1-3b8ea02f797mr5920074a91.61.1797267819369;
        Mon, 14 Dec 2026 09:03:39 -0800 (PST)
Received: from hu-ppranees-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b55a3c4sm802474a91.1.2026.12.14.09.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:03:39 -0800 (PST)
From: P Praneesh <praneesh.p@oss.qualcomm.com>
To: ath12k@lists.infradead.org
Cc: linux-wireless@vger.kernel.org, praneesh.p@oss.qualcomm.com
Subject: [PATCH ath-next 3/4] wifi: ath12k: separate WBM idle ring cleanup from link descriptors
Date: Mon, 14 Dec 2026 22:33:07 +0530
Message-ID: <20261214170308.676922-4-praneesh.p@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
References: <20261214170308.676922-1-praneesh.p@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 4iIz0156b9_dy0WNLNtVrkf1TCJpFpNY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX/8wewF0os3/F
 nUh4cydx0Q6TXTzIY4UJe0+pWODrUF2HfM2j4HRBnEBkncw0NyAqduvMn4qVpOBEQgJ9/E5EtS9
 WUKdY3DQHHbOhWRBm0ufc+EBMxtBVA3bB79xkhc2+sxloYt6LbHOixsPxpqzYfAhWlGxhoqViNz
 uP2pj6rAT3aLK6ORZYo8oHa2CBC59GGm/9SZPWJmy0ZFLSVSGlxSZQ7NNBqrdtXGh0mJJs15LN+
 RfvaxaV1uGsn9Jv23l+1V9LMxzX+x59oDCxWnURodhRqC3DFBHt17k2/LpNdhozin8dafq6UzEX
 MW9x+P87jNAR9HSoG+pNhWAHtHBKiEs4tkyNTMa5h7vyuIsyzcdxP5P316kd88GTZamiC6ZibOa
 Kg+dQVaGKIG7Sf9ZBZ/f7UI9zzw4MkW1QgqUqOpCp0+tUTiIoN6vZzybgSNhNloDFBhP5APUAvK
 SXzNueX5SugIrFz+5xQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfX9xAqYL2gtSfM
 DUy3x8+Zqb66q+OWqOxJvfDoLYYEDVC52aNDst/4oTHyFi6dBCdVxv5eGoSKFQWHbmzSdtKExKd
 KoVKVeR0hG0ySiRE/3aS/0b9cMMB+0U=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b20216d cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=nG0NEfQD5jfcOfFdmVAA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 4iIz0156b9_dy0WNLNtVrkf1TCJpFpNY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_090342_997607_A63B5C03 
X-CRM114-Status: GOOD (  13.51  )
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

ath12k_wbm_idle_ring_setup() allocates the idle ring before link
descriptor setup. If ath12k_dp_link_desc_setup() fails, it unwinds its
descriptor banks and scatter buffers, but DP setup skips releasing the
previously allocated idle ring.

Add a dedicated idle-ring cleanup helper and a shared failure label
after descriptor cleanup. Jump to that label when link-descriptor
setup fails, releasing only the previously allocated idle ring. Later
failures fall through descriptor cleanup before releasing the idle ring.
Call both cleanup helpers explicitly during normal teardown.

Remove the ring argument from descriptor cleanup, keeping descriptor
banks and scatter buffers separate from idle-ring release.

Tested-on: QCN9274 hw2.0 PCI WLAN.WBE.1.6-01243-QCAHKSWPL_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: P Praneesh <praneesh.p@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp.c | 22 ++++++++++++++--------
 drivers/net/wireless/ath/ath12k/dp.h |  3 +--
 2 files changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp.c b/drivers/net/wireless/ath/ath12k/dp.c
index b50aed66f7af..12df69c69158 100644
--- a/drivers/net/wireless/ath/ath12k/dp.c
+++ b/drivers/net/wireless/ath/ath12k/dp.c
@@ -700,15 +700,20 @@ static int ath12k_dp_link_desc_bank_alloc(struct ath12k_base *ab,
 }
 
 void ath12k_dp_link_desc_cleanup(struct ath12k_base *ab,
-				 struct dp_link_desc_bank *desc_bank,
-				 struct dp_srng *ring)
+				 struct dp_link_desc_bank *desc_bank)
 {
 	ath12k_dp_link_desc_bank_free(ab, desc_bank);
 
-	ath12k_dp_srng_cleanup(ab, ring);
 	ath12k_dp_scatter_idle_link_desc_cleanup(ab);
 }
 
+static void ath12k_wbm_idle_ring_cleanup(struct ath12k_base *ab)
+{
+	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
+
+	ath12k_dp_srng_cleanup(ab, &dp->wbm_idle_ring);
+}
+
 static int ath12k_wbm_idle_ring_setup(struct ath12k_base *ab, u32 *n_link_desc)
 {
 	struct ath12k_dp *dp = ath12k_ab_to_dp(ab);
@@ -1146,8 +1151,8 @@ static void ath12k_dp_cleanup(struct ath12k_base *ab)
 	if (!dp->ab)
 		return;
 
-	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks,
-				    &dp->wbm_idle_ring);
+	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks);
+	ath12k_wbm_idle_ring_cleanup(ab);
 
 	ath12k_dp_cc_cleanup(ab);
 	ath12k_dp_reoq_lut_cleanup(ab);
@@ -1560,7 +1565,7 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 					srng, n_link_desc);
 	if (ret) {
 		ath12k_warn(ab, "failed to setup link desc: %d\n", ret);
-		goto rhash_destroy;
+		goto fail_wbm_idle_ring_cleanup;
 	}
 
 	ret = ath12k_dp_cc_init(ab);
@@ -1632,8 +1637,9 @@ static int ath12k_dp_setup(struct ath12k_base *ab)
 	ath12k_dp_cc_cleanup(ab);
 
 fail_link_desc_cleanup:
-	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks,
-				    &dp->wbm_idle_ring);
+	ath12k_dp_link_desc_cleanup(ab, dp->link_desc_banks);
+fail_wbm_idle_ring_cleanup:
+	ath12k_wbm_idle_ring_cleanup(ab);
 rhash_destroy:
 	ath12k_dp_link_peer_rhash_tbl_destroy(dp);
 
diff --git a/drivers/net/wireless/ath/ath12k/dp.h b/drivers/net/wireless/ath/ath12k/dp.h
index 0e7e722f8b11..440e8835921e 100644
--- a/drivers/net/wireless/ath/ath12k/dp.h
+++ b/drivers/net/wireless/ath/ath12k/dp.h
@@ -841,8 +841,7 @@ int ath12k_dp_srng_setup(struct ath12k_base *ab, struct dp_srng *ring,
 			 enum hal_ring_type type, int ring_num,
 			 int mac_id, int num_entries);
 void ath12k_dp_link_desc_cleanup(struct ath12k_base *ab,
-				 struct dp_link_desc_bank *desc_bank,
-				 struct dp_srng *ring);
+				 struct dp_link_desc_bank *desc_bank);
 int ath12k_dp_link_desc_setup(struct ath12k_base *ab,
 			      struct dp_link_desc_bank *link_desc_banks,
 			      struct hal_srng *srng, u32 n_link_desc);
-- 
2.43.0


