Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8A5606A33F
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kXdSvOZF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=oQNRSnb1;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=RCWmMT9M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VFAjaxq8Ped1bRDqMko264HqZsn45Cn36rnCZShTkcg=; b=kXdSvOZFT7MBNA
	pt8E7HcuxHgQRVpXP725ume5sm4lDdH+GpOR1Vsb+XM5vA6Vw/Nyiv3KhhnTK19ahU1h1xFjiepsa
	M5qfzFW8cam0hKyP2OabcUJli+N1oAavYS09JBdRv5RJW5zOy46V52W+9WQmCv3F5Iy1ale4nnyfd
	n07FIYV25sUKmMTluR+VgZdxQGOxGOh2F742/NaJsi6m+ompN2z6e8Am+py7VojyTJQXbgnh+fQDa
	aVWGlfNOtGm2s4YfUiv9hbhBqBahRVdVMesnv7dprl2Gj3NoDrttim9lBCQSuxETwnp/RXVtoRd09
	loR+5f/fU+qofTyHFebw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLML-0000000DB7a-3MAU;
	Wed, 23 Dec 2026 12:22:21 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLMG-0000000DAnS-0JGz
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:22:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=VFAjaxq8Ped1bRDqMko264HqZsn45Cn36rnCZShTkcg=; b=oQNRSnb1LOvN5HQ/Edjqbdv5Vd
	Xgnaf9XoaILMo8AefDjUku8ppNwHHN9iTSSt5zDAa4/FmvCenNVvvGzocNYhUTqKrBcqspG3g0pRq
	pdf1FcBMmq6hQm9Q3JRMWbS2oMjTOQ43G+aTvNF9kfWs+UbuCC1EAbZO7Bf5vTBrEyG1fd9L1vQa8
	dlByJOhnLfzRvOR3WZLocjALSLcDQJw09D+6I1+aZvopeFXPLM44ux0eydxg/gf8V3YZ0699+rvF9
	2XONNu8SpKb/L2sKTfxVxIQVT7CHodN6mcj9Ai4OMyISENQeCz2g3abq9z1DaMVxqEfvGj3i1AYyz
	AOxiyd4w==;
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM1-000000088bg-0oSh
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:22:14 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c55ca0025c1so294328966b.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028519; x=1798633319; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFAjaxq8Ped1bRDqMko264HqZsn45Cn36rnCZShTkcg=;
        b=RCWmMT9M//fa1Nz/nrWUmEptqWlZkks2TmFG9F6UJibyZaNUa1S1daHKNWWODICi4G
         N/SiP+nIgJNV8X1qeD8CF60ciiWRIzNyQ6k5kP+PUw3ivzYXyDzAXK/jYqwNP8d2yw83
         QrmH4dEoNX+tzl24V6itbgpd4Z7ZOfLg6hq+ECekBXIEN6LOEE+yz5xyNvWESYjVmVhZ
         meuQDsnZK72nEB2m/vlxOuWbdmJtzLAeQZrgbHUcjICDXKhTbbXkvsZzSVtNLhpbPdbS
         kiBxMMJeuXjZqVyrgq4BoyLsHh13H17RcMFqwZnt1ExYyvzRASDCDarhdPdBzBSMIN3R
         Zpng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028519; x=1798633319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFAjaxq8Ped1bRDqMko264HqZsn45Cn36rnCZShTkcg=;
        b=FP/Ex9RLouyAb9id3Cetq9ZmFUUV6hMACWpAMVOGDyWACeb0gySw+LpULYcVd40FIc
         NcmITxJe3xezSiTCpmYOFWJNGjso5BFf+uSTiCPBP8sdnPupP9tVfbPCXwemz36SmJX6
         5Y5pEe0xx4wamrpxXRAZytY06Nl6ozHAJ4PJM8iV9s2KCXj60BsEFA41gJjvnt9/+Z7O
         kygGN1LU7lhpKsIR/Y3apw9pPh3k5V2RTtoRJYfCWZJ+97uG/5YVGjRRy/bVlQmSmBm2
         TQ9wKiT/Dot0kh1RK9fR+dWlcg3PR/dNkhgFklLbo+q/PvFSXql4/16NVD1UzGKaANEC
         Q4xA==
X-Forwarded-Encrypted: i=1; AL+hErETGxjq6Fm0ZqM9F9KhZ7aIW5NvOsQHe/gTsa3Cz1FDsDqCMK0LFBNE1VNcQE56lMho2NH/r1s=@lists.infradead.org
X-Gm-Message-State: AB4q+uFYcZ8+fOaxbGlMHhIfTuj4mj0t2AxmYbkqUbMwf5dj3oXe27Br
	6nPX7XgEcBD9P5kRZoQrr01rZ+grVUcd810E8PoWfxfCN0/ljevIZWueYIw0cTZC3A==
X-Gm-Gg: AZFdTZfghiv6myHlp/tEZiUcz+ph4lHQ8AId5F+TJaL/q9MB49aZ5eCfshioV7EeWyj
	61nCr2RPC5HAgP6GCgzn5XnTOfBIA2GF9LvmNfg1wIgM515leMXvWmsWgEFx59T/RXfysIh2QpN
	dW3kzRoAeI+uvNe1wjBviWoNxz5CFysfe72o6npwoQV0sfi6SJkozXklcunE6ueaqLPWxKQPOMc
	sdloiv8LknjO0gbBml1jrluG/O1lgdupyCKmJIrmeg0+35a8YO/wecrTU8V45X6Kk6F7D4/HFYV
	vz27762zD88ymF+l7gKkPCaYCT4hRHTwnFKBA5CyhsMqc5OIDAKOUkyN/Jwvy3ot9O4fAFpMjX3
	Whp60GfJGlXWusVYAlwQ1LU0PKBKfPd29iCQEeA0Ur8Xx8pbQG3RC+VhaHXYbpwYLGbBOd+KKOc
	ybQzwXgVIyrX6DA8U+zJSx8t+BHQLaSttxBg7k0wQSisN8rhMZgT06QpWzA2byvitatSJc3OSfC
	Z1A+ggN24KIsjNSEpbF2gjoZIhJzFbpWYoO+gEpeZ62K+N9co1M1P+BPFiNJ1blKAb1ogj+Gzgh
	5cuN7HYDa9rroi5xHywvQNKsaDnWZG3nd96h1ihIherzRvFAj3QMHqcnWqA2FjvSxBmf+DsMemY
	qe7rvhm5Fp7LRfL6qau+AJdw1J3dEuVyKGX32krpQMUd1ozsNMnwk9KeR2ShbmgPATzuX9jwhQE
	KwWShf9SZ/lsNkwVJPy3JDwDu4HoyRbyO+lcnYqOjclT8g2yCy44CUBhAzNEKc8+dVoJON9QFt3
	Xwgk0FyhuMnZFi89bNI5/l550v+0gfKwLGrPzumP8w6vY1WuVMFuAT2NDqwwGTRJ+NsKHO5jiqw
	qVGk4SIonW/YsU+fm5QruhkXwvzbT8SkAw==
X-Received: by 2002:a17:907:3f8d:b0:c4c:eb16:4014 with SMTP id a640c23a62f3a-c59ea5e3064mr361687766b.1.1798028519173;
        Wed, 23 Dec 2026 04:21:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Dinesh Karthikeyan <quic_dinek@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Roopni Devanathan <quic_rdevanat@quicinc.com>,
	Sidhanta Sahu <quic_sidhanta@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Goran Sustek <gsustek@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 03/12] wifi: ath11k: fix use-after-free of the HTT stats request
Date: Wed, 23 Dec 2026 13:21:43 +0100
Message-ID: <1083d6fcf68b066938b6e20f9b5bc89dbdc6919c.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122201_258304_7AC6D0FF 
X-CRM114-Status: GOOD (  17.70  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath11k_debugfs_htt_ext_stats_handler() loads debug.htt_stats.stats_req
and writes the statistics to it without a lock. When the firmware
answers just as ath11k_debugfs_htt_stats_req() gives up after three
seconds, the reader of htt_stats or htt_peer_stats frees the request on
another CPU while the handler still writes to it.

Hold htt_stats.lock from the lookup of the request until its last use,
and publish the request only while its answer is awaited. An open file
no longer owns the pointer, so reading the statistics twice at the same
time does not fail with -EAGAIN any more.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../wireless/ath/ath11k/debugfs_htt_stats.c   | 70 +++++++++----------
 .../wireless/ath/ath11k/debugfs_htt_stats.h   |  6 +-
 drivers/net/wireless/ath/ath11k/debugfs_sta.c | 11 +--
 3 files changed, 38 insertions(+), 49 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 26a7fde8da8d0..018902d7cafcc 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4558,7 +4558,6 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 	u32 len;
 	u64 cookie;
 	int ret;
-	bool send_completion = false;
 	u8 pdev_id;
 
 	msg = (struct ath11k_htt_extd_stats_msg *)skb->data;
@@ -4585,17 +4584,11 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 		return;
 	}
 
-	stats_req = ar->debug.htt_stats.stats_req;
-	if (!stats_req)
-		return;
-
 	spin_lock_bh(&ar->debug.htt_stats.lock);
 
-	stats_req->done = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_DONE, msg->info1);
-	if (stats_req->done)
-		send_completion = true;
-
-	spin_unlock_bh(&ar->debug.htt_stats.lock);
+	stats_req = ar->debug.htt_stats.stats_req;
+	if (!stats_req)
+		goto unlock;
 
 	ret = ath11k_dp_htt_tlv_iter(ab, msg->data, len,
 				     ath11k_dbg_htt_ext_stats_parse,
@@ -4603,8 +4596,13 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 	if (ret)
 		ath11k_warn(ab, "Failed to parse tlv %d\n", ret);
 
-	if (send_completion)
+	if (FIELD_GET(HTT_T2H_EXT_STATS_INFO1_DONE, msg->info1)) {
+		stats_req->done = true;
 		complete(&stats_req->cmpln);
+	}
+
+unlock:
+	spin_unlock_bh(&ar->debug.htt_stats.lock);
 }
 
 static ssize_t ath11k_read_htt_stats_type(struct file *file,
@@ -4712,13 +4710,16 @@ static int ath11k_prep_htt_stats_cfg_params(struct ath11k *ar, u8 type,
 	return 0;
 }
 
-int ath11k_debugfs_htt_stats_req(struct ath11k *ar)
+int ath11k_debugfs_htt_stats_req(struct ath11k *ar,
+				 struct debug_htt_stats_req *stats_req)
 {
-	struct debug_htt_stats_req *stats_req = ar->debug.htt_stats.stats_req;
 	u8 type = stats_req->type;
 	u64 cookie = 0;
 	int ret, pdev_id = ar->pdev->pdev_id;
 	struct htt_ext_stats_cfg_params cfg_params = {};
+	bool done;
+
+	lockdep_assert_held(&ar->conf_mutex);
 
 	init_completion(&stats_req->cmpln);
 
@@ -4735,21 +4736,28 @@ int ath11k_debugfs_htt_stats_req(struct ath11k *ar)
 		return ret;
 	}
 
+	spin_lock_bh(&ar->debug.htt_stats.lock);
+	ar->debug.htt_stats.stats_req = stats_req;
+	spin_unlock_bh(&ar->debug.htt_stats.lock);
+
 	ret = ath11k_dp_tx_htt_h2t_ext_stats_req(ar, type, &cfg_params, cookie);
-	if (ret) {
+	if (ret)
 		ath11k_warn(ar->ab, "failed to send htt stats request: %d\n", ret);
+	else
+		wait_for_completion_timeout(&stats_req->cmpln, 3 * HZ);
+
+	/* The caller frees the request, it must not be found any more */
+	spin_lock_bh(&ar->debug.htt_stats.lock);
+	ar->debug.htt_stats.stats_req = NULL;
+	done = stats_req->done;
+	spin_unlock_bh(&ar->debug.htt_stats.lock);
+
+	if (ret)
 		return ret;
-	}
 
-	while (!wait_for_completion_timeout(&stats_req->cmpln, 3 * HZ)) {
-		spin_lock_bh(&ar->debug.htt_stats.lock);
-		if (!stats_req->done) {
-			stats_req->done = true;
-			spin_unlock_bh(&ar->debug.htt_stats.lock);
-			ath11k_warn(ar->ab, "stats request timed out\n");
-			return -ETIMEDOUT;
-		}
-		spin_unlock_bh(&ar->debug.htt_stats.lock);
+	if (!done) {
+		ath11k_warn(ar->ab, "stats request timed out\n");
+		return -ETIMEDOUT;
 	}
 
 	return 0;
@@ -4774,21 +4782,15 @@ static int ath11k_open_htt_stats(struct inode *inode, struct file *file)
 		goto err_unlock;
 	}
 
-	if (ar->debug.htt_stats.stats_req) {
-		ret = -EAGAIN;
-		goto err_unlock;
-	}
-
 	stats_req = vzalloc(sizeof(*stats_req) + ATH11K_HTT_STATS_BUF_SIZE);
 	if (!stats_req) {
 		ret = -ENOMEM;
 		goto err_unlock;
 	}
 
-	ar->debug.htt_stats.stats_req = stats_req;
 	stats_req->type = type;
 
-	ret = ath11k_debugfs_htt_stats_req(ar);
+	ret = ath11k_debugfs_htt_stats_req(ar, stats_req);
 	if (ret < 0)
 		goto out;
 
@@ -4799,7 +4801,6 @@ static int ath11k_open_htt_stats(struct inode *inode, struct file *file)
 	return 0;
 out:
 	vfree(stats_req);
-	ar->debug.htt_stats.stats_req = NULL;
 err_unlock:
 	mutex_unlock(&ar->conf_mutex);
 
@@ -4808,12 +4809,7 @@ static int ath11k_open_htt_stats(struct inode *inode, struct file *file)
 
 static int ath11k_release_htt_stats(struct inode *inode, struct file *file)
 {
-	struct ath11k *ar = inode->i_private;
-
-	mutex_lock(&ar->conf_mutex);
 	vfree(file->private_data);
-	ar->debug.htt_stats.stats_req = NULL;
-	mutex_unlock(&ar->conf_mutex);
 
 	return 0;
 }
diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.h b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.h
index 856aa74ba3658..ee507b66262d7 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.h
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.h
@@ -2022,7 +2022,8 @@ struct htt_peer_ctrl_path_txrx_stats_tlv {
 void ath11k_debugfs_htt_stats_init(struct ath11k *ar);
 void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 					  struct sk_buff *skb);
-int ath11k_debugfs_htt_stats_req(struct ath11k *ar);
+int ath11k_debugfs_htt_stats_req(struct ath11k *ar,
+				 struct debug_htt_stats_req *stats_req);
 
 #else /* CONFIG_ATH11K_DEBUGFS */
 
@@ -2035,7 +2036,8 @@ static inline void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 {
 }
 
-static inline int ath11k_debugfs_htt_stats_req(struct ath11k *ar)
+static inline int ath11k_debugfs_htt_stats_req(struct ath11k *ar,
+					       struct debug_htt_stats_req *stats_req)
 {
 	return 0;
 }
diff --git a/drivers/net/wireless/ath/ath11k/debugfs_sta.c b/drivers/net/wireless/ath/ath11k/debugfs_sta.c
index 621a8a8df4b86..603f690cfc561 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_sta.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_sta.c
@@ -491,10 +491,9 @@ ath11k_dbg_sta_open_htt_peer_stats(struct inode *inode, struct file *file)
 		return -ENOMEM;
 
 	mutex_lock(&ar->conf_mutex);
-	ar->debug.htt_stats.stats_req = stats_req;
 	stats_req->type = type;
 	memcpy(stats_req->peer_addr, sta->addr, ETH_ALEN);
-	ret = ath11k_debugfs_htt_stats_req(ar);
+	ret = ath11k_debugfs_htt_stats_req(ar, stats_req);
 	mutex_unlock(&ar->conf_mutex);
 	if (ret < 0)
 		goto out;
@@ -503,21 +502,13 @@ ath11k_dbg_sta_open_htt_peer_stats(struct inode *inode, struct file *file)
 	return 0;
 out:
 	vfree(stats_req);
-	ar->debug.htt_stats.stats_req = NULL;
 	return ret;
 }
 
 static int
 ath11k_dbg_sta_release_htt_peer_stats(struct inode *inode, struct file *file)
 {
-	struct ieee80211_sta *sta = inode->i_private;
-	struct ath11k_sta *arsta = ath11k_sta_to_arsta(sta);
-	struct ath11k *ar = arsta->arvif->ar;
-
-	mutex_lock(&ar->conf_mutex);
 	vfree(file->private_data);
-	ar->debug.htt_stats.stats_req = NULL;
-	mutex_unlock(&ar->conf_mutex);
 
 	return 0;
 }
-- 
2.53.0


