Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744D760A2607
	for <ath12k@archiver.kernel.org>; Wed, 23 Dec 2026 12:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XpApTO/2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=maEPt0ii;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TNO5dug3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=evnt03TUjAx1qAVLOvTXO0TRXh+BacTVpf5OzfdAKlI=; b=XpApTO/2g+NSHm
	zaE+n5P2khrZSc+I98oK4ESQwjDMBIeHjO3jdKiaQWXlteVxg1uMOKHrMjCRosDnGbV/a8XW8VzKO
	mzsVHcuKb4CYM0mQ8sT+6oNivPK+shKZTuBUF+JmbhqtHSprgrBz4ewIeDj841LchRLtoIMx+bAxV
	dZ6DtNG3SdVHx26DXfiqlkYvGwAOv+EpjGzbt9wBaCiHOk03QGl5rm7X8Tqnh5uov3MAyheEhJAPE
	4JkG0vFO1STPacUeqgIbTYvUZN62jrFAtRsJLSPxS/D6G0y25PWKleNOC2j3Xtc37wigDJOXUW8g6
	XccKJ8pjv1UM7/Pn3Mfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLo-0000000D9SW-3Y5K;
	Wed, 23 Dec 2026 12:21:48 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLg-0000000D94k-1cnw
	for ath12k@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:21:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=evnt03TUjAx1qAVLOvTXO0TRXh+BacTVpf5OzfdAKlI=; b=maEPt0iiUxGQoiRO+oHOKZvv4v
	V8vkmbwGG2qiYJGAefxzXX/ef/gF2Q3tM4XDQvp72FKEVfYs4FY6I+AbrQTUWuhpmGKHW/GaUn7xD
	+hEqdJkKTLjyBYyjj7gVRxYdmg7r47Zp8y5XfHM+Sx0HHOyRCPZ5adVkrzy2R9cxX1idmFbgP/3nn
	8Zl+yKwkF4AUaQteX4UiyBh3rZUzGZ9pP0bA0ZdsLMbBaox50UpyZ70w02X69jkMXKv755iHZJnuM
	zumop/ZKKpMqt7Jj0EJae4mw3Ip08aTS5VYnD0uxTNaaJ7QuO/Zdfk5T/6WrEiclWeX1n6pGC3EZI
	v3SP9klg==;
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLLc-000000088D4-2Ac6
	for ath12k@lists.infradead.org;
	Wed, 23 Dec 2026 12:21:39 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c598f0c533fso263014766b.0
        for <ath12k@lists.infradead.org>; Wed, 23 Dec 2026 04:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028494; x=1798633294; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=evnt03TUjAx1qAVLOvTXO0TRXh+BacTVpf5OzfdAKlI=;
        b=TNO5dug3gTsC+n/5kbtFCjhVm7moDCjxtbqSDfLfYDlsRBTN/aisbKsNyODr7h44gJ
         dgQfa26pLdG/F5E4wBZf7RqtrYrAMigYw2bwjD+yDPMLC3LDI6AiMfgBJTKCT2VPl3Xu
         JC9tJ8U2nJF5zgNEkUfv1x4ji6GAoBmKTbNTbySj9vFP1X/3900ux1v6xp6A/dmaYElX
         zihCAJEGHU6EzDgTRu3MQGoNd2AQw9+FnthtOI6li9pnV7dv9506XMIOk2KLRW+MCiO2
         vxwHq5a0Ohm4GCS8//sYLZq0u0cxFnOGpDOSYddJO5WT8SDtEhrVnaZSsI7Rqr5Eh5P1
         tsKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028494; x=1798633294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=evnt03TUjAx1qAVLOvTXO0TRXh+BacTVpf5OzfdAKlI=;
        b=D2TBKaVMiTnvlfbvo9Rq9XKSds2jLMb9dZvHAX1SdjBiUVbZPC0sNGJMQIYX4WTt1V
         XumgFlVRcXdZVwy3nBwcQpNnuUBK6hF7iXYFCT0zLwocVxPI7KWU9rAxNTKrrJfxjNVX
         k0SSidXratQhw6NaYnQzvMpowgKzORJbk3ed8iFK9eqNwZ71hWHhUpomWPJ8rf535d/8
         Ts2N7syQpA0++/bHbKsoKU9ngUhD50Y/LgYzxtZje9OZ+fVX8BYdcW8uXDgS8Vty79yr
         JeCEHRrQ1cJaRk1oHeQTzniWHKzwkd0OUQHTByGr8hjKgFCYSGP9gMynOVkFQjpe+Nrf
         Fn8A==
X-Forwarded-Encrypted: i=1; AL+hErGIJuwZK+HbS8dbg3iFfMN3JlO3hWVKYWlkXtHzhAqw/Y7udrqSCumgKhbee/8Ky65KwJIMSBU=@lists.infradead.org
X-Gm-Message-State: AB4q+uHFBxVp509jp2JECbFUWdtRJdm7Pu+y+DN9Zl1Mk64w/Hwbc2j7
	nsCh+KWMOd7FhhT+JnDBcSMSjPqlbitTYQxRW9RoXmuxwkV2GE1Q8EFVA4c1xyU5QA==
X-Gm-Gg: AZFdTZc1l4qTjDkKdOmuBPbi+DvHWBQmXJrdBBZv4T12SpVt6QZLiNj7ZMoNp7/omCm
	DHlRHgvtWdjJ9cWCLRI2yDa1M+XWEi8xLM68KcBgZCS7mkj2KjnkdA/rB5vNWrr9x8OVqKbkgZs
	VQq6pNJJF1QtI4yIglOR2z6xVDowF08Fn8bY+2BPTcP+TMOVOa0LA+MBDHWb/mJ0yjmcQRVv5HG
	H/yYNmf/cl4u02Fk2ZyCaFmWuDbUd/B0CnzLEicnj4y9VM6OlD8ujla60OD1Yi/7pbn/O2SdvxD
	qxkXNVL80LVIXqVun94U36lQWba9UPsDghuFRCdXS408c1as+Mh1CiZT8QfSvYZkvMK5rxCGZzZ
	gbQ0f5NEHMEvz1khrKz3iOeKmGca3EH0d8flYryZPHT61hNX7cG9cyBi9L2gl1cBn5j8G+NaZ3M
	nbulwCqQx0RxOsNhoLtQP2+QCWc+s5swcoLUurHswoikaJVQKhXKTgVbIY3rf01pBqpUg7PLALt
	UEeFhfSaeMsvDRPu5HIwulj4wvSB0UsVKHf6Foiwm5PbqO4cbSD/3UGy90JYM2OlHLYDuA3IBsL
	EbV8rt1ZvkEAEtHofFsN3OaeZ66uwP304yXzaP9cyq9vTqiWMDdOXf3m94nHEy7QZnboiKiR7tY
	v94YQ50WRjbYgGJOqV/oT+5yz8mF5etqtb8ZhrOs6Vh04kEML6X54HjdEoAmPfHDjtZP7WUCbap
	d7VX5EzlLcZsWaEjRb0JQNgHXYJRgiiJhZnfWx8UoCSHU3a+oq+KTYJ9cAmb/uJLdFiOnv7gDBr
	+CxMcGWo9GYnQNjq+lxxxnNHm3xNYpP4ylF2Go6mPLoIMRWNmaaQxKLyoBZcA6uI5ooxfwSIX3s
	n0hIz6I7Mdfx8EIpndRm7pyWpGqW9aLbgA==
X-Received: by 2002:a17:907:968c:b0:c59:8e1a:c12f with SMTP id a640c23a62f3a-c59ea8111c1mr383512466b.22.1798028494395;
        Wed, 23 Dec 2026 04:21:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:33 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 07/11] wifi: ath11k: move the monitor to the new channel on a channel switch
Date: Wed, 23 Dec 2026 13:21:22 +0100
Message-ID: <bce12cef02da41c76c3360f8035cc1549f84f4f3.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_122136_855116_FDF08A45 
X-CRM114-Status: GOOD (  11.42  )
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

When the channel of a radio changes, ath11k stops the vdev of the monitor
interface and starts it again on the channel of a channel context of
mac80211. The context that replaces another one is listed only after
switch_vif_chanctx() has returned. ath11k finds the old one and starts the
monitor on the old channel.

The firmware then divides its time between the two channels. On IPQ8074 an
AP that went from channel 36 to 44 sent no beacon for 1.3 seconds, and
after that one every 204.8 ms instead of every 102.4 ms.

Start the monitor on the channel the interfaces are switched to.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Fixes: 689a5e6fff75 ("ath11k: monitor mode clean up to use separate APIs")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/mac.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index e9b4d58cfffd1..77d4c62dc10b1 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -1158,9 +1158,9 @@ static int ath11k_mac_monitor_vdev_delete(struct ath11k *ar)
 	return ret;
 }
 
-static int ath11k_mac_monitor_start(struct ath11k *ar)
+static int ath11k_mac_monitor_start(struct ath11k *ar,
+				    struct cfg80211_chan_def *chandef)
 {
-	struct cfg80211_chan_def *chandef = NULL;
 	int ret;
 
 	lockdep_assert_held(&ar->conf_mutex);
@@ -1168,9 +1168,10 @@ static int ath11k_mac_monitor_start(struct ath11k *ar)
 	if (test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags))
 		return 0;
 
-	ieee80211_iter_chan_contexts_atomic(ar->hw,
-					    ath11k_mac_get_any_chandef_iter,
-					    &chandef);
+	if (!chandef)
+		ieee80211_iter_chan_contexts_atomic(ar->hw,
+						    ath11k_mac_get_any_chandef_iter,
+						    &chandef);
 	if (!chandef)
 		return 0;
 
@@ -1319,7 +1320,7 @@ static int ath11k_mac_op_config(struct ieee80211_hw *hw, int radio_idx, u32 chan
 				goto out;
 			}
 
-			ret = ath11k_mac_monitor_start(ar);
+			ret = ath11k_mac_monitor_start(ar, NULL);
 			if (ret) {
 				ath11k_warn(ar->ab, "failed to start monitor: %d",
 					    ret);
@@ -7833,7 +7834,8 @@ ath11k_mac_update_vif_chan(struct ath11k *ar,
 			return;
 		}
 
-		ret = ath11k_mac_monitor_start(ar);
+		/* mac80211 lists the new context only after the switch */
+		ret = ath11k_mac_monitor_start(ar, &vifs[0].new_ctx->def);
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to start monitor during vif channel update: %d",
 				    ret);
@@ -8409,7 +8411,7 @@ ath11k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
 	}
 
 	if (arvif->vdev_type == WMI_VDEV_TYPE_MONITOR) {
-		ret = ath11k_mac_monitor_start(ar);
+		ret = ath11k_mac_monitor_start(ar, NULL);
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to start monitor during vif channel context assignment: %d",
 				    ret);
@@ -8434,7 +8436,7 @@ ath11k_mac_op_assign_vif_chanctx(struct ieee80211_hw *hw,
 
 	if (arvif->vdev_type != WMI_VDEV_TYPE_MONITOR &&
 	    test_bit(ATH11K_FLAG_MONITOR_VDEV_CREATED, &ar->monitor_flags)) {
-		ret = ath11k_mac_monitor_start(ar);
+		ret = ath11k_mac_monitor_start(ar, NULL);
 		if (ret) {
 			ath11k_warn(ar->ab, "failed to start monitor during vif channel context assignment: %d",
 				    ret);
-- 
2.53.0


