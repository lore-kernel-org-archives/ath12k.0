Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8622F606A681
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EKc7AxFZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SeT+jmzr;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=xDm3BezO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=; b=EKc7AxFZ1FvBLO
	VwyoBeYvVAAvXQPQ05LcI7QCme2ixpDE6Y6KpIHYSYyLYZCwHqWx58H+FfJmcWQbem0uPaTYd6KIF
	cYc4JxWnelJPDDrQLieEqvIhbCagOA0sBZgWmZk+ct3A4qch/5Q3EL51yfmSeXmK6OFU+FTOGZycG
	2XJoFtCz85JuosnAwEgos6at9eBbk0FNk/Uk4KDso90CnKolhjrM1zTsMoBVqx6toW1JUVzVNaeNJ
	/T+lZ33FtDSVxylEeD/CjLp7ffiqkoX49xfE52IM09Yq3yDO+YkwIVggJO9YS7R8xp5cXcg7ISnOW
	AotRKNR9ZAsvp4uuvF5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRQ-0000000DE6C-0TXW;
	Wed, 23 Dec 2026 12:27:36 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLRB-0000000DDlK-0W9v
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:27:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=; b=SeT+jmzrYnthMlHLGmjnBo+6c/
	fOnCcGjD/xmPoCimobTcbPcJxqpCD01Jyy0hpVVbhempW9IP/yOVIfSLbvtZa5ujzH7eg0bSNlhcn
	MKFP3/UvKdCmlti22rkD6z7U5FLABdO0e/UPNKvJzaCJLyoF2YVCq+txHhZesusXR9Fr6noZg/Ok3
	6ZXjme9E48t7z2Pgo7KuiV08k0qvvLb4qokF2kBh2g8C6CYE/f9sLY+7L8qkTBOSx4KVQ4CykTEYI
	n0jy3gu/tiEL49cOlQegswYeIKH3PH8sthUA9sHdB1WzGJ3D+l6/q+VQzW7VEWj5RiFPAb72Isnn2
	RrKkaQ2g==;
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLR3-0000000CCE6-3u0W
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:27:15 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c5690bc00e9so303423866b.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028832; x=1798633632; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
        b=xDm3BezOBBgI6XxyoXNZhNy24J9STug3Xe+R5n8EmkiE623DaPywKL1diSIo7Mt9wY
         58PEt2LnhJrwkHXwX5FNzIk/rsszaAdEVYddDTeZdOaxC3DI7TFP1W8mNBI9ZI/VH/l2
         1CMRKvzeT8ixGIXSZzIfWQTDUpceUB8y47ynmuCT8A58w7x3Aj06IPZyn2K91bu3Gtjw
         L+dLdnoazJRsxxynOagihnHwfa8ZTwU1REyHHOnE9+NX/J33S6ToEXz0hbw91KG4/jHS
         OJ6Il239CS38OOHHUmPPHBHSAPpnfSnLq20WeuxNfS2z9z9bG9p9KFQg18cfZp1xuGah
         hCmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028832; x=1798633632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YeDZRINyCIC4DL8u4RqhQK9E8e4I9h34FZQBg39+zYI=;
        b=zfD2vMGmxBzoLLvyA8BdKoHIdfG4qra5BWHGeqelSbeOjIi9wZS7UeKtz3k9hXNPsm
         i/OafgGY7zzSN9kqKfRE8O7bngWwlhzbl/KIAFwSYrQXm+C6nzCL69P5DDwtwT/u6+iq
         iYouH9g1kzIUOWXSs8xC4JCN9Gl3+gPFxgntR6ml2cTb5+J0Oq6hAowCt1QqoGyFh4Id
         +rgdP5d6EKxWQ+klRMdTo7zWdyfqeSEQK4nG7QqGGL7OevRgkH8A6ww2c3Lxmuo4iXyj
         FblhXcCre6juZQoms9SBSYAjJWXpvVBzWu1yJugcdWvfbBakVYnSAh4sinEIcX1T4kTo
         VjwQ==
X-Forwarded-Encrypted: i=1; AL+hErFw+VaLA+PSjtbm2utXlarRJGEabCV22L/wgIb1XSOeVaJGFKqDU+CagPbjAk59cB/uulqTb3Y=@lists.infradead.org
X-Gm-Message-State: AB4q+uG/La17hPnVHVV0li7+uKUGlnXt5wJYfZ26vj1F0s3audLxLPVb
	AF7m4W68BZSN6uxlpBxe1uhWbM80QzzO6D65nD6xtxWuITg27yfFndWOIBKVR22x0g==
X-Gm-Gg: AZFdTZehAzMQyxNuVP5Ceme1UwcMgeSbVWYLYUY0XuKJF0Cc+GlGSQwKxCDeIW9ZbaB
	h/ds/+pHGKbvvdapfJttQwS6ec2Fc+L+0H4XU5EJj6DynHQcHGizwmf97XPfeHhoJ1sHiTdgoj5
	/HoTXtQJ40/YiYDJFrMmregSJMipjEFeYbUwwf6XJidjXNusnmVLrol7AZQo6Lb3EKcRvMBPSfn
	gtKcWHOsZoyktN238mRfqFaXm2+3G7SnhLIHXzbInebO4ZpPeN3NghJ90xQqTmg1+HFWwx/FisV
	irKiUe2H7NUFuI1sRCLZG5Re4RfVLw+EBItWOcVyFLcOjKUr6ZsFUyka7WiGV2lGf9/356imRd/
	RLGRHS4RYIY2nj9DnKmb1NZ/JXQM6lrkuONxW/Hu9pog7ItnVbaas0O1tsP5vX0CcHKV6ywX8I5
	N+/7HQ8arz+rvGro3ullXcOB2lMuuY3ELHYKcpYmVmV8W7qcbOrpqYLtnjjkZ+rVUZ/soDDrZHg
	HUtCY9KEBEz2MCrrmd75VbnT9/l1FAwa5FsoZlsu5yoHO73xv0bIIp5jcWgmJunLlWCDk3rSQc/
	hrqNp5xcYOao2NfxDhYIreSrvs94s0iJL4fO2TDq7EpAjUeSxGGaaZCWoYkpIcwJNy4DiDd1Sg+
	7trHX3B2q7oU94GNfTuQ3N+T9FqAqURfO6g+KRTbcU98nRhkMJHA5XQ4JYJvuPuDsOyxfWLpZGY
	9q8Q8dt1r9Cms98DnL0VPjyB/543rPi01Gu2OYH3Iq+U0BdMgiU+HJhWSRXsuQna8fwxSoBL/qy
	ls67oaoiwUTAkChZgrhdXWLZiD/sGBCnxMeWkay1JpoRuPVZJKcOGk6XUhx8J7Gp32qezG5WdYj
	saOmVPjsJRv2ZniimGbBRTnuLbmw7Qa8dg==
X-Received: by 2002:a17:907:3e9d:b0:c51:5f6:cf70 with SMTP id a640c23a62f3a-c59ea5d4b49mr384668466b.1.1798028832317;
        Wed, 23 Dec 2026 04:27:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm325925066b.25.2026.12.23.04.27.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:27:11 -0800 (PST)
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
Subject: [PATCH ath-next RESEND 07/12] wifi: ath11k: print the sent management frames in the peer stats
Date: Wed, 23 Dec 2026 13:26:57 +0100
Message-ID: <cef102494738e0748cc8fc06f1ee72870cc7ee62.1798028779.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798028779.git.julius@bairaktaris.de>
References: <cover.1798028779.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122714_265566_09E34105 
X-CRM114-Status: GOOD (  11.15  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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


