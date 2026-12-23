Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D079606A31A
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oaIBwsZl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=N8O9rw/m;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ja2YARMq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=; b=oaIBwsZl4KuFqb
	ufBgIeXsaYbQOqG2ccxiGrAkiJ2MyXGTTzg3YVv9sAlE0Ju96dpYmJet7dBlq8tC2RX7vy8EciFHu
	3McLx/niiov9YhE97tlBXckF6edGHUOhidhhOzIalO+eBJsH9Y4jUEVC8rda0weAtFZl6RaNEzF30
	EtKcLH+yFDyJqrS+fAhaTcWkfH4/DCV/8SixLXA/12fEK4vPedgwOCj5tDRyIPLUxr1RyPiKkpxyN
	rRMwNrquPlqiKg65jIyTYGrry6wVf67nZGl1AYZ68sSPQ9kz1uMYBN8pSFAefIjWHPDKpJlWLva6c
	u0C1goqCKbqWTwQM348g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLqD-0000000DO6m-1EGu;
	Wed, 23 Dec 2026 12:53:13 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLqC-0000000DO5x-0D7G
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:53:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=; b=N8O9rw/mtu+cr4lEMOFXaGj4Gv
	1Lbg6erwiv6eKJoQ011hwOPnqW0ddiBmElWfsPsB1V53hAo+cRJu/mo7xYStXDHVOOPIa24cOT+Nw
	xJQf9vARJIcbf0yyRk+G3W7gWCqHB82lxlTfCfkI3qvwOjF0okHZ5RL/khjD8Iz0hLAMUTtQX6Hne
	z29hXP2PF4S9FyMojAruvc3ScD9pnPjcKW2FOZsNhYyvn7hvzB+aL75KOL8P+AIuzxuYhwwTIRmBV
	evoGG743iTwBwzSIGOrZdcCwZnpS/NPjq7+AxrdO5IYczM5oJ7CsfHPj+YaGCLZNadQcs/3M4TO5I
	MvRoNLtw==;
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLq6-0000000CF6f-1OGh
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:53:08 +0000
Received: by mail-lf1-x136.google.com with SMTP id 2adb3069b0e04-5c5a49171e3so1315721e87.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798030384; x=1798635184; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
        b=ja2YARMqDc8Fq/tjXxfc+Wu0Brrd2q+Dg9xEknDsAb5+OQHVLeOotRf6HPu5usSsOy
         K9XR9cwOgwJGXsdzzePKTl5Sh4+o8PjNWDyxX3mPKHCYdhmL90pZYOCNybzz3lv3MjD1
         RVVn//Ev44OBYjAPdH5qyO58+rjjzDmWy12y0/fdU4Nu8+9vtBgvQ57x9H8/jNCuaejY
         sH1UOUP/KwFsxpq6z0G7ZcurI+D3oEuVSR9s5eqgRjXZIp1/aPOqXEKz2S7WPDepP13g
         VjYwYZTqpy030ZP/ZWRfQQs+urjgtfi4FsDYjvW+qbvs72Rcil4xnS/LVT0TDon4TWbg
         geaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030384; x=1798635184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qr0GajkUO5q/G6zMmjmXXMpNaUcaDfsLv+OgbrQReWk=;
        b=zKZrC8Hj+QSHhivKxgwGdpeok2LPUwCXmtWYy2WG2zRApN9qoZfJPjdpL6lALUStic
         u3VAgg2U4/D58lKzaaa+c2PZ0CLF6EZRAkVVzv1p7gOhKhGrUNXIQd3PO49VmyX7HMab
         N9Lbs2si3Ou1hSU6VFQhHEmv01Ae6gFDmNL+F7jfLTBQrmYLer0d0/15qsdsjbGC8CHY
         8j0fHPy+h73ZhgqvW/MmZ4rYIztZSMd/z8/cRpgjf2Qbm4fM796DEQB3brRPiPg3S4JZ
         axBh5JW1nAxd6LQCKy7q6LKYpaX/IuooCsiA0txGXfvRFvWnanzr3dntxzLSQuDAuuRx
         nEDQ==
X-Forwarded-Encrypted: i=1; AL+hErGOGLfH/CY4sPs37J0fwG+SGkAzPtXdT5/iRgtbFtYy7bhK40JLYZgjP2Vf59TSO6nxl3rrKsE=@lists.infradead.org
X-Gm-Message-State: AB4q+uH6s2ol4KLCMJq1p/b5qma/84X53Xa8gf8Xz/3AbAYRsnHaGDF2
	Q1U6EItwKQlcgqOqYVgDKNYqoA6bbfqz5tN0u8p8lMZCV7PpWkJgNaBdRQtDO0UR9VA1t632wJ+
	xmmSmvdAR
X-Gm-Gg: AZFdTZdv9Ero+NhKG8ZAZWpj/0O7ee917EyPknhXE+OIn+/0uAfBBswvlM6uJNL+gO4
	DWHZwTHXKK+YKMZ7eG9oag4RyFoa0THKzUm/auNwDq+TZjaUz+qMSMP4YO+sNYD0HMv2b8tZ66C
	UzDJ5ZbXwbNvRPYZ+cIIDrbdvCK2oAPTMzqe9tFd0sjYvRkeT13nVCKO32gEK7eszcUKDLxKicF
	0ut8Sl1necKfGBp4Im7hAsCS84Yv3KWzqShIhyy4hwkeoIw2ZpjmcoEeWCaWrDOXyCYIyDf5mxf
	OCKfZ/smfoYBzpMOm/+lQ5noMCN+GDVwnfK7UPuXRXjtS+R9vyKDuXsrpoy8QYARgf2IQ1/P9XA
	0uliTrIlTJ/oj5RES9OXbCQfu4B/KFXYYc7vpKPYLctVlP1GaxiisRmxOm7uRWSc1tQ9Ec0y1gw
	zHK5o3CHqSaofAMKllYDGrZcmTnxLf8bP8tQkRv5dVrtgHdnsP9X0pDOICbh9o5zjYPKiDFPvn8
	D0ANTtyuOV+qMQUqgONf0G9pR4Hkr3thLjHxk2BpT/K8mBlOO5NvRTO2hPJckwHVCVExIeaPdW/
	Z5X2uQhZvpH62Ghd5lW3xQKAcMQIxLGTf/SIsvYVr/E5WAGxlJwIYoEm3VSR2XniZtpDXzZxqQb
	0Bkeuf+Aszvkh8Kkx772v1JTV01cixL9e6PrVBRhiFVRQVRs5/BASK/v/6AloIOv3R7l5FpaC0X
	yWuAKWnUX2BTs94MM6xnUVgYWG8cmFo2/hN1JjUJ09KOYGIddmTVIpGtpqyenIBjEvoO5vtx/9I
	n6zwwXU+JbvL/LRh7zg8epuDin4SUdOF3bDw8lDREI5OmKb8oxBLx3HSkEc4i4PReodRD5Foats
	jLxV0cAswp/JWnsHa2i3078JX47t7kBQmQA=
X-Received: by 2002:a17:907:60d2:b0:c59:a638:7767 with SMTP id a640c23a62f3a-c59ea8114femr344842166b.21.1798028516951;
        Wed, 23 Dec 2026 04:21:56 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:56 -0800 (PST)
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
Subject: [PATCH ath-next 01/12] wifi: ath11k: check the payload length of HTT statistics messages
Date: Wed, 23 Dec 2026 13:21:41 +0100
Message-ID: <3de3404986ca10a3634fd6363bf04fbb8f5ff92d.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_125306_931286_3B1F946B 
X-CRM114-Status: GOOD (  14.04  )
X-Spam-Score: -0.2 (/)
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

ath11k_htt_pull_ppdu_stats() and ath11k_debugfs_htt_ext_stats_handler()
take the length of the TLVs from the header of the message and parse as
many bytes. Nothing compares it with the size of the message, so a wrong
length from the firmware makes them read past the end of the skb.

Drop such a message. The PPDU statistics need room for four bytes more
than the message has: for a control frame, such as a block ack request,
the firmware of the IPQ8074 counts the header of the TLV twice. The frame
itself is complete.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 8 +++++++-
 drivers/net/wireless/ath/ath11k/dp_rx.c             | 7 +++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 731f3ca867111..26a7fde8da8d0 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4578,6 +4578,13 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 		return;
 	}
 
+	len = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_LENGTH, msg->info1);
+	if (struct_size(msg, data, len) > skb->len) {
+		ath11k_warn(ab, "invalid length %u for HTT stats in a message of %u bytes\n",
+			    len, skb->len);
+		return;
+	}
+
 	stats_req = ar->debug.htt_stats.stats_req;
 	if (!stats_req)
 		return;
@@ -4590,7 +4597,6 @@ void ath11k_debugfs_htt_ext_stats_handler(struct ath11k_base *ab,
 
 	spin_unlock_bh(&ar->debug.htt_stats.lock);
 
-	len = FIELD_GET(HTT_T2H_EXT_STATS_INFO1_LENGTH, msg->info1);
 	ret = ath11k_dp_htt_tlv_iter(ab, msg->data, len,
 				     ath11k_dbg_htt_ext_stats_parse,
 				     stats_req);
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..17623496d968e 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1568,6 +1568,13 @@ static int ath11k_htt_pull_ppdu_stats(struct ath11k_base *ab,
 
 	msg = (struct ath11k_htt_ppdu_stats_msg *)skb->data;
 	len = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PAYLOAD_SIZE, msg->info);
+	/* The firmware counts the header of a TLV with a control frame twice */
+	if (struct_size(msg, data, len) > skb->len + sizeof(struct htt_tlv)) {
+		ath11k_warn(ab, "invalid length %u for HTT PPDU stats in a message of %u bytes\n",
+			    len, skb->len);
+		return -EINVAL;
+	}
+
 	pdev_id = FIELD_GET(HTT_T2H_PPDU_STATS_INFO_PDEV_ID, msg->info);
 	ppdu_id = msg->ppdu_id;
 
-- 
2.53.0


