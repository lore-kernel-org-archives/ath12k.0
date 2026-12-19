Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B390A606A331
	for <ath12k@archiver.kernel.org>; Sat, 19 Dec 2026 00:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FAWwJ7yW;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=hxu7QaAD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Dq2a542d/i/oPg3qdXwqzW9rjltIb/wCj0AtRlWkw9Q=; b=FAWwJ7yWaRisr1
	lP2HcoTy5FijwDIKETQhr95tKMBNCI54GZoGXCfgwXVS+8F7eXYbl/tjMBZlFqYXjAc5UZ9hA/omT
	F8/lw/DQY70ZhUARN8vae5Dw6nCgN9ATPQj+22Xi+WyJPfjbVuzqd3HpaKKaCXi/EW3cdsFU721m3
	7+ZZzypxMs9b+AkrtC6sBQa5FXZ7nFuqJ9QsXrkBpoGVeSr8Ol5jquzPU4dC/cPhM7BANEGz7fiJR
	neZKSLGZ9iYDzQrOyp10PP3SkgzblC2ZPXk2acmLjiD2SHkenVw+dlDvdmDD7dl6vbUWXFHLMSkrM
	s+4nvBEB5NWM34osNtjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAZ-00000003oPr-1OzM;
	Sat, 19 Dec 2026 00:19:27 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeiAV-00000003oEj-04rt
	for ath12k@lists.infradead.org;
	Sat, 19 Dec 2026 00:19:24 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3135329a12.3
        for <ath12k@lists.infradead.org>; Fri, 18 Dec 2026 16:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639561; x=1798244361; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dq2a542d/i/oPg3qdXwqzW9rjltIb/wCj0AtRlWkw9Q=;
        b=hxu7QaADoERANTZy7OXsgpKhVJZ7JiTvyZ0JVHw2TZ7+Y+yIRRjqxsWVL3Re2H1PTk
         DvtSl5zMnAWFVL6oO8u6u4yBsZ+p+jCkGQ2ECYyExciWryVmsFprHFdvIBhtRNwH/1JR
         GZYvyVujnErlIicHdw/c9QUcPD7Q955zDts8fKFGKPwZ4RnX/HpC1aClO88qIiceovS3
         jBXdjw4NvDbB9n+IoybHDcEyyJAvKV6C/c5w6RIrVjVW04DkoP5LtEaj1NM7vlsLgX8s
         IpizmSXBiWNCY2ZuRNMQB1tuB7+39r95+2CYc9LE6UwzHvuJp9hOBLbgK5yMBeH8a3sC
         VUEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639561; x=1798244361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dq2a542d/i/oPg3qdXwqzW9rjltIb/wCj0AtRlWkw9Q=;
        b=dyiASniui7+c2pxAEKsZN4li+82vGzMuFPpHvYQ9m9A6HELYOTEEM5L7bLA6vrnRD6
         e2MfQvewTjzLDMo44/E/r8dKCh2E/MjuxQAiRBdc3GrxUo6fQos4RQjtdeaiomnqsbvi
         P+BxWKkusngkvvMMT/SFtO3OL1rNhfJKFV27CRYlftoAH84I5aFjUdCvLfJ9VdIuVFf9
         MTg5VrUxfk+2OYcJbHGJA1AUVyYlHiNGDonW7BdDBgWczW+9xuiSSP+wZEOJhmlhsWfg
         wu2UXvB91Gbsu2GmNB8IgP7TQP19DZs3YraOc4cXa84DqShBVkP4NWCOXYx9Lfc8g3yk
         YTYA==
X-Forwarded-Encrypted: i=1; AL+hErFFu9yYGm89LuVD6TucJBbhKu2uAdJUgBLKKX/RowJ+GVxcBUMmwrSxnEra1PQCwQm7NOTPIio=@lists.infradead.org
X-Gm-Message-State: AB4q+uFnAZ2dfyBwc3hRQVAfJyhE5MiRqnnji33FY17h0+Pb3l3PC7nP
	7fuawi62toD5Wc7PZEfce1B1UB0YCAdhofjwFzYVTCtF301IrNstKg9TGKrmN444nA==
X-Gm-Gg: AZFdTZeXrhMSx9VT8DbiAabk7tIaF7sDUrCAYw5p4lAjc4ZZbxxeH16hYXHlKP+KEmh
	rjUGt7Cc/itBK26SjxqePndLWqydHsXep+60TjHCJn08hC575eZSXHOyioBVKFMKHGgLHXJMIqH
	vBXUg/A6YEg+WU5WY2llZ+jFp0MkY9Npoxz0Ckf2BthzRCrHzujUMGN7d1T/lCEE9ELYwjJ9mGx
	aM5t2lkbJrhWwJQHyYCZ6cOMH2oG+HZkHb4zpFJs7LB4swSQsO2R2Mz3i0uWZiW3vc3nUog9qjq
	9V6fgJBSBbG6fon2zzL5TW7YhM9xwaybOwfhLxmmTY9ETB+9Y7D2iYn+rCCADCHuLz9zWcwuDCv
	9FFcbSTQ1gY5ZXhlrbwmSgiN2oWblpNI4Y/RsLFdqe8L1DNzhqkTeTqylZDDCH+RNwFJCyX9fEI
	vls1vlSRlyGjHEPo7NWaoZK2mUvN5egLHhqCjrhMyb53Nm9ttsG8WkYrvYt05fqKH/TBR+czaLb
	7IXCLB6Out6TaFBDG04fRc5aUEsF8nqVKJ/qT9laPK05Bn5mrDZo5xenQv34PeBDxBkQ1DAAqIC
	c7W0GLEZ0hmTqb+EHS7AhBti7OM8MigepEwy/yBt/Q25KMKoyRj0CPRl0G0h6XBeZ7LDdzINl+k
	5aqaCNQF/oo3TuMTgA2N2F0d635OWM7MdRvNoQeUThfnpUcxPxLnyHEXxENBMfFdqISxhR8dPnS
	7CfbObFoOkm/mz83QDciPN1NXl6n8yNEixDsxo0dwrnAF/iToaV1LRXeZtJhN0d3GM7vJ+rRWBP
	iSPTBzjXKXHcfkhyrJXcabCT4dMlCS4TbLvR19w0iPxyjWOrYTVmT8fCCVfEjL4NjqcwjLKQdah
	1TJSsC2Og9KIPOzUqG4POyrmm3tw5cn3+vk=
X-Received: by 2002:a05:6402:c886:10b0:6c5:a534:9ed3 with SMTP id 4fb4d7f45d1cf-6cb35a53906mr3390950a12.20.1797639561261;
        Fri, 18 Dec 2026 16:19:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v4 5/8] wifi: mac80211: advertise TSO and SG for encap offloaded frames
Date: Sat, 19 Dec 2026 01:19:08 +0100
Message-ID: <20261219001911.4120896-6-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_161923_131418_7EC0C634 
X-CRM114-Status: GOOD (  27.71  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
v4:
- No change.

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
index 241fa53a75ce5..b4af72708ef0a 100644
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
index 7fe0aca2545bf..4902b73ae685c 100644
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
@@ -994,11 +995,28 @@ static int ieee80211_netdev_setup_tc(struct net_device *dev,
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
@@ -1037,6 +1055,7 @@ static const struct net_device_ops ieee80211_monitorif_ops = {
 	.ndo_stop		= ieee80211_stop,
 	.ndo_uninit		= ieee80211_uninit,
 	.ndo_start_xmit		= ieee80211_monitor_start_xmit,
+	.ndo_features_check	= ieee80211_netdev_features_check,
 	.ndo_set_rx_mode	= ieee80211_set_multicast_list,
 	.ndo_set_mac_address 	= ieee80211_change_mac,
 	.ndo_select_queue	= ieee80211_monitor_select_queue,
@@ -2441,6 +2460,15 @@ int ieee80211_if_add(struct ieee80211_local *local, const char *name,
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
index ed12ceb05b216..581f34c12bbe1 100644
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
@@ -3774,7 +3775,7 @@ ieee80211_sdata_netdev_features(struct ieee80211_sub_if_data *sdata)
 static struct sk_buff *
 ieee80211_tx_skb_fixup(struct sk_buff *skb, netdev_features_t features)
 {
-	if (skb_is_gso(skb)) {
+	if (netif_needs_gso(skb, features)) {
 		struct sk_buff *segs;
 
 		segs = skb_gso_segment(skb, features);
@@ -4804,6 +4805,53 @@ static bool ieee80211_tx_8023(struct ieee80211_sub_if_data *sdata,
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
@@ -4814,6 +4862,7 @@ static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
 	struct tid_ampdu_tx *tid_tx = NULL;
 	struct sk_buff *seg, *next;
 	unsigned int skbs = 0, len = 0;
+	netdev_features_t features;
 	u16 queue;
 	u8 tid;
 
@@ -4842,7 +4891,12 @@ static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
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
 
@@ -4872,8 +4926,21 @@ static void ieee80211_8023_xmit(struct ieee80211_sub_if_data *sdata,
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


