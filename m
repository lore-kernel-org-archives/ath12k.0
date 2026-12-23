Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306B9606A68E
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c/1qp5ZD;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZuCxyYRg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8NHFWyEwkFbHq19FYcx8MsZjHkBLB4pOrGTXbJK6Jmw=; b=c/1qp5ZD1ILizv
	xcw9sAMFVdG08hbzRACqUyVWHwfqt471Nu70kOw4Kc3fh+wPkUkK6OEvm45bGtoAnY++5yiGw8/wT
	zO+DdXLBXwOF69SnKUVM1gsqSVliOdMapfexgYDIZNBmPhmY9VKmljdd8m0H3nxLT8aNgG/D4p4py
	ebPHNsiimowdkSRURba3QOq7yZy9jc6HIy5fBdBJ8Gz/AA2S2U+mATYGjw4p7Dmh8SDd8yYrKeJ8y
	lfMl+z7NtLpX9A1Q5GLJ3ZbGElY/0+CQfh2Yje83Dzu7/QjpZ1rm5DhrJTe9ZTf3O1Svf1ndUEGYn
	Nf09tnAY6S4on/EaSm+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRD-0000000DDoX-3GyH;
	Wed, 23 Dec 2026 12:27:23 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR0-0000000DDVt-3nnN
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:19 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c56ac34384bso301740166b.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028829; x=1798633629; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NHFWyEwkFbHq19FYcx8MsZjHkBLB4pOrGTXbJK6Jmw=;
        b=ZuCxyYRg1Hawb/6KbRrTpGu72+Nwy0LcEsmnyxdM1pX0dAZjm5qE9Bvv7KcRZkdxWR
         Q8qZLuwNPzOLsUWMThpKvWar28ijNaT1CGObRHc57k0aLSTWu64A/mEiu6p4Zv/+N6h+
         fdApYncYCm2A285qQNpbri9+7DcG71taF3N7DEjyHr7gbLN4T1DGb6fohqpZsJPJWboy
         i01v6eAE1Ua9HK6r7E80vZE2am92YitGurR9MEDrTd3UyjA6AxnZhVme8EzkQd+1IqzI
         4nsAMMZVt5tpko8hq7g3q8UzVCgRUgy362Hx/3eTmR4JWKlPAnUyTFYbPK5GC1mzdZLn
         V35w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028829; x=1798633629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NHFWyEwkFbHq19FYcx8MsZjHkBLB4pOrGTXbJK6Jmw=;
        b=yK8CSeb5pJQWeoIKJWx3kxpuZUHig3v8OYryN3iCsKfKVFb6OkdJ3D2edDolkIRE/N
         9gjuFqo2V/33BhQhVoJsMOcVbJigkeAbW3E5CMix0RIHkClHZ2Pauf40Qncf2CC+Omfy
         YxphVGfdp/PoTkCfXt21yyUwQ43TuAfRNx9Opma61+2yuoUK+MBS6hYW0mlX1JEy63rX
         VeJWFxPap3xtlKvXI897O1gpF36Zpwlr32M63wiZLOVjl/TTDKr5+9wXsb8sQxvV4hVO
         y5Qk2pb/+DZ3LZkgs+2RniZ09UBZm/wrxNeyw6sW4vIDm7C/6Uum8XBOqDrPGOnJRqeq
         DjcQ==
X-Forwarded-Encrypted: i=1; AL+hErHPTLFzXf7VYgONgY3VwUVQ2YcA1eYP84ryjQgCEO+zu9PT/CYK4hceI/IlWqRuZ2ESrvNoC1E=@lists.infradead.org
X-Gm-Message-State: AB4q+uF8ZDRaBKJPyNpIY5sEEzcId2m4ll4goH8JoIyVfo8kzBiFGwdN
	ccYGe8cbuL8+wwkUhYrAdPIyiNECB/H05FaZQ1ceGipBhuj6IsOCKpZhEO2u7pwWCg==
X-Gm-Gg: AZFdTZd4yM24lEbB1qdX3Lsv5ixQTEGGnQdqvI1KjGaFZoKJd89TRKMXWIIv5l4H9G/
	7SCOlWJvsbGE2Uw99SjyN1C0XQ0xNXKMieNr6ujfIgC3m9xJI+pylLJS2WykYJrc7BSvnKdmHV9
	j9FQdqYUB0IZVaUD3PDS9YtdQHjWt2ifZ+eAx/VOG7CAFmbBaLQ4wEGVmB1r8rmDJaeK5NB+GNZ
	qAC5SJx48f/5pgMbcSNMn30JWnt05vkJ2Jpe+fhfsRECnkbsQo6owmZqEL/AW4LvmXQb5y9PRZh
	doaQMK+O3+Dy1L049Do9jfZDNlzThiyLeNl+H3jqVpWmA9aTWwvQuTIpXpEpxS934q64c7rj7VQ
	tYYaI09Cpu8CqMx3Ge0B9wphffjXn0jyzCgKHqNXvLmvpgQ39+4u/IYScguBPseA3c2le9PFJzi
	SudK8Pdcsehdb8vuzE0FdlBiH48yGC1qzY9/74rOaHF44c/umcje9jcYA2mRvzxzFG7M8m86S9w
	XdU9Bk/4zGdUfFqfqXDsxDJMYtJ+EDBe+0lGhkRa9jIOlbKtdgr0oBlQVzgdQ+bZZmKLyaWyNLC
	A8vwwQbVPObA7phPWQLSPNabu2gLkuyqa3zDa2819XGcaElOPHkuDDcEti0G9nFKU+waUAFXQK+
	RG5QWZWwz7bOzorckxZB05Q8+QqH6FXa6tvoVv6xoRUWcLXYXlU5ViBzNehgHk07n6s61KWKKAi
	nAmB2rPpPAlcTSioWQogQcrXkRYjm+9G5wY67sZ7Vp5xDPKsVnWQi9QNCdtmqvLkRORODLlKEBX
	jXNn1guO6SZsVqrJoHLsupewoVhczTX/eWCrcbo8JFwlCLbBwO9IaBSEJHsIveNPqQSZxq3Vh7N
	11FhUY+/GqLqCDEG1p2BTSMbgpntKlrwJSi2M/R25XInv+66zj7YuwDl
X-Received: by 2002:a17:907:3e9a:b0:c52:53ea:2383 with SMTP id a640c23a62f3a-c59ea9300femr383111266b.42.1798028829108;
        Wed, 23 Dec 2026 04:27:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:08 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 04/12] wifi: ath12k: fix use-after-free of the HTT stats request
Date: Wed, 23 Dec 2026 13:26:54 +0100
Message-ID: <476f016b49d6f101ce71b5b609430859fac9a800.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042711_038156_2BA12C0B 
X-CRM114-Status: GOOD (  18.45  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ath12k_debugfs_htt_ext_stats_handler() loads debug.htt_stats.stats_req
and writes the statistics to it without a lock. When the firmware
answers just as ath12k_debugfs_htt_stats_req() gives up after three
seconds, ath12k_open_htt_stats() frees the request on another CPU while
the handler still writes to it. If the handler has already marked the
request as done, the open succeeds and userspace can read and release
the buffer while it is being filled.

Hold data_lock from the lookup of the request until its last use, and
publish the request only while its answer is awaited. An open file no
longer owns the pointer, so reading the statistics twice at the same
time does not fail with -EAGAIN any more.

Fixes: adf6df963c03 ("wifi: ath12k: Add support to parse requested stats_type")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 .../wireless/ath/ath12k/debugfs_htt_stats.c   | 75 +++++++++----------
 1 file changed, 35 insertions(+), 40 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
index 727f43f7614bf..0714e444302d1 100644
--- a/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath12k/debugfs_htt_stats.c
@@ -6112,7 +6112,6 @@ void ath12k_debugfs_htt_ext_stats_handler(struct ath12k_base *ab,
 	u32 len, pdev_id, stats_info;
 	u64 cookie;
 	int ret;
-	bool send_completion = false;
 
 	msg = (struct ath12k_htt_extd_stats_msg *)skb->data;
 	cookie = le64_to_cpu(msg->cookie);
@@ -6131,33 +6130,32 @@ void ath12k_debugfs_htt_ext_stats_handler(struct ath12k_base *ab,
 		goto exit;
 	}
 
-	stats_req = ar->debug.htt_stats.stats_req;
-	if (!stats_req)
-		goto exit;
-
-	spin_lock_bh(&ar->data_lock);
-
 	stats_info = le32_to_cpu(msg->info1);
-	stats_req->done = u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_DONE);
-	if (stats_req->done)
-		send_completion = true;
-
-	spin_unlock_bh(&ar->data_lock);
-
 	len = u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_LENGTH);
 	if (struct_size(msg, data, len) > skb->len) {
 		ath12k_warn(ab, "invalid length %d for HTT stats", len);
 		goto exit;
 	}
 
+	spin_lock_bh(&ar->data_lock);
+
+	stats_req = ar->debug.htt_stats.stats_req;
+	if (!stats_req)
+		goto unlock;
+
 	ret = ath12k_dp_htt_tlv_iter(ab, msg->data, len,
 				     ath12k_dbg_htt_ext_stats_parse,
 				     stats_req);
 	if (ret)
 		ath12k_warn(ab, "Failed to parse tlv %d\n", ret);
 
-	if (send_completion)
+	if (u32_get_bits(stats_info, ATH12K_HTT_T2H_EXT_STATS_INFO1_DONE)) {
+		stats_req->done = true;
 		complete(&stats_req->htt_stats_rcvd);
+	}
+
+unlock:
+	spin_unlock_bh(&ar->data_lock);
 exit:
 	rcu_read_unlock();
 }
@@ -6230,13 +6228,14 @@ static const struct file_operations fops_htt_stats_type = {
 	.llseek = default_llseek,
 };
 
-static int ath12k_debugfs_htt_stats_req(struct ath12k *ar)
+static int ath12k_debugfs_htt_stats_req(struct ath12k *ar,
+					struct debug_htt_stats_req *stats_req)
 {
-	struct debug_htt_stats_req *stats_req = ar->debug.htt_stats.stats_req;
 	enum ath12k_dbg_htt_ext_stats_type type = stats_req->type;
 	u64 cookie;
 	int ret, pdev_id;
 	struct htt_ext_stats_cfg_params cfg_params = {};
+	bool done;
 
 	lockdep_assert_wiphy(ath12k_ar_to_hw(ar)->wiphy);
 
@@ -6257,20 +6256,28 @@ static int ath12k_debugfs_htt_stats_req(struct ath12k *ar)
 		cfg_params.cfg3 = stats_req->cfg_param[3];
 	}
 
+	spin_lock_bh(&ar->data_lock);
+	ar->debug.htt_stats.stats_req = stats_req;
+	spin_unlock_bh(&ar->data_lock);
+
 	ret = ath12k_dp_tx_htt_h2t_ext_stats_req(ar, type, &cfg_params, cookie);
-	if (ret) {
+	if (ret)
 		ath12k_warn(ar->ab, "failed to send htt stats request: %d\n", ret);
+	else
+		wait_for_completion_timeout(&stats_req->htt_stats_rcvd, 3 * HZ);
+
+	/* The caller frees the request, it must not be found any more */
+	spin_lock_bh(&ar->data_lock);
+	ar->debug.htt_stats.stats_req = NULL;
+	done = stats_req->done;
+	spin_unlock_bh(&ar->data_lock);
+
+	if (ret)
 		return ret;
-	}
-	if (!wait_for_completion_timeout(&stats_req->htt_stats_rcvd, 3 * HZ)) {
-		spin_lock_bh(&ar->data_lock);
-		if (!stats_req->done) {
-			stats_req->done = true;
-			spin_unlock_bh(&ar->data_lock);
-			ath12k_warn(ar->ab, "stats request timed out\n");
-			return -ETIMEDOUT;
-		}
-		spin_unlock_bh(&ar->data_lock);
+
+	if (!done) {
+		ath12k_warn(ar->ab, "stats request timed out\n");
+		return -ETIMEDOUT;
 	}
 
 	return 0;
@@ -6295,18 +6302,12 @@ static int ath12k_open_htt_stats(struct inode *inode,
 		goto err_unlock;
 	}
 
-	if (ar->debug.htt_stats.stats_req) {
-		ret = -EAGAIN;
-		goto err_unlock;
-	}
-
 	stats_req = kzalloc(sizeof(*stats_req) + ATH12K_HTT_STATS_BUF_SIZE, GFP_KERNEL);
 	if (!stats_req) {
 		ret = -ENOMEM;
 		goto err_unlock;
 	}
 
-	ar->debug.htt_stats.stats_req = stats_req;
 	stats_req->type = type;
 	stats_req->cfg_param[0] = ar->debug.htt_stats.cfg_param[0];
 	stats_req->cfg_param[1] = ar->debug.htt_stats.cfg_param[1];
@@ -6317,7 +6318,7 @@ static int ath12k_open_htt_stats(struct inode *inode,
 					!!stats_req->cfg_param[2] ||
 					!!stats_req->cfg_param[3];
 
-	ret = ath12k_debugfs_htt_stats_req(ar);
+	ret = ath12k_debugfs_htt_stats_req(ar, stats_req);
 	if (ret < 0)
 		goto out;
 
@@ -6328,7 +6329,6 @@ static int ath12k_open_htt_stats(struct inode *inode,
 	return 0;
 out:
 	kfree(stats_req);
-	ar->debug.htt_stats.stats_req = NULL;
 err_unlock:
 	wiphy_unlock(ath12k_ar_to_hw(ar)->wiphy);
 
@@ -6338,12 +6338,7 @@ static int ath12k_open_htt_stats(struct inode *inode,
 static int ath12k_release_htt_stats(struct inode *inode,
 				    struct file *file)
 {
-	struct ath12k *ar = inode->i_private;
-
-	wiphy_lock(ath12k_ar_to_hw(ar)->wiphy);
 	kfree(file->private_data);
-	ar->debug.htt_stats.stats_req = NULL;
-	wiphy_unlock(ath12k_ar_to_hw(ar)->wiphy);
 
 	return 0;
 }
-- 
2.53.0


