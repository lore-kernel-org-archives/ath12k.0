Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4143606A332
	for <ath12k@archiver.kernel.org>; Fri,  4 Dec 2026 16:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JG3h2ozl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=CTZ6MPDj;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=POTdxhgq;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CsVxV2W2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SfOyTTXzZXC9J3cN9yqp0RhJOwsFB+9WqRCxBvsBgIw=; b=JG3h2ozlGOeq9s
	elRl3OsPcO77KFH1ZNI5f5fhDHWfxUFZY7+qJsYXYkhtfiIjxlpwVnPH/gTq2MO+aLcqmqtWUO2zq
	3xK/VUh76+1MYHFCjVVDEeYsDClc2xtIW0VqSDJ1MC1ihWpiZcdux92RtzzNnJy1EOh/7EOzerB8y
	5wr7aU2vgWg0x/2QneTjASJ5yYjqB2DuUZgjbWuP80POBtoGpxDl4gSaCBylHOWWo4fUau8DFxfFh
	bw/mm63UOpjhhhOviLC8/oISBH/YX9PkdHaTZU3RiiXVhpBcDVGJrk6kVxg1Mzd/z0kPfHNgijUx9
	J4BS4ywk3sgnje6/iUnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVkr-00000000rWx-1ASq;
	Fri, 04 Dec 2026 16:03:25 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVkU-00000000rSg-0ty2
	for ath12k@bombadil.infradead.org;
	Fri, 04 Dec 2026 16:03:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=SfOyTTXzZXC9J3cN9yqp0RhJOwsFB+9WqRCxBvsBgIw=; b=CTZ6MPDjjri5W5UW25fT+7m3Fd
	sJjKX6QXYS+jZarbTiayF8lDpykgaB3dTcMVkEG8nr3h+OCQJcmyUdrgnzz0q76lsNYUClmaoZn9e
	lLZNY6RMxxTKdDXYjVn+UImsCggKVFDqS+hz6dqzL6csL29YZVrGtCQxu8Evv7kmFoYBcL78SOv7q
	cS1yxHpXOnK0WvJCuVqDXayY7xOERuJZvC5Ts3bwx4EknDGtAikjV+XvyRwOEFy5ygeSxKkoAva7+
	uNL5LkHPU4lD8/6m7dPDwZRkI/JnyR6I3N+19sRIHmr4GmfcXz3w0wdNnSBQsF0cWaCCgtjdyHfmK
	tX1ZwrNQ==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVkR-0000000EYfq-0usz
	for ath12k@lists.infradead.org;
	Fri, 04 Dec 2026 16:03:01 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EQoCT1241328
	for <ath12k@lists.infradead.org>; Fri, 4 Dec 2026 16:02:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SfOyTTXzZXC9J3cN9yqp0RhJOwsFB+9WqRCxBvsBgIw=; b=POTdxhgq3wwkOMVk
	EEWLT1eO6gTMSz89qMeuM5Wxa1EVKCxwbYzX3l+PD0P9ENpavoVNwaQE5uDlmnX4
	GTvccmWvrW8ir2N3Xq6vjAdme1pNtbOSfLWMJYUuqDpZ0AoPF26UnULBkRAEDJcS
	IlTu/eoid/Okcom+ThlC1rVHuwKGW7js4ejN4gy9v/NvHGkwb5WIR30GzVHiBGLY
	GWUj30dje21uPq+VbPfqZRvNNdSLB8asuP/Ao4Yaa/M7fzPYqr/QDVWbVnCd4ta8
	Lbek+2hpX2ji+X2y4F6Qw4GoR/69OfvMRCEUyEdwiu8q9v8ZcZ5vMnjtUr/HwDlK
	9cHy1w==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7pt083-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 16:02:56 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-677c2db10b1so1623058d50.1
        for <ath12k@lists.infradead.org>; Fri, 04 Dec 2026 08:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796400176; x=1797004976; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SfOyTTXzZXC9J3cN9yqp0RhJOwsFB+9WqRCxBvsBgIw=;
        b=CsVxV2W2nOUsk2I+oDGEtvSYfQ0aM4KfC/iFvfzCp17QBBbh7/ZmKERsYJaFh3ImHt
         T0sNZjSz0bWgAY5ouazIaVvUeZLo552r7+XWXW7giUolUg/YLjtYZG6dONyesBioKrZf
         cfZZPuIgZuECoJVEM94vt2FHnchGmL1Lx/OKJjCXfmp4+0BFogq4I/wEutSSelj3LqBb
         /iaNQdFkA9xTKTaTXIaZbyBS367ml90CD2huEsZKqWN0U1HguqbVrUuBYENPL2my1zcQ
         KSUesqJLNsevcdKOnan5M0qs51nEsSaaXEDrOXHit5yRF8u+FnbGXNSpstCwvvlQY/D9
         lxAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796400176; x=1797004976;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SfOyTTXzZXC9J3cN9yqp0RhJOwsFB+9WqRCxBvsBgIw=;
        b=J/OmZ0H0fIn3+MYPFSfmIvV/Q9FKkkBfZNC57Nf4uUvn3hURp2AJNNMIiXkOX0iCGs
         pJ1MVnLqvuYtBpXHOugZQ//pfMxgpgNB2RWktSy+gx24vYK/800kBFV9b/7VCRFk3kPd
         4B9NPG1dVezQ+I0kad+b+0T8qOwD+6ALijxLn76TJ8LKtbNXEXykSUqifqseM/nxgAcl
         rP4QHymK/dUmsud77EYCDkk3CWJpcA3jCYH0wUIcBDiVpUoYujUxGBNux0LRMrXoWE3Y
         DtfNZmv3ZIOYZNnul28dBSMpksvyNAfN+UwOvkVjwAjrpBiiVhhp32JqPHDGr0DpvOwW
         98zg==
X-Forwarded-Encrypted: i=1; AL+hErGM+0lmEynC877JXiKTY1JM7EFc9KtsRxu+Tutevoj7glt0sYtKUQPC6VTD6SRVEt2G7X2pCys=@lists.infradead.org
X-Gm-Message-State: AB4q+uEpp9Gd1JJIpqbIa9w+WCG7gHxDOBPv+b6J5UX85IMycdISaD3a
	2S0YP1bEavP6u790HrImkjwH1ljIkQrOk0I8NV3RudpL9YVUb+/8KJDo2SMan1YSmID8C+AaYSd
	mrJlMI0XTv9PjBbEAChrDUCgcOoUP8A4x+1BXnQzlNd4yeOMjO8VlvJctgmYTmgBh
X-Gm-Gg: AZFdTZcqrXvg/971u58UP+958hQWJxHm9GPS086fEE9ZJSyp545yyREiOyzRobNsZJr
	UTq+V7kdc577fAa7qtjOK8qYMxtSFyFgLn4W/6qZ7TwdaNxfkSbans7ywf3lX16tM+HBneHg1Jg
	P4ANMeaorO4gRcAPoQ4UEkUQ57f690wkvjGk2jIiYp4NRE+41/HF0IVHJ9aa/iuhv6Z/OdFiDKr
	5fQ0vM5JSYVpNk9LIYGzwvhYS1MBwfr0aj63AczmCa3gDdqs2/w9Fi51ubeKiOWrqTFZKCo2kYs
	gAWGs2frzyA/84RMPFVcqgYaZIa/4SAs7V/0mQjlGb96vIHRmFxAg8S3EkoO9wZp+vqgNM0J4D2
	qPQ68daXnJkIDa3iPPdWkQRg4vzPErAGJfZ1bjFd7yoL6FpGKJnJTF/OC//EutWU=
X-Received: by 2002:a05:690e:a47:b0:67d:eb6d:7451 with SMTP id 956f58d0204a3-67f6ec7ac55mr1043898d50.33.1796400175763;
        Fri, 04 Dec 2026 08:02:55 -0800 (PST)
X-Received: by 2002:a05:690e:a47:b0:67d:eb6d:7451 with SMTP id 956f58d0204a3-67f6ec7ac55mr1043839d50.33.1796400174498;
        Fri, 04 Dec 2026 08:02:54 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm66349815e9.2.2026.12.04.08.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:02:53 -0800 (PST)
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 17:02:36 +0100
Subject: [PATCH ath-next v3 1/4] wifi: ath12k: validate RX frame length
 before undecapsulation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-ath12k-rx-avoid-realloc-v3-1-d98c7fa283ef@oss.qualcomm.com>
References: <20261204-ath12k-rx-avoid-realloc-v3-0-d98c7fa283ef@oss.qualcomm.com>
In-Reply-To: <20261204-ath12k-rx-avoid-realloc-v3-0-d98c7fa283ef@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
        Sriram R <sriram.ramachandran@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath12k@lists.infradead.org,
        Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        P Praneesh <praneesh.p@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfX0Y2ts/N5qx3C
 gRQ1xho83cXfGgDuofBDxtAswpdKo+Y9IoOV9IVKdh4XTEtXn/A6neSvJJb1roo9ist9F0Ja2iE
 hkCuyU0kgPKrZzcqErn4RykLq7+zo6d9V47uTg9KjZpoWdqRqQKU8wkN4D7QjL2WcO1BgdD6+uP
 5cYgii7QQGtl0L/qSyRx4+2m89oN00iRQmamalyeIHA+KTK38ULXlq1x1nQBFqbqc/xuiS845Pk
 a5OgI+GabC5WDYtbpuGhJPYgVsukIW3EjByVVnC7dZv80HOc6vi5ykyhSjTnop4/aDbOHBs21tb
 jpTh8Cml+JNV3K4pYbdQixoodLmlYueCZGO/M6cyFrvJEym//FAR+3xQsPl9r0Q+heGiY3xe8R+
 mzBd7dXO8zryffEaGREu2jd8bYD317/S9Jysie+Wzt+ZFOx5TXrz+gX8s7EHovgxybCiHc0NZbK
 UXvs3xJ3vq6LWlMMgXQ==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b12e430 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=nTyYClWBY-Pg7gOM_m0A:9 a=QEXdDO2ut3YA:10
 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MyBTYWx0ZWRfX5hOHXg4zPn9T
 nzWmc6pZH4syTgXjaWzoDeD/hu4UzYLMmI+gBp3hmM8wUwUjCCkuPCzSrjTvG2jyxg24FoStbvN
 iXx2DH/JEGMqalZ21M+lm9BPamkvM08=
X-Proofpoint-ORIG-GUID: B4PyMk8RixCZxfe5H5zG_RbAJABjwa-Z
X-Proofpoint-GUID: B4PyMk8RixCZxfe5H5zG_RbAJABjwa-Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_160259_429229_5020A0F0 
X-CRM114-Status: GOOD (  21.63  )
X-Spam-Score: 0.3 (/)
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reject raw frames that are not longer than the FCS trailer before removing
it. For an skb shorter than FCS_LEN the unsigned length subtraction wraps,
so the skb_trim() length check turns the trim into a no-op and the FCS is
left in the frame.

Also verify that the frame is long enough for the crypto header and the
MIC, ICV and MMIC trailers before using the corresponding lengths, and
that the 802.11 header fits in the frame before moving it.

In the TKIP MIC verification path, reject frames too short to hold the
RX descriptor, the 802.11 header, the TKIP IV and the MIC, ICV and FCS
trailers before computing the MIC input length, avoiding an unsigned
underflow before michael_mic().

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/dp_rx.c       | 86 +++++++++++++++++++--------
 drivers/net/wireless/ath/ath12k/dp_rx.h       | 10 ++--
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 27 ++++++---
 3 files changed, 85 insertions(+), 38 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.c b/drivers/net/wireless/ath/ath12k/dp_rx.c
index 52838ade1b1d..6003ca901208 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.c
@@ -999,11 +999,11 @@ static void ath12k_dp_rx_h_undecap_nwifi(struct ath12k_pdev_dp *dp_pdev,
 	memcpy(skb_push(msdu, hdr_len), decap_hdr, hdr_len);
 }
 
-static void ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
-				       struct sk_buff *msdu,
-				       enum hal_encrypt_type enctype,
-				       struct ieee80211_rx_status *status,
-				       bool decrypted)
+static int ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
+				      struct sk_buff *msdu,
+				      enum hal_encrypt_type enctype,
+				      struct ieee80211_rx_status *status,
+				      bool decrypted)
 {
 	struct ath12k_dp *dp = dp_pdev->dp;
 	struct ath12k_skb_rxcb *rxcb = ATH12K_SKB_RXCB(msdu);
@@ -1014,49 +1014,75 @@ static void ath12k_dp_rx_h_undecap_raw(struct ath12k_pdev_dp *dp_pdev,
 	if (!rxcb->is_first_msdu ||
 	    !(rxcb->is_first_msdu && rxcb->is_last_msdu)) {
 		WARN_ON_ONCE(1);
-		return;
+		return 0;
 	}
 
+	if (msdu->len <= FCS_LEN)
+		return -EINVAL;
+
 	skb_trim(msdu, msdu->len - FCS_LEN);
 
 	if (!decrypted)
-		return;
+		return 0;
 
 	hdr = (void *)msdu->data;
 
 	/* Tail */
 	if (status->flag & RX_FLAG_IV_STRIPPED) {
-		skb_trim(msdu, msdu->len -
-			 ath12k_dp_rx_crypto_mic_len(dp, enctype));
+		int icv_len = ath12k_dp_rx_crypto_icv_len(dp_pdev, enctype);
+		int mic_len = ath12k_dp_rx_crypto_mic_len(dp, enctype);
 
-		skb_trim(msdu, msdu->len -
-			 ath12k_dp_rx_crypto_icv_len(dp_pdev, enctype));
+		if (msdu->len < mic_len + icv_len)
+			return -EINVAL;
+
+		skb_trim(msdu, msdu->len - (mic_len + icv_len));
 	} else {
 		/* MIC */
-		if (status->flag & RX_FLAG_MIC_STRIPPED)
-			skb_trim(msdu, msdu->len -
-				 ath12k_dp_rx_crypto_mic_len(dp, enctype));
+		if (status->flag & RX_FLAG_MIC_STRIPPED) {
+			int mic_len = ath12k_dp_rx_crypto_mic_len(dp, enctype);
+
+			if (msdu->len < mic_len)
+				return -EINVAL;
+
+			skb_trim(msdu, msdu->len - mic_len);
+		}
 
 		/* ICV */
-		if (status->flag & RX_FLAG_ICV_STRIPPED)
-			skb_trim(msdu, msdu->len -
-				 ath12k_dp_rx_crypto_icv_len(dp_pdev, enctype));
+		if (status->flag & RX_FLAG_ICV_STRIPPED) {
+			int icv_len;
+
+			icv_len = ath12k_dp_rx_crypto_icv_len(dp_pdev,
+							      enctype);
+			if (msdu->len < icv_len)
+				return -EINVAL;
+
+			skb_trim(msdu, msdu->len - icv_len);
+		}
 	}
 
 	/* MMIC */
 	if ((status->flag & RX_FLAG_MMIC_STRIPPED) &&
 	    !ieee80211_has_morefrags(hdr->frame_control) &&
-	    enctype == HAL_ENCRYPT_TYPE_TKIP_MIC)
+	    enctype == HAL_ENCRYPT_TYPE_TKIP_MIC) {
+		if (msdu->len < IEEE80211_CCMP_MIC_LEN)
+			return -EINVAL;
+
 		skb_trim(msdu, msdu->len - IEEE80211_CCMP_MIC_LEN);
+	}
 
 	/* Head */
 	if (status->flag & RX_FLAG_IV_STRIPPED) {
 		hdr_len = ieee80211_hdrlen(hdr->frame_control);
 		crypto_len = ath12k_dp_rx_crypto_param_len(dp_pdev, enctype);
 
+		if (msdu->len < hdr_len + crypto_len)
+			return -EINVAL;
+
 		memmove(msdu->data + crypto_len, msdu->data, hdr_len);
 		skb_pull(msdu, crypto_len);
 	}
+
+	return 0;
 }
 
 static void ath12k_get_dot11_hdr_from_rx_desc(struct ath12k_pdev_dp *dp_pdev,
@@ -1143,11 +1169,11 @@ static void ath12k_dp_rx_h_undecap_eth(struct ath12k_pdev_dp *dp_pdev,
 	ether_addr_copy(ieee80211_get_SA(hdr), sa);
 }
 
-void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu,
-			    enum hal_encrypt_type enctype,
-			    bool decrypted,
-			    struct hal_rx_desc_data *rx_info,
-			    struct ath12k_dp_peer *peer)
+int ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu,
+			   enum hal_encrypt_type enctype,
+			   bool decrypted,
+			   struct hal_rx_desc_data *rx_info,
+			   struct ath12k_dp_peer *peer)
 {
 	enum ath12k_dp_rx_decap_type decap_type = rx_info->decap_type;
 	struct ethhdr *ehdr;
@@ -1156,10 +1182,16 @@ void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu
 	case DP_RX_DECAP_TYPE_NATIVE_WIFI:
 		ath12k_dp_rx_h_undecap_nwifi(dp_pdev, msdu, enctype, rx_info);
 		break;
-	case DP_RX_DECAP_TYPE_RAW:
-		ath12k_dp_rx_h_undecap_raw(dp_pdev, msdu, enctype, rx_info->rx_status,
-					   decrypted);
+	case DP_RX_DECAP_TYPE_RAW: {
+		int err;
+
+		err = ath12k_dp_rx_h_undecap_raw(dp_pdev, msdu, enctype,
+						 rx_info->rx_status,
+						 decrypted);
+		if (err)
+			return err;
 		break;
+	}
 	case DP_RX_DECAP_TYPE_ETHERNET2_DIX:
 		ehdr = (struct ethhdr *)msdu->data;
 
@@ -1201,6 +1233,8 @@ void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu
 		}
 		rx_info->rx_status->flag |= RX_FLAG_8023;
 	}
+
+	return 0;
 }
 EXPORT_SYMBOL(ath12k_dp_rx_h_undecap);
 
diff --git a/drivers/net/wireless/ath/ath12k/dp_rx.h b/drivers/net/wireless/ath/ath12k/dp_rx.h
index a78efa1d9569..5bc5b28670b7 100644
--- a/drivers/net/wireless/ath/ath12k/dp_rx.h
+++ b/drivers/net/wireless/ath/ath12k/dp_rx.h
@@ -197,11 +197,11 @@ void ath12k_dp_extract_rx_desc_data(struct ath12k_hal *hal,
 	hal->ops->extract_rx_desc_data(rx_info, rx_desc, ldesc);
 }
 
-void ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu,
-			    enum hal_encrypt_type enctype,
-			    bool decrypted,
-			    struct hal_rx_desc_data *rx_info,
-			    struct ath12k_dp_peer *peer);
+int ath12k_dp_rx_h_undecap(struct ath12k_pdev_dp *dp_pdev, struct sk_buff *msdu,
+			   enum hal_encrypt_type enctype,
+			   bool decrypted,
+			   struct hal_rx_desc_data *rx_info,
+			   struct ath12k_dp_peer *peer);
 void ath12k_dp_rx_deliver_msdu(struct ath12k_pdev_dp *dp_pdev, struct napi_struct *napi,
 			       struct sk_buff *msdu,
 			       struct hal_rx_desc_data *rx_info);
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 473887ed4bb1..429f826923b2 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -359,6 +359,7 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 	struct ath12k_dp_peer *peer;
 	struct ieee80211_rx_status *rx_status = rx_info->rx_status;
 	u32 err_bitmap = rx_info->err_bitmap;
+	int err;
 
 	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
 			 "dp_rx_h_mpdu called without rcu lock");
@@ -424,8 +425,10 @@ static int ath12k_wifi7_dp_rx_h_mpdu(struct ath12k_pdev_dp *dp_pdev,
 	}
 
 	ath12k_wifi7_dp_rx_h_csum_offload(msdu, rx_info);
-	ath12k_dp_rx_h_undecap(dp_pdev, msdu, enctype, is_decrypted, rx_info,
-			       peer);
+	err = ath12k_dp_rx_h_undecap(dp_pdev, msdu, enctype, is_decrypted,
+				     rx_info, peer);
+	if (err)
+		return err;
 
 	if (!is_decrypted || rx_info->is_mcbc)
 		return 0;
@@ -1059,6 +1062,11 @@ static int ath12k_wifi7_dp_rx_h_verify_tkip_mic(struct ath12k_pdev_dp *dp_pdev,
 
 	key_conf = peer->keys[key_idx];
 
+	if (msdu->len < head_len + tail_len) {
+		dev_kfree_skb_any(msdu);
+		return -EINVAL;
+	}
+
 	data = msdu->data + head_len;
 	data_len = msdu->len - head_len - tail_len;
 	key = &key_conf->key[NL80211_TKIP_DATA_OFFSET_RX_MIC_KEY];
@@ -1086,9 +1094,12 @@ static int ath12k_wifi7_dp_rx_h_verify_tkip_mic(struct ath12k_pdev_dp *dp_pdev,
 	}
 
 	ath12k_dp_rx_h_ppdu(dp_pdev, rx_info);
-	ath12k_dp_rx_h_undecap(dp_pdev, msdu, HAL_ENCRYPT_TYPE_TKIP_MIC, true,
-			       rx_info, NULL);
-	ieee80211_rx(ath12k_pdev_dp_to_hw(dp_pdev), msdu);
+	if (!ath12k_dp_rx_h_undecap(dp_pdev, msdu, HAL_ENCRYPT_TYPE_TKIP_MIC,
+				    true, rx_info, NULL))
+		ieee80211_rx(ath12k_pdev_dp_to_hw(dp_pdev), msdu);
+	else
+		dev_kfree_skb_any(msdu);
+
 	return -EINVAL;
 }
 
@@ -1741,8 +1752,10 @@ static bool ath12k_wifi7_dp_rx_h_tkip_mic_err(struct ath12k_pdev_dp *dp_pdev,
 	rx_info->rx_status->flag |= (RX_FLAG_MMIC_STRIPPED | RX_FLAG_MMIC_ERROR |
 				     RX_FLAG_DECRYPTED);
 
-	ath12k_dp_rx_h_undecap(dp_pdev, msdu, HAL_ENCRYPT_TYPE_TKIP_MIC, false,
-			       rx_info, NULL);
+	if (ath12k_dp_rx_h_undecap(dp_pdev, msdu, HAL_ENCRYPT_TYPE_TKIP_MIC,
+				   false, rx_info, NULL))
+		return true;
+
 	return false;
 }
 

-- 
2.56.1


