Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A292B60A3802
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PcMkNDIh;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jY+woNqh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=; b=PcMkNDIhEIR2yr
	b0qMdYf8drIGHzyBDwJUDiQH8qgEKxl9jk3Bfv7H5v/AltCEJujugjgUZOLuOleXAmBDQVnn0f8Hv
	Hc9QG9YxWlahiwwBgyThHNkbVHFihPDlVX9F65xkyE5QE9aBpmt7DfDPdXrbdaasQzOiRHmEHN627
	Glk/5pBYTitqyv3I6+dsNDmlaBqx4rEKPjCiO+UB8+nJVHAN4h2ipDAgLv+FU3YDibnQyLUmDPfG8
	fZiMkaILnLJDHNTGDGDhCJU6daa/3GEmwl3JjnRNRXjhVktbY63q9EEXolsq4WyxaxqMBYF8z6H7N
	H6U9BZkSORXdUD9B5pfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLZ-0000000D8r7-0eXO;
	Wed, 23 Dec 2026 12:21:33 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLS-0000000D8dQ-2imZ
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:30 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c526cd606f0so255693666b.3
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028485; x=1798633285; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=;
        b=jY+woNqh1XL5k2ek8xTtf+Jg4hIxXu6em6LhX9M5kPbUAuFwDov36wbo/f3hemP2ay
         ZEnz/REW+olOl01hLdHDF1PevtjokRZ77Wu4CWFSgaTp9nnfgCvLafu1m+3wkxe09ssT
         Yqr68qD045N8CNKWR9ogfIwUT2zb0oKYWBbpnGBrPmwBIoLa06Fy3pUjuJ2B5V6WqVIM
         LSaF++8rbw8qMjexDQcnueE9pM9Y4Vgf1J3U++UBdm1gKpWYyrFsNTudeCsP6RSdbdgF
         Zfg3JxLrzu90QMWHhKG7zCLbCYFaFO990/V5Wac12+5zETDP+nv935kAVxwT+lh4hJDZ
         GIoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028485; x=1798633285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQoHmxHRtq0dX0Pn2ZyOddSLxBc+e2BVK6TQ573RzuA=;
        b=xRJJp2r3hU4UuPxiuDSgZIxkZjDfHrT/GosS/AhzZdEgFDRsXoF4zmHW89q0bVREVs
         qOBOunODYjd90qiaxVM1ZkW/sbX3E9HLNpeq8Jeb9sOWHOTUyScw4tJuXDWUt8IhBDqN
         5Yw7H2v/Eg5q1spxzqvJ2qKh9zaaujcJ/e4yFQ13DzU1RLNrOMXBWRnQM0eXGvrzlMIR
         0tCPTVMcmp1+c2UVy9Pqx7EsU3iUgzZzG4QWOneY9Ww4ND0fFeYmM7ifzB3seRL1AZ8Q
         r19l9J5FIgKzzsPpvUFLxs/K3kZQCFwvkKu1OxHFztS11DOOvYAVkIVMVoWiV7MH5mfx
         Hfsg==
X-Forwarded-Encrypted: i=1; AL+hErEI9/+lzQyX+dFYeZIOX2Ci0XTeBpAZGIY0FdMwFTP8aS22tohrBjLhoawLdAJgeWURIXa0Z9I=@lists.infradead.org
X-Gm-Message-State: AB4q+uFGnYlduWQd+gQje3ESqmS4mZgQ4VUNNcpJ8LAui7OR0qD7LgG9
	fDS+lX1mheBGQHF8L1DB8O3H4D4QOL4OW+NCkzGewxFpC7BUKy4qjT4cx2GJ0k5tTw==
X-Gm-Gg: AZFdTZcVQe+Utd0b4RTvN+X87ljXo+Sm3ONOkntsQyn9+Y8VHkl2iWcZBb9OBJW/emc
	EwX1bHWKC1oxZ5YG8iOxCLcU9K9bM1Tr5jcN0qc444FMJOizWSDPNvCpZ7anXB22sSEu7pV1gLa
	woNK1LJc6T+Q3/A4abh5O8RobPDmx6eBfBAliefVK4KzycbEtYxIaePccas7IJN/Ohd5qP+1ozQ
	Pdt8EpF4Ijq3z17R2R4Xk+oYvspzh15OVOY4Kd90pK+x57yHdzigRedAHoYgTYvLdWsLwrIBBBw
	KjgVFJjOjs0BYp61i3BV7C55X6KmCaPnVj+zV0Xrqz373tIFZTq69d3a62K3ISBEejhl7I3O1wO
	FJRTAkMvagItLmjRyLeVXWV/96PZSEdJPY1hNv168uHYkF2BlQdwEt98Bcsx6ms/8nzrwRg98fK
	YrEo6WdTfCzxaVUb+Rfx1vtYNMFX3lY3uxFs/+EayC6ejmXfmPX5ahJAKC0b5kHNSxz5csZgwr5
	2gSk5hjS0VP6lf9+lo3X+InuTeIzlaOXFluR/69VM+J2QrJdckh6DKOy39M54odyIkmBvSLecYo
	nmN/4tu25czCQGOmC6Hyh+FuGW0xGuNXxlayNUcTkmEt/+aFDt6PQmsraJOscH6SMrr/hopltmB
	MQseRJU3fcZl5bxSFX+pg983YXTfGthDK2GfzKYz/edzlxwSaITyaC5/zEsug8f2lzjyICKE52K
	zretQwkcjBRe+S3kDezI5LvFWwzhE0G9nkS07sv4YEj+lEgVVsEpXXw+2m3fVjIUT61sey074/I
	GabIaPZV3XER9UvXgt4Ps2WkRdgQtRkU4h80+QrUOpXmDKYOra/Hq1dw538Yg5dLpxnjxFfwvtE
	MD1T2IAVV5XQpCYx0QkSJSbHuz50zJwrUw==
X-Received: by 2002:a17:906:c10b:b0:c55:ce7f:e2f7 with SMTP id a640c23a62f3a-c59ea7ef541mr366519966b.13.1798028484953;
        Wed, 23 Dec 2026 04:21:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:24 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 6/7] wifi: ath12k: bring up the non-transmitting vdevs after a CSA
Date: Wed, 23 Dec 2026 13:21:14 +0100
Message-ID: <03ce8e600a5102503522e1f80502c4720efa730f.1798010044.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_042127_211603_3E351933 
X-CRM114-Status: GOOD (  10.42  )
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

After a channel switch the vdevs of an MBSSID group wait for the beacon of
the transmitting BSS. When it is set, ath12k_mac_bss_info_changed() walks
the waiting vdevs to bring them up, but passes the transmitting vdev to
ath12k_wmi_vdev_params_up() each time and then clears is_csa_in_progress of
the waiting one. The transmitting vdev gets one vdev up for each BSS. The
others get none, also not with their own beacon update, because the flag is
clear by then. They stay down after the switch.

The walk covers all vdevs of the radio. A vdev that is not part of the
group loses its flag as well and stays down, too.

Pass the waiting vdev with its own BSS configuration, and take only the
vdevs of the group.

Fixes: 6917e268c433 ("wifi: ath12k: Defer vdev bring-up until CSA finalize to avoid stale beacon")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/mac.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index b5604fa08355c..8fb5f740271b6 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -4995,14 +4995,21 @@ static void ath12k_mac_bss_info_changed(struct ath12k *ar,
 		arvif->is_csa_in_progress = false;
 
 		if (tx_arvif && arvif == tx_arvif) {
+			struct ieee80211_bss_conf *link_conf;
 			struct ath12k_link_vif *arvif_itr;
 
 			list_for_each_entry(arvif_itr, &ar->arvifs, list) {
 				if (!arvif_itr->is_csa_in_progress)
 					continue;
 
-				ath12k_wmi_vdev_params_up(ar, arvif, tx_arvif,
-							  info, ahvif->aid);
+				link_conf = ath12k_mac_get_link_bss_conf(arvif_itr);
+				if (!link_conf ||
+				    ath12k_mac_get_tx_arvif(arvif_itr, link_conf) != arvif)
+					continue;
+
+				ath12k_wmi_vdev_params_up(ar, arvif_itr, tx_arvif,
+							  link_conf,
+							  arvif_itr->ahvif->aid);
 				arvif_itr->is_csa_in_progress = false;
 			}
 		}
-- 
2.53.0


