Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F52606A68C
	for <ath12k@archiver.kernel.org>; Sun,  6 Dec 2026 21:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B5i6LepF;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=P8UylbsU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q8yKDSjJ8m2pV/fW+d8zSLitGjfxQUAePENZQV8Blig=; b=B5i6LepFNgh0je
	ce4wX8L1nmQcRc+YJcXQAnTdoGXra+OURtcQhUOqIIB1fxbsZ/6F99XAxxoUXtOLQWSjiXjuVJqnh
	P7wCKstWfN4+qdJC9PmHFbx+KC9APkpMO2ZlTOd6sce1wKkcM6BmCILIxRt/dak1BT5VlTyfCiTe6
	jAsQVFEc9ujUEbGXO6L7YKsvK2OEBti4ltxHrzRHQzxgrZsX8owlK6D95zqM2dRC6QVaTxFaMVqsj
	u+wzYuRnVxxcjMV1rDGsdGyU4qwk4/jFwnZUwCbEFWoht8pBepmqMvhLWM2XVwFsCKq/dqbUYcB13
	FxMtF2boXEouwDuqlnRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsd-000000045m6-2Q4W;
	Sun, 06 Dec 2026 21:34:47 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJsa-000000045bK-0WYv
	for ath12k@lists.infradead.org;
	Sun, 06 Dec 2026 21:34:45 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3206409a12.1
        for <ath12k@lists.infradead.org>; Sun, 06 Dec 2026 13:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592882; x=1797197682; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8yKDSjJ8m2pV/fW+d8zSLitGjfxQUAePENZQV8Blig=;
        b=P8UylbsUg/iGM1oqrFS+KctmBmH8bkO8lULllw7Kj9aoNQgubLvHI/onpaafulHOu0
         n9lHX3/rpAbGMPfHupKp0QRgUMSvaKvEOax06gZUy+mSl+g3L+52GSP8EGyhlN3jwz6E
         VST/ZT9NJayAX9Yi2abteWKKubgv7jlcuxg7jRXTrkNEiW4F8qOG+Iv2buj6zS4BwDVp
         ww1IKZfBlBhcTnSue1VWK0K2hffRgYWHGD7dc3tZC+Kb1N59s9WA7JYX4F6ZB7Gpmsnn
         J7ULIWozwVbXcrG50MZWkLGO60lr2FO+YCig2DYDpbILYpOdzsrBeEcpF1a+JeC6XJGw
         WfdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592882; x=1797197682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q8yKDSjJ8m2pV/fW+d8zSLitGjfxQUAePENZQV8Blig=;
        b=QSIDiUcin3j5bEoriGxrt2uOb2g9U9haC0+Yg2buTQHZnZYFXfV6NorhXXwWsWTqfP
         5a4Psj0izlW4/NUjGvQ1TuFVAMQ6PxHgWHVTdMPd9cwQI+23EogtdfURaXAaRL/uUxk1
         e8fBDCujsEZZzdXa5xI8QZc6/R74IYABwnpj/9iqaJOK5FpzMdIGdu6uKpwz8Ae/PkB8
         aiPr7sEgDaRkv5XPHjMqIMeonJf4AAji56E+1An1w77DXTbybdopWBCG/+sR+YF9CxxR
         4OVPkRNIufkbW4PgBuatnzsrSpxCo+1Sd18cOwpQ/5LzL6ZE7+7lSSZdwi+q8rqHjYMH
         cHZw==
X-Forwarded-Encrypted: i=1; AL+hErFam3k28rtpFNFK6SK42j96LA9t6tfyvK0nSZMvvbmbTU5Ddu1AfJ3tnOyxTAW3JytXhiTe/gI=@lists.infradead.org
X-Gm-Message-State: AB4q+uEfJWlKWDQkOi6kmVAgvar2xrChBD6J5SJz3F1GpcO2Xh2SPFXV
	0M31fSq5/HY/06wr9Nqe+IZF3dfj1oqDatc23djkfkXXh04vhL+wPH53If1G9ifzgQ==
X-Gm-Gg: AZFdTZex9GKH3ksyLszWguisLL/ne7MLBVBrhpvyLHodVENdryaDTdBrcK+VxRfA1ba
	ukt3grzEkXTQIervsTI7Udb5U+Z2kvwAv24i0YeYRR8v1ZGvG5HMdibVpY9dNrB2OjXaXJPfyq7
	r3tzZfw2ZqYIVd0rHPP+ID7rdOXeDMpdqz9CbMXFg8YMnvYy8lmn6pIRlgLVds+pTZklPckdZN+
	K/vFcFvXsw4bsnAz/Cz8aw+vJteeLCOhGhwg9PpuSImyX9cZmvPGbnTCy9bHroDEH5hYrEjwWk+
	r2Tw1JJA51OgvwGCwrO/bGL9UFvphelpx7tarB/1s6GiYYOqLIXmYnyOp+9tY7ctyk7P9m+cnm0
	J1zdmT9zEglFDXHC/hcx+IV8Jk9un7YquGF85mSmVIyHRXDBbNqeSSUL1rok30ycx8qSLauYIS0
	vUWnQc3HxpAi2a3nZHudzPbSrBSr+gihGojYxVNqkqijMMLL0JRNbt+5BAE19vrGtVhYeKlmNM8
	V1N6IW+om+WelAyYKDM4ZbBE038np5DX63WFi+OOFQpKGfaKG0wLpy/IuBsJ4vDoFZgQxunr0me
	OeCXmA9FsKDGRXOG94UHL1cV2Ex6c7FGeatNgvIqdhiat5IIZuXKWbj5AOsAzlwCvVgyXzCYr22
	ZS96mwW4qttChznMYBa0nLBC+K9vcYrJQoI2s+QQKJyySMdYYmLq29CXhhmkhpkhgYU8NCEQdTe
	ZMZbYl0U1haK18/WSot2u5vwpLA+SP0Ew86VU/SzixeYWBRALTcuRkZtfGtaJREHfxTxFa4CnVs
	C4teDJ/ocz7jr56FtYnjruA8gQwTx0hgnBA+RI4go5nMnMsgAS0hX9kIG6yfj0uc2+TMxXxhSLp
	RWBQNfVVKVIN0ZdMpCFsYx60B4d+IWzs4h7KUz8ktR0=
X-Received: by 2002:a05:6402:4515:b0:6b6:f5b0:88b3 with SMTP id 4fb4d7f45d1cf-6bcc04e3f0amr4779883a12.3.1796592882130;
        Sun, 06 Dec 2026 13:34:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:40 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 5/8] wifi: mac80211: advertise TSO and SG for encap offloaded frames
Date: Sun,  6 Dec 2026 22:34:30 +0100
Message-ID: <20261206213433.2093409-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_133444_335239_4D4C3B6B 
X-CRM114-Status: GOOD (  26.93  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A driver whose hardware segments TCP frames and takes frames with
fragments on its 802.3 encap path cannot say so. hw->netdev_features
applies to every netdev of the hw, so a feature set there also reaches
the frames that go out through the 802.11 path.

Add hw->encap_netdev_features and hw->encap_gso_max_segs. When the hw
supports encap offload, mac80211 sets the features on each netdev it
creates, and ieee80211_8023_xmit() passes them to
ieee80211_tx_skb_fixup(), so a GSO frame reaches the driver whole.
ieee80211_tx_skb_fixup() segments a frame only when netif_needs_gso()
says so, as validate_xmit_skb() does, instead of walking the GSO
callbacks for every GSO frame. A frame the features accept went out
whole before too, as skb_gso_segment() returned NULL for it; it now
also goes through the linearize and checksum steps, as in the core.

Whether a netdev sends with encap offload changes with its type, 4addr
mode, fragmentation threshold and monitor interfaces, and mac80211
switches its netdev ops when it does. The ops of the 802.11 and monitor
paths get an ndo_features_check that drops the encap features, so the
stack segments, linearizes and resolves the checksum first.

AQL charges a frame by tx_time_est, which ieee80211_info_set_tx_time_est()
caps at 4095 us. A whole GSO frame to a slow station, or to one whose
rate mac80211 does not know yet, would be charged less than its
airtime. Segment such a frame in software instead; the segments keep
scatter-gather. The check uses the rate of the station when the frame
is queued. A GSO frame without a station, a group addressed one with
IEEE80211_OFFLOAD_ENCAP_MCAST, is charged at the lowest basic rate and
is always segmented.

The tx statistics count a TCP GSO frame as gso_segs packets, with the
headers of every segment in its length. Other segmentation offloads are
rejected in encap_netdev_features, as the counters do not know them.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- Segment in ieee80211_tx_skb_fixup() only when netif_needs_gso() says
  so. Found by the hosted Sashiko review of v2.
- Pass NUM_NL80211_BANDS to the AQL check when the vif has no channel
  context, as patch 4 makes the AQL charge do.
- With AQL, segment a GSO frame that has no station (group addressed,
  IEEE80211_OFFLOAD_ENCAP_MCAST): AQL charges it once at the lowest
  basic rate, capped at 4092 us. Found by an LLM review (Claude).
- Accept only TCP segmentation offload in encap_netdev_features; the tx
  counters know no other GSO type. Found by an LLM review (Claude).

v2:
- Take the encap features away per frame in ndo_features_check of the
  non-encap ops, instead of setting them by interface type when the
  netdev is created. v1 left them on a netdev changed to mesh point,
  whose fast path then warned in skb_checksum_help(), and never set
  them on P2P netdevs. Found by the hosted Sashiko review of v1.
- The AQL fallback clears only the GSO bits and keeps SG. Found by the
  hosted Sashiko review of v1.
- Segment a GSO frame for a station with no usable rate, which AQL
  charges as 4 us. Found by an LLM review (Claude).
- Say in the kernel-doc that an encap_gso_max_segs of 0 keeps the
  default of the netdev. Found by an LLM review (Claude).

 include/net/mac80211.h | 17 ++++++++++
 net/mac80211/iface.c   | 28 ++++++++++++++++
 net/mac80211/main.c    |  8 ++++-
 net/mac80211/tx.c      | 73 ++++++++++++++++++++++++++++++++++++++++--
 4 files changed, 122 insertions(+), 4 deletions(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index ba16096fea3a6..32c1e68e33d7d 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -3271,6 +3271,21 @@ enum ieee80211_hw_flags {
  * @netdev_features: netdev features to be set in each netdev created
  *	from this HW. Note that not all features are usable with mac80211,
  *	other features will be rejected during HW registration.
+ * @encap_netdev_features: netdev features, in addition to @netdev_features,
+ *	set in each netdev created from this HW when it supports 802.3
+ *	encapsulation offload, for the frames that are sent with it (see
+ *	%IEEE80211_OFFLOAD_ENCAP_ENABLED). A driver sets scatter-gather and
+ *	TCP segmentation offload (%NETIF_F_ALL_TSO) here when the hardware
+ *	takes such frames whole; other segmentation offloads are rejected
+ *	during HW registration. mac80211 hands a driver a frame with these
+ *	features only with %IEEE80211_TX_CTL_HW_80211_ENCAP, and segments or
+ *	linearizes it in software on every other path. With AQL it also
+ *	segments a GSO frame that has no station, and one for a station when
+ *	the airtime estimate of the whole frame is more than AQL can account
+ *	to one frame. Such a frame starts with its 802.3 header.
+ * @encap_gso_max_segs: the most segments of a GSO frame the driver takes
+ *	whole, when @encap_netdev_features has a segmentation offload; 0
+ *	keeps the default limit of the netdev.
  *
  * @uapsd_queues: This bitmap is included in (re)association frame to indicate
  *	for each access category if it is uAPSD trigger-enabled and delivery-
@@ -3330,6 +3345,8 @@ struct ieee80211_hw {
 		s16 accuracy;
 	} radiotap_timestamp;
 	netdev_features_t netdev_features;
+	netdev_features_t encap_netdev_features;
+	u16 encap_gso_max_segs;
 	u8 uapsd_queues;
 	u8 uapsd_max_sp_len;
 	u8 max_nan_de_entries;
diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index b6ed6541bc42a..85c96da3391c2 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -13,6 +13,7 @@
 #include <linux/slab.h>
 #include <linux/kernel.h>
 #include <linux/if_arp.h>
+#include <linux/if_vlan.h>
 #include <linux/netdevice.h>
 #include <linux/rtnetlink.h>
 #include <linux/kcov.h>
@@ -960,11 +961,28 @@ static int ieee80211_netdev_setup_tc(struct net_device *dev,
 	return drv_net_setup_tc(local, sdata, dev, type, type_data);
 }
 
+/* For the netdev ops that send without the 802.3 encap offload: the frame
+ * is built into an 802.11 frame here, which cannot take what only the encap
+ * offload path takes, so the stack segments or linearizes it first.
+ */
+static netdev_features_t
+ieee80211_netdev_features_check(struct sk_buff *skb, struct net_device *dev,
+				netdev_features_t features)
+{
+	struct ieee80211_sub_if_data *sdata = IEEE80211_DEV_TO_SUB_IF(dev);
+	struct ieee80211_hw *hw = &sdata->local->hw;
+
+	features &= ~(hw->encap_netdev_features & ~hw->netdev_features);
+
+	return vlan_features_check(skb, features);
+}
+
 static const struct net_device_ops ieee80211_dataif_ops = {
 	.ndo_open		= ieee80211_open,
 	.ndo_stop		= ieee80211_stop,
 	.ndo_uninit		= ieee80211_uninit,
 	.ndo_start_xmit		= ieee80211_subif_start_xmit,
+	.ndo_features_check	= ieee80211_netdev_features_check,
 	.ndo_set_rx_mode	= ieee80211_set_multicast_list,
 	.ndo_set_mac_address 	= ieee80211_change_mac,
 	.ndo_setup_tc		= ieee80211_netdev_setup_tc,
@@ -1003,6 +1021,7 @@ static const struct net_device_ops ieee80211_monitorif_ops = {
 	.ndo_stop		= ieee80211_stop,
 	.ndo_uninit		= ieee80211_uninit,
 	.ndo_start_xmit		= ieee80211_monitor_start_xmit,
+	.ndo_features_check	= ieee80211_netdev_features_check,
 	.ndo_set_rx_mode	= ieee80211_set_multicast_list,
 	.ndo_set_mac_address 	= ieee80211_change_mac,
 	.ndo_select_queue	= ieee80211_monitor_select_queue,
@@ -2407,6 +2426,15 @@ int ieee80211_if_add(struct ieee80211_local *local, const char *name,
 			sdata->u.mgd.use_4addr = params->use_4addr;
 
 		ndev->features |= local->hw.netdev_features;
+		/* ieee80211_netdev_features_check() takes the encap features
+		 * away from every frame sent without the encap offload
+		 */
+		if (ieee80211_hw_check(&local->hw, SUPPORTS_TX_ENCAP_OFFLOAD)) {
+			ndev->features |= local->hw.encap_netdev_features;
+			if (local->hw.encap_gso_max_segs)
+				netif_set_tso_max_segs(ndev,
+						       local->hw.encap_gso_max_segs);
+		}
 		ndev->priv_flags |= IFF_LIVE_ADDR_CHANGE;
 		ndev->hw_features |= ndev->features &
 					MAC80211_SUPPORTED_FEATURES_TX;
diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index e03c2dbf4fb84..054ceb00b3e37 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -1243,7 +1243,13 @@ int ieee80211_register_hw(struct ieee80211_hw *hw)
 	}
 
 	/* Only HW csum features are currently compatible with mac80211 */
-	if (WARN_ON(hw->netdev_features & ~MAC80211_SUPPORTED_FEATURES))
+	if (WARN_ON((hw->netdev_features | hw->encap_netdev_features) &
+		    ~MAC80211_SUPPORTED_FEATURES))
+		return -EINVAL;
+
+	/* the tx counters of the encap path know TCP segmentation only */
+	if (WARN_ON(hw->encap_netdev_features & NETIF_F_GSO_MASK &
+		    ~NETIF_F_ALL_TSO))
 		return -EINVAL;
 
 	if (hw->max_report_rates == 0)
diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index cb9ecac25a9cf..af15cb49e679d 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -14,6 +14,7 @@
 #include <linux/slab.h>
 #include <linux/skbuff.h>
 #include <linux/if_vlan.h>
+#include <linux/tcp.h>
 #include <linux/etherdevice.h>
 #include <linux/bitmap.h>
 #include <linux/rcupdate.h>
@@ -3767,7 +3768,7 @@ ieee80211_sdata_netdev_features(struct ieee80211_sub_if_data *sdata)
 static struct sk_buff *
 ieee80211_tx_skb_fixup(struct sk_buff *skb, netdev_features_t features)
 {
-	if (skb_is_gso(skb)) {
+	if (netif_needs_gso(skb, features)) {
 		struct sk_buff *segs;
 
 		segs = skb_gso_segment(skb, features);
@@ -4797,6 +4798,53 @@ static bool ieee80211_tx_8023(struct ieee80211_sub_if_data *sdata,
 	return ret;
 }
 
+/* A frame's airtime estimate has 10 bits, in units of 4 us. A GSO frame whose
+ * estimate would not fit, or that has no estimate because the rate of the
+ * station is not known, is charged less than it takes, so it is segmented in
+ * software instead.
+ */
+#define IEEE80211_TX_GSO_AIRTIME_MAX	4092
+
+static bool ieee80211_8023_gso_fits(struct ieee80211_sub_if_data *sdata,
+				    struct sta_info *sta, struct sk_buff *skb,
+				    u16 queue)
+{
+	struct ieee80211_local *local = sdata->local;
+	struct ieee80211_chanctx_conf *conf;
+	u32 airtime;
+	u8 band = NUM_NL80211_BANDS;
+
+	if (!wiphy_ext_feature_isset(local->hw.wiphy, NL80211_EXT_FEATURE_AQL))
+		return true;
+
+	/* a frame without a station (group addressed, with
+	 * IEEE80211_OFFLOAD_ENCAP_MCAST) is charged at the lowest basic rate;
+	 * segment it, so that AQL charges each segment
+	 */
+	if (!sta)
+		return false;
+
+	/* AQL charges the vif of the AP, as ieee80211_tx_dequeue() does */
+	if (sdata->vif.type == NL80211_IFTYPE_AP_VLAN)
+		sdata = container_of(sdata->bss, struct ieee80211_sub_if_data,
+				     u.ap);
+
+	/* the estimate of ieee80211_calc_expected_tx_airtime(), which charges
+	 * 4 us when it has no rate to estimate with
+	 */
+	conf = rcu_dereference(sdata->vif.bss_conf.chanctx_conf);
+	if (conf)
+		band = conf->def.chan->band;
+
+	airtime = ieee80211_rate_expected_tx_airtime(&local->hw,
+						     &sta->deflink.tx_stats.last_rate,
+						     &sta->deflink.tx_stats.last_rate_info,
+						     band, queue != IEEE80211_AC_VO,
+						     skb->len + 38);
+
+	return airtime && airtime / 1024 <= IEEE80211_TX_GSO_AIRTIME_MAX;
+}
+
 static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
 				struct net_device *dev, struct sta_info *sta,
 				struct ieee80211_key *key, struct sk_buff *skb)
@@ -4807,6 +4855,7 @@ static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
 	struct tid_ampdu_tx *tid_tx = NULL;
 	struct sk_buff *seg, *next;
 	unsigned int skbs = 0, len = 0;
+	netdev_features_t features;
 	u16 queue;
 	u8 tid;
 
@@ -4835,7 +4884,12 @@ static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
 			tid_tx->last_tx = jiffies;
 	}
 
-	skb = ieee80211_tx_skb_fixup(skb, ieee80211_sdata_netdev_features(sdata));
+	features = ieee80211_sdata_netdev_features(sdata) |
+		   local->hw.encap_netdev_features;
+	if (skb_is_gso(skb) && !ieee80211_8023_gso_fits(sdata, sta, skb, queue))
+		features &= ~NETIF_F_GSO_MASK;
+
+	skb = ieee80211_tx_skb_fixup(skb, features);
 	if (!skb)
 		return;
 
@@ -4865,8 +4919,21 @@ static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
 		info->control.hw_key = &key->conf;
 
 	skb_list_walk_safe(skb, seg, next) {
-		skbs++;
+		unsigned int segs = 1;
+
 		len += seg->len;
+		/* a GSO frame is one frame of the queues and of the airtime
+		 * estimate, and as many packets of the counters as it has
+		 * segments
+		 */
+		if (skb_is_gso(seg) &&
+		    (skb_shinfo(seg)->gso_type &
+		     (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))) {
+			segs = max_t(unsigned int, skb_shinfo(seg)->gso_segs, 1);
+			len += (segs - 1) * (skb_transport_offset(seg) +
+					     tcp_hdrlen(seg));
+		}
+		skbs += segs;
 		if (seg != skb)
 			memcpy(IEEE80211_SKB_CB(seg), info, sizeof(*info));
 	}
-- 
2.53.0


