Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C344660A5BE5
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 03:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y5DP7Vzr;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=T6GWFcDC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/obCMzM5kCgBiKgibKR8VA8u1MjKn+TGuCU2F5MlXCU=; b=y5DP7VzrGPi/B3
	sh7dxUZURt5/o0q3ISK/9J7Gy+nuXnGQuec0jxpxwpADm0zRRCe/oQGbw5rdUDPacEnct31sDWlwx
	7zW8ny4nUYwTfYYadO41GlNA9haG+IC/2KdUtZG+yov0mVLn+6O9vI7mmzB/+L5UKGbIwxsaY5ueB
	tiLegQDjszw4xVVZA2v00yac4UJoEsOoDDm6JQzFcuiJ6VLRfMNwnYzjpqW1bzuzhemfFaDwEkQGT
	etEiG9Pc4fsdF3zAzBWYTqxB5ZkWGRZZJ3YDXvipisK0JWIdeqbaT6SB/MAP9NxY4xUR1miNQ7jIS
	B2r72K6v+VqvoJlXV1Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbX-0000000C0X9-1pNR;
	Wed, 23 Dec 2026 03:01:27 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCbI-0000000C0Fc-2WTd
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 03:01:23 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c598afac7ebso212110266b.1
        for <ath12k@lists.infradead.org>; Tue, 22 Dec 2026 19:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994870; x=1798599670; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/obCMzM5kCgBiKgibKR8VA8u1MjKn+TGuCU2F5MlXCU=;
        b=T6GWFcDC7SyScu6NomH7jqSn2xDyMDvZdgpjZHJBPfGYHXjl4O6/RMlnf6mU90Mg4D
         A0VYWRZzFZo5xhEIKxHqJpB2kJADf0ZD9akaKu3gdsYxOXPBHGGvYT1bW+gZBzcDVpeP
         7k3gnA77BJx+M5X3rTea52Y9KW5a/2cjwarEBvOVsS8YmxHJxPvt9m8O7VoPHbnDuBHu
         /Snf6Qj8EDQ/9sK2cqDA9kOk7I/Oe7Kl0B2Ol9vZHzGJ3yj0DGse6C/csT56/VX654wm
         7iuYmmV17aTj4TmtLEDbF2LnNe5ZJpIZw8xarWyAlzcqiWWeFuL1SEq8UcysFc6m6sOn
         xn+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994870; x=1798599670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/obCMzM5kCgBiKgibKR8VA8u1MjKn+TGuCU2F5MlXCU=;
        b=Us6mxUS7TcuOTxARYEBv/09A/1AXJFjzmS94vRiJ3qqpbDAAObSqxYUo7EhB0PGSwf
         7LIDXNyoaXv09AGRzmftaa4acAdGzTksL6M0tOuaAAWI/+lz4/DNYvNoHTPZuHa0lSYx
         1LjOGLVHxv3KeGzqlPYTK9/IBx3MJV+gJZSpEpEYYCv0VpKog/yys3P5MFv/bxQabkmY
         N7/ZhQY3vtThvBSBacurrM1NjQ32NjTEjBtbgIF4127H9ma2NWq4eDh0AJD9EH79qet/
         PEmXXJVjzthDaKq84rI/Jb6GO5T8AV0jboaPnIampQH1DtHG9tIW9NrxCFvgE91JnvQW
         6LSw==
X-Forwarded-Encrypted: i=1; AL+hErG9HFkkvvVk/d2YU5oj3c0I0GQ94ghL+PYO4ZTC4At0ndmY/wrKto89rCaw5XUtHOu2pbEn6yQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHlikZ1a0A/m0bRIcjcnmnp69OOfuTTbJjRX8iR+fZ/OhFAqnDT
	Yy6G9kYKesrwRM0axEVFVPFFktpqrHeBCcmNa0mRBL1dobxESnU5QWhsR6y1czdlxQ==
X-Gm-Gg: AZFdTZfwaO6EcSLU+M3wgJTxPTXeq3xE/ASlj/AtJKkE+igklHzRPyrGU4lYgolBEBz
	wLVffgSGPAyfsmHkfBN31i3awAmOoOSv/Dq2gmxWBGg7kzjM7XIwBkBkXEbT5jr0+TlGoMO2d6I
	YJdNYOV4zwp4AnSVoPZXQulx/xRtKSUzFYB67vUYiW9/7On3ULqtZ9pJSPwmheIubqcJQ1TRwmf
	/E+xum77SIxxoPxoDAXfkLjpKEzesqngelWDAZULuC+BVJ/PJ3NTA+0U4CwiFD8j+R0ZZ06j1k6
	RrO0BjVjBOZ6MCk51jbzkBt7T3B/70eRiYFecy/nR/UzlX2Sld5tn0s04Vjvjz2uuefENy0VwF+
	996Oa0DUwst5zFnLdrk8iUxkO3LP1lBWDkKA1cd/fW4PPqBMBA7ksKqj7blAOrDl5EJjTcwidy6
	mfOJaM5e73iWMiGbQXtgAuREgRVYa3+feo3LsSaI/cnIYGLG2dRC2NbQIHPp28oD8k92DsVlwJS
	up+ZlHV03IDJuPCWa/GfyKDdGYjmK7bB6gWd//kmR1L/SwyvZrZ1W1h2FKux4NaTgvDSO6+hLNf
	DMJQJF6VFFZ5MHr6USTzDu3S1Gz3jIvRQ2qMjxzJRqjmOy/4IMdN614ICvlqw2vTZtQzMSxHYWq
	hIfS5sLYjCxc3IlnGqJ9JQkVODosLTPLRzOx9Y7+HM2is3D7PNuwAjjw/jmLjCkmfhYY5vMG+He
	GFVEZY3SzeOGRtMOa0a88Y3pP5k13GWZJPoWdJLxrEFt7avmoXqkGSU352kYntD869cG3NEWkDQ
	HHA9fwfi+y0B+wuzDj7Rv4slorxLKV0NRzkZgBZ1kGQSFbQ5vwFP8gthZsejLbfbj24v42fJAjE
	bSeKac1RwgEZjvFVU/v+K513E+J/9VOeVA==
X-Received: by 2002:a17:907:60d2:b0:c59:a638:7767 with SMTP id a640c23a62f3a-c59ea8114femr252370366b.21.1797994870539;
        Tue, 22 Dec 2026 19:01:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:09 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 08/15] wifi: ath11k: decide for each REO exception entry whether it is dropped
Date: Wed, 23 Dec 2026 04:00:42 +0100
Message-ID: <990f47b80aabe72f0c367701606ce1e5e4fd6575.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_190116_280808_C8B05189 
X-CRM114-Status: GOOD (  12.32  )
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

ath11k_dp_process_rx_err() sets drop for an entry that is not a single
fragment, and returns its link descriptor to the WBM idle list. It
clears drop only when it is called, so every later entry of the same
reap is dropped too.

When such a later entry is a single fragment, its link descriptor is
not returned before the loop, and ath11k_dp_process_rx_err_buf() only
frees the buffer when drop is set. The fragment is lost, and the link
descriptor never gets back to the idle list.

Set drop for each entry.

Fixes: 243874c64c81 ("ath11k: handle RX fragments")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index acda84752218f..77576cbfeadfb 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -3931,7 +3931,7 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 	dma_addr_t paddr;
 	u32 *desc;
 	bool is_frag;
-	u8 drop = 0;
+	bool drop;
 
 	tot_n_bufs_reaped = 0;
 	quota = budget;
@@ -3977,8 +3977,8 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 		/* Process only rx fragments with one msdu per link desc below, and drop
 		 * msdu's indicated due to error reasons.
 		 */
-		if (!is_frag || num_msdus > 1) {
-			drop = 1;
+		drop = !is_frag || num_msdus > 1;
+		if (drop) {
 			/* Return the link desc back to wbm idle list */
 			ath11k_dp_rx_link_desc_return(ab, desc,
 						      HAL_WBM_REL_BM_ACT_PUT_IN_IDLE);
-- 
2.53.0


