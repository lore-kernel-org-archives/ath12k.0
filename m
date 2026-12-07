Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE29606A68A
	for <ath12k@archiver.kernel.org>; Mon,  7 Dec 2026 09:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iPJC3M1s;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=f2lD2Pqk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LxhVZmQ5SqtSJJmE9xmQ4IntCyjuAQnEldtYG8xXbsU=; b=iPJC3M1sKOoP6Z
	ykU1UXH/Jjq0Q7rnxEsr91t9AE9UyZwIGit2ErzaDJCh5Xn5iqoXAozSs7ZlOE5V3Z2FpuDGfs+kB
	fW44kdtkda00ELdm3Tdqjkj2V0j+zuPgz3WiiWPw8e2O6XFByzS80LK5iH2+maJFXrkbokzSwRuOP
	TLB4h8g1brPJNnsbw7ahG666EquBicCZzWt1gNh2Y03hSGk+qX+Jgijg2wwJKgCI7av9iC+DFHM+e
	BT3ias+PEN7aKFqBhNX4AeOM1vP8Mm9DzIdQM15dbuMyOlF54hVsypRYm9KpSPyf0eUEU1yiKZ4XE
	fvz5Re9Nh5CDOBVTv5SA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUxE-000000054cB-2eG8;
	Mon, 07 Dec 2026 09:24:16 +0000
Received: from mail-ed1-f51.google.com ([209.85.208.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUx9-000000054Y5-2Oyd
	for ath12k@lists.infradead.org;
	Mon, 07 Dec 2026 09:24:12 +0000
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso3776369a12.3
        for <ath12k@lists.infradead.org>; Mon, 07 Dec 2026 01:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796635448; x=1797240248; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LxhVZmQ5SqtSJJmE9xmQ4IntCyjuAQnEldtYG8xXbsU=;
        b=f2lD2PqkRiT+YYLOzl6LNiaqRKbgNsoySitgdGmmciJzb+S+TuGLo8apSr7OarmqZd
         bDZuhPxjdzyqVZltaPHdK3kq4mPe2lhhMH0sXQdIXJ2Z8M0Y9qItTKfnbNTpIpmBNrtx
         zQGTnt5FOFaAqm2W7bFEecFLVNWMgslsO9FpVLwVGRpzbnCK/zB+4xi9lYICU+Xq6tqn
         G1SO0lAVOY8/2gXnl3TVVQPMbFwTN/I0VXZMq92CAg1f5FbxtY9E1fnWHhuK2/CiFjF3
         62WKZKie9378molFd6IR8UVqNm7CiirBvopYKwEfMmgYjHUA5g9Thq3OQitP0ffr3gop
         cEjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635448; x=1797240248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LxhVZmQ5SqtSJJmE9xmQ4IntCyjuAQnEldtYG8xXbsU=;
        b=u6NBDGEomS9EWx9xKRvb3K0feWT/SJ7TNj/a2v22c82WHnrbYNATGOmD6sxvVDRGgr
         3c8c99weMSidbhzlrh+84tUIZxVu4LS9KYz86fUqrNn8W44/0jIUXi0fCkvoMt0w3sf/
         8ULesVuZ4HrcxdU4mul7rv8HF+8/DmWYmxZ8m2gkZ8DZKA3scHrBqEUP8twRTY7lxSce
         SD8doEv8x463BjPsO24IV+bz+R8kxATQzd00Xm5w25JAc7rLzX7ZXz+K7ZGx3JzIUZQN
         RQ7VPr1CgZ0+Qjd4Eg110yk5x8IGO2HT51vu4zsWOs9x/MHMR+o+uFxTybRVg72w6AdM
         Bl3A==
X-Forwarded-Encrypted: i=1; AL+hErHh28Vk+bHZLx1CTPHvCPqQgSTOkPHeE2hKbCrjr+cpigtQaqwnLpoGjFSkeUQl0Mx5t08XCtg=@lists.infradead.org
X-Gm-Message-State: AB4q+uE49YOJARARxacCjnqhSEL/inO1GMQzDMptXaw4m3w+/SJmSYkY
	QMfJcjiON7e2QB0OIA5UqpoElPgai6taSmmHTpat/aVz6RXqN3fEHm/WImzmzT//mw==
X-Gm-Gg: AZFdTZfxKpJYnuIPdElMOAC1o+bVodsAvN1by3on03n6svyoHPJSrSjJVmmT3GJ6Qfq
	i0i8LN3OTaVss7/XCO+PHvFrcvqQPZj51Jl/Idnah+r4goXFoh8Z7lVUJyGWIpafue54QIOI1JW
	S75ug/TxnZNPhQ5szDOEuLNeDd3ubgvWHrCeCdz6j9hhs0QU5rdayU3UsmIfB7h8UhSAUSiIjjK
	6/Dh5zwhCFSK5RTtCbZBZA4c9MgKF3H2LSnJ5gc862z0qJS4GbDOru0dEiERsaXP783yTuqObdQ
	XZ1H1d7nB8G245v2+HfRzT6WEvDWJgtp05kvbD8MSN9tSuqwIDAnjGwZw7UYSFLvoOedbUodNrr
	BFgFu0b3Zt2+B6cDyJStMR0R4TYeULaFc2Vn3zP8Y+CZWoSZ54UQjKYOgzRrLgs+DRRZ/qm1ZYC
	KAQRL6vp+H56UGURZoASkYNyQ8DL3PjVqJRmgil/ivndtBoaLE4XLOEUJ0gP6gsCzGwf6J5i+iP
	NthRBiXn3M2wfnNpjwsQn5in8e9BkCzKL0z740nyJwODizJi5UaLZXBiCpu2VG8ttnUY+saC0Ji
	dqtr7HX4XEiHmkjg53xOM+uwITUr0rBT+PeMLqgESZmEHWVnivu/0z1kWdtE9oD+1rcVcxKOsoP
	30l2vK1IoWR6S10QkDRTnxjU6ijwvgvsxf51jMCrH6YciJzY5itGVd4Me5ClfrkTBKt61/vyn8/
	Qmf+3FzLXW8CR35l1mavWru5kvaZrGyNcehhecGURBcI/r6Ji7+oWuYfaf9OonrrOn4hwGYk48L
	On7Q9hs/+bGpazFjofgUXJ5wJpAQkbnzWfUos7nXjsUC7CcjD7rDlUa6i0sqmjfd26MawVLDDCi
	SxmMZkabfLg=
X-Received: by 2002:a05:6402:370e:b0:6b6:eefc:ae7a with SMTP id 4fb4d7f45d1cf-6bcc04e6078mr4674721a12.4.1796635448149;
        Mon, 07 Dec 2026 01:24:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfba586sm2949125a12.15.2026.12.07.01.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:07 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Lee Jones <lee@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next v2 1/3] wifi: mac80211: count the segments of a received GSO frame
Date: Mon,  7 Dec 2026 10:24:02 +0100
Message-ID: <20261207092404.3302929-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207092404.3302929-1-julius@bairaktaris.de>
References: <20261207092404.3302929-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_012411_650065_B281CD99 
X-CRM114-Status: GOOD (  18.27  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A driver with rx decap offload may merge consecutive in-order TCP frames
of one station into a GSO frame before it hands it over, as GRO would
on the netdev. ieee80211_rx_8023() counts every frame it takes as one:
one packet, fragment and MSDU of the station, one packet of the netdev,
and the bytes of the merged frame, which carries the headers of its
first segment only. The counters then report fewer frames and bytes
than the station sent.

Count a TCP GSO frame as its gso_segs frames, and its bytes as those of
the frames it was merged from: its length plus the headers, up to the
end of the TCP header, of every segment after the first. Any other
frame counts as before.

A merged frame to another station of the same interface takes the
internal forward of ieee80211_rx_8023(), which sets ETH_P_802_3 as the
protocol and the network header on the MAC header. The segmentation of
the frame on the way out then fails: skb_mac_gso_segment() finds no
handler for the protocol, and a driver that segments in hardware reads
the IP header at offset 0. Give a GSO frame the protocol of its
Ethernet header and its network header behind it; any other frame is
forwarded as before.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change since the RFC.

 net/mac80211/rx.c | 61 +++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 54 insertions(+), 7 deletions(-)

diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index a2356cd176914..69e7114517825 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -19,6 +19,7 @@
 #include <linux/export.h>
 #include <linux/kcov.h>
 #include <linux/bitops.h>
+#include <linux/tcp.h>
 #include <kunit/visibility.h>
 #include <net/mac80211.h>
 #include <net/ieee80211_radiotap.h>
@@ -4946,6 +4947,33 @@ void ieee80211_check_fast_rx_iface(struct ieee80211_sub_if_data *sdata)
 	__ieee80211_check_fast_rx_iface(sdata);
 }
 
+/*
+ * The frames a received 802.3 frame stands for: one, or the segments of a TCP
+ * GSO frame that the driver merged from consecutive frames of a stream, each
+ * of which carried the headers the merged one has. @extra is set to the bytes
+ * of those headers the merged frame no longer carries.
+ */
+static unsigned int ieee80211_rx_8023_segs(struct sk_buff *skb,
+					   unsigned int *extra)
+{
+	unsigned int segs, hdrlen;
+
+	*extra = 0;
+	if (!skb_is_gso(skb) || !skb_is_gso_tcp(skb) ||
+	    !skb_transport_header_was_set(skb))
+		return 1;
+
+	hdrlen = skb_transport_offset(skb) + sizeof(struct tcphdr);
+	if (skb_headlen(skb) < hdrlen)
+		return 1;
+
+	segs = max_t(unsigned int, skb_shinfo(skb)->gso_segs, 1);
+	hdrlen += tcp_hdrlen(skb) - sizeof(struct tcphdr);
+	*extra = (segs - 1) * hdrlen;
+
+	return segs;
+}
+
 static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 			      struct ieee80211_fast_rx *fast_rx,
 			      int orig_len)
@@ -4956,6 +4984,8 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 	struct sk_buff *skb = rx->skb;
 	void *sa = skb->data + ETH_ALEN;
 	void *da = skb->data;
+	struct pcpu_sw_netstats *tstats;
+	unsigned int segs, extra;
 
 	if (WARN_ON_ONCE(!link_sta)) {
 		dev_kfree_skb(rx->skb);
@@ -4995,12 +5025,17 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 	stats->last_rx = jiffies;
 	stats->last_rate = sta_stats_encode_rate(status);
 
-	stats->fragments++;
-	stats->packets++;
+	segs = ieee80211_rx_8023_segs(skb, &extra);
+	stats->fragments += segs;
+	stats->packets += segs;
 
 	skb->dev = fast_rx->dev;
 
-	dev_sw_netstats_rx_add(fast_rx->dev, skb->len);
+	tstats = this_cpu_ptr(fast_rx->dev->tstats);
+	u64_stats_update_begin(&tstats->syncp);
+	u64_stats_add(&tstats->rx_packets, segs);
+	u64_stats_add(&tstats->rx_bytes, skb->len + extra);
+	u64_stats_update_end(&tstats->syncp);
 
 	/* The seqno index has the same property as needed
 	 * for the rx_msdu field, i.e. it is IEEE80211_NUM_TIDS
@@ -5008,8 +5043,8 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 	 * frame, so count MSDUs.
 	 */
 	u64_stats_update_begin(&stats->syncp);
-	u64_stats_inc(&stats->msdu[rx->seqno_idx]);
-	u64_stats_add(&stats->bytes, orig_len);
+	u64_stats_add(&stats->msdu[rx->seqno_idx], segs);
+	u64_stats_add(&stats->bytes, orig_len + extra);
 	u64_stats_update_end(&stats->syncp);
 
 	if (fast_rx->internal_forward) {
@@ -5029,9 +5064,21 @@ static void ieee80211_rx_8023(struct ieee80211_rx_data *rx,
 			 * reclassifying the frame (see cfg80211_classify8021d).
 			 */
 			xmit_skb->priority += 256;
-			xmit_skb->protocol = htons(ETH_P_802_3);
-			skb_reset_network_header(xmit_skb);
 			skb_reset_mac_header(xmit_skb);
+			/*
+			 * A GSO frame is cut into its segments on the way
+			 * out, which needs the protocol and network header
+			 * it was merged with: with ETH_P_802_3 and the
+			 * network header on the MAC header, the segmentation
+			 * finds no IP header.
+			 */
+			if (skb_is_gso(xmit_skb)) {
+				xmit_skb->protocol = eth_hdr(xmit_skb)->h_proto;
+				skb_set_network_header(xmit_skb, ETH_HLEN);
+			} else {
+				xmit_skb->protocol = htons(ETH_P_802_3);
+				skb_reset_network_header(xmit_skb);
+			}
 			dev_queue_xmit(xmit_skb);
 		}
 
-- 
2.53.0


