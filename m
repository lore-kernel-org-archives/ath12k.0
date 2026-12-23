Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EF5606A336
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GDjmPn78;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=YEgIGMbH;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XHdZE3R+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=; b=GDjmPn78v7QIyB
	tPW4Kfzhd9n2WyXYwI1wN8dXKflVyGdRdiMHzVAOfPtpU1OaAuNdoqLRSWr3hUCXcIGTxl/+tRuhh
	hRhl+kZ0TLEnfzF9GN3POQ9Q6fUU3VNWy2I9zyNnZsw3QBGM1Zk7ZhgekIxI89qsToruDp6BNrbzq
	5NLEEZcfIomPq/ooDQqaSvkDclwqFschkvD4CrRPEalIJDutVMHAOf7GLQIN34dgTcNDmtC2sYRB8
	/Y6iD3kwylrw69+jPflJxk+arcuaIP2O4F6nXlaaFBFp6CYTbQAACiaD4lCS74kCH0S56tjg7OnuM
	QKT5n4ZDzHQaiRMrvAQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLMG-0000000DAqi-0tuF;
	Wed, 23 Dec 2026 12:22:16 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLMB-0000000DAZX-1M4P
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:22:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=; b=YEgIGMbHkrYNdIZvDmO+WC7NPE
	LUu8YiaaBNmN0sG+1WTxxZe0mTeCQZWC4Vgpv/1prcIMoEhgFQ31iNC4oowlJCgK2zDaW9/39j1oi
	LB2hULz5Eo6YBHEjbtJiiBAU2V9GY/kOGNdaIZQj3HvRCZoy+EJeU8z56maPl1WQChI4YROwCg+8K
	QCkfws5AFmEQZwbs4yptgFGBYutZ5B6ghRubdBYMz9iDvCK5q7tlVJ9J6/ylkyNevcY9Af2cDhpkN
	4/grdY1D5ZpjwlbACPwjEuxbq6hmFtpAsJvLCypmw2JQd5CJdxCvYBxIfonE/37rf3pEWeY5o+Hj5
	VZYzGing==;
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLM5-0000000CBJw-22cF
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:22:09 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so2020234a12.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028524; x=1798633324; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
        b=XHdZE3R+bxBtTDdIc7u/cl/HzyDAIca9diIZv9WxbjvqeS+MfawsTtt+6TvH0rvCY+
         4y0BIlz2ixzSmKyX6DPV1udItauyQNrsFr4jg9FlhqkkFGse1YaV+JL3LGp3PaleS/O4
         Y4oL41fkg+SkTyxGVY20Qs4kCxBU/w0jnDreXBWfYk2G6DFmsy5Un7BvH9bl6pdvAWWD
         tqc8jca3EPkU8tWsQj5blfK/RrrNk8A6bJlG8hZu9id0TOazM2weg4EXRAbzSE4b4A7D
         lDjcKFtX8n51hRVtUWhnO5p//Z+ON0ZsMJNZxFL4AltIAsq5hNOmgz5fP/bitUxMMwMr
         RvGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028524; x=1798633324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
        b=hGutLBSFr0PmNSZVmozfbAdcbRhkTY4F2eoAkVge+0mPZ7rI4wt7Ah4ZtiEqtSGSMI
         Yf5DUQtA6Dsd0zZOODqKdLa/bHgfK6eIGd/VHTJ8hbDFje0iXHkx12x83otoFToIMinH
         g4zYPWawwUz7JDpY0kKFhEoBqyiIot7EqBEQI3WiAZOLFLZgYbkye8++bHz1hzxREodC
         J1z4Nuvr5Zl1EG/8Hy+rBAQHthbtbSFZ2OvinAQEGv4FN1VDGMIXNh7AJFirM63wMr+k
         zVfDAVee2rEWXg07xiY2YiAN6hcbSHDhZfN6FxXJdKAUpd0JwiJwWFDT/pT2qegv0xI0
         vHGQ==
X-Forwarded-Encrypted: i=1; AL+hErGmYSlCd5OrEh4MTAfyHnBL1OCUvBKjN5Q3JSnysXh34NPGT4TfTwr02j8Woi4eXYkTz7u7wos=@lists.infradead.org
X-Gm-Message-State: AB4q+uEbvhxJP6W8DRsCbEUjOUG2hbK/x6rlnWYTF4ohy9IMUsWITi7o
	UvnmcJArpxoJ9bxIMtodMk99TN/5G2CIVx7UrR7pbn7Xhr1tAlTtmPHNWKsbGs8zrw==
X-Gm-Gg: AZFdTZetgC7rTmddhXK3YJa+YsTF7ONoe+WQZVWxFHXjuJWeVQyL/OvicvWgDLl21xe
	GgMLnGKYY5xz57oNmuwyzQfBZl7Gl+DFGkS5MHjXzHMmyJ2ysMrlcMhVk0iDg36uWLlIhn1Hf5R
	oUf02x59zCiHg1+y2uHtnsHyc/w1qxueCTHGI56gVv5YgSh0qR0ShpBDC+hudGtHMI0P47IkN5J
	1lL7GmQhTNUEEcPbSOpDyf5zooxfQEHTuy8k3VwTsqaIOLpC4lchgOvIIRGCJmC2ZepYJoV7OaJ
	0MMPMEa53HYJtU2Dv4Rn6RoVdECnDMK3h/flChIj94AOp3Zfgjl3I44M0jlnTdT7br/h8uSnoFS
	9P7aDAo+nk93uPPsh4uMVtgypRz86X4nx8mRgmmBA35kGuhezt8FJ5yQti6ym9Gs8R8WIxhUBrr
	3QX0aJZmax2jFBL4DBAhA94Gw+duYhovDKk8CLeR2kaLMcTFL3zHJqetPa8Kjv+wDKfkHITQpkl
	eUJRkidgCQYpOd7VU3hiUHVpI6oNOGUkxXwPI2nOL8uzwouI2dL4FzhguDbc+GapjbFoynNySqE
	qZhQII4pwz/PXneE0q/hUmssIgEetCsliN6jhYx8qKLe+p1EFZ91yxDCckfNOQ0sngeK5c10QKP
	DiYAzpKG48PseYu8dxvbe33T0FikyjsOHiji7xHjwu67GEK7zkz7Xc4NwCVcQUGWwZ9xzWNznXn
	okVM5SLYbLzbc+tmQpTqwJjFfFKwSuLp6bzFQv5kuv/teK34D975pw3l/LOBKRqDvCtZTo6tHd3
	62jUvMPh/N9Piodm5EYkSxaBGRL/jiJwrPjZnIIAFWxdT/tpX4giS7gvljNtYMp+P5XNQjtJMfq
	JmoHhz7VVvgS9iT1GHTWPSpFvocEWNCxqA==
X-Received: by 2002:a17:907:2d86:b0:c56:81ad:3103 with SMTP id a640c23a62f3a-c59ea82a1aemr370378666b.34.1798028523665;
        Wed, 23 Dec 2026 04:22:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm323884666b.81.2026.12.23.04.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:22:03 -0800 (PST)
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
Subject: [PATCH ath-next 07/12] wifi: ath11k: print the sent management frames in the peer stats
Date: Wed, 23 Dec 2026 13:21:47 +0100
Message-ID: <cef102494738e0748cc8fc06f1ee72870cc7ee62.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122206_535139_C6FDF30D 
X-CRM114-Status: GOOD (  11.05  )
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

The peer_tx_mgmt_subtype list of the peer control path statistics is
filled from peer_rx_mgmt_subtype, so both lists show the received
frames. Print the counters of the sent ones there.

Fixes: ac83b6034cfa ("ath11k: add HTT stats support for new stats")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
index 1c1a98763537a..6c2e392dae66e 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs_htt_stats.c
@@ -4148,7 +4148,7 @@ void htt_print_peer_ctrl_path_txrx_stats_tlv(const void *tag_buf,
 	for (i = 0; i < ATH11K_STATS_MGMT_FRM_TYPE_MAX - 1; i++)
 		len += scnprintf(buf + len, buf_len - len, "%s:%u\n",
 				 mgmt_frm_type[i],
-				 htt_stat_buf->peer_rx_mgmt_subtype[i]);
+				 htt_stat_buf->peer_tx_mgmt_subtype[i]);
 
 	len += scnprintf(buf + len, buf_len - len, "peer_rx_mgmt_subtype:\n");
 	for (i = 0; i < ATH11K_STATS_MGMT_FRM_TYPE_MAX - 1; i++)
-- 
2.53.0


